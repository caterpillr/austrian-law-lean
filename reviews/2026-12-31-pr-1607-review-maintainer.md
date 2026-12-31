# Review PR 1607 (MilStG, HDG, Jugendhilfe Kärnten/Salzburg, Berufsschulpflicht Salzburg/Tirol, Innsbrucker Stadtrecht, Heilpädagogische Kindergärten)

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut.

**Funde: K1: 0 · K2: 7 · K3: 6 · K4: 4.**
Vor dem Merge zu beheben: alle K2, dazu K3-1 (Strafen), K3-2 (Stellen-Tags), K3-3 (Kärntner Übergangsfristen) und K3-4 (Ausbildungsdienst).

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

**K2-1. MilStG-Fragen setzen „ab 21 Jahren“ still voraus.** `Fragen/MilStGBesondererTeil.lean` (alle Fragen, z. B. Z. 28). Die Einschränkung steht nur im Dateikopf; für Täter unter 21 gibt das Modell `offen`. Grundwehrdiener sind meist jünger als 21. Vorschlag: „Sie sind mindestens 21“ in die Fragen mit Strafrahmen.

**K2-2. `frage_einsatz_furcht` (Z. 92): „ohne Gefahr“ fehlt.** Die Antwort sagt „ein bis fünf Jahre“, der Satz rechnet `folge = .nein`. § 38 Abs 1: „… und dadurch, wenn auch nur fahrlässig, 1. eine Gefahr … herbeiführt …, ist mit Freiheitsstrafe von einem bis zu zehn Jahren zu bestrafen.“ Vorschlag: in die Frage „ohne dass dadurch eine Gefahr entsteht oder die Truppe erheblich beeinträchtigt wird“.

**K2-3. `frage_kameradschaftsdiebstahl` (Z. 63) erfindet eine Subsidiarität.** Antwort: „bis zu drei Jahren, wenn nicht eine andere Bestimmung strenger ist (§ 31 MilStG)“. § 31 hat keine solche Klausel, `militaerischerDiebstahl` auch keine Eingabe dafür. Die Klausel streichen; zum Verhältnis zu §§ 128, 129 StGB nichts behaupten.

**K2-4. `frage_elementarpaedagogik_kaernten` (`Fragen/KjhVerordnungenRest.lean:24`): „Nein“ zuerst, obwohl es von der Einrichtung abhängt.** § 8 Abs 1 K-KJHKV: In Einrichtungen, die auch Kinder vor Ende der Volksschule betreuen, „sind abweichend von § 3 Abs. 5 auch Personen Fachkräfte, die eine Ausbildung in der Ausbildungsrichtung Elementar- oder Hortpädagogik abgeschlossen haben“. Die Frage nennt keine Einrichtungsart. Vorschlag: „Das kommt auf die Einrichtung an“, oder die Frage auf eine Einrichtung ohne Volksschulkinder einschränken.

**K2-5. `frage_einfuehrung_kaernten` (Z. 32): Pflicht der sonstigen Kraft zu weit.** „als sonstige Kraft wären es 16 Einheiten in zwei Jahren“. § 16 Abs 6 gilt nur „für Tätigkeiten, die mit einem regelmäßigen Kontakt mit Minderjährigen einhergehen“. Die Bedingung ergänzen.

**K2-6. Personenkreis fehlt in Fragen zur Berufsschulpflicht.** `Fragen/LandwirtschaftsschulenSbgTir.lean:55` und `:61` (beide Tirol) sagen nicht, dass es um Lehrlinge in der Land- und Forstwirtschaft geht; ein Lehrling eines Gewerbes bekäme die Antwort aus dem falschen Gesetz. `:46` („Bin ich befreit? Nein …“) setzt still voraus, dass keine jugendliche Person mit Behinderung nach § 25 Abs 1 (von Amts wegen, ohne eigenes Ansuchen) gemeint ist. Vorschlag: Personenkreis nennen, bei `:46` „volljährig, ohne Behinderung“.

