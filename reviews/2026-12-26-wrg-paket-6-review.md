# Review WRG 1959 Paket 6 (§§ 98 bis 117), Zweig `wrg-6` (`git diff main...wrg-6`)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Unabhängige Zweitlektüre, nur gelesen. Nichts gebaut, nichts geändert. Keine Rechtsauskunft.

**Ergebnis:** nicht mergereif. K1: 7, K2: 7, K3: 6, K4: 7.

## K1: falsches Rechtsergebnis

### K1-1 Gewässeraufsicht: falsche Behörde
`AustrianLawLean/WRG/Zustaendigkeit98.lean:191, 216, 266-267`; `DiagrammZustaendigkeit98.lean:61` und Diagramm.
`behoerde {donau := ja, gewaesseraufsicht := ja}` gibt `bvb`, ebenso eine 31-m-Sperre oder ein länderübergreifender Zwangsverband unter Aufsicht. Der Satz `wrg_ausnahmen_behoerde` behauptet das.
§ 131 Abs 1 Satz 1: „Zuständig für die Gewässeraufsicht ist hinsichtlich der in den §§ 99 und 100 angeführten Gewässer und Anlagen der Landeshauptmann, sonst die Bezirksverwaltungsbehörde; in den Fällen des § 95 ist jedoch für die ihm übertragenen Aufsichtsaufgaben der Wasserverband zuständig.“
§ 98 Abs 1 Satz 2 greift nur, „sofern … keine anderweitigen Bestimmungen getroffen sind“.
Auch der zweite Fall ist betroffen: `{bevorzugterAltfall := ja, gewaesseraufsicht := ja}` gibt `bundesminister`, § 131 nennt für die Aufsicht nie den Minister. § 100 Abs 2 spricht vom Zuständigbleiben, nicht von der Aufsicht.
**Vorschlag:** Aufsicht nach § 131 Abs 1 rechnen (Anlagen nach § 99 oder § 100: Landeshauptmann; § 95: Verband; sonst BVB). Befund, Satz, Baum und Diagramm nachziehen.

### K1-2 Diagramm: jedes Vorhaben über zwei Länder geht zum Minister
`DiagrammZustaendigkeit98.lean:81`, `site/dot/wasserrechtsbehoerde.dot` und SVG, Knoten `raum`.
Kasten: „Erhebliche Auswirkungen auf andere Staaten, oder **Vorhaben** bzw. Zwangsverband über zwei oder mehr Länder?“
§ 100 Abs 1 lit g: „für großräumig wirksame Maßnahmen zur Verbesserung des Wasserhaushaltes, die sich über zwei oder mehrere Länder erstrecken;“
Wer eine kleine Leitung über eine Landesgrenze plant, antwortet „ja“ und landet beim Minister.
**Vorschlag:** „großräumige Maßnahme zur Verbesserung des Wasserhaushalts oder Zwangsverband, jeweils über zwei oder mehr Länder“.

### K1-3 `site/befunde.md:186`: Aussage verkehrt
„Wer zur Leitung auf seinem Grund schweigt, **kann eine Dienstbarkeit verlieren.**“
§ 111 Abs 4: „… so ist mit der Erteilung der wasserrechtlichen Bewilligung die erforderliche Dienstbarkeit im Sinne des § 63 lit. b als eingeräumt anzusehen.“
Der Grundeigentümer verliert keine Dienstbarkeit, sein Grund wird mit einer belastet.
**Vorschlag:** „Wer zur Leitung auf seinem Grund schweigt, muss sie unter Umständen dauerhaft dulden.“

### K1-4 § 107: „nicht persönlich zu laden“ schließt zu viel aus
`Parteien102.lean:238, 292-295`: `persoenlichZuLaden nein nein nein ja = nein`; Satz: „Ein nicht im Wasserbuch eingetragener, nur im Recht berührter Dritter ist nicht persönlich zu laden“.
§ 41 Abs 1 Satz 1 AVG: „Die Anberaumung einer mündlichen Verhandlung hat durch persönliche Verständigung der bekannten Beteiligten zu erfolgen.“ § 107 Abs 1 Satz 2 nennt, wer jedenfalls zu laden ist, und sagt nichts darüber, dass andere bekannte Beteiligte nicht zu verständigen wären.
Auch der zitierte Rechtssatz (VwGH Ra 2026/07/0009, L02, ganz gelesen) spricht von Personen, die „als ‚bekannte Beteiligte‘ von der Behörde persönlich zu laden gewesen wären“. Nur die Präklusion hängt nicht daran.
**Vorschlag:** `nein` durch `offen` bzw. „nicht nach § 107 Abs 1 Satz 2“ ersetzen, § 41 Abs 1 AVG nennen, Satz umschreiben.

