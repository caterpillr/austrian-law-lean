# Review: K-BStG Kärnten, Grab, Strafen, Totenbeschau (25. 12. 2026)

Gegenstand: `KtnBStG/Grab`, `KtnBStG/Strafen`, `KtnBStG/Totenbeschau` und die `frage_ktn_*`-Sätze in `Fragen/BestattungGrabStmkKtn`.
Erst ohne Kenntnis der Module aus dem RIS-Text beantwortet, dann verglichen. Inoffiziell, keine Rechtsauskunft.

Ohne Abweichung: Exhumierung (Zwecke, Gesundheit, Bundesrecht), Benützungsdauer 10 und 25 Jahre, Gemeinschaftsgrab am Grenztag
(auch 29. Februar), Intervalle 5 und 10 Jahre, sechs Wochen (42 Tage), Sonderanlage nach § 20 Abs 6, 24 Monate, Antrag nach § 27a,
Strafrahmen und literae des § 29, Anzeigepflicht, 36 Stunden, 24 Stunden, Aschenmenge unter der Hälfte, die Stichtage
der §§ 14, 15, 16, 23a, 25, 26a und 27a samt Vortag, der wörtliche Rechtssatz zu Ra 2018/04/0146.

## Klasse 1: verdrehte Ungleichung oder Rundungsrichtung

Keine.

## Klasse 2: sachlicher Widerspruch

1. `KtnBStG/Totenbeschau.lean:242-249`, `entnahmeZulaessig`, und `Fragen/BestattungGrabStmkKtn.lean:39-43`,
   `frage_ktn_schmuckstueck`: § 23a Abs 2a erlaubt die Entnahme nur „bei der Aufnahme der Asche in die Urne (Abs. 1)“. Diese
   Voraussetzung fehlt als Eingabe, im Doc-Kommentar, im Kopf und in der Antwort. Gegenbeispiel: Die Urne des Vaters ist seit Jahren
   beigesetzt; die Antwort sagt trotzdem „Ja“. Vorschlag: Eingabe `beiAufnahme : Bool` (nein, wenn nicht), Antwort ergänzen.
2. `KtnBStG/Totenbeschau.lean:137-145`, `veraenderungZulaessig` bei `verdacht`: § 3 Abs 2 lässt neben der Wiederbelebung nur die
   „Veränderung der Lage der Leiche“ aus zwingenden Gründen zu. Die Funktion gilt laut Doc-Kommentar auch für das Verbringen und gibt
   mit `zwingend = .ja` auch dafür `ja`. Vorschlag: nach Lageänderung und Verbringung unterscheiden; bei Verdacht und Verbringung
   zählt `zwingend` nicht (oder `offen` als genannte Lesart).
3. `Fragen/BestattungGrabStmkKtn.lean:32-37`, `frage_ktn_vermischen`: Gefragt ist, ob man die Asche der Eltern „gemeinsam in einer Urne
   aufbewahren“ darf und dafür bestraft wird. Die Antwort behandelt nur das Vermischen. Wer die Urne privat aufbewahrt, braucht eine
   Bestattungsanlage (§ 17 Abs 1: Beisetzung „nur in einer Bestattungsanlage“; § 19 Abs 8, § 22 Abs 1), und § 17 Abs 1 und § 22 Abs 1
   stehen im Strafkatalog (§ 29 Abs 1 lit b und g). „Im Strafkatalog nicht genannt“ liest sich als straflos. Auch die Urne wird nach
   § 23a Abs 3 nicht an beliebige Personen ausgefolgt. Vorschlag: Antwort ergänzen.

## Klasse 3: überzogen oder nicht mitgeprüft

4. `KtnBStG/Grab.lean:208-211`, `informationRechtzeitig`: Die Sechs-Wochen-Pflicht gilt nur für Überprüfungen, „an der der Amtsarzt
   … mitwirken soll“; bei Sonderanlagen für Asche wirkt er nicht mit (§ 24 Abs 1a Satz 1). Die Funktion hat keine `Anlage` und gibt
   auch dort `nein`. Vorschlag: `Anlage` als Parameter, dort „keine Pflicht“.
5. `KtnBStG/Grab.lean:167-170`, `mitteilungRechtzeitig`: § 26 Abs 5 gilt erst seit 1. August 2019, Anlage 1 regelt das Erlöschen kurz
   danach nicht. `mitteilungRechtzeitig ⟨2019,8,1⟩ ⟨2019,9,1⟩ = some .nein`, obwohl sechs Monate vorher noch keine Pflicht bestand.
   Ebenso `gemeinschaftsgrabZulaessig ⟨2019,8,1⟩ ⟨2019,1,1⟩ true false true = some .ja` für ein vor § 26 Abs 6 erloschenes Recht.
   Vorschlag: für beide Altfälle `offen` und die Lesart im Kopf nennen.
6. `KtnBStG/Totenbeschau.lean:190-202`, `aufbahrungAusserhalb` (Halle vorhanden, nicht ortsüblich: `nichtZuErteilen`), und die Antwort
   zu `frage_ktn_kirche` („nur erteilen, wenn …“): § 15 Abs 2 Satz 3 sagt „darf … auch dann erteilt werden, wenn“, nicht „nur“. Das
   Nein ist ein Umkehrschluss. Er liegt nahe („auch dann“, § 15 Abs 1), steht aber nicht unter „Lesarten“. Vorschlag: dort als Lesart mit
   Gegenlesart nennen.
7. `KtnBStG/Grab.lean:246-250`, `verwahrungEndet`: Der Doc-Kommentar fragt „Darf der Rechtsträger … vernichten?“. § 26a Abs 5 sagt nur,
   wie lange mindestens zu verwahren ist, nichts über das Vernichten (bei Übergabe an die Gemeinde erst recht nicht). Vorschlag:
   „Ist die Verwahrungspflicht nach Abs 5 zu Ende?“.

