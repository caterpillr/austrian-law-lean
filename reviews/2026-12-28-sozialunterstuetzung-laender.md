# Review: Steiermärkische Wohnunterstützung (StWUG, StWUG-DVO, Fragen)

## Urteil

Rechenkern (Teiler, Freibeträge, Vergleiche, Formel) und Beträge stimmen; **nicht abnahmereif**: Die Grenzen 2026 werden fälschlich als offene Lesart geführt, ein Zitat ist nicht wörtlich, zwei Aussagen im Kopf sind falsch.
Kürzel: **W** = `StWUG/Wohnunterstuetzung.lean`, **V** = `StWUGDVO/Verordnung.lean`, **F** = `Fragen/SozialunterstuetzungLaender.lean`. Klasse 1 falsches Ergebnis oder falsche Aussage, 2 fehlende Bedingung oder unmarkierte Lesart, 3 Formulierung.

## Funde

| Nr | Kl | Stelle | Gesetz | Modell |
|---|---|---|---|---|
| 1 | 1 | F `frage_stwug_allein_1300`, `…_1500`; W „Die Beträge in zwei Fassungen“; V „Stand der Beträge“, Beispiel zur Spannung | § 4 Abs 10 Z 2 und 3: Die Landesregierung regelt „die Änderung der Untergrenze“ und „die Erhöhung der Obergrenze“ durch Verordnung; DVO § 4: 1.308,39 und 1.680,00, ab 1. 1. 2026 | Führt auch diese Grenzen als „offene Lesart“; bei 1.500 Euro heißt es, nach dem Gesetz gebe es nichts. Es gelten die DVO-Grenzen. Offen ist nur der Höchstbetrag (1.300: 196,91 oder 188,25; 1.500: rund 95,38 oder 91,19). Die Variante „DVO-Grenzen mit Gesetzes-Höchstbetrag“ fehlt. |
| 2 | 1 | W Kopf, Zitat § 4 Abs 4 | Z 4 lautet „je Person a) für die erhöhte Familienbeihilfe bezogen wird: 0,8 b) die einen Behindertenpass gemäß § 45 Bundesbehindertengesetz (BBG) …: 0,8“ | Als wörtlich ausgegeben, aber zu einem Satz mit eingefügtem „, oder“ und einem einzigen „0,8“ umgeschrieben, ohne lit a und b. Das verdeckt die Lesart „beide Merkmale zählen doppelt“. |
| 3 | 1 | W „Befunde“, erster Punkt | § 10 Abs 10: § 4 Abs 6, 7, 8 und 10 (LGBl. 44/2024) traten am 1. Mai 2024 in Kraft | „ist aus dem abgerufenen Text nicht ersichtlich (offen, Fassungsgeschichte fehlt)“: falsch. |
| 4 | 1 | V „Befunde“, erster Punkt („ermächtigt nur“) | § 4 Abs 10 Z 1: auch „Nähere Bestimmungen, insbesondere über Einkommen und Vermögen sowie Deutschkenntnisse“ | „nur zur Anpassung von Untergrenze und Obergrenze“. Richtig: Bei den Beträgen nennt Abs 10 nur diese beiden. |
| 5 | 1 | W `lage_nicht_zurueck`, Docstring und Modultabelle | entfällt (Aussage über den Beweis) | „Mehr Einkommen führt nie in eine günstigere Lage“. Bewiesen ist nur: aus `anteilig` wird nicht `volleFoerderung`. Der Fall `ueberObergrenze` zu besserer Lage fehlt. Der Satz gilt für jedes `g`, nicht nur für die Gesetzesfassung. |
| 6 | 2 | F `frage_stwug_alleinerziehend_2500` | § 4 Abs 4 Z 4: zusätzlich 0,8 | „Nein, nach beiden Fassungen“ setzt `besonders := 0` voraus, ohne es zu sagen. Mit erhöhter Familienbeihilfe für das Kind: Teiler 2,1, 2.370 / 2,1 = 1.128,57, also voller Höchstbetrag. |
| 7 | 2 | F Kopf und Antworten; W „Nicht modelliert“ (§ 2); W `gewaehrt` | § 2 Abs 8: ausgeschlossen, wer die Voraussetzungen für Sozialunterstützung oder die Mietzinsbeihilfe erfüllt; Abs 2: mehr als fünf Jahre Hauptwohnsitz; Abs 7: Mietverhältnis; § 1 Abs 2: kein Rechtsanspruch | Abs 8, die Fünfjahresfrist und Abs 7 werden nirgends genannt. Gerade bei 1.300 Euro liegt Abs 8 nahe. `gewaehrt = true` klingt nach Zusage, geprüft sind nur Einkommen und Wohnkosten. |
| 8 | 2 | F Fragen („verdiene … netto im Monat“) | DVO § 2 Abs 2: Jahresnettoeinkommen samt Sonderzahlungen durch 12; DVO § 1 Z 7 und 9: Unterhalt und Familienbeihilfe sind Einkommen | Nicht gesagt. Bei 14 Bezügen zu 1.300 Euro sind es rund 1.516,67 Euro; die Antwort zu 1.300 kippt. |
| 9 | 2 | W `foerderungFloor`; V letztes Beispiel | DVO § 6 rechnet mit den Grenzen der DVO (§ 4 Abs 1 und 2); das Gesetz hat keine Formel | `foerderungFloor gesetz` wendet die DVO-Formel auf die Gesetzesgrenzen an und heißt „Förderung nach dem Gesetz“, ohne das als Lesart zu nennen. § 6 ist auch nicht zitiert. |
| 10 | 2 | W `gewaehrt`, Rundung | § 5 Abs 2: nicht, wenn sie „10 Euro monatlich nicht übersteigt“; Rundung ungeregelt | Bei `verordnung`, eine Person, 1.661,12 Euro: exakt 10,004, `gewaehrt = true`, `foerderungFloor = 1000` (also nicht über 10 Euro). Gehört als offene Lesart geführt. Ein Grenzbeispiel für die 10-Euro-Regel am Einkommen fehlt; 1000/1001 prüft nur die Wohnkosten. |
| 11 | 2 | W Kopf „Rundung“; V „Nicht modelliert“ (§ 6) | entfällt | „wird exakt gerechnet“, `foerderungFloor` rundet aber ab (nur sein Docstring sagt „Lesart“). |
| 12 | 2 | W `Haushalt` | § 4 Abs 3 zählt nur Einkommen von Angehörigen nach § 36a AVG, Abs 4 „je Person“ | Nicht-Angehörige im Teiler sind nicht als Frage genannt. `besonders` darf die Personenzahl übersteigen (unmögliche Eingabe nicht abgefangen). |
| 13 | 2 | F `…_1500`, `…_1300` | entfällt | Die Antwort behauptet mehr als der Satz: `gewaehrt verordnung … 150000` und der Betrag 196,91 stehen nicht in den Sätzen. |
| 14 | 3 | F `…_2500` | § 4 Abs 4 | „Das Bemessungseinkommen liegt über 1.680 Euro“: Zahl nennen (2.370 / 1,3 = 1.823,08), denn `bemessbaresEinkommen` ist der ungeteilte Wert. |
| 15 | 3 | W „Nicht modelliert“; Modultabelle | § 8c Rückwirkung von Verordnungen; § 8d personenbezogene Bezeichnungen | § 8c läuft als „Übergangsbestimmung“, § 8d als „Gleichbehandlung“. Die Modultabelle nennt „§ 4 Abs 3 bis 9“, obwohl Abs 5 fehlt. |

