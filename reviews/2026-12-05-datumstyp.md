# Semantisches Review vom 5. Dezember 2026: gemeinsamer Datumstyp (Issue #82)

Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md` und `AGENTS.md` Abschnitt 3. Gegenstand: der noch nicht
committete Umbau (neu `Grundlagen/Datum.lean`, gelöscht `WG/Zeit.lean`; `AVG.Fristen.Datum` und `WEG.Frist.Tag`
jetzt `abbrev` auf `Grundlagen.Datum`; Anpassungen in `APSG/`, `AVG/`, `AlVG/`, `BAO/`, `FinStrG/`, `IFG/`, `TSchG/`,
`VoBG/`, `WEG/`, `WG/`, `ZDG/` und den Fällen/Fragen). Zeilenangaben beziehen sich auf den Stand vor den Korrekturen
unten, soweit nichts anderes steht. Es wurde kein Beweis geändert und keine Aussage abgeschwächt.

Werkzeuge: `git diff -U0` über alle 26 Dateien gelesen; Testdateien in `paket/tmp-review-datum/` (mit `-M 2048`, am
Ende gelöscht): `#eval` der Randfälle, ein Durchlauf aller 182 987 Tage von 2000 bis 2500 (`toTag d = t`,
`ofTag t = d`, `gueltig`, `wochentag` über `folgetag` fortgeschaltet), unabhängiger Vergleich mit Python
(`datetime.weekday`, Tagesabstand). Gate danach: `lake build AustrianLawLean --wfail` grün (1211 Jobs),
`verify/check_sources.sh | grep -v '^OK'` leer, `verify/Axioms.lean` OK (72 274 Deklarationen, nur
`propext`, `Classical.choice`, `Quot.sound`).

## 1. `Grundlagen/Datum.lean` gegen den Kalender

Alle Randfälle stimmen (Ausgabe des `#eval`, Gegenprobe Python):

| Fall | Ergebnis |
|---|---|
| 1. 1. 2000 | `toTag` 0, `wochentag` 5 (Samstag), `ofTag 0` = 1. 1. 2000 |
| 29. 2. 2000 | `toTag` 59, `ofTag 59` = 29. 2. 2000, `ofTag 60` = 1. 3. 2000 |
| 29. 2. 2024 | `toTag` 8825 (Python: 8825), Wochentag 3 = Donnerstag (Python: 3), `ofTag` ergibt das Datum zurück |
| 28. 2. 2100 | `folgetag` und `ofTag (toTag + 1)`: 1. 3. 2100 (2100 ist kein Schaltjahr); 1. 3. 2100 ist Montag (Python: Montag) |
| 31. 12. 2023 / 2100 | `folgetag`: 1. 1. 2024 / 1. 1. 2101; `vortag ⟨2024,1,1⟩` = 31. 12. 2023, `vortag ⟨2100,3,1⟩` = 28. 2. 2100, `vortag ⟨2024,3,1⟩` = 29. 2. 2024 |
| `plusMonate` | 31. 1. 2023 + 1 = 28. 2. 2023; 31. 1. 2024 + 1 = 29. 2. 2024; 29. 2. 2024 + 12 = 28. 2. 2025; 31. 12. 2024 + 2 = 28. 2. 2025; 30. 11. 2024 + 15 = 28. 2. 2026; `plusJahre ⟨2024,2,29⟩ 4` = 29. 2. 2028 |
| 5. 12. 2026 / 29. 2. 2400 | Samstag / Dienstag, wie Python |

* `tageVorJahr` ist die richtige geschlossene Formel (Schaltjahre in `[2000, j)` mit `y = j - 2000`: `⌈y/4⌉ - ⌈y/100⌉ +
  ⌈y/400⌉`); `tageVorMonat` ist für `m ≥ 3` um den Schalttag erhöht; `toTag` stimmt über alle 182 987 Tage von 2000 bis
  2500 mit dem fortgeschalteten `folgetag` überein, `ofTag (toTag d) = d` ebenso.
* Richtung und Quantoren der Sätze stimmen: `toTag_lt` (`lt a b` → `toTag a < toTag b`, Hypothesen `gueltig a`,
  `gueltig b`, `2000 ≤ a.jahr`; für `b` folgt Jahr ≥ 2000 aus `lt`), `toTag_folgetag` (`+ 1`, mit `gueltig` und Jahr ≥ 2000),
  `plusMonate_klemmt` (gültig und `tag ≤ d.tag`, für beliebiges `n`), `vortag_folgetag` (nur `gueltig`, kein Jahr nötig).
  Die Befunde im Dateikopf behaupten genau das; die nicht bewiesene allgemeine Umkehrung `ofTag (toTag d) = d` ist im Kopf
  ehrlich als Test, nicht als Beweis ausgewiesen.