### K1-5 § 107 Abs 3: verschobene Zustellfiktion gibt falsche Entwarnung
`Parteien102.lean:274-278`: `alsZugestelltAm = fristEndeWochen …`, also mit Verschiebung nach § 33 Abs 2 AVG.
§ 107 Abs 3 Satz 2: „Mit Ablauf von zwei Wochen nach der Bereitstellung … gilt der Bescheid … als zugestellt.“
An diesen zwei Wochen hängt keine Handlung. Ob eine Fiktion auf den nächsten Werktag rückt, ist nach dem Text offen (AGENTS.md, Fristenregel).
Beispiel: Bereitstellung Freitag, 20. März 2026. Zwei Wochen enden am Karfreitag, 3. April. Das Modell rechnet Zustellung 7. April und Beschwerdeende **5. Mai**. Ohne Verschiebung: Zustellung 3. April, vier Wochen enden 1. Mai (Feiertag), also **4. Mai**.
**Vorschlag:** beide Enden rechnen, dazwischen `offen`; Grenzfall mit freiem Tag als Beispiel.

### K1-6 Frühjahr 2020 fehlt bei § 111 Abs 4 und § 106
`Bewilligung109.lean:232`, `Bewilligungspruefung103.lean:375`.
§ 2 Abs 1 Z 1 COVID-19-VwBG: die Zeit vom 22. März bis 30. April 2020 wird nicht eingerechnet „in die Zeit, in der ein verfahrenseinleitender Antrag (§ 13 Abs. 8 AVG) zu stellen ist“; § 1 Abs 1 unterbricht Fristen in anhängigen behördlichen Verfahren (im Projekt bereits zitiert).
Beispiele: Fertigstellung 10. April 2019, Antrag 15. Mai 2020: Modell `nein`, obwohl die Zeit ab 22. März nicht zählt. § 106-Frist bis 1. April 2020, heute 2. April 2020: Modell „gilt als zurückgezogen“.
Die Parallelstellen (`ersatzFrist58`, `gerichtRechtzeitig`, `stand114`) behandeln 2020.
**Vorschlag:** wie dort mindestens `offen`, besser mit dem vorhandenen Baustein.

### K1-7 § 106 Satz 3: verspätete Antwort heilt die Fiktion
`Bewilligungspruefung103.lean:375`: `und (Frist abgelaufen) (nicht reagiert)`, `reagiert` ohne Zeitpunkt. Der Satz `wrg_106_fristfiktion` prüft: nach Ablauf und `reagiert = ja` ergibt `nein`.
§ 106 Satz 3: „Mit fruchtlosem Ablauf dieser Frist gilt das Ansuchen als zurückgezogen.“ Wer erst nach Ablauf antwortet, bekommt „nicht zurückgezogen“.
**Vorschlag:** Parameter `reaktionAm : Option Tag` (Aufgabe zur Post, § 33 Abs 3 AVG) statt Wertung.

## K2: unehrlicher Typ, Umkehrschluss, Widerspruch

