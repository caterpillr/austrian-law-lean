Gemini nicht verfügbar (Kontingent); Prüfung durch einen frischen Claude-Subagenten nach der semantischen Prüfung.

# Review: ErdgasAbgG/AbgabeAllaussagen.lean und Fragen/Erdgasabgabe.lean (semantische Prüfung)

Geprüft gegen den Kopf von `ErdgasAbgG/Abgabe.lean` (Wortlaut) und `Energieabgaben/Gemeinsam.lean` (Definitionen). Nur gelesen, kein RIS, nichts geändert.

## Ergebnis in Kürze
Keine Funde der Klasse 1 (verdrehte Ungleichung/Rundungsrichtung) oder 2 (sachlicher Widerspruch). Ich habe nachgerechnet: alle Ungleichungsrichtungen (`satz_monoton_zeit`, `satz_wasserstoff_unter_erdgas`, `abgabe_absenkung_millicent`, `rundung_teilung`, Beispiele `teilung_teurer`/`teilung_billiger`), alle Zahlen (6 600/1 196/2 100/380 Millicent, 1 Millicent = 0,00001 Euro, 66 k + 5, 13,2 und 26,4 Cent, 5 980 000/7 176 000, rund 18 Prozent), die Zitate in den Köpfen (§ 5 Abs 2, § 8 Abs 6, § 6 Abs 1 und 6 stimmen wörtlich mit `Abgabe.lean` überein; NOR-Nummern und Stichtag 7. 12. 2026 stimmen) und die Fälligkeit (Jänner geht auf März, Dezember auf Februar). Die Rundung je Kalendermonat ist im Befund als Lesart gekennzeichnet. Es bleiben Funde der Klassen 3 und 4.

## Klasse 3: überzogene Behauptungen

**F1 (mittel). Rundung je Lieferung: "bis zu einen Cent" gilt nur für zwei Teile.**
- Dateien: `AbgabeAllaussagen.lean` Kopf, Befund "Rundung" ("würde bis zu einen Cent je Zerlegung verändern"); `Fragen/Erdgasabgabe.lean`, `frage_rundung_kleine_menge` ("bei Rundung je Lieferung wäre die Summe um bis zu einen Cent anders").
- Der Satz `abgabe_teilung_erdgas` (und `rundung_teilung`) betrifft genau zwei Teilmengen. Gegenbeispiel bei zehn Lieferungen zu je 1 m³ (Satz 6 600): einzeln 10 mal 7 = 70 Cent, zusammen (66 0 + 5)/10 = 66 Cent, Unterschied 4 Cent. Die Frage nennt keine Zahl der Lieferungen und liest sich als allgemeine Schranke.
- Vorschlag: "bei Teilung in zwei Teilmengen um höchstens einen Cent; bei mehr Lieferungen kann der Unterschied größer werden (jede Rundung bis 0,5 Cent)". Optional einen Satz für n Teile (Unterschied höchstens n-1 bzw. n/2) ergänzen.

**F2 (mittel). Biogas "wird wie Erdgas besteuert", Wasserstoff 0,021 Euro "gilt" ohne den Kundmachungsvorbehalt.**
- Dateien: `AbgabeAllaussagen.lean` Befund "Der Satz nimmt nie ab ..." (Biogas wird wie Erdgas besteuert, Wasserstoff stets niedriger); `Fragen/Erdgasabgabe.lean`, `frage_satz_jaenner` ("seit 1. Jänner 2025 gilt der volle Satz ... (Wasserstoff 0,021 Euro)").
- `satz_biogas_wie_erdgas` und `satz_wasserstoff_unter_erdgas` betreffen nur die Satzfunktion `satz`. Nach `steuergegenstand false` (Stand 7. 12. 2026) sind Biogas und Wasserstoff gar nicht Steuergegenstand (Befund in `Abgabe.lean`). "Wird besteuert" ist also für den heutigen Stand falsch, richtig ist "hätte denselben Satz, sobald Steuergegenstand".
- Vorschlag: im Befund "hat denselben Satz (Steuergegenstand erst mit Kundmachung, siehe `steuergegenstand`)"; in der Frage die Klammer "(Wasserstoff 0,021 Euro)" mit demselben Vorbehalt versehen oder streichen.

