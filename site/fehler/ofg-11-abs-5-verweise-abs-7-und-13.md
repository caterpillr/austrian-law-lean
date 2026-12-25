---
titel: § 11 Abs 5 Opferfürsorgegesetz verweist auf Absätze, die es so nicht mehr gibt
bestimmung: § 11 Abs 5 Opferfürsorgegesetz (OFG)
art: Verweis auf das falsche Ziel und ins Leere (Absätze 2005 neu gezählt, Verweise nicht nachgezogen)
issue: keines
modul: AustrianLawLean/OFG/Rentenfuersorge.lean
kurz: Die Unterhaltsrente für Opfer verweist zweimal auf Absätze, die seit 2005 anders heißen. Einmal steht die gemeinte Regel jetzt woanders, einmal gibt es sie nicht mehr. Wie viel ein alleinstehendes Opfer ohne Opferrente mit eigenem Einkommen bekommt, sagt das Gesetz damit nicht.
---

## Wortlaut

* **§ 11 Abs 5 Satz 1 OFG** (`NOR40170130`): „Inhaber einer Amtsbescheinigung haben zur Sicherung des Lebensunterhaltes Anspruch auf Unterhaltsrente, auf die das Einkommen gemäß Abs. 13 anzurechnen ist.“
* **§ 11 Abs 5, Schlussteil:** „Besitzt jedoch ein alleinstehendes Opfer nach lit. a keinen Anspruch auf Opferrente, ist die Unterhaltsrente insoweit zu leisten, als das Einkommen des Opfers die sich aus Abs. 7 zweiter Satz ergebende Einkommensgrenze nicht erreicht. Abs. 7 letzter Satz ist in diesem Fall anzuwenden.“

Heute regelt Abs 13 den Anspruch ohne österreichische Staatsbürgerschaft, die Anrechnung steht in Abs 12. Der geltende Abs 7 hat nur einen Satz über Unterhaltsrente und Zulagen.

## Was 2005 geändert wurde

Mit BGBl. I Nr. 86/2005 (Novellierungsanordnungen 5 und 6, seit 1. Juli 2005) heißt es:

* „§ 11 Abs. 7 entfällt.“
* „Die bisherigen Abs. 8 bis 14 des § 11 erhalten die Absatzbezeichnung ‚(7)‘ bis ‚(13)‘.“

Der alte Abs 7 (`NOR40065056`) regelte eine Beihilfe mit einer höheren Einkommensgrenze und einem Mindestbetrag. Der alte Abs 13 regelte das Einkommen. § 11 Abs 5 wurde nicht angepasst.

## Was daraus folgt

Gemeint ist beim ersten Verweis offenbar die Anrechnung, die jetzt in Abs 12 steht. Beim zweiten Verweis gibt es die Regel nicht mehr. Ohne jedes Einkommen ist das egal: Dann gebührt die volle Rente. Mit eigenem Einkommen ist offen, welche Grenze gilt.

Rechtsprechung zu diesen Verweisen: nicht gesucht. Die Materialien zur Novelle 2005 sind nicht geprüft.

## Was das Modell tut

Es rechnet die Anrechnung nach Abs 12. Für das alleinstehende Opfer ohne Opferrente gibt `OFG.Rentenfuersorge.unterhaltsrenteZehntel` ohne Einkommen den vollen Betrag und mit Einkommen keinen.
