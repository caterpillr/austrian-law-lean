# Review: GewO Paket 3 (§§ 71c bis 84), Branch gewo-3

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

## Befunde

1. **Klasse 1, § 80 Abs 1, 3, 4** (`p80/abs1/satz1`), Erloeschen80 `erloschenWegenNichtaufnahme`, `erloschenWegenUnterbrechung`; Fragen/Gewerbe `frage_werkstatt_leer`: Beide rechnen starr 5 bzw. 7 Jahre. Eine bewilligte Verlängerung oder ein anhängiger Verlängerungsantrag (Hemmung) kann nicht eingegeben werden; das Ergebnis ist dann ‚erloschen‘, obwohl die Genehmigung gilt. Der gelesene Fall VwGH Ro 2022/04/0029 betraf gerade eine auf sieben Jahre verlängerte Frist. Richtig: Eingabe für das verlängerte Fristende und den anhängigen Antrag (mit `verlaengern`/`ablaufGehemmt` verbunden); die Antwort zur Werkstatt muss ‚außer die Frist wurde auf Antrag verlängert‘ sagen.
2. **Klasse 1, § 80 Abs 1 Satz 3, Abs 2** (`p80/abs1/satz3`), Erloeschen80 `unterbrechungAnzuzeigen`: Bei `durchElementarereignis` kommt stets ‚nein‘. Abs 2 verlangt die sofortige Anzeige nur, wenn Grund zur Annahme besteht, dass die Vorkehrungen nicht reichen; sonst bestimmt Abs 2 nichts anderes, und die Monatsanzeige nach Abs 1 bleibt. Nach einem Brand mit ausreichenden Vorkehrungen ist das eine falsche Entwarnung. Richtig: die Ausnahme nur, wenn Abs 2 greift.
3. **Klasse 1, § 79a Abs 3** (`p79a/abs3`), Fragen/Gewerbe `frage_zugezogen_laerm` (auch Befund 1 im Kopf von Nachtraeglich79): ‚Nein, den Antrag können nur Personen stellen, die schon bei der Genehmigung Nachbarn waren.‘ Der Text sagt „im Zeitpunkt der Genehmigung der Betriebsanlage oder der betreffenden Betriebsanlagenänderung“. Wer vor einer späteren genehmigten Änderung zugezogen ist, kann zu dieser Änderung sehr wohl beantragen. Ebenso ‚kann selbst einschreiten‘: Nach § 79a Abs 1 hat die Behörde das Verfahren von Amts wegen einzuleiten.
4. **Klasse 1, § 82b Abs 3 und § 82c** (`p82b/abs3`), Pruefung82b `aufbewahrungOrdnungsgemaess`: (a) `anderesBestimmt = true` ergibt ‚ordnungsgemäß‘, ohne dass die andere Regel eingehalten sein muss (richtig: `offen`). (b) Hat die Behörde die Bescheinigung seit 30. Oktober 2026 auf amtswegiges Ersuchen schriftlich erhalten, muss sie nach § 82c nicht vor Ort liegen; die Funktion sagt trotzdem ‚nicht ordnungsgemäß‘ und widerspricht `bereithaltungVorOrtNoetig`.
5. **Klasse 1, § 77a Abs 5** (`p77a/abs5`), IppcAnlage77a `auflagenNachStandDerTechnik`: Ohne Konsultation des Antragstellers kommt ‚false‘, also ‚keine Auflagen vorzuschreiben‘. Die Pflicht zur Vorschreibung hängt an den fehlenden Schlussfolgerungen; die Konsultation ist die Art, wie vorzugehen ist. Richtig: zwei getrennte Ergebnisse oder die Konsultation nicht als Bedingung.
6. **Klasse 1, § 77a Abs 4** (`p77a/abs4`), `andereTechnikZulaessig`: `gleichwertig` wird auch verlangt, wenn die Schlussfolgerung die Technik nennt. Abs 4 spricht von „die gemäß Abs. 3 festgelegte Technik“, gilt also nur für eine nicht beschriebene Technik.
7. **Klasse 1, § 76a Abs 2 und 7**, Fragen/Gewerbe `frage_gastgarten_bis_23`: ‚Im Innenhof ist schon um 22 Uhr Schluss.‘ Länger ist mit Genehmigung möglich, ohne Genehmigung, wenn keine erforderlich ist (das Modell selbst gibt dann `genehmigungNichtErforderlich`), oder nach Verordnung der Gemeinde. Richtig: ‚Ohne eigene Genehmigung gilt das im Innenhof nur bis 22 Uhr.‘ Auch die Pflicht zur vorherigen Anzeige (Abs 3) fehlt in der Antwort.
8. **Klasse 2, § 76a Abs 5** (`p76a/abs5/satz1`), Gastgarten76a `massnahme`: `wiederholtNichtEingehalten = offen` wird zu `keine`. Richtig: offenes Ergebnis.
9. **Klasse 2, § 77a Abs 9** (`p77a/abs9`), `vorbringenZulaessig`: Für alle anderen als anerkannte Umweltorganisationen als Partei kommt ‚ja‘. Dazu sagt Abs 9 nichts (Präklusion nach § 42 AVG bleibt möglich). Richtig: `offen`.
10. **Klasse 2, § 81b Abs 5** (`p81b/abs5/satz1`), `laengereFristZulaessig`: Es fehlen die Voraussetzung, dass mehr als vier Jahre notwendig sind, und der Einklang mit § 77b Abs 3. ‚Begründet und Ziele bedacht‘ genügt im Modell allein.
11. **Klasse 2, § 73 Abs 3 Satz 2** (`p73/abs3/satz2`), KundenUndLaerm72 `uebermittlungAnVkiErfuellt`: Wer beim Inkrafttreten der Verordnung schon Bedingungen verwendet, hat bis zum dort festgelegten Zeitpunkt Zeit. Das Modell verlangt ‚spätestens mit Beginn der Verwendung‘ und sagt ‚nein‘. Die Begründung bei `@nicht-modelliert` trägt nicht. Richtig: diesen Zeitpunkt als Eingabe.
12. **Klasse 2, §§ 74, 81 gegen §§ 76b, 80a** Genehmigungspflicht74 `aenderungGenehmigungspflichtig`, `genehmigungspflichtig`: Eine Photovoltaik-Änderung an genehmigter Anlage ergibt mit `erforderlich = ja` ‚genehmigungspflichtig‘, während `aenderungFrei80a` ‚frei‘ sagt; ebenso reine Ladestationsanlage (§ 76b Abs 1). Richtig: die Freistellungen in die Gesamtfunktionen oder diese so benennen und dokumentieren, dass sie davor zu prüfen sind.
13. **Klasse 2, § 376 Z 73** (Module Genehmigungspflicht74, §§ 76b, 80a): Kein Hinweis darauf, dass bis zum 29. Oktober 2026 errichtete und betriebene Ladestationen, Photovoltaikanlagen und Speicher keine Genehmigung brauchen und ohne höchstens fünf Jahre alte Ausführungsbestätigung binnen sechs Monaten zu überprüfen sind. Das ist eine laufende Frist für Betriebe. Mindestens in den Modulkopf, mit Verweis auf Paket 11.
14. **Klasse 2, § 77 Abs 1, 3, 4** Genehmigung77 `genehmigen`: Das Ergebnis `ohneAuflagen`/`mitAuflagen` berücksichtigt weder die Schranke des Abs 3 („nur dann zu erteilen, wenn“) noch Abs 4 oder § 77a. Richtig: verbinden oder im Doc-Text sagen, dass nur Abs 1 geprüft ist.
15. **Klasse 3, § 72 Abs 3**, `freiwilligeAufschriftZulaessig`: Über 80 dB kommt ‚true‘ auch ohne vorgeschriebenen Pegel, während `inverkehrbringenZulaessig` ‚false‘ sagt. Außerhalb des Abs 3 sollte nichts behauptet werden.
16. **Klasse 3, § 77 Abs 1 Satz 2**, `spaetereEinhaltungZulaessig`: ‚zulässig‘ gleich ‚keine Bedenken‘; der dem Zeitaufwand entsprechend festzulegende Zeitpunkt fehlt.
17. **Klasse 3, Schlüssel und Sätze ohne Rechnung**: `@key` `p76a/abs5/satz3` (§ 360 Abs 4 und 5), `p77b/abs1/satz2` (Fracht) und `p82a/abs5/satz3` (Geheimnisse) stehen an Funktionen, die das nicht rechnen. `informationHeranzuziehen`, `mitanzuwendendeRegelnGelten`, `internetVeroeffentlichung`, `alteRegelnGelten` sprechen nur ihre Eingaben nach.
18. **Klasse 4, Fragen/Gewerbe, alle vier**: Alle vier Fragen (nicht nur drei) stehen in Ich-Form; die Antwort zum Gastgarten hat sehr lange Sätze. Vorschlag unten bei Frage 9.
19. **Klasse 4, § 82a Abs 3**, `Risikokriterien`: Feldnamen wie `bisherigeEinhaltung` und `teilnahmeAnUmweltbetriebspruefung` lesen sich als Tatsachen; dann wäre die Beurteilung eines Betriebs ohne EMAS ‚unvollständig‘. Umbenennen in ‚…Beruecksichtigt‘.
20. **Klasse 4, Köpfe**: Nachtraeglich79 Befund 1 sagt, Zugezogene könnten ‚nur‘ bei Lebens- oder Gesundheitsgefahr verlangen (Abs 2 Satz 2 fehlt) und ‚selbst keinen Antrag stellen‘ (siehe 3). Erloeschen80: ‚keine Entscheidung gefunden bzw. gesucht‘ ist unverständlich.
21. **Klasse 4, Paketbericht, § 376 Z 73**: Der Verweis auf „§ 382 Abs. 122“ ist kein bloßer RIS-Kandidat: Er steht so im BGBl. I Nr. 100/2026 selbst (am Bundesgesetzblatt gelesen), und ebenso in § 366 Abs 1 Z 3b. Das Inkrafttreten steht in Abs 123; Abs 122 betrifft § 81 Abs 2 Z 11 (seit Mai 2026). Die Sechsmonatsfrist hängt daran; das verdient eine Prüfung als Fehlerseite (vermutlich Umnummerierung durch BGBl. I Nr. 33/2026).

