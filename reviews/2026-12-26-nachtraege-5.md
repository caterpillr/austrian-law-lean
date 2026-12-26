# Nachträge 5: restliche Fristfunktionen und Rechtsprechung zu den Nachträgen

Stand 26. Dezember 2026. Baut auf `reviews/2026-12-26-nachtraege-4.md` auf. Alle Befunde sind gegen den Gesetzestext im RIS
geprüft. Inoffiziell, keine Rechtsauskunft.

## A. Umgestellte Funktionen aus Tabelle C

Alle rechneten vorher ganze Monate, Jahre oder Wochen. „Rückt“: Ein freier letzter Tag verschiebt das Ende.

| Funktion | Stelle und tragende Worte | Art | Vorher | Nachher |
|---|---|---|---|---|
| `VGG.Frist.beweislageDigitalesElement`, `VGG.Mangel.aktualisierungspflichtNoch` | §§ 10, 11 VGG | Zeitraum, rückt nicht | zwölf Monate und einige Tage: Vermutung | Ende am Jahres- bzw. Monatstag |
| `VerG.Organe.ohneVertreterAufzuloesen` | § 2 Abs 3 VerG, „innerhalb eines Jahres ab seiner Entstehung“ | Frist, rückt (Zivilrecht) | ein Jahr und einige Tage: keine Auflösung | `Wertung`, Daten |
| `VerG.Organe.mitteilungRechtzeitig` | § 28 Abs 2 VerG, vier Wochen | Handlung, rückt (AVG oder Art 5) | vier Wochen und einige Tage: rechtzeitig | `Wertung`, Daten |
| `WGG.Eigentum.einwendungRechtzeitig` (mit `WGG.Fixpreisverfahren.gerichtHatFestzusetzen`) | § 18 Abs 3a Z 2 WGG, „binnen sechs Monaten … gerichtlich geltend gemacht“ | Klage, rückt (§ 126 ZPO oder § 903 ABGB) | sechs Monate und einige Tage: rechtzeitig | `Wertung`, Daten |
| `WGG.Eigentum.erklaerungRechtzeitig` | § 15e Abs 3 WGG, „binnen sechs Monaten schriftlich“ | Erklärung, rückt | ebenso | `Wertung`, Fristbeginn als Datum |
| `WGG.Mietrecht.ersatz`, `ersatzVoraussetzungen` | § 20 Abs 5 WGG, „in den letzten zwanzig Jahren“ | Rückblick, rückt nicht | zwanzig Jahre und einige Monate: ersatzfähig | auf den Tag; neue `abschreibung` für die vollendeten Jahre |
| `AVRAG.Betriebsuebergang.gesperrtNachAbs1Satz2` | § 4 Abs 1 AVRAG, „innerhalb eines Jahres nach Betriebsübergang“ | Zeitraum | ein Jahr und einige Tage: gesperrt | bis zum ersten Jahrestag |
| `AVRAG.Betriebsuebergang.veraeussererHaftungAbfertigung` | § 6 Abs 2 AVRAG, „fünf Jahre nach dem Betriebsübergang“ | Zeitraum (Lesart: der Anspruch muss darin entstehen) | fünf Jahre und einige Tage: Haftung | bis zum fünften Jahrestag |
| `StGB.Taetigkeitsverbot.pruefungUeberfaellig` | § 220b Abs 3 StGB, „mindestens alle fünf Jahre“ | Pflicht des Gerichts; Verschiebung offen | fünf Jahre und einige Wochen: nicht überfällig | ab dem Tag danach überfällig, an freien Tagen `offen` |
| `EisbG.Betrieb.pruefstand` (neuer Ausgang `offen`) | § 19a Abs 1 EisbG, „in einem Zeitraum von jeweils fünf Jahren“ | Pflicht; Verschiebung offen | ebenso: rechtzeitig | ebenso |
| `VZKG.Basiskonto.zahlungsvorgangGrund` | § 27 Abs 2 Z 2 VZKG, „in mehr als 24 aufeinanderfolgenden Monaten“ | Zeitablauf, zwei Zählweisen | 24 Monate und einige Tage: kein Grund | nein bis zum 24. Monatstag, ja nach 25 vollen Kalendermonaten, dazwischen `offen` |
| `DSG.Grundrecht.beschwerdeRechtzeitig` | § 24 Abs 4 DSG, „binnen eines Jahres“, „längstens aber binnen drei Jahren“ | Handlung, rückt | ein Jahr und einige Tage: rechtzeitig | `Option Wertung`, Daten |
| `AlVG.Altersteilzeit82.erfuellungSchadetNicht` | § 82 Abs 8 AlVG, „für den jeweils in Z 1 bis 3 genannten Zeitraum“ | Zeitraum | 54 volle Monate und einige Tage: schadet nicht | ab Laufzeitbeginn auf den Tag |
| `AlVG.Altersteilzeit82.abs6Satz2` | § 82 Abs 6 AlVG, „höchstens sechs Monate“ | Zeitraum | sechs Monate und einige Tage: erfasst | bis zum Monatstag |