**F3 (mittel). "Höchstens ein Vergütungsgrund" im Befund ohne Modellannahme.**
- Datei: `AbgabeAllaussagen.lean`, Befund "Vergütung" ("Für jede Verwendung gibt es höchstens einen Vergütungsgrund", `verguetung_hoechstens_ein_grund`). Der Docstring des Satzes nennt die Annahme ("das Modell kennt je Verwendung einen Zweck"), der Befund nicht. Dasselbe Gewicht hat "Erdgas zum Verheizen nie / Treibstoff für keinen Stoff": Bei gemischter Verwendung (etwa Kraft-Wärme-Kopplung: Strom und Heizen) ist die Aussage nur im Ein-Zweck-Modell bewiesen.
- Vorschlag: im Befund "im Modell (ein Zweck je Verwendung)" ergänzen.

**F4 (klein bis mittel). `verheizen_wasserstoff_gdw_kundmachung` im Befund ohne Hypothese.**
- Datei: `AbgabeAllaussagen.lean`, Befund "Vergütung": "Wasserstoff zum Verheizen genau mit Kundmachung". Der Satz trägt die Zusatzhypothese `nachweislichVersteuert = true` (und `zweck = .verheizen`); ohne Nachweis gibt es nie einen Grund (`ohne_nachweis_keine_verguetung` in `Abgabe`).
- Vorschlag: "Wasserstoff zum Verheizen, wenn nachweislich versteuert, genau mit Kundmachung".

**F5 (mittel). `selbsthergestellt_nur_mehr`: Docstring behauptet mehr als der Satz.**
- Datei: `AbgabeAllaussagen.lean`, Docstring ("... und nur der Verbrauch kann dazukommen"). Der Satz beweist nur Monotonie: `t ∈ tatbestaende false v → t ∈ Abgabe.tatbestaende v`. Dass nur `.verbrauch` dazukommt, folgt aus `lieferung_gdw` plus der Definition, ist hier aber nicht ausgesagt.
- Vorschlag: zweiten Teil in den Satz aufnehmen (`∧ (t ∈ Abgabe.tatbestaende v → t ∉ ... → t = .verbrauch)` bzw. Lieferung unverändert) oder den Halbsatz streichen.

**F6 (mittel). Haftender: "nie derselbe wie der Schuldner" ist eine Rollenaussage, und der Befund nennt den falschen Satz.**
- Dateien: Befund "Steuerbarkeit für jeden Sachverhalt" ("Der Haftende nach § 4 Abs 2 ist nie derselbe wie der Schuldner", Verweis auf `haftender_gdw`); Docstring von `haftender_gdw` (zweiter Halbsatz); `haftender_nie_schuldner`.
- (a) `haftender_gdw` beweist nur die Äquivalenz `haftender b = some p ↔ b = true ∧ p = .netzbetreiber`; die Aussage "nie Schuldner" beweist erst `haftender_nie_schuldner`, das im Befund nicht genannt ist. (b) `Person` ist eine Rolle (`lieferer`/`verbraucher`/`netzbetreiber`); rechtlich kann dieselbe Person Netzbetreiber und Lieferer oder Verbraucher sein (etwa ein Netzbetreiber, der selbst liefert). Der Satz besagt nur, dass die Rollen verschieden sind.
- Vorschlag: Befund auf `haftender_nie_schuldner` verweisen, "die Rolle des Haftenden ist nie die des Schuldners (Rollen, nicht Personen)"; Docstring von `haftender_gdw` kürzen.

**F7 (klein). "Steuerbarkeit für jeden Sachverhalt" und die Weiterlieferungs-Lesart.**
- Datei: Befund "Steuerbarkeit" / `lieferung_gdw`. Die Lieferung ist "genau bei ... ohne Bestimmung zur Weiterlieferung" Tatbestand. Der Wortlaut (§ 1 Abs 1 Z 1) nimmt nur Lieferungen an Erdgasunternehmen und sonstige Wiederverkäufer aus, "soweit zur Weiterlieferung bestimmt"; das Modell faltet beides in ein Bool (`Vorgang.zurWeiterlieferung`, Lesart in `Gemeinsam`). "Für jeden Sachverhalt" heißt hier: jedes Bool-Tupel des Modells. "Nicht modelliert" nennt die Weiterlieferung zwar, der Befund selbst nicht.
- Vorschlag: im Befund "jeden Sachverhalt des Modells; Weiterlieferung nur ganz oder gar nicht (Lesart, siehe `Vorgang.zurWeiterlieferung`)".

