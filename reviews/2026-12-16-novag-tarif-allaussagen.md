Gemini nicht verfügbar; Review durch Claude-Subagent

# Review: `AustrianLawLean/NoVAG/TarifAllaussagen.lean` (Allaussagen zum NoVA-Tarif, § 6 NoVAG)

Geprüft gegen den Wortlaut von § 6 NoVAG im Kopf von `NoVAG/Tarif.lean` (RIS `NOR40279854`) und gegen `Tarif.lean`, nach `.agents/skills/semantische-pruefung/SKILL.md`. Kein RIS-Zugriff. Die Datei wurde nicht geändert; die Lean-Kompilation habe ich nicht neu gebaut.

## Zahlenproben (Python, unabhängig aus den Definitionen von `Tarif.lean` nachgerechnet)

| Aussage | Ergebnis |
|---|---|
| Pkw 2026 (Abzugsbetrag 91): Satz bei 93 / 94 / 488 / 489 / 1000 g/km | 0 / 1 / 79 / 80 / 80 (stimmt) |
| Kraftrad 2026 (Abzugsbetrag 51): Satz bei 52 / 53 / 168 / 169 g/km | 0 / 1 / 29 / 30 (stimmt) |
| Hubraum 124 / 125 / 1574 / 1575 ccm | 0 / 1 / 29 / 30 (stimmt) |
| Steuer 2026, 94 g/km, 3 500 099 / 3 500 100 Cent | 0 / 1 (stimmt) |
| Steuer 2026, 180 / 181 g/km, 3 000 000 Cent | 705 000 / 713 000 (stimmt, Unterschied 8 000 Cent = 80 Euro) |
| Kraftrad 150 / 151 g/km, 1 000 000 Cent | 250 000 / 252 000 (stimmt) |
| Abzugsbetrag Pkw 2055 / 2056 / 2057 | 4 / 1 / 0 (Rand stimmt); Kraftrad 2076 / 2078: 1 / 0 |
| Satz bei 155 g/km: 2024 / 2026 / 2040 / 2055 / 2056 / 2057 / 2058 | 12 / 13 / 21 / 30 / 31 / 31 / 31 |

Die Schwellen (Pkw null bis Abzugsbetrag + 2, Höchstsatz ab Abzugsbetrag + 5·H − 2; Kraftrad null bis +1, 30 % ab +118; Hubraum bis 124 und ab 1 575) habe ich zusätzlich von Hand aus den Rundungsformeln hergeleitet; alle Richtungen stimmen, Beispiele an beiden Seiten jeder Grenze liegen vor. `altwerte_gdw` stimmt (Fallunterscheidung `lj = vj`, `lj = vj + 1`, `lj ≥ vj + 2` nachgerechnet). Die Wortlaut-Zitate im Kopf und in den Docstrings stimmen mit dem Text im Kopf von `Tarif.lean` überein (bis auf Zeilenumbrüche); die Jahresaussagen (2024, 2025, 2057) stimmen mit § 6 Abs 7 und dem Modell überein.

## Funde

**1. `altwerte_gdw`, `altwerte_beispiele`, Befund „Altwerte“ (Kopf), Klasse 2 (Prosa und Beispiel sagen mehr bzw. etwas anderes als das Gesetz).**
Das Beispiel „Lieferung im Dezember desselben Jahres ja“ (`altwerteAnwendbar 2026 3 2026 12 = true`) und die Kopfzeile „Lieferung im selben Jahr … erfolgt“ lesen sich, als dürften „Altwerte“ auch bei Lieferung im Vertragsjahr angewendet werden. Das Gesetz erlaubt nur, die bis 31. Dezember **des Vertragsjahres** geltenden Werte weiter anzuwenden. Bei Lieferung im selben Jahr sind das die laufenden Werte; die Vorschrift hat dort keine Wirkung. Das Modell verbindet `altwerteAnwendbar = true` mit `werteJahr jahr true = jahr - 1`: Für Vertrag März 2026, Lieferung Dezember 2026 ergäbe das die Werte 2025, die rechtlich nie gelten. Der vorhandene Hinweis im Befund („prüft nicht, dass die Lieferung nach dem Vertrag liegt“) trifft diesen Fall nicht. Nötig: im Befund und im Beispiel ausdrücklich sagen, dass `lj = vj` nur eine Eigenschaft des Prädikats ist und mit `werteJahr` zu falschen Vorjahreswerten führt (Wurzel in `Tarif.lean`, nicht in dieser Datei); das Beispiel „Dezember desselben Jahres ja“ streichen oder als Modellrand kennzeichnen. Der Satz selbst ist als Aussage über `altwerteAnwendbar` korrekt.

