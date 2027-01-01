# Review: Tiroler Fördertransparenzgesetz und StFTG 2025 (Fristen, Fragen)

Geprüft gegen den Gesetzestext beider Gesetze (Fassung 2. 1. 2027). Nichts gebaut, kein Code geändert. Klasse 1: falsches oder zu weites Ergebnis für eine Person; 2: fehlende oder falsche Lesart bzw. Grenze; 3: Wortlaut, Benennung.
Dateien: T = `TirFTG/Fristen.lean`, S = `StmkFTG/Fristen.lean`, F = `Fragen/FoerdertransparenzLaender.lean`, G = `Foerdertransparenz/Fristen.lean`.

| Nr | Kl. | Datei, Deklaration | Gesetzeswortlaut | Was nicht stimmt |
|---|---|---|---|---|
| 1 | 1 | F, Frage 1 (Tirol, 2. 3. 2026) | T § 13 Abs 1: „unverzüglich oder, wenn dies unzumutbar ist, spätestens innerhalb von 14 Tagen“; „soweit die Daten nicht gemäß § 23 Abs. 1 Z 3 TDBG 2012 übermittelt werden“ | „Ja, außer es handelt sich um eine Entschädigung“: Es fehlen § 23 Abs 1 Z 3, § 11 und § 5 Abs 6; bei § 5 Abs 5 lit c wäre der 2. 3. 2026 offen. „also bis zum 16. März“ lässt „wenn dies unzumutbar ist“ weg. Melden muss die leistende Stelle, nicht „das Land“. |
| 2 | 1 | F, Frage 3 (Steiermark) | S § 12 Abs 1: „unverzüglich, oder wenn dies unzumutbar ist, spätestens innerhalb von 14 Tagen“; „mit Ausnahme von Entschädigungen“ | Uneingeschränktes „Ja“ ohne Ausnahmen (Entschädigung, § 23 Abs 1 Z 3, § 2 Abs 2). „bis zum 16. März 2026 rechtzeitig“ ohne jedes „unverzüglich“: Wer ohne Grund bis Tag 14 wartet, ist nicht rechtzeitig. |
| 3 | 1 | S, `namensnennungImBericht` | S § 13 Abs 1: „ausbezahlten Förderungen, ausgenommen Entschädigungen im Sinne des § 3 Abs. 1 Z 6, zu erstellen“ | Keine Eingabe für Entschädigung: Sind Z 1 bis 5 `.nein`, kommt `.ja` („Name steht im Bericht“), obwohl die Entschädigung gar nicht in den Bericht gehört. |
| 4 | 1 | T, `mitteilungRechtzeitigTirol` | T § 13 Abs 2: „Wird eine Leistung für länger als ein Kalenderjahr gewährt, kann der mit dem Jahresbetrag angesetzte Wert der Leistung innerhalb eines Monats nach Ablauf des Kalenderjahres mitgeteilt werden“ | Für solche Leistungen gibt die Funktion nach Tag 14 sicher `some .nein` (verspätet). Es fehlt eine Eingabe; der Eintrag unter „Nicht modelliert“ heilt das sichere Ergebnis nicht. Auch F Frage 1 („Am 17. März verspätet“) setzt das voraus. |
| 5 | 1 | S, Kopf `## Befunde`, Punkt 1 | S § 17 Abs 2: „jedenfalls ab 28. Februar 2026“ … „jedenfalls ab 28. August 2026 zu erfüllen“ | „erst ab 28. August 2026 verpflichtend“ sagt das Gegenteil von „jedenfalls ab“ (spätestens) und widerspricht `zeitlichePflicht` (dort `offen`). |
| 6 | 2 | G, `mitteilungRechtzeitig` (T, S) | „unverzüglich oder, wenn dies unzumutbar ist, …“ | Der Fall „unverzüglich zumutbar, aber nicht erfolgt“ ist nicht darstellbar: `unverzueglich = .nein` gibt `offen`, nie `nein`. Es fehlt die Eingabe zur Unzumutbarkeit. |
| 7 | 2 | T, S, `zeitlichePflicht` | T § 18 Abs 5: „sind hinsichtlich lit. a und b ab dem 28. Februar 2026 … zu erfüllen“; S § 17 Abs 2 | Gewährung vor dem Stichtag, Auszahlung danach: je nach übergebenem `ereignis` sicher `ja`. T nennt die Lesart, zeigt den Unterschied aber an keinem Beispiel; S nennt sie gar nicht. Richtig wäre `offen` oder eine eigene Eingabe. |
| 8 | 2 | T, S, `leistungsmitteilungPflicht` (`ausgenommen`) | T § 5 Abs 6: „Nicht als Förderungen im Sinn des Abs. 1 gelten“; T § 6 Abs 2; S § 2 Abs 2 | T: `ausgenommen` umfasst nach Docstring weder § 5 Abs 6 noch § 6 Abs 2 (z. B. Sachleistung ergibt `ja`). S: Kopf zählt § 2 Abs 2 zu `ausgenommen`, der Docstring der Funktion nicht. |
| 9 | 2 | T, `zusammenzaehlen` | T § 3 Abs 1 lit c: „die einer natürlichen oder juristischen Person oder einer Personengemeinschaft mit dem gleichen Förderungsgegenstand“ | Die Voraussetzung „dieselbe Person“ fehlt in Eingabe und Docstring von `gleichartig`; zwei Empfänger ergäben `ja`. |
| 10 | 2 | T, `imZweijahreszeitraum`; F, Frage 2 | T § 3 Abs 1 lit c: „innerhalb von zwei Jahren ausbezahlt wurden“ | Sicheres `ja`/`nein` aus der Lesart „gleitend ab der früheren Zahlung“. Nach Kalenderjahren wäre 31. 12. 2026 / 30. 12. 2028 nicht erfasst. Die Frage stellt die Lesart als Gesetz dar („ab dem 2. Juni 2028 rechnet man nicht mehr zusammen“); kein Satz zeigt die Gegenlesart. |
| 11 | 2 | T, `zusammenzaehlen`, `zugaenglichPflicht`, `loeschungVeroeffentlichung`, `aktualisierungFrist`; Kopf „Nicht modelliert“ | T § 18 Abs 4: „§ 3 in der Fassung des Gesetzes LGBl. Nr. 63/2022 ist auf Förderungen anzuwenden, die nach dem 1. Jänner 2022 ausbezahlt werden.“ | Keine zeitliche Schranke: Zahlungen 2021 (auch am 1. 1. 2022) werden sicher nach der heutigen Fassung beurteilt. „Übergangsrecht, das … keine Frist mehr offen lässt“ ist nicht belegt (Löschfristen alter Veröffentlichungen laufen sieben Jahre; Altfassung nicht gelesen). |
| 12 | 2 | T, `veroeffentlichungAusgeschlossen` (`geringesEinkommen`), Kopf | T § 3 Abs 3 lit c: „Rückschlüsse auf ein geringes Einkommen oder auf die persönliche Integrität einer natürlichen Person beeinträchtigende Merkmale zulässt“ | Der zweite Fall (Integrität) fehlt in Parameter, Docstring und Kopf. Wer ihn verneint liest, erhält Veröffentlichungspflicht `ja`. |
| 13 | 2 | T, `aktualisierungFrist` | T § 3 Abs 1: „soweit sich diese beziffern lassen“ | `beziffert = .offen` liefert dasselbe sichere `some` wie `.ja`; der Offen-Ausgang geht verloren. |
| 14 | 2 | S, `vollstaendigkeitStmk` | S § 12 Abs 4: „für das jeweils vorangegangene Kalenderjahr“; § 17 Abs 2 „jedenfalls ab“ | Für 2025 fest verdrahtet eine Frist (1./2. 3. 2026), ohne Art nach § 2 Abs 1; für Z 3 liegt sie vor dem 28. 8. 2026. Ob für 2025 eine Pflicht bestand, ist offen. |
| 15 | 2 | S, Kopf „Nicht modelliert“ | S § 12 Abs 3: „spätestens bis zum Ablauf des Monats dem für Finanzen zuständigen Mitglied der Bundesregierung mitzuteilen“ | Die Frist der Richtigstellung ist weder modelliert noch als nicht modelliert genannt (auch § 12 Abs 2 fehlt); welcher Monat gemeint ist, ist offen. |
| 16 | 3 | T, `inductive Kategorie` | – | Steht vor `namespace`, also global als `Kategorie`; in S liegt `Geltungsbereich` im Namensraum. |
| 17 | 3 | S, Kopf „es gibt keine ältere Fassung“ | S § 16a: „Anm.: in der Fassung LGBl. Nr. 68/2025“ | Der Text zeigt eine Novelle; die Aussage ist so nicht haltbar. |
| 18 | 3 | S, Beispiel zu `berichtDauerEingehalten` | § 13 Abs 3: „für eine Dauer von maximal zehn Jahren“ | „nach dem 4. Juni 2036 nein“: `nein` gilt schon am 4. Juni. |
| 19 | 3 | T, `vollstaendigkeitTirol`; T `zugaenglichPflicht` | T § 12 Abs 3: „Die leistungsdefinierenden Stellen haben … die Vollständigkeit der Anlage der Leistungsangebote“ | Docstring sagt nicht, wer was erklärt (nur Leistungsangebote, nicht Mitteilungen). „`ja` bis zum Jahrestag“: am Jahrestag ist es `offen`. |