- **K2-1** `Parteien102.lean:153, 207`: Ein Fischereiberechtigter ist `partei`, `darfEinwenden .partei = true`. § 15 Abs 1 Satz 1: „Die Fischereiberechtigten können anläßlich der Bewilligung … Maßnahmen zum Schutz der Fischerei begehren.“ Das Modul nennt die eingeschränkte Stellung selbst. `partei` ohne Umfang ist hinnehmbar, `darfEinwenden` darauf ist irreführend. Vorschlag: eigene Stellung „eingeschränkt“.
- **K2-2** `Bewilligung109.lean:300` (`verlaengerung`): Ablauf an einem Samstag, Ansuchen am Montag ergibt `zuSpaet`; Datumsvergleich von Hand, ohne Kalender. AGENTS.md: Endet eine Handlungsfrist an einem freien Tag und entscheidet weder Text noch Rechtssatz, gilt `offen`; auch der Postlauf fehlt. Ebenso `ablaufOffen:311`.
- **K2-3** `Bewilligung109.lean:232` (`entschaedigungRechtzeitig`): kein Postlauf, nicht gesagt, ob `geltendGemacht` Aufgabe oder Einlangen ist, nach dem verschobenen Ende hart `nein`. `WRG.Zwangsrechte60.fristgerecht` und `WRG.Eingriffe56.ersatzFrist58` lassen hier `offen` (auch Art 5 EuFrÜb). Doppelte Fristlogik; `Grundlagen.Fristende.rechtzeitigAvgOderArt5` oder `rechtzeitigMitOderOhneVerschiebung` verwenden.
- **K2-4** `Parteien102.lean:277` und `AnzeigeEntschaedigung114.lean:304`: Die Beschwerdefristen im Frühjahr 2020 werden ohne Unterbrechung gerechnet (`VwGVG.Beschwerde.beschwerdefristEnde` kennt sie nicht). Vorschlag: `offen`.
- **K2-5** `AnzeigeEntschaedigung114.lean:166` (`stand114`): Eine `noetig`-Mitteilung mit Datum nach `heute` wird gewertet. Einlangen 2. März 2026, `noetig = 3. Juni`, `heute = 1. Juni` ergibt `bewilligtFiktiv`, obwohl die Frist noch läuft. Vorschlag: Mitteilungen nach `heute` sind `offen` oder unbeachtet.
- **K2-6** `AnzeigeEntschaedigung114.lean:440` (`gerichtsverfahren`): „keine Kosten nach §§ 31/138“ führt zum EisbEG. § 117 Abs 6 Satz 2 ordnet das EisbEG nur für „Entschädigungen, Ersätzen und Beiträgen“ an; für andere Kosten sagt er nichts. Eingabe nach Art der Leistung trennen.
- **K2-7** `Bewilligung109.lean:323`: Bei einem Vorhaben nach § 111a ohne letzte Detailgenehmigung (`none`) rechnet die Funktion still ab der Grundsatzbewilligung. § 112 Abs 3 Satz 2: „… beginnt diese Frist erst mit Rechtskraft der letzten erforderlichen Detailgenehmigung.“ Vorschlag: eigener Parameter „nach § 111a“.

## K3: fehlende Prüfung

- **K3-1** `Bewilligungspruefung103.lean:323` (`folge105`): prüft nur, ob die Liste leer ist, trägt aber 13 `@key` für die Literae. Keine Voraussetzung einer lit wird gerechnet; `litG` in der Liste zählt auch ohne die Bedingungen aus `litGErfuellt`.
- **K3-2** `Bewilligungspruefung103.lean:267-270`: `@key p104a/abs3/satz1` (Beiziehungspflicht) und `satz3` (Revision) an einer Funktion, die nur die Beschwerde rechnet. Ebenso `AnzeigeEntschaedigung114.lean:303`: `@key p116/abs1/s1/satz2` nur mit Fristende; Zustellverlangen, „grundsätzliche Bedeutung“ und Zweck fehlen dort.
- **K3-3** `Zustaendigkeit98.lean:291` (`bvbDarfVerfuegen`): reine Verneinung der Eingabe; die Beschränkung auf §§ 8 Abs 4, 15 Abs 2 bis 8, 47 bis 49 fehlt. Der Name verspricht mehr.
- **K3-4** Übergang § 145 Abs 15 (BGBl I 73/2018) fehlt: `umweltOrgBeschwerderecht` und die Zustellfiktion antworten auch für Bescheide vor dem Inkrafttreten, für die eigene Fristen galten. `@nicht-modelliert` oder Stichtag mit `offen`.
- **K3-5** `@nicht-modelliert`: § 104 Abs 4 Satz 1 ist eine Pflicht auf Antrag („hat die Wasserrechtsbehörde … zu beschränken“), gebaut wie das gerechnete § 111a Abs 1 Satz 1; der Grund „Verfahrensschritt ohne eigene Entscheidung“ trägt nicht. § 108 Abs 2 (Beiziehung bei möglichen Nachteilen für die Fischerei) ist ebenfalls eine einfache Regel. Die übrigen geprüften Gründe halte ich für vertretbar.
- **K3-6** Fehlende Grenztests: freier Tag bei Zustellfiktion und Verlängerung; 2020 bei § 111 Abs 4 und § 106; `stand114` mit Mitteilung nach `heute`.