## Werkzeuge

* `stellen --streng`: 131/131 Absätze, 280/280 Sätze, 0 Fehler, 0 Warnungen.
* `hinweise` (alle und `--nur-fehler`): 0 Fehler, 0 Hinweise; 30 Rechtssatz-Zitate offline nicht prüfbar.
* `zitate_gate`: kein Eintrag zu den acht neuen Modulen.
* `kernlogik`: 0 harte Verstöße; die gezeigten Warnungen liegen nicht in den neuen Modulen.
* `doppelte-saetze`: Satzname `grenze_2026` kommt auch in anderen Gesetzen vor (eigener Namensraum, unschädlich). `spannung-namen`: nichts gemeldet.
* `mutiere`: nicht gelaufen (Vorgabe); die Zahlen im Paketbericht sind nicht nachgeprüft.
* Grenztests: je Modul vorhanden. Es fehlen Fälle zu den Befunden 1, 2, 4, 5, 6 (die bestehenden Grenzfälle schreiben das jetzige Verhalten fest und sind mitzuändern).
* Spannungen tragen die Art ‚Wortlautfragen‘. Alle acht Modulköpfe haben einen Befunde-Abschnitt.

## Satz für Satz

| Modul | Ergebnis |
|---|---|
| §§ 72 bis 73a | B11, B15; sonst in Ordnung |
| §§ 74, 75, 76, 76b, 80a, 81 | B12, B13; sonst in Ordnung |
| § 76a | B7, B8 |
| §§ 77, 78 | B14, B16; sonst in Ordnung |
| §§ 79 bis 79d | B3; Funktionen in Ordnung |
| §§ 80, 83 | B1, B2; § 83 in Ordnung |
| §§ 71c, 77a, 77b, 81a bis 81d, 82a, 83a | B5, B6, B9, B10, B17, B19; sonst in Ordnung |
| §§ 82, 82b, 82c, 84 | B4; sonst in Ordnung |

