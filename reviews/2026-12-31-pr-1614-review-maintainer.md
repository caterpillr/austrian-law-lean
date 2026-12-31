# Review PR #1614

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut, keine Mutation, kein Gate.

| Klasse | Zahl |
|---|---|
| K1 (falsches Rechtsergebnis) | 1 |
| K2 (unehrlicher Typ, fehlende Voraussetzung) | 3 |
| K3 (fehlende Prüfung, Lücke) | 5 |
| K4 (Text) | 5 |

**Vor dem Merge beheben:** 1 (K1), 2 bis 4 (K2), 5 und 6 (K3, Fristen) sowie 10 (K4, unrichtige Aussage zum Günstigkeitsvergleich).

## K1

**1. NÖ Wohnbeihilfenverordnung 1990 erscheint als allgemeine NÖ Wohnbeihilfe.**
`Fragen/Sozialunterstuetzung2Rest.lean:42, 50, 59`; Kopf von `NOeWBV1990/Wohnbeihilfe.lean`; Punkt in `site/beitraege/befunde/APneu.md`.
§ 1 Abs 1 (`LNO40007477`): „Die Wohnbeihilfe wird auf Antrag jenen Personen bewilligt, die in Förderungsobjekten nach § 44 Abs. 3 NÖ WFG wohnen.“
Das dort gemeinte NÖ WFG (LGBl. 8304) ist außer Kraft: § 20 NÖ WFG 2005 (`LNO40007463`): „Soweit sich aus § 19 nichts Anderes ergibt, tritt das NÖ Wohnungsförderungsgesetz, LGBl. 8304–10, mit dem Inkrafttreten dieses Gesetzes außer Kraft.“ (1. Juni 2005). Die Verordnung kann also nur Altförderungen betreffen.
Folge: „Ich wohne in Niederösterreich allein und habe 600 Euro … Antwort: 29,98 Euro“ trifft für die meisten Fragenden nicht zu. Dasselbe gilt für die Fragen zu Jungfamilie und 20-Euro-Grenze.
Vorschlag: In jeder der drei Fragen „in einer noch nach dem alten NÖ Wohnungsförderungsgesetz geförderten Wohnung“ nennen oder die Fragen streichen. Kopf: Geltungsbereich samt § 19 und § 20 NÖ WFG 2005, § 1 Abs 1 als Eingabe oder ausgewiesene Annahme. Befundpunkt entsprechend ändern. (Ob für Altfälle noch neue Jahresanträge möglich sind, habe ich nicht abschließend geprüft.)

## K2

**2. Kautionshaftung Salzburg: `ja` ohne die Subsidiarität.** `SbgSUVSB/Sonderbedarfe.lean:180`; Frage `Sozialunterstuetzung2Rest.lean:17`.
§ 1 Abs 2 Satz 1: „Eine Leistungsgewährung kommt nicht in Betracht, soweit der Sonderbedarf durch die Hilfen für den Lebensunterhalt oder den Wohnbedarf, eigenes Einkommen oder Vermögen der Hilfe suchenden Person oder Leistungen Dritter gedeckt werden kann.“
Die Funktion hat dafür keine Eingabe. Die Vermögensschonung des Satzes 2 gilt nur für §§ 3 und 4, nicht für die Kaution. Wer die Kaution selbst zahlen kann, erhält trotzdem `ja` und die Antwort „Ja“.
Vorschlag: Wertung `nichtAnderweitigDeckbar` in das `und`, in der Frage nennen.

**3. Globalbewilligung: `ja` trotz „kann“.** `KrMatG/Bewilligung.lean:132`.
§ 3 Abs 5: „kann Inhabern einer Gewerbeberechtigung … auf Antrag eine Bewilligung … erteilt werden“. Bei `abs1 = ja` liefert die Funktion `ja`; nur der Docstring sagt, dass damit bloß die Möglichkeit gemeint ist.
Vorschlag: bei nicht ausgeschlossenem Antrag höchstens `offen`, oder Funktion und Ergebnis als „möglich“ benennen.

