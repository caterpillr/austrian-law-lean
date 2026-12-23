# Review PR #1274, Teil B (Wiener Hundeführschein, Garagengesetz, Hundehaltung, Fall, Fragen)

Zweiter Leser, 23. 12. 2026. Nur gelesen, nichts gebaut, keine Mutation, kein Gate. Normtexte und Entscheidungen aus dem RIS, LGBl. Nr. 25/2026 aus dem Landesgesetzblatt. Zeilennummern im Stand des Branches.

**Ergebnis: K1: 0, K2: 7, K3: 6, K4: 7.** Zahlen und Grenzen der beiden Verordnungen und des Garagengesetzes stimmen mit dem Wortlaut. Die Funde betreffen Fristen am freien Tag, offene Fragen, die der Code entscheidet, und das Übergangsrecht 2026.

## 1. Je Norm

| Norm | Funktion | Normtext (Kern, wörtlich) | Urteil |
|---|---|---|---|
| VO LGBl. 33/2010 § 1 | `Rasse`, `gelistet`, `liste` | „Bullterrier, Staffordshire Bullterrier, American Staffordshire Terrier, Mastino Napoletano, Mastin Espanol, Fila Brasileiro, Mastiff, Bullmastiff, Tosa Inu, Pit Bull Terrier, Rottweiler, Dogo Argentino (Argentinischer Mastiff)“ | stimmt wörtlich, zwölf |
| § 1 VO / § 5a Abs 2 | `nachVerordnung` | „und Kreuzungen dieser Hunde untereinander bzw. mit anderen Hunden“ | stimmt; spätere Generation `offen`; mehrere Generationen nur gelisteter Vorfahren als Lesart ausgewiesen |
| § 5a Abs 10 | `einstufung`, `einstufungGegenlesart` | „gilt der Hund als hundeführscheinpflichtiger Hund, sofern nicht … durch eine fachtierärztliche Begutachtung nachweist“ | stimmt; Lesart „ohne Anhaltspunkte entscheidet die Abstammung“ ausgewiesen; Gegenlesart nicht monoton (K4-1) |
| § 5a Abs 3 | `Hundefuehrschein.pflichtig` (unverändert) | Tierheime, Tierspitäler, Tierpensionen, Diensthunde | Eingabe `ausnahmeAbs3`, stimmt |
| § 5a Abs 5, 6 | `zulassung` (unverändert) | „das 16. Lebensjahr vollendet haben und über die notwendige Verlässlichkeit (Abs. 6) verfügen“ | stimmt; Verlässlichkeit (acht Ziffern) nur Eingabe, ausgewiesen; Abs 7 nicht modelliert |
| § 5a Abs 1, 4 | `beginn`, `halterFristEnde`, `rechtzeitig(W)`, `erforderlichAm` | „innerhalb von drei Monaten nach Aufnahme der Haltung eines Hundes gemäß Abs. 1 positiv absolviert“ | Lesart vertretbar; K2-1, K3-2, K3-3 |
| § 5a Abs 8 | `fensterBeginn`, `imFenster` | „im Zeitraum von 21 bis 24 Monaten – gerechnet ab der erstmaligen positiven Absolvierung –“ | Monatsende richtig geklemmt; freier Tag K2-1 |
| § 5a Abs 8a | `wiederholungBis`, `nachNichtbestehen` | „zweimalige Wiederholung innerhalb von sechs Monaten“, Verwahrer „einmalige Wiederholung innerhalb von drei Monaten“ | Zahlen stimmen; freier Tag K2-1 |
| § 5a Abs 12 Satz 5, 6 | `maulkorbFolgeAm`, `maulkorbFolgeW`, `binnenZweiJahren` | „Wird ein weiteres Mal … binnen 2 Jahren zuwidergehandelt oder … nicht rechtzeitig nachgewiesen“ | K2-2, K2-3 |
| HFVO § 1 | `bestanden`, `praxisZulaessig` | „Um den Praxisteil ablegen zu können, muss der Theorieteil positiv absolviert worden sein.“ | stimmt; K4-4 |
| HFVO § 2 | `theorieBestanden`, `mindestensRichtig` | „zumindest 30 Fragen“; „mindestens 80% der gestellten Fragen richtig“; Katalog „zumindest 150“ | Rechnung stimmt; K2-4 |
| HFVO §§ 5, 6a Z 1 | `modul3Zulaessig` | „mindestens vier Aufgaben gemäß Abs. 4“; „einzelne Situationen mehrfach“; „Begegnung mit sich schnell bewegenden Menschen (zB Joggern und Joggerinnen)“ | stimmt; „verschiedene“ als Lesart ausgewiesen; 14 Situationen vollständig |
| NÖ HHG § 2 Abs 2 / VO 33/2010 | `rasseNoe`, `listen_wien_noe` | acht gegen zwölf Rassen | stimmt (sieben gemeinsam, fünf nur Wien, Bandog nur NÖ) |
| GarG § 50 Abs 1 Z 1, Abs 3, 4 | `regelbedarf`, `Wohnbau` | „für je 100 m² Wohnnutzfläche“; „nur für die volle Verhältniszahl“; „Kleinhäuser mit nur einer Wohneinheit, Kleingartenwohnhäuser und Kleingartenhäuser“ | stimmt; K3-4 |
| § 50a Abs 2 | `zonenUmfang` | „Zone 1: 70 vH Zone 2: 80 vH Zone 3: 100 vH“ | stimmt, Spanne; K2-6 |
| § 50b Abs 1 | `kompensationsDeckel`, `gutschrift` | „um maximal 10 vH“; „Für vier Ladepunkte … über die Verpflichtung gemäß § 6 hinausgehend“; „um fünf Stellplätze“ | stimmt |
| Ausgleichsabgabe §§ 48, 52, 54 | nicht in den neuen Modulen | | `GemeindeAbg` siehe K2-6; K4-6 |
| § 3 Abs 5 | `darlegungPflicht` | „mehr als 1600 m²“ | stimmt |
| § 4 Abs 7 | `baeumePflanzen` | „für jeden fünften Stellplatz ein großkroniger Baum“ | stimmt, Lesart ausgewiesen |
| § 6 Abs 2 | `abstandFensterErfuellt` | „mindestens 2,0 m“ | stimmt |
| § 6 Abs 3a, 3d | `ladepunkteNichtWohn`, `ladepunkteBuero` | „mehr als fünf“; „für jeden fünften“; „je zwei Stellplätze“ | Zahlen stimmen; Übergang K2-5 |
| § 7 Abs 1 | `tuerPruefpflicht` | „mit einer Nutzfläche von mehr als 250 m²“ | stimmt; K4-5 |
| § 8 Abs 1, 2 | `behindertenStellplaetze`, `aufstiegshilfe…` | „mehr als 30“; „jeweils angefangene 50“ | stimmt an 30/31/50/51 |