## Wortvergleich

**KundenUndLaerm72**

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `ueber80Dezibel` | § 72 Abs 1 | stimmt |
| `inverkehrbringenZulaessig` | § 72 Abs 1 | stimmt |
| `freiwilligeAufschriftZulaessig` | § 72 Abs 3 | Abweichung (B15) |
| `ersichtlichmachungErfuellt` | § 73 Abs 1 | stimmt |
| `uebermittlungAnVkiErfuellt` | § 73 Abs 2 Satz 1 | Abweichung für Altverwender (B11) |
| `einstellungMitgeteilt` | § 73 Abs 2 Satz 2 | stimmt |
| `alteRegelnGelten` | § 73 Abs 6 | stimmt, gibt nur die Eingabe verneint zurück (B17) |
| `waageErforderlich` | § 73a | stimmt |

**Genehmigungspflicht74**

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `betriebsanlage` | § 74 Abs 1 | stimmt |
| `vonZ1Erfasst` | § 74 Abs 2 Z 1 | stimmt |
| `rechtErfasst` | § 74 Abs 2 Z 1 | stimmt |
| `geeignet` | § 74 Abs 2 | stimmt |
| `urheberZaehlt` | § 74 Abs 3 | stimmt |
| `genehmigungspflichtig` | § 74 Abs 2 und 3 | Abs 2 und 3 stimmen; §§ 76a, 76b gehen nicht ein (B12) |
| `bergbauAnlageFrei` | § 74 Abs 4 Satz 1 | stimmt |
| `anzeigepflichtCharakterwechsel` | § 74 Abs 4 Satz 2 und Abs 6 | stimmt |
| `giltAlsGenehmigt` | § 74 Abs 4 Satz 3 und Abs 6 | stimmt |
| `stromanlageFrei` | § 74 Abs 5 | stimmt |
| `eigentumGefaehrdet` | § 75 Abs 1 | stimmt |
| `nachbar` | § 75 Abs 2 Satz 1 und 2 | stimmt |
| `inhaberAlsNachbar` | § 75 Abs 2 Satz 3 erster Teil | stimmt |
| `schulerhalterAlsNachbar` | § 75 Abs 2 Satz 3 zweiter Teil | stimmt |
| `nachbarAusland` | § 75 Abs 3 | stimmt |
| `feststellungsbescheidMoeglich` | § 76 Abs 2 Satz 1 | stimmt |
| `antragsberechtigt` | § 76 Abs 2 Satz 2 | stimmt |
| `freigestellteMaschineBeachtlich` | § 76 Abs 3 | stimmt |
| `ladestationAnlageFrei` | § 76b Abs 1 | stimmt |
| `aenderungFrei80a` | § 80a Abs 1 | stimmt |
| `darfPlanenUndErrichten` | § 76b Abs 2 und § 80a Abs 2 | stimmt |
| `pruefabstandJahre` | § 76b Abs 3 und § 80a Abs 3 | stimmt |
| `pruefungRechtzeitig` | § 76b Abs 3 und § 80a Abs 3 | stimmt |
| `aufbewahrung76b` | § 76b Abs 4 | stimmt |
| `aufbewahrung80a` | § 80a Abs 4 | stimmt |
| `aenderungNachAbs1` | § 81 Abs 1 Satz 1 | stimmt |
| `altbestandMitgenehmigen` | § 81 Abs 1 Satz 2 | stimmt |
| `ausgenommen` | § 81 Abs 2 | stimmt |
| `aenderungGenehmigungspflichtig` | § 81 Abs 1 und 2 | Abweichung (B12): §§ 76b, 80a fehlen |
| `anzeigeZ7Rechtzeitig` | § 81 Abs 3 | stimmt |
| `konzeptFortschreibungFaellig` | § 81 Abs 4 Satz 1 | stimmt |
| `emasErsetzt` | § 81 Abs 4 Satz 2 | stimmt |

**Gastgarten76a**

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `voraussetzungen` | § 76a Abs 1 Z 1 bis 4 | stimmt |
| `betrieb` | § 76a Abs 1, 2, 7 und 9 | stimmt |
| `verordnungGerechtfertigt` | § 76a Abs 9 | stimmt |
| `anzeigeVorher` | § 76a Abs 3 Satz 1 | stimmt |
| `unterlagenReichen` | § 76a Abs 3 Satz 2 | stimmt |
| `untersagung` | § 76a Abs 4 | stimmt |
| `massnahme` | § 76a Abs 5 | Abweichung (B8); Abs 5 Satz 3 nicht gerechnet (B17) |
| `bescheideAusserKraft` | § 76a Abs 6 | stimmt |
| `nachtraeglicheAuflageZulaessig` | § 76a Abs 8 | stimmt |