## K4: Text

- **K4-1** `site/fehler/wrg-104a-abs-3-dreimonatige-frist.md:12`: „Bis 31. Dezember 2013 (`NOR40127570`)“. Zum 1. Dezember 2013 gilt `NOR40153642`; `NOR40127570` ist die ältere Fassung (Stand 1. Juni 2012). Der zitierte Wortlaut stimmt.
- **K4-2** `site/wasserrechtsbehoerde-diagramm.md:16`: „Ein Kraftwerk mit genau 500 kW bleibt bei der Bezirksverwaltungsbehörde“ gilt nicht an der Donau, als Großkraftwerk oder mit großer Sperre. Ergänzen: „wenn sonst nichts zutrifft“.
- **K4-3** Diagramm, Laienverständlichkeit: „Geht es um die Gewässeraufsicht?“ und „Altfall“ stehen ganz oben ohne Erklärung; „(nicht bei Bewässerung)“ ist im Kasten `versorgungLH` nicht klar den Literwerten zugeordnet. Altfall und Aufsicht nach unten oder in Alltagssprache.
- **K4-4** `AnzeigeEntschaedigung114.lean` Kopf, VwGH 2013/07/0199 X02: „tritt nicht ein, wenn das ordentliche Verfahren nötig ist“. Der Rechtssatz sagt: wenn das Vorhaben „nicht dem Anzeigeverfahren, sondern dem ordentlichen Bewilligungsverfahren unterliegt“. So wiedergeben, sonst liest man es als Ausnahme bei jedem Verfahrensbedarf.
- **K4-5** Frage zur Leitung: nennt die Jahresfrist für die Entschädigung nicht (die Parallelfrage zu §§ 60 ff nennt die Entschädigung). Ein Satz ergänzen.
- **K4-6** `wrg_112_wie_erloeschen`: Der Name behauptet Gleichheit, bewiesen sind Einzelwerte; `Erloeschen28` kennt das Absehen nach § 121 Abs 1 nicht.
- **K4-7** `Zustaendigkeit98` Kopf, „Abs 2 (Altfälle) kennt die Ausnahme der Gewässeraufsicht nicht“: als Lesart kennzeichnen oder mit K1-1 streichen.

## Wortvergleich

