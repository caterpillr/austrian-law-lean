# Review PR #1273, Teil B: Bergführer (Vbg, Sbg, Ktn) und Rettungsdienst (NÖ, Ktn, Stmk)

Zweiter Leser. Geprüft gegen den Wortlaut im RIS (Fassung 23. 12. 2026, ältere Fassungen mit Datumsangabe). Kein Build.
Pfade relativ zu `AustrianLawLean/`, wenn nicht anders angegeben.

**Ergebnis:** K1: 2 · K2: 3 · K3: 4 · K4: 6. Die K1- und K2-Befunde sollten vor dem Merge behoben werden.

## K1 (falsches Rechtsergebnis)

### K1.1 Kärnten: Es gibt einen Anspruch auf die Genehmigung
`KtnBSFG/Bergfuehrer.lean:44-45` (Befund), `:114` (Docstring „kein Anspruch“).
Das Modul sagt: „eine Pflicht zur Erteilung folgt daraus nicht“.
§ 8 Abs 3 K-BSFG (LKT12004809): „Erfüllt der Bewerber die persönlichen Voraussetzungen, hat die Bezirksverwaltungsbehörde die
Genehmigung zu erteilen.“
§ 8 wurde nicht gelesen. Die interne Vorrunde hat die Funktion deshalb ausdrücklich auf „kein Anspruch“ umgestellt.
**Vorschlag:** § 8 Abs 3 zitieren, in `stand/Ktn-KBSFG-10000263.json` aufnehmen, Befund und Docstring auf Anspruch umstellen.
Für Salzburg trägt die Aussage („§ 13 Abs 1 nennt keine Pflicht“); § 14 Abs 3 S.BFG steht richtig unter „Nicht modelliert“.

### K1.2 Vorarlberg: Zehnjahressperre auch für Zeiten, in denen es sie nicht gab
`VbgBergfG/Bergfuehrer.lean:110-129`; `Fragen/Bergfuehrer.lean:17-22`.
§ 4 Abs 4 (Widerruf, zehn Jahre) steht in der Fassung `LVB40039721` (LGBl 5/2020). Die Fassung zum 31. 12. 2019 (`LVB40011818`)
kennt die Regel nicht; dort ist Abs 4 das ärztliche Zeugnis. Zum 1. 3. 2020 gilt die neue Fassung.
`pruefung` ist frei wählbar: Widerruf 1. 1. 2015, Prüfung 1. 6. 2019 ergibt `nein`, obwohl das Gesetz damals keine solche Sperre hatte.
Die Frage zum 15. 6. 2018 begründet ihr `ja` mit „§ 4 Abs 3 und 4“; Abs 4 gab es an diesem Tag mit diesem Inhalt nicht.
**Vorschlag:** Geltungsbeginn (§ 48 Abs 1: Monatserster nach Kundmachung; Tag aus dem LGBl nehmen) als Konstante, davor `offen`
oder nicht erfasst. Frage 1 auf ein Datum danach legen.

## K2 (unehrlicher Typ, Umkehrschluss, Widerspruch)

### K2.1 K-RDG: falsche Aussage zum Rettungsbeitrag
`KtnRDG/Rettungsdienst.lean:86-88`: „dass der Rettungsbeitrag seit 1. Jänner 2020 für nach diesem Zeitpunkt entstehende
Kostenanteile gilt (Art XIII Abs 1 LGBl. Nr. 74/2019)“.
Art XIII ist die Inkrafttretensbestimmung eines Sammelgesetzes (K-ChG, K-GBG, K-KJHG, K-MSG, Verkehrsverbund u. a.):
„tritt … am 1. Jänner 2020 in Kraft und es ist für nach diesem Zeitpunkt entstehende neu zu leistende Kostenanteile anzuwenden.“
Vom Rettungsbeitrag steht dort nichts. Einen Rettungsbeitrag gab es lange davor (§ 9 zum 30. 6. 2019: 0,68 und 6,84 Euro).
**Vorschlag:** Satz streichen. Falls die Kostenanteile nach § 9a gemeint sind, erst am LGBl 74/2019 prüfen.

