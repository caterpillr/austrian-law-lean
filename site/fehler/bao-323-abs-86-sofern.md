---
titel: BAO § 323 Abs 86 sagt ‚sofern‘ der neue Tatbestand erfüllt ist, gemeint ist wohl ‚sofern nicht‘
bestimmung: § 323 Abs 86 Satz 2 Bundesabgabenordnung (BAO), in der Fassung BGBl. I Nr. 97/2025
art: Redaktionsversehen (mutmaßlich fehlt eine Verneinung)
issue: keines
modul: AustrianLawLean/BAO/Zustaendigkeit49.lean
kurz: Seit 2026 ist man erst ab mehr als 12,5 Millionen Euro Umsatz ein Großbetrieb. Nach der Übergangsregel wechseln aber dem Wortlaut nach gerade jene zum Finanzamt Österreich, die die neue Grenze erfüllen. Gemeint sind wohl die anderen.
---

## Wortlaut

> „Das Finanzamt Österreich tritt mit 1. Jänner 2026 an die Stelle des zum 31. Dezember 2025 zuständig gewesenen Finanzamtes für Großbetriebe, sofern der Tatbestand des § 61 Abs. 1 Z 1 oder 2, in der Fassung des Bundesgesetzes BGBl. I Nr. 97/2025, zum Stichtag 31. Dezember 2025 erfüllt ist.“

So steht es im authentischen Bundesgesetzblatt ([BGBl. I Nr. 97/2025](https://www.ris.bka.gv.at/Dokumente/BgblAuth/BGBLA_2025_I_97/BGBLA_2025_I_97.pdf)) und in der Fassung im RIS (`NOR40279883`). Der Fehler liegt also nicht im RIS.

## Was ungereimt ist

§ 61 Abs 1 Z 1 und 2 beschreibt, wer zum Finanzamt für Großbetriebe gehört. Die Grenze wurde auf mehr als 12,5 Millionen Euro angehoben. Wer sie erfüllt, bleibt Großbetrieb. An das Finanzamt Österreich müssten die gehen, die sie nicht erfüllen. Der Satz sagt das Gegenteil.

## Aussage der Materialien

ErläutRV 294 BlgNR XXVIII. GP, zu § 61 Abs 1 Z 1 und 2 und § 323 Abs 86: ‚Durch die Erhöhung des Zuständigkeitsgrenze des Finanzamtes für Großbetriebe kommt es zu einer Abtretung von rund 700 Steuernummern an das Finanzamt Österreich.‘ Abgetreten werden kann nur, wer die höhere Grenze nicht mehr erreicht. Zum Wort ‚sofern‘ sagen die Materialien nichts. Schon die Regierungsvorlage hatte denselben Wortlaut.

Ob jemand den Satz anders lesen kann, ist nicht durch Rechtsprechung geklärt; danach wurde nicht gesucht.

## Was das Modell tut

`BAO.Zustaendigkeit49` rechnet, wer ab 2026 nach der neuen Grenze Großbetrieb ist (`grossbetrieb`). Den Übergang laufender Verfahren von einem Amt zum anderen rechnet es nicht.
