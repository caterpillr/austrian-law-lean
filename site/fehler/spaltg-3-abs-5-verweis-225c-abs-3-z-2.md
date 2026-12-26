---
titel: SpaltG § 3 Abs 5 verweist auf eine Ziffer, die seit 2011 aufgehoben ist
bestimmung: § 3 Abs 5 Spaltungsgesetz (SpaltG)
art: Verweis ins Leere
issue: keines
modul: AustrianLawLean/SpaltG/Spaltungsplan.lean
kurz: Schadenersatz vom Vorstand sollen nur Gesellschafter bekommen, die § 225c Abs 3 Z 2 erfüllen. Diese Ziffer gibt es seit 10. November 2011 nicht mehr.
---

## Wortlaut

§ 3 Abs 5 Satz 3 SpaltG (`NOR40130166`): „Anspruchsberechtigt sind die Anteilsinhaber, die die Voraussetzungen gemäß § 225c Abs. 3 Z 2 erfüllen.“

Gemeint ist § 225c des Aktiengesetzes. Das Gesetz steht nicht dabei; das Spaltungsgesetz selbst hat nur 19 Paragraphen.

## Was ungereimt ist

§ 225c Abs 3 Z 2 AktG verlangte eine Mindestbeteiligung: ein Prozent des Grundkapitals oder einen Anteil von 70.000 Euro. Der Verfassungsgerichtshof hat die Ziffer 2011 aufgehoben (G 175/10, BGBl. I Nr. 98/2011). § 3 Abs 5 SpaltG verweist weiter auf sie.

## Harmlose Erklärung

Der Verweis kann starr gemeint sein: Dann gilt für § 3 Abs 5 weiter die Grenze, wie sie bis 2011 in § 225c Abs 3 Z 2 AktG stand. So gelesen fehlt nichts. Dass „AktG“ nicht dabeisteht, war schon in der Stammfassung so (`NOR12038572`, BGBl. Nr. 304/1996). Der Text ist also so kundgemacht; er wurde nach der Aufhebung nur nicht angepasst.

## Folge

Wer genug Anteile für die alte Grenze hat, kann Schadenersatz verlangen. Für alle anderen ist es unklar: Ohne die Ziffer gibt es keine Voraussetzung mehr, die sie erfüllen könnten.

## Rechtsprechung

Nicht gefunden (RIS, Justiz, VwGH und VfGH, Abfrage nach §§ 1 bis 19 SpaltG, 25. Dezember 2026).

## Was das Modell tut

`SpaltG.Spaltungsplan.ersatzberechtigt` sagt für kleine Beteiligungen `offen` (`spaltg_organhaftung_wer`).
