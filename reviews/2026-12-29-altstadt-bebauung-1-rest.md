# Gegenprüfung: Abstände und Personenaufzug (Oö, Sbg)
Datum: 29. Dezember 2026 · Prüfer: unabhängiger Gutachter (KI-Agent) · Keine Rechtsauskunft.
Grundlage: Gesetzestext Stand 30. Dezember 2026; ohne Lean-Build und ohne RIS-Abfrage. Fassungsdaten 1. 9. 2021 und 1. 8. 2025 aus diesen Texten nicht prüfbar.

## Ergebnis je Modul
- `OoeBauTG/Abstaende`: Zahlengrenzen richtig; für Schutzdächer, Umbauten und § 41 Abs 1 Z 4/4a falsches „unterschritten“ (Befunde 1 bis 3).
- `OoeBauTG/Aufzug`: Ergebnisse entsprechen § 25 Abs 3; nur Zitatform und Prosa.
- `SbgBebauungsG/Abstaende`: Ungleichungen richtig; `unterirdisch` übergeht Ausnahmen und Vorrangregeln; § 25 Abs 7a unvollständig.
- `Fragen/BauAbstaendeAufzug`: Garagenfrage falsch beantwortet; alle vier beginnen mit „Ja“.

## Fälle (Antworten vor dem Lesen der Modellrümpfe festgehalten)
| Fall | Eigene Antwort aus dem Wortlaut | Modell |
|---|---|---|
| Oö 900 cm, Abstand 300/299 | ja / nein | gleich |
| Oö 901 cm, Abstand 300/301 | nein / ja | gleich |
| Oö 1000 cm, Abstand 333/334 | nein / ja | gleich |
| Oö Z 5 lit c 1500/1501; lit e 700/701 | erfüllt / nicht | gleich |
| Oö Aufzug Neubau 3/4 Geschoße; 30. 6./1. 7. 2013 | nein / ja; vorher altes Recht | gleich (vorher offen) |
| Sbg 800 cm, Abstand 600/599 | ja / nein (ohne Ausnahmen) | gleich |
| Sbg unterirdisch 200/199 | ja / nur mit Bewilligung, vorbehaltlich Abs 2, 5 Satz 3 und 7 | Vorbehalte fehlen (Nr 5) |
| Sbg Garage 1000/1001 lang | zulässig / nicht (übrige Bedingungen erfüllt) | gleich |
| Sbg Traufe 280/281, First 400/401 | zulässig / nur mit Zustimmung | gleich |
| Sbg Garage an der Grenze (0 cm), 900 lang, ohne Zustimmung | nein (Abs 7a Z 2) | Funktion gleich, Frage abweichend (Nr 4) |
| Stichtag 31. 7./1. 8. 2025, anhängiges Verfahren (Abs 7a) | altes / neues Recht | gleich (vorher offen) |

