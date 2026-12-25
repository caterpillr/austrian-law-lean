# Lückenpaket 2: Strafrecht und Unternehmen (25. Dezember 2026)

Gesetze: StGB, StPO, UGB, NO, GGG, GewO 1994. Zehn neue Module, eine Ergänzung an einem bestehenden Kopf, sechs Fragen. Keine
Änderung an `paper/`, `PLAN.md` oder `tools/`.

## Stand vorher

| Bestimmung | bisher gerechnet in | was fehlte |
|---|---|---|
| StGB § 28 | nur erwähnt | Strafart, höchste Drohung, Untergrenze, § 37, Maßnahmen |
| StGB § 38 | `StPO.VollstreckungStrafurteil` (Anrechnung bis zum Urteil, § 400 StPO) | die beiden Fälle, Verbrauch, Geldstrafe |
| StGB § 48 | `BewHG.Anordnung.probezeit` (Abs 1) | Abs 2 und 3, Fassungsgrenze |
| StGB § 110 | `AerzteG.Heilbehandlung` (Abs 1 bis 3) | vorher abgelehnte Behandlung |
| StGB § 166 | `ABGB.Erbunwuerdigkeit.strafrahmenImFamilienkreis166` (Höchstmonate) | Deliktskatalog, Tagessätze, Abs 2 und 3 |
| StGB § 168 | `GSpG.Strafen.Veranstaltung168` | Abs 2, geringe Beträge |
| StPO § 48 | `StPO.Grundbegriffe.verfahrenslage` (Teil von Abs 1 Z 2) | Rollen, Abs 2 |
| StPO § 157 | `RAO.Verschwiegenheit` (Z 2), `StPO.SchutzBerufsgeheimnisse` (§ 144) | Z 1 und 3 bis 5, Abs 2 |
| NO § 37 | `RAO.Verschwiegenheit` (Abs 3, für Notare) | Abs 1, 4 bis 7 |
| UGB §§ 343, 344 | im `KSchG.GemischterZweck` zitiert | Anwendung, Vorbereitungsgeschäfte, Zweifelsregel |
| UGB § 212 | `BAO.AufzeichnungenUndKasse.fristjahr` und `status` | Zuordnung der Ereignisse des Abs 2 |
| GGG § 21 | `EO.Vollzugsgebuehr454.verpflichteter456` (Abs 1, Abs 3 Satz 1) | Abs 2, 2a, 3 Satz 2, Abs 4 |
| GGG § 24 | `GKTG.Amtshandlungen.ersatz` (analog für den Gerichtskommissär) | reiner Wert, Zahler, Ersatz |
| GewO § 160 | `HBeG.Betreuung.pflichtenErfuellt` (Abs 2) | Abs 1 |
| GewO §§ 0, 67, 295, 381, Art 1, 5, 25, Anl 1, 4, 6 bis 9 | nirgends; § 294 war in `GewO.Markt286` als nicht gerechnet zugeordnet | Rahmen und Eintrag im Stand |
| StGB § 0 | nirgends | Rahmen (in `StGB.Schlussbestimmungen`) |

## Module und Lesarten

| Modul | Bestimmungen | ab | Lesarten |
|---|---|---|---|
| `StGB.ZusammentreffenVorhaft` | §§ 28, 38 StGB | geltende Fassung (seit 1975), ohne Stichtagsprüfung | § 28 Abs 2: Wortlaut oder RS0090840; § 38 Abs 1 Z 2: Wortlaut oder RS0108399; Ersatzfreiheitsstrafe auf- oder abrunden |
| `StGB.Probezeit48` | § 48 StGB | 1. 9. 2009 | keine |
| `StGB.AntragsdelikteFamilie` | §§ 110, 166 StGB | § 166: 1. 1. 2016 | keine |
| `StGB.Gluecksspiel168` | § 168 StGB | geltende Fassung | Ausnahme bei Abs 2: offen |
| `StPO.RollenAussageverweigerung` | §§ 48, 157 StPO | geltende Fassung, ohne Stichtagsprüfung | dringender Tatverdacht: Wortlaut oder RS0142758; andere Maßnahmen: RS0130580 |
| `NO.Verschwiegenheit37` | § 37 NO | 1. 1. 2025 | keine |
| `UGB.GeschaefteAufbewahrung` | §§ 212, 343, 344 UGB | § 212: 20. 7. 2015 | Zweifelsregel: Wortlaut oder RS0062319 |
| `GGG.ExekutionVerlassenschaft` | §§ 21, 24 GGG | Abs 4: 1. 5. 2022 | keine |
| `GewO.Verschwiegenheit160` | § 160 Abs 1 GewO | 10. 7. 2015 | keine |
| `GewO.SchlussUndAnlagen` | Schlussvorschriften und Anlagen GewO | | keine |