## Eigene Antworten vor dem Lesen des Codes

(a) 1,0 und 2,1; (b) Höchstbetrag höchstens bis 1.217,96 (Gesetz) bzw. 1.308,39 (DVO); (c) nichts über 1.414,00 bzw. 1.680,00, außerdem bis 10 Euro Förderung.
(d) Keine Förderung bei höchstens 10,00 Euro, DVO und eine Person: zwischen 1.661,12 und 1.661,13, je nach Rundung; (e) 130 / 305 / 525 Euro für ein, zwei, drei Minderjährige.
(f) Höchstbeträge weichen ab (188,25 gegen 196,91), Abs 10 nennt sie nicht; Grenzen darf die Verordnung ändern. Überraschung: § 2 Abs 8, DVO § 6i.

## Geprüft

* Teiler, Freibeträge, `lage` (Kreuzmultiplikation, beide Grenzen), Formel gegen DVO § 6: stimmen.
* Alle 16 Höchstbeträge und vier Grenzen gegen den Text: stimmen.
* Von Hand: 1.300 nach Gesetz 188,25 × 114 / 196,04 = 109,47; 1.500 nach DVO 196,91 × 180 / 371,61 = 95,38; 2.370 / 1,3 = 1.823,08.
* Kopfzitate § 4 Abs 3, 6 bis 9, § 5 Abs 2, DVO § 4, § 5, § 8 Abs 12 und 13: wörtlich (außer Fund 2).
* Nicht geprüft: Build und Gate (nicht ausgeführt), Stand-Einträge, Rechtsprechung, frühere Fassungen.

## Erledigung