Jede Funktion hat Sätze zu beiden Grenztagen und, wo der letzte Tag frei sein kann, ein Beispiel dazu. Ob das COVID-Sonderrecht
vom Frühjahr 2020 gilt, rechnet keine der Funktionen; wo eine Frist betroffen sein kann, steht der Vorbehalt im Kopf des Moduls.
Kein Befund der Tabelle C hat sich als richtig gerechnete „vollendete Monate“ erwiesen.

## B. Zweite Suche (Parameter und Felder `jahre…`, `monate…`, `wochen… : Nat`)

749 Treffer (Definitionen und Strukturfelder, die eine solche Zahl mit einer Konstante vergleichen). Zusätzlich behoben:

| Funktion | Stelle | Vorher | Nachher |
|---|---|---|---|
| `AlVG.Notstandshilfe.voraussetzungenErfuellt` | § 33 Abs 4 AlVG, „innerhalb von fünf Jahren nach Erschöpfung“ | 60 Monate und einige Tage: rechtzeitig | Daten, Verlängerung in Tagen, `Wertung` |
| `NAG.Titel.daueraufenthaltErloschen` | § 20 Abs 4 NAG, „länger als zwölf aufeinander folgende Monate“ | zwölf Monate und einige Tage: nicht erloschen | ab dem Tag nach dem Monatstag |
| `ABGB.Schenkungsanrechnung.pruefeHinzurechnungPflichtteil` | § 782 Abs 1 ABGB, „in den letzten beiden Jahren vor seinem Tod“ | volle Monate (im Kommentar benannt, falsch gerechnet) | Übergangstag und Todestag |
| `WGG.Finanzierungsbeitrag.preisbasisOk` | § 17 Abs 6 WGG, „nicht länger als ein Jahr“ | zwölf Monate und einige Tage: zulässig | bis zum Jahrestag |
| `AMSG.Weiterbildungsbeihilfe.pruefe` | § 37e Abs 2 AMSG, „frühestens drei Monate vor Beginn“ | drei Monate und einige Tage vorher: nicht zu früh | Antragstag und Beginn |

Nicht geändert, offen oder so gewollt:

* **Offen (echter Verdacht, nicht behoben):** `NAG.DauerFamilie.durchbrochen` (§ 45 Abs 4 NAG, „insgesamt länger als zehn
  Monate“): Die Summe mehrerer Aufenthalte braucht Zeiträume statt einer Monatszahl. `EStG`, Alleinerzieher („mehr als sechs
  Monate“, alte Fassung mit Schillingbeträgen). `BPGG`, Weiterleistung bei stationärem Aufenthalt (Grenze drei, Wortlaut
  mehrdeutig). `Raumordnung` (Burgenland, Salzburg: `monateSeitWidmung`), `WrKGG` (`monateSeitUebernahme`) und die
  Tourismusabgaben (`wochenOhneHauptwohnsitz`): Text nicht geprüft.
* **Gewollt:** `UVG` (`haftMonate`) und `StGB.Vorstrafe` (`fristMonate`) runden nach ihrer Beschreibung angefangene Monate auf.
  Vereinbarte oder festgesetzte Dauern (KartG, VbVG, Ausbildungskosten, Altersteilzeit-Verlängerungen, `abs6Satz3`, Strafmaße),
  Dienstjahre und Vergleiche der Form „mindestens N vollendete“ sind richtig.

## C. Rechtsprechung (25 Abrufe)