Die Module zu §§ 28, 38, 168 StGB und §§ 48, 157 StPO prüfen keinen Stichtag; sie beantworten nur die am 25. Dezember 2026
gelesene Fassung. Das gilt auch für §§ 343, 344 UGB und § 110 StGB; die Köpfe sagen es. § 166 prüft den Stichtag in
`strafdrohung166` und `verfolgung166`.

## Wortvergleich je Funktion

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `strafart`, `strafeAndererArt` | § 28 Abs 1 und 2 | „gleichzeitig erkannt“, „nur Freiheitsstrafen oder nur Geldstrafen“, „zwingend vorgeschrieben“ |
| `untergrenze` | § 28 Abs 1 Satz 3 | „Von der außerordentlichen Strafmilderung abgesehen“, „die höchste der … Mindeststrafen“ |
| `nachAbs3` | § 28 Abs 3 | „statt der Freiheitsstrafe eine Geldstrafe zu verhängen ist“ |
| `massnahme` | § 28 Abs 4 | „einer oder mehrerer“ |
| `vorhaftAnrechnung` | § 38 Abs 1 | „nach der Begehung dieser Tat“, „nur soweit“, „bereits … angerechnet“, „entschädigt“ |
| `aufGeldstrafe` | § 38 Abs 2 | „die Ersatzfreiheitsstrafe maßgebend“ |
| `probezeit48` | § 48 Abs 1 und 2 | „keiner strengeren Strafe als … zehn Jahren“, „mindestens … höchstens“ |
| `pruefung110` | § 110 Abs 1 und 2 | „ohne dessen Einwilligung“, „nur zu bestrafen, wenn“ |
| `strafdrohung166` | § 166 Abs 1 | „die drei Jahre erreicht oder übersteigt“ |
| `beguenstigt166` | § 166 Abs 1 Satz 2, Abs 2 | „wird jedoch nicht begünstigt“, „bloß zum Vorteil eines anderen“; RS0107365 |
| `verfolgung166` | § 166 Abs 3 | „nur auf Verlangen“ |
| `ausnahme` | § 168 Abs 1 | „bloß zu gemeinnützigen Zwecken oder bloß zum Zeitvertreib und um geringe Beträge“ |
| `beteiligung168` | § 168 Abs 2 | „gewerbsmäßig“, „einem solchen Spiel“ |
| `angeklagter` | § 48 Abs 1 Z 3 | „gegen den Anklage eingebracht worden ist“ |
| `beschuldigter` | § 48 Abs 1 Z 2 | „sobald“, „konkret verdächtig“, „und“ |
| `beschuldigtenvorschrift` | § 48 Abs 2 | „im Einzelnen nichts anderes bestimmt wird“ |
| `verdaechtiger`, `betroffener` | § 48 Abs 1 Z 1 und 4 | „auf Grund eines Anfangsverdachts“, „unmittelbar beeinträchtigt“ |
| `aussagerecht157` | § 157 Abs 1 | je Gruppe ihr Tatbestand: „soweit“, „in dieser Eigenschaft“, „geheime Wahl“ |
| `umgehtDasRecht` | § 157 Abs 2 | „Sicherstellung und Beschlagnahme“, „Hilfskräfte“; Z 1 ist nicht genannt (offen) |
| `umgehung157` | § 157 Abs 2 | „bei sonstiger Nichtigkeit“, „insbesondere“, „Z 2 bis 4“ |
| `verschwiegenheit37` | § 37 Abs 1 NO | „Soweit … nicht“ |
| `datenschutzrechte` | § 37 Abs 4 NO | „Soweit dies … erfordert“ |
| `auskunftspflicht` | § 37 Abs 6 NO | „soweit … erforderlich“, „entfällt“ |
| `mitteilungErlaubt` | § 37 Abs 7 NO | „gutgläubige“, „intern oder“ |
| `unternehmensbezogen` | §§ 343, 344 UGB | „vor Aufnahme des Betriebes“, „noch nicht“, „im Zweifel“ |
| `fristende` | § 212 Abs 1 und 2 | „vom Schluß des Kalenderjahrs an“ |
| `gerichtsgebuehrenpflicht21`, `rueckzahlung21` | § 21 Abs 1 und 3 GGG | „auf jeden Fall verpflichtet, soweit nicht“ |
| `weg`, `vollstreckung` | § 21 Abs 2 und 2a GGG | „ausschließlich“, „sofort vollstreckbar“, „im Rang vor“ |
| `erhoehung` | § 21 Abs 4 GGG | „erhöhen sich um“ samt Anmerkung 1 |
| `reinerWert` | § 24 Abs 1 GGG | „nicht abgezogen“ |
| `ersatzforderung` | § 24 Abs 2 GGG | „die Zahlenden“, „es sei denn“, „auferlegt“ |
| `verschwiegenheit` | § 160 Abs 1 GewO | „wenn und insoweit“, „ausdrücklich“ |