| Funktion | Stelle | Ergebnis |
| --- | --- | --- |
| `bmWerke`, `bmVersorgung`, `bmRaum`, `lhVersorgung`, `lhListe` | §§ 99, 100 | stimmt (Schwellen „mehr als“, „übersteigt“, EW, l/min, kW, m, m³; lit e „ausschließlich“ = ausgenommen, wie in § 100 lit f) |
| `bmZustaendig`, `behoerde` | §§ 98, 100 Abs 1, 2 | Abweichung K1-1 |
| `zustaendigBeiMehreren`, `oertlich`, `ermaechtigungMoeglich`, `verwaltungsgericht` | § 101 | stimmt |
| `oeffentlichOderPrivatDurchBehoerde`, `zustaendigBeiBergbau` | § 98 Abs 2, 3 | stimmt |
| `bvbDarfVerfuegen` | § 99 Abs 2 | K3-3 |
| `partei`, `stellung`, `umweltOrg…` | § 102 | stimmt; `darfEinwenden` K2-1; Übergang K3-4 |
| `persoenlichZuLaden` | § 107 Abs 1 Satz 2 | K1-4 |
| `satz3Verletzt`, `verhandlungPflicht`, `bereitstellung…`, `bescheidBereitzustellen`, `informationszugang` | § 107 | stimmt |
| `alsZugestelltAm`, `umweltBeschwerdeEnde` | § 107 Abs 3 | K1-5, K2-4 |
| `darfAbsehen`, `staubeckenGutachten`, `erheblicheNegativeAuswirkung` | § 104 | stimmt |
| `faelltUnter104a`, `ausnahme104a` | § 104a Abs 1, 2 | stimmt (Z 1 bis 3 alle, Z 2 „und/oder“) |
| `planungsorganBeschwerde` | § 104a Abs 3 | Bedingungen stimmen; `@key` K3-2 |
| `folge105`, `litGErfuellt`, `auflagen…`, `spaetereEinhaltung…` | § 105 | K3-1; Rest stimmt |
| `vorpruefung` | § 106 Satz 1, 2 | stimmt |
| `giltAlsZurueckgezogen` | § 106 Satz 3 | K1-6, K1-7 |
| `vorzug…`, `widerstreitRechtzeitig`, `giltAlsAnsuchen`, `zwangsrechtsbescheid`, `nichtig` | §§ 109, 111 Abs 1 | stimmt |
| `dienstbarkeitFingiert` | § 111 Abs 4 Satz 1 | stimmt (alle Bedingungen; gleich wie in `Zwangsrechte60` und der Frage dort) |
| `entschaedigungRechtzeitig` | § 111 Abs 4 Satz 2 | K1-6, K2-3 |
| `grundsatzverfahren`, `einwendungsweg`, `parteiImDetailverfahren`, `modifikationImDetail` | § 111a | stimmt |
| `verlaengerung`, `ablaufOffen`, `bauvollendungsfrist…` | § 112 Abs 2, 3 | K2-2, K2-7 |
| `erloschenBeiFristversaeumnis`, `grundsatzAusserKraft`, `betriebGesperrt`, `privateinwendung` | §§ 112, 113 | stimmt |
| `anzeigeRechtzeitig…`, `bauvollendungsfristInGrenze`, `befristungBis`, `ueberpruefung114` | § 114 | stimmt |
| `stand114`, `bewilligungsverfahrenNoetig` | § 114 Abs 3 | K2-5; Rest stimmt |
| `faelltUnter115`, `verletztSanierungsvorbehalt` | § 115 | stimmt |
| `bmBeschwerdeGegenstand`, `bmRevisionsEnde`, `zustellverlangenRechtzeitig` | § 116 | stimmt |
| `bmBeschwerdeEnde` | § 116 Abs 1 | K2-4, K3-2 |
| `wasserrechtsbehoerdeEntscheidet`, `nachtragsfristZulaessig`, `nachpruefungVerlangbar`, `beschwerdeAnVwgAusgeschlossen`, `gerichtRechtzeitig`, `ruecknahme`, `gerichtlicheHoeheZulaessig`, `beguenstigterVerwirkt`, `gerichtEntscheidetUebereinkommen` | § 117 | stimmt |
| `gerichtsverfahren` | § 117 Abs 6 | K2-6 |

## Weitere Antworten

- **Auffangregel BVB:** richtig nach § 98 Abs 1 Satz 2, außer bei der Aufsicht (K1-1). Lit e: Lesart „ohne die Anlagen“ halte ich für richtig; Materialien nicht gelesen.
- **§ 112 gegen `Erloeschen28`:** kein Widerspruch im Ergebnis (§ 27 handelt nur von Wasserbenutzungsrechten); es fehlt dort das Absehen nach § 121 (K4-6).
- **Diagramm:** `baum_wie_behoerde98` bindet den Baum an die Funktion, nicht die Kastentexte; Fehler K1-1, K1-2.
- **Fehlerseiten:** § 104a Abs 3 am alten und geltenden RIS-Text belegt (nicht am BGBl-PDF), NOR falsch (K4-1). § 116 Abs 1: belegt, `NOR40147920` hat Z 5, `NOR40235305` (auch zum 1. Februar 2019) nur Z 1 bis 4.
- **Fünf Fragen, drei Punkte:** Alle haben Frage und Antwort, „Sie“, höchstens fünf Sätze. Parteistellung, Entschädigung (5. März bis 5. Mai 2026 nachgerechnet), Baufrist, Anzeige: vertretbar. Mängel K1-3, K4-5.
- **`@key` allgemein:** K3-1, K3-2.
- **`stand/`:** nichts entfernt; alle in den Köpfen genannten Dokumentnummern sind vorhanden.
- **Seitenbau:** `site/build.py` ergänzt nur; keine Gruppe geht verloren (nicht gebaut).

