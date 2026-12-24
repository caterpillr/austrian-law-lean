---
titel: UbG § 40f Abs 2 verweist für die Betreuungsbemühung auf § 32b Abs 1, sie steht in Abs 3
bestimmung: § 40f Abs 2 Unterbringungsgesetz (UbG)
art: Verweis auf das falsche Ziel
issue: keines
modul: AustrianLawLean/UbG/MinderjaehrigeDaten.lean
kurz: Bei Minderjährigen ist die Kinder- und Jugendhilfe anzuhören, wenn sich die Abteilung um Betreuung außerhalb bemüht. Das Gesetz verweist dafür auf den Absatz über das Gespräch statt auf den über die Betreuungsbemühung.
---

## Wortlaut

§ 40f Abs 2 UbG (`NOR40254153`): „Der Abteilungsleiter hat im Rahmen seiner Bemühung um eine angemessene soziale und psychiatrische Betreuung des Minderjährigen außerhalb der psychiatrischen Abteilung (§ 10 Abs. 5 und § 32b Abs. 1), soweit dies zweckmäßig und verhältnismäßig ist, den Kinder- und Jugendhilfeträger anzuhören.“

## Was ungereimt ist

Die Betreuungsbemühung steht nicht in § 32b Abs 1 (dort geht es um das Gespräch), sondern in § 32b Abs 3. In § 39c Abs 3, der denselben Verweis enthielt, hat BGBl. I Nr. 77/2023 ihn auf Abs 3 berichtigt, in § 40f Abs 2 nicht. Eine Gegenlesart ist denkbar: Die Erläuterungen (ErläutRV 1527 BlgNR 27. GP) nennen beim § 40f für die Entlassung selbst § 32b Abs 1.

## Folge

Vermutlich keine: Die Worte beschreiben die Betreuungsbemühung, und § 10 Abs 5 steht richtig daneben.

## Was das Modell tut

`UbG.MinderjaehrigeDaten.jugendhilfeAnhoeren` rechnet die Anhörung nach dem Wort, unabhängig vom Verweis.