| Nr | Erledigung |
|---|---|
| 1 | Behoben: Die Grenzen 2026 sind nach § 4 Abs 10 Z 2 und 3 durch die Verordnung angepasst; W und V nennen nur noch den Höchstbetrag als offen. Frage 2 neu (Ja, anteilig; Höhe offen). |
| 2 | Behoben: Zitat § 4 Abs 4 Z 4 mit lit a und b wörtlich. |
| 3 | Behoben: Fassung ab 1. Mai 2024 nach § 10 Abs 10 genannt. |
| 4 | Behoben: § 4 Abs 10 Z 1 (nähere Bestimmungen) genannt. |
| 5 | Behoben: Docstring auf die bewiesene Richtung beschränkt. |
| 6 | Behoben: Frage 3 nennt die Annahme ohne erhöhte Familienbeihilfe; Gegenfall als Teiler 2,1 mit Satz (volleFoerderung) ergänzt. |
| 7 | Behoben: § 2 Abs 8 und die Gleichstellung der Sonderzahlungen in „Nicht modelliert“ genannt. |
| 8 | Behoben: Frage 1 und 2 nennen die Annahme (zwölf Bezüge, keine Sonderzahlungen); Eingabe Monatsbetrag im Modell. |
| 9 | Teilweise: `foerderungFloor` wendet die Formel des § 6 DVO an; die Gesetzesgrenzen sind nur noch als Vergleich im Beispiel, die Formel steht im Docstring als DVO-Formel. |
| 10 | Behoben: Rundung im Docstring; `gewaehrt` exakt, `foerderungFloor` nur zur Anzeige (mit Beispiel 1.661,12 Euro). |
| 11 | Behoben: Kopf sagt „Rundung nicht geregelt“. |
| 12 | Behoben: `Haushalt` nennt, dass nur Angehörige nach § 36a AVG erfasst sind. |
| 13 | Behoben: Frage 2 enthält `gewaehrt` = true und den Höchstbetrag als Satz. |
| 14 | Behoben: Bemessung als 2.370 Euro geteilt durch 1,3, rund 1.823 Euro. |
| 15 | Behoben: § 8c und § 8d ohne Übergangsbezeichnung. |

## Nachprüfung

Zwei weitere unabhängige Durchsichten des überarbeiteten Stands: eine am Gesetzestext mit eigener Blindrechnung (die drei Fragen
und die Stichtage stimmen mit dem Modell überein), eine nur über die Lean-Aussagen. Seit dem ersten Durchgang heißen
`gewaehrt` nun `bemessungNichtEntgegen`, `gesetzAb2024` nun `gesetzAm`; `lage_nicht_zurueck` ist durch `lage_monoton` ersetzt.

| Kl | Fund | Erledigung |
|---|---|---|
| 1 | Der zitierte Satz zu VfGH G31/2017 stammt aus der Äußerung der Landesregierung | Ersetzt durch den Satz aus den Erwägungen (IV.2.2.4) |
| 1 | „Genau an der Obergrenze gibt es noch eine Förderung“, obwohl die Formel 0 ergibt | Doc berichtigt, Beispiel: 0 Euro, nicht gewährt |
| 1 | Befund zum Inkrafttreten von § 4 Abs 10 Z 2 ungenau | Neu gefasst (§ 10 Abs 12, DVO § 8 Abs 13) |
| 2 | Unmögliche Haushalte lieferten ein Ergebnis | `Haushalt.moeglich`; `bemessungNichtEntgegen` gibt dort `none` |
| 2 | `besonders` missverständlich; Einschränkung auf Angehörige beim Teiler unmarkiert | Docstrings und „Modell“ berichtigt, als Lesart genannt |
| 2 | Alte Gesetzesgrenzen auch für Stichtage ab 2025 | `gesetzAm` nur für 1. Mai bis 31. Dezember 2024 |
| 2 | Höchstbetrag des Gesetzes mit Grenzen der Verordnung ohne Definition | `verordnungMitGesetzHoechstbetrag`; `hoechstbetrag_weicht_ab` |
| 2 | Vermögen und weitere Einkünfte in den Antworten nicht genannt | Ergänzt |
| 3 | Monotonie nur in einer Richtung bewiesen | `lage_monoton` für alle Lagen |
| 3 | Wortlautfrage stand unter „Befunde“; weitere Formulierungen | Unter „Spannungen“ als Wortlautfrage; berichtigt |

`lage`, `teiler` und `foerderungFloor` setzen einen möglichen Haushalt voraus und prüfen ihn nicht selbst.

## Schlussprüfung

Gesetz und Verordnung noch einmal Satz für Satz gegen die Module gelesen (alle Höchstbeträge, vier Grenzen, Teiler, Freibeträge,
Formel des § 6 DVO, Inkrafttreten § 10 StWUG und § 8 DVO), dazu das VfGH-Zitat am Entscheidungstext.

| Kl | Fund | Erledigung |
|---|---|---|
| 2 | Die Meldepflicht des § 7 Abs 2 (zwei Wochen) fehlte im Modell und auf der Übersichtsseite | `meldungRechtzeitig` mit `meldung_grenzen`; Zeile in `site/meldepflichten.md`, Satz `leistungen_wohnunterstuetzung_stmk` |
| 3 | Zur Wortlautfrage „zwei Höchstbeträge“ fehlte die Vorgeschichte: § 5 DVO trat am 1. Mai 2024 außer Kraft und seit 1. Jänner 2025 wieder in Kraft | Im Kopf von `StWUG/Wohnunterstuetzung.lean` ergänzt (DVO § 8 Abs 11 und 12) |
| 3 | Ein Docstring verglich mit der Verordnung, das Beispiel nannte nur den Betrag des Gesetzes | Docstring gekürzt |

Der Satz `meldung_grenzen` und die Zeile der Übersicht kamen erst in der Schlussprüfung dazu; die beiden Durchsichten davor haben sie nicht gesehen.
