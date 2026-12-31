# Review: Tirol, Sozialbetreuungsberufegesetz und Ausbildungsverordnung (29. 12. 2026)

Geprüft gegen die Gesetzestexte 20000398 und 20000433, ohne Lean-Lauf und ohne RIS-Abruf (Dokumentnummern, Fassungsdaten und Rechtsprechungssuche nicht geprüft).

## Ergebnis

17 Befunde: Klasse 1 (falsches Ergebnis) 3, Klasse 2 (Lesart oder Wortlaut nicht markiert) 6, Klasse 3 (Kleinigkeit) 8.

## Befunde

### Klasse 1

1. `TirSBBG/Zulassung.lean:219`, `darfFuehren`: Ein über drei Monate alter Strafregisterauszug oder ein altes Zeugnis gibt `nein`. § 13 Abs 3 und § 14 Abs 2 regeln nur, wie alt der Nachweis „zum Zeitpunkt seiner Vorlage“ sein darf. §§ 5, 8, 11 verlangen die Eignung, keine Vorlage; vorgelegt wird bei der Aufnahme (§ 32 Abs 1) oder auf Verlangen (§ 16 Abs 1). Ein alter Auszug macht niemanden vertrauensunwürdig. Vorschlag: die Nachweisfrist aus `darfFuehren` und `Person` nehmen und `nachweisFrist` eigenständig lassen (oder höchstens `offen`); Doc-Kommentar anpassen.
2. `Fragen/SozialbetreuungsberufeTirol.lean:43-48`, `frage_tir_fach_ue`: Die Antwort nennt für „die Fach-Sozialbetreuerin“ mindestens 400 UE außerhalb der integrierten Pflegeassistenz. § 2 Abs 3 gilt nur für A und BA. Bei BB ist keine Pflegeassistenz integriert, sondern das Modul Basisversorgung (§ 3 Abs 1), und § 3 nennt kein solches Mindestmaß. Vorschlag: Frage auf A und BA einschränken, ebenso den Doc-Kommentar von `fachTheorieAusserhalbUE`.
3. `TirSBBAV/Ausbildung.lean:34-37` (Befund „Offen beim Fach BB“, dazu `:54` und `:101`): Behauptet wird, der Text sage nicht, ob die 48 Stunden Basisversorgung in den 1 200 Stunden zählen. § 3 Abs 3 sagt es: „wobei die praktische Ausbildung des Moduls „Unterstützung bei der Basisversorgung“ abgedeckt ist“. Sie sind in 320 + 160 + 720 enthalten. Vorschlag: Befund, „siehe Befunde, offen“ und den Punkt unter „Nicht modelliert“ ersetzen; diesen Satz zitieren.

### Klasse 2