## Werkzeuge

`stellen.py --streng`: 0 Fehler, 16 Warnungen im Gesamtbestand. `--bericht WRG 98-117`: 227 Stellen, alle genannt. `hinweise.py`: 0 Fehler. `zitate.py` (mit RIS) für die fünf Module: OK. `verify/zitate_gate.py`: 1503 Fehlzitate im Bestand (Grenze 1581). `kernlogik.py`: keine harten Verstöße. `check_sources.sh --ohne-tests`: OK. Doppelte Satznamen: keine neuen.

## Rechtsprechung (14 Abrufe, Grenze erreicht)

Ganz gelesen: VwGH 2013/07/0199 X02, Ro 2017/07/0003 J01 (dazu J02, J04), Ra 2026/07/0009 L02. Trefferlisten ohne Text: VwGH §§ 99, 107, 112, 114; VfGH § 102 (11 Treffer); OGH § 111 (RS0046073) und § 117 (RS0045736). Ein Abruf schlug fehl (404). Die Suche VwGH § 112 mit „Fallfrist“: 0 Treffer in den Rechtssätzen.

## Nicht geprüft

- Die übrigen zitierten Rechtssätze und ihre Einordnung (u. a. Ra 2025/04/0245, Ra 2021/07/0097, Ro 2025/07/0006, Ra 2023/07/0019, die OGH-Sätze zu § 117 Abs 4): nur die wörtlichen Anführungen durch `zitate.py`, nicht die Sinnwiedergabe.
- Die „nichts gefunden“-Vermerke des Autors (Wasserverbände, § 114 Abs 3 Frist, OGH-Normsuchen).
- OLG, LVwG; keine Entscheidungstexte.
- § 110 (kein Text im Zwischenspeicher), Materialien, BGBl-PDFs.
- Mutanten, Lean-Beweise, Seiten- und Linkbau (nicht gebaut; die Rechenbeispiele sind von Hand nachvollzogen).

## Erledigung

27. Dezember 2026. Alle 27 Befunde wurden am Normtext geprüft; alle halten. Behoben wurde auf `wrg-6`. Kein Gate, kein Vollbau, kein Seitenbau.

| Befund | Erledigt durch |
| --- | --- |
| K1-1 | `aufsichtsstelle` rechnet § 131 Abs 1 Satz 1 (Anlagen und Gewässer der §§ 99, 100: Landeshauptmann; § 95: Verband; sonst Bezirksverwaltungsbehörde); der Minister kommt bei der Aufsicht nicht vor. Altfälle und bloße Angelegenheiten bleiben `offen`. Sätze, Befund, Baum, Diagramm und eine neue Frage nachgezogen. |
| K1-2, K4-2, K4-3 | Kästen neu formuliert (lit g als großräumig wirksame Verbesserung des Wasserhaushalts), Aufsicht und Altfall aus dem Baum genommen und darunter erklärt, DOT und SVG neu erzeugt und angesehen. |
| K1-3 | Satz in `site/befunde.md` umgedreht: Wer schweigt, muss die Leitung unter Umständen dauerhaft dulden. |
| K1-4 | `persoenlichZuLaden` gibt für bekannte Beteiligte `offen` (§ 41 Abs 1 AVG). |
| K1-5 | `alsZugestelltAm` und `umweltBeschwerdeEnde` rechnen beide Enden; dazwischen `offen`, mit Karfreitag-Beispiel. |
| K1-6, K2-3 | Vorhandene Bausteine (`WRG.Zwangsrechte60.fristgerecht`, `WRG.Abwasser33b.fristHandlungCovidOffen`, `Grundlagen.Fristende`); Frühjahr 2020 mindestens `offen`. |
| K1-7 | `giltAlsZurueckgezogen` nimmt den Zeitpunkt der Reaktion; unmögliche Angaben `offen`. |
| K2-1 | Eigene Stellung `parteiEingeschraenkt`; `einwendungsrecht` statt `darfEinwenden`; neue Frage zur Fischerei. |
| K2-2 | Verlängerung mit Postlauf und beiden Lesarten zum freien letzten Tag (`ansuchenVorAblauf`). |
| K2-4 | Beschwerdefristen, die das Frühjahr 2020 berühren, sind `offen`. |
| K2-5 | Mitteilungen nach `heute` sind `offen`. |
| K2-6 | Eingabe nach Art der Leistung (`gerichtsverfahren`); sonstige Kosten: nicht geregelt. |
| K2-7 | Parameter „nach § 111a“; ohne letzte Detailgenehmigung beginnt die Frist nicht. |
| K3-1 | 13 Literae als `@nicht-modelliert` (Wertung der Behörde); lit g nimmt `litGErfuellt` als Eingabe. |
| K3-2 | `planungsorganRevision` und `zustellverlangenZulaessig` getrennt gerechnet. |
| K3-3 | `bvbDarfVerfuegen` kennt die Liste des § 99 Abs 2; andere Verfügungen `offen`. |
| K3-4 | Bescheide bis 22. November 2018 (§ 145 Abs 15) `offen`. |
| K3-5 | `untersuchungsumfang` und `fischereiStellenBeiziehen` gerechnet. |
| K3-6 | Grenzfälle als Beispiele. |
| K4-1 | Dokumentnummer auf `NOR40153642` (am RIS zum 30. Juni und 31. Dezember 2013 geprüft). |
| K4-4 | Rechtssatz wörtlich im Sinn wiedergegeben. |
| K4-5 | Jahresfrist für die Entschädigung in der Frage ergänzt. |
| K4-6 | Satz heißt `wrg_112_erloeschen_mit_absehen` und nennt den Unterschied zu `WRG.Erloeschen28`. |
| K4-7 | Als Lesart im Kopf gekennzeichnet, mit K1-1. |