**4. Oö. Abhilfepflicht: `ja` ohne Berichtspflicht und ohne Entgeltunterschied.** `OoeGlBG/Entgelttransparenz.lean:96`.
§ 8c Abs 4 Schlussteil: „Sind geschlechtsspezifische Entgeltunterschiede nicht durch objektive, geschlechtsneutrale Kriterien gerechtfertigt, so hat die Dienstgeberin bzw. der Dienstgeber … Abhilfe zu schaffen.“
`abhilfePflicht` ist nur die Verneinung von `gerechtfertigt`: Auch bei 40 Bediensteten und ohne Unterschied kommt `ja`.
Vorschlag: Bedienstetenzahl (ab 100) und Vorliegen eines Unterschieds als Eingaben.

## K3

**5. Fristenseite: die kürzesten Fristen und mehrere Alltagsfristen fehlen.** `site/beitraege/fristen/GlBGLaender2.md`, `NOeLWO.md`; für Salzburg fehlt ein Beitrag. Höchstens fünf Zeilen, für Burgenland/Kärnten/Tirol gibt es die Gegenstücke schon:
1. Anfechtung der Kündigung wegen Diskriminierung, 14 Tage ab Zugang, bei Gericht (§ 19 Abs 1 Oö. GlBG, § 20 Abs 1 Z 2 Sbg. GlBG, § 27 Abs 4 StLGBG); provisorische Beamte 14 Tage bei der Dienstbehörde.
2. Briefwahl NÖ Kammerwahl: Einlangen bis Wahltag 6:30 Uhr bei der Gemeinde, bis Wahlschluss beim eigenen Sprengel (§ 56 Abs 2).
3. Sbg. Geburtsleistung: nur im Entbindungsmonat und im folgenden (§ 3 Verordnung).
4. Sbg. Schulmittel: 1. Juli bis 31. Oktober (§ 4 Abs 2).
5. Antrag an die Gleichbehandlungskommission: OÖ drei Monate, Salzburg und Steiermark sechs Monate (§ 24 Abs 4, § 36 Abs 4, § 40 Abs 6).

**6. Oö. Gerichtsfrist nach der Aufforderung fehlt.** `OoeGlBG/Fristen.lean`; Zeile Oberösterreich auf der Fristenseite.
§ 19 Abs 1 Satz 3: „Kommt der Bewerberin … binnen drei Monaten nach Einlangen dieser Aufforderung … eine Äußerung … nicht zu oder wird innerhalb dieser Frist der Anspruch … abgelehnt, so kann der Anspruch binnen weiterer drei Monate gerichtlich geltend gemacht werden.“
Nicht gerechnet („Beginn nicht ausdrücklich“), und die Zeile endet beim Schreiben an den Dienstgeber. Wer danach nicht klagt, verliert den Anspruch.
Vorschlag: rechnen (Beginn: Ablehnung oder Ablauf der drei Monate, Lesart benennen) und in der Zeile „danach weitere 3 Monate für die Klage“ ergänzen. Außerdem nennt die Zeile die Beendigung (§ 17 Z 2) nicht.

**7. Burgenland: Gemeindeweg doppelt gerechnet.** `BgldVolksbegehrensG/Verfahren.lean:113` rechnet 10 einstimmige oder 18 übereinstimmende Gemeinden neu; `Landesverfassung/Volksrechte` hat dieselben Zahlen (`.gemeinden 10 true`, `.gemeinden 18 false`). Vorschlag: daraus definieren oder Gleichheitssatz.

**8. Scheinfeld `dienstleistung`.** `SanktG/Strafbarkeit.lean:103`: wirkt in `Verstoss16.rahmen` nicht. Vorschlag: streichen oder einen Unerheblichkeitssatz ergänzen.

**9. Frage zu Anti-Personen-Minen stützt nur die halbe Antwort.** `Fragen/SanktionenKriegsmaterial.lean:28`. Der Satz beweist nur `befreitNach2a = false`. Die Aussage zu § 3 Abs 6 KMG ist laut Modulkopf nicht modelliert. Für Laien fehlt der entscheidende Punkt, das Verbot nach dem Bundesgesetz über das Verbot von Anti-Personen-Minen (nicht nachgelesen). Vorschlag: Frage streichen oder auf die Ausnahme beschränken.