**Genehmigung77**

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `genehmigen` | § 77 Abs 1 Satz 1 | Abs 1 stimmt; Abs 3, 4 und § 77a gehen nicht ein (B14) |
| `auflagenFuerUnterbrechung` | § 77 Abs 1 Satz 2 | stimmt |
| `spaetereEinhaltungZulaessig` | § 77 Abs 1 Satz 2 | Abweichung (B16) |
| `belaestigungZumutbar` | § 77 Abs 2 | stimmt |
| `belastetesGebiet` | § 77 Abs 3 Satz 3, Striche und Schlussteil | stimmt |
| `emissionenNachStandDerTechnik` | § 77 Abs 3 Satz 1 | stimmt |
| `iglVerordnungAnzuwenden` | § 77 Abs 3 Satz 2 | stimmt |
| `immissionsschranke` | § 77 Abs 3 Satz 3 mit Z 1 und Z 2 | stimmt |
| `abfallVoraussetzung` | § 77 Abs 4 Satz 1 und 2 | stimmt |
| `darfVorRechtskraft` | § 78 Abs 1 Satz 1 und 2 | stimmt |
| `ausschlussPflicht` | § 78 Abs 1 Satz 3 | stimmt |
| `versicherungVorschreibbar` | § 78 Abs 3 Satz 1 und 2 | stimmt |

**Nachtraeglich79**

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `auflagenVorzuschreiben` | § 79 Abs 1 Satz 1 bis 3 | stimmt |
| `hoechstfristMonate` | § 79 Abs 1 Satz 1 | stimmt |
| `einhaltungsfristZulaessig` | § 79 Abs 1 Satz 1 | stimmt |
| `zugunstenZugezogener` | § 79 Abs 2 Satz 1 und 2 | stimmt |
| `sanierungskonzeptAuftragen` | § 79 Abs 3 Satz 1 | stimmt |
| `sanierungsfristImBescheid` | § 79 Abs 3 Satz 2 | stimmt |
| `aenderungNach81NachSanierung` | § 79 Abs 3 Satz 3 und Abs 4 Satz 3 | stimmt |
| `sanierungskonzeptNachIgl` | § 79 Abs 4 Satz 1 | stimmt |
| `iglSanierungsfrist` | § 79 Abs 4 Satz 2 | stimmt |
| `ministerDarfBeantragen` | § 79a Abs 2 | stimmt |
| `nachbarAntragZulaessig` | § 79a Abs 3 | stimmt |
| `verfahrenEinzuleiten` | § 79a Abs 1 | stimmt |
| `parteistellungDurchAntrag` | § 79a Abs 4 Satz 1 | stimmt |
| `nachbarKostenfrei` | § 79a Abs 4 Satz 2 | stimmt |
| `abfallAuflagenVorzuschreiben` | § 79b | stimmt |
| `auflageAufheben` | § 79c Abs 1 Satz 1 | stimmt |
| `abweichungZuzulassen` | § 79c Abs 2 Satz 1 | stimmt |
| `neuregelungErfuellt77` | § 79c Abs 1 Satz 2 und Abs 2 Satz 2 | stimmt |
| `antragNach79cEinleiten` | § 79c Abs 3 Satz 1 und 2 | stimmt |
| `mitanzuwendendeRegelnGelten` | § 79c Abs 4 | stimmt, ohne Rechtsgehalt (B17) |
| `zusammenstellungsantragRechtzeitig` | § 79d Abs 1 | stimmt |
| `kopienAufKosten` | § 79d Abs 1 Satz 2 | stimmt |
| `antragNachAbs2Rechtzeitig` | § 79d Abs 2 | stimmt |
| `aufschubZulaessig` | § 79d Abs 2 Z 2 | stimmt |
| `fristenZusammenZulaessig` | § 79d Abs 3 | stimmt |
| `antragNachAbs2Zurueckzuweisen` | § 79d Abs 4 | stimmt |
| `anderesVerfahrenWeiterfuehren` | § 79d Abs 5 | stimmt |

**Erloeschen80**

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `erloschenWegenNichtaufnahme` | § 80 Abs 1 Satz 1 (erster Fall) | Abweichung (B1): Verlängerung und Hemmung nach Abs 3 fehlen |
| `erloschenWegenUnterbrechung` | § 80 Abs 1 Satz 1 (zweiter Fall) | Abweichung (B1): Abs 3 und 4 fehlen |
| `vorkehrungenNoetig` | § 80 Abs 1 Satz 2 | stimmt |
| `unterbrechungAnzuzeigen` | § 80 Abs 1 Satz 3 | Abweichung (B2) |
| `unterbrechungsanzeigeRechtzeitig` | § 80 Abs 1 Satz 3 | stimmt |
| `vorkehrungenAufzutragen` | § 80 Abs 1 Satz 4 | stimmt |
| `elementarAnzeigepflicht` | § 80 Abs 2 | stimmt |
| `verlaengern` | § 80 Abs 3 Satz 1 und Abs 4 | stimmt |
| `ablaufGehemmt` | § 80 Abs 3 Satz 2 | stimmt |
| `verlaengerungZulaessig` | § 80 Abs 3 Satz 3 | stimmt |
| `auflassungsVorkehrungen` | § 83 Abs 1 | stimmt |
| `auflassungsanzeigeVorher` | § 83 Abs 2 | stimmt |
| `auflassungsAuftrag` | § 83 Abs 3 | stimmt |
| `vollzugsanzeigeGeschuldet` | § 83 Abs 5 | stimmt |
| `feststellungsbescheidZuErlassen` | § 83 Abs 6 Satz 1 | stimmt |
| `feststellungRechtzeitig` | § 83 Abs 6 Satz 2 | stimmt |
| `auflassungsFolge` | § 83 Abs 6 Satz 3 | stimmt |

