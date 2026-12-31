# Semantische Prüfung: Tiroler Straßengesetz (Straßeninteressentschaft, Baubewilligung)

Umfang: §§ 18, 20, 23, 26 bis 32, 44, 46, 48, 74b; `TirStrG/Interessentschaft.lean`, `TirStrG/Bewilligung.lean`,
`Fragen/StrassenInteressentschaft.lean`. Ablauf: erst Normtext und Signaturen mit eigenen Antworten, dann Vergleich mit dem Modell.
Nachgelesen: §§ 16, 37, 40 bis 43, 74a, 79, 82 bis 84 aus der Gesamtfassung vom 30. 12. 2026. Rechtsprechungsabfrage zu § 20
(VwGH) wiederholt: 25 Treffer, Ra 2026/07/0122 L02 trägt die Zählung ab Rechtskraft.

Ergebnis: kein Fund der Klasse 1, vier Funde der Klasse 2, sonst Klasse 3. Die nachgerechneten Grenztage, Zahlen und Wochentage
der Beispiele stimmen.

## Klasse 2 (irreführend oder ohne Deckung)

1. **`Interessentschaft.gueterwegWirksam`: dieselben `gerichtsTage` in beiden Zählungen.** Verfahren vor dem LVwG über den
   Bildungsbescheid liegen vor seiner Rechtskraft. In der Zählung ab Rechtskraft dürfen sie nicht noch einmal angehängt werden.
   Gegenbeispiel (mit `#eval` bestätigt): Erlassung 1. 6. 2024, Rechtskraft 1. 6. 2025, 365 Verfahrenstage (alle davor),
   Aufhebung 1. 3. 2027. Ab Erlassung endet die Frist am 1. 6. 2026, ab Rechtskraft ebenfalls (ein Jahr, keine Verfahrenstage
   danach). Beide Lesarten sagen also „nein“, das Modell sagt `offen`. Abhilfe: zwei Eingaben (Verfahrenstage je Zählung).

2. **`Bewilligung.zuErteilen`: § 43 Abs 2 fehlt.** Der Doc-Kommentar sagt bei `ja`: zu erteilen „entsprechend dem Ansuchen“.
   Nach § 43 Abs 2 hat die Behörde einem Änderungsantrag betroffener Grundeigentümer (Trasse, technische Ausgestaltung) Rechnung
   zu tragen, soweit die Änderung § 37 Abs 1 entspricht und wirtschaftlich vertretbar ist. Dann wird nicht entsprechend dem
   Ansuchen bewilligt. Die Bestimmung ist weder Eingabe noch Annahme noch unter „Nicht modelliert“ genannt. Abhilfe: Annahme im
   Doc-Kommentar (wie für § 44 Abs 5) und Eintrag unter „Nicht modelliert“.

3. **`Bewilligung.vorzeitigerBeginnUntersagen`: kein Entscheidungstag.** § 48 Abs 3 Satz 1 erlaubt nur, die Fortsetzung „bis zum
   Ablauf dieser Frist“ zu untersagen. Nach Ablauf der sechs Wochen ist nichts mehr zu untersagen. Die Funktion liefert für
   Anzeige 1. 6. 2026 und Beginn 2. 6. 2026 immer `ja`, also auch, wenn die Behörde erst im August davon erfährt. Abhilfe:
   Eingabe `tag` (nach dem Fristende `nein`, am freien Tag `offen`) oder Name und Doc-Kommentar ausdrücklich auf „während der
   Frist entschieden“ einschränken.

4. **`Interessentschaft.beitragCent`: Altfälle nach § 79 Abs 2 Satz 3 fehlen.** Bei Straßeninteressentschaften, die aus früheren
   Weginteressentschaften stammen, richtet sich die Verteilung der Straßenbaulast „nach der bisherigen ständigen Übung“, bei
   früheren Weggemeinschaften nach der Satzung. Die Funktion verteilt immer nach Beitragsanteilen. Weder Doc-Kommentar noch „Nicht
   modelliert“ nennen den Vorbehalt. (Das Prüfblatt führt § 79 als ohne Wirkung auf die Zahlenregeln.)

## Klasse 3 (kleiner)

5. **`Bewilligung`, „Nicht modelliert“ unvollständig:** § 48 Abs 1 Satz 1 (Untersagung) sowie § 48 Abs 3 Satz 2 bis 4
   (Ansuchen binnen eines Monats; Beseitigungsauftrag bei Verstoß gegen § 37 Abs 1) fehlen; `tools/stellen.py` warnt für diese
   Sätze.
