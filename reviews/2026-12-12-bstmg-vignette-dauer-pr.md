# Review: BStMG/Vignette, Gültigkeitstage (Beitrag auf Branch `pr/bstmg-vignette-dauer`)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`: der Abschnitt „An wie vielen Tagen jede Vignette berechtigt“
in `AustrianLawLean/BStMG/Vignette.lean` (samt Kopf: Rechtsprechung, Befund, Annahme 5), die vier neuen Fragen in
`AustrianLawLean/Fragen/Maut.lean`, die Zeile „Vignette: 60 bis 63 Tage …“ in `site/befunde.md` und die Zeile von
`BStMG/Vignette.lean` in `site/module.md`. Das frühere Review wurde vor dem eigenen Urteil nicht gelesen.

## Vorgehen

* § 11 BStMG 2002 (NOR40272738, Fassung 12. 12. 2026) über das Gate gelesen und Satz für Satz mit den Zitaten verglichen.
  Satzzählung: Satz 1 Jahresvignette, 2 Zweimonats, 3 „Die Gültigkeit endet mit Ablauf jenes Tages …“, 4 „Fehlt dieser Tag
  …“, 5 Zehntages, 6 Eintages. Alle Satzverweise und wörtlichen Zitate im neuen Abschnitt stimmen („mit Ablauf jenes Tages“,
  „während zehn aufeinanderfolgender Kalendertage“, „Gültigkeit von einem Kalendertag“, „auch im Dezember des Vorjahres und im
  Jänner des Folgejahres“, „Gültigkeitsdauer (Abs. 1 erster Satz)“ in Abs 5 Satz 2).
* Judikatur `"BStMG 2002 §11"` beim VwGH: 24 Treffer, jüngster Ra 2026/06/0105 vom 10. 7. 2026; deckt die Angabe im Kopf.
* Lean (Scratch-Datei, gelöscht): `#print axioms` für `erster_le_letzter`, `tage_jahresvignette`, `tage_zweimonats`,
  `zweimonats_klemmung`, `gueltigAm_iff_tage` zeigt nur `propext`, `Classical.choice`, `Quot.sound`; keine Ausreißer.
  `#eval` von `Vignette.tage`: 31. 1. 2028 gibt 61, 29. 12. 2027 gibt 63, 30. 12. 2027 gibt 62, 1. 1. 2000 gibt 61, Jahresvignette
  2001 gibt 427, 2028 gibt 428 (Zählung von Hand: 31 + 366 + 31).
* Richtungstest: `60 ≤ tage ≤ 63` (zwei Monate 59 bis 62 Tage nach dem Beginn plus erster Tag), Zahlenproben aller acht
  Gleichungen in `tage_zweimonats_grenzen` und `zweimonats_gleiches_ende` von Hand nachgerechnet (31. 12. bis 28. 2. = 1 + 31 + 28 = 60;
  1. 7. bis 1. 9. = 31 + 31 + 1 = 63; 31. 12. 2027 bis 29. 2. 2028 = 1 + 31 + 29 = 61; 1. 10. bis 1. 12. = 62, liegt zwischen
  60 und 63). Alle stimmen.
* Hypothesen erfüllbar: `erster_le_letzter` (Beispiel mit Zweimonats 31. 12. 2026 und Jahresvignette 2027),
  `tage_zweimonats` (Beispiel 1. 10. 2026), `zweimonats_klemmung` (31. 7. 2027), `zweimonats_ende_monoton` (30./31. 12. 2026),
  `tage_jahresvignette` (2027, 2028, 2100), `gueltigAm_iff_tage` (Zehntages 1. 12. 2026), `tage_zehntages_eintages`,
  `lesarten_weichen_ab_gdw_gueltig` und `wortlaut_strenger_gueltig` (je ein Beispiel). Jeder allgemeine Satz hat ein `example`
  auf konkreten Daten.
* Die in `erster_le_letzter` genannten Sätze (`erfasst_wortlaut_iff`, `lesarten_weichen_ab_gdw`, `lesarten_gleich_sonst`,
  `wortlaut_strenger`, `bruecke_zwei_preise`, `gilt_am_ersten_tag`) tragen tatsächlich alle die Annahme
  `h : v.erster.toTag ≤ v.letzterTag`; die Aussage „kommen ohne sie aus“ für die beiden `_gueltig`-Sätze stimmt.
* Ausgewiesene Sätze (`gueltigAm_iff_tage`, `tage_zehntages_eintages`) sind im Docstring und im Kopf als „aus der Definition“
  gekennzeichnet; nicht als Befund verkauft. Die Lesart „erster Tag ganz“ und die nicht modellierte Wirksamkeit einer digitalen
  Vignette stehen im Dateikopf, in `## Nicht modelliert`, in den Docstrings und in den Fragen.