**IppcAnlage77a**

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `bvtSchlussfolgerungenAnzuwenden` | § 71c Abs 1 Satz 1 | stimmt |
| `merkblattAlsReferenz` | § 71c Abs 1 Satz 2 | stimmt |
| `zieleSichergestellt` | § 77a Abs 1 | stimmt |
| `abstaendeZulaessig` | § 77a Abs 2 Z 5 | stimmt |
| `bescheidVollstaendig` | § 77a Abs 2 | stimmt |
| `andereTechnikZulaessig` | § 77a Abs 3 und 4 | Abweichung (B6) |
| `auflagenNachStandDerTechnik` | § 77a Abs 5 | Abweichung (B5) |
| `mehrAlsStandDerTechnik` | § 77a Abs 6 | stimmt |
| `bekanntgabeOrdnungsgemaess` | § 77a Abs 7 Satz 1 und 2 | stimmt |
| `internetVeroeffentlichung` | § 77a Abs 7 Satz 3 und 4 | stimmt, gibt nur die Eingabe verneint zurück (B17) |
| `zustellfiktion` | § 77a Abs 8 Satz 1 | stimmt |
| `akteneinsicht` | § 77a Abs 8 Satz 2 | stimmt im Kern; „solchen Personen“ (ohne Parteistellung) ist keine Eingabe |
| `vorbringenZulaessig` | § 77a Abs 9 | Abweichung (B9) |
| `grenzwertGiltAmAustritt` | § 77b Abs 1 Satz 1 und 2 | Satz 1 stimmt; Satz 2 (Fracht) nicht gerechnet (B17) |
| `emissionswerteEingehalten` | § 77b Abs 2 | stimmt |
| `wenigerStrengZulaessig` | § 77b Abs 3 | stimmt |
| `erprobungZulaessig` | § 77b Abs 4 | stimmt |
| `verfahrenFuerAenderung` | § 81a | stimmt |
| `anzeigeRechtzeitig81a` | § 81a Z 2 | stimmt |
| `mitteilungRechtzeitig` | § 81b Abs 1 Satz 1 und 3 | stimmt |
| `anpassungUmgehend` | § 81b Abs 1 Satz 2 | stimmt |
| `informationenZuUebermitteln` | § 81b Abs 2 | stimmt |
| `massnahmenAnzuordnen` | § 81b Abs 3 Satz 1 | stimmt |
| `verfahrenFuerDurchfuehrung` | § 81b Abs 3 Satz 2 | stimmt |
| `wenigerStrengBeiAnpassung` | § 81b Abs 3 Satz 3 | stimmt |
| `informationHeranzuziehen` | § 81b Abs 3 Satz 4 | stimmt, ohne Rechtsgehalt (B17) |
| `anpassungsfristEnde` | § 81b Abs 4 | stimmt |
| `anpassungRechtzeitig` | § 81b Abs 4 und 5 | stimmt |
| `laengereFristZulaessig` | § 81b Abs 5 Satz 2 | Abweichung (B10) |
| `ueberpruefungsAnlass` | § 81b Abs 6 | stimmt |
| `sanierungskonzeptStattMassnahmen` | § 81b Abs 7 | stimmt |
| `konzeptVorlageGiltAlsAntrag` | § 81b Abs 8 | stimmt |
| `unfallMeldepflicht` | § 81c Satz 1 und 2 | stimmt |
| `weitereMassnahmenAnzuordnen` | § 81c Satz 3 | stimmt |
| `informationBeiNichteinhaltung` | § 81d Abs 1 | stimmt |
| `straffreiNach81d` | § 81d Abs 2 | stimmt |
| `inspektionspflichtig` | § 82a Abs 1 | Ausnahme ‚aufgelassen‘ steht nicht im Text, als Lesart ausgewiesen |
| `besichtigungsabstandZulaessig` | § 82a Abs 2 Satz 2 | stimmt |
| `zusatzbesichtigungRechtzeitig` | § 82a Abs 2 Satz 3 | stimmt |
| `beurteilungVollstaendig` | § 82a Abs 3 | stimmt nur, wenn die Felder ‚berücksichtigt‘ heißen (B19) |
| `sonderinspektionNoetig` | § 82a Abs 4 | stimmt |
| `berichtRechtzeitig` | § 82a Abs 5 Satz 1 und 2 | stimmt |
| `massnahmenInAngemessenerFrist` | § 82a Abs 5 Satz 3 und 4 | Satz 4 stimmt; Satz 3 nicht gerechnet (B17) |
| `auflassungsanzeigeVollstaendig` | § 83a Abs 1 | stimmt |
| `massnahmenAufzutragen` | § 83a Abs 2 und 3 | stimmt |
| `massnahmenImInternet` | § 83a Abs 4 | stimmt |

**Pruefung82b**

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `abweichungFuerBestehendeFestzulegen` | § 82 Abs 1 Satz 2 | stimmt |
| `abweichungInVerordnungVerboten` | § 82 Abs 1 Satz 3 | stimmt |
| `anpassungMitBescheid` | § 82 Abs 2 | stimmt |
| `abweichungImEinzelfall` | § 82 Abs 3 | stimmt |
| `reduktionsplanErsetzt` | § 82 Abs 3a | stimmt |
| `weitergehendeAuflagenVorzuschreiben` | § 82 Abs 4 | stimmt |
| `erfuellungsfristZulaessig` | § 82 Abs 5 | stimmt |
| `pruefabstandJahre` | § 82b Abs 1 Satz 2 | stimmt |
| `pruefpflichtig` | § 82b Abs 1 Satz 1 | stimmt |
| `naechstePruefungRechtzeitig` | § 82b Abs 1 | stimmt |
| `bescheinigungVollstaendig` | § 82b Abs 1 Satz 3 | stimmt |
| `geeignetUndFachkundig` | § 82b Abs 2 Schlussteil Satz 2 | stimmt |
| `darfPruefen` | § 82b Abs 2 | stimmt |
| `aufbewahrungOrdnungsgemaess` | § 82b Abs 3 | Abweichung (B4) |
| `uebermittlungRechtzeitig` | § 82b Abs 3 zweiter Halbsatz | stimmt |
| `maengelUebermittlungOrdnungsgemaess` | § 82b Abs 4 | stimmt |
| `straffreiNach82b` | § 82b Abs 5 | stimmt |
| `bereithaltungVorOrtNoetig` | § 82c | stimmt |
| `vorkehrungenAufzutragen` | § 84 | stimmt |