## K4

**10. Frage zur Tat vom 20. Dezember 2026.** `Fragen/SanktionenKriegsmaterial.lean:50`. „nur anzuwenden, wenn es für den Täter günstiger ist“ ist falsch gewendet: § 61 StGB wendet neues Recht auf frühere Taten an, wenn das alte nicht günstiger war, und § 1 StGB verlangt, dass die Tat schon damals strafbar war. Außerdem fehlt das Wichtigste: § 16 in der früheren Fassung (`NOR40268351`) bedrohte Transaktionen entgegen EU-Sanktionen über 100 000 Euro schon mit Strafe. Ohne diesen Hinweis klingt „offen“ wie eine halbe Entwarnung.

**11. Frage zur Geldstrafe über 150 000 Euro** (`…:57`): Der erste Satz ist kaum lesbar, „wenn die Person eine Führungsstellung hat“ bezieht sich grammatisch auf die juristische Person. Gemeint: eine Führungsperson hat verletzt oder durch fehlende Kontrolle ermöglicht. Auf höchstens fünf kurze Sätze aufteilen.

**12. NÖ-Jungfamilien-Frage** (`Sozialunterstuetzung2Rest.lean:50`): „diese Einstufung ist Eingabe“ spricht über das Modell; die Definition steht zweimal. Kopf von `Fragen/VolksrechteLaender2.lean`: Der Satz zu noch nicht formalisierten Gesetzen gehört nicht auf die Fragenseite.

**13. „…“ für Gesetzestitel.** `zitate.py --offline` findet 4 Zitate nicht: die drei Titel der Volksrechte-Gesetze in „…“ (dafür ‚…‘) und in `NOeLWO/Stimmabgabe.lean` das Zitat zu „€ 360,--“ (Schreibung gegen den RIS-Text prüfen).

**14. Fragen mit wenig Alltagsnutzen.** Streichen: OÖ Ausschreibung der Antidiskriminierungsstelle (Behördenfrist), Salzburger COVID-Frist 2020 (abgelaufen), KMG-Aufbewahrung 2032. Beim SFBG treffen alle fünf nur öffentliche Auftraggeber; es reicht eine (Busse und emissionsfreie Busse), die zwei Jänner-2029-Fragen und die Höchstgrenze sollten weg.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
|---|---|---|
| `Verstoss16.rahmen`, `Verstoss16a.rahmen`, `Meldung16b.rahmen`, `Kriegsmaterial16e.rahmen`, `GrobFahrlaessig.rahmen`, `mitHumanitaer` | §§ 16 bis 16b, 16e, 16g, 16h SanktG | stimmt (≥ 100 000; Subsidiarität bei § 16a Abs 2 als Lesart); Befund 8 |
| `Verstoss.obergrenze`, `verfolgungEnde`, `strafbarkeitEnde` | §§ 17, 18 SanktG | stimmt |
| `befreitNach2a`, `befreitNach5Abs3`, `aufbewahrungBis` | §§ 4, 5 KMG | stimmt |
| `globalbewilligung` | § 3 Abs 5 KMG | Befund 3 |
| `Tat.rahmen`, `VwTat.rahmen` | §§ 7, 8 KMG | stimmt, offene Fälle ehrlich |
| `OoeGlBG.Fristen.endeVon`, `rechtzeitigMitHemmung` | §§ 19, 24 Oö. GlBG | stimmt; Befund 6 |
| `mindestBelaestigungAb`, `mindestDiskriminierungAb`, `berichtFuer`, `bewertungPflicht` | §§ 18, 8c | stimmt |
| `abhilfePflicht` | § 8c Abs 4 | Befund 4 |
| Sbg Fristen, `fristEndeCovid`, `bewerbungsersatz`, `entgeltEntschaedigung`, `aufstiegErsatz` | §§ 12, 13, 16, 19, 20, 36, 55 Sbg. GlBG | stimmt |
| Stmk Fristen, `endeNachHemmung`, Ersatzbeträge | §§ 17, 21, 25, 27, 40 StLGBG | stimmt (Lauf des Fristrests als Lesart genannt) |
| `anmietungsobergrenze` (Zeilen 1 bis 8 verglichen), `geburtAntragFrist`, `schulmittelAntragszeit`, Hausrat | §§ 3 bis 7 Sbg. Verordnung | stimmt |
| `haftungUebernehmbar` | § 5 Abs 4 mit § 1 Abs 2 | Befund 2 |
| `tabellenFeld` (Stichprobe), `zumutbar`, `beihilfe`, `bewilligt`, `aenderungWirksam` | §§ 1, 3, 5, Anlage 1 NÖ WBV | stimmt; Rundung offen gelassen; Befund 1 |
| `antragZulaessig`, `rechtzeitigEingelangt`, `nichtig`, `duplikatZulaessig`, `sprengelNichtZuKlein`, `wahlzeitZulaessig` | §§ 37, 42, 44, 56 NÖ LWO | stimmt |
| `berichtigungRechtzeitig`, `beschwerdeRechtzeitig`, `gewaehlt`, `zaehlen`, Unterschriftenzahl | §§ 20, 24, 28, 58 bis 60 NÖ LWO | stimmt |
| Bgld Begehren/Befragung | §§ 1, 3, 4, 7 Begehren; §§ 1, 8, 10 Befragung; § 88 LTWO | stimmt; Befund 7 |
| Slbg Befragung, Quoren, Unterstützung, Einspruch | §§ 3, 7, 17, 19 | stimmt (keine Verschiebung, § 19) |
| `hoechstgrenze`, Geldbuße, Mindestanteile (Zahlen) | §§ 5, 8, 9 SFBG | stimmt |

