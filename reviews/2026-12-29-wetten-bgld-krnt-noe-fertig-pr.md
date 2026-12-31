# Review: Wettgesetze Burgenland, Niederösterreich, Kärnten (vor dem PR)

Geprüft nach der Skill „semantische Prüfung“ gegen die gespeicherten Gesetzestexte; ohne Build und RIS. Keine Rechtsauskunft.

## Eigene Antworten aus dem Text (vor dem Lesen des Codes) gegen das Modell

- Bgld Gewinstgebühr: 1000/1000 h: 50 h; 1001/1000 h: höchstens 51 h (Anm. 2 gegen Anm. 3); 20/1000 h: 0. Modell gleich (bei 1001 `none`).
- Bgld § 11 Abs 2: ohne Bezifferung 1 000 000; bei 100 Euro Gewinn zwei Lesarten (200 / 1 000 000). Modell gleich. 2000,01 Euro: Ausweis; 47 h: zu spät. Gleich.
- NÖ: 15/30 Tage: 226; 14/30: 105,47 (Modell 105,46, siehe F6); März 2027: 18. 5. 2027; 600 Euro: verboten; 5 Euro am Terminal: Karte. Abstand: über 100 m, nur außerhalb des Veranstaltungsorts (Modell: Bedingung fehlt, F1).
- Kärnten: 3 Uhr: nein; Sperre nach einem Jahr: nein; genau 72 600: offen; 14 Tage/9 Veranstaltungen: vorübergehend; § 12e: 22 000 bzw. 200 / 1 000 000 offen. Gleich.

Die Wortlautzitate der Dateiköpfe wurden maschinell gegen die Texte geprüft: keine Abweichung.

## Funde

**F1 (Klasse 1)** `NOeWettG/Wettschutz.lean:101` `abstandGewahrt`. § 4 Abs 2: „Die Entfernung zwischen Wettannahmestellen **außerhalb des Veranstaltungsortes** (Abs. 3 Z. 2) muss mehr als 100 m …“. Die Eingabe fehlt: Zwei Stellen am Veranstaltungsort, 50 m auseinander, ergeben `some false`. Fix: Parameter `amVeranstaltungsort : Bool` (eine der beiden Stellen), im Ergebnis `||`, mit Beispiel.

**F2 (Klasse 2)** `BgldWettGebG/Gebuehren.lean:49-52` (auch :203). Behauptet: bei 1 000 h Einsatz sei die Gebühr für Gewinne 1 001 bis 1 059 h offen, „ab 1 060 h sind es wieder 110 h“. Nachgerechnet liefert die Definition `none` auch für 2 001–2 119, 5 001–5 319, 10 001–11 429, 11 434–11 439 und 20 001–23 339 h; und ab 1 101 h ist der Betrag nicht mehr 110. Fix: „an der ersten Stufengrenze 1 001 bis 1 059 h; 1 060 h: 110 h; ebenso an jeder weiteren Stufengrenze (z. B. 2 001 bis 2 119 h)“, dazu ein Beispiel `gewinstGebuehr 2001 1000 = none`.

**F3 (Klasse 2)** `Fragen/WettenLaender.lean:93` „Bei schweren Fällen gilt Abs 2“. § 12e Abs 2 gilt nur für die aufgezählten FM-GwG-Bestimmungen; sonst bleiben 22 000 (so auch `schwerHoechstbetrag … false`). Fix: „Bei schweren Verstößen gegen eine in Abs 2 aufgezählte Bestimmung …“.

**F4 (Klasse 2)** `Fragen/WettenLaender.lean:89` nennt den Bezug von „im Kalenderjahr“ auf die Zeitgrenze „offen und hier nicht berücksichtigt“; `KrntTBWG/Bewilligung.lean:29` legt als Lesart fest, es gelte für beide Grenzen. Fix: in beiden dieselbe Aussage (Lesart nennen).

**F5 (Klasse 3)** `KrntTBWG/Bewilligung.lean:96` `reicht`/`reichtAm`. § 3 Abs 1 lit d verlangt „für einen Zeitraum von mindestens einem Jahr unwiderruflich“; beides ist weder Eingabe noch unter „Nicht modelliert“ (dort nur „lit a bis c und e“). `true` auch für eine widerrufliche Bestätigung über einen Monat. Fix: umbenennen in `betragReicht` oder mindestens Doc-Kommentar und „Nicht modelliert“ ergänzen (besser: zwei Eingaben).

**F6 (Klasse 3)** `NOeWettG/Wettterminalabgabe.lean:91` (Kopf :31, Fragen). Das Modell wendet für die Frist die BAO an, schneidet aber Cent ab (10 546), obwohl der Kopf die Rundung offen nennt. Aus dem Gedächtnis, im RIS zu prüfen: § 204 BAO rundet Abgaben kaufmännisch auf Cent (10 547). Fix: nach Prüfung kaufmännisch runden, sonst `none` bei nicht aufgehendem Anteil.

**F7 (Klasse 3)** `KrntTBWG/Bewilligung.lean:124` `voruebergehend 365 0 = true`: ohne Veranstaltung greift „bei höchstens drei Veranstaltungen“ nicht (unmögliche Eingabe, § 2 Abs 1 lit a). Fix: `tage ≤ 14 ∨ (1 ≤ v ∧ v ≤ 3)`.