### Klasse 4: Dateikopf nennt `decide`-Prüfungen von `ofTag`, die es nicht gab
`Grundlagen/Datum.lean:38-41` (Kopf, „Umkehrung `ofTag`“) behauptet: „hier nur die Prüfung an Randfällen mit `decide`
(unten: Monatsende, Jahresende, 28. und 29. Februar … das Jahr 2100 … und 2400)“. Die `example`s am Dateiende
(früher Zeile 377 bis 382) prüften nur `toTag` und `wochentag`; `ofTag`, `folgetag`, `vortag`, `plusMonate` und
`plusJahre` hatten dort kein einziges Beispiel (das `ofTag`-Beispiel stand nur in `BAO/Fristen.lean`, 2000 bis 2028,
dort nicht 2100/2400). Gegenbeispiel zur Behauptung: eine Änderung der Klemmregel in `plusMonate` oder der
Jahresberichtigung in `ofTag` hätte `Grundlagen/Datum.lean` nicht rot gemacht. Aus `WG/Zeit.lean` fehlten außerdem
die Beispiele `plusMonate ⟨2027,1,31⟩ 1` und `vortag` (die dort `decide` hatte).

## 2. Inhaltsgleichheit der Nutzer

Kein Satz abgeschwächt, kein Satz entfernt: Im Diff (`git diff -U0`) steht kein gelöschtes `theorem`/`example` außer den
drei `example`s in `WG/Zeit.lean` (Klasse 4 oben, jetzt in `Datum.lean`) und den `Lebensalter.lean`-Sätzen
`le_iff_schluessel`, `lt_iff_schluessel`, die unverändert nach `Datum.lean` gezogen wurden (Beweise gleich). Im Einzelnen:

* **`TSchG/Hundehaltung.lean`:** Die Sätze `ohne_kurs_nicht_erfuellt`, `vor_stichtag_nicht_erforderlich`,
  `praxiseinheit_nur_ab_sechs_monaten`, `meldung_frist` haben dieselbe Aussage; `stichtag ≤ a` wurde zu
  `le stichtag a = true`, die Variablen sind jetzt `Datum` statt `Nat` (präziser, nicht schwächer). Die Annahme
  „Klemmregel statt `+100`/`+10000`“ ist im Kopf (Zeile 51 bis 54) begründet und stimmt: Für gültige Daten liegt kein Tag
  zwischen dem Monatsletzten und dem nicht vorhandenen Tag (z. B. `20260231`).
* **`AlVG/Weiterbildungsgeld.lean`:** `rechtslage_nach_aufhebung`, `rechtslage_bis_ende` gleichwertig
  (`lt letzterGeltungstag zeitraum = true`, `le … = true`; Beweis über `le_eq_false_of_lt`). Beispiele mit Datumsliteralen
  1:1 übertragen (Randtage 28. 2., 31. 3., 31. 5. und der Tag danach bleiben erhalten).
* **`WEG/`:** `Tag.plusMonate` (ungeklemmt, nur zum Vergleich) heißt jetzt `Tag.plusMonateRoh`, alle fünf Aufrufer
  (`Aenderung.lean:331,381`, `Ausschluss.lean:268`, `Frist.lean`) sind umbenannt. Das ist wichtig, weil `Tag` jetzt ein
  `abbrev` ist: Ein vergessener Aufruf `t.plusMonate n` würde stillschweigend zu `Grundlagen.Datum.plusMonate`
  (geklemmt) auflösen und trotzdem kompilieren. Per `grep` bleibt kein `Tag.plusMonate` und kein `.plusMonate` auf einem
  WEG-`Tag`. Sätze (`laengere_frist_umfasst`, `fiktion_nie_vor_fristablauf`, …) inhaltlich unverändert.
* **`VoBG/Eintragung.lean`:** `lebensalter` (alt: eigene Funktion, neu: `Grundlagen.Datum.lebensalter`); die Sätze
  `unter_16_nicht_stimmberechtigt` u. a. bleiben, ihre Hypothese `lebensalter … < 16` ist dieselbe Aussage.
* **`BAO/Fristen.lean`:** Gelöscht sind nur die Definitionen `jahrVon`, `monatVon`, `Datum.ofTag` (alt: Suche bis 2119),
  kein Satz. Die Beispiele (`ofTag (tagNr 2026 12 4)`, 29. 2. 2028 u. a.) und `monat_mind_vier_wochen_2026_bis_2028`
  (`BAO/Beschwerde.lean:248`) stehen unverändert und laufen jetzt gegen die neue `ofTag`.