## Geprüft und richtig

- Stichtage 28. 2. und 28. 8. 2026 samt beiden Randtagen; vor dem Stichtag `offen` (S vor dem 28. 8. 2025 `nein`).
- 14 Tage ab 2. 3. 2026: 16. 3. (Montag), 17. 3. verspätet; ab 2. 12. 2026 rechnerisch 16. 12. (Mittwoch). Ende am freien Tag bleibt `offen`, die Texte ordnen keine Verschiebung an.
- `folgemonatEnde`: März 2026 ergibt 30. 4.; Dezember 2026 ergibt 31. 1. 2027 (Sonntag) bis 1. 2., `offen`.
- Vollständigkeit: 2025 offen zwischen 1. und 2. 3. 2026, 2026 am 1. 3. 2027.
- Tirol zwei Jahre Zugänglichkeit und Löschung sieben Jahre nach Veröffentlichung; Jahrestag `offen`.
- Löschung zehn Jahre nach vollständiger Abwicklung mit Ausnahme-Eingabe (T § 15 Abs 2, S § 15 Abs 8); Steiermark zehn Jahre nur als Höchstdauer.
- Die fünf Ausnahmen des § 13 Abs 4 sind vollständig; F Frage 4 (Gesundheitsdaten) stimmt.
- Keine Frist ist von der COVID-Unterbrechung 2020 berührt.