4. `TirSBBAV/Ausbildung.lean:38-40` (Diplom BB): „[Schlussteil zu allen Unterpunkten dieses Punkts]“ ist eine Gliederungsmarke des Textabrufs zu § 4 Abs 3 lit c, kein Gesetzeswortlaut. „Dieses Punkts“ ist lit c. A und BA haben eigene 600 Stunden (240, 240, 120), also ist nichts offen. Außerdem steht „das Modell liest es“, aber keine Deklaration enthält die 600 Stunden für BB. Vorschlag: „offen“ und „Lesart“ streichen, `diplomPraxisBB := [600]` mit Summensatz ergänzen.
5. `TirSBBAV/Ausbildung.lean:34`, `:101`: zitiert „§ 3 Abs 4“, den es nicht gibt; die Praktika stehen in § 3 Abs 3. Zudem nennen § 3 Abs 3 und § 4 Abs 3 kein „Mindestausmaß“ (anders als § 2 Abs 4 und § 5 Abs 4). Vorschlag: Abs berichtigen und „Mindestwerte“ / „Mindestpraktika“ bei BB und beim Diplom A, BA streichen (`:32`, `:104`).
6. `TirSBBAV/Ausbildung.lean:24-25`, `:72-73` und Kopf der Fragen `:9`: „Die Funktionen mit einem Stichtag rechnen erst ab dem 31. Mai 2025; davor `offen`“. Das Modul hat keine Funktion mit Stichtag, `TirSBBAV.geltungsbeginn` wird nirgends verwendet. Vorschlag: sagen, dass die Zahlen nur für die Fassung ab 31. Mai 2025 gelten, ohne `offen` zu versprechen.
7. `TirSBBG/Zulassung.lean:188-196`, `:218` (`Person.ausbildung`): §§ 47 bis 50 erlauben das Führen ausdrücklich abweichend von § 15 Abs 1 (etwa § 47: Altenfachbetreuer mit Pflegeassistenz). Das Feld nennt nur §§ 19 bis 22, 43, 44, so gibt das Modell für diese Personen `nein`; „nicht modelliert“ darf nicht „nein“ sein. Auch § 15 Abs 1 lit a Z 2 (EU-BAG) fehlt am Feld. Vorschlag: Feld als „fachlich geeignet oder als geeignet geltend (§ 15 Abs 1 lit a, §§ 47 bis 50)“ beschreiben.
8. `TirSBBG/Zulassung.lean:66` und `TirSBBAV/Ausbildung.lean:59-61`: Die Begründungen tragen nicht. § 32 entscheidet über die Aufnahme (9. Schulstufe, Ausnahme ab 17; Diplom nur nach Fach, Abs 6). §§ 33 Abs 3, 35, 37 bis 39 entscheiden über Wiederholen und Prüfungszulassung. §§ 13 bis 26 der Verordnung haben sehr wohl Zahlen (§ 16 ein Drittel, § 19 zwei Wochen, § 20 vier Wochen, § 21 20 v. H.). §§ 32 bis 34 der Verordnung (Aufschulung, 470 UE, 360 Stunden usw.) fehlen in der Liste ganz. § 53 ist kein Übergangsrecht. Vorschlag: ehrlich als „noch nicht modelliert“ führen.
9. `TirSBBG/Zulassung.lean:59`: § 3 Abs 2 ist eine Zulässigkeitsschranke („darf ausschließlich im Rahmen eines Dienstverhältnisses“ zu einer Einrichtung mit Qualitätssicherung ausgeübt werden), nicht nur Berufsbild. Ebenso § 4 lit b, § 7 Abs 3 lit b, § 10 Abs 4 lit b (Basisversorgung nur unter Anleitung und Aufsicht). Vorschlag: modellieren oder als nicht modellierte Ausübungsregel nennen.

### Klasse 3

10. `TirSBBG/Zulassung.lean:15`: „§ 5 Abs 1“; § 5 hat keine Absätze.
11. `TirSBBG/Zulassung.lean:60`: Anerkennung ausländischer Ausbildungen steht unter „§ 12 lit b“; das ist die Vertrauenswürdigkeit. Streichen.
12. `TirSBBG/Zulassung.lean:64`: „§ 19 Abs 3 und § 20 Abs 1 lit b“ zur Aufteilung auf Jahre; § 19 Abs 3 ist ambulant/stationär (und gerechnet). Gemeint: §§ 20 Abs 1 lit b, 21 Abs 1, 22 Abs 1 lit b.
13. `TirSBBG/Zulassung.lean:71`: „§ 59 Abs 1 Satz 2“ gibt es nicht; die Aufschulung in Abs 2 hat denselben Höchstbetrag, `Tat.ausbildungOhne` (`:244`) kann sie nennen.
14. § 59 Abs 1 verweist auf „§§ 5 Abs. 1, 8 Abs. 1 oder 11 Abs. 1“, keiner dieser Paragraphen hat im Text Absätze: möglicher Fehler im geltenden Gesetz, nirgends festgehalten (AGENTS 8a; Fassungsgeschichte noch zu prüfen).
15. `Fragen/SozialbetreuungsberufeTirol.lean:40-41`, `frage_tir_strafe_fuehren`: die 5 000 Euro der Antwort stehen nicht im Satz; Konjunkt ergänzen.
16. `Fragen/SozialbetreuungsberufeTirol.lean:18`, `:32`: „Sie werden … geboren“ → „Sie sind … geboren“; „weil die Frist in diesem Monat endet“ → „weil der Februar keinen 30. Tag hat“.
17. `TirSBBG/Zulassung.lean:167`, `nachweisFrist`: Vorlage vor der Ausstellung ergibt `ja`; unmögliche Eingabe abfangen. „…“ um Titel (`:54`, `Ausbildung.lean:46`) nach Hausstil als ‚…‘.

