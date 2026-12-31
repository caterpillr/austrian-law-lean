# Review PR #1609 (Stand e1f54d4eb)

**Zahl je Klasse:** K1: 2 · K2: 1 · K3: 4 · K4: 4

**Vor dem Merge beheben:** K1-1, K1-2, K4-1 (falscher und modellbezogener Text in den Befunden). Die übrigen Funde können nachgezogen werden.

Inoffiziell, keine Rechtsauskunft.

## K1: falsches Rechtsergebnis

### K1-1 Kammerdisziplin: `nein`, obwohl § 62 Abs 3 und 4 TÄKG (§ 40 Abs 3 und 4 ApoKG) die Verfolgung offenhalten
- `AustrianLawLean/TAeKG/Disziplinar.lean:120` (`verfolgbar`, Docstring Zeile 118), `AustrianLawLean/ApoKG/Disziplinar.lean:133` (`verfolgbarApo`), ebenso `verfolgbarAm`.
- Normtext § 62 Abs 3 TÄKG: „… und ist die strafrechtliche Verjährungsfrist länger als die im Abs. 1 Z 2 angeführte Frist, so tritt an deren Stelle die strafrechtliche Verjährungsfrist.“ Abs 4: „… so tritt Verjährung nach Abs. 1 nicht ein, bevor auch für dieses Disziplinarvergehen die Verjährungsfrist abgelaufen ist.“
- Beide Absätze können die Verfolgung nur **verlängern**. Unsicher ist also das `nein`, nicht das `ja`. Die Funktion gibt `nein` ohne jede Eingabe zu Abs 3 und 4. Der Docstring sagt es verkehrt herum („Ein `ja` gilt nur, wenn keiner dieser Umstände vorliegt“).
- Vorschlag: je eine `Wertung` für „längere strafrechtliche Frist läuft“ und „neues (gleichartiges) Vergehen mit offener Frist“. Ohne `.nein` in beiden wird aus `nein` ein `offen`. Docstrings und „Nicht modelliert“ berichtigen.

### K1-2 Frage zum Kärntner Holzofen: „keine wiederkehrende Überprüfung“ trifft nicht zu
- `AustrianLawLean/Fragen/KrntHeizG.lean:40`.
- Antwort: „Das Gesetz nennt für so kleine Anlagen keine wiederkehrende Überprüfung …“.
- § 21 Abs 2 lit a K-HeizG: In der Verordnung sind jedenfalls vorzusehen „einfache Überprüfungen nach der Inbetriebnahme und wiederkehrende einfache Überprüfungen in Form von vereinfachten Emissionsmessungen“. Das gilt ohne Leistungsuntergrenze. Wer die Antwort liest, hält die Überprüfung für entbehrlich.
- Vorschlag: „Eine umfassende Überprüfung schreibt das Gesetz dafür nicht wiederkehrend vor. Wiederkehrende einfache Überprüfungen (Emissionsmessungen) sind aber in der Verordnung vorzusehen; das Intervall steht dort.“ Denselben Zusatz beim Befund „Unter 1 MW sagt das Gesetz kein Intervall“.

## K2: unehrlicher Typ, Widerspruch

### K2-1 Vergütung der Disziplinarkommission (Burgenland)
- `AustrianLawLean/BgldGBedG/Entschaedigungen.lean:58` (`verguetungCent : Nat`), Frage `frage_bgld_gbedg_verguetung`.
- § 18a Abs 4: Der Betrag „ändert sich“ mit dem Gehalt der Gehaltsstufe 2, Dienstklasse V. Die Frage antwortet „Offen“, der Satz darunter beweist aber 138 Euro. Die Funktion hat keinen Stichtag und antwortet auch für die Zeit vor dem 24. 5. 2025, in der es § 18a laut Modulkopf noch nicht gab.
- Vorschlag: Stichtag als Eingabe, davor `none`; Anpassung nach Abs 4 als Eingabe (angepasster Stundensatz als `Option`) oder die Funktion ausdrücklich „Grundbetrag“ nennen.

## K3: fehlende Prüfung

### K3-1 „Nicht modelliert“ ohne tragenden Grund (Fristen)
- `AustrianLawLean/SbgMBG/Kuendigung.lean:166`: § 26 Abs 6 MBG, Anfechtung „nur innerhalb von sechs Monaten, gerechnet ab dem Zugang, vor Gericht“. Grund „eigene Frist“. Das ist für Gekündigte die wichtigste Frist des Pakets.
- `AustrianLawLean/SbgMBG/Urlaub.lean:156` ff.: § 79 Abs 2 bis 4 (folgendes Jahr, 18 Monate, ein Jahr). Grund „eigener Baustein“, obwohl `SbgGVBG.Urlaub.verfallstag` dieselbe Rechnung schon hat.
- `AustrianLawLean/KrntHeizG/Ueberpruefung.lean:37`: Frist von vier Wochen nach Inbetriebnahme „nicht berechnet“.

