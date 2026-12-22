# Review GBG Paket 1 (§§ 0 bis 52), 50ca12f3..3862a6a5

Nur gelesen und von Hand nachgerechnet; nichts gebaut, keine Mutation, kein Gate.

## Befunde

### Klasse 1: falsches Recht

1. **§ 34 Abs 2 Z 3** (`p34/abs2`), `GBG/Eintragung.lean:232,292`, `Pruefungen/Wohnungskaufvertrag.lean:380`: `zeugen34` beseitigt in `maengel` jeden Beglaubigungsmangel, ohne Betrag, Sprengel oder Vollmacht zu prüfen; die Prüfung „Wohnungskaufvertrag“ gibt damit dem Muster mit 300 000 Euro Kaufpreis und zwei Zeugen „verbücherungsfähig“.
   Richtig: § 34 gilt nur bis 600 Euro; die Prüfung muss den Weg an `zeugenErsetzenBeglaubigung` (mit dem Kaufpreis des Entwurfs) binden oder ihn als Mangel führen. § 34 ist als Norm weiter in Kraft, für einen Wohnungskauf aber kein gangbarer Weg.

2. **§ 137 Abs 4 mit § 27 Abs 2** (`p27`), `GBG/Urkundennachweis.lean:117`, `GBG/Eintragung.lean:292`, `GBG/Vormerkung.lean:109`: `maengelNachDatum` filtert nur die Lesbarkeit. Bei einer 2005 datierten Urkunde ohne Firmenbuch- oder ZVR-Nummer (`personenBezeichnet := false`) steht der Mangel fest, und `vormerkbar35` sagt `.nein`.
   Richtig: Vor 2009 war nur die unverwechselbare Bezeichnung samt Geburtsdatum verlangt (`NOR12025543`). Vor 2009 muss `personenNichtBezeichnet` offen sein, solange die Eingabe Geburtsdatum und Registernummer nicht trennt. `maengel` und `vormerkbar35` brauchen das Datum oder die ausdrückliche Annahme „Urkunde ab 1. Mai 2012“ im Ergebnis bzw. in der Docstring.

3. **§ 439 ABGB gegen GBG § 42 und § 45 Abs 3**, `ABGB/Vormerkung.lean:95,110`: `klage_am_15_tag_loeschbar` sagt ohne Vorbehalt „löschbar, auch bei einem Ausspruch“. `GBG.Rechtfertigung` sagt für denselben Sachverhalt offen (14. Tag frei) bzw. `loeschungBewilligen = .nein` (Klage vor dem Löschungsgesuch). Die Annahme im Kopf behebt das nicht.
   Richtig ist die GBG-Antwort: § 45 Abs 3 behandelt die verspätete, aber vor oder am Tag des Löschungsgesuches erhobene Klage als rechtzeitig. Ob die Frist an einem freien Tag rückt, bleibt ohne Beleg offen (§ 903 Satz 3 ABGB gilt nach OGH-Rechtssätzen nicht für Klagsausschlussfristen; Fristengesetz und § 126 ZPO habe ich nicht geprüft). Zu einer Antwort: `rechtslage` nimmt Fristwahrung als `Wertung` aus `fristWahrt` und den Tag des Löschungsgesuches; die Aussage in „Spannungen“ („§ 439 sagt nichts über die späte Klage“) um § 45 Abs 3 ergänzen.

4. **§ 45 Abs 1** (`p45/abs1`), `GBG/Rechtfertigung.lean:104`: `loeschungBewilligen` kennt nur die Klage. Ohne Klage nach 14 Tagen sagt es `.ja`, auch wenn die Vormerkung durch Erklärung (§ 41 lit a) oder Exekutionsfähigkeit (lit b) zu rechtfertigen ist oder § 44 eine eigene Klage erspart.
   Richtig: § 42 gilt nur, wenn „die Rechtfertigung im Prozeßwege geschehen“ muss; dieser Tatbestand, § 44 und eine schon erfolgte Rechtfertigung gehören als Eingaben dazu (sonst `.offen`).