Ohne Befund: `darfFuehren` gibt nie `ja`; die Klemmregel ist als Lesart markiert; Modulsummen, Alter, Fortbildung, Strafhöhen und die Norm-Zitate der Köpfe stimmen.

## Schritt 1 Eigene Antworten

(a) 18 Jahre für alle Stufen (§§ 5, 8, 11). (b) Ausgestellt 30. 11., drei Monate enden am 28. 2.; der 1. 3. ist danach, die Klemmung ist aber Auslegung.
(c) bis 500 € (§ 59 Abs 1), bis 5 000 € (Abs 2). (d) 16 / 32 / 32 Stunden je zwei Jahre, mindestens (§ 45 Abs 2).
(e) UE/Stunden 200/200 (120 + 80), 1200/1200, 600/600, 1800/1800; Modulsummen A/BA und BB 1200, Diplom 600, F 1800 stimmen; BB-Praxis 1200 schließt die Basisversorgung ein.
(f) Geboren 25. 6. 2007: am 24. 6. 2025 nein, am 25. 6. 2025 ja. Stichtag 23. 5. 2025: Gesetz gilt seit 1. 2. 2009 (§ 61), die geprüfte Fassung womöglich noch nicht.
Abweichungen, die die Namen nicht zeigen: §§ 46 bis 50 (Führen ohne Lehrgang), § 17 (ausländische Bezeichnung), § 27 (Schulen: §§ 31 bis 36, 38 bis 40 gelten nicht).
Hinweis zur Blindheit: Die Signatur-Suche zeigte auch einzelne Folgezeilen von Doc-Kommentaren und die Satzaussagen.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (Klasse 1): Nachweisfrist in `darfFuehren` | erledigt: aus `darfFuehren` entfernt; Frist bleibt als `nachweisFrist` mit Beispielen |
| 2 (Klasse 1): 400-UE-Satz für alle Fach-Stufen | erledigt: Frage auf Fach A und BA beschränkt |
| 3 (Klasse 1): Fach BB, 48 Stunden | erledigt: § 3 Abs 3 „abgedeckt“, Befund korrigiert |
| § 3 Abs 4 statt Abs 3; Praxis als Mindest | erledigt: Abs 3 in Modul, Abgleich und Prüfblatt |
| Verordnung: Stichtag ohne Funktion | erledigt: Geltungsbeginn nur als Angabe, Kopf angepasst |
| Diplom BB Schlussteil als Wortlaut | teilweise: als RIS-Gliederung in ‚…‘ gekennzeichnet, Lesart bleibt offen |
| § 59 Abs 1 Verweis auf Abs 1 ohne Absätze | offen: in PR.md als mögliche Fehlverweisung vermerkt, kein Fehler-Eintrag |
| `Person.ausbildung` ohne §§ 47 bis 50 | offen: Übergangsrecht im „Nicht modelliert“ genannt, nicht gerechnet |
| Begründungen „Nicht modelliert“ für §§ 32 bis 39, VO §§ 13 bis 26 | offen: Gründe nicht nachgeprüft |
| § 3 Abs 2 Aufsicht Basisversorgung | offen: als Verfahrens-/Aufsichtsregel genannt |
| Übrige Klasse-3-Hinweise | offen (Schönheit, Zitatform) |