### K2.2 K-BSFG: § 5 Abs 3 wirkt im Modell auch vor seiner Einführung
`KtnBSFG/Bergfuehrer.lean:35-41, 103-112`; `Fragen/Bergfuehrer.lean:68-74`.
Die Ausnahme für die beschränkte Auskunft steht in § 5 Abs 3 erst seit 2022: Zum 1. 1. 2022 (`LKT40009194`) enthält Abs 3 nur die
Strafregisterbescheinigung, zum 1. 9. 2022 (`LKT40016769`) die neue Regel. Davor gibt es keine zwei Lesarten: Abs 2 ergibt `nein`.
Das Modell sagt zeitlos `offen`. Der Kopf sagt „Fassungsgeschichte nicht geprüft“; die Prüfung stützt „jüngere Regel“.
**Vorschlag:** Geltung ab der Fassung 2022 (LGBl 69/2022 nach der Fundstellenliste, Tag nachsehen) im Kopf und als Eingabe oder
Einschränkung; die Fassungsgeschichte nennen.

### K2.3 Steiermark: Fristende „offen“ im Kopf, `ja` im Code
`StmkRDG/Rettungsdienst.lean:81-83, 101-109`.
Kopf: „Das Modell zählt in ganzen Monaten; die Verschiebung ist offen.“ `genehmigungFiktiv 6 false .ja = .ja` rechnet aber ohne
Verschiebung. Beispiel: Vorlage 31. 8. 2025, rechnerisches Ende 28. 2. 2026 (Samstag). Nach § 33 Abs 2 AVG wäre eine Versagung noch
am 2. 3. 2026 rechtzeitig; wer am 1. 3. „6 Monate abgelaufen“ eingibt, erhält die Fiktion. AGENTS.md verlangt bei offener
Verschiebung beide Enden und dazwischen offen; Fristen werden über `Grundlagen/Fristende.lean` gerechnet.
**Vorschlag:** Vorlagetag und Prüfungstag als Eingabe, Ende über `Fristende` (AVG/Art 5), zwischen den Enden `offen`.

## K3 (fehlende Prüfung)

### K3.1 Kein Geltungsbeginn in Salzburg, NÖ, Kärnten (K-RDG) und Steiermark
Die Module antworten für jeden Zeitpunkt, ohne „ab wann“ zu nennen (Vorarlberg und K-BSFG: K1.2, K2.2).
* S.BFG: § 32 Abs 1 „Dieses Gesetz tritt mit 1. April 2011 in Kraft.“; § 33 Abs 4 ändert § 13 Abs 1 und 5 (LGBl 35/2017). Der Kopf
  führt § 33 als „nicht gelesen“.
* NÖ RDG: § 14 Abs 1: 1. 1. 2017; Abs 9: §§ 3 und 11 in der Fassung LGBl 64/2020 ab 1. 1. 2021.
* K-RDG: § 9b gab es zum 1. 1. 2023 nicht (LGBl 63/2024, Tag nachsehen).
* StRDG: § 11 Abs 1 „ab 01. Jänner 2025“; § 16 in der geprüften Fassung seit LGBl 87/2013 (vorher mit Gerichtsvorrang).
**Vorschlag:** je Kopf ein Satz „gilt für Sachverhalte ab …; davor nicht erfasst“, wo eine Eingabe ein Datum trägt, auch im Code.

### K3.2 Doppelter Satzname
`fehlt_merkmal_allgemein` in `SbgBSFG/Bergfuehrer.lean:128` und `KtnBSFG/Bergfuehrer.lean:180`. AGENTS.md: „Satznamen sind im
ganzen Projekt eindeutig“. Der beigelegte Bericht sagt, doppelte Namen seien bereits bereinigt.
**Vorschlag:** `sbg_…` und `ktn_…`; `site/module.md` neu erzeugen.

### K3.3 NÖ § 12 Abs 1: Tatbestandsmerkmale fehlen in den Eingaben, Verschulden nur pauschal
`NoeRDG/Rettungsdienst.lean:232-245`. Die Felder haben keine Docstrings. Im Namen fehlen:
Z 2 „als anerkannte Rettungsorganisation“; Z 3 „bescheidmäßig aufgetragene Mängelbehebungen … trotz Setzung einer Nachfrist“;
Z 5 „vereitelt oder **ernstlich** behindert“ (`rettungsereignisBehindert` liest sich als jede Behinderung).
Der Docstring sagt „eine Verwaltungsübertretung liegt vor, wenn …“ auch ohne Verschulden (§ 5 Abs 1 VStG); „die übrigen
allgemeinen Regeln des VStG“ unter „Nicht modelliert“ sagt das nicht deutlich. Ebenso `StmkRDG/Rettungsdienst.lean:192-194`.
**Vorschlag:** Docstrings mit Wortlaut je Feld, `rettungsereignisErnstlichBehindert`, „objektiver Tatbestand“ dazuschreiben.
„fünf Tatbestände“ bei sechs Feldern erklären (Z 5 geteilt).