5. **§ 41 lit b** (`p41/litb`), `GBG/Vormerkung.lean:173`: `ausweisOderBehoerdenerkenntnis true` rechtfertigt jeden Fall des § 38, obwohl OGH RS0004687 (im Kopf nur zitiert) lit b auf lit a (Ausweis) und lit c (Behördenerkenntnis) beschränkt und die Sicherstellungsexekution (lit b des § 38) ausnimmt; RS0123114 ebenso.
   Richtig: Fall des § 38 als Parameter, für § 38 lit b nicht `.ja`; Spannung Wortlaut („in den Fällen des § 38“) gegen Rechtsprechung dokumentieren.

6. **§ 17 bei Höchstbetragshypothek** (`p17/t1`), `GBG/Nebenrang.lean:101`: `zinsenImKapitalrang .vertrag false` sagt `.nein`, ohne nach der Höchstbetragshypothek zu fragen. Dort decken Zinsen den Höchstbetrag ohne eingetragenen Zinsfuß (vgl. RS0003456 in `EO.Rang215`: Zinsen im Rang des Kapitals).
   Richtig: Parameter für die Höchstbetragshypothek, dann nicht `.nein`. Ebenso prüfen: `pfandbetragGenuegt` verlangt den Zinsfuß auch dort (`GBG/Hypothek.lean:135`; das habe ich nicht am RIS belegt).
   Zu `EO.Rang215` (`Rang215.lean:324`): Der Widerspruch besteht. `.leistung` bekommt den Kapitalrang ohne Frage, ob für vertragliche Zinsen ein Pfandrecht nach § 14 begründet ist (RS0060602). Zu ändern ist `Rang215` (Eingabe Zinsgrund und „Zinsen verbüchert oder Höchstbetrag“, sonst offen oder ausgeschlossen) und `Nebenrang` um den Höchstbetrag; dann rechnet eines der beiden aus dem anderen.

7. **Frage „Vormerkung“, § 45 Abs 3**, `Fragen/Wohnungskauf.lean:72`: „der 16. nicht mehr [rechtzeitig]“ ohne Hinweis, dass eine spätere Klage noch als rechtzeitig gilt, solange kein Löschungsgesuch überreicht ist; außerdem fehlt die Rechtfertigung durch Erklärung der Verkäuferin (§ 41 lit a).
   Richtig: beides in einem Satz ergänzen und als Annahme „keine Verlängerung nach § 43“ nennen.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

8. **§ 35** (`p35/t1`), `GBG/Vormerkung.lean:109`, `Fragen/Wohnungskauf.lean:72`: `.ja`, sobald nur besondere Erfordernisse fehlen, obwohl nach RS0060311, RS0060427 (Grundverkehr), RS0126077 (pflegschaftsgerichtliche Genehmigung) und RS0060261 (Einverleibung müsste möglich sein) keine Vormerkung stattfindet; alle vier stehen im Kopf, drei als „nicht modelliert“.
   Richtig: Eingabe „erforderliche Genehmigungen liegen vor“ oder Ergebnis bedingt; in der Frage nennen (Grundverkehr trifft gerade Wohnungskäufer).

9. **§ 16** (`p16/t1`), `GBG/Nebenrang.lean:80`: Alle Prozess- und Exekutionskosten `.ja`; RS0060466 (als Lesart zitiert) verlangt, dass sie „aus Anlaß der Sicherstellung und Einbringung der Hypothekarforderung“ aufgelaufen sind.
   Richtig: diesen Tatbestand als Eingabe.

10. **§ 49 Abs 2 und 3** (`p49/abs3`), `GBG/Vormerkungsfolgen.lean:130`: `gerechtfertigt = false` steht für „Vormerkung gelöscht“; eine noch schwebende Vormerkung ergibt damit „von Amts wegen löschen“.
    Richtig: drei Zustände (schwebend, gerechtfertigt, gelöscht); schwebend löscht nichts.

