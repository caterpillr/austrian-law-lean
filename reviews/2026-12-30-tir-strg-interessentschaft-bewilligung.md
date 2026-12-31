# Review: Tiroler Straßengesetz, Straßeninteressentschaft und Straßenbaubewilligung

Stand: 30. Dezember 2026. Geprüft: `AustrianLawLean/TirStrG/Interessentschaft.lean`, `AustrianLawLean/TirStrG/Bewilligung.lean`,
`AustrianLawLean/Fragen/StrassenInteressentschaft.lean`. Verfahren: zuerst die Fragen und Signaturen allein am Gesetzestext (Gesetzesnummer 20000250)
beantwortet und die Grenztage selbst gerechnet, dann der Diff verglichen. Rechtsprechung: Abfragen „LStG Tir §20“ und „§44“ (VwGH, Rechtssätze).
Kein Lean-Build; die Gegenbeispiele sind aus dem Code gelesen, nicht ausgeführt. Keine Rechtsauskunft.

## Klasse 1: falsches Ergebnis

1. **`gueterwegWirksam`: Fristbeginn gegen VwGH.** VwGH 22. 10. 2026, Ra 2026/07/0122 (ECLI:AT:VWGH:2026:RA2026070122.L02) sagt:
   »Wird der agrarbehördliche Bescheid über die Aufhebung der Bringungsrechte nicht innerhalb eines Jahres ab Rechtskraft des straßenbehördlichen Bescheides
   erlassen, kann die in diesem Bescheid gesetzte aufschiebende Bedingung nicht mehr erfüllt werden.« § 20 Abs 9 sagt „nach der Erlassung“. Das Modell
   rechnet nur ab `erlassen`, und der Kopf zitiert denselben Rechtssatz ohne diesen Satz. Beispiel: Erlassung 8. 6. 2026, Rechtskraft 6. 7. 2026,
   Aufhebung 15. 6. 2027: Modell `nein`, nach dem Rechtssatz noch erfüllbar. Vorschlag: Rechtskraft als Eingabe, zwischen beiden Enden `offen`,
   Eintrag unter `## Spannungen`.
2. **`vorstellungRechtzeitig` im Frühjahr 2020.** Die Vorstellung ist ein Rechtsmittel in einem anhängigen Verfahren; nach § 1 Abs 1 COVID-19-VwBG beginnt
   die Frist am 1. 5. 2020 neu. Die Funktion nimmt `antragsfrist` (nur § 2 Abs 1 Z 1). Beispiel: Zustellung 20. 3. 2020, Vorstellung 11. 5. 2020: Modell
   `nein`, richtig rechtzeitig bis 15. 5. 2020. Vorschlag: `antragsfristAnhaengig` mit `neuesEnde` = 15. 5. 2020 (1. 5. + 14 Tage).
3. **`gueterwegWirksam` im Frühjahr 2020.** Der Docstring verspricht „`offen`: … oder Frühjahr 2020“. `endeMitOderOhne` kennt 2020 nicht.
   Beispiel: Erlassung 1. 4. 2019, Aufhebung 15. 4. 2020: Modell `nein`. Ebenso ohne 2020-Behandlung: `vonAmtsWegenAufzuloesen`,
   `sitzungRechtzeitigEinberufen`, `jahresrechnungRechtzeitig`. Vorschlag: `offenBis` mit `beruehrt2020` anwenden oder die Aussage streichen und die Lücke
   im Kopf nennen.

## Klasse 2: fehlende Bedingung, Überdehnung

4. **§ 16 Abs 4 fehlt.** „Landesstraßen und Gemeindestraßen dürfen nicht zu öffentlichen Interessentenstraßen erklärt werden.“ Der Bildungsbescheid
   enthält nach § 20 Abs 8 lit a diese Erklärung. `vertragZuGenehmigen`, `aufAntragZuBilden`, `vonAmtsWegenMoeglich` sagen auch für eine Gemeindestraße `ja`.
   Vorschlag: Eingabe oder ausgewiesene Annahme.
5. **`zuErteilen` ohne § 44 Abs 5.** Weicht das Vorhaben von der im Flächenwidmungs- oder Bebauungsplan bestimmten Trasse ab, ist die Behörde gebunden
   (vgl. VwGH Ra 2016/06/0018). Die Funktion sagt `ja`; die Begründung „ohne eigenes Ergebnis“ trifft nicht zu. Vorschlag: Eingabe `trasseWidmungsgemaess`
   oder Annahme im Docstring.
