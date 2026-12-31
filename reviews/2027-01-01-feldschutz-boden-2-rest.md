# Review: Feldschutz/Boden, Rest (Krähenvögelgesetz 2024, K-AWSG, Klärschlamm-BSV Sbg), 1. 1. 2027
Unabhängige Prüfung gegen die Klartexte der Fassung 1. 1. 2027; Lean nicht ausgeführt, kein RIS. Klassen 1 bis 4.

## Salzburg (`SbgKlaerschlamm/Verwendung.lean`)
1. [1] `vierJahresSperre`, `zulaessigLandwirtschaft`, Befund, Frage Juli: § 5 Abs 1 Z 1: „Eine solche Verwendung der Böden darf auch nicht in den auf die Verwendung von Qualitätsklärschlammkompost folgenden vier Jahren erfolgen.“ Verboten ist die Nahrungsmittelnutzung nach der Ausbringung. Das Modell macht daraus eine Wartezeit vor der nächsten Ausbringung (nach früherer Verwendung `nein`). Die Nutzung in den vier Folgejahren fragt es gar nicht; ein Acker, der nächstes Jahr Getreide trägt, erhält `ja`. Richtig: Eingabe „Nahrungsnutzung in den folgenden vier Jahren“, die Sperre getrennt als Nutzungsverbot. Frage und Antwort („Sperre ist abgelaufen“, „Ja“) anpassen.
2. [1] `ausnahmeHausabwasser`, `ausnahme_hausabwasser_ohne_schlussteil`, Annahme zu § 3 Abs 2: Der „Schlussteil“ ist ein Umbruchfehler. „die 3. / Emissionsverordnung für kommunales Abwasser, BGBl Nr 869/1993, zur Anwendung kommt“ ist das Ende des Relativsatzes der Z 2 („3. Emissionsverordnung“), der sonst kein Verb hätte. Z 1 verlangt die Verordnung nicht; das Modell verbietet zu Unrecht. Die Markierung im Zwischenspeicher (gehört zu allen Punkten) trägt hier nicht.
3. [1] `ortsVerbot .fliessend`, `fliessend_501`: § 4 Z 3 lit i verbietet im Bereich der Gewässer „einschließlich ihrer Begleitgehölze, gemessen von der Kronentraufe“, „jedenfalls aber“ 5 m. Das Modell prüft nur die 5 m und gibt für 5,01 m `nein`, auch unter einem Begleitgehölz. Zweite Eingabe (Wertung Gehölzbereich) nötig.
4. [2] `ortsVerbot .stehend`: lit k misst die 10 m einmal von der „jeweils aktuellen Wasseranschlagslinie“ und (bis 50 ha) „mindestens“ 10 m von der „Mittelwasseranschlagslinie“. Ein einziger `abstandCm` kann beides nicht abbilden.
5. [1] `rechtzeitigMitFrist` (`rechtzeitig`, `kompostRechtzeitig`): bei Berührung mit 2020 ist jeder spätere Eingang `offen`, auch Jahre später (`rechtzeitig 2019 ⟨2026,1,1⟩`). Die Hemmung reicht nur begrenzt; vorhandene COVID-Bausteine mit Ende verwenden.
6. [1] ebenda, `meldefristJahr`: Verschiebung wird still verneint. Der 31. 3. 2024 war Ostersonntag, `rechtzeitig 2023 ⟨2024,4,2⟩` ist `nein`; nach AGENTS.md (§ 33 Abs 2 AVG offen, Baustein `Fristende`) wäre es `offen`. 31. 3. 2029 ist ein Samstag.
7. [2] `meldungAm`: die Fassung wird nach dem Eingang gewählt statt nach Berichtsjahr/Frist; `meldungAm 2015 ⟨2017,1,1⟩` beurteilt eine Meldung der ungelesenen alten Fassung.
8. [2] `klaerschlammVerboten`, `kompostErlaubt`: § 1 Abs 2 (Wald nur, „soweit sie den Schutz landwirtschaftlicher Flächen bezweckt“) fehlt. Der Kopf sagt, die Einstufung sei Eingabe; eine solche Eingabe gibt es nicht. Auf Wald antwortet das Modell „verboten“.