11. **§ 51 Abs 1** (`p51/abs1`), `GBG/Vormerkungsfolgen.lean:144`: `loeschungNurMitBeisatz true = true` auch bei Zustimmung des Afterpfandgläubigers oder Hinterlegung; RS0011467 (nicht modelliert) lässt die Löschung dann ohne diesen Beisatz zu.
    Richtig: Eingabe Zustimmung oder Hinterlegung.

12. **§ 49 Abs 4** (`p49/abs4`), `GBG/Vormerkungsfolgen.lean:130`: „nur zitiert“, ordnet aber an, dass Abs 1 bis 3 auch für die vorgemerkte Forderungsübertragung gelten.
    Richtig: `@key` an `loeschung49` mit Docstring „oder Besitzer der Forderung“.

13. **§ 47/§ 48 Abs 2** (`p48/abs2`), `GBG/Vormerkungsfolgen.lean:113`: `nichtbestehenAngemerkt` gibt `.ja` auch bei `dieselbeUrkundeUndRecht = false`, also auch für ein anderes Recht.
    Richtig: Urkunde und Recht trennen; die Anmerkung sperrt nur dasselbe Recht, unabhängig von der Urkunde.

14. **§ 21** (`p21/t1`), `GBG/Vormann.lean:87`: festes `false`, obwohl RS0115386 (§ 13c Abs 3 WEG) und RS0060699 Durchbrechungen nennen (beide „nicht modelliert“).
    Richtig: `Wertung` mit offen für gesetzliche Ausnahmen oder die Einschränkung „nach § 21 allein“ in der Docstring.

### Klasse 3: schwacher Satz/Test

keine.

### Klasse 4: Prosa

15. **Frage „zweimal verkauft“** (§ 440 ABGB), `Fragen/Wohnungskauf.lean:61`: „Die andere Person“ ohne Vorbehalt. OGH RS0083005: Bei Verleiten zum Vertragsbruch oder arglistigem Zusammenspiel kann der erste Käufer die Herausgabe der Liegenschaft verlangen.
    Richtig: diese Ausnahme und die Annahmen (beide Urkunden tauglich, keine Vormerkung oder Rangordnung) nennen. Für Laien ist das der wichtigste Satz; wer die Antwort als falsches Recht wertet, hat gute Gründe.

16. **§ 35**, `GBG/Vormerkung.lean:31`: Der Kopf führt RS0060261 als „Lesart zu `vormerkbar35`“, die Annahmen sagen, die Funktion prüfe das nicht.
    Richtig: als „nicht modelliert“ führen oder rechnen (siehe 8).

17. **§ 0**, `GBG/Gesetzeskopf.lean:55,58`: Sätze über Konstanten ohne Rechtsgehalt und ohne Aufrufer; „juengste Novelle nach Stammfassung“ steht als „Befund“.
    Richtig: Kopf nur zitieren, Befundzeile streichen.

## Zusatzfragen

### 1. Übergangsrecht

| Novelle | Ereignis | Stichtag, Richtung | Grenztage | gerechnet |
|---|---|---|---|---|
| GB-Nov 2008, § 27 Abs 2, 3 | Datum der (ersten) Unterfertigung | davor altes Recht | 31. 12. 2008 alt, 1. 1. 2009 neu | nirgends (Befund 2) |
| GB-Nov 2008, § 31 Abs 6 | Datum der Urkunde | davor altes Recht | ebenso | `vollmachtGenuegt` (alte Vorsorgevollmacht offen) |
| GB-Nov 2008, § 33 Abs 1 | Datum der Urkunde | davor alte lit d | ebenso | nicht; kein Ergebnisunterschied bei den Wertungen gefunden |
| GB-Nov 2012, § 27 Abs 1 | Datum der Urkunde | davor ohne Lesbarkeit | 30. 4. 2012 alt, 1. 5. 2012 neu | `maengelNachDatum` (richtig) |
| ErbRÄG 2015, § 33 Abs 1 | Tod | ab Stichtag neu | 16. 8. 2015 alt, 17. 8. 2015 neu | `oeffentlicheUrkundeGeeignet` |
| ErbRÄG 2015, §§ 23, 24 | keine weitere Regel | 1. 1. 2017 | nur Wortlaut | nicht nötig |
| ErwSchAG 2018, §§ 20, 31 | Ansuchen (Lesart) | 1. 8. 2018 | 31. 7. / 1. 8. 2018 | `vollmachtGenuegt`; Sachwalter-Löschung 30. 6./1. 7. 2019 |
| IRÄ-BG 2010, §§ 20, 25 | nicht in § 137 | 1. 8. 2010 (laut Paketbericht) | nicht geprüft | reiner Verweis |
| 2. Euro-JuBeG, § 34 | nicht geregelt | 1. 1. 2002 | 31. 12. 2001 offen, 1. 1. 2002 neu | `zeugenErsetzenBeglaubigung` |