## 2. Hundeführschein im Einzelnen

- **Welpenfrist.** Die Lesart trägt als ausgewiesene Lesart: Die Klammer in VGW-001/042/9497/2025 steht wörtlich so im Beschluss; der Fall betraf einen 2014 erworbenen Hund und endete, weil ein Aufenthalt über etwa eine Woche in Wien nicht erweislich war. Die Bemerkung zum sechsten Lebensmonat ist nicht tragend, die zur Erforderlichkeit erst nach Fristablauf schon. Es fehlen eine dritte Lesart (K3-2) und der Beginn bei Zuzug (K3-3).
- **VfGH G60/10** (Volltext): Anträge zu § 5a Abs 1 und 2 und zu „American Staffordshire Terrier“ abgewiesen, Rest zurückgewiesen; 2.1.3 bis 2.1.5 tragen die Bestimmtheit. Zu Kreuzungen oder Abs 10 nichts entschieden. Darstellung richtig.
- **VGW 11933/2021, 4420/2018, 1418/2021:** Zitate und Sachverhalte stimmen; 4420/2018 erging zur alten Fassung des Abs 2 und 12.

## 3. Garagengesetz: Rundung und Widerspruch

Der Text von § 50a enthält keine Rundungsregel; § 50 Abs 3 nennt nur „Abs. 1 und 2“. Stichproben in den Entscheidungstexten (LVwG, VwGH: „Stellplatzverpflichtung UND Zone UND abgerundet“, „… UND aufgerundet“, „… UND abgerundet“, „… UND 50a“, „Stellplatzregulativ UND Rundung“) ergaben nichts zum Wiener Zonensatz. **Materialien nicht gelesen.** Module in `WrBO` zu Stellplätzen wurden nicht gefunden; der Widerspruch besteht zu `GemeindeAbg` (K2-6).