## Zusatzfragen

**1 und 11, nicht modellierte Stellen.** Die Gründe tragen für Verordnungsermächtigungen (§§ 72 Abs 2, 73 Abs 3 Satz 1, 73 Abs 5, 74 Abs 7, 76 Abs 1, 82 Abs 1 Satz 1, 82 Abs 3a Satz 2), RIS-Anmerkungen, Vorbehalte (§§ 77b Abs 1 Satz 3, 81b Abs 1 Satz 4) und die Behördenpflichten §§ 71c Abs 2, 82a Abs 2 Satz 1. Nicht für § 73 Abs 3 Satz 2 (B11). §§ 80 Abs 1 Satz 5, 80 Abs 5 und 83 Abs 4 (Inhaberwechsel) sind für Übernehmer wichtig, rechnen aber nichts; als Text im Kopf ausreichend.

**2, §§ 74 bis 76, 76b, 80a, 81.** Eignung (Wertung) genügt; Personenkreis der Z 1, Rechte, Nachbarbegriff samt vorübergehend Anwesenden, Einrichtungen, Schulerhalter und Ausland stimmen. Freistellung durch Verordnung ist Eingabe. § 81 Abs 2 Z 1 bis 11 einzeln verglichen: stimmen, auch die Vorbehalte in Z 5 (Wertung), Z 6 (§ 76 Abs 3) und die drei Bedingungen der Z 7; Z 11 vier Wochen (Vorfassung am RIS gelesen), seit 20. Mai 2026 sechs. §§ 76b, 80a ab 30. Oktober 2026 (§ 382 Abs 123, BGBl. ausgegeben am 29. Oktober 2026) stimmen; § 376 Z 73 fehlt (B13).

**3, § 76a.** Lage, 8 bis 23 und 9 bis 22 Uhr, 75 Plätze, Anschlag, StVO-Bewilligung, Anzeige mit vier bzw. einer Ausfertigung, drei Monate, Aufforderung und Schließung, Abs 6 bis 9 samt 24 Uhr stimmen mit dem RIS-Text. Befunde nur B7, B8, B17.

**4, §§ 77, 78.** Belästigungsmaßstab (Kind und Erwachsener), mehr als 35 Tage, neun Werte, Z 1 oder Z 2, Abfall samt Haushaltsausnahme stimmen. Regeln für Einkaufszentren enthält diese Fassung in §§ 77, 78 nicht (Abs 5 bis 9 aufgehoben). § 78: Ausschluss, Ende mit dem Erkenntnis, spätestens drei Jahre ab Zustellung stimmen; die Funktion setzt voraus, dass noch keine Rechtskraft besteht (nach unbekämpftem Bescheid und drei Jahren käme ‚nein‘; im Doc-Text ‚vor Rechtskraft‘ genannt). VfGH E2666/2025 nicht nachgelesen.

**5, §§ 79 bis 79d.** Verhältnismäßigkeit, drei bzw. fünf Jahre, Zugezogene, Antragsrecht, Sanierungskonzept stimmen. Übernahme: Antrag auf Zusammenstellung binnen sechs Wochen ab Übernahme (Beispiel: Übernahme 1. Jänner 2027, letzter Tag 12. Februar 2027); Antrag nach Abs 2 binnen sechs Wochen ab Übernahme oder ab Übermittlung. Aufschub bis 29. Oktober 2026 drei, seit 30. Oktober 2026 fünf Jahre (alte Fassung gelesen); zusammen mit § 79 Abs 1 schon bisher höchstens fünf.

**6, §§ 80, 83.** Fünf/sieben und sieben/zehn Jahre stimmen mit beiden RIS-Fassungen und der Novelle. Keine Übergangsregel: § 382 Abs 123 nennt nur das Inkrafttreten, § 376 Z 73 betrifft § 80 nicht, die Erläuterungen (RV 573 XXVIII. GP, einmal abgerufen) nennen keine. Eine Suche nach VwGH-Rechtssätzen zu Fristverlängerungen für laufende Verhältnisse ergab keinen Treffer. `offen` für laufende Altfristen ist vertretbar, eher vorsichtig: Näher läge, dass die neue Frist eine noch nicht abgelaufene erfasst; belegt ist das hier nicht. Fristbeginn: VwGH Ro 2022/04/0029 (Beschluss vom 2. Dezember 2024, im Volltext) sagt, die Frist beginne den Materialien zufolge mit Rechtskraft; offen ließ er den Beginn bei einem neu bewilligenden ‚Erweiterungsbescheid‘. Verlängerung und Hemmung sind gerechnet, wirken aber nicht auf das Erlöschen (B1). Auflassung stimmt.

**7, IPPC, §§ 82 bis 84.** Stimmen: vier Wochen, ein Jahr, vier Jahre, neun Monate, sechs Wochen Auflage, zwei Wochen Fiktion, ein bzw. drei Jahre Inspektion, sechs Monate, zwei und vier Monate, § 83a, Prüfabstände fünf und sechs Jahre, Register nach dem UMG, Prüferkreis, Mängel, § 84. Ohne frühere Bescheinigung `offen` ist vertretbar; bei jahrzehntealten Anlagen ohne jede Prüfung ist die Überfälligkeit allerdings kaum zweifelhaft. Rechtsprechung nachgeholt (nur Trefferzahlen): keine Treffer für §§ 71c, 73, 73a, 76b, 77b, 79d, 80a, 81b, 81d, 82c, 83a; einzelne für §§ 72 (1), 77a (2), 79b (3), 79c (13), 81a (1), 81c (1), 82 (13), 82a (6), 84 (7); diese Texte sind nicht gelesen. Fehlerseite § 73 Abs 5 und 6: Befund stimmt, alte und neue Fassung am RIS verglichen, Zitate wörtlich, verständlich. § 376 Z 73: siehe B21.

