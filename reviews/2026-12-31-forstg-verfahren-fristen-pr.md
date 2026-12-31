# Zweites Review: ForstG, Verfahren und Fristen (§§ 5, 31, 41a, 53 Abs 5, 55, 57 Abs 3, 64, 70 Abs 5, 70a, 115)

Stand 31. 12. 2026. Geprüft: `AustrianLawLean/ForstG/Feststellung.lean`, `Fristen.lean`, `Genossenschaft.lean`,
`Waldbrandkosten.lean` und `AustrianLawLean/Fragen/ForstgVerfahren.lean`. Ablauf nach
`.agents/skills/semantische-pruefung/SKILL.md`: zuerst eigene Antworten aus dem gespeicherten Gesetzestext, Fragen und Signaturen,
dann Vergleich mit dem Modell, zuletzt das erste Review (`reviews/2026-12-31-forstg-verfahren-fristen.md`). Kein Zugriff auf das RIS.

Ergebnis: Keine verdrehte Grenze und keine falsche Frist gefunden. Die Zahlen und Grenzen der §§ 41a, 70, 70a und 115 passen zum
Wortlaut. Die in der Tabelle „Erledigung“ des ersten Reviews genannten Korrekturen stehen im Code. Neu sind die folgenden Funde.

## Funde

Klasse 1: falsches Ergebnis. Klasse 2: falsche oder ungedeckte Aussage, fehlende Bedingung. Klasse 3: kleiner.

| Nr | Klasse | Stelle | Befund | Vorschlag |
|----|--------|--------|--------|-----------|
| 1 | 2 | `Feststellung.feststellung` | `waldImZeitraum := .nein`, `dauerndeRodung := .offen`, `neubewaldung := .nein`, `auflageMissachtet := .nein` ergibt `offen`. Beide Entscheidungen der offenen Frage führen zu `keinWald` (mit `.ja` über die dauernde Rodung, mit `.nein` über den Zeitablauf). Das Ergebnis steht also fest (AGENTS.md: feststehend schlägt offen). | Diesen Fall als `keinWald` führen und ein Beispiel dazu. |
| 2 | 2 | `Fristen.auszahlungRechtzeitig` | Nach § 31 Abs 8 Satz 2 tritt der Entschädigungsbescheid durch den Antrag an das Bezirksgericht außer Kraft. Rechtskraft 10. 3. 2026, Antrag im April, Zahlung 1. 6. 2026: Die Funktion sagt sicher `nein`, obwohl der Bescheid, aus dem die Zweimonatsfrist läuft, nicht mehr gilt. Abs 8 Satz 2 hat weder `@key` noch `@nicht-modelliert` und fehlt unter ‚Nicht modelliert‘; ebenso Abs 4 Satz 3 (Vorauszahlung). | Eingabe „Antrag nach Abs 8 gestellt“ (dann nicht `nein`), oder die Annahme „kein Antrag nach Abs 8“ im Docstring nennen; beide Sätze zuordnen. |
| 3 | 2 | `Fristen.anteil` | § 31 Abs 6 Satz 2: „Auch eine Begünstigung des Waldeigentümers selbst ist hiebei einzurechnen.“ Weder Docstring noch Dateikopf sagen, dass `summeVorteile` diesen Vorteil enthalten muss. Wer nur die Vorteile der Begünstigten summiert, erhält zu hohe Anteile (`anteil 100000 1 4 = some 25000`; mit einem gleich großen Vorteil des Waldeigentümers wären es 20000). | Im Docstring sagen: `summeVorteile` schließt den Vorteil des Waldeigentümers ein. |
| 4 | 3 | `Waldbrandkosten.antrag_nach_frist_nein` | Der Docstring behauptet „Ab dem ersten Werktag nach dem Ende der sechs Monate … jedenfalls verspätet“; der Satz zeigt nur ein Zahlenbeispiel (12. und 13. 1. 2027). Im Beweis steht `+kernel` doppelt. | Docstring auf das Beispiel beschränken; ein `+kernel` streichen. |
| 5 | 3 | Beispiel zu `Fristen.antragGerichtRechtzeitig` | Der Kommentar sagt „Rechtskraft am 1. März 2020“, gerechnet wird mit der Rechtskraft am 1. Oktober 2019. | Kommentar berichtigen. |
| 6 | 3 | Kopf von `Fristen`, § 57 Abs 3 | `nichtVerlorenUndUnverjaehrt` trägt `@key 10010371/p57/abs3`, aber § 57 fehlt in der Zeile ‚Fassung‘ (keine Dokumentnummer) und damit unter den Normen in `stand/`. Eine Änderung des § 57 meldet der RIS-Abgleich so nicht. | § 57 mit Dokumentnummer in den Kopf und nach `stand/`. |
| 7 | 3 | `Fragen.frage_forststrasse` | „Darf ich bauen? Ja“ folgt nur für das Forstgesetz. Die Antwort nennt nur „die anderen Regeln des Forstgesetzes“, nicht andere Vorschriften (etwa Naturschutzrecht der Länder). | „Nach dem Forstgesetz ja …; andere Vorschriften sind nicht geprüft.“ |
| 8 | 3 | `Fragen.frage_noch_wald` | „Ohne Bewilligung gerodet“ schließt eine angemeldete Rodung (§ 17a) nicht aus; der Satz setzt `dauerndeRodung := .nein`. Die Antwort nennt die Ausnahme erst nach dem „Ja“. | In die Frage: „ohne Bewilligung und ohne Anmeldung“. |

Die Ergebnisse zu den Funden 1 bis 3 sind mit `lake env lean` ausgewertet.

## Weitere geprüft

* **Grenzen aus dem Wortlaut:** § 41a Abs 3 und 5 (0,3, 3 und 30 Hektar; 24 und 48 Stunden; über 30°), § 70a Abs 1, 4 und 7,
  § 70 Abs 5, § 115 Abs 1 und 2, § 53 Abs 5, § 55 Abs 1: keine Abweichung.
* **Übergang und Geltung:** § 179 Abs 5a und Abs 11 Z 2, § 184a passen zu den Köpfen.
* **Prüfblatt, „keine Wirkung“, nachgelesen:** §§ 71 und 72 (kein Einfluss auf die Mehrheiten; § 72 Abs 3 betrifft den Inhalt
  einer Satzungsänderung, den die Genehmigung nach § 70 Abs 4 abdeckt), § 54 (Beweisregel zur Verursachung), § 116 (kein Einfluss
  auf die Fristen des § 115). Bestätigt.

## Nicht geprüft

Die Rechtsprechung wurde nicht neu abgefragt; nachgelesen ist nur der Rechtssatz Ra 2023/10/0438 (L03) und Stellen aus
Ra 2024/10/0119, 89/10/0219, 94/10/0069 und 2011/10/0047 auf den gespeicherten Seiten. Frühere Fassungen, die Texte der
COVID-19-Gesetze, § 903 ABGB, das EuFrÜb und das AVG wurden nicht nachgelesen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | `feststellung`: `keinWald`, wenn beide Ausgänge der Rodungsfrage dazu führen; Beispiel. |
| 2 | Annahme (Bescheid gilt) im Docstring von `auszahlungRechtzeitig`; Abs 4 Satz 3 und Abs 8 Satz 2 als nicht modelliert markiert. |
| 3 | Docstring von `anteil` nennt den Vorteil des Waldeigentümers. |
| 4 | Docstring auf das Beispiel zurückgenommen. |
| 5 | Kommentar berichtigt. |
| 6 | Im Kopf vermerkt, dass § 57 nicht im Stand steht. |
| 7, 8 | Fragen eingeschränkt. |