## 4. Fassungen

- Tierhaltegesetz § 5a: LGBl. 6/2024, seit 8. 2. 2024. VO 33/2010: seit 1. 7. 2010 (RIS), nach § 15 Abs 8 VO des Magistrats.
- HFVO §§ 2 und 6: seit 23. 6. 2023; §§ 1, 5, 6a: seit 1. 7. 2010.
- GarG §§ 4, 50, 50a, 50b: LGBl. 37/2023, seit 14. 12. 2023. §§ 2, 3, 6: LGBl. 25/2026, seit 15. 7. 2026. § 7: seit 1. 1. 2014 (RIS). § 8: LGBl. 61/2020, seit 14. 10. 2020.

## A. Übergangsrecht

- LGBl. 37/2023 Art. V Abs 1: „Für alle zur Zeit des Inkrafttretens dieses Gesetzes anhängigen Verfahren gelten die bisherigen Bestimmungen.“ (im Volltext von VGW-111/107/11567/2024 wiedergegeben); Abs 6: bestehende Stellplatzregulative unberührt.
- LGBl. 25/2026 Art. IV: „Dieses Gesetz tritt mit dem seiner Kundmachung folgenden Tag in Kraft.“ Art. V: „Für alle zur Zeit des Inkrafttretens dieses Gesetzes anhängigen Verfahren gelten die bisherigen Bestimmungen.“ (K2-5)
- GarG § 62 Abs 1 bis 5 betreffen den Übergang zum Stammgesetz; richtig wiedergegeben.
- Für frühere Sachverhalte geben alle Module das heutige Ergebnis ohne Ausgang „vor Geltung“ (K3-1).

## Befunde K2

**K2-1 `WrTHG/HundefuehrscheinFristen.lean:143, 164, 293, 370`: Fristen mit Handlung am freien Tag als `false` statt offen.**
§ 5a Abs 8 und 8a („im Zeitraum von 21 bis 24 Monaten“, „innerhalb von sechs Monaten“). `imFenster` und `wiederholungBis` haben keine `…W`-Sicht. Gegenbeispiel: erste Prüfung 4. 6. 2026, Fenster endet Sonntag 4. 6. 2028, `imFenster ⟨2026,6,4⟩ 21 ⟨2028,6,5⟩ = false`. `rechtzeitig` sagt `false` und `erforderlichAm` `true` an Tagen, an denen `rechtzeitigW` `offen` sagt (Montag 16. 11. 2026); beide `Bool` heißen nicht `…Festgestellt`. AGENTS.md: hängt am Ende eine Handlung, bleibt es offen.
Vorschlag: `imFensterW` und `wiederholungW` über `rechtzeitigW`; `rechtzeitig`/`erforderlichAm` als rechnerische Sicht benennen oder dreiwertig; Grenzfall Sonntag als Beispiel.

