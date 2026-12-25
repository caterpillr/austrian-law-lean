# Review: Flurverfassung (Burgenland, Kärnten, Oberösterreich), Abfindung, vorläufige Übernahme und Fristen

Gegenstand: `AustrianLawLean/{BgldFLG,KtnFLG,OoeFLG}/Abfindung.lean`, `AustrianLawLean/Flurverfassung/{Abfindung,Fristen}.lean`,
`AustrianLawLean/Fragen/FlurverfassungAbfindung.lean` und die Änderungen an den drei `Verfahren`-Modulen. Stand 25. 12. 2026.
Quellen: die Gesamtfassungen der drei Gesetze (abgerufen am 24. 12. 2026), Rechtssätze des VwGH. Zuerst wurden die
öffentlichen Fragen und die Grenztage ohne Modell beantwortet, dann verglichen. Keine Rechtsauskunft.

Die Antworten aller neun Fragen stimmen im Ergebnis mit der unabhängigen Beantwortung überein (Funde 9 und 10 betreffen
ihren Wortlaut). Grenztage nachgerechnet: fünf Prozent und ein Fünftel einschließlich; 29. 6. 2026 bei Rechtskraft
1. 6. 2026; 5. 7. 2026 plus zwei Monate auf Montag, 7. 9.; 6. 3. 2026 plus vier Wochen über Karfreitag und Ostern auf den
7. 4.; 2. 6. und 2. 4. 2026 für Pacht und Miete. Die Funde 1 bis 3 und 8 sind mit `#eval` nachgerechnet.

Klasse 1 (verdrehte Ungleichung oder Rundung): kein Fund.

## Klasse 2: Widerspruch zum Text

### 1. Oberösterreich: Schlichtungstermin wird auch verlangt, wenn alle zustimmen
`OoeFLG.Abfindung.uebernahmeZulaessig`, `schlichtungstermin_noetig`, Befund „Schlichtungstermin“. § 22 Abs 1 Z 5 verlangt,
dass die Agrarbehörde „die Einwendungen der nicht übernahmewilligen Parteien auf deren Verlangen“ an Ort und Stelle
überprüft, Lösungen angestrebt und beraten hat. Ohne nicht übernahmewillige Partei oder ohne deren Verlangen ist nichts zu
schlichten. Der Satz beweist `.nein` gerade für `zustimmend := 3, ablehnend := 0, schweigend := 0`, und der Befund sagt
„auch wenn alle zustimmen“. Das Gegenteil folgt aus dem Text.
Vorschlag: Eingabe „eine nicht übernahmewillige Partei hat die Überprüfung verlangt“ (nur möglich bei `0 < ablehnend`);
den Termin nur dann fordern; Satz und Befund auf diesen Fall umstellen.

### 2. Wertausgleich rechnet eine Frist, die in die Aussetzung 2020 fällt
`BgldFLG.Abfindung.wertausgleich`. Die Lesart im Kopf sagt, eine Frist, die die Zeit vom 22. 3. bis 30. 4. 2020 berührt,
werde nicht gerechnet. Die Dreijahresfrist des § 26 Abs 6 wird ohne `aussetzung2020` geprüft. Bei Umwidmung am 15. 4. 2017
und Antrag am 20. 4. 2020 kommt `some 0` heraus, ebenso bei Umwidmung am 15. 4. 2018 und Antrag am 20. 5. 2021.
Das ist ein festes „kein Geld“, wo das Modell nach eigener Aussage nichts weiß. Betroffen sind Umwidmungen ab etwa März
2017 bis April 2020.
Vorschlag: `aussetzung2020 umwidmung (fristendeAvg33 (umwidmung.plusJahre 3))` ergibt `none`, wenn der Antrag nicht schon
vor dem 22. 3. 2020 oder innerhalb der ungehemmten Frist liegt (einfacher: immer `none` bei Berührung), mit Beispiel.

## Klasse 3: zu weit gehende Aussagen, fehlende Voraussetzungen

### 3. Kündigung vor der Rechtskraft gilt als rechtzeitig
`Fristen.kuendigungRechtzeitig`, `kuendigungsfrist` in allen drei Ländern. Der Text gewährt die Kündigung „binnen“ bzw.
„innerhalb einer Frist von drei Monaten nach“ Rechtskraft. Geprüft wird nur das Ende:
`BgldFLG.Abfindung.kuendigungsfrist false ⟨2026,3,2⟩ ⟨2020,1,1⟩ = some .ja`. `schadenersatz` gibt für den gleichen Fall
`.offen`.
Vorschlag: `tag` vor `rechtskraft` ergibt `.offen`, mit Beispiel.