**K2-7. `offen`, wo der Text klar ist, und von Hand gerechnete Fristen.** `SbgKJHWV/Wohnformen.lean:206` `abgabeRechtzeitig` gibt für den 1. und 2. Juli jedes Jahres `offen`. Der 30. Juni 2027 ist ein Mittwoch, da verschiebt nichts. Die Antwort in `:53` begründet das mit dem Wochenende. `KrntKJHKV/Kraefte.lean:200` `fristPflicht` gibt am Jahrestag und drei Tage danach `offen`; am Jahrestag selbst läuft die Frist jedenfalls noch, der Befund in `site/beitraege/befunde/Kjh.md` sagt das Gegenteil. Vorschlag: `Grundlagen/Fristende.lean` mit Kalender (`offen` nur zwischen rechnerischem und verschobenem Ende).

## K3: fehlende Prüfung

**K3-1. Die Strafen der Berufsschulpflicht fehlen ganz**, auch unter „Nicht modelliert“ (`SbgLWSchG/Berufsschulpflicht.lean:63`, `TirLWSchG/Berufsschulpflicht.lean:64`).
* Tirol § 128 Abs 1: „Erziehungsberechtigte (Lehrberechtigte), die ihrer Verpflichtung nach § 14 nicht nachkommen, sowie volljährige Berufsschulpflichtige, die ihrer Berufsschulpflicht nicht nachkommen, begehen eine Verwaltungsübertretung und sind … mit einer Geldstrafe bis zu 1.000,– Euro zu bestrafen.“
* Salzburg § 128 Abs 1: Wer § 26 zuwiderhandelt, ist mit Geldstrafe bis zu 730 € zu bestrafen. § 26 trifft Erziehungsberechtigte, Lehrberechtigte und volljährige Schulpflichtige selbst.
Vorschlag: modellieren, eine Frage je Land.

**K3-2. Vier Module ohne ein einziges `@key` und `@nicht-modelliert`:** `KrntKJHKV/Kraefte.lean`, `SbgKJHWV/Wohnformen.lean`, `SbgLWSchG/Berufsschulpflicht.lean`, `TirLWSchG/Berufsschulpflicht.lean`. `stellen.py` überspringt sie („keine Module mit Stellen-Tags (Opt-in)“), darum fällt es im Gate nicht auf. PAKET.md verlangt einen Tag je Satz. Die „Stellen 0 Fehler“ belegen für diese vier nichts.

**K3-3. § 17 Abs 7 K-KJHKV nicht gerechnet.** Wortlaut: Wer nicht unter Abs 6 fällt und ab dem Inkrafttreten nach § 18 Abs 2, aber vor dem 1. Juli 2025 eingesetzt wurde, hat „die Lehrgänge gemäß § 4 und § 5 Abs. 3 bis 1. Juli 2028 sowie die Einführung gemäß § 16 Abs. 6 bis 1. Juli 2027 zu besuchen“. Das sind zwei feste Termine; `uebergangsfall` (`Kraefte.lean:212`) gibt stattdessen `offen`. Rechnen (Abs 6 bleibt Eingabe) und auf die Fristen-Seite setzen.

**K3-4. `HDG/Disziplinarstrafen.lean:382`: Ausbildungsdienst im 7. bis 9. Monat.** Der Docstring sagt, ob er bei den Folgen wie ein Zeitsoldat zählt, sei nicht gerechnet (§ 83 Abs 3 alt). § 83 Abs 1 Z 2 alt sagt es aber: „ab Beginn des siebenten Monates des Ausbildungsdienstes die für Zeitsoldaten geltenden Bestimmungen“; Abs 3 nimmt nur § 80 Abs 2 Z 2 lit c aus. Für Taten vor 2027 gilt das nach § 90 Abs 4 weiter. `Dienstart` hat dafür keinen Fall; wer `.sonstige` wählt, bekommt `keine` statt `vorzeitigeEntlassung` (außerhalb eines Einsatzes, § 54 Abs 3 alt). Vorschlag: eigener Fall.

