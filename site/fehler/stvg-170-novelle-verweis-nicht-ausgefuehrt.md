---
titel: StVG § 170 blieb bei der Strafvollzugsnovelle 2026 unverändert, obwohl er geändert werden sollte
bestimmung: § 170 Strafvollzugsgesetz (StVG), Regeln der Strafhaft in der Anstalt für entwöhnungsbedürftige Rechtsbrecher
art: Verweis auf Paragraphen (Änderungsanordnung nicht ausführbar)
issue: keines
modul: AustrianLawLean/StVG/MassnahmenVerweisung.lean
kurz: Die Novelle wollte in den §§ 167 und 170 dieselbe Aufzählung ersetzen; die alte Wendung steht in § 170 aber anders, daher gilt dort die alte Aufzählung weiter.
---

## Wortlaut vorher und nachher

§ 170 (`NOR12028334`), unverändert:

> „Soweit die §§ 168 und 169 nichts anderes bestimmen, gelten die §§ 20 bis 129, 131 bis 135, 144 bis 150 und 152 dem Sinne nach.“

Art 1 Z 79 der Strafvollzugsnovelle 2026 (BGBl. I Nr. 91/2026) ordnete an, in den §§ 167 Abs 1 und 170 die Wendung „§§ 20 bis 129, 131 bis 135, 146 bis 150 und 152“ durch eine neue Aufzählung zu ersetzen. In § 170 steht „144 bis 150“ statt „146 bis 150“. Die Anmerkung des RIS dazu lautet: die Anordnung „konnte nicht durchgeführt werden“. Für die Anstalt für gefährliche Rückfallstäter (§ 178) gab es eine eigene Anordnung (Z 80), die durchgeführt wurde.

§ 181 Abs 34 setzt § 170 außerdem ausdrücklich „in der Fassung des Bundesgesetzes BGBl. I Nr. 91/2026“ mit 1. November 2026 in Kraft. Geändert wurde der Text dort aber nicht.

## Was ungereimt ist

Liest man den Wortlaut, gilt für die Entwöhnungsanstalt damit weiter: § 127 Abs 2a (Absehen von der Trennung) ist nicht ausgenommen, §§ 133a und 133b liegen in der Aufzählung „131 bis 135“, und der neue § 152b ist nicht genannt. In den Nachbarbestimmungen (§§ 167 und 178) ist es umgekehrt. Ob das gewollt war, sagt der Wortlaut nicht. Ein Gericht könnte den Fehler auch als Redaktionsversehen behandeln und § 170 so lesen, wie es die Novelle wollte; dazu gibt es noch keine Entscheidung.

## Rechtsprechung

Keine Entscheidung zu dieser Frage gefunden (RIS Justiz unter der Norm „StVG §170“: 0 Treffer; VwGH und VfGH nicht abgefragt).

## Was das Modell tut

Die Funktion `gilt` im Modul `StVG.MassnahmenVerweisung` rechnet § 170 mit seiner unveränderten Aufzählung; der Satz `entwoehnungGiltUnveraendert` zeigt den Unterschied. Das Modell ändert den Gesetzestext nicht.