**K2-2 `HundefuehrscheinFristen.lean:411`: `maulkorbFolgeW` gibt `none`, obwohl die Wiederholung feststeht.**
„Wird ein weiteres Mal … zuwidergehandelt **oder** werden die sechs Trainingsstunden nicht rechtzeitig nachgewiesen, ist der Hundeführschein … zu wiederholen.“ Gegenbeispiel: erster Verstoß 14. 3. 2026, zweiter 1. 4. 2026, kein Nachweis, Stichtag 15. 6. 2026: Ergebnis `none`, richtig `fuehrscheinWiederholen`. Ebenso `none`, wenn der Nachweis nach dem Stichtag im offenen Fenster liegt (dann steht am Stichtag die Antwort schon fest).
Vorschlag: zuerst den weiteren Verstoß prüfen, dann die offene Nachweisfrist; `nachweis` nach dem Stichtag nicht heranziehen.

**K2-3 `HundefuehrscheinFristen.lean:389, 445`: zweiter Verstoß am selben Tag zählt nie.**
„Wird ein weiteres Mal … binnen 2 Jahren zuwidergehandelt“. Der Text verlangt keinen anderen Kalendertag; `Datum.lt erster zweiter` entscheidet das, und `zweiter_verstoss_grenze` beweist es. Zwei getrennte Verstöße am Vormittag und Nachmittag ergeben `sechsTrainingsstunden`.
Vorschlag: gleicher Tag als Eingabe (weiteres Mal ja/nein) oder `offen`.

**K2-4 `WrTHG/Pruefung.lean:82`: unzulässige Prüfung gilt als bestanden.**
§ 2 Abs 1: „zumindest 30 Fragen“. `theorieBestanden 10 8 = true`, `theorieBestanden 0 0 = true`, ebenso `richtig > gestellt`. Die Befunde sagen „Für jede Zahl gestellter Fragen“.
Vorschlag: dreiwertiges Ergebnis (bestanden, nicht bestanden, Prüfung oder Eingabe unzulässig) oder `fragenzahlZulaessig` und `richtig ≤ gestellt` einbauen.

**K2-5 `WrGarG/Ausstattung.lean:23`, `Fragen/Garagen.lean:9–11, 52`: Übergang 2026 fehlt.**
LGBl. 25/2026 Art. V (oben). Der Kopf der Fragen schließt nur die 2023 anhängigen Verfahren aus. Bis 14. 7. 2026 galt § 6 Abs 3a: „über mehr als zehn Stellplätze … für jeden zehnten“, ohne Büroregel: Ein am 15. 7. 2026 anhängiges Büroprojekt mit sechs Stellplätzen braucht null Ladepunkte, die Frage antwortet „Ja“ (drei). Die interne Zweitprüfung (Punkt 3.2) hatte das als „Übergang nicht gelesen“ benannt.
Vorschlag: Art. V wörtlich in Modulkopf und Fragenkopf; „für Verfahren, die am 15. 7. 2026 anhängig waren, gilt das Modell nicht“.

**K2-6 `GemeindeAbg/Ausgleichsabgaben.lean:80, 156–158` gegen `WrGarG/Stellplatzverpflichtung.lean:114`: zwei Antworten auf dieselbe Frage.**
Neu: Rundung offen. Alt (veröffentlicht): 450 m² in Zone 1 ergeben 2 Stellplätze („2,8 abgerundet“), darauf rechnet die Ausgleichsabgabe; § 50b fehlt dort. Das neue Modul sagt für dieselben Daten 2 bis 3. `unten_eq_wienStellplaetze` hält den Unterschied fest, löst ihn nicht; der alte Docstring spricht von „Lesart“, gibt aber eine Zahl.
Vorschlag: `wienStellplaetze` mitziehen (Spanne oder `none` bei Bruchteil) samt Zeile in `CORRECTIONS.md`, oder im Docstring dort und in `site/befunde.md` auf die offene Rundung hinweisen und ein Issue anlegen.