**K3-5. Heilpädagogische Kindergärten: Gruppengrößen fehlen.** § 14 StKBBG 2019 (`LST40036576`, seit 14. September 2026): kooperative Gruppe höchstens sechs, Integrationsgruppe höchstens fünf Kinder mit besonderen Erziehungsansprüchen und dreizehn ohne; Abs 5 Mindestzahlen (vier; vier und sechs; Zusatzbetreuung fünf). Das Modul prüft „Platz in einer bewilligten Gruppe“ als Eingabe und nennt § 14 nicht. § 57 Abs 1 bis 3 und 6 StKBBG 2019 passen zum Organisationsstatut (Organisationsformen, Verordnungsermächtigung; „Entscheidungen über die Kostentragung“ statt „Bescheid“). § 17 verweist für das Personal auf die Verordnung. Mindestens unter „Nicht modelliert“ mit Fundstelle nennen; der Satz „Ob der Verweis noch auf die Norm passt, ist nicht geprüft“ kann damit ersetzt werden.

**K3-6. Tirol: `besteht` trotz voller Anrechnung.** § 13 Abs 2: Bei angerechneten Lehr- oder Schulzeiten „gilt die Berufsschulpflicht für jedes zur Gänze angerechnete Jahr hinsichtlich der entsprechenden Schulstufe als erfüllt“. `ergebnis` kennt das nicht (nur als Lesart genannt, Z. 57). Vorschlag: Eingabe „alle Schulstufen als erfüllt angerechnet“. Die fehlende Höchstdauer und die Härtebefreiung (Salzburg, offen ausgewiesen) ändern die Antworten der Fragen nicht; die Härtebefreiung nennt die erste Frage selbst.

## K4: Text

1. **Fragen kürzen:** `frage_inkraft_salzburg` (`KjhVerordnungenRest.lean:63`) streichen: ein Rechenbeispiel mit erfundenem Kundmachungstag, „Die geltende Fassung ist davon unberührt“ hilft niemandem. `frage_stmk_aerztlich_monat` (`StadtrechteRest.lean:65`) streichen: Stundenkontingent je Gruppe ist für Eltern ohne Nutzen und beruht auf einer Lesart. Von den drei Befreiungsfragen Berufsschule (`:40`, `:46`, `:61`) reicht zwei.
2. `frage_kosten_senat`: „höchstens 500 Euro (10 Prozent der Strafe …)“ liest sich, als wären 500 Euro zehn Prozent von 8.000 Euro. Besser: „10 Prozent der Strafe, höchstens 500 Euro“.
3. `site/beitraege/befunde/HDG.md`: „Seit dem Wehrdienstreformgesetz“ für eine Regel, die erst ab 1. Jänner 2027 gilt. `site/beitraege/fristen/HDG.md`: Die Zeile zu § 65 verlinkt die künftige Fassung `NOR40282404`, `stand/` führt `NOR40160888` als geltende.
4. `MilStG/Ordnung.lean`, `fahrlaessigeNichtbefolgung` und `verabredungUngehorsam`: Der Grund des § 17 gibt `straflos`, noch bevor der Tatbestand geprüft ist (auch wenn gar nichts „nicht befolgt“ wurde). Kein falsches Strafergebnis, nur die falsche Begründung.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `erheblicherNachteil`, `Reue.straflos` | MilStG § 2 Z 4, §§ 16, 19, 21 Abs 2 | stimmt |
| `untauglichkeitRahmen`, `taeuschungRahmen` | §§ 10, 11 | stimmt (Schwellen 24 Stunden, 8 Tage) |
| `nichtBefolgt`, `fahrlaessigeNichtbefolgung`, Verabredungen, `meutereiRahmen`, `angriffRahmen` | §§ 13, 15, 16, 18 bis 21 | stimmt (K4-4) |
| `angriffVorgesetzter`, `berauschungRahmen`, `wachverfehlung(Fahrlaessig)` | §§ 22 bis 25 | stimmt |
| `preisgabe(Fahrlaessig)`, `meldung(Fahrlaessig)`, `militaerischerDiebstahl`, `heeresgut` | §§ 26 bis 32 | stimmt |
| `obsorge`, `missbrauchStellung`, `entwuerdigung`, `angriffUntergebener`, `eingabenUnterdrueckung` | §§ 33 bis 37 | stimmt |
| `einsatzRahmen`, `gruppe`, `verwerflich` | § 38 Abs 1 bis 6 | Aufzählungen und Rahmen stimmen |
| `ersatzSatz`, `ersatzfall`, `geldbusse52`, `geldstrafe52`, `kostenbeitrag` | HDG §§ 38, 50, 52, 80 | stimmt |
| `zusatzfolge`, `einsatzpraesenzdienstBeginnt` | §§ 54, 80, 83, 90 Abs 4 | K3-4, sonst stimmt |
| `beschwerdeRechtzeitig`, `einspruchRechtzeitig`, Aufhebungsfristen | §§ 65 bis 67 | stimmt |
| `zuVernichten`, `unterbrechung`, `abschlussFristgerecht` | §§ 5, 8 | stimmt |
| Ausbildung, Drittelgrenzen, Leitung | K-KJHKV §§ 3, 5 bis 8, 12 bis 14, 16 | stimmt |
| Einführungsfristen | K-KJHKV §§ 4, 17 | K2-7, K3-3 |
| Plätze, Fläche, Auslastung, Nachtstunden, Evaluierung | Sbg. KJHWohnfV §§ 4, 6, 7, 10, 20 | stimmt |
| `abgabeRechtzeitig` | § 17 Abs 2 | K2-7 |
| `ergebnis` Salzburg, Tirol | §§ 22, 23, 25; §§ 12, 16 | Bedingungen stimmen; K3-1, K3-6 |
| Gemeinderat, Sitzung | I-StR §§ 10, 11, 20, 20a, 22 | stimmt |
| Organisation | HPK §§ 2, 4, 6, 8 | stimmt; K3-5 |