**8 und 14, Schnittstellen.** Keine weiteren Module auf dem Branch rechnen §§ 74 ff GewO; die Fälle mit ‚Gastgarten‘ betreffen Abgaben bzw. Amtshaftung. Schutz69 (Zweig gewo-2, §§ 71a, 71b) wird nicht gedoppelt: IPPC-Eigenschaft und Stand der Technik sind hier Eingaben. Ein Probe-Merge mit gewo-2 meldet nur die erzeugten Listen (AustrianLawLean.lean, site/module.md). AWG-Module nicht inhaltlich verglichen. Innerhalb des Pakets: B4, B12.

**9, die vier Fragen.** `**Frage:**` und `**Antwort:**` sind vorhanden. Gastgarten: B7; neue Maschine: inhaltlich richtig, der Satz trägt `nein`/`ja`; Zugezogene: B3; Werkstatt: B1. Vorschläge:
* ‚Darf der Gastgarten unter Ihrer Wohnung bis 23 Uhr offen haben?‘ / ‚Ja, an der Straße ohne eigene Genehmigung, wenn er vorher angezeigt ist. Er darf höchstens 75 Plätze haben und nur Essen und Getränke anbieten. Lautes Reden und Musik müssen verboten und angeschlagen sein, und Störungen dürfen nicht zu erwarten sein. Im Innenhof gilt das nur bis 22 Uhr. Die Gemeinde kann andere Zeiten festlegen.‘
* ‚Sie ersetzen eine Maschine durch eine gleichartige. Brauchen Sie eine neue Genehmigung?‘
* ‚Sie sind neben eine genehmigte Fabrik gezogen und sie ist Ihnen zu laut. Können Sie strengere Auflagen beantragen?‘ / ‚Nur zu Genehmigungen oder Änderungen, bei denen Sie schon Nachbar waren. Die Behörde muss aber selbst handeln, wenn die Anlage trotz Auflagen nicht genug schützt. Für Zugezogene schreibt sie vor allem vor, was Leben und Gesundheit schützt.‘
* ‚Ihre Werkstatt steht seit sechs Jahren völlig still. Gilt die Genehmigung noch?‘ / ‚In der Regel nein. …, außer die Behörde hat die Frist auf Ihren Antrag verlängert.‘

**10, Rechenprobe.** 80,1 dB über der Schwelle; Lärmeignung allein ergibt Pflicht; 75 Plätze ja, 76 nein, 22:00 = Minute 1320 innen; PM10 36 > 35; 36 + 25 > 60 Monate; Genehmigung 2. März 2023: alte Frist bis 2. März 2028, neue bis 2030, am 2. März 2029 `offen`; Bekanntgabe 2. März 2026 + 14 = 16. März, Fiktion ab 17.; Bescheinigung 2. März 2021 + 5 = 2. März 2026. Alle wie im Modell.

**12.** B2, B4, B5, B8, B9, B15, B17. `Bool` statt Wertung bei ‚wesentliche Teile‘ (§ 80) ist vertretbar, weil Eingabe. Tote Parameter: keine gefunden.

**13.** B17.

**15, Übergang.** Vor den gelesenen Fassungen kommt `none`; für §§ 76b, 80a heißt das: Für Bestandsanlagen antwortet das Modell vor dem 30. Oktober 2026 nicht, danach ohne § 376 Z 73 (B13).

## Rechtsprechung

| Rechtssatz (Gericht, Geschäftszahl) | passt? |
|---|---|
| VwGH Ro 2022/04/0029, J02 und Volltext | passt (Fristbeginn, Erlöschen kraft Gesetzes); Verlängerungsfall, siehe B1 |
| VwGH Ra 2024/07/0146, L19 (Betrieb = konsensgemäß) | passt |
| VwGH Ra 2024/07/0146, L12 und L23 (wesentliche Teile, Anlagenzweck) | passt, ändert nichts |
| VwGH Ra 2020/04/0076, L01 | passt |
| VwGH 2002/03/0136 (Rohrleitungsgesetz geht § 80 vor) | ändert nichts am Modul; für Rohrleitungen erwähnenswert |
| VwGH Ra 2023/04/0275, L01 | passt |
| VwGH Ra 2025/04/0151, L03 | passt |
| VwGH Ra 2014/04/0005, L04 | passt |
| VwGH Ra 2024/04/0009, L02 | passt |
| VwGH Ra 2022/04/0005, L01 | passt zur Funktion; die Antwort der Frage verkürzt den Zeitpunkt (B3) |
| VwGH Ra 2024/04/0371, L01 | passt |
| VwGH Ra 2019/04/0124, L05 | passt |

Die Abfragen zu §§ 74, 75, 76a, 77, 79, 80 und 81 wurden wiederholt; bei den großen Trefferzahlen wurden nur die oben genannten Texte gelesen. Kein gelesener Text ändert ein Ergebnis über die Befunde hinaus.

## Eigene Mutanten

keine (Vorgabe).

## Gegenprobe Offenes Recht

nicht gemacht.

## Nicht geprüft

Kein Bau, keine Mutation, kein Gate (Vorgabe). Die übrigen Rechtssatz-Zitate der Modulköpfe, VfGH G17/11 und E2666/2025, die Verordnungen nach §§ 72, 73, 74 Abs 7, 76, 82 und die Anlagen zur GewO sind nicht nachgelesen.

## Ergebnis