## Verhältnis zu bestehenden Modulen

Wiederverwendet: `StGB.Strafbemessung` (§ 37), `StGB.Ersatzfreiheitsstrafe.ersatzTage`, `BewHG.Anordnung.probezeit`,
`AerzteG.Heilbehandlung.pruefung`, `EO.Vollzugsgebuehr454.verpflichteter456`, `GSpG.Strafen.Veranstaltung168`,
`NO.Verdachtsmeldung.meldepflicht36c` (Ausnahme), `BAO.AufzeichnungenUndKasse`, `GKTG.Amtshandlungen.ersatz`.
Übereinstimmungssätze: `stimmt_mit_erbunwuerdigkeit`, `freiheitsstrafe_stimmt_mit_bewhg`, `stimmt_mit_nachbarn`,
`gruendung_wie_kschg`, `rollen_und_verfahrenslage`.

`StPO.Grundbegriffe.verfahrenslage` lässt für den Beschuldigten den konkreten Verdacht genügen (§ 1 Abs 2 StPO);
`beschuldigter` verlangt nach § 48 Abs 1 Z 2 zusätzlich Beweise oder Maßnahmen. Beide folgen ihrem Wortlaut.

## Rechtsprechung

Abgefragt am 25. Dezember 2026, je Norm höchstens die ersten zehn Treffer gelesen: StGB § 28 (368 Treffer), § 38 (79), § 48 (15),
§ 110 (2), § 166 (47), § 168 (28), StPO § 48 (43), § 157 (21), NO § 37 (6), UGB § 212 (3, VwGH 1), § 343 (5), § 344 (5), GGG § 21
(Justiz 2, VwGH 13), § 24 (Justiz 1, VwGH 7), GewO § 160 (0 bei OGH und VwGH). Nicht abgefragt: VfGH, zu den Schlussvorschriften
und Anlagen der GewO gar nichts. Nach dem Review im Volltext gelesen: OGH 13Os123/25z, 10Os153/79, 10Os156/79, 9Os33/80,
14Os86/15a; die Rechtssätze RS0090840, RS0091546, RS0107365 und RS0130580 einzeln. 11Os191/96 ist nur als Rechtssatz gelesen.

## Nicht modelliert

* Das Umgehungsverbot nach § 37 Abs 3 NO (gerechnet im Modul zur Verschwiegenheit der Berufsgesetze).
* § 48 Abs 3 StGB: die endgültige Erklärung rechnet `StGB.BedingteNachsicht.endgueltig`, der Fristbeginn ist das eingegebene
  Datum der Entlassung.
* Organisations- und Verfahrenspflichten in § 37 Abs 2, 5 Satz 3, 6 Satz 3, 7 Satz 4 und 5, 8, 9 NO.
* Die Listen der GewO-Anlagen: je Anlage ein Tag mit Grund im Modul. Ein Katalogeintrag wurde nicht angelegt:
  `tools/katalog.py` zählt eine eingestufte Bestimmung nicht zugleich als formalisiert, und die Anlagen stehen im Stand.

## Geänderte Ergebnisse

Keine. Kein bestehendes Ergebnis und keine Signatur wurde geändert; `StGB.Schlussbestimmungen` bekam nur § 0 im Kopf.

## Mutation

Nach der Review-Behebung neu gelaufen; die Zahlen stehen im Abschnitt „Erledigung“ des Review-Berichts.

## Nicht geprüft

* Das volle Gate, der Gesamtbau und die Webseite wurden nach Auftrag nicht gebaut.
* RS0091885 und RS0091970 (Probezeit und kurzer Strafrest) sind nicht gerechnet; RS0097660 (Selbstbelastung) betrifft die alte
  StPO.
* Der Vermerk des RIS zu § 157 Abs 2 StPO ist am Bundesgesetzblatt geprüft; die Seite
  `site/fehler/stpo-157-abs-2-einfuegung-gespeicherte.md` steht, ein Issue ist nicht angelegt.

## Gate

Volles Gate am 25. Dezember 2026 auf `61326dc26`: alle Spalten 0, Negativkontrollen nicht gelaufen (kein Prüfcode geändert).