## Stichprobe behobener Funde

Im Code vorhanden: § 12 im Einsatz als § 14 (`Einsatz.tatsaechlich`); Vorsatz bei §§ 22 und 36; `verzichtetAm` beim Einspruch; Entlassung im Einsatz `nein`; Aufhebung vor Rechtskraft; Selbstauflösung rechnet Enthaltungen getrennt. Der Übergangsfund zu § 17 K-KJHKV ist nur teilweise behoben (K3-3).

## stand/, Fehlerseiten, Werkzeuge

* `stand/`: Indizes vorhanden, `dokumentnummer` ist die geltende, künftige Fassungen unter „bekannt“. Die Gesetzesnummer 20000048 gibt es auch in Steiermark und Wien; die Einträge tragen das Land. Keine neuen Fehlerseiten im PR.
* `stellen.py`: 0 Fehler (nach Nachladen der fehlenden Texte; siehe aber K3-2). `verify/kernlogik.py`: 0 harte Verstöße. `doppelte-saetze.py`: keine Meldung. `hinweise.py`: 2 Hinweise, ohne Belang. `zitate.py --offline`: OK, aber viele Dokumente ohne Text im Zwischenspeicher und daher nicht geprüft.
* `vorpruefung.py`: 6 Hinweise „keine Übersichtsseite“; siehe unten.

## Übersichtsseiten: fehlende Zeilen

1. Beträge: Geldstrafe bei Verletzung der Berufsschulpflicht, Tirol bis 1.000 € (§ 128 Abs 1 LwSchuG 2012).
2. Beträge: dasselbe in Salzburg bis 730 € (§ 128 Abs 1 iVm § 26 Slbg LWSchG 2018).
3. Fristen: Kärnten, Einführung sonstiger Kräfte bis 1. Juli 2027, Lehrgänge bis 1. Juli 2028 (§ 17 Abs 7 K-KJHKV).
4. Aufbewahren: Führungsblatt beim Bundesheer, ein bzw. drei Jahre (§ 8 Abs 2 HDG).
5. Beträge: Kostenbeitrag im Disziplinarverfahren, 10 %, höchstens 500 € (§ 38 Abs 1 HDG).

## Nicht geprüft

* Geschäftsordnung des Innsbrucker Gemeinderats; § 23 (Befangenheit) I-StR.
* Verordnungen nach § 129a Tiroler und § 133b Salzburger Schulgesetz; das Grundsatzgesetz des Bundes.
* Rechtssätze außer VwGH Ra 2024/09/0033 (Wortlaut zur Entlassung bestätigt).
* MilStG §§ 7 bis 9, 12, 14, 17 auf main nur so weit, wie die neuen Module sie brauchen; WG- und HGG-Module nicht gegengelesen.
* Ob das Wehrdienstreformgesetz das MilStG ändert, nur über `stand/` (kein „bekannt“) und § 38 zum 2. Jänner 2027.