### 4. Vorläufige Übernahme ohne ihr Zeitfenster
`uebernahmeZulaessig` und `Uebernahme` in allen drei Ländern. Bgld § 26 Abs 1, Ktn § 31 Abs 1 und Oö § 22 Abs 1 erlauben
die Anordnung nur **nach Erlassung des Planes der gemeinsamen Anlagen (und Maßnahmen)** und **vor Rechtskraft des
Zusammenlegungsplanes**. Beides fehlt als Eingabe und steht in keiner Annahme. `ja` („anordnen darf sie“) kommt auch ohne
Plan der gemeinsamen Anlagen und nach rechtskräftigem Zusammenlegungsplan.
Vorschlag: zwei Pflichtfelder (`planGemeinsamerAnlagenErlassen`, `zusammenlegungsplanRechtskraeftig`) und je ein Satz.

### 5. Ende des Vertrages ohne Prüfung der Kündigungsfrist
`vertragsende` (alle Länder), `Fristen.vertragsEnde`. Das Ende „in diesem Fall“ setzt eine fristgerechte Kündigung nach
Abs 2 voraus. Die Funktion kennt die Rechtskraft nicht und liefert auch für eine verspätete Kündigung ein Vertragsende.
Vorschlag: im Docstring als Voraussetzung nennen („nur für eine nach `kuendigungsfrist` rechtzeitige Kündigung“) oder die
Rechtskraft als Eingabe führen. Auch: Kündigen kann nach Abs 2 nur der Pächter bzw. Mieter.

### 6. Voraussetzungen, die weder Eingabe noch Annahme sind
* `nichtLandwirtschaftlichZulaessig` (Bgld § 20 Abs 7, Oö § 15 Abs 4): „im notwendigen Ausmaß“ fehlt; der Oö-Docstring
  nennt es, die Funktion fragt nicht danach. Oö § 15 Abs 3: „Hofstellen dürfen nur mit Zustimmung ihrer Eigentümer verlegt
  werden“ fehlt auch unter „Nicht modelliert“.
* Geldabfindung: Die Zustimmung muss sich auf die Höhe beziehen (Bgld § 20 Abs 4, Ktn § 25 Abs 5, Oö § 19 Abs 4). Die
  Köpfe führen diese Absätze nur als „Niederschrift“ unter „Nicht modelliert“, obwohl sie den Inhalt der Eingabe `partei`
  bestimmen.

Vorschlag: eine Eingabe `notwendig` bzw. die Annahme im Docstring; bei `partei` „Zustimmung samt Höhe“ schreiben.

### 7. Sondervorschriften für Wald fehlen unter „Nicht modelliert“
Bgld § 42 Abs 2 und Ktn § 43 Abs 2: Das Flächenausmaß des Wirtschaftswaldes darf nur mit Zustimmung um mehr als 50 v. H.
geändert werden. Damit kann eine Abfindung rechtswidrig sein, für die `unterschiedOk` und `verhaeltnisOk` `ja` ergeben.
Die Bgld-Liste nennt die §§ 31 bis 45 (Parteienplan, Weingärten, Wald, Flurbereinigung) gar nicht, die Kärntner §§ 38 bis
46 ebenso wenig. Das Prüfblatt führt sie nicht.
Vorschlag: unter „Nicht modelliert“ aufnehmen, mit dem Satz zur 50-Prozent-Grenze.

## Klasse 4: kleinere Unschärfen

8. **Feststehend schlägt offen:** `schadenersatz .nein ⟨2026,6,1⟩ ⟨2026,5,1⟩ = some .offen` (alle Länder). Ist die
   Abfindung nicht gesetzwidrig, ist die Antwort `.nein`. Vorschlag: `gesetzwidrig = .nein` zuerst prüfen. Ebenso ist der
   entstandene Schaden Voraussetzung und weder Eingabe noch Annahme.
9. **`frage_bgld_wertausgleich`:** „die Sie nicht zurückbekommen haben: 1 000 Quadratmeter, davon 400 bei Ihnen abgefunden“
   widerspricht sich. Die zehn Jahre laufen ab der **Anordnung** der vorläufigen Übernahme. Vorschlag: „eine Fläche von
   1 000 m², die früher Ihnen gehörte; auf 400 m² davon wurden Sie abgefunden“ und „nach der Anordnung“.