* **`FinStrG/Verjaehrung.lean`:** nur der Namensraum von `Datum.ofTag` (`BAO.Fristen` zu `AVG.Fristen`), gleiche Rechnung.
* **`WG/Zeit.lean`:** hatte keinen Satz, nur Hilfsfunktionen und drei `example`s (Gleichheit mit `Datum.toTag`/
  `plusMonate`/`vortag`); Nutzer (`APSG/Fristen`, `APSG/Kuendigungsschutz`, `ZDG/Zivildiensterklaerung`,
  `WG/Wehrpflicht`) rufen `Datum.toTag`, `Datum.plusMonate`, `Datum.vortag` direkt auf. `grep` nach `WG/Zeit`, `WG.Zeit`,
  `Zeit.plusMonate` in `AustrianLawLean/` und README: keine Treffer mehr (nur Altreviews). README-Tabelle: Zeile
  `WG/Zeit.lean` entfernt, `Grundlagen/` nennt `Datum` mit `toTag_lt`, `toTag_folgetag`, `plusMonate_klemmt`: passt
  (alle drei Namen existieren und beweisen das Gesagte).
* **Nicht in der Aufgabenliste, aber gleiche Art:** `AVG.Fristen.tageImMonat` lieferte früher für ungültige Monate 31, jetzt 0
  (`_ => 0`); `AVG.Fristen.tageImJahr` und `istSchaltjahr` sind jetzt Weiterleitungen. Kein Nutzer rechnet mit Monaten
  außerhalb 1 bis 12 (Build grün, kein Beispiel betroffen).

Ergebnis Punkt 2: keine Abschwächung gefunden.

## 3. Bewusste Ergebnisänderungen

* **VoBG-Lebensalter:** neu mit Schalttagsregel (§ 902 Abs 2 ABGB): Wer am 29. 2. 2024 geboren ist, ist am 28. 2. 2027
  schon 3 (alt: 2, erst am 1. 3. 3). Richtig nach § 902 Abs 2. Die Fälle (`Faelle/Volksbegehren.lean`: Geburten 14. 9. 1988,
  3. 2. 1995; `Fragen/Volksbegehren.lean`, `VoBG/Eintragung.lean:230-257`: 1. 1. 1980/1990) sind betroffen nicht; im Kopf der Datei
  (Zeile 94 bis 97) steht die Änderung.
* **`WEG.tagesnummer` nur ab 2000:** `tagesnummer` hat außerhalb von `WEG/Frist.lean` keinen Aufrufer; in `WEG/` und
  den Wohnrechts-Fällen kommt kein Datumsliteral mit Jahr vor 2000 vor (`grep` auf `⟨1…, m, t⟩` in `WEG/`, `Faelle/*Wohn*`:
  keine Treffer). Das WEG 2002 gilt ohnehin erst später. Kein Fund.
* **`toTag` vor 2000:** `grep` über alle Datumsliterale mit Jahr vor 2000 in `AustrianLawLean/` (Geburten 1950 bis 1999 in
  `Faelle/`, `WG/`, `ZDG/`, `NOeFischG/`, `GebG/`, `ABGB/Adoption`; `MRG/Anwendungsbereich` mit 1890 und 1953): jedes geht an
  `lebensalter`, `geburtstag`, `Datum.lt`/`le` oder Jahresvergleiche (`e.geburt.jahr + 15 ≤ stichtag.jahr`), nirgends an
  `toTag`, `tagNr`, `wochentag`, `wtNr`. Es entsteht also keine falsche Aussage.

### Klasse 4: Die Warnung zu Jahren vor 2000 stand nur im Dateikopf von `WEG/Frist.lean`
`WEG/Frist.lean:69-72` (`Tag.tagesnummer`, `mindestensTageVor`): Das Docstring sagte nur „Tage ab 1. 1. 2000“. Gegenbeispiel:
`mindestensTageVor ⟨1999,12,31⟩ ⟨2000,1,1⟩ 1` ist falsch (Tagesnummern 364 und 0). Kein Aufrufer betroffen (siehe oben).

## 4. Doppelte Namen