**2. Kopf „Pkw-Satz … nie über 31 %“, Befund „Unter der Malusgrenze greift der Höchststeuersatz nie“ (`satzPkw_unter_malusgrenze`), Klasse 3 (Annahme nicht genannt).**
Die Schranke 31 % wird nur durch den Rand 2056/2057 des Modells erreicht (2056: 31 %; 2026: 13 %; 2024: 12 %). Ab 2057 gilt sie nur, weil `Nat`-Subtraktion den Abzugsbetrag bei 0 abschneidet. Setzte man die Absenkung um 3 fort (negativer Abzugsbetrag), wäre der Satz bei 155 g/km in 2058 schon 32 % (Zähler 160). Der Befund nennt nur „nicht für 2022 und 2023“, nicht den Rand 2057, obwohl er im selben Absatz der Befunde („Rand im Jahr 2057“) steht. Ergänzen: „31 % gilt im Modell (Abzugsbetrag bei null abgeschnitten); praktisch relevante Jahre liegen weit darunter (2026: 13 %)“. Die Aussage „Höchststeuersatz nie“ (Satz < 80) ist dagegen unkritisch.

**3. Befund „Das Modell hat einen Rand im Jahr 2057“, Klasse 4 (Formulierung).**
„Das Gesetz sagt über Jahre ab 2057 nichts (negativer Abzugsbetrag wäre sinnlos)“: Abs 7 setzt die Absenkung um 3 ohne Endjahr fort; das Gesetz sagt also etwas, nur ist dessen Wirkung unklar. Besser: „das Gesetz nennt kein Ende der Absenkung; das Modell schneidet bei null ab, ob das der Rechtslage entspricht, ist offen“. Die Behauptung „sinnlos“ ist eine Wertung ohne Beleg.

**4. Kopf und Befund zur Lesart der Rundung, Klasse 3/4 (Lesart an der falschen Stelle gekennzeichnet).**
Die Lesart „kaufmännisch, halbe Prozent aufwärts“ steht im Befund zum Pkw-Satz. Für Pkw ist sie folgenlos: Zähler/5 hat nur die Nachkommastellen 0, 0,2, 0,4, 0,6, 0,8, ein „halb“ kommt nie vor. Entscheidend ist sie bei Krafträdern mit CO2-Wert (Zähler/4: 0,5 bei Zähler 2 und 118; die Schwellen „null bis Abzugsbetrag + 1“ und „30 % ab Abzugsbetrag + 118“ hängen daran) und bei Krafträdern ohne CO2-Wert (0,5 bei 125 und 1 575 ccm). Dort steht die Lesart nur in den Docstrings („kaufmännisch gerundet“), nicht im Kopf und in keinem Befund; die Kopfpunkte nennen die scharfen Schwellen ohne Vorbehalt. Bei Halbwerten wäre „Abrunden“ ebenso mit dem Wortlaut vereinbar (dann null bis +2, 30 % ab +119; 125 ccm wäre 0 %). Vorschlag: die Lesart-Kennzeichnung in die Kopfpunkte „Krafträder“ aufnehmen und im Pkw-Befund den Satz streichen oder mit „für Pkw ohne Wirkung“ ergänzen.