## Klasse 4: kleinere Unschärfen

**F8. `satz_none_gdw` und andere Zeit-Sätze quantifizieren über unzulässige Monate.** `Zeitpunkt.monat` ist unbeschränkt (`⟨2021, 17⟩` hat denselben Index wie Mai 2022). "Genau vor dem 1. Mai 2022" gilt nur für Monate 1 bis 12; der Satz sagt es über `index`, die Prosa "für jeden Zeitpunkt" überzieht leicht. `faelligkeit_index` trägt die Monatsbedingung, die Satz-Sätze nicht. Vorschlag: im Befund "(Monate 1 bis 12; der Index ist die Grundlage)" oder Hypothese ergänzen.

**F9. Beispiel zu `satz_wasserstoff_unter_erdgas` ruft `satz` nicht auf.** `example : 2100 < 6600 ∧ 380 < 1196` ist reine Arithmetik und bindet nichts an die Definition. Vorschlag: `satz ⟨2026, 1⟩ .wasserstoff = some 2100 ∧ satz ⟨2026, 1⟩ .erdgas = some 6600 ∧ ...` für beide Zeiträume.

**F10. Rundung: Rechtsgrundlage der Rundung selbst nicht genannt.** Der Kopf begründet nur die Rechnung je Kalendermonat (§ 6 Abs 1 Satz 1). Die kaufmännische Rundung auf Cent beruht auf § 204 BAO (`Gemeinsam`, `inCentGerundet`); im Kopf der Datei und im Docstring von `cent_erdgas_voll` ("kaufmännisch gerundet") fehlt der Verweis. Vorschlag: "(§ 204 BAO, siehe `Energieabgaben.Gemeinsam.inCentGerundet`)" im Befund. Dass diese Rundung auf den Monatsbetrag angewandt wird, ist Teil derselben Lesart und dort mitzubenennen.

**F11. "Nicht modelliert" unvollständig.** § 6 Abs 6 "nur für volle Kalendermonate" steht nur im Docstring von `antrag_vor_verwendung`, weder in "Nicht modelliert" hier noch in `Abgabe.lean` (dort ist von § 6 Abs 6 nichts erwähnt). Auch die Zuständigkeit (§ 6 Abs 5) ist nur unter "Erhebung" in `Abgabe` mit Absatzbereich erfasst. Vorschlag: einen Punkt "volle Kalendermonate (§ 6 Abs 6)" ergänzen.

**F12. Dateikopf: Wortlaut nur teilweise.** Zitiert sind § 5 Abs 2, § 8 Abs 6, § 6 Abs 1 und 6; § 5 Abs 4 (0,021 Euro), § 3 Abs 2, § 1 und § 4 Abs 2, auf die Sätze und Befunde sich stützen, stehen nur über den Verweis "wie im Kopf von `Abgabe`" (dort vollständig und richtig). Kein Fehler, nur Hinweis; bei Bedarf Kurzverweis "§ 5 Abs 4, § 3 Abs 2, § 1, § 4 Abs 2 siehe `Abgabe`".

**F13. Überschrift "für jede Menge" bei der Absenkung.** Befundüberschrift: "für jede Menge etwas weniger als ein Fünftel"; der Satz verlangt `0 < k` (bei k = 0 sind beide Beträge 0, "weniger" falsch), und der Text darunter sagt richtig "über null". Außerdem gilt `abgabe_absenkung_millicent` nur für die Sätze 1 196/6 600 (Erdgas, Biogas), nicht ausgewiesen für Wasserstoff (380/2 100; die Ungleichung gilt dort ebenfalls, ist aber nicht bewiesen). Vorschlag: Überschrift "für jede Menge über null (Erdgas und Biogas)".

## Fragen (Prüfpunkt 4)