**K2-7 `WrTHG/Hundefuehrschein.lean:112` gegen `HundefuehrscheinFristen.lean:137`: Widerspruch beim Welpen.**
`halterFristEingehalten` rechnet drei Monate ab Aufnahme ohne Alter (die Gegenlesart) und sagt „verfehlt“, wo das neue Modul „rechtzeitig“ sagt. Der Kopf verweist auf das neue Modul, ohne den Unterschied zu nennen.
Vorschlag: Docstring ergänzen („gilt nur für Hunde, die bei der Aufnahme mindestens sechs Monate alt sind“).

## Befunde K3

**K3-1 Geltungsbeginn je Modul.** `Pflichthunde.lean:7`, `Pruefung.lean:6`, `Stellplatzverpflichtung.lean:77` nennen keinen; `Ausstattung.lean:23` nur für § 6; `HundefuehrscheinFristen.lean:112` erklärt nur, dass auch frühere Tage nach heutigem Recht gerechnet werden. Bis 2. 3. 2018 gab es z. B. nur „eine einmalige Wiederholung innerhalb von drei Monaten“ (`LWI40010416` Abs 8), `wiederholungBis true` sagt sechs. Vorschlag: Daten aus Abschnitt 4 in die Köpfe, möglichst Ausgang „vor Geltung“.

**K3-2 `HundefuehrscheinFristen.lean:134–139`, `Fragen/Hunde.lean:68`: dritte Lesart fehlt.** „innerhalb von drei Monaten nach Aufnahme“ kann auch heißen: drei Monate ab Aufnahme, frühestens aber mit dem sechsten Lebensmonat (Ende = das spätere der beiden, hier 1. 9. 2026), denn erst dann gilt Abs 1. Danach wäre die Prüfung am 1. 12. 2026, die die Frage als rechtzeitig nennt, verspätet. Vorschlag: Lesart nennen und zwischen 1. 9. und 1. 12. `offen` geben, oder wenigstens in Spannung und Antwort erwähnen.

**K3-3 `HundefuehrscheinFristen.lean:134`: Zuzug.** VGW 9497/2025 knüpft an „Beginn der Haltung dieses … Hundes in Wien“. `aufnahme` ist nirgends so erklärt: Wer 2014 im Ausland aufnimmt und heute zuzieht, ist nach der naheliegenden Eingabe sofort säumig. Vorschlag: Annahme im Kopf und im Docstring.

**K3-4 `Stellplatzverpflichtung.lean:137`: Zu- und Umbau nicht abgefangen.** § 50 Abs 1 Z 1 Satz 2 rechnet dort anders (Gegenüberstellung). Die Struktur hat keine Eingabe „Neubau“; ein Dachausbau wird still wie ein Neubau gerechnet. Die Gegenüberstellung steht nur unter „Nicht modelliert“. Vorschlag: Eingabe und Ausgang „nicht modelliert“, mindestens in den Docstring von `Wohnbau.bedarf` (ebenso: kein Stellplatzregulativ).

**K3-5 Unmögliche Eingaben bei Daten.** `halterFristEnde` mit Aufnahme vor der Geburt, `maulkorbFolgeAm` mit Stichtag vor dem ersten Verstoß (Ergebnis `sechsTrainingsstunden`) oder zweitem vor erstem, ungültige Daten: nichts wird abgefangen.

**K3-6 `WrTHG/Pruefung.lean`: fehlende Grenzfälle.** Kein Satz zu weniger als 30 Fragen und `richtig > gestellt` (siehe K2-4); in den Fristen kein Grenzfall Sonntag für Fenster und Abs 8a (siehe K2-1).

## Befunde K4