**5. `satzKraftradOhneCo2_null_gdw`, `_beispiele`, Kopf „Satz null genau bis 124 ccm“, Klasse 3 (Annahme nicht genannt).**
§ 2 Abs 1 Z 1 NoVAG erfasst Krafträder nur „mit einem Hubraum von mehr als 125 Kubikzentimetern“. Die Aussagen über 124 und 125 ccm (0 %, 1 %) betreffen Fahrzeuge außerhalb des Anwendungsbereichs; für steuerbare Krafträder (ab 126 ccm: (26·0,02 = 0,52) 1 %) ist der Satz nie null. Das Modell prüft die Untergrenze nicht (Hubraum ist Eingabe). Das ist kein Fehler der Sätze, aber die Prosa suggeriert eine „Steuerfreiheitsschwelle bei 124 ccm“. Hinweis ergänzen („Grenze nur im Modell; der Tarif gilt ab 126 ccm“). Bei Krafträdern mit CO2-Wert gilt die Untergrenze ebenso, ist dort aber ohne Wirkung.

**6. Satzangaben in Docstrings (`steuerPkw_null_gdw`, `steuerPkw_malus_je_gramm`), Klasse 4 (Zitierung).**
Abs 2 zählt: Satz 1 Formel, Satz 2 Rundung, Satz 3 Höchststeuersatz, Satz 4 Malus, Satz 5 Abzugsposten, Satz 6 „keine Steuergutschrift“. Die Docstrings nennen den Malus „Satz 3“ (richtig: Satz 4) und Abzugsposten samt Gutschriftverbot „Satz 4 und 5“ (richtig: Satz 5 und 6). Derselbe Zählfehler steht schon in `Tarif.lean` (`abzugspostenEuro`: „Abs 2 Satz 4“). Entweder alle drei Stellen korrigieren oder die Zählweise nennen (Stellen-Schlüssel `satzM`, siehe AGENTS 3d).

**7. Befund „Der Pkw-Satz steigt in Stufen von fünf g/km“, Klasse 3 (Prosa über den Beweis hinaus).**
Belegt sind nur die Nullgrenze, die Höchstsatzgrenze (jeweils genau) und die Monotonie (`satzPkw_monoton`). Dass der Satz „in Stufen von fünf g/km“ steigt (`satz(c+5) = satz(c) + 1` unterhalb des Dachs) und dass er „1 % ab 3 g/km darüber“ ist (nicht mehr), beweist kein Satz; nur Beispiele 2026 (93/94). Rechnerisch stimmt es, aber Befund und Satz sollten übereinstimmen: entweder einen kleinen Satz `satzPkw_schritt_fuenf` ergänzen oder „Stufen“ als Beobachtung kennzeichnen.

**8. Kopf Pkw-Steuer, „jedes weitere g/km über der Malusgrenze kostet mindestens den Malusbetrag“ (`steuerPkw_malus_je_gramm`), Klasse 4.**
Der Kopfpunkt lässt die Voraussetzung `0 < steuerPkw j c b` (und `Malusgrenze ≤ c`, nicht „über“) weg; nur der Befund sagt „sobald überhaupt Steuer anfällt“. Im Kopf ergänzen. Der Fall „Steuer bei c null, bei c+1 positiv“ ist durch den Satz nicht abgedeckt, die Prosa behauptet ihn aber auch nicht.

**9. Kopf „Kraftrad-Abzugsbetrag bleibt innerhalb eines Zweijahresschritts gleich und sinkt dann um 2“, Klasse 4.**
Der Satz `abzugKraftrad_zweijahresschritt` gilt nur für `k ≤ 25` (bis 2076); der Kopf nennt die Grenze nicht (der Docstring schon). Der erste Schritt 2023 auf 2024 (55 auf 53) steht in `steuer_klassen_beispiele`, nicht im Satz; das ist mit „Vom Jahr 2024 an“ abgedeckt, im Kopf aber nicht erwähnt.