- **`frage_satz_jaenner`**: beginnt mit "Nein", Annahme genannt (keine künftige Gesetzesänderung), Antwort deckt sich mit dem Satz (6 600 im Dezember 2026 und Jänner 2027, 1 196 im Dezember 2024). Die Begründung "nimmt zu keinem späteren Zeitpunkt ab" stützt sich auf `satz_monoton_zeit` über das Modell, nicht auf das Gesetz; durch die Annahme gedeckt. Offen: F2 (Wasserstoff-Klammer).
- **`frage_rundung_kleine_menge`**: beginnt nicht mit Ja/Nein/Offen (Wie-viel-Frage). Zahlen stimmen (7, 13, 33 Cent), die Lesart ist als "Annahme (Lesart)" gekennzeichnet. Vorschläge: (a) in eine Ja/Nein-Frage umformulieren (etwa "Ist die Abgabe für 1 m³ Erdgas im Monat 7 Cent?"), (b) Zeitraum nennen (ab 2025; vorher 1 Cent), (c) F1 beheben.
- **`frage_wasserstoff_heizen`**: beginnt mit "Nein", Stand und Annahme 2 genannt, Mit-Kundmachung-Fall und Erdgas-Fall mitbewiesen, Antragsfrist deckt sich mit `antrag_scharf`. Kleine Unschärfe: Das Lean-Beispiel setzt `nachweislichVersteuert := true` und liefert trotzdem `[]`, weil das Modell die Vergütung zusätzlich an `steuergegenstand` bindet; die Prosa ("es gibt keinen nachweislich versteuerten Wasserstoff") erklärt das als Annahme 2, was mit der Modellierung übereinstimmt, sollte aber ausdrücklich sagen, dass das Modell den Nachweis dann unterstellt und die Vergütung trotzdem verneint. Zusätzlich: "Heizen" bei Erdgas "nie" gilt im Ein-Zweck-Modell (F3).
- Alle drei Fragen: 2 bis 4 Fragen ist erfüllt; Verweise auf Satznamen existieren (`satz_monoton_zeit`, `satz_konstant_zwischen`, `cent_erdgas_genau_gdw`, `abgabe_teilung_erdgas`, `verheizen_wasserstoff_gdw_kundmachung`, `verheizen_erdgas_nie`, `antrag_scharf`).

## Positive Punkte (bewusst nachgeprüft, kein Fund)
- `satz_konstant_zwischen`: Klammerung `(A ∧ B ∧ C) ∨ (D ∧ E)` ist wegen `∧`-Vorrang richtig; deckt beide Zeiträume; Beispiel zeigt die Grenze 2024/2025.
- `cent_erdgas_voll`/`cent_erdgas_genau_gdw`: (6600 k + 500)/1000 = (66 k + 5)/10 und Teilbarkeit durch 5 stimmen.
- `rundung_teilung`: beide Richtungen mit je einem erreichten Fall (`teilung_teurer`, `teilung_billiger`, jeweils mit richtigem Satz im Docstring).
- `antrag_gdw`/`antrag_vor_verwendung`: Grenze des Modells ehrlich ausgewiesen.
- `verguetung_gdw` gibt die Falltabelle von `verguetungsgruende` richtig wieder; `ohne_kundmachung_nur_erdgas` und `kundmachung_aendert_nichts_bestehendes` stimmen mit der Prosa.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | Befund und Frage: höchstens ein Cent nur bei zwei Teilmengen, bei mehr Lieferungen mehr (zehn Lieferungen: 70 gegen 66 Cent). |
| F2 | Befund und Frage: Kundmachungsvorbehalt für Biogas und Wasserstoff genannt, Wasserstoff-Satz nur mit Kundmachung. |
| F3 | Befund: ein Zweck je Verwendung genannt, auch in der Frage zum Heizen. |
| F4 | Befund: Wasserstoff zum Verheizen nur, wenn nachweislich versteuert. |
| F5 | `selbsthergestellt_nur_mehr` um die Gegenrichtung (nur der Verbrauch kommt dazu) erweitert, Beispiel ergänzt. |
| F6 | Befund verweist auf `haftender_nie_schuldner`, Rollen statt Personen; Docstrings angepasst. |
| F7 | Befund: Sachverhalte des Modells, Weiterlieferung ganz oder gar nicht. |
| F8 | Befund nennt Monate 1 bis 12 und den Monatsindex. |
| F9 | Beispiel ruft jetzt `satz` für beide Zeiträume auf. |
| F10 | § 204 BAO im Befund und im Docstring von `cent_erdgas_voll`. |
| F11 | „Nicht modelliert“ um volle Kalendermonate (§ 6 Abs 6) und gemischte Verwendung ergänzt. |
| F12 | Kein Fehler; Verweis auf `Abgabe` im Kopf belassen. |
| F13 | Überschrift: über null, Erdgas und Biogas. |
| Fragen | `frage_rundung_kleine_menge` als Ja-Frage mit Zeitraum; Annahme zum Nachweis bei Wasserstoff ausdrücklich. |