Dateien mit `open Grundlagen` und gleichzeitig `open AVG.Fristen`/`WEG.Frist`/`Datum`-Typ aus einem Fachmodul:
`IFG/Verfahren.lean` (`open … hiding Datum`: eindeutig, Typ wird aus `AVG.Fristen` genommen), `VoBG/Eintragung.lean`
(selektiv `open AVG.Fristen (Tag Datum Kalender wtNr plusMonate)`, `open Grundlagen.Datum (lebensalter)`),
`Faelle/Reisepaesse.lean` (`open Grundlagen (Datum)`, `open AVG.Fristen (tagNr)`). Da `AVG.Fristen.Datum`,
`TSchG.Hundehaltung.Datum`, `AlVG.Weiterbildungsgeld.Datum` und `WEG.Frist.Tag` jetzt `abbrev` auf denselben Typ sind, ist
eine echte Mehrdeutigkeit zwischen verschiedenen Typen ausgeschlossen; `AVG.Fristen.plusMonate`/`plusJahre`/`Datum.toTag`/
`Datum.ofTag`/`tageImMonat`/`istSchaltjahr` sind reine `abbrev`-Weiterleitungen auf `Grundlagen.Datum.*` (kein
abweichendes Verhalten, außer `tageImMonat` für ungültige Monate, siehe Punkt 2). Kein Fund.

## 5. Verbliebene Sondertypen (nur Liste, nichts umgebaut)

| Typ | Datei | Sinnvoll auf `Grundlagen.Datum`? | Aufwand |
|---|---|---|---|
| `WrTHG/Leinenpflicht` (Geburt als `Nat` jjjjmmtt, `20060101 < geboren`) | `WrTHG/Leinenpflicht.lean:70, 146, 181-182` | ja: `Datum.lt ⟨2006,1,1⟩ geboren`, Beispiele 3 Literale | klein (eine Datei, drei Beispiele) |
| `UG/Studium.Tag` (Monat, Tag ohne Jahr) | `UG/Studium.lean:104` | nein: bewusst jahrlos (Zulassungsfrist 5. 9./5. 2.) | nicht sinnvoll |
| `HBeG/Betreuung.Tag` (Inanspruchnahme, Pausen) | `HBeG/Betreuung.lean:236` | nein: ist ein Arbeitstag-Datensatz, kein Kalendertag | nicht sinnvoll |
| `DSG/Grundrecht.Datum` (Sachlage zu § 1 Abs 1 DSG) | `DSG/Grundrecht.lean:110` | nein: „Datum“ im Sinn von Daten | höchstens Umbenennen (Namenskollision beim Öffnen) |
| `APG.Geburt` (Jahr, Monat) | `APG/Pension.lean:161` | nein: bewusst monatsgenau, im Kopf von `Datum.lean` begründet | nicht sinnvoll |

Ähnlich, aber nicht in der Liste der Aufgabe: eigene Monatsrechnung statt `Datum.plusMonate`:
`MedienG/Gegendarstellung.lean:170` (`fristEnde`, gleiche Klemmregel), `ASVG/Versehrtenrente.lean:126`
(`dreiMonateNach` gleich `plusMonate d 3`), `GebG/Mietvertrag.lean:203` (`addMonate` ohne Klemmung; für den 15. des
Monats unschädlich, aber nicht `plusMonate`), `KHVG/Laufzeit.lean:83-91` (Monatserster, anders), `NOeKGG/Pflichtjahr.lean:111`
(`fuenfterGeburtstag` ohne Klemmung: für den 29. 2. ein ungültiges Datum, besser `Datum.geburtstag`),
`WG/Aufschub.lean:137`, `SchPflG/Schulpflicht.lean:152-166` (feste Stichtage, unkritisch). Aufwand je Stelle klein
(Funktion durch `Datum.plusMonate`/`geburtstag` ersetzen, jeweils den Beweis nachziehen); `NOeKGG` ist die einzige mit
möglicher falscher Aussage (29. 2. Geburt).

## Eingearbeitet

* `Grundlagen/Datum.lean` (Randfälle): `example`s für `ofTag` (2000, 29. 2. 2000/2024/2400, 28. 2. 2100 → 1. 3. 2100,
  31. 12. 2100 → 1. 1. 2101), `folgetag`/`vortag` (Schalttag, Jahreswechsel, 2100), `plusMonate`/`plusJahre`
  (31. 1. + 1 Monat, 29. 2. 2024 + 12 Monate, Dezember + 2, 30. 11. + 15, `plusJahre ⟨2024,2,29⟩ 4`) und `plusTage`
  ergänzt (`decide +kernel`, nur wenige Fälle, kein Durchlauf über viele Tage); Kopf nennt jetzt die geprüften
  `ofTag`-Jahre. Damit stimmt die Behauptung im Kopf.
* `WEG/Frist.lean:69-72`: Docstring von `Tag.tagesnummer` warnt vor Jahren vor 2000 (nur Dokumentation, kein Satz geändert).
* `paket/tmp-review-datum/` gelöscht.