Still heutiges Recht für ältere Urkunden oder Anträge: `GBG.Eintragung.maengel`, `einverleibbar`, `GBG.Vormerkung.vormerkbar35`, damit auch `EO` über `maengel` und die Prüfung. Zu § 27 Abs 2: Vor 2009 darf das Ergebnis bei fehlender Firmenbuch- oder Vereinsnummer nicht feststehen; das Geburtsdatum war schon vorher verlangt. BRÄG: in der Novellenliste des § 0 nicht vorhanden. Kleine Lücke ohne eigenen Befund: Die gewählte Erwachsenenvertretung gab es ab 1. 7. 2018, § 31 Abs 6 nennt sie erst ab 1. 8. 2018; das Modell rechnet so.

### 2. §§ 35 bis 49
Befunde 3, 4, 5, 8, 10. Beginn der Frist des § 42 (Tag nach der Zustellung, 14. Tag rechtzeitig) und Verlängerung (§ 43) sind richtig gerechnet. Folgen nach §§ 46 bis 48 richtig bis auf Befund 13. Die Spannung § 49 Abs 2 („alle Eintragungen“) gegen RS0112058 trägt der Wortlaut.

### 3. §§ 13 bis 18
Körper/Anteil, Höchstbetrag (Urkunde vor Ansuchen), Simultanhypothek richtig gelesen. Drei Jahre: Stichtag Eingabe, bei Stichtag 8. 12. 2026 ist 9. 12. 2023 „ja“, 8. 12. 2023 offen, 7. 12. 2023 für § 17 offen; stimmig mit `rueckstand216`. Widerspruch zu `EO.Rang215`: Befund 6.

### 4. §§ 21 bis 25
Kette nach § 22 (Lücke, Nachweis, leere Kette), § 22 Satz 2 und § 23 richtig; `vormaenner350` unverändert im Ergebnis. Nur Befund 14.

### 5. §§ 26 bis 34
Befunde 1, 2. Dreijahresfrist: zurück vom Ansuchen; Ausstellung am dritten Jahrestag genügt, einen Tag früher nicht; Ansuchen am 29. 2. offen; besondere Vollmacht ohne Frist; nur „gegen den Machtgeber“, für den Erwerber offen. Richtig.

### 6. §§ 8 bis 12, 20, 50 bis 52
Befund 11; sonst in Ordnung.

### 7. Nur zitierte Stellen
Berechtigt: §§ 1, 2, 6, 25, 28, 5 Satz 1, 7 Abs 1, 14 Abs 4 Satz 2, 31 Abs 3 Satz 1, 33 Abs 2, 43 (Abs 1 Satz 1, Abs 2), 30 Abs 1 Satz 3 (im Deckel des Abs 3 abgebildet), 42 Abs 2 (Prozessstoff; Satz 2 ordnet zwar „keine Präklusion“ an, ohne Rechenfolge), 45 Abs 2 Satz 2 (Verfahren). Nicht berechtigt: 49 Abs 4 (Befund 12).

