# USA, Kanada und Italien: das Recht eines ganzen Landes

[← Verwandte Projekte](verwandte.md)

Anfang Dezember 2026 sind drei Projekte erschienen, die das Recht eines ganzen Landes in Lean erfassen. Sie suchen vor allem
nach Fehlern im Text, etwa Verweisen auf Paragraphen, die es nicht mehr gibt.
[Was hier anders ist](verwandte.md#was-anders-ist). Alle Zahlen stammen von den Projekten, Stand 9. 12. 2026.

## USA

**[lexifina/lean-us-law](https://github.com/lexifina/lean-us-law)** ist das Vorbild der beiden anderen: das geltende
Bundesrecht mit 3,2 Millionen Bestimmungen, dazu 27 Bundesstaaten. Das Projekt meldet 65 288 Fehler. 26 199 davon sind in Lean
bewiesen, die übrigen maschinell oder beim Lesen gefunden.
[Beitrag dazu (englisch)](https://lexifina.com/blog/logical-errors-in-us-law)

## Kanada

**[richardsondx/lean-canadian-law](https://github.com/richardsondx/lean-canadian-law)** umfasst alle konsolidierten
Bundesgesetze und Verordnungen, englisch und französisch (11 748 Rechtsakte). 132 Verweise ins Leere sind bewiesen. Bemerkenswert:

* Das Projekt misst an Stichproben, wie oft seine Prüfungen richtig liegen, und veröffentlicht das Ergebnis.
* Nach Kritik an der ersten Fassung stehen alte und neue Zahlen [nebeneinander](https://github.com/richardsondx/lean-canadian-law/blob/main/CORRECTIONS.md).
* Ein Budgetgesetz wurde vor dem Beschluss geprüft: Passen seine 276 Änderungen zum geltenden Text?

## Italien

**[dg996/dvns-law](https://github.com/dg996/dvns-law)** erfasst staatliches Recht seit 1861 und Regionalrecht, zusammen
245 190 Rechtsakte. Geprüft wird eine Regel: Ein Verweis muss auf eine Bestimmung zeigen, die es gibt und die gilt.
1 658 Fehler sind veröffentlicht. Dazu kommen Textprüfungen, etwa auf unmögliche Daten wie den 31. April.
[Seite des Projekts (italienisch)](https://dovevannoinostrisoldi.com/studi/dvns-law)

[← Verwandte Projekte](verwandte.md)