### K3-2 Burgenland: Freistädte Eisenstadt und Rust fehlen als Ausnahme
- § 1 Abs 2 GemBedG 1971: „Dieser Teil des Gesetzes findet auf Beamtinnen und Beamte der Freistädte Eisenstadt und Rust keine Anwendung.“
- Nur `Einmalzahlung.lean` erwähnt die Freistädte. `Dienstverhaeltnis.lean`, `Mehraufwand.lean`, `Entschaedigungen.lean` und die Fragen („Gemeindebeamtin im Burgenland“) nennen die Ausnahme nicht. Vorschlag: im Kopf und im Personenkreis der Fragen ergänzen; prüfen, welche Teile betroffen sind.

### K3-3 `stellen.py --streng` über die geänderten Module
- `SbgSUVW/Wohnen.lean`: § 3 Abs 3 Z 1, Z 2 und Schlussteil ohne `@key` (Rechnung in `kindInErziehungZaehltFestgestellt`; nur `satz1` geschlüsselt).
- `KrntHeizG/Ueberpruefung.lean`: § 21 Abs 2 lit b (Einleitung) ohne Zuordnung.
- `GebAG` §§ 46, 47: je eine Fußnotenzeile als „Satz“ (Artefakt, harmlos).
- `stellen.py` ohne `--streng`: 0 Fehler, wenn alle Texte im Zwischenspeicher liegen.

### K3-4 Unmögliche Eingaben bei der Vorzeit
- `SbgMBG/Kuendigung.lean:180` (`Vorzeit`): `vollerMonate` wird nicht gegen `beginn` und `ende` geprüft; `ende` vor `beginn` wird angenommen. Ein Monat Vorzeit mit `vollerMonate = 122` ergibt die höchste Stufe. Vorschlag: aus den Daten rechnen oder begrenzen. Nur eine Vorzeit ist dokumentiert; die Folge (zu kurze Frist bei Ketten) steht im Kopf.

## K4: Text

### K4-1 Befunde (`site/beitraege/befunde/APneu.md`)
- Zeile 73: „Die Tierärztekammer verfolgt ein Vergehen nur, wenn ein Jahr ab Kenntnis und fünf Jahre ab Beendigung nicht verstrichen sind“: falsch wegen Hemmung und § 62 Abs 3 und 4 (siehe K1-1).
- Zeile 77: „das Modell antwortet „nicht geregelt“, nicht „nein““: Befunde sagen nichts über das Modell.
- Zeile 76: „… endet je nach freiem Tag zwischen zwei Tagen, wenn der 24. Dezember fällt.“: unverständlich. Vorschlag: „Fällt das Fristende auf den 24. Dezember, ist offen, ob die Frist erst am nächsten Werktag endet.“

### K4-2 Fragen
- `Fragen/SachverstaendigenTarife.lean` (`frage_nur_befund`): „Der Satz entfaltet nur die Definition.“ streichen.
- `Fragen/StatistikRegister.lean` (`frage_zuzug_ab_91_tagen`): auf „Ab wie vielen Tagen …?“ folgt „Ja, ab 91 Tagen“.
- Entbehrlich für den Alltag: die zwei Fragen zur Registerzählung 2021 (vorbei, nächste 2031), `frage_nur_befund`, `frage_anteile_grenze`. Die übrigen sind brauchbar; einige Antworten sind länger als fünf kurze Sätze (Apothekerin, Verbot der Apothekerin).

### K4-3 Übersichtsseiten (`vorpruefung.py`: sieben Module ohne Verlinkung). Höchstens fünf Zeilen:
1. Aufbewahren: Prüfaufzeichnungen fünf Jahre (§ 5 Abs 4 ArzneibuchG).
2. Fristen: Antrag auf Bescheid gegen die statistische Klassifizierung, vier Wochen (§ 21 Abs 4 BStatG; betrifft kleine Betriebe).
3. Meldepflichten: erste umfassende Überprüfung binnen vier Wochen (§ 21 Abs 2 lit b Z 1 K-HeizG; auch Biomasse-Kleinfeuerungen mit nicht standardisiertem Brennstoff).
4. Fristen: Anfechtung der Kündigung binnen sechs Monaten (§ 26 Abs 6 MBG).
5. Fristen: Kündigungsfrist der Vertragsbediensteten der Stadt Salzburg (§ 27 MBG).