### 8. Fragen, Webseite, geänderte Ergebnisse
Befunde 7, 8, 15. Frage „Vollmacht“ ist richtig. Unter `site/` sind zum Paket nur die Zeilen in `module.md` neu. Die Aussage „kein veröffentlichtes Ergebnis ändert sich für bisher mögliche Eingaben“ trifft zu: `zeugen34` ist ein neuer Konstruktor, `vormaenner350` rechnet gleich, `ABGB.Vormerkung` hat nur Prosa. Die Tabelle nennt den Signaturwechsel; für CORRECTIONS.md ist nach diesem Stand nichts nachzutragen. Wird Befund 3 behoben, ändert sich ein veröffentlichtes Ergebnis von `ABGB.Vormerkung` und gehört dann hinein.

### 9. Rechtsprechung
Widersprüche zu Funktionen: RS0004687/RS0123114 (Befund 5), RS0060311/RS0060427/RS0126077 (8), RS0011467 (11), RS0115386 (14), RS0060466 (9). Die übrigen durchgesehenen Rechtssätze (Anfänge aller, je etwa 230 Zeichen) widersprechen nach diesem Überblick keiner Funktion. RS0112473 betrifft mehrere Anteile desselben Eigentümers, nicht den Teil eines Anteils.

### 10. Häufige Fehler
Funktion ohne Tatbestand: 1, 4, 5, 9. Zwei Antworten: 3, 6. Stille Voreinstellung (heutiges Recht): 2. Festes Ja/Nein: 10, 11, 14. Sätze ohne Rechtsgehalt: 17. Die meisten neuen Funktionen haben außer ihren Sätzen keinen Aufrufer (für eine Modulbibliothek kein eigener Befund).

## Werkzeuge

* stellen: `107/107 Absätze, 135/135 Sätze zugeordnet; 0 Fehler, 0 Warnungen` (geänderte Lean-Module ohne Wurzeldatei).
* hinweise (GBG-Module): 0 Fehler, 0 Hinweise; 59 Rechtssatz-Zitate geprüft, 0 nicht prüfbar.
* mutiere: nicht gelaufen (VM-Last). Laut Paketbericht fünf gleichwertige Überlebende, ein Satz ohne eigenen Mutanten (Befund 17), `einverleibbar` mit Handmutant; nicht nachgeprüft. Die dort begründeten Fälle sind plausibel.

## Satz für Satz

| § | Ergebnis |
|---|---|
| 0 | 17 |
| 1, 2, 3, 5, 6, 7 | in Ordnung |
| 4, 8, 9 | in Ordnung |
| 10, 11, 12, 19 | in Ordnung |
| 13, 14, 15 | in Ordnung (Hinweis zu § 14 bei Befund 6) |
| 16 | 9 |
| 17 | 6 |
| 18 | in Ordnung |
| 20, 25, 52 | in Ordnung |
| 21 | 14 |
| 22, 23 | in Ordnung |
| 26, 28, 29, 30, 32, 33 | in Ordnung (32, 33 mit Befund 2 zum Datum) |
| 27 | 2 |
| 31 | in Ordnung |
| 34 | 1 |
| 35 | 2, 8, 16 |
| 36, 37, 38, 39, 40 | in Ordnung |
| 41 | 5 |
| 42, 43, 44 | in Ordnung (3) |
| 45 | 4, 7 |
| 46 | in Ordnung |
| 47, 48 | 13 |
| 49 | 10, 12 |
| 50 | in Ordnung |
| 51 | 11 |

## RIS-Schreibfehler

keine aufgefallen.

## Eigene Mutanten

keine (Auftrag: nicht bauen).

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

Kein Build, kein Gate, keine Mutation; alle Ergebnisse aus dem Code gelesen. Übergangsbestimmungen in den Artikeln der Novellen selbst (nur § 137 GBG gelesen) und Fassungen vor 2008. Entscheidungstexte; Rechtssätze je Paragraph nur die zehn der Vorbereitung. Fristengesetz 1961 und § 126 ZPO zur Klagefrist.

## Zählung

Klasse 1: 7. Klasse 2: 7. Klasse 3: 0. Klasse 4: 3.

