---
titel: Wiener Tierzuchtgesetz 2021 verweist auf Paragraphen, die etwas anderes regeln
bestimmung: § 2 Abs 2, § 3 Abs 1, § 9 Abs 2, § 20 Abs 3 und § 22 Abs 2 Wiener Tierzuchtgesetz 2021
art: Verweis auf das falsche Ziel (Fehler im Landesgesetzblatt)
issue: keines
modul: AustrianLawLean/WrTZG/Besamung.lean
kurz: Tierzuchtrat, Besamungsregeln, Ausbildungen und Verordnungen: fünf Stellen nennen die falsche Paragraphennummer.
---

## Wortlaut

Geprüft an der kundgemachten Fassung im [LGBl. für Wien Nr. 48/2022](https://www.ris.bka.gv.at/Dokumente/LgblAuth/LGBLA_WI_20221104_48/LGBLA_WI_20221104_48.pdf).
Die Verweise stehen dort genauso wie im RIS. Nach dem Inhaltsverzeichnis ist der Tierzuchtrat § 15, die Verordnungsermächtigung § 17, die
Datenverarbeitung § 18.

| Stelle | Wortlaut | Was dort steht | Richtiges Ziel nach dem Inhalt |
|---|---|---|---|
| § 2 Abs 2, § 3 Abs 1 | „des Tierzuchtrates (§ 16)“ | § 16 regelt Verfahren, Überwachung und Ausnahmen. | § 15 (Tierzuchtrat) |
| § 9 Abs 2 | „nach Maßgabe der §§ 13 und 14“ | § 13 regelt die Anerkennung von Ausbildungsnachweisen, § 14 die Behörden. | vermutlich §§ 12 und 13 (Besamungstechniker und Eigenbestandsbesamer) |
| § 20 Abs 3 | „§ 13 Abs. 2 Z 1“ und „§ 13 Abs. 2 Z 2“ | § 13 hat keine Absätze. | § 12 Abs 2 Z 1 und 2 (fachliche Eignung) |
| § 22 Abs 2 | „Verordnung im Sinne des § 18“ | § 18 regelt die Datenverarbeitung. | § 17 (Verordnungen) |

## Was ungereimt ist

Die Zahlen passen um eine oder zwei Nummern nicht zum Aufbau des Gesetzes. Wie es dazu kam, ist nicht belegt; die Materialien sind nicht
gelesen. Bei § 9 Abs 2 ist das Ziel weniger sicher als bei den übrigen Stellen: Die Voraussetzungen für Besamungstechniker und
Eigenbestandsbesamer stehen in § 12, die Anerkennung von Ausbildungen in § 13.

## Was das Modell tut

`WrTZG.Besamung` wendet für die Besamung § 12 an (der nach seinem Abs 1 für Besamungstechniker und Eigenbestandsbesamer gilt) und
führt die alte Ausbildung des § 20 Abs 3 als Eingabe zur fachlichen Eignung.
