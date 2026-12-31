# Review PR 1627

Inoffiziell, keine Rechtsauskunft. Nur gelesen und geprüft, nichts gebaut.

**Funde: K1: 0 · K2: 3 · K3: 4 · K4: 6.** Vor dem Merge zu beheben: K2-1, K2-2, K2-3, K3-1, K3-3.

## K2

### K2-1 `tools/stellen.py` meldet 5 Fehler: Gesetzesnummer 20000068 doppelt
`stand/Bgld-Belegst-20000068.json` (neu) kollidiert mit `stand/LStVG-1964-20000068.json` (Steiermark). Danach ist der Schlüssel `20000068/p2` in `AustrianLawLean/StmkStrG/Oeffentlichkeit.lean` (Z. 85, 86, 131, 137) mehrdeutig:
„§ 2 gibt es mehrmals (in stand.json: LBG40001063, LST40000908); Schlüssel mit Dokumentnummer schreiben“.
Nach dem Nachladen aller Texte sind das die einzigen Fehler im Gesamtlauf.
**Vorschlag:** dort `20000068/p2@LST40000908/…` schreiben, Gesamtlauf wiederholen. 20000048 ist vierfach vergeben (Bgld, Wien, Salzburg, Steiermark), erzeugt derzeit aber keinen Fehler.

### K2-2 Oö. Geldbuße: offene Lesart fest verdrahtet, anders als beim selben Wortlaut in der Steiermark
`LandesVergabe/Vertragskern.lean:189–199`, `OoeVergaberechtsschutz/Rechtsfolgen.lean`.
§ 16 Abs 7 Satz 1 Oö: „Wenn das Landesverwaltungsgericht von der Nichtigerklärung des Vertrags gemäß den Abs. 2 erster Satz oder 3 **abgesehen** hat, dann ist eine Geldbuße … zu verhängen“. Teilweise Aufhebung und Aufhebung zum Zeitpunkt nennt der Satz nicht (Wien, Tirol und NÖ nennen beide ausdrücklich).
Das Modell gibt in beiden Fällen `zuVerhaengen` (Analogie zu VwGH Ra 2017/04/0005). `LandesVergabe/Rechtsfolgen.lean` (`geldbusseZuVerhaengen`) liefert für die Steiermark (§ 22 Abs 8, ebenfalls nur das Absehen) beim Zeitpunkt `offen`.
**Vorschlag:** OÖ beim ausgesprochenen Zeitpunkt wie die Steiermark `offen`, oder beide angleichen und begründen. Für den Oberschwellenbereich spricht Art 2d Abs 2 RL 89/665/EWG für die Buße (Ersatzsanktion bei Aufhebung nur für die Zukunft); das sollte dann so dastehen. Die erste Gegenprüfung hatte den Widerspruch zwischen Code und Prüfblatt vermerkt, die Erledigung nennt ihn nicht.

### K2-3 NÖ Wanderung: „bewilligt“ ohne Schutzgebiet, Zustimmung und Haftpflicht
`NOeBZG/Wanderung.lean:152` (`zuwanderungBewilligt`), Frage `Fragen/Bienenzucht.lean:43`.
Frage und Funktion sagen „Ja, bewilligt“. § 10 Abs 4: „Wandervölker dürfen in das Schutzgebiet nicht eingebracht werden.“ (Strafe § 12 Abs 1 Z 12); § 6 verlangt Zustimmung und Haftpflicht. Wer in ein Schutzgebiet wandert, bekommt eine falsche Entwarnung. Das Burgenland-Gegenstück (`BgldBZG.Wanderung.rechtAusFristablauf`) hat dafür die Eingabe `imSchutzgebiet` und antwortet `nein`.
**Vorschlag:** dieselbe Eingabe; in der Antwort ein Satz: „Das gilt nicht im Schutzgebiet einer Reinzuchtbelegstelle, und Zustimmung und Haftpflichtversicherung brauchen Sie trotzdem.“

## K3