1. K1: `zeugen34` macht den 300 000-Euro-Vertrag verbücherungsfähig.
2. K1: Vor-2009-Urkunden: Firmenbuch-/ZVR-Nummer wird still verlangt.
3. K1: `ABGB.Vormerkung` 15. Tag löschbar gegen § 45 Abs 3.
4. K1: `loeschungBewilligen` ohne Tatbestand „Rechtfertigung im Prozessweg“.
5. K1: § 41 lit b auch für Sicherstellungsexekution (RS0004687).
6. K1: Zinsen ohne Zinsfuß auch bei Höchstbetrag `.nein`; `EO.Rang215` widerspricht.
7. K1: Frage Vormerkung verschweigt § 45 Abs 3.
8. K2: § 35 ohne Genehmigungen.
9. K2: § 16 ohne Anlass der Kosten.
10. K2: § 49 schwebend gleich gelöscht.
11. K2: § 51 ohne Zustimmung/Hinterlegung.
12. K2: § 49 Abs 4 nur zitiert.
13. K2: Feststellungsanmerkung sperrt jedes Recht.
14. K2: § 21 festes Nein trotz Ausnahmen.
15. K4: Doppelverkauf ohne Arglist-Ausnahme.
16. K4: RS0060261 als Lesart, nicht gerechnet.
17. K4: Sätze zum Gesetzeskopf ohne Rechtsgehalt.

## Behebung

Jeder Befund wurde am Normtext und, wo genannt, am Rechtssatz geprüft; alle tragen.

1. Behoben: `Pruefungen.Wohnungskaufvertrag` rechnet `.zeugen34` mit `zeugenErsetzenBeglaubigung` und dem Kaufpreis (`zeugen_nur_bis_600_euro`: 600 Euro ja, 600,01 Euro und 300 000 Euro Mangel).
2. Behoben: Urkundendatum an `maengel`, `einverleibbar`, `vormerkbar35`; neues Feld `registernummernAngegeben`; `maengelNachDatum` in `maengel` aufgegangen (`uebergang_2009_und_2012`).
3. Behoben: `ABGB.Vormerkung.rechtslage` rechnet aus `GBG.Rechtfertigung.loeschungBewilligen`. Freier 14. Tag bleibt offen: § 89 GOG regelt nur den Postenlauf, § 126 ZPO betrifft die Fristen der ZPO, das Fristenablauf-Hemmungsgesetz ist aufgehoben; keiner der drei entscheidet für die Klagefrist.
4. Behoben: `loeschungBewilligen` hat `klageNoetig` und `gerechtfertigt`.
5. Behoben: § 41 lit b nach Titel des § 38, Sicherstellungsexekution `nein`; Spannung im Kopf (RS0004687, RS0123114).
6. Behoben: `zinsPfandrechtBegruendet` (RS0060602, Höchstbetrag RS0003420) in `GBG.Nebenrang`, von `EO.Rang215.prioritaetNach216` verwendet; `pfandbetragGenuegt` verlangt beim Höchstbetrag keinen Zinsfuß.
7. Behoben: Frage nennt die Erklärung der Verkäuferin, § 43 und § 45 Abs 3.
8. Behoben: `genehmigungenNachgewiesen`; die Frage nennt das Grundverkehrsrecht.
9. Behoben: Eingabe zum Anlass der Kosten.
10. Behoben: drei Stände (`Vormerkungsstand`).
11. Behoben: Eingabe Zustimmung oder Hinterlegung.
12. Behoben: `@key` für § 49 Abs 4 an `loeschung49`.
13. Behoben: Urkunde und Recht getrennt.
14. Behoben: `eintragungGegenVormann` ist eine `Wertung` mit Eingabe gesetzliche Ausnahme.
15. Behoben: Ausnahme nach RS0083005 und die Annahmen in der Antwort.
16. Behoben: RS0060261 als ‚nicht modelliert‘ geführt.
17. Behoben: `GBG.Gesetzeskopf` ist reiner Text.