**10. `steuer_klassen_beispiele`, Klasse 4 (Ordnung).**
Das Beispiel steht unter der Überschrift „Altwerte … und Jahreswerte“, prüft aber `steuer` für alle vier Klassen und drei Kraftrad-Jahre; es hat keinen Eintrag im Kopf und im Docstring keinen Hinweis auf Abs 6 Z 2 Satz 1 für Pkw ohne Wert mit „2 · 65 kW = 130“ (die Rechnung stimmt: 45 000 Cent). Kein inhaltlicher Mangel.

## Ohne Befund geprüft

* `satzPkw_null_gdw`, `satzPkw_hoechst_gdw`, `satzPkw_hoechstens`: Docstrings, Kopf (`Abzugsbetrag + 2`, `+ 5·H − 2`) und Beispiele (2026: 93/94, 488/489) in beide Richtungen richtig.
* `steuerPkw_null_gdw_ohne_malus` und `steuerPkw_schwelle_beispiel`: Schwelle 3 500 100 = 100 · 35 001; 3 500 099 ergibt 0 und 3 500 100 ergibt 1 Cent; Befundtext („35 000,99 Euro“ / „35 001,00 Euro“) stimmt.
* `satzKraftrad_*`, `steuerKraftrad_je_gramm`: Richtung und Zahlen stimmen; „ab 150 g/km“ im Docstring meint den Übergang 150 auf 151, entsprechend dem Wortlaut („höheren CO2-Ausstoß als 150 g/km“).
* `altwerte_gdw` für Monate 1 bis 12: richtig, Dezember- und Aprilgrenze scharf.
* `abzugPkw_schritt` (2024 bis 2055, also Werte bis 2056) und `abzugPkw_ab_2057_null`: richtig und im Kopf entsprechend wiedergegeben.
* Kein `sorry`, `axiom`, `native_decide`; keine Voreinstellungen mit `Bool`; keine `Wertung`-Projektion.

## Gesamteinschätzung

Die Sätze sind richtig und an den Schwellen scharf. Kein Fund der Klasse 1. Handlungsbedarf besteht bei Fund 1 (Altwerte bei Lieferung im Vertragsjahr, Beispiel und Befund) und Fund 2 (Annahme zur Schranke 31 %); die übrigen Funde sind Prosa-Korrekturen.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1 | Docstring von `altwerte_beispiele` und Befund „Altwerte“: Bei Lieferung im Vertragsjahr sind die Altwerte die laufenden Werte, `werteJahr` (Vorjahr) nur für Lieferung im Folgejahr. Beispiel bleibt als Aussage über die Funktion. |
| 2 | Befund zu `satzPkw_unter_malusgrenze`: 31 % nur Schranke, erreicht erst 2056, 2026 sind es 13 %; ab 2057 gilt sie nur durch das Abschneiden der `Nat`-Subtraktion. |
| 3 | Befund „Rand 2057“: „sinnlos“ gestrichen; Abs 7 nennt kein Ende, das Abschneiden ist Annahme des Modells. |
| 4, 5 | Lesart der Rundung im Kopf ergänzt (entscheidet bei Kraftrad- und Hubraum-Schwellen); Hinweis auf § 2 Abs 1 Z 1 („mehr als 125 Kubikzentimetern“). |
| 6 | Satzzählung in den Docstrings in dieser Datei korrigiert (Malus Satz 4, Abzugsposten und Gutschriftverbot Satz 5 und 6). In `NoVAG/Tarif.lean` unverändert (Datei nicht angefasst). |
| 7 | Befund „Stufen von fünf g/km“ umformuliert: bewiesen sind Null- und Höchstgrenze, Dach, Monotonie; Zwischenstufen nur an Beispielen. |
| 8, 9, 10 | Docstrings: Voraussetzung `0 < Steuer`, Grenze `k ≤ 25`, Überschrift von `steuer_klassen_beispiele` verschoben. |