Zusätzlich gefunden und behoben: zwei falsche ECLI-Jahre in `WRG.Bewilligung109` (Ra 2021/07/0097: 2022; Ra 2021/07/0002: 2023) und ein Ansuchen vor 2000 in `ansuchenVorAblauf` (ergab `nein`, jetzt `offen`). Neuer Stand-Eintrag für § 131 (`NOR40044161`); § 131 und § 145 sind nur zitiert.

Die vom Review nicht gelesenen Rechtssätze (Ra 2025/04/0245, Ra 2021/07/0097, Ro 2025/07/0006, Ra 2023/07/0019, OGH zu § 117 Abs 4) wurden gelesen; die Sinnwiedergabe stimmt.

### Mutation

`tools/mutiere.py -j 1` über die geänderten und neuen Definitionen: 326 Mutanten, 279 gültig, 265 getötet, 14 überlebt, 47 ungültig. Alle Überlebenden sind gleichwertig:

* `aufsichtAnlage` (3): Die Grenze von 1 000 000 Einwohnern ändert nichts, weil § 99 schon ab 15 000 greift.
* `aufsichtNurAngelegenheit` (1): `bmListe` statt `bmRaum` ändert nichts, weil die übrigen Fälle der Liste vorher entschieden sind.
* `stand114`, `bmBeschwerdeEnde`, `umweltBeschwerdeRechtzeitig` (9): Der 21. und 22. März 2020 sind Wochenende; kein verschobenes Fristende fällt dorthin.
* `bmBeschwerdeEnde` (1): `tagNr 2014 0 1` ist derselbe Tag wie `tagNr 2014 1 1`.

`umweltBeschwerdeEnde` hat keinen gültigen Mutanten.

### Offen

* `bmRevisionsEnde` rechnet ohne die Sonderregeln des Frühjahrs 2020 (K2-4 nannte nur die Beschwerdefristen).
* `ansuchenVorAblauf` setzt nur einen Ablauf im Fenster 22. März bis 30. April 2020 auf `offen`.
* § 131 Abs 1: Was »in den §§ 99 und 100 angeführte Gewässer und Anlagen« sind, ist als Lesart gekennzeichnet.
* `WRG.Erloeschen28` kennt das Absehen nach § 121 Abs 1 nicht; kein veröffentlichtes Ergebnis ist dadurch falsch (§ 27 Abs 1 lit f hat keine Ausnahme, § 121 handelt von der Überprüfung).
