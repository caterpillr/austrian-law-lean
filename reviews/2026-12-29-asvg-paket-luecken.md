# ASVG, Paket Lücken (29. Dezember 2026, Branch `asvg-luecken`)

## Bestimmungen

| Modul | Bestimmungen |
|---|---|
| `ASVG/Richtsatz293` | § 293 |
| `ASVG/Nettoeinkommen292` | § 292 Abs 3 bis 13 |
| `ASVG/Selbstversicherung77` | § 77 (ohne Monatsbeitrag § 19a), zwei Grenzen zu § 18b |
| `ASVG/Beitraege31c73` | §§ 31c, 73, 74, 447f Abs 7 |
| `ASVG/Bescheid367` | § 367 |
| ergänzt | `AusgleichszulageAnspruch` (mit Richtsatz verbunden), `Versehrtenrente` (§ 205 Abs 3, § 205a), `Arbeitsunfall` (§ 175 Abs 2 Z 2 bis 9, § 176 Abs 3 und 4) |

Dazu `Fragen/AusgleichszulageSelbstversicherung` (8 Fragen) und zwei Befunde (`befunde/ASVG-Luecken.md`).
In `BemessungUnfall` nur Vermerke zu §§ 181b, 182.

§§ 18b und 19a sind schon in `Pflichtversicherung` und `FreiwilligeVersicherung16` modelliert (Kurzschlüssel `p18b/…`); ein erst
gebautes zweites Modell wurde wieder entfernt. Ebenso § 45 Abs 3 (`Beitragssaetze51.freieHoechstgrundlageMonat`).

## Nicht modelliert, offen

* Verrechnung zwischen Trägern, Fonds, Ländern (§ 73 Abs 2, 4, 5; § 74 Abs 5, 6; § 447f außer Abs 7): Vermerke.
* Teil 3 nicht ergänzt: §§ 136 Abs 1 und 2, 179, 181, 207 Abs 2, 333. §§ 259, 207 Kinderzuschuss und § 333 sind teils in anderen
  Modulen (Witwenpension258, Praxisfaelle/ASVGKinderzuschuss, Dienstgeberhaftung).
* §§ 45, 175, 176, 179, 181, 205 haben weiter Absätze ohne Schlüssel. In den alten Modulen `Versehrtenrente`, `Arbeitsunfall`,
  `BemessungUnfall` stehen die neuen Vermerke als Text ohne `@key`: Schlüssel hätten dort alle Paragraphen verlangt.
* Frist § 367 Abs 3 (Bescheid über die Anpassung bis Jahresende) fehlt auf der Fristen-Seite: `Beginn` hat keinen passenden Fall.

## Wortvergleich (tragende Stellen)

| Funktion | Stelle | Worte |
|---|---|---|
| `Richtsatz293.richtsatz` | § 293 Abs 1 | „erhöht sich … für jedes Kind“, nur eigene Pension |
| `Nettoeinkommen292.nettoeinkommen` | § 292 Abs 3 | Einkünfte nach Ausgleich mit Verlusten, vermindert um die Abzüge |
| `Nettoeinkommen292.angerechnet` | § 292 Abs 4 lit a bis t | Ausnahmenkatalog |
| `Nettoeinkommen292.uebergabeEinkommen` | § 292 Abs 8, 9 | 7,5 % des Richtsatzes, 120 Monate |
| `Selbstversicherung77.tragung` | § 77 Abs 5 bis 8 | „zur Gänze aus Mitteln des Bundes“ (Abs 8) |
| `Beitraege31c73.einbehalt` | § 73 Abs 1, 3 | Aufenthalt im Inland oder Abkommensstaat |
| `Beitraege31c73.beitragstage` | § 447f Abs 7 | höchstens vier Wochen je Kalenderjahr |
| `Bescheid367.bescheid` | § 367 Abs 1 | „ausdrücklich einen Bescheid verlangt“ |

## Mutation

`tools/mutiere.py` über die fünf neuen Module. Richtsatz293, Beitraege31c73, Bescheid367: kein Überlebender. Nettoeinkommen292
(7) und Selbstversicherung77 (2): alle gleichwertig, Begründung im Modul. `asvg_richtsatz_2027_aus_2026` ohne Mutant und
`pvBeitrag` ohne Killer, begründet. `bescheidBeiFolge` hat keinen gültigen Mutanten (reicht nur weiter).

## Rechtsprechung

Gelesen: OGH (Justiz) zu § 293 (alle 25 Rechtssätze), § 292 (50 von 128), § 367 (28); VwGH zu § 18b (20 von 24), § 19a (12),
2007/08/0308 zum Kostenbeitrag. Nicht abgefragt: §§ 31c, 73, 74; VfGH; zu den ergänzten Stellen in den alten Modulen nichts Neues.

## Signaturen, Ergebnisse

Neu `AusgleichszulageAnspruch.anspruchMitRichtsatz`; bestehende Signaturen und veröffentlichte Ergebnisse unverändert.

## Übersichtsseiten

`betraege`: freie Station 386,43 / 399,57 € (`Betraege/ASVGLuecken`). §§ 18b, 19a, 298, e-card, Selbstversicherungsbeitrag und
Kostenbeitrag stehen schon auf den Seiten. `vorpruefung` meldet `beitragstraeger` und `kvBeitrag` ohne Übersichtsseite: keine
Alltagsbeträge.

## Prüfungen

Bau der geänderten Module und direkten Aufrufer mit `--wfail`; `stellen --streng` für die neuen Module und
`AusgleichszulageAnspruch` ohne Fehler; `hinweise --nur-fehler` 0; `check_sources`, `zitate_gate`, `test_ris`, `test_gesetze`,
`test_rechtsprechung`, `hash_gate`, `kernlogik`, `test_uebersicht_*` OK. `zitate.py`: neue Module ohne Fund; 14 nicht gefundene
Zitate in `Arbeitsunfall` und `BemessungUnfall` an Stellen, die dieses Paket nicht geschrieben hat.

Nicht gelaufen: Gate, Vollbau, Link-Prüfung (`ApiIndex` braucht den Vollbau, `site/build.py` hier ohne Paket `markdown`).
