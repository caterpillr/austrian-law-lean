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

## Nacharbeit zum Review

Jeder Fund wurde am Normtext geprüft. Bericht eines KI-Agenten, keine Rechtsauskunft.

| Fund | Erledigung |
|---|---|
| K1.1 Bescheid der Kasse | Antwort neu: auf Verlangen; Säumnisklage drei Monate ab Eingang des Verlangens; Klagefrist vier Wochen, bei Pension und Pflegegeld drei Monate (`ASGG/Sozialklage67`). |
| K1.2 Pflege der Mutter | Wohnsitz, häusliche Pflege und die Ausschlüsse genannt; Gegenbeispiele im Satz. |
| K1.3 Pause | `pause (ort, aufDemWeg)`: in der Wohnung nur der Weg (`asvg_pause_wohnung`). |
| K1.4 Telearbeit im weiteren Sinn | Eingabe `Arbeitsort`; Abs 2 greift dort nicht (`asvg_abs2_nicht_bei_weiter_telearbeit`). |
| K1.5 Familienrichtsatz | Neue Eingabe `Antragspension`; Paar folgt aus dem Haushaltspartner mit rechtmäßigem Aufenthalt (`asvg_familienrichtsatz_braucht_partner`). |
| K2.1 `zusammenhang` | Parameter entfällt; nur Z 5 und 6 tragen ihn. Abweichung: Z 4 nennt keine Bekanntgabe an den Dienstgeber; die gehört zu Z 2 erster Fall. |
| K2.2 Folgeentscheidungen | `bescheidBeiFolge (sache, verlangt)`: Lesart ‚an der Stelle der Ablehnung‘; Scheinparameter und Typ entfallen. |
| K2.3 Personenkreis | Eingabe `Personenkreis`; außerhalb `none`. |
| K2.4 zehn Jahre | `uebergabeEinkommen` rechnet mit Übergabe- und Stichtagsdatum. |
| K2.5 unmögliche Eingaben | `none` bei leerer Richtsatzliste, bei mehr zugepachtet als vorhanden und bei Monatszins über Jahreszins. |
| K3.1 Satz nach Zeitraum | 5,1 % vom 1.1.2020 bis 31.5.2025 (`NOR40216116`), 6 % seit 1.6.2025; davor `none`. |
| K3.2 amtswegig | Rehabilitation und Berufsfeld ergänzt; Abs 4 Schlussteil Satz 1 gerechnet. |
| K3.3 Doppelung | `KAKuG.Kostenbeitrag.einhebbareTage` importiert. |
| K3.4 § 31c | Annahme zu Angehörigen und § 810 Abs 4. |
| K3.5 sonstige Sachbezüge | `freieStationHinterbliebene` gilt mit deren Geldwert; Docstring und Beispiel. |
| K3.6 Summe der Grade | Als Lesart unter den Annahmen. |
| K3.7 Fristenseite | Satz beim Hinweis Sozialversicherung, Beleg in `sozialversicherung_klage`; `SOLL_REST` nachgezogen. |
| K4.1 bis K4.4 | Befund ohne ‚oft‘; Mindestpension mit Aufenthalt des Partners und Waisenpensionen; `kvBeitrag` ungerundet; § 74 Z 2 in drei Gruppen mit je eigenem Träger. |

Dazu § 207 Abs 2 (`kinderzuschussNurAufAntrag`).

**Geänderte Signaturen** (alle nur im Paket oder neu): `sondertatbestand`, `anspruchMitRichtsatz`, `bescheidBeiFolge`,
`amtswegigeFeststellungen`, `einbehalt`, `beitragstraeger` (Gruppen), `kvBeitrag` (Einheit), `uebergabeEinkommen`,
`monatsEinheitswert`, `hoechsterRichtsatz`. Kein veröffentlichtes Ergebnis geändert.

**Mutation** der geänderten Definitionen: Überlebende alle gleichwertig: `abs2Anwendbar` (`wegregelnBeiTelearbeit` rechnet dasselbe),
`anspruchMitRichtsatz` (Verluste und Abzüge vertauscht), `uebergabeEinkommen` (zwei, wie im Modul begründet). Zwei echte Lücken
(`kvBeitrag`, Zinsgrenze) mit Beispielen geschlossen.

**Prüfungen:** geänderte Module und Aufrufer mit `--wfail`, `module_erzeugen --pruefen`, `check_sources --ohne-tests`, `zitate_gate`,
`test_ris`, `test_gesetze`, `hash_gate`, `kernlogik`, `test_uebersicht_*`, `hinweise --nur-fehler`, `stellen --streng` OK.
`vorpruefung` meldet `kinderzuschussNurAufAntrag`, `kvBeitrag`, `beitragstraeger` ohne Übersichtsseite: Antragsvoraussetzung ohne Frist
bzw. keine Alltagsbeträge. Kein Gate, kein Vollbau.

**Offen:** § 136 Abs 1 und 2 (Begriff der Heilmittel, Abrechnung mit Apotheken) nicht modelliert. §§ 179, 181 und 333 sind in
`BemessungUnfall` und `Dienstgeberhaftung` modelliert, aber ohne Schlüssel.

## Gate

Volles Gate am 29. Dezember 2026 auf `c5dee1e46`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