## Funde

### Klasse 1 (verdrehte Ungleichung, Rundung): keine

### Klasse 2 (sachlicher Widerspruch): keine

### Klasse 3 (überzogene Behauptung): keine

### Klasse 4 (kleinere Unschärfen)

1. `AustrianLawLean/BStMG/Vignette.lean`, `tage_zweimonats_grenzen` und das folgende `example`: Der Docstring der
   Grenzen-Aussage endet mit „Beispiel zu `tage_zweimonats`: die ab 1. Oktober 2026 … liegt dazwischen“; das zugehörige
   `example` (60 ≤ tage ≤ 63 für 1. 10. 2026) steht aber erst nach dem Satz und hat keinen eigenen Docstring. Vorschlag: den
   Beispielsatz in einen eigenen Docstring „Beispiel zu `tage_zweimonats` …“ über das `example` setzen.
2. `AustrianLawLean/Fragen/Maut.lean`, `frage_zweimonatsvignette_jahreswechsel`: Die Frage „Gilt sie kürzer?“ wird mit „Ja“
   beantwortet, die Antwort sagt aber zuerst, dass beide am selben Tag (28. 2. 2027) enden. Gemeint ist „an weniger
   Kalendertagen“ (60 gegen 63), bewiesen ist das. Wer „kürzer“ als „früheres Ende“ liest, stolpert. Vorschlag: Frage mit
   „an weniger Kalendertagen“ formulieren.
3. `AustrianLawLean/Fragen/Maut.lean`, `frage_zweimonatsvignette_mindestens_60_tage`: Die Frage fragt „immer“, die
   Antwort beginnt mit „Ja, im Modell“ und nennt die Einschränkung (gültiges Datum ab 2000; erster Tag ganz). Das ist
   ehrlich, aber das „Ja“ stünde präziser als „Ja, für jeden ersten Gültigkeitstag ab dem Jahr 2000“ an erster Stelle.
4. `site/befunde.md`, Zeile „Vignette: 60 bis 63 Tage …“: Der Zweimonatsteil nennt „gültiges Datum ab 2000“, der letzte Satz
   („Die Jahresvignette berechtigt an 427 Tagen, im Schaltjahr an 428“) nicht die Grenze Kalenderjahr ab 2001
   (`tage_jahresvignette`, Annahme `hk`). Vorschlag: „(Kalenderjahr ab 2001)“ ergänzen.
5. Hinweis zum Umfang des Zweigs: Gegenüber `upstream/main` unterscheiden sich in `site/befunde.md` und `site/module.md`
   auch die Zeile „Zweitwohnsitzabgaben: Anpassungsverordnungen nachgerechnet“ und die Zeile von
   `LandesAbg/Wohnsitzabgaben.lean`; sie gehören nicht zu diesem Beitrag (anderes Paket auf demselben Zweig) und waren nicht
   Gegenstand dieser Prüfung.

## Ergebnis

Keine Funde der Klassen 1 bis 3, vier der Klasse 4 (Fund 5 ist nur ein Hinweis). Der Beitrag sagt in Docstrings, Kopf,
Fragen, Befunde-Zeile und Modulzeile nicht mehr, als die Sätze beweisen; alle Wortlautzitate stehen im RIS-Text von § 11 BStMG.
Die Lesarten (erster Tag ganz, Klemmregel, Beginn der digitalen Vignette) sind als Annahme gekennzeichnet. Keine Änderung an
anderen Dateien vorgenommen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 4.1 | Der Beispielsatz steht jetzt als eigener Docstring „Beispiel zu `tage_zweimonats`“ über dem `example`; der Docstring von `tage_zweimonats_grenzen` endet mit dem Schaltjahr. |
| 4.2 | Frage umformuliert: „Berechtigt sie an weniger Kalendertagen …?“; die Antwort sagt zuerst, dass beide am selben Tag enden. |
| 4.3 | Antwort beginnt mit „Ja, für jeden ersten Gültigkeitstag ab dem Jahr 2000 (ein gültiges Datum) im Modell …“. |
| 4.4 | `site/befunde.md`: „Die Jahresvignette für ein Kalenderjahr ab 2001 berechtigt …“. |
| 5 | Kein Fund: Der Beitrag bündelt zwei Vertiefungen; die Zeilen zu `LandesAbg/Wohnsitzabgaben.lean` prüft ein eigenes Review (`reviews/2026-12-12-zweitwohnsitz-staffel-grenzen-pr.md`). |