1. `Pflichthunde.lean:343` `einstufungGegenlesart` ist nicht monoton: Abstammung `ja`, Anhaltspunkte `offen` gibt `ja`, nach Entscheidung auf `nein` wird daraus `offen`. Vorschlag: bei offenen Anhaltspunkten `offen`.
2. `Fragen/Kleingarten.lean:60` „ist nicht entschieden (Issue #1059)“: belegt ist nur „keine Entscheidung gefunden“; Issue-Nummer im veröffentlichten Antworttext streichen.
3. `Pruefung.lean:133` `bestanden_gdw` gibt es auch in `IntG/Vereinbarung.lean:382` (AGENTS.md: Satznamen projektweit eindeutig).
4. `Pruefung.lean:126` `praxisZulaessig` ist die Identität; `praxis_nur_nach_theorie` sagt nichts über § 1 Abs 1.
5. `Ausstattung.lean:110` `tuerPruefpflicht` liest nur die Fläche; Name oder Eingabe „kraftbetrieben“.
6. `Fragen/Garagen.lean:20–21`: „Erfüllt werden kann sie auch durch die Ausgleichsabgabe (§ 48 Abs 1)“ klingt nach freier Wahl; § 52 Abs 2: „ist insoweit zu erfüllen, als dies auf dem Bauplatz oder Baulos … möglich“. Auch „Ja, mindestens zwei“ gilt nur ohne Stellplatzregulativ (steht im Kopf).
7. `tools/zitate.py` (mit Netz) findet `Stellplatzverpflichtung.lean:78` (Art. V Abs 1) nicht, weil der Satz nur im LGBl. steht; Fundstelle LGBl. nennen und als nicht konsolidiert kennzeichnen.

## B, C, D

- Umkehrschlüsse: außer K2-1, K2-3 keine gefunden. Eine Strafbarkeit ohne Verschulden oder Strafnorm wird in den neuen Teilen nicht behauptet; veränderliche Beträge geben sie nicht als heutigen Wert aus.
- Entscheidungen: VGW-111/026/21900/2014 und 111/107/11567/2024 stimmen mit dem Volltext überein. „Nichts gefunden“ stichprobenweise bestätigt (VwGH „Hundeführschein“: 1 Treffer in den Texten, Ra 2026/02/0125; LVwG „Hundeführschein UND Welpe“ und „… UND Sonntag“: je 1, erster betrifft ein Tierhalteverbot; Bäume, Ladepunkte im Garagengesetz: 0). Die Suchen bei §§ 3 bis 8 GarG sind laut Kopf unvollständig und so ausgewiesen.
- Gesetzesseiten: für Tierhaltegesetz, beide Verordnungen und GarG vorhanden, neue Einträge stimmen mit den Dokumentnummern. `CORRECTIONS.md`: in diesem Teil kein geändertes veröffentlichtes Ergebnis (mit K2-6 käme eines dazu). Keine lokalen Pfade oder Namen von Privatpersonen im Diff gefunden.

## E. Werkzeuge

- `stellen.py --streng`: 0 Fehler, 0 Warnungen. `hinweise.py`: 0 Fehler (ein Umkehrschluss-Hinweis zu `wiederholung_zaehlt_nicht`, als Lesart ausgewiesen).
- `zitate.py --offline` (geänderte Dateien): 3 nicht gefunden in `Pruefungen/Rechnung.lean` und `UStG/Vorsteuer.lean` (nicht mein Teil); mit Netz für meine Dateien 1 (K4-7).
- `zitate_gate.py`: grün (146 Dateien ohne Text offline übersprungen). `check_sources.sh --ohne-tests`: grün. `kernlogik.py`: 0 harte Verstöße, 2 alte Warnungen.

## Nicht geprüft

Lean-Beweise (kein Build); UStG, PartG, Energieabgaben, `WKlG/Verfahren` (nur die Frage zum Samstag gelesen, nicht § 8); Materialien; Anlage 1 GarG; die nicht gesehenen Treffer der Judikaturabfragen; Ra 2026/02/0125 und Ra 2022/02/0223 nicht nachgelesen; Bau der Webseite; `reviews/` nur stichprobenweise; `stand/`-Hashes nicht neu berechnet.