**F8 (Klasse 3)** `NOeWettG/Wettschutz.lean:94` `dauerZulaessig` und `KrntTBWG/Wettschutz.lean:96` `erstdauerZulaessig` geben für `ende` vor `von` `.ja`. Fix: `none`.

**F9 (Klasse 3)** `NOeWettG/Wettschutz.lean:101` `altbestand`: unklar, welche der zwei Stellen. § 31 Abs 6 befreit „jene Wettannahmestellen“, die weiterbetrieben werden durften; ob eine neue Stelle neben einer alten Abstand halten muss, sagt er nicht. Fix: Doc-Kommentar „die zu prüfende Stelle“; alter Nachbar als offene Lesart.

**F10 (Klasse 3)** `NOeWettG/Wettschutz.lean:85` `sorgfaltBetrag`: § 15 Abs 1 Z 2 zählt verbundene Wettvorgänge zusammen; der Doc-Kommentar sagt das nicht (1 500 als Teil von 3 000 ergäbe `some false`). Fix: „Summe der verbundenen Vorgänge“.

**F11 (Klasse 3)** `BgldWettGebG/Gebuehren.lean:127-136`. Anm. 2 (Aufrunden) gilt nur für die Gewinstgebühr; für Einsatz-, Totalisator- und Pauschalgebühr ist das Aufrunden eine freie Lesart ohne Beispiel zur Gegenlesart (Einsatz 201 h: 10,05 h → 11). `einsatzGebuehr 0 = 10` ist zudem eine unmögliche Eingabe. Fix: Gegenlesart mit Beispiel nennen oder `none` bei Bruchteil; Einsatz 0 → `none`.

## Klasse 4

- `Gebuehren.lean:60`: „Rechtsfolge nur für den Wortlaut vor 1920“ ist unverständlich; §§ 6 Abs 1 und 2, 7, 8 fehlen unter „Nicht modelliert“.
- `KrntTBWG/Strafen.lean:50`: § 12 Abs 4 (Versuch), §§ 12f bis 12h fehlen; `KrntTBWG/Wettschutz.lean:46`: § 9b Abs 7 bis 10 fehlen.
- `NOeWettG/Wettschutz.lean:145`: „ohne Karte am Schalter“ doppelt. `Fragen`: „Gewinnstgebühr“; :64 „nicht davor“ belegt das Beispiel nicht (Beispiel 31. 12. 2020 ergänzen).

## Erledigung

Aus diesem Review und einer zweiten, getrennten Durchsicht nur der Lean-Aussagen:

- F1, F9 (Mindestabstand): Eingabe „am Veranstaltungsort“ ergänzt, Altbestand auf die geprüfte Wettannahmestelle bezogen.
- F2: Kopf nennt Bereiche ohne Gebühr an jeder Stufengrenze.
- F3, F4: Fragen neu in der Form „Frage/Antwort“; die schwere Strafe nur für aufgezählte Bestimmungen, die Lesart zum Kalenderjahr wie im Kopf.
- F5: `reicht` heißt `betragReicht`; Dauer und Unwiderruflichkeit (§ 3 Abs 1 lit d) als nicht geprüft genannt.
- F6: Geht die anteilige Abgabe nicht in Cent auf, gibt das Modell `none` (Rundung offen).
- F7, F8: null Veranstaltungen erfüllen die Veranstaltungsgrenze nicht (Lesart); Ende vor Beginn gibt `none`.
- F10, F11 und Klasse 4: Doc-Kommentare, „Nicht modelliert“-Listen und Schreibweisen ergänzt; kein Einsatz gibt `none`.
- Lean-Aussagen: Lesart B für § 28 Abs 3 NÖ mit Satz ergänzt; `vorstufe` ohne Einsatz gibt `none`; die Monatstage folgen aus dem Datum;
  Beispiele für bisher unerreichte Ausgänge; `gesamtRahmen` heißt `mindestRahmenGesamt`.


## Schlussprüfung

Jede modellierte Bestimmung noch einmal gegen den gespeicherten Gesetzestext gelesen. Geändert:

- **Klasse 2**, `Fragen/WettenLaender.lean` und `NOeWettG/Wettterminalabgabe.lean`: § 23 Abs 2 zählt Tage, an denen das Terminal
  aufgestellt oder in Betrieb war; die Fragen nannten nur den Betrieb.
- **Klasse 2**, `site/befunde.md`: Der Befund zum burgenländischen Tarif sagte, zwei Regeln ließen sich nicht zugleich anwenden. Anmerkung 3
  begrenzt den Tarif; offen ist nur der genaue Betrag unter der Grenze.
- **Klasse 3**, `KrntTBWG/Wettschutz.lean`: zusammenhängende Vorgänge (§ 9c Abs 2 Z 2) im Doc-Kommentar genannt; ebenso für § 2e Abs 1 Z 2 im Burgenland.
- **Klasse 4**: `garantieReicht` prüft nur Betrag und Dauer; Übersicht der Altersgrenzen nennt die drei Länder.