### K3.4 Vorarlberg: Widerruf in der Zukunft wird nicht abgefangen
`VbgBergfG/Bergfuehrer.lean:112-116`. `widerrufLitBC = some 2035-01-01` mit `pruefung = 2026-01-01` ergibt `nein`.
**Vorschlag:** Widerruf nach dem Prüfungstag als nicht widerrufen oder `offen`, mit Grenztest.

## K4 (Text)

* **K4.1** `site/build.py:1730`: `"Bergfuehrer": 4` ist „Kauf, Eigentum und Schulden“. Passend: 2 oder 5. „Rettungsdienst3“ steht in
  2, die Befundzeile in `site/befunde.md` im Abschnitt 6; angleichen.
* **K4.2** `KtnBSFG/Bergfuehrer.lean`, „Nicht modelliert“: „§ 4 Abs 3 bis 5“ gibt es nicht (§ 4 hat Abs 1 und 2). Der Verweis auf
  §§ 5 und 6 steht in § 21 **Abs 3**, nicht „Abs 2 bis 3“. Die nach der Bergführerordnung Autorisierten stammen aus der
  Übergangsregel LGBl 55/1982 (Anlage, Art V), nicht aus LGBl 60/2001 (dort Schluchtenführer). Es fehlen § 8 (siehe K1.1),
  § 10 (Entziehung) und § 41 (Strafen).
* **K4.3** `Fragen/Bergfuehrer.lean:28`: „Dass die Verlässlichkeit damit feststeht“ → „Dass die Unverlässlichkeit feststeht“.
  `VbgBergfG`, „Nicht modelliert“: § 46 (Strafen) fehlt.
* **K4.4** `VbgBergfG/Bergfuehrer.lean:47-49`: Zum Jahrestag die Normen nennen. Nach der Zählweise des § 32 Abs 2 AVG und
  entsprechend § 902 Abs 2 ABGB endet die Jahresfrist erst mit Ablauf des Jahrestags, dann ergäbe sich `nein`. § 4 Abs 4 ist eine
  materielle Sperre, die direkte Anwendung ist nicht selbstverständlich; `offen` ist vertretbar, der Grund sollte dastehen. Ebenso
  offen lassen oder sagen, ob „seit dem Widerruf“ Zustellung oder Rechtskraft meint.
* **K4.5** Für keines der sechs Gesetze gibt es eine Gesetzesseite (`site/gesetze/land/liste.json`); die Module bleiben dort ohne
  Link. (Der Eintrag mit Nummer 20000436 dort ist ein steiermärkisches Gesetz.)
* **K4.6** Rechtsprechung Sbg und Ktn (Bergführer): „bei Justiz nicht gesucht“ lässt sich ergänzen. Volltextsuche Justiz nach
  „Bergsportführergesetz“ und „Berg- und Schiführergesetz AND Kärnten“: je 0 Treffer.

## 1. Tabellen je Gesetz

### Vbg. BergfG
| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| § 4 Abs 1 lit a–c | `konzession`, `achtzehnVollendet` | „ist … zu erteilen“; Staatsbürgerschaft, 18, verlässlich, geeignet, befähigt | richtig; Anspruch im Kopf zitiert |
| § 4 Abs 3 | `abs3Ausschluss` | vorsätzlich > 1 Jahr oder Sittlichkeit; weder getilgt noch beschränkte Auskunft | richtig |
| § 4 Abs 4 | `abs4Ausschluss`, `abs4Jahrestag` | „zehn Jahre noch nicht verstrichen“ | K1.2, K3.4, K4.4 |

### S.BFG
| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| § 13 Abs 1 | `erteilungsfaehig` | „dürfen nur natürlichen Personen erteilt werden, die …“ | richtig; K3.1 |
| § 13 Abs 3 | `abs3Ausschluss` | zusätzlich „gegen fremdes Vermögen“; „rechtskräftig“; „es sei denn …“ | richtig |

### K-BSFG
| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| § 4 Abs 2 | `erteilungsfaehig` | „darf nur erteilt werden, wenn …“ | richtig, aber K1.1 (§ 8 Abs 3) |
| § 5 Abs 2 | `abs2Ausschluss` | lit a, lit b, „noch nicht getilgt“ | richtig |
| § 5 Abs 3 | `lesartBeschraenkt` | „weder getilgt … noch der beschränkten Auskunft“ | K2.2 |