## Befunde
| Nr | Klasse | Datei und Deklaration | Befund | Vorgeschlagene Korrektur |
|---|---|---|---|---|
| 1 | 1 | OoeBauTG/Abstaende: `ergebnis`, `Vorhaben` | Schutzdächer haben nach § 40 Z 2 einen Mindestabstand von 2 m (über 9 m: Drittel minus 1 m), ein Schutzdach mit 250 cm ergibt aber „unterschritten“, weil die Art nicht Eingabe ist. | Eingabe Gebäude/Schutzdach; Z 2 modellieren oder `offen`. |
| 2 | 1 | OoeBauTG/Abstaende: `ergebnis`, `mindestabstandReicht` | § 40 Z 1 gilt „Beim Neu- und Zubau“, das Modell hat diese Voraussetzung nicht und sagt auch für andere Änderungen „unterschritten“ (Umkehrschluss). | Eingabe zur Vorhabensart; sonst `offen`. |
| 3 | 1 | OoeBauTG/Abstaende: `ausnahme`, `Ergebnis.unterschritten` | § 41 Abs 1 Z 4 (Bootshütte u. a.) und Z 4a (Almgebäude) fehlen als Eingabe, das Modell sagt „unterschritten“, obwohl der Docstring „keine Ausnahme nach § 41 Abs 1“ behauptet. | Eingabe(n) als `Wertung` ergänzen. |
| 4 | 1 | Fragen: `frage_sbg_garage_neun_meter` | „Ja“ zur Garage „an der Grenze“ ist falsch: § 25 Abs 7a Z 2 verlangt mindestens 2 m ohne ausdrückliche Zustimmung; der Satz beweist nur den Fall mit 200 cm. | Frage auf „2 m von der Grenze“ ändern oder mit „Nein“ (ohne Zustimmung) antworten. |
| 5 | 1 | SbgBebauungsG/Abstaende: `unterirdisch` | Bebauungsplan und größere Abstände anderer Vorschriften (Abs 2), Abs 5 Satz 3, Abs 7 und Abs 6 sind nicht Eingabe, also etwa „nurMitBewilligung“ für einen Fall nach Abs 7 lit b und „eingehalten“ trotz vorgeschriebenem größerem Abstand. | Eingaben wie in `Grenzfall` (Plan, Ausnahme, größerer Abstand) ergänzen, sonst `offen`. |
| 6 | 2 | SbgBebauungsG/Abstaende: `nebenanlageDarf` (z2) | Der zweite Vorbehalt in Abs 7a Z 2 (größerer Abstand durch andere Rechtsvorschriften) fehlt als Eingabe und unter „Nicht modelliert“; Ergebnis kann falsch „ja“ sein. | Eingabe ergänzen. |
| 7 | 2 | SbgBebauungsG/Abstaende: `Nebenanlage` | Der Schlussteil zu Abs 7a (Formular für die Zustimmung, unterfertigte Pläne) fehlt: die bloß ausdrückliche Zustimmung genügt im Modell. | Feldbedeutung „formgerechte Zustimmung“ oder unter „Nicht modelliert“ nennen. |
| 8 | 3 | OoeBauTG/Abstaende: Dateikopf, Annahme 3 | „mehr als 9 m“ steht als Zitat, der Text sagt „höher als 9 m“; der Satz zu „höchstens“ ist zudem unverständlich. | Wortlaut zitieren, Satz neu fassen. |
| 9 | 3 | SbgBebauungsG/Abstaende: Dateikopf, Annahme 2 | „Dreiviertel der Höhe“ steht als Zitat, der Text sagt „Dreiviertel ihrer Höhe“. | Zitat berichtigen. |
| 10 | 3 | OoeBauTG/Aufzug: Dateikopf (Annahme 4), `Vorhabensart` | „Jede Wohnung über einen Aufzug erreichbar“ und „gleichkommt einem Neubau“ sind abgewandelter Wortlaut in Anführungszeichen. | Wörtlich zitieren oder Anführungszeichen streichen. |
| 11 | 3 | OoeBauTG/Abstaende: `Vorhaben.laengeSummeCm` | § 41 Abs 1 Z 5 lit c spricht von „den Nachbargrundstücken zugewandten Längen“, das Feld nur von einem Nachbargrundstück (mögliche zu kleine Summe). | Wortlaut übernehmen; Lesart nennen. |
| 12 | 4 | SbgBebauungsG/Abstaende: `grenzabstand_unter_vier_meter` | Docstring „Unter 4 m reicht der Abstand nie“, bewiesen ist nur der Wert 399. | Satz für alle `a < 400` beweisen. |
| 13 | 4 | SbgBebauungsG/Abstaende: `unterirdisch_zwei_meter`, `unterirdisch` | „darunter gibt es nur eine Bewilligung“ ist nicht Teil des Satzes, und die Bewilligungsvoraussetzungen des Abs 5 Satz 2 werden nicht genannt. | Satz ergänzen; „Bewilligung nur unter den Voraussetzungen des Satzes 2“. |
| 14 | 4 | OoeBauTG/Aufzug: Dateikopf „Nicht modelliert“ | § 25 hat nur Abs 1 bis 3; „Abs 4 bis 6 (Ausnahmen für Bauwerksteile)“ gibt es nicht. | Streichen. |
| 15 | 4 | OoeBauTG/Aufzug: `aufzugsPflicht` | Offen bleibt unerwähnt, ob „eines solchen Gebäudes“ die Geschoßzahl vor oder nach dem Zu-/Umbau meint (Aufstockung von 3 auf 4). | Lesart zu `geschosse` angeben oder `offen`. |
| 16 | 4 | Fragen: `frage_sbg_abstand_acht_meter` | „Mit 5,99 m ist der Abstand nicht eingehalten“ widerspricht dem Folgesatz zur unbebaubaren Fläche, die Vorbehalte Bebauungsplan, Verkehrsfläche und Abs 7/8 fehlen, 599 ist im Satz nicht bewiesen. | Bedingungen nennen; „ohne solche Fläche“. |
| 17 | 4 | Fragen: `frage_ooe_abstand_zehn_meter` | 3,33 m ist im Satz nicht bewiesen; Vorbehalte Brandschutz (Z 4) und Schutzdach fehlen. | Zweite Aussage in den Satz; „ein Gebäude, Neubau“. |
| 18 | 4 | OoeBauTG/Abstaende: `Vorhaben.stichtag`, `traufeCm`, `gesamthoeheCm` | „Tag der Anhängigkeit“ widerspricht dem Kopf („nicht entschieden“); Messregel bei Fußboden unter Gelände (lit d) und § 40 Z 6 (lit e) fehlt in den Feldtexten. | Feldtexte angleichen. |
| 19 | 4 | OoeBauTG/Abstaende: „Befunde“, `bis_neun_meter_drei_meter` | „dann gilt § 40“ übergeht die anderen Ausnahmen; bis 9 m kann 3 m nie kleiner als ein Drittel sein. | Prosa berichtigen. |

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Eingabe `schutzdach`; liegt sie vor, ist das Ergebnis `offen` (Z 2 nicht modelliert). |
| 2 | Eingabe `neuOderZubau`; ohne Neu- oder Zubau `offen`. |
| 3 | Eingabe `weitereAusnahmen` (Z 4, § 41 Z 4 und 4a); liegt sie vor, `offen`, wenn der Abstand nicht reicht. |
| 4 | Frage auf 2 m Abstand umgestellt; Antwort nennt die Zustimmung als Bedingung unter 2 m. |
| 5 | `unterirdisch` nimmt jetzt `anderesRegelt` und `ausnahme` auf (Abs 2, Abs 5 Satz 3, Abs 7). |
| 6 | Eingabe `anderesRegeltAbstand` in `Nebenanlage`; sonst `offen`. |
| 7 | Feldtext: formgerechte Zustimmung (Schlussteil zu Abs 7a). |
| 8 | Annahme 3 ohne Anführungszeichen, Grenze wörtlich beschrieben. |
| 9 | Zitat „Dreiviertel ihrer Höhe“ in Satz 1 verwiesen; Annahme als Paraphrase gekennzeichnet. |
| 10 | Umschreibungen in ‚…‘ statt „…“. |
| 11 | Feldtext: Summe über alle Nachbarseiten (Lesart). |
| 12 | Satz für alle `a < 400` bewiesen (`grenzabstand_unter_vier_meter`). |
| 13 | Docstring auf die Voraussetzungen des Satzes 2 verwiesen. |
| 14 | „Abs 4 bis 6“ gestrichen. |
| 15 | Lesart der Geschoßzahl nach dem Umbau (Annahme 5). |
| 16 | Frage mit Vorbehalt Bebauungsplan und andere Vorschrift. |
| 17 | Frage mit Vorbehalt Schutzdach und Z 4 / § 41 Z 4 und 4a. |
| 18 | Stichtag-Text angeglichen (Oö: Lesart, der Aufrufer wählt den Tag); Messregeln in den Feldtexten. |
| 19 | Prosa zu `bis_neun_meter_drei_meter` berichtigt; Befund zu § 41 Z 5 ergänzt. |