| Abfrage | gelesen | Ergebnis |
|---|---|---|
| `TierschutzG §24a` LVwG (51 Treffer) | 8 Rechtssätze | LVwG Steiermark 30.6-1804/2018 deckt `kennzeichnungRechtzeitig` und `meldungRechtzeitig`; zur Zahl der Strafen widerspricht LVwG Niederösterreich LVwG-S-1814/001-2023 (nicht modelliert). Beide im Kopf von `TSchG/Hundehaltung.lean`. Die Entscheidungstexte und die übrigen Treffer nicht gelesen. |
| `UVG §18` Justiz (6) | alle 6 | keiner betrifft die Dreimonatsfrist des Abs 1; keine Änderung |
| `ASGG §39` Justiz mit `222` bzw. `Notfrist` | 0 Treffer | die 20 Rechtssätze zur Norm sind weiterhin nicht durchgesehen |
| `NAG §19 Abs7` VwGH (2) | 2 | 2009/22/0197 trägt `persoenlicheAusfolgung`, im Kopf von `NAG/Titel.lean` |
| `NAG §21a` VwGH mit `unmündig*` (3) | 1 (Ra 2020/22/0018) | trägt `unmuendigVomDeutschnachweisBefreit`, im Kopf; die übrigen 19 Treffer zu § 21a Abs 4 nicht gelesen |

Keine Entscheidung widerspricht einer Funktion.

### Trefferzahlen zu den geänderten Normen (nur gezählt, nicht ausgewertet)

| Norm | Treffer |
|---|---|
| VGG § 11 | Justiz 1, LVwG 0 |
| VerG § 2 | VwGH 1, LVwG 10 |
| VerG § 28 | VwGH 3, Justiz 0, LVwG 0 |
| WGG § 15d; § 15e | Justiz 2; Justiz 0, LVwG 0 |
| WGG § 17; § 18; § 20 | Justiz 27; 11; 38 |
| AVRAG § 4; § 6 | Justiz 5; Justiz 20, LVwG 0 |
| StGB § 220b | Justiz 3, LVwG 0 |
| EisbG § 19a; VZKG § 27 | 0; Justiz 0, LVwG 0 |
| DSG § 24 | VwGH 154, LVwG 1 |
| AlVG § 33; § 82 | VwGH 159, LVwG 1; VwGH 2 |
| NAG § 20 | VwGH 146, LVwG 363 |
| ABGB § 782 | Justiz 15 |
| AMSG § 37e | VwGH 0 |

## Prüfung

* Bau mit `--wfail`: alle geänderten Module und ihre direkten Aufrufer.
* Prüfskripte: `module_erzeugen.py --pruefen`, `stellen.py --streng`, `hinweise.py --nur-fehler`, `zitate_gate.py`,
  `kernlogik.py`, `check_sources.sh --ohne-tests`, `test_ris.py`, `test_gesetze.py`, alle `test_uebersicht_*.py`, Prüfungen
  auf doppelte Satznamen und Modultabellen: ohne Fehler. Kein Gate, kein Vollbau.
* Mutation der geänderten Definitionen (`tools/mutiere.py`): Im ersten Lauf blieben Grenzfälle ohne Satz (Warenkauf mit
  digitalen Elementen unter zwei Jahren, Karfreitag bei `VerG` und `WGG`, Aufwendung bzw. Preisbasis oder Ereignis am selben
  Tag, Laufzeitbeginn nach § 82 AlVG); die Sätze sind ergänzt, der zweite Lauf tötet sie. Übrig sind
  * fünf gleichwertige Mutanten: zwei Mal vertauschte Argumente von `Wertung.und`, der Tag 0 statt 1 bei `VZKG`, zwei
    unmögliche Kalendertage bei `AlVG.Altersteilzeit82.abs6Satz2`;
  * sechs Lücken in Zweigen, die dieser Zweig nicht geändert hat: vier Ausgänge in
    `ABGB.Schenkungsanrechnung.pruefeHinzurechnungPflichtteil` (§§ 784, 785, 782 Abs 2) und die Grenzen 20 Wochenstunden und
    drei Monate in `AMSG.Weiterbildungsbeihilfe.pruefe` (offen).

## Gate

Volles Gate am 26. Dezember 2026 auf `90f0325fa`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