6. **Widerspruch zu § 48 Abs 4:** Der Doc-Kommentar von `beseitigungAufzutragen` beansprucht Abs 4 Satz 2, der Modulkopf führt
   `p48/abs4` als nicht modelliert.
7. **`@key` breiter als das Modell:** `p44/abs4` (Satz 2 Auflagen und Satz 3 §§ 38, 39 sind nicht modelliert), `p32/abs3`
   (Satz 2, Auflagen im Auflösungsbescheid), `p20/abs9` (Sätze 3 und 4). `p44/abs4` Satz 3 ist auch nirgends als ausgelassen
   genannt.
8. **`zustimmung_hilft_nicht`** ist ein `rfl`-Satz, steht aber ohne Kennzeichnung in Modultabelle und Befunden (AGENTS.md,
   „Namen, Überschriften und Befunde“).
9. **`vertragZuGenehmigen`** hat anders als `aufAntragZuBilden` keine Eingabe für Landes- und Gemeindestraßen. § 16 Abs 4 gilt
   für beide Wege (beim Vertrag bei der Erklärung durch Beschluss). Mindestens im Doc-Kommentar nennen.
10. **`vonAmtsWegenAufzuloesen`:** `beschluss` zählt auch ohne Genehmigung. Nach § 32 Abs 2 ist der Beschluss erst mit ihr
    rechtswirksam. Ob ein versagter Beschluss § 32 Abs 3 sperrt, ist offen und sollte als Annahme dastehen.
11. **`vorzeitigerBeginnUntersagen`, `zugestimmtInFrist`:** Nach § 40 Abs 5 muss die Zustimmung schriftlich sein; der
    Doc-Kommentar sagt das nicht.
12. **`vorstellungRechtzeitig`:** Was `eingabe` ist (Tag der Postaufgabe, § 33 Abs 3 AVG), steht nicht da.
13. **`frage_tir_mehrheit`:** Die Antwort zu Landes- und Gemeindestraßen ist im Satz nicht mitbewiesen (beide Aufrufe mit
    `false`).
14. **Befund zu `bewilligung_braucht_beginn`:** Die Höchstdauer der Verlängerung (drei Jahre bzw. eines) steht in den Beispielen,
    nicht im genannten Satz.

## Geprüft ohne Fund

Mindestsätze des § 18 (Lesart ausgewiesen), Kopfmehrheit und 75 v.H. (§ 20 Abs 3), Erstattungsspanne (§ 26 Abs 4),
Ausschussgrößen, Neuwahl, Quorum und Mehrheiten (§§ 27 bis 29), Fristen der §§ 23, 44 Abs 6, 48 Abs 1 und 74b Abs 3 mit
freien Tagen und Frühjahr 2020, Brückenprüfung und Winterdienst (§ 46). §§ 82, 83 und 84 haben, wie im Prüfblatt angegeben,
keine Wirkung auf die Ergebnisse (außer dem Geltungsbeginn). Abweichung im Prüfblatt: Es sagt, die COVID-Aussetzung sei auf die
Organfristen (§§ 23 Abs 4, 29 Abs 4, 32 Abs 3) nicht angewandt; Modul und Code wenden sie an (`behoerdenfrist`, als Lesart
ausgewiesen). Das Prüfblatt ist zu berichtigen.

## Erledigung

| Fund | Erledigung |
|---|---|
| Klasse 2 Nr. 1 (Gerichtstage) | zwei Eingaben je Zählweise; Beispiel. |
| Klasse 2 Nr. 2 (§ 43 Abs 2) | im Docstring von `zuErteilen` und unter „Nicht modelliert“. |
| Klasse 2 Nr. 3 (Untersagung nach Fristablauf) | `vorzeitigerBeginnUntersagen` nimmt den Entscheidungstag; danach `nein`. |
| Klasse 2 Nr. 4 (§ 79 Abs 2 Satz 3) | Ausnahme im Docstring von `beitragCent`; Prüfblatt berichtigt. |
| Klasse 3 | Liste ergänzt, Docstrings (Schriftform, Eingabetag, genehmigter Beschluss, § 16 Abs 4), `rfl`-Satz gekennzeichnet, Befundtext. Die weiten `@key`-Marken und die Frage zur Kopfmehrheit bleiben. |