### NÖ RDG
| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| § 3 Abs 3, 5 | `pflichtinhaltVollstaendig`, `genehmigungZuVersagen` | sieben Pflichtinhalte, sonst „zu versagen“ | vertretbar; „genau ein Jahr“ ist als Lesart genannt und mit Satz belegt |
| § 7 Abs 2 | `anerkennungsvoraussetzungenErfuellt` | vier Voraussetzungen (Abs 3: „hat … anzuerkennen“) | richtig |
| § 7 Abs 4 | `entzugZuVerfuegen` | „ist zu entziehen“, vier Gründe | richtig |
| § 11 Abs 4 | `ersatzBetrag` | „insoweit nicht durch Dritte … an den … Sprengel“; verstorben | richtig |
| § 12 Abs 1, 2 | `verwaltungsuebertretung`, Rahmen | 500 bis 20 000 Euro; 2 Tage bis 4 Wochen | Rahmen richtig; K3.3 |

### K-RDG
| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| § 5 Abs 2 lit c | `verlaesslichkeitJedenfallsAusgeschlossen` | „einer oder mehrerer … zu einer mehr als einjährigen Freiheitsstrafe“ | richtig als hinreichender Grund; Zählung in Monaten ist genannte Lesart |
| § 9 Abs 1 | Stammbeträge | 3,60 und 7,86 Euro; Valorisierung durch Verordnung (Abs 4) | richtig, als Wortlautbeträge bezeichnet |
| § 9 Abs 5 Z 2 | Anteile | 87/13; 59,5/38,5/1/1 | richtig |
| § 9a, § 9b Abs 1 | `gemeindeanteilCent` | 50 vH | richtig; K3.1 |
| § 12 Abs 2 | `geldstrafeHoechstens` | bis 2 180 Euro, keine Ersatzfreiheitsstrafe | richtig |

### StRDG
| Norm | Funktion | Normtext (Kern) | Urteil |
|---|---|---|---|
| § 3 Abs 2 Z 1, 4 | `sitzUndGewinnverbot` | „insbesondere“ | richtig als notwendige Teile |
| § 4 Abs 3 | `genehmigungFiktiv` | „nicht binnen sechs Monaten … schriftlich versagt“ | K2.3 |
| § 11 Abs 1, 3 | Beitrag, Anteile, Raten | 12,00 Euro ab 2025, VPI ab 2026; 85/15; je zur Hälfte | richtig; Rundung als Lesart genannt |
| § 16 Abs 1 | `verwaltungsuebertretung`, Höchstbetrag | fünf Alternativen; bis 3 634 Euro | richtig; K3.3 (Verschulden) |

## 2. Bergführer, Einzelfragen
* **Anspruch oder Ermessen:** Vbg § 4 Abs 1 „ist … zu erteilen“ und K-BSFG § 8 Abs 3 „hat … zu erteilen“ sind gebunden (K1.1).
  Salzburg: § 13 Abs 1 nur notwendige Voraussetzungen.
* **Tilgung:** Vbg und Sbg nehmen getilgt oder beschränkt aus; Ktn nur in Abs 3, in Abs 2 nur getilgt.
* **Gleichstellung:** als Tatsache geführt (Vbg „Recht der EU oder Staatsvertrag“, Sbg § 1 Abs 2 BQ-AnerG). Drittstaaten-Nachweise
  und Dienstleistungsfreiheit (Sbg § 6) sind als nicht modelliert genannt. Vbg § 21 (Ausflugsverkehr) ebenso.
* **Andere Länder:** Das Muster entspricht `TSchischG/Bewilligung.lean` (Tilgung oder beschränkte Auskunft, Vermögensdelikte,
  Wertung für den Rest). Kein Widerspruch gefunden. Das Tiroler Bergsportführergesetz ist nicht modelliert.

## 3. Rettungsdienst, Einzelfragen
* **Sprengelvertrag, Anerkennung, Entzug, Kostenersatz, Strafrahmen:** siehe Tabellen.
* **Rettungsbeitrag:** Einwohnerzahl und Stichtag sind nirgends gerechnet (K-RDG § 9 Abs 1a, StRDG § 11 Abs 5); die Volkszahl ist
  Eingabe. Kein Betrag wird als heutiger ausgegeben (Stmk: `…2025`; Ktn: Wortlautbeträge).