Klasse 1: 7, Klasse 2: 7, Klasse 3: 3, Klasse 4: 4.

**Urteil: nach kleinem Fix** (alle Korrekturen sind örtlich; B1 bis B7 vor dem Merge).

| Nr | Klasse | Kurz |
|---|---|---|
| 1 | 1 | § 80: Verlängerung und Hemmung wirken nicht auf das Erlöschen |
| 2 | 1 | § 80: Elementarereignis hebt die Monatsanzeige immer auf |
| 3 | 1 | Frage Zugezogene: ‚Änderung‘ fehlt |
| 4 | 1 | § 82b Abs 3: ‚anderes bestimmt‘ und § 82c falsch |
| 5 | 1 | § 77a Abs 5: ohne Konsultation keine Auflagen |
| 6 | 1 | § 77a Abs 4: erfundene Voraussetzung |
| 7 | 1 | Frage Gastgarten: ‚um 22 Uhr Schluss‘ |
| 8 | 2 | § 76a Abs 5: offen wird keine Maßnahme |
| 9 | 2 | § 77a Abs 9: ‚ja‘ für alle anderen |
| 10 | 2 | § 81b Abs 5: Voraussetzungen fehlen |
| 11 | 2 | § 73 Abs 3 Satz 2: Frist der Altverwender |
| 12 | 2 | §§ 76b/80a gehen nicht in die Gesamtfunktionen ein |
| 13 | 2 | § 376 Z 73 nirgends erwähnt |
| 14 | 2 | § 77: Genehmigung ohne Abs 3 und 4 |
| 15 | 3 | § 72 Abs 3: falsche Entwarnung über 80 dB |
| 16 | 3 | § 77 Abs 1 Satz 2: Zeitaufwand fehlt |
| 17 | 3 | Schlüssel ohne Rechnung, Sätze ohne Gehalt |
| 18 | 4 | Fragen in Ich-Form |
| 19 | 4 | Feldnamen Risikokriterien |
| 20 | 4 | Prosa in zwei Köpfen |
| 21 | 4 | „§ 382 Abs. 122“ steht im BGBl. selbst |

## Erledigung

Alle 21 Befunde am Normtext geprüft; alle tragen. Kein Mensch hat die rechtliche Richtigkeit geprüft.

1. `erloschenWegenNichtaufnahme` und `erloschenWegenUnterbrechung` nehmen den Stand der Verlängerung (`Verlaengerungsstand`): bewilligtes Ende, Antrag, Entscheidung. Lief die Frist während des Verfahrens ab, ist für die Restzeit nach der Entscheidung `offen`.
2. Die Monatsanzeige entfällt nur, wenn Abs 2 greift; ist das offen, ist das Ergebnis offen.
3. Die Frage zu Zugezogenen nennt Genehmigung und Änderung und die Pflicht der Behörde, von Amts wegen einzuschreiten; dazu `nachbarImZeitpunkt`.
4. `aufbewahrungOrdnungsgemaess` gibt bei ‚anderes bestimmt‘ `offen` und rechnet § 82c ein (`aufbewahrung_widerspricht_nicht_82c`).
5. Zwei Ergebnisse: `auflagenNachStandDerTechnik` und `konsultationEingehalten`.
6. Gleichwertigkeit wird nur für eine nicht beschriebene Technik verlangt.
7. Die Antwort zum Gastgarten nennt Anzeige, Genehmigung und Verordnung; der Satz trägt das.
8. `massnahme` gibt bei offener Nichteinhaltung `offen`.
9. `vorbringenZulaessig` sagt zu allen außer anerkannten Umweltorganisationen als Partei `offen`.
10. `laengereFristZulaessig` verlangt auch die Notwendigkeit von mehr als vier Jahren und den Einklang mit § 77b Abs 3.
11. `uebermittlungAnVkiErfuellt` kennt Altverwender mit dem Termin der Verordnung (`Verwendungsbeginn`).
12. Die Freistellungen der §§ 76a, 76b, 80a und 376 Z 73 gehen in `genehmigungspflichtig` und `aenderungGenehmigungspflichtig` ein (`Freistellungen`); §§ 76b, 80a, 376 erst ab dem 30. Oktober 2026.
13. § 376 Z 73 ist gerechnet (Bestandsgerät, Überprüfung, Frist), ohne `@key`, weil die Stellen zu Paket 11 gehören.
14. `genehmigen` verbindet § 77 Abs 1 mit Abs 3 und 4 und nimmt § 77a als Eingabe.
15. `freiwilligeAufschriftZulaessig` sagt über 80 dB `offen`.
16. `spaetereEinhaltungZulaessig` verlangt den dem Zeitaufwand entsprechenden Zeitpunkt.
17. Gestrichen: `informationHeranzuziehen`, `mitanzuwendendeRegelnGelten`, `internetVeroeffentlichung`, `alteRegelnGelten`; die Stellen und die drei Schlüssel ohne Rechnung stehen unter `@nicht-modelliert`.
18. Alle vier Fragen in der Sie-Form, mit klarer Antwort am Anfang.
19. Die Felder heißen `…Beruecksichtigt`.
20. Beide Köpfe berichtigt.
21. Fehlerseite `site/fehler/gewo-376-z-73-verweis-382-abs-122.md`, am BGBl. I Nr. 100/2026 geprüft; gerechnet werden beide Lesarten.

Offen: Materialien zur falschen Verweiszahl nicht gelesen; die Strafbestimmung § 366 Abs 1 Z 3b ist nicht gerechnet; die alten Abs 6 und 7 des § 73 (Fassung 1988) sind nicht gelesen. Kein volles Gate, kein Vollbau, keine Linkprüfung der Webseite.

Mutation: Zahlen und Urteil zu den Überlebenden im Paketbericht. Neu ist `grenze_antrag` in Erloeschen80.

