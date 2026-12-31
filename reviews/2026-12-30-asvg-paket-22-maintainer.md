# ASVG Paket 22: Endkontrolle

Zum Review `2026-12-30-asvg-paket-22-review.md` und zur Nacharbeit `2026-12-30-asvg-paket-22-fixes.md`.

## Gelesen

Der ganze Diff der Nacharbeit (Module, Fragen, Beiträge der Übersichtsseiten, Stand).

## Am Normtext verglichen

- § 645 Abs 4 ASVG: Ausnahme nur für den Pensionsbezug, Stichtag 31. Juli 2009.
- § 617 Abs 13 ASVG: Altersstufen, Beitragsmonate, Zählweise, Schlussteil samt Verweis auf § 15 Abs 4 Z 1 APG.
- § 607 Abs 2 Z 2, Abs 12 und Abs 14 ASVG: Ende des § 253b, Jahrgänge und 120 Monate Schwerarbeit.
- § 632 Abs 5 ASVG: nur Alterspensionen, Stichtag nach dem 31. Dezember 2003 und vor dem 1. Juli 2007, auf Antrag.
- §§ 1 Abs 3, 5 Abs 2, 16 Abs 3 APG: 0,35 % je Monat, nur ab 1955 Geborene.

## Bestätigt

Alle Funde des Reviews sind behoben. Selbst berichtigt: ein fehlendes Komma im Kopf von `Langzeitversicherte617.lean`.

## Nicht nachgelesen

Die übrigen Absätze des Pakets, § 607 Abs 11 und 16, § 628 Abs 3, § 253b in der Fassung 2003, Rechtsprechung.

## Offen

- Der Abschlag für ab 1955 Geborene folgt nur aus dem Wortlaut der §§ 1, 5 und 16 APG. § 617 Abs 13 verweist auf § 15 Abs 4 Z 1 APG in einer nicht gelesenen Fassung.
- `anspruch` rechnet mit Geburt am Monatsersten; für andere Geburtstage gibt `fruehesterStichtag` den Monat.

## Gate

Volles Gate am 30. Dezember 2026 auf `91a05a8fc`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
