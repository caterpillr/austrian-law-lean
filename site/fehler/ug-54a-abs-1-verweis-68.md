---
titel: UG § 54a Abs 1 verweist auf § 68 Abs 1 Z 4 und Abs 2a, die es nicht gibt
bestimmung: § 54a Abs 1 Satz 2 Universitätsgesetz 2002 (UG), Erlöschen des Erweiterungsstudiums, mit § 68 UG
art: Verweis auf eine aufgehobene und auf eine nicht vorhandene Stelle
issue: keines
modul: AustrianLawLean/UG/Studienformen.lean
kurz: Das Erweiterungsstudium soll auch mit einem Erlöschen nach § 68 Abs 1 Z 4 oder Abs 2a enden; Z 4 ist aufgehoben, einen Abs 2a hat § 68 nicht.
---

## Wortlaut

§ 54a Abs 1 Satz 2 (`NOR40261556`, Fassung vom 31. Dezember 2026):

> „Erlischt die Zulassung zu dem ordentlichen Studium, dessen Erweiterung es dient, aufgrund des § 68 Abs. 1 Z 1, 2, 3, 4, 5, 7 oder 8, Abs. 2 oder 2a erlischt auch die Zulassung zum Erweiterungsstudium.“

§ 68 (`NOR40261569`, Fassung vom 31. Dezember 2026) hat in Abs 1 die Z 1, 2, 2a, 3, 5, 6, 7 und 8. Die Z 4 ist laut Anmerkung im RIS-Text durch Art 1 Z 107 BGBl. I Nr. 93/2021 aufgehoben. Die Absätze nach Abs 1 heißen 2 und 3; einen Abs 2a gibt es nicht.

## Was ungereimt ist

Zwei Teile der Aufzählung treffen nichts. Die Mindeststudienleistung, § 68 Abs 1 **Z 2a**, steht dagegen nicht in der Liste. Denkbar ist, dass mit „oder 2a“ die Z 2a gemeint war; belegt ist das nicht, und das Modell unterstellt es nicht.

## Nicht geprüft

Frühere Fassungen von § 68 (insbesondere, ob es je einen Abs 2a gab), die Materialien zu BGBl. I Nr. 50/2024 und Rechtsprechung.

## Was das Modell tut

`UG.Studienformen.Hauptgrund` kennt weder Z 4 noch Abs 2a. Bei der Mindeststudienleistung (Z 2a) antwortet `erweiterungErlischt` offen.