Keine Rechtsauskunft. Siehe README.

## Erledigung

| Nr | Erledigung |
| --- | --- |
| 1 | Frage 1 (F) neu: die leistende Stelle meldet, unverzüglich; „spätestens 14 Tage“ nur, wenn das unzumutbar ist; Ausnahmen genannt. Beispiel mit sechstem Argument `mehrjaehrig`. |
| 2 | Frage 3 (F) entsprechend, mit Entschädigung und Unzumutbarkeit. |
| 3 | `namensnennungImBericht` hat die Eingabe `entschaedigung`; Entschädigung ergibt `nein`; Beispiele angepasst. |
| 4 | `mitteilungRechtzeitigTirol` hat die Eingabe `mehrjaehrig` (§ 13 Abs 2): `ja`/offen ergibt `offen`; Beispiele. |
| 5 | Befund S korrigiert: „jedenfalls ab“ ist spätestens, vor dem Tag `offen`. |
| 6 | Annahme „Unverzüglichkeit“ in T und S: `unverzueglich = nein` ist nicht darstellbar, gibt `offen`; Unzumutbarkeit ist Eingabe. |
| 7 | Annahme „Gewährung oder Auszahlung“ in T und S: ein Ereignistag; ungleiche Tage nur bei gleichem Ergebnis gesichert. |
| 8 | Docstring `ausgenommen` nennt Nicht-Förderungen (§ 5 Abs 6 Tir) und Weitergebende (§ 6 Abs 2 Tir). Vollständige Liste der Stmk-Ausnahmen bleibt Eingabe. |
| 9 | `zusammenzaehlen`: Eingabe `gleichartig` umfasst dieselbe Person (Docstring). |
| 10 | Frage 2 (F) nennt die Zählweise als Lesart; Gegenlesart (Kalenderjahre) im Kopf als Lesart genannt. |
| 11 | § 18 Abs 4 Tir nicht modelliert genannt; „keine Frist mehr offen“ gestrichen. Zahlungen vor 2026 bleiben ohne Altfassungsprüfung (ausdrücklich im Kopf). |
| 12 | `veroeffentlichungAusgeschlossen` hat die Eingabe `integritaet` (§ 3 Abs 3 lit c, zweiter Fall). |
| 13 | `aktualisierungFrist` liefert `Option (Wertung × Ende)`: `offen` bleibt `offen`. Beispiel. |
| 14 | `vollstaendigkeitStmk` für 2025 liefert `offen` (Z 3 gilt erst ab 28. August 2026, nicht geregelt). Beispiel angepasst. |
| 15 | § 12 Abs 2 und 3 Stmk in „Nicht modelliert“ genannt; Richtigstellung offen. |
| 16 | `Kategorie` liegt im Namensraum `TirFTG.Fristen`. |
| 17 | Kopf Stmk: keine Aussage mehr über fehlende Vorfassungen; § 16a-Anmerkung genannt. |
| 18 | Docstring Beispiel: „am 4. Juni 2036 nein“ statt „nach“. |
| 19 | `vollstaendigkeitTirol` nur Leistungsangebote (Docstring); Zugänglichkeit: Jahrestag `offen` (Docstring). |

Nach den Korrekturen: Gate grün, Zitate geprüft. Die Mutationsprüfung (`tools/mutiere.py`) lief vor den Korrekturen: 23 Überlebende in TirFTG und 9 in StmkFTG sind nicht erklärt (siehe PR.md, offene Punkte).