6. **`vollversammlungBeschlussfaehig` und erste Sitzung.** Nach § 28 Abs 10 gibt es dort noch keinen Obmann, die Behörde leitet; ohne Obmann sagt die
   Funktion `nein`. Vorschlag: im Docstring auf Sitzungen nach der Obmannwahl beschränken (auch in der Frage zur halben Stunde).
7. **`angenommen` und § 18 Abs 3.** Beschlüsse, die die Straßenbaulast berühren, brauchen die Zustimmung der zahlenden Gemeinden. `some true` heißt nur:
   Mehrheit nach § 28 Abs 7. Vorschlag: so in den Docstring.

## Klasse 3: Darstellung

8. **Befund „erlischt frühestens nach fünf, mit Verlängerung höchstens acht Jahren; private Straße drei bzw. vier (`bewilligung_braucht_beginn`)“.** Der Satz
   beweist nur ein Datumspaar ohne Verlängerung und nur § 44. Ebenso „Ausgeschiedene erhalten nach zehn Jahren nichts zurück
   (`erstattung_nach_zehn_jahren`)“: ein Zahlenbeispiel. Vorschlag: allgemeine Sätze oder „zum Beispiel“ und die Namen der weiteren Beispiele.
9. **Frage `frage_tir_mehrheit`.** „Reicht das?“ wird mit „Ja, für die Mehrheit“ beantwortet; für die Bildung reicht es allein nicht (Verkehrsbedeutung,
   Vorteil für alle, Antrag, Verhandlung nach Abs 7; bei Güterwegen Abs 9). Vorschlag: „Nein, allein nicht. Die Zustimmung genügt, aber …“.

## Klasse 4: Prosa

10. `frage_tir_erstattung`: „Sie sind vor drei Jahren und einem Tag nach Bezahlung …“ ist verdreht; richtig: „Sie sind drei Jahre und einen Tag nach
    Bezahlung … ausgeschieden.“
11. `frage_tir_nachtraegliches_ansuchen`: Die Monatsfrist läuft ab der **Zustellung**, nicht ab dem Bescheiddatum; „wurde gebaut“ passt zu § 48 Abs 2
    (Frist ab Androhung), die Untersagung zu Abs 1. Vorschlag: „wird … gebaut, der Untersagungsbescheid wurde am 10. Juni 2026 zugestellt“.
12. `frage_tir_halbe_stunde`: Die Antwort sollte mit „Nicht sofort, aber ab einer halben Stunde …“ beginnen.

## Ohne Fund

Blind gerechnete Grenztage stimmen mit dem Modell überein: Vorstellung (zwei Wochen, Ende am freien Tag), § 44 Abs 6 (10. 6. 2031; mit drei Jahren
10. 6. 2034, Samstag, bis 12. 6. offen), § 74b Abs 3 (10. 6. 2029, Sonntag; 10. 6. 2030), § 48 Abs 1 (10. 7. 2026; 31. 1. → 1. 3. 2027), § 48 Abs 3
(1. 6. → 13. 7. 2026), § 26 Abs 4, § 20 Abs 9 (rechnerisch ab Erlassung). Mehrheiten nach §§ 28 und 29, § 27 Abs 2, § 31 Abs 3, § 32 und § 46 Abs 3
entsprechen dem Wortlaut.

## Erledigung

| Fund | Behandlung |
|---|---|
| 1 Beginn der Jahresfrist § 20 Abs 9 | `gueterwegWirksam` führt die Rechtskraft als Eingabe, rechnet beide Zählungen, bei Abweichung `offen`; `## Spannungen` im Kopf |
| 2 Vorstellung im Frühjahr 2020 | `antragsfristAnhaengig` mit Neubeginn (15. Mai 2020), Beispiel ergänzt |
| 3 Frühjahr 2020 bei den übrigen Fristen | `gueterwegWirksam`, `jahresrechnungRechtzeitig`, `sitzungRechtzeitigEinberufen`, `vonAmtsWegenAufzuloesen` über `behoerdenfrist` (Lesart, im Kopf genannt) |
| 4 § 16 Abs 4 | Eingabe `landesOderGemeindestrasse` bei `aufAntragZuBilden` und `vonAmtsWegenMoeglich` (die Bildung durch Vertrag erklärt die Straße noch nicht) |
| 5 § 44 Abs 5 | als Annahme an `zuErteilen` und bei „Nicht modelliert“ genannt |
| 6 erste Sitzung § 28 Abs 10 | Docstring eingeschränkt |
| 7 § 18 Abs 3 | Docstring von `angenommen` |
| 8 Befunde aus Zahlenbeispielen | als „Zum Beispiel“ gefasst |
| 9 bis 12 Fragen | umformuliert |
