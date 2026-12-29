---
titel: ASVG § 284c ersetzt in § 261c einen Prozentsatz, den es dort nicht mehr gibt
bestimmung: § 284c Allgemeines Sozialversicherungsgesetz
art: veralteter Verweis
issue: keines
modul: AustrianLawLean/ASVG/Knappschaft275.lean
kurz: § 284c ersetzt den Prozentsatz 91,76 in § 261c; dort steht heute 94,28.
---

## Wortlaut vorher und nachher

§ 284c ASVG (`NOR40049750`), heute geltend:

> „Für die Erhöhung der Knappschaftsalterspension bei Aufschub der Geltendmachung des Anspruches ist § 261c so anzuwenden, dass an die Stelle des Prozentsatzes von 91,76 der Prozentsatz von 99,79 tritt.“

§ 261c Abs 1 ASVG hat in der früheren Fassung `NOR40049423` die Obergrenze 91,76 % genannt. Heute heißt es dort:

> „darf höchstens 94,28% der höchsten zur Anwendung kommenden Bemessungsgrundlage (§§ 238 Abs. 1, 239 Abs. 1, 241) betragen.“

## Was ungereimt ist

Die frühere Fassung galt bis Ende 2023; für Stichtage bis dahin ist die Ersetzung eindeutig. Außerdem hält § 607 Abs 7 ASVG für Personen,
die die Anspruchsvoraussetzungen spätestens am 31. Dezember 2003 erfüllt haben, §§ 261c und 284c in der Fassung dieses Tages aufrecht, sofern
das günstiger ist. Ab 2024 greift die Ersetzung in § 284c nach dem Wortlaut nicht mehr, weil es die Zahl 91,76 in § 261c nicht mehr gibt. Offen bleibt, ob für die knappschaftliche Pension die allgemeine Obergrenze von 94,28 % gilt oder weiter eine höhere.

## Aussage der Materialien

Die Materialien zur Änderung des § 261c sind nicht gelesen.

Rechtsprechung: Zu § 284c gab es am 29. Dezember 2026 in den Rechtssätzen der Justiz keinen Treffer; Entscheidungstexte, VwGH und VfGH sind nicht durchsucht.

## Was das Modell tut

`ASVG.Knappschaft275.aufschubDeckel` setzt für Stichtage 2004 bis 2023 die Obergrenze 99,79 % an. Ab 2024 rechnet es beide Lesarten und gibt
nur dann einen Betrag aus, wenn sie gleich sind. Vor 2004 und in Altfällen nach § 607 Abs 7 gibt es keinen Betrag.