## Klasse 4: kleinere Unschärfen

8. `KtnBStG/Grab.lean:229-238`, `verweigern`: `.darf`, wenn beide Bedingungen erfüllt sind. „darf nur verweigert werden, wenn“ nennt
   notwendige Bedingungen; bei § 25 gibt dasselbe Modul dafür nur `moeglich`. Entweder begründen oder `.offen`.
9. `KtnBStG/Grab.lean:194-199`: `naechste` vor `letzte` ergibt `ja`; unmögliche Eingabe abfangen.
10. Grenztage ohne Satz: Mitteilung am 2. September 2026 (ergibt `nein`; belegt ist nur der 3.). `ueberpruefungRechtzeitig` mit
    29. Februar.
11. `KtnBStG/Totenbeschau.lean:239`, `sargGenuegt`: prüft nur die doppelte Abdichtung; § 16 Abs 1 verlangt zusätzlich einen
    verschlossenen, geeigneten Sarg. Der Name sagt mehr. Ein ungeeigneter Sarg beim langen Transport kann unter § 29 Abs 1 lit e
    fallen (§ 16 Abs 1); der Befund in `KtnBStG/Strafen` nennt nur Verordnungen und Bescheide als anderen Weg.
12. `KtnBStG/Totenbeschau.lean:155`: Ganze Stunden ohne Angabe, ob abgerundet wird; 24 Stunden 30 Minuten dürfen nicht als 24
    eingehen.
13. Rechtsprechung: Die Suche nach der Normbezeichnung ‚BestattungsG Krnt 1971‘ (VwGH) liefert neben Ra 2018/04/0146 auch
    Ra 2022/04/0104 vom 5. 9. 2022 (ECLI:AT:VWGH:2022:RA2022040104.L01, aufschiebende Wirkung zur Entziehung der Gewerbeberechtigung;
    Normen § 15 Abs 2 und § 29 Abs 1 lit b). In der Sache ergibt er nichts, „keine weitere Entscheidung zu § 29“ ist aber anzupassen.
    VfGH 0, LVwG dieselben zwei wie angegeben. Das LVwG-Erkenntnis KLVwG-2042-2043/11/2021 nennt für die Kirche an einer Stelle lit b,
    an anderer (und in den Normen) lit d; das gehört in `KtnBStG/Strafen.lean:39` dazu.
14. `KtnBStG/Totenbeschau.lean:73`: Der Rechtssatz sagt „insofern gesetzlich nicht verboten“; das „insofern“ fehlt.

## Hinweise zum Gesetzestext (kein Fehler der Module, noch zu prüfen)

§ 29 Abs 1 lit b nennt „5 Abs. 1“, § 5 hat keine Absätze. Lit c nennt Auflagen nach „16 Abs. 3“, die geltende Fassung des § 16 Abs 3
sieht keine Auflagen mehr vor. Kandidaten für die Seite „Fehler“ nach Prüfung der Fassungsgeschichte.

## Prüfblatt (K-BStG)

Erneut gelesen: §§ 9, 17 und 22.

* § 17 „no effect“ trägt nicht für die Antwort zur Urne (Fund 3): Abs 1 ist eine eigene Pflicht mit Strafe.
* § 22 „no effect auf die Funktionen“: Abs 3 („darf nur versagt werden, wenn“) ist eine eigene Rechtsfolge und wäre modellierbar; als
  „nicht modelliert“ führen.
* § 9: Abs 2 enthält eine Rechenregel (Indexanpassung, Rundung auf 10 Cent); „no effect“ ebenso durch „nicht modelliert“ ersetzen.

Abfrage wiederholt: LVwG nach ‚Kärntner Bestattungsgesetz‘, zwei Treffer wie angegeben. Die Suche nach der Normbezeichnung siehe Fund 13.

## Erledigung

Alle Funde am Text geprüft; Zeilenangaben oben beziehen sich auf den Stand vor den Änderungen.

| Fund | Erledigung |
|---|---|
| 1 Entnahme nur beim Füllen der Urne | behoben: Eingabe `beiAufnahme`, Frage ergänzt |
| 2 Verbringung bei Verdacht | behoben: Eingabe `verbringung`; der zwingende Grund ergibt für die Verbringung `offen` |
| 3 Frage Vermischen | behoben: neu gefasst |
| 4 Aschen-Sonderanlagen | behoben: `informationRechtzeitig` mit Anlagenart und `keinePflicht` |
| 5 Altfälle § 26 Abs 5 und 6 | behoben: `offen`, Lesart im Docstring |
| 6 Aufbahrung, Umkehrschluss | Lesart mit Gegenlesart im Kopf |
| 7 Docstring `verwahrungEndet` | behoben |
| 8 `verweigern` | behoben: `moeglich` statt `darf` |
| 9 Prüfung vor der letzten | behoben: `offen` |
| 10 fehlende Grenzbeispiele | ergänzt |
| 11 Name der Sargfunktion | behoben: `doppelabdichtungGenuegt` |
| 12 Rundung der Stunden | im Kopf und in den Docstrings genannt |
| 13 Rechtsprechung | Ra 2022/04/0104 vermerkt; lit b und lit d in der LVwG-Entscheidung vermerkt |
| 14 »insofern« | behoben |
| Prüfblatt §§ 9, 17, 22 | berichtigt; § 22 Abs 2 bis 4 als nicht modelliert |
| Verweise in § 29 ins Leere | als Befund in `KtnBStG/Strafen.lean`; offener Punkt für den Antrag |