10. **`frage_ktn_schadenersatz_frist`:** „Kommt eine Beschwerde am 30. Juni noch rechtzeitig?“ Eine am 29. zur Post
    gegebene Beschwerde, die am 30. einlangt, ist rechtzeitig (§ 33 Abs 3 AVG; im Kopf von `Fristen` als Eingabe erklärt).
    Vorschlag: „Geben Sie die Beschwerde erst am 30. Juni auf“.
11. **Anträge vor der Übernahme:** `neubewertungRechtzeitig ⟨2026,7,5⟩ ⟨2026,1,1⟩ = some true`, ebenso
    `parteiantragRechtzeitig` und `begehrenFrist`. „Binnen zwei Monaten nach“ sagt dazu nichts (nur Oö § 20 Abs 6 sagt
    „spätestens“). Vorschlag: als Lesart nennen oder `offen`.
12. **`OoeFLG.Abfindung.begehrenFrist`** beginnt am 1. 9. 2001, obwohl der Kopf § 14 „seit 13. September 1979“ angibt.
    Vorschlag: Grund nennen (§ 20 Abs 7) oder § 14 Abs 2 getrennt ab 1979.
13. **`Flurverfassung.Abfindung.bemessungsAnspruch`:** Die Teilung agrargemeinschaftlicher Grundstücke als Zuschlag steht
    nur in Ktn § 25 Abs 7 lit c, nicht in Bgld § 21 Abs 1. Vorschlag: im Docstring zuordnen.
14. **Rechtsprechung:** Keines der drei Module hat einen Rechtsprechungssatz mit ECLI (AGENTS.md, Mindestumfang). Ein
    Kandidat ist VwGH 99/07/0020, ECLI:AT:VWGH:1999:1999070020.X01 (ungünstige Zufahrt hindert die vorläufige Übernahme
    nicht, solange die Bewirtschaftung möglich bleibt). Die Angabe „Zu § 22 keine eigene Abfrage“ (Oö) ist nachholbar:
    13 Treffer, die zehn gezeigten sagen zum Schlichtungstermin nichts.

## Prüfblatt

Wiederholte Abfrage `FlVfLG Krnt 1979 §35` (VwGH, Rechtssätze): 0 Treffer, wie angegeben. Zusätzlich `FlVfLG OÖ 1979 §22`
(siehe 14). Nachgelesen wurden Bgld § 42 und Ktn § 43 (ändern ein Ergebnis, Fund 7), Oö § 29 und § 30 (Flurbereinigung:
sinngemäße Anwendung; bei Verträgen und Übereinkommen können die Bescheide entfallen, kein Einfluss auf die Rechnungen)
sowie Oö § 15 Abs 3 und 4 (Fund 6).

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | `OoeFLG.Abfindung.schlichtung`: Eingabe `ueberpruefungVerlangt`; ohne Ablehnende erfüllt, mit Verlangen ohne Termin nein, ohne Verlangen offen. Satz und Befund angepasst. |
| 2 | `BgldFLG.Abfindung.wertausgleich`: `none`, wenn der Antrag nach dem rechnerischen Ende liegt und die Frist die Aussetzung 2020 berührt; Beispiel ergänzt. |
| 3 | `kuendigungsfrist` (drei Länder): Kündigung vor der Rechtskraft ist `offen`. |
| 4 | `Uebernahme`: Pflichtfelder `planErlassen` und `vorRechtskraftDesPlanes`. |
| 5 | Docstring von `vertragsende` nennt die vorausgesetzte fristgerechte Kündigung. |
| 6 | Annahmen zu notwendigem Ausmaß, Verlegung von Hofstellen und Höhe der Zustimmung in den Docstrings. |
| 7 | Wirtschaftswald (Bgld § 42 Abs 2, Ktn § 43 Abs 2) unter „Nicht modelliert“. |
| 8 | `schadenersatz`: Eine sicher nicht gesetzwidrige Abfindung ist `nein`, vor jeder Fristfrage. Dass ein Schaden entstanden ist, bleibt vorausgesetzt. |
| 9, 10 | Die beiden Fragen neu formuliert. |
| 11 | Als Lesart im Kopf von `Flurverfassung/Fristen` genannt. |
| 12 | `begehrenFrist` (§ 14 Abs 2) ab 1979, neu `verguetungFrist` (§ 20 Abs 7) ab 2001. |
| 13 | Docstring von `bemessungsAnspruch` ordnet die Teilung Kärnten zu. |
| 14 | Rechtsprechungssatz `OoeFLG.Abfindung.unguenstige_zufahrt_hindert_nicht` (VwGH 99/07/0020); Abfrage zu § 22 nachgetragen. |