### K3-1 Stellen-Tags fehlen
Die vier Module `NOeBZG/*` und `BgldBelegstellen/Schutzgebiet.lean` haben weder `@key` noch `@nicht-modelliert`; `stellen.py --streng` überspringt sie („keine Module mit Stellen-Tags“). PAKET.md verlangt je Satz einen der beiden.
Zusätzlich meldet `--streng`: `BgldGlBG/Organe.lean`, § 67 Abs 3 Satz 3 und Abs 7 Satz 3 ohne Zuordnung (die Satztrennung teilt bei „L-GBG,“; Tags auf `satz2-3` erweitern).

### K3-2 Burgenland: das zugrunde liegende Gesetz ist schon modelliert und wird nicht verbunden
`BgldBelegstellen/Schutzgebiet.lean` nennt das Bgld. Bienenzuchtgesetz (10000056) nicht. § 17 (Schutzgebiet, Radius 4 bis 5 km, Wanderverbot, ein Jahr) steht in `BgldBZG.Zucht`, die Strafe in `BgldBZG.Strafen` (§ 19 Abs 1: Verstöße gegen § 17 Abs 2 bis 4 bis 220 Euro, Ersatzarrest bis zwei Wochen).
* `standvoelkerFrist` rechnet dasselbe wie `BgldBZG.Zucht.verbringungRechtzeitig`: importieren oder daraus definieren.
* Kopf um Rechtsgrundlage und Strafe ergänzen.
* Die Verordnungen sind laut RIS-Abfrage in Fassung; ob sie auf § 17 oder einer Vorgängerregel beruhen, sagt der gelesene Text (§§ 1, 2) nicht.
* `NOeBZG/Abstand.lean` baut eigene Ergebnisse statt `Grundlagen.Mindestabstand` (in `BgldBZG` verwendet).

### K3-3 NÖ Vergabe-Frage: Geldbuße „ist zu verhängen“ ohne die Bedingung des wesentlichen Einflusses
`Fragen/VergabeRechtsfolgenLaender.lean:76–86`. § 17 Abs 1: Feststellung nach § 4 Abs 3 und 4 „nur dann …, wenn die Rechtswidrigkeit für den Ausgang des Vergabeverfahrens von wesentlichem Einfluss war“. Der PR hebt das selbst als NÖ-Besonderheit hervor (`noe_einfluss_immer`), die Frage lässt es weg.
**Vorschlag:** „Wurde die Feststellung rechtzeitig beantragt und hat der Verstoß den Ausgang wesentlich beeinflusst, …“

### K3-4 Bienen: verwandte Vorschriften fehlen
* § 36a Tierkennzeichnungs- und Registrierungsverordnung 2009 (NOR40172540): „Bienenstände sind auf Kosten des Imkers an gut sichtbarer Stelle mit der VIS-Registrierungsnummer des Imkers dauerhaft zu kennzeichnen.“ Fehlt neben § 3 NÖ. Die VIS-Meldungen (Standorte, Völkerzahl) wurden nicht am Verordnungstext geprüft.
* § 1 Abs 8 NÖ (kein Wandern: Erwerb oder Veräußerung; Ablegervölker im Umkreis von 5 km): in der Meldezeile nennen („Nicht: Verbringen beim Kauf oder Verkauf oder für Ableger bis 5 km um den Heimstand“). Ein falsches Ergebnis entsteht nicht, aber eine überflüssige Meldung.
* NÖ-Schutzgebietsverordnungen nach § 10 Abs 1 und die Rassenverordnung nach § 11 sind weder gelesen noch als gesucht vermerkt. Das Bienenseuchengesetz wurde in diesem Review nicht gelesen.

## K4

