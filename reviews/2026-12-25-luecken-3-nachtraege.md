# Paketbericht: Lücken, Paket 3 (Nachträge)

Stand 25. Dezember 2026. Nachträge zu bestehenden Modulen; keine neuen Dateien.

## Bestand vor dem Paket

| Punkt | Bestand | Ergebnis |
| --- | --- | --- |
| § 21 Abs 3 bis 5 MRG | in Lückenpaket 1 offen; `MRG.Gemeinschaftsanlagen` rechnete nur die Höhe der Pauschale und den 30. Juni | ergänzt (Funktionen unten) |
| Vollendete Monate und Jahre in Fristen | Die Vermutung zu `GSpG.Spielbank` und `MRG.Mietzins` (fast ein Monat zu lang) trifft nicht mehr zu: beide rechnen seit 22. Dezember mit Kalendertagen (`reviews/2026-12-22-fristen-ganze-monate.md`) | zehn weitere Module umgestellt |
| 24. Dezember vor 1. März 2013 (#935) | `Regel.avg33` zählte ihn in jedem Jahr als frei | stichtagsabhängig |
| `StVG.Strafzeit.keineAmtsstunden` | Feiertagsliste nur 2026 und 2027 | jedes Jahr (ARG) |
| `@key` für §§ 9, 1210 ABGB, § 41a KSchG, § 43 EPG | ohne Zuordnung | gesetzt oder `@nicht-modelliert` |
| Spannungen ohne gültige „Art“ | Warnung im Bau der Webseite | die genannten Einträge bereinigt |

## Wortvergleich und Lesarten

### § 21 Abs 3 bis 5 MRG (`MRG.Gemeinschaftsanlagen`, nach § 24 Abs 3 auch für Gemeinschaftsanlagen)

Alle Funktionen verlangen die Vollanwendung (`gilt … gemeinschaftsanlagen24`), sonst `offen` bzw. `none`.

| Funktion | Tragende Worte | Lesart |
| --- | --- | --- |
| `jahrespauschaleZulaessig` (bestehend) | „höchstens 10 vH überschritten“ | Gleichbleibende Höhe und Errechnung aus dem Vorjahr nicht geprüft |
| `anlagenAbrechnungRechtzeitig` (bestehend) | „spätestens zum 30. Juni des folgenden Kalenderjahres abzurechnen“ | freier Tag rückt |
| `abrechnungErzwingbar` | „Kommt der Vermieter der … Verpflichtung … nicht nach, so gilt § 20 Abs. 4“, dort „auf Antrag eines Hauptmieters“ | Pflicht erst nach Ablauf der Abrechnungsfrist; nur bei Jahrespauschale; Auflage und Einsicht sind Wertungen |
| `geltendMitPauschale` | „die einjährige Frist … mit Ablauf des Kalenderjahres“ | Ende 31. Dezember des Folgejahres, materielle Frist (RS0108925, RS0112097) |
| `geltendOhnePauschale` | „vor mehr als einem Jahr eingetreten“ | am Jahrestag noch geltend zu machen; materielle Frist (RS0107090) |
| `saldoTermin`, `saldo`, `saldoTrifft` | „zum übernächsten Zinstermin“ | Schuldner und Gläubiger ist, wer an diesem Termin Mieter ist (RS0070107, RS0069893); Zinstag ist Eingabe |
| `einzelFaelligAm` | „am 1. eines jeden Kalendermonats“, „vorher“, „wenigstens drei Tage vorher“, „spätestens am genannten Tag fällig werden“ | erster 1., der mindestens drei Kalendertage nach dem Nachweis und nicht vor der Fälligkeit beim Vermieter liegt (Nachweis am 28. April genügt für den 1. Mai) |

Rechtsprechung: `ris.py judikatur "MRG § 21"`, 115 Treffer, die Rechtssätze der ersten 100 gelesen; im Volltext 5Ob43/91, 5Ob419/97x und 5Ob75/24a. VwGH und VfGH nicht abgefragt. Zwei Fragen in `Fragen.Miete` (`frage_betriebskosten_nachzahlung`, `frage_betriebskosten_zu_spaet`).

### Monate und Jahre

| Modul | Norm | Tragende Worte | Lesart |
| --- | --- | --- | --- |
| `ABGB.Gesellschaft`, `UGB.Personengesellschaften` | § 1202 Abs 2 ABGB, § 160 Abs 1 UGB | Fälligkeit bis fünf Jahre nach dem Ausscheiden | Grenze ist der Jahrestag |
| `NAG.Titel` | § 20 Abs 2 NAG | „nicht mehr als sechs Monate“ | Kalendermonate vom Stichtag |
| `WRG.Bewilligung` | § 27 Abs 1 lit g WRG | „über drei Jahre“ | erst nach dem Jahrestag |
| `UG.Pruefungen` | § 77 Abs 1 UG | Antritt bis zum Ablauf der Frist | freies Ende `offen` |
| `MeldeG.Meldepflicht` | § 11 Abs 4 MeldeG | „innerhalb eines Monates“ | freies Ende `offen` |
| `BMSVG.Abfertigung` | § 17 Abs 2 BMSVG | „nicht binnen sechs Monaten“ | materielle Frist |
| `TKG.Entgelt` | § 145 TKG 2021 | Antrag und Antwort binnen Frist | freies Ende `offen` |
| `TKG.Wechsel` | § 119 TKG 2021 | Mitnahme binnen Frist nach Vertragsende, Rückübertragung | `Nummer.offen`, wo das Ende nicht feststeht |
| `AVRAG.Betriebsuebergang` | § 3 Abs 4 und 5 AVRAG | „innerhalb eines Monats“ | materielle Frist |

### § 33 Abs 2 AVG und der 24. Dezember

§ 82 Abs 20 Z 1 AVG setzt § 33 Abs 2 idF BGBl. I Nr. 33/2013 „mit Ablauf des Monats der Kundmachung dieses Bundesgesetzes“ in Kraft (kundgemacht am 13. Februar 2013), also mit 1. März 2013. Davor nannte § 33 Abs 2 „Samstag, Sonntag, gesetzlichen Feiertag oder den Karfreitag“. Eine Übergangsregel für laufende Fristen nennt § 82 Abs 20 nicht; Annahme: maßgebend ist der geprüfte Tag. Baustein ist `Grundlagen.Fristende.heiligabendAvgFreiAb`; die Sonderregeln in `FristendeWerktag` und `SbgVAVbG.Volksabstimmung` sind entfallen.

### `StVG.Strafzeit.keineAmtsstunden`

Samstag, Sonntag, Feiertage nach dem ARG, Karfreitag, 24. und 31. Dezember, 2. November (Donnerstag). Der 24. Dezember ohne Stichtag, weil § 148 Abs 2 StVG die Tage selbst nennt.

## Geänderte veröffentlichte Ergebnisse

| Modul / Norm | Vorher | Nachher | Bestimmung |
| --- | --- | --- | --- |
| `Grundlagen.Fristende` (`fristendeAvg33`, `endeAvgOderArt5`, `rueckwaertsBehoerde`) | Ende am 24. Dezember bis 2012 rückte weiter | bleibt am 24. Dezember | §§ 33, 82 Abs 20 AVG |
| `Grundlagen.FristendeWerktag.werktagAvg_wie_fristendeAvg33` | Gleichheit nur ab März 2013 | in jedem Jahr | § 33 Abs 2 AVG |
| `ABGB.Gesellschaft` (Nachhaftung) | Fälligkeit nach dem fünften Jahrestag galt bis fast einen Monat als gedeckt | nicht mehr | § 1202 Abs 2 ABGB |
| `UGB.Personengesellschaften` (Nachhaftung) | wie oben | nicht mehr | § 160 Abs 1 UGB |
| `NAG.Titel` | Verlängerung auch nach Ablauf der sechs Monate | nicht mehr | § 20 Abs 2 NAG |
| `WRG.Bewilligung` | Erlöschen erst nach vollendetem Monat nach Fristablauf | am Tag nach dem Jahrestag | § 27 Abs 1 lit g WRG |
| `UG.Pruefungen` | vollendete Monate | Kalendertage, freies Ende `offen` | § 77 Abs 1 UG |
| `MeldeG.Meldepflicht` | vollendete Monate, `Bool` | `Wertung` nach Kalendertagen | § 11 Abs 4 MeldeG |
| `BMSVG.Abfertigung` | vollendete Monate | Kalendertage | § 17 Abs 2 BMSVG |
| `TKG.Entgelt`, `TKG.Wechsel` | vollendete Monate | Kalendertage | §§ 119, 145 TKG 2021 |
| `AVRAG.Betriebsuebergang` | vollendete Monate | Kalendertage | § 3 Abs 4, 5 AVRAG |
| `StVG.Strafzeit` (`keineAmtsstunden`, Entlassungstag) | Feiertage außerhalb 2026/2027 zählten als Amtstage | sind frei | § 148 Abs 2 StVG |

## Geänderte Signaturen

Die Funktionen unter „Monate und Jahre“ nehmen jetzt Daten (und zum Teil den Fristkalender) statt einer Zahl vollendeter Monate und liefern meist `Wertung`; `TKG.Wechsel.Nummer` hat den Fall `offen`; `TKG.Wechsel.rueckuebertragungSpaetestens` und die Nachhaftungsmonate (`nachhaftungMonate`) sind entfallen; `werktagAvg_wie_fristendeAvg33` hat keine Voraussetzung mehr; `SbgVAVbG.Volksabstimmung.freiNachAvg` ist entfallen. Alle Aufrufer im Repo sind angepasst.

## Stellen-Zuordnung und Spannungen

`@key` gesetzt: § 9 und die §§ 2, 3, 5, 8 ABGB (`ABGB.EinleitungGeltung`), §§ 1208 bis 1216 ABGB ohne 1212 (`ABGB.GesbRAufloesung`), § 41a Abs 45 KSchG (`KSchG.Herstellerreparatur`), § 43 Abs 1 Z 9 EPG (`EPG.Kredithaftung`). `KSchG.RuecktrittFristende` rechnet § 41a Abs 33, hat aber keine Stellen-Tags; ein erster Tag dort verlangte die vollständige Zuordnung der §§ 3 und 3a.

Spannungen: eine „Art“ bei Einträgen mit abweichender oder ergänzender Rechtsprechung; die übrigen stehen als Wortlautfragen ohne eigenen Rechtssatz. `NSchG.Monat` führt `Verwaltungspraxis`, obwohl es Verordnungen und keine Richtlinie sind. Nicht in der Liste und unverändert: `JN` (mehrere), `KartG.AntragUndVeroeffentlichung`, `EheG` (zwei).

## Nicht modelliert

* § 21 Abs 1, 2 und 6 MRG (Katalog, ÖNORM); Abschriften auf Kosten des Mieters (Abs 3 Satz 3); Verfahren und Ordnungsstrafe nach § 20 Abs 4; Richtigkeit der Abrechnung; RS0070085 und die Verjährung des Abrechnungsanspruchs.
* Weitere Fristen in ganzen Monaten oder Jahren, nicht umgestellt, weil unklar oder außerhalb der Grenze von zehn Modulen: `AsylG` (§ 59 Abs 1a), `DSGVO` Art 12, `DMSG` §§ 5 Abs 6 und 37 Abs 9, `SbgCampG` § 7 Abs 2, `ZaDiG` § 65, `TSchG` § 24a, `VGG` (Garantie), `WGG` (Eigentum, Entgelt), `AussStrG` § 158, `UStG` § 11; `GmbHG` § 35 und `VerG` § 2 Abs 3 gehören zu parallelen Arbeiten.

## Prüfungen

Mutation (`tools/mutiere.py`, `-j 1`) über die neuen und geänderten Definitionen. Erster Lauf: Überlebende in `MRG.Gemeinschaftsanlagen` (9), `StVG.Strafzeit` (4), `SbgVAVbG.Volksabstimmung` (4) und `Grundlagen.Fristende` (7); die übrigen Module ohne Überlebende. Ergänzt wurden die Sätze `saldo_grenzfaelle`, `keineAmtsstunden_zweiter_november`, `avg33_listentage` und Grenzfälle in `praeklusion_grenztage` und `saldo_mieterwechsel`. Zweiter Lauf über die betroffenen Definitionen: es überleben nur gleichwertige Mutanten.

| Überlebender | Grund |
| --- | --- |
| `einzelFaelligAm`: `Datum.le` statt `Datum.lt` | bei Gleichheit sind beide Zweige dasselbe Datum |
| `heiligabendAvgFreiAb` um einen Tag oder Monat verschoben, `≤` statt `<` | verglichen wird nur mit 24. Dezember; jede Schwelle zwischen 25. Dezember 2012 und 23. Dezember 2013 gibt dasselbe |
| `SbgVAVbG.Volksabstimmung` (`verschiebbar`, `einspruchRechtzeitig`): Karfreitagswertung geändert | `Regel.avg33` liest sie nicht |

Gebaut mit `--wfail`: alle geänderten Module, die Aufrufer mit Beispielen vor 2013 und weitere direkte Aufrufer (kein Vollbau, kein Gate). `check_sources.sh --ohne-tests`, `hinweise.py --nur-fehler`, `stellen.py --streng`, `hash_gate.py`, `kernlogik.py`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py` ohne Fehler. `zitate_gate.py` meldet zwei Zitate in `WrWettG/Spielerschutz.lean`, das dieses Paket nicht anfasst.

## Nicht geprüft

Gate, Vollbau, die Webseite (kein `site/build.py`), die nicht gebauten Verwender von `Regel.avg33`.