### K4-4 Doppelter Baustein
`SbgMBG.Kuendigung.kuendigungsfristMit` baut die Staffel und den Typ `Frist` neu; `SbgGVBG.Dienstverhaeltnis.kuendigungsfrist` hat dieselbe Staffel. Widersprüche im Ergebnis habe ich nicht gefunden.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `fristMonate`, `beschraenkung`, `formOk` | § 26 Abs 1 MBG | stimmt |
| `kuendigungsfristMit`, `kuendigungsende`, `zurechenbar` | §§ 27, 174 Abs 10 MBG | stimmt (Vorbehalt K3-4) |
| `stunden`, `eintrittsStunden`, `verfallen` | §§ 74, 79 MBG | stimmt; Unionsrecht als `offen` |
| alle Beträge §§ 43, 44, 45, 46, 47, 48, 51 GebAG | gegen die Anmerkungen „ab 1.1.2024“ | stimmen |
| Staffeln Schweine, Geflügel, Fahrzeugwert, Haus, Baugrund; Anteilsdeckel | §§ 46, 48, 51 GebAG | stimmen |
| `hoechstWohnungsaufwand` (Tabelle, Abzüge, Abs 4) | § 1 Abs 2 bis 4 SUV-Wohnen | stimmt |
| `anrechenbareWohnkosten`, `mehraufwandAusgeschlossenFestgestellt` | §§ 2, 5 | stimmt |
| `z1`, `z2`, `z3`, Tilgungsfristen und Zuschlag | § 62, § 65 TÄKG; §§ 40, 67 ApoKG | stimmt; `verfolgbar` siehe K1-1 |
| `definitiv`, `grundausbildungsFrist`, `mehraufwand`, Einmalzahlung, Kilometergeld (0,50/0,25 €) | §§ 8, 11, 22, 45, 3 Abs 8 GemBedG 1971 | stimmt |
| `vorlauf`, `bewilligt`, `meldefrist6`, `meldefrist6a` | §§ 6, 6a, 7, 26 Abs 2 AWEG | stimmt |
| Reiseausnahme, Einfuhrzweck, Strafen (3 600/7 260 €) | §§ 5, 11, 21 AWEG | stimmt |
| Prüfpflichten, Aufbewahrung, Strafe (3 600/7 200 €) | §§ 5, 7 ArzneibuchG | stimmt |
| `uebergabeAbwesenheit`, `anwendung` | §§ 2 Abs 3, 7 Abs 2 INVÜG | stimmt |
| Zählregeln | § 7 Abs 2 bis 4 RZG | stimmt |
| Antrag, Abänderung, Rechtswirksamkeit | § 21 Abs 4, 6, 7 BStatG | stimmt |
| Zeitraum, Satz, Außerkrafttreten | §§ 3, 4, 8 L-SKZG | stimmt; Fragen und Kopf sagen „außer Kraft ab 2027“ |
| `kombiniertMittelgross`, `wiederkehrend`, `ersteUeberpruefung` | §§ 3, 20a, 21 K-HeizG | stimmt |

## Weitere Prüfungen
- Kundmachungen: Kein neuer Zuschlag nach § 64 GebAG gefunden (nur BGBl. II 134/2007 und 430/2023); 2027 gelten dieselben Beträge. Salzburg: LGBl 124/2026 setzt nur die Richtsätze 2027, die Wohnaufwandstabelle bleibt. LGBl 50/2026 und 66/2026 ändern das MBG an anderen Stellen (66: nur § 193). BGBl. I 150/2026 ändert im ApoKG nur § 79c, nicht das Disziplinarrecht. LGBl Bgld 88/2026 ändert laut Titel das Gemeindebedienstetengesetz 2014, nicht jenes von 1971.
- Gemeindebedienstetengesetz 1971 neben 2014: gilt weiter für öffentlich-rechtliche Dienstverhältnisse (§ 1 Abs 1), ohne Eisenstadt und Rust (K3-2).
- Rechtssätze: RL0000221 und RS0125248 stimmen mit Gericht und Geschäftszahl; RS0059366 und RS0122913 im Wortlaut geprüft.
- Stichprobe „behoben“ (6 Punkte): Lücke ≤ 43 Tage, `altanspruch`, Monatsende vor 2024, `zpo126` beim ApoKG, Feiertagskalender, Voraussetzungen in der Tierärztinnen-Frage. Alle im Code.
- `stand/`: in GebAG und Judikatur nichts entfernt, keine „bekannt“-Einträge. Die Gesetzesnummer 10000095 gibt es auch in Kärnten (K-SG); Trennung über `land` und `@LBG…` in den Schlüsseln, kein Fehler. Der PR bringt keine neuen Fehlerseiten.
- Werkzeuge: `hinweise.py` 0; `verify/kernlogik.py` 0 harte Verstöße; `doppelte-saetze.py` ohne Treffer aus diesem PR; `zitate.py --offline` meldet Stellen in `reviews/` und in `site/module.md`, keine im Gesetzeszitat der neuen Module.

## Nicht geprüft
- Verordnungen: K-HeizG-Verordnung nach § 21, Verordnung nach § 81a AMG (§ 6 Abs 3 AWEG), Verordnungen zum L-SKZG; § 2 Abs 6 AWEG 2002 als Übergangsrecht.
- Ob nach dem GemBG 2014 im Burgenland nach 2015 noch neu pragmatisiert werden kann (die Fragen setzen „Beamtin seit 2020“ voraus).
- Frühere Fassungen (MBG vor 2023, § 22 alte Fassung), Feinheiten der Ärzte- und Tierposten über die Beträge hinaus.
- Kein Bauen, keine Mutation, kein Gate.