1. `site/build.py:2272`: `"Bienenzucht": 2` (Arbeit und Soziales); `Bienen` und `BienenWanderung` stehen in 4. → 4.
2. Fragen kürzen: `frage_bienen_bgld_radius` (Frageform unverständlich) und `frage_bienen_noe_strafe_hoechstbetrag` (selbst gewählter Betrag, Wanderkarte-Satz ohne Bezug) streichen. Nützlich: 150 m, Meldefrist, Bewilligung, Burgenland-Wanderung.
3. `frage_ti_direkt`: „Bleibt dieser Vertrag gültig? Ja“ und danach „ist der noch offene Teil aufzuheben“ widerspricht sich → „Für nichtig erklärt wird er nicht, aufgehoben werden kann er aber ganz oder teilweise: …“. `frage_oo_verspaetet`: flaches „Nein“; der im Modul genannte unionsrechtliche Vorbehalt fehlt („nach dem Wortlaut nein“). `frage_gas_abgasverlust`: nächsten Schritt nennen (Sanierung mit Frist, § 29 Abs 3).
4. Tirol, `busseEntschieden`: Beim Direktzuschlag kommt die Buße nach Z 3 auch bei `offenkundig = nein`. Ob dann „ein Fall des Abs. 3 zweiter Satz“ vorliegt (Ausnahme von einer Nichtigkeit, die ohnehin nicht einträte), ist zweifelhaft; als Lesart nennen.
5. `BgldBelegstellen/Schutzgebiet.lean:7,9`: `zitate.py` findet die abgeschnittenen Titel nicht („…Bienenzuchtv“); nicht in „…“ setzen.
6. `NOeBZG.Schutzgebiet.standvoelkerFrist`: Docstring um die Alternative des § 10 Abs 5 Z 2 (Umweiseln auf Verlangen) ergänzen; `nein` betrifft nur die Verbringung.

## Verweis „§ 8 Abs. 4“ (§ 42 Abs 1 K-LGlBG 2022)
Bestätigt: § 8 (LKT40015881) hat keine Absätze, nur Z 1 bis 7; auch § 8 des Vorgängergesetzes (LKT12002806, Fassung 2010 bis 2021) hatte keinen Abs 4. Vor einer Veröffentlichung als Fehler noch am Landesgesetzblatt prüfen. Entwurf für die Fehlerseite:

> **Kärnten, § 42 Abs 1 K-LGlBG 2022: Verweis ins Leere.** Die bevorzugte Zulassung zur Aus- und Weiterbildung gilt „unbeschadet des § 8 Abs. 4“. § 8 hat aber keine Absätze, sondern sieben Ziffern. Gemeint ist wohl § 8 Z 4, das Diskriminierungsverbot bei der Aus- und Weiterbildung.

## Übersichtsseiten
Der Abschnitt „Bienen“ passt; der Prüftest der Meldepflichten läuft durch. Vorschläge:
1. Meldepflichten, Bienen: Burgenland, Anmeldung vor der Zuwanderung beim Bürgermeister (§ 11 Abs 1 Bgld. Bienenzuchtgesetz, schon modelliert).
2. Ebenso die anderen schon modellierten Wandermeldungen (Kärnten, OÖ, Steiermark, Tirol), jeweils aus deren Modulen.
3. Fristen: Feststellungsantrag nach rechtswidriger Vergabe, damit der Vertrag noch fallen kann: 30 Tage ab Mitteilung bzw. Bekanntgabe, sonst sechs Monate (Wien § 31 Abs 6, OÖ § 16 Abs 9, Tirol § 21 Abs 7, NÖ § 17 Abs 7). Daneben die kürzeren Zulässigkeitsfristen der Module `Fristen` nennen.
4. Beträge: nichts (Geldbußen und Strafen gehören nicht dazu).

Befundeinträge (drei Dateien in `site/beitraege/befunde`): am Text haltbar.