## Kärnten (`KrntAWSG/Wolf.lean`)
9. [1] `innerhalbVierWochen`, `frist_29_offen`, `frist_offen_nie_nein`: nach Tag 28 ewig `offen`, also auch 2030 für ein Ereignis 2026, und `nachSchaden` wird nie `nein`. Eine Werktagsverschiebung reicht höchstens wenige Tage; der 29. 6. 2026 ist ein Montag, der 30. 6. ist nach beiden Lesarten `nein`. `offen` nur bis zum nächsten Werktag, und nur wenn Tag 28 frei ist.
10. [1] `innerhalbVierWochen`/`Hart`: keine Untergrenze; eine Entnahme am 1. 5. vor einem Ereignis vom 1. 6. ist „innerhalb“, `nachSchaden` kann `ja` geben. § 5 Abs 1 Z 2: „nach Eintritt eines Schadensereignisses“.
11. [1] `bekanntmachungLiegtVor`: liefert aus den Gründen des § 6 Abs 3, dass eine Bekanntmachung vorliegt. § 5 Abs 1 Z 2 lit c stellt darauf ab, dass „keine Bekanntmachung der Landesregierung gemäß § 6 Abs. 3 vorliegt“: maßgeblich ist der Akt auf der Homepage, nicht der Grund.
12. [2] `verstaendigungZulaessig`: § 6 Abs 1 verlangt auch, dass „nicht einer der in Abs. 3 angeführten Gründe zutrifft“; fehlt. Ebenso der Ort (Almschutzgebiet oder Weide, § 2 Abs 6); außerhalb eines Almschutzgebiets wird keine Weide verlangt.
13. [3] `verstaendigt` ist eine Identität; `verstaendigung_aktenvermerk` beweist nicht, dass „der Empfang unerheblich“ ist.
14. [4] Frage Entnahme: die Antwort „Ja, wenn …“ lässt lit b (kein offensichtlicher Grund gegen Schadwolf), weidgerechten Abschuss und die Verordnung nach § 7 Abs 2 weg; der Satz belegt nur die Frist.

## Burgenland (`BgldKraehenG/Erlegung.lean`)
15. [1] `erlegungZulaessig`, `erfuelltBeiErlegung`, `strafenBeiErfuellterHoechstzahl`: rechnen mit `hoechstzahl`, nie mit `hoechstzahlAktuell`. Nach Herabsetzung oder Einstellung (§ 7) bleibt die Erlegung „zulässig“. Die Verordnung muss Parameter dieser Funktionen sein.
16. [1] Annahme zu § 2 Abs 3, Befund `kontingent_erfuellt_bleibt`: „je Kalenderjahr“ übergeht „Die in den Abs. 1 und 2 genannten Zahlen gelten für das Jagdjahr“. Das Jagdjahr steht im Bgld. JagdG (nicht gelesen). Als offene Lesart führen, nicht „Kalenderjahr“ behaupten; auch die genannte Gegenlesart (1. 8. bis 15. 3.) ist nicht belegt.
17. [3] `erlegungZulaessig`: „zulässig“ prüft weder Zeitraum noch Berechtigung noch Methode. Frage 16. März: das Gesetz verbietet außerhalb nicht ausdrücklich, es erlaubt nicht (allgemeiner Schutz nicht gelesen); Antwort so fassen.
18. [3] Kopf: „Eingabe `eingetragen`“ (§ 5 Abs 1) existiert nicht. Die Annahme zu § 8 („ohne Eintrag“) ist schief: die Erlegung bei erfüllter Zahl verstößt schon gegen § 5 Abs 2, mit oder ohne Eintrag.
19. [2] `methodeZulaessig .falle`: Genehmigungen gelten „nur jeweils für einzelne Jagdreviere“ und unter Auflagen; Revier und Einhaltung sind nicht Teil der Eingabe (nur „Bescheid liegt vor“). `.schusswaffe` fasst Waffe und Munition in eine Wertung.

