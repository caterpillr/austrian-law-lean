---
titel: WKG § 122 Abs 9: „eine Umlage nach Abs. 7“, gemeint ist Abs 8
bestimmung: § 122 Abs 9 Wirtschaftskammergesetz 1998 (WKG)
art: Verweis auf das falsche Ziel (Verweis bei der Neuzählung nur zur Hälfte mitgenommen)
issue: keines
modul: AustrianLawLean/WKG/Kammerumlage.lean
kurz: Im selben Absatz heißt es „eine Umlage nach Abs. 7“ und „Abs. 8 ist mit der Maßgabe anzuwenden“; seit 2019 ist Abs 7 die Überweisung.
---

## Wortlaut vorher

Fassung vom 31. Dezember 2018 (`NOR40152463`):

> § 122 Abs. 8: „Die Bundeskammer kann zur Bedeckung ihrer Aufwendungen eine Umlage nach Abs. 7 festlegen. Abs. 7 ist mit der Maßgabe anzuwenden, dass die Umlage 0,15 vH der dort angeführten Beitragsgrundlage nicht übersteigen darf.“

> § 122 Abs. 7: „Die Landeskammern können zur Bedeckung ihrer Aufwendungen festlegen, dass die Kammermitglieder eine weitere Umlage zu entrichten haben. […]“

Beide Verweise trafen die Umlage der Landeskammern.

## Wortlaut nachher

Seit 1. Jänner 2019 (Fassungen vom 1. 1. 2019, 1. 1. 2020, 1. 1. 2024 und heute: `NOR40193339`):

> § 122 Abs. 9: „Die Bundeskammer kann zur Bedeckung ihrer Aufwendungen eine Umlage nach **Abs. 7** festlegen. **Abs. 8** ist mit der Maßgabe anzuwenden, dass die Umlage 0,15 vH der dort angeführten Beitragsgrundlage nicht übersteigen darf.“

> § 122 Abs. 7: „Die Umlage gemäß Abs. 1, 2 und 3 ist von den Abgabenbehörden des Bundes an die Bundeskammer zu überweisen. […]“ Abs. 8: „Die Landeskammern können zur Bedeckung ihrer Aufwendungen festlegen, dass die Kammermitglieder eine weitere Umlage zu entrichten haben. […]“

## Was ungereimt ist

Ein neuer Abs 7 (die Überweisung der Umlage an die Bundeskammer) hat die Absätze verschoben: Die Umlage der Landeskammern steht jetzt in Abs 8, die der Bundeskammer in Abs 9. Im zweiten Satz von Abs 9 wurde der Verweis mitgenommen („Abs. 8 ist … anzuwenden“), im ersten Satz nicht: Die Bundeskammer kann eine „Umlage nach Abs. 7“ festlegen, aber Abs 7 regelt keine festlegbare Umlage, sondern eine Überweisung. Dass die Umlage nach Abs 8 gemeint ist, ergibt sich aus dem zweiten Satz im selben Absatz und aus der Fassung von 2018.

## Aussage der Materialien

Nicht durchgesehen; in den Lean-Modulen steht dazu nichts. Rechtsprechung zu dieser Verweisfrage: keine gefunden (VwGH-Abfrage zu WKG § 122: 15 Treffer, zehn gelesen, keiner zum Verweis).

## Was das Modell tut

`WKG.Kammerumlage` liest den ersten Satz als Verweis auf die Umlage 2 der Landeskammern (Lesart nach der früheren Zählung) und rechnet mit der Höchstgrenze von 0,15 vH für die Bundeskammer (`WKG.Kammerumlage.ku2_hoechst_bund`; im Gegensatz zu 0,29 vH für die Landeskammer, `WKG.Kammerumlage.ku2_hoechst_land`). Verweis auf die Spannung „Abs 9 verweist auf ‚Abs. 7‘, gemeint ist Abs 8“ im Kopf des Moduls. Ein Issue gibt es noch nicht; die Schwesterstelle ist [§ 1 Z 7 NeuFöG](fehler/neufoeg-1-z-7-wkg-122.html).
