# Semantische Prüfung: NÖ LVBG §§ 5, 36, 50, 58, 59, 60 Abs 1 lit e, 69 (noelvbg-offene-regeln)

Geprüft: Diff gegen den Gesetzestext (Fassung 1. 1. 2027) und RS0125343 (gespeicherte RIS-Seite). Der Wortlaut von RS0125344 wurde
gegen das Zitat in `NOeLVBG/Dienstverhinderung.lean` verglichen (keine RIS-Abfrage). Frühere Fassungen und VwGH 2001/08/0219 wurden
nicht nachgeprüft. Kein Lake-Lauf, keine Lean-Datei geändert. Keine Rechtsauskunft.

## Klasse 1 (verdrehte Ungleichung, falsche Rundung)

Keine. Nachgerechnet wurden: Rufbereitschaft, Kürzung und Rundung der Reisebeihilfe, 42-Tage-Grenzen, 37,5/12,5 % und 2 km,
Monatsfrist (15. 2. und Wochenende), 240 Monate, Ausgleichszulage, Tabelle und 5-%-Zuschlag des § 59, Abfindung, 18/24 Monate,
zehn Wochenstunden, Ausnahmelisten des § 69 Abs 2 und 5.

## Klasse 2 (Widerspruch zu Text oder Prosa)

**2.1 Dienstunfall ohne Ursachenzusammenhang** (`NOeLVBG/Gesundheit.lean`, `Voraussetzungen.unfallOderKrankheit`, Lesart zu § 58 Abs 3).
§ 31 Abs 8 Satz 2 lässt die 20 Jahre nur entfallen, „wenn die Unfähigkeit zur bisherigen Tätigkeit durch“ den Dienstunfall oder die
Berufskrankheit „verursacht wurde“. Docstring und Lesart nennen nur Anerkennung und Verschulden. Gegenbeispiel: anerkannter Unfall,
der mit der jetzigen Nichteignung nichts zu tun hat, 12 Monate Dienstzeit, Leistung durchschnittlich: `⟨12, .ja, true⟩` ergibt `.ja`,
nach dem Text gebührt nichts. Vorschlag: die Verursachung in die Beschreibung der Eingabe und in die Lesart aufnehmen.

**2.2 Frage zur Nationalrats-Kürzung antwortet bejahend, was das Modell offen lässt** (`Fragen/NOeLvbgRegeln.lean`,
`frage_noe_nationalrat_kuerzung`). Die Frage sagt nur „bekommen dafür einen Bezug“, die Antwort beginnt mit „Ja, um ein Viertel“.
Der Kopf von `Freistellung` sagt dagegen, es sei nicht entschieden, ob heutige Bezüge (etwa nach dem Bundesbezügegesetz) unter das in
Abs 7 genannte „Bezügegesetz, BGBl.Nr. 273/1972“ fallen; der Satz setzt `mandatsbezug = .ja` voraus. Vorschlag: die Voraussetzung in
die Frage selbst schreiben (Bezug im Sinn des Abs 7) oder mit „Das hängt davon ab“ antworten.

## Klasse 3 (mehr behauptet als bewiesen oder modelliert)

**3.1 Ferien und Urlaub des Bundes** (`frage_noe_lehrer_urlaub`, Docstring von `lehrer_ohne_paragraph44`). „Sinngemäß gilt die Regelung
über Ferien und Urlaub des Bundes (§ 69 Abs 2 und 3)“ bzw. „§ 47 VBG 1948“: Der Text trägt das, aber § 69 Abs 3 steht unter
„Nicht modelliert“, und der Satz beweist nur, dass § 44 nicht gilt. Vorschlag: den zweiten Halbsatz als nicht gerechnet kennzeichnen.

## Klasse 4 (kleinere Unschärfen)

- `angebotspflicht`: Der Docstring nennt einen Parameter `keineAufgabenBewiesen`, den es nicht gibt (stehen gebliebenes Fragment), und
  `zumutbareAufgaben` statt `kannZumutbareAufgaben`.
- Geltungsbeginn in `Gesundheit`: „Die Funktionen mit Datum geben vor 2015 `none`“; `erfuellt` gibt `.offen`.
- `bezuege`: Der Docstring sagt nicht, dass Abs 7 nicht für die nach Abs 5 Freigestellten gilt (für sie Abs 8, `freigestelltBezug`).
- `freigestelltBezug`: Dass die ausgenommenen Ansprüche in den Deckel „gemäß Abs. 7“ eingerechnet werden, fehlt unter `## Lesarten`.
- `Nebengebuehren`: § 36 Abs 10 Satz 1 (Urlaub mit Bezügen berührt die Reisebeihilfe nicht) fehlt, auch unter „Nicht modelliert“.
  `Fruehere` fasst nur eine frühere Verhinderung; bei einer Kette muss der Aufrufer die Tage summieren, das steht nirgends.
- `einschraenkungGilt`: Dass am folgenden Monatsersten selbst die Einschränkung nicht mehr gilt („bis zu“ als ausschließend), ist eine
  Lesart und steht nicht unter `## Lesarten`.
- `APneu.md`, letzter Punkt: Die Überschrift „Wer keine andere Arbeit anbietet, kann die Jahresfrist verlieren“ lässt offen, wer gemeint
  ist; besser „Bietet das Land keine andere Arbeit an, kann es sich auf die Jahresfrist vielleicht nicht berufen“. Das Recht, eine andere
  Arbeit zu verlangen (§ 58 Abs 1), haben nicht nur Unkündbare; der Satz schränkt es unnötig ein. Die Voraussetzungen aus RS0125344
  sind im Text vollständig.
- RS0125344 ist nun zweimal modelliert (`Gesundheit.berufungAufFristablauf`, `Dienstverhinderung.Langzeit.berufungAufFristVerwehrt`),
  ohne Verweis aufeinander.

## Ohne Befund

§ 5 Abs 2 bis 4 und 6 (Dienstzweige, Fristen), § 36 Abs 2, 4, 9, 11 bis 13, § 50 Abs 1 bis 5, 7, 8 Satz 2 und 11, § 58 Abs 1 und 4,
§ 59 Abs 1 bis 5, § 60 Abs 1 lit e, § 69 Abs 2, 4, 5 mit § 71 Abs 10, Zitat RS0125343.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| Klasse 2.1 | Ursächlichkeit nach § 31 Abs 8 Satz 2 in Eingabe und Lesart. |
| Klasse 2.2 | Frage nennt den Bezug im Sinn des § 50 Abs 7. |
| Klasse 3.1 | Zweiter Halbsatz als nicht gerechnet gekennzeichnet. |
| Klasse 4 | Docstrings, Lesarten, ‚Nicht modelliert‘ und Überschrift des Befunds berichtigt. Der doppelte Rechtssatz RS0125344 bleibt in zwei Modulen (altes Recht, verschiedene Fragen). |