## Alle Module, Prüfblatt
20. [3] Alle drei: `-- Modultabelle:` klebt an der Zeile `namespace …`; `tools/module_erzeugen.py` sucht nur am Zeilenanfang, die Tabellenzeilen fehlen dann still.
21. [4] „Stellen“ in K-AWSG verweist auf eine Begründung in den Annahmen des Krähen-Moduls, die dort nicht steht.
22. [3] Prüfblatt „no effect“: Sbg § 1 ist falsch (Abs 2 Wald ändert Ergebnisse, Fund 8). § 7 Abs 1, 3: Bestätigung und zehnjährige Aufbewahrung sind Pflichten; „Beginn nicht eindeutig“ ist kein „no effect“. K-AWSG § 5 Abs 4, 5: stimmt für die Erlaubnis.

## Urteil
- Krähenvögelgesetz 2024: nicht richtig formalisiert (§ 7 wirkt nicht, Jagdjahr).
- K-AWSG: nicht richtig formalisiert (Frist in beide Richtungen, Bekanntmachung, § 6 Abs 1).
- Klärschlamm-BSV: nicht richtig formalisiert (Vierjahresregel, Z 1, Gehölz).

## Erledigung

Jeder Fund ist am Code und am Text geprüft worden; die Nummern sind die des Berichts.

| Fund | Erledigung |
| --- | --- |
| 1 (Salzburg, Vierjahresregel) | behoben: die Sperre trifft jetzt die Nahrungsnutzung nach einer Kompostverwendung (`vierJahresSperre`), nicht die Kompostverwendung selbst; `zulaessigLandwirtschaft` ohne Sperre; Sätze `nahrung_nach_kompost_nein`, `kompost_nahrung_nein`, Frage Juli angepasst |
| 2 (Schlussteil auf Z 1) | offen gelassen, siehe PR.md: der Wortlaut sagt es nicht eindeutig; das Modell folgt der RIS-Markierung „zu allen Unterpunkten dieses Punkts“, Lesart in den Kopf geschrieben |
| 3 (Begleitgehölz ab Kronentraufe) | behoben: Variante `fliessendGehoelz` mit Wertung für den Bereich der Kronentraufe, Satz `fliessend_gehoelz_traufe` |
| 4 (zwei Messlinien bei stehenden Gewässern) | offen, siehe PR.md (Eingabe bleibt der maßgebliche Abstand; Lesart im Kopf) |
| 5, 6 (Meldefristen 2020 offen für immer; Verschiebung am freien Tag) | teilweise: die Frist-Verschiebung ist nicht berechnet (kein Feiertagskalender im Modul); offen bis zu einer Entscheidung, siehe PR.md. Die Dauer der Hemmung bis zum verlängerten Ende ist nicht gerechnet |
| 7 (Fassung nach Eingang statt nach Fristtag) | behoben: `meldungAm` wählt die Fassung nach dem Fristtag |
| 8 (Wald-Ausnahme § 1 Abs 2) | offen, siehe PR.md (Wald als Eingabe fehlt) |
| 9, 10 (Vierwochenfrist nach Tag 28 für immer offen; Entnahme vor dem Ereignis) | Ereignis-Fehler behoben: vor dem Schadensereignis `nein` (`frist_vor_ereignis`). Das Offen nach dem Fristende bleibt, weil die Verschiebung am Wochen- oder Feiertag nicht berechnet ist (siehe PR.md) |
| 11 (Bekanntmachung nur aus Gründen) | behoben: `bekanntmachungLiegtVor` verlangt die Veröffentlichung (`unveroeffentlicht_keine_aufhebung`) |
| 12 (§ 6 Abs 1, Ort) | offen, siehe PR.md |
| 15, 16 (§ 7 wirkt nicht auf Erlegung und Strafen) | behoben: `erlegungZulaessig`, `erfuelltBeiErlegung`, `strafenBeiErfuellterHoechstzahl` lesen `hoechstzahlAktuell` (`verordnung_senkt`); das Jagdjahr bleibt Lesart, siehe PR.md |
| 19 (Jagdrevier und Auflagen bei Fallen) | offen, siehe PR.md |
| 20 (Modultabelle auf der Zeile des namespace) | behoben: eigene Zeile in allen drei Modulen |