## Wortvergleich (eigener, am RIS-Text)

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `folge`/`folgeImRahmen`, vier Länderwerte | Wien § 31 Abs 2–7, OÖ § 16 Abs 2–6, 9, 10, Tirol § 21 Abs 2–8, NÖ § 17 Abs 2–8 | stimmt (Lesarten ausgewiesen) |
| `geldbusse` | Wien Abs 8, Tirol Abs 9, NÖ Abs 9 | stimmt; Tirol Z 3: K4-4 |
| `geldbusse` | OÖ Abs 7 | K2-2 |
| `imHoechstmass` | Wien Abs 9 (20 %, Rest), OÖ Abs 7 (20/10), Tirol Abs 10 (20/10, Rest), NÖ Abs 9 (20/10) | stimmt |
| `feststellungZuTreffen` | jeweils Abs 1 | stimmt, auch Tirol Konzession |
| `widerrufUnwirksam` | Wien § 33, OÖ § 16a, Tirol § 22, NÖ § 18 | stimmt |
| `mindestMeter`, `genuegt` | § 2 Abs 1, 2 NÖ | stimmt |
| `wanderstandAbstandGenuegt`, `wanderungNachParagraf6` | §§ 7, 6 | stimmt |
| `meldefristW`, `untersagungsgrund`, `entfernungspflicht` | § 8 Abs 1, 2, 4 | stimmt |
| `zuwanderungBewilligt` | § 8 Abs 3 | Frist stimmt; K2-3 |
| `vatervoelker`, `radius…`, `bewilligungVerboten` | § 10 Abs 2, 3, § 9 Abs 3 | stimmt |
| `strafeImHoechstmass` | § 12 Abs 2 | stimmt |
| Bgld Verordnungen §§ 1, 2 | 5 km, Abziehen, Verbot, ein Jahr | stimmt; K3-2 |
| `vorrangBgld`, `ausbildungBgld`, `gemeindeprogrammFehltBgld`, `massnahmenNoetigBgld` | §§ 18–21 | stimmt |
| `ruhtBgld`, `endetDurchBgld`, `imAmtBgld`, `kontaktperson…`, Berichte, Bestellfristen | §§ 46, 47, 48 Abs 8, 57, 67 | stimmt |
| `vorrangKtn`, `bereichsband`, `ausbildungVorrangKtn` | §§ 41, 42 | stimmt |
| `rechtGehtUeberKtn`, `ruhtKtn`, `imAmtKtn`, Berichte | §§ 55, 58 Abs 2, 70, 72 | stimmt |
| `tabelle18`, `feuerungsGrenze` | §§ 18, 19 | alle Werte, Bezugssauerstoff und Grenze 100 kW stimmen |
| `tabelle20`, `bhkwGrenze` (§ 20a) | §§ 20, 20a | alle Werte und Grenzen 0,25 und 1 MW stimmen, keine Lücke |
| `bhkwRegel` | § 38 Abs 4, § 39 Abs 4 | stimmt (Errichtung vor/nach 1. 7. 2010, Inbetriebnahme vor 20. 12. 2018, 5 MW, 2025/2030) |

## Stichprobe behobener Funde
F1 (Tiroler Direktzuschlag), F2 (alle Ausgänge), F3 (offene Bekanntmachung bei Verspätung), F4 (Absehensantrag ohne Gegenstand), F5 (Kopf NÖ), G2 (Tirol Widerruf bei `nein`): alle sechs stehen im Code.

`stand/`: keine Norm und keine Dateizuordnung verloren, alle Einträge mit Hash, kein `bekannt`.

## Nicht geprüft
* Zitierte Entscheidungen (VwGH, LVwG) nicht erneut geöffnet.
* `tabelle20Alt` (Fassung 2015) nicht erneut am alten Text verglichen; Anlage 2 FAV 2019, Ökodesign-VO 2015/1189 und 2015/1185, EG-K 2013, MCP-Richtlinie nicht gelesen.
* RIS-Indizes in `stand/` nicht am RIS bestätigt.
* BVergG 2018 §§ 353 bis 357, BVergGKonz, BVergGVS nicht neu gegengelesen; NÖ Fassungen ab 2027 nicht gesondert abgefragt.
* Funktionsdauer der städtischen Gleichbehandlungsbeauftragten in Kärnten.
* `zitate.py` offline: 16 Dokumente lagen dabei nicht im Zwischenspeicher.