## Stichprobe „behobene“ Funde

Im Code vorhanden: (1) SanktG/KMG: `verfolgungEnde` ohne Hemmung. (2) keine Subsidiaritätsklausel mehr bei §§ 16e, 16h. (3) Zollfall § 7 Abs 3 als Tatsache. (4) Slbg-Quoren verlangen mehr als null Unterschriften. (5) strikt „vor dem Tag der Einbringung“. (6) SFBG: eigener Ausgang ohne Verstoß.

## Werkzeuge und stand/

* `stellen.py`: 0 Fehler (nach Nachladen der Texte), `--streng` für die PR-Dateien 119/119 Absätze, 0 Warnungen. `hinweise.py`: 0. `kernlogik.py`: 0 harte Verstöße. `test_ris.py`: OK.
* `zitate.py --offline`: 4 nicht gefunden (Befund 13); 18 Dokumente ohne Text, diese Dateien nicht geprüft.
* `vorpruefung.py`: 10 Hinweise (Übersichtsseiten, siehe Befund 5; COVID-Hinweis bei Stmk unbeachtlich, Fassung ab 2023).
* Gesetzesnummer 20001159 ist doppelt vergeben (Oö. GlBG und Bgld. WbfbtG); die Paragrafennummern in `stand/` überschneiden sich nicht. Keine `site/fehler`-Seiten im PR.

## Nicht geprüft

Mutation, Build, Seitenbau. Rechtsprechung (die Dateiköpfe zu SanktG, KMG und die VwGH-Zitate) nicht nachgeschlagen. Kriegsmaterialverordnung, AußWG 2011, RL (EU) 2024/1226, Anti-Personen-Minen-Gesetz nicht gelesen. NÖ LWO §§ 16 bis 19, 21, 22, 29, 31 bis 36, 84 nur stichprobenweise oder über den Modultext; §§ 5 bis 7 SFBG nur Zahlen und Zeiträume; Oö. §§ 11 bis 13, 16, 17 nicht auf Beträge gelesen; Oö. Antidiskriminierungs-Verfahrensverordnung nicht verglichen. Sbg. Richtsätze 2027 (LGBl. 124/2026) nicht nachgeschlagen; sie sind im Modell Eingabe.