* **Fiktion:** Beginn „vom Zeitpunkt der Vorlage“, Ende und freie Tage siehe K2.3. § 73 AVG regelt nur die Säumnis und wird durch
  die Fiktion nicht berührt. Die Frage bei mangelhaftem Vertrag bleibt richtig `offen`.
* **Vergleich Tirol (#1271):** Dort andere Regelungsgegenstände (Leistungsbegriffe, Gemeindebeitrag, Strafen); nur überflogen,
  kein Widerspruch aufgefallen. Ein Salzburger Rettungsdienstmodul gibt es nicht auf diesem Stand.

## 4. Grenzen von Hand
* 18: geboren 15. 6. 2000, am 14. 6. 2018 nein, am 15. 6. ja. Geboren 29. 2. 2008: 28. 2. 2026 (entspricht
  `Grundlagen/Lebensalter.lean`).
* Zehn Jahre: Widerruf 1. 3. 2020: 28. 2. 2030 `nein`, 1. 3. offen, 2. 3. Wertung. Widerruf 29. 2. 2024: Jahrestag 28. 2. 2034.
* Sechs Monate: siehe K2.3 (Samstag 28. 2. 2026).
* Beträge: 3,60 + 7,86 = 11,46; 59,5 + 38,5 + 1 + 1 = 100; 10 000 × 12,00 = 120 000. Bei 12,01 Euro ergeben 85 und 15 v.H.
  abgerundet 12,00 (1 Cent bleibt, als Abrundung genannt).

## A bis D
* **A Übergangsrecht:** K1.2, K2.1, K2.2, K3.1.
* **B:** Umkehrschlüsse keine neuen gefunden; Fristende K2.3; unmögliche Eingabe K3.4; Namen K3.2. Keine stillen
  `Bool`-Voreinstellungen.
* **C Rechtsprechung:** Vorhandensein und Normbezug im RIS bestätigt: VwGH 96/11/0125, 2006/11/0111, 2011/11/0164 (Rechtssätze
  gelesen, die Wiedergabe stimmt); Ra 2023/11/0098, 2001/11/0136, 86/03/0080 (Rechtssätze); LVwG NÖ 573/001-2026 (Spruch:
  Abweisung bestätigt), 460/001-2026, 1139/001-2025; LVwG Vbg 1-1062/2024-R22; Ra 2024/08/0138; OGH 1 Ob 56/03x, 4 Ob 82/03t;
  Ra 2023/04/0268; LVwG Stmk 41.9-1643/2017. Kärntner Rettungsdienstgesetz: Volltextsuche Vfgh, Vwgh, Lvwg je 0 Treffer, „keine
  Treffer“ trägt.
* **D Antworten:** bis auf K1.2 (Frage 1), K2.2 (Frage `ktn_beschraenkt`), K2.3 (`stmk_fiktion`) und K4.3 richtig und verständlich.
  Keine lokalen Pfade oder Namen von Privatpersonen in den Berichten gefunden. `CORRECTIONS.md`: alle Module neu, nichts zu erfassen.

## E Werkzeuge
* `stellen.py --streng`: 0 Fehler, 0 Warnungen.
* `hinweise.py`: nichts zu den geprüften Dateien.
* `zitate.py --offline` (geänderte Dateien): OK; 19 Dokumente ohne Text im Zwischenspeicher, **diese Dateien also nicht geprüft**.
* `zitate_gate.py`: kein Anstieg gemeldet (1564, Bestand 1581; 141 Dateien offline übersprungen).
* `check_sources.sh --ohne-tests`: OK. `kernlogik.py`: 0 harte Verstöße, 2 Warnungen außerhalb des Umfangs.

## Nicht geprüft
* Kein Lean-Build; Beweise und Beispiele nicht ausgeführt.
* Wortlautvergleich aller Zitate maschinell (siehe E); von Hand nur die tragenden.
* Das Zitat aus VwGH 2005/11/0077 (`StmkRDG`, Kopf) war mit der Suche nicht auffindbar, also weder bestätigt noch widerlegt.
* Von den LVwG- und VwGH-Erkenntnissen nicht jeder Volltext; bei den meisten Rechtssatz, Normenzeile oder Spruch.
* K-RBV 2026: Der konsolidierte Text führt nur Titel und Datum; das LGBl selbst nicht gelesen.
* Materialien, die LGBl zu den Kundmachungstagen (K1.2, K2.2, K3.1), Ortsbildschutz.
