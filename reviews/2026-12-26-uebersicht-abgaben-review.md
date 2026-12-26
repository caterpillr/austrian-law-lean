# Review: Übersichtsseite ‚Abgaben in Land und Gemeinde‘ (416a4356d gegen 83cf0cbed)

Inoffiziell, keine Rechtsauskunft. Bericht eines KI-Agenten der Maintainer.

Stand der RIS-Abrufe: 26. 12. 2026. Nichts gebaut, nichts im Repo geändert.

**Urteil: nicht reif.** Die Werkzeuge sind grün. Einige Beträge sind aber als Höchst- oder Festbetrag falsch oder unvollständig.

## Befunde

### K1: falsche Aussage oder falsches Ergebnis

**B1. Oberösterreich, Ortstaxe 2,60 Euro als fester Betrag** (Tabellen 1 und 2, Frage `frage_ooe_ferienwohnung`, `site/steuern.json`, `ooeOrtstaxe`).
Grund: Es gibt Anhebungsverordnungen nach § 48. Die 6. Verordnung (LOO40026868, Salzkammergut) setzt 4,00 Euro in Bad Goisern, Gosau, Hallstatt und Obertraun (ab 1. 10. 2026), 3,80 in Bad Ischl (ab 1. 11. 2026), 3,60 in St. Wolfgang (ab 15. 1. 2027: 4,20) und 3,10 in weiteren Gemeinden, darunter Mondsee. Die 3. Verordnung (LOO40025667, Pyhrn-Priel) setzt 3 Euro. Damit sind dort auch 93,60 und 140,40 Euro falsch, in Hallstatt etwa 144 und 216 Euro.
Vorschlag: ‚2,60 Euro, in vielen Tourismusgemeinden durch Verordnung mehr (bis 4 Euro und darüber)‘, mit Links. Pauschale als ‚36- oder 54-mal die Ortstaxe des Ortes‘. Die Ortstaxe im Modell als Eingabe führen.

**B2. Vorarlberg, Gästetaxe ‚höchstens 3,80 Euro‘.**
Grund: § 16 Vbg. Tourismusgesetz (LVB40033106) nennt 3,80 als Ausgangswert, der sich seit 2018 jährlich mit dem Index ändert. Der heutige Höchstbetrag liegt darüber. Der Zusatz ‚jährlich angepasst‘ rettet das Wort ‚höchstens‘ nicht.
Vorschlag: den kundgemachten Wert nennen (im RIS nicht gefunden) oder ‚Ausgangswert 3,80 Euro, heute höher‘.

**B3. Vorarlberg, Zweitwohnung ‚höchstens 18,50 … höchstens 2.775 … Euro‘.**
Grund: § 5 Abs 3 ZAG (LVB40043985) passt jedes Jahr zum 1. Jänner an (VPI 2020).
Vorschlag: wie B2.

**B4. Salzburg und Steiermark, Leerstand ‚ab 26 Wochen ohne Wohnsitz‘.**
Grund: § 9 Sbg. ZWAG (LSB40026217) und § 8 StZWAG (LST40029471): „mehr als 26 Kalenderwochen“. Bei genau 26 Wochen fällt nichts an.
Vorschlag: ‚mehr als 26 Wochen‘ (auch im Test).

**B5. Wien, Hund ‚höchstens 72,67 Euro, ab 2027 120 Euro‘.**
Grund: Die Beträge gelten nur für den ersten Hund. Für jeden weiteren sind es 109 und ab 2027 160 Euro (LWI40016422, LWI40018012). Für hundeführscheinpflichtige Hunde gilt ab 2027 das Doppelte, dazu kommt die Wertanpassung. `HAG.Hundeabgabe` kennt das.
Vorschlag: ‚erster Hund … , jeder weitere …; Listenhunde ab 2027 doppelt‘.

**B6. Oberösterreich, Straße ‚3 m mal Seitenlänge mal 95 Euro‘.**
Grund: § 20 Abs 5 Oö. BauO (LOO40027090): 95 Euro kommt aus der Verordnung des Landes. Für Gemeindestraßen muss der Gemeinderat bei abweichenden örtlichen Kosten einen höheren oder niedrigeren Satz festsetzen.
Vorschlag: ‚mal Einheitssatz (Land: 95 Euro; die Gemeinde kann davon abweichen müssen)‘.

### K2: irreführend oder wesentliche Einschränkung fehlt

**B7. Übernachten, Befreiungen wegen Dauer oder Beruf fehlen.** Burgenland: nach 61 Tagen. Niederösterreich: ab dem 3. Monat. Kärnten, Vorarlberg, Wien: über 3 Monate. Tirol: Erwerbstätigkeit über 10 Nächtigungen. Salzburg: beruflich über 2 Wochen. Wien § 11 Abs 3: auch Studierende an Wiener Hochschulen und Fachschulen. Außerdem stimmt ‚gegen Entgelt‘ für Kärnten und Vorarlberg nicht allgemein.
Vorschlag: ein Satz unter der Tabelle mit diesen Fällen.

**B8. Kärnten, Pauschale ‚270 bis 1.080 Euro im Jahr‘ und `frage_ktn_pauschale`.**
Grund: § 14 Abs 1 und 5 K-AAG (LKT40021109): in Kraft erst ab 1. 11. 2026. Für Jänner bis Oktober 2026 gilt das alte Orts- und Nächtigungstaxengesetz, neu pauschaliert werden nur November und Dezember. Die Frage nennt kein Jahr.
Vorschlag: ‚ab 2027‘; Jahr in die Frage.

**B9. Salzburg, 50-%-Deckel fehlt.** § 7 Abs 3 ZWAG (LSB40026215): Fällt auch die besondere Nächtigungsabgabe an, ist die Zweitwohnsitzabgabe mit der Hälfte begrenzt. Die Seite stellt beide nebeneinander, man rechnet also mit der vollen Summe.

**B10. Wer zahlt und wann nicht, fehlt.** Es steht nur ‚steht im Gesetz des Landes‘. Meist zahlt die Eigentümerin oder der Eigentümer. Die langen Ausnahmelisten (Sbg. § 10, StZWAG § 4, TFLAG § 7, Vbg. § 2 Abs 4 und 5) und die Bedingungen der oö. Pauschale (mehr als 26 Wochen ohne Hauptwohnsitz, Freizeitnutzung, Ausnahmen) werden nicht erwähnt. Besonders irreführend ist Vorarlberg: ‚gilt als Zweitwohnung, wenn mehr als 26 Wochen kein Hauptwohnsitz gemeldet ist‘.
Vorschlag: Satz zum Zahlen und ‚es gibt viele Ausnahmen, etwa …‘.

**B11. Burgenland, Ferienwohnung.** § 22 Abs 8 (LBG40029031): Die Beträge werden jährlich indexiert, ab 2027 können es andere sein. Mobilheime und Boote (350 Euro) fehlen.

**B12. Steiermark, Hund ‚ohne Hundekundenachweis doppelt‘.** Verdoppelt wird nur, wenn ein Nachweis verlangt ist (§ 6 Abs 1, LST40000148). Wer keinen braucht, zahlt nicht doppelt.

**B13. Niederösterreich, Hund.** ‚das Zehnfache‘ heißt im Gesetz mindestens das Zehnfache (§ 2, LNO40004076).

**B14. Salzburg und Vorarlberg, Hund ‚Befreit: nicht geregelt‘.** § 17 Abs 3 Z 2 FAG gibt für Assistenzhunde kein Besteuerungsrecht. Bei Tirol steht deshalb ‚Assistenzhunde‘. Die Zeilen widersprechen einander, der Satz darunter allein fällt nicht auf.

**B15. Bauen, einmalige Abgaben fehlen.** Kanal- und Wasseranschlussbeiträge (bei Burgenland, Kärnten, Vorarlberg und anderen) und die Stellplatz-Ausgleichsabgabe kommen nicht vor. Der Schlusssatz nennt nur laufende Gebühren.
Vorschlag: eigener Satz mit Verweis auf die Module.

**B16. Bauen Burgenland und Vorarlberg.** Burgenland: Die Bedingung ‚höchstens 30 m vom Sammelkanal‘ fehlt (§ 4, LBG40027117). Vorarlberg: ‚Bewertungseinheit höchstens ein Zwanzigstel der Grundfläche‘ ist für Laien unverständlich. Es fehlt ‚mal Beitragssatz‘.

**B17. Übernachten, Zusatzabgaben in Kurorten fehlen.** Steiermark: Kurabgabe zusätzlich (steht in `steuern.json`). Salzburg: eigene Beträge in Kurbezirken (1 bis 5 Euro).

### K3: Modell, Test oder Beleg lückenhaft

**B18. Der Seitentest prüft viele Zellen nur gegen Texte im Test selbst** (siehe Frage 7).

**B19. RIS-Links tragen Zellen nicht.** Es fehlen: NÖ § 39 (Ergänzungsabgabe), NÖ Hundeabgabegesetz § 5 (Befreiungen), Oö. § 16 (30 Euro, LOO40025305), Stmk. Hundeabgabegesetz § 2 und § 6, Oö. BauO § 21 (60 %, LOO40013664), Stmk. Einheitssatz-Verordnung 13,04 (LST40034248; § 15 nennt 11,40), Sbg. Gehsteigbeitrag, Wiener Befreiungsverordnung, Sbg. ZWAG § 9 (Leerstand), TFLAG § 6, Vbg. ZAG § 2.

**B20. Module.** `ooeOrtstaxe` und `bgldPauschale` haben keine Eingabe für Verordnung oder Wertanpassung (Ursache von B1 und B11). `vbgGaestetaxeMoeglich` sagt Ja aus einer bloß notwendigen Bedingung: § 18 verlangt mehr, etwa die Vereinfachung. `OoeWohnung` hat sechs Bool, die in Satz und Frage ohne Namen übergeben werden. Bei `sbgRahmen` fehlt `@nicht-modelliert`. Die 120 und 132,20 Euro der Steiermark laufen nicht über die Fachfunktion.

### K4: Form

**B21.** ‚Bauklassenfaktor‘ heißt im Gesetz Bauklassenkoeffizient.
**B22.** ‚kein eigenes Gesetz‘ und ‚kein Landesgesetz‘ stehen uneinheitlich nebeneinander.
**B23.** Die Zellen der Zweitwohnungstabelle sind zu lang, die Formeln bei Tirol und Niederösterreich schwer verständlich. In den Zellen steht ‚man‘ statt Sie-Form.

## Frage 1: alle 40 Zeilen

‚ok‘ heißt: Zellen am gelesenen Wortlaut bestätigt. Befundnummern stehen dort, wo nicht.

| Tabelle | Land | Ergebnis |
|---|---|---|
| Übernachten | Burgenland | Betrag und Alter ok; B7 |
| Übernachten | Kärnten | Betrag und Alter ok; B7 |
| Übernachten | Niederösterreich | 2026/2027 und Alter ok; B7 |
| Übernachten | Oberösterreich | B1; Alter ok |
| Übernachten | Salzburg | Beträge und Alter ok; B7, B17 |
| Übernachten | Steiermark | Verordnung und Alter ok; B17 |
| Übernachten | Tirol | Gesetz und Alter ok; Verordnungen je Verband nicht geprüft; B7 |
| Übernachten | Vorarlberg | B2, B7; Alter ok |
| Übernachten | Wien | 5 % und 8 % ohne Zwischenstufe ok; B7 |
| Zweitwohnung | Burgenland | ‚nicht gefunden‘ bestätigt; B11 |
| Zweitwohnung | Kärnten | 2026 und 2027 ok (Monatsbeträge mal 12); B8 |
| Zweitwohnung | Niederösterreich | ‚nicht gefunden‘ bestätigt |
| Zweitwohnung | Oberösterreich | ‚nicht gefunden‘ bestätigt; B1, B10 |
| Zweitwohnung | Salzburg | 2027 und Faktoren ok; 2026 nicht erneut gelesen; B4, B9 |
| Zweitwohnung | Steiermark | 10 Euro je m² ok; B4, B10 |
| Zweitwohnung | Tirol | Beträge, 30 %, Pauschale bei 2,60 ok; B10 |
| Zweitwohnung | Vorarlberg | B3, B10 |
| Zweitwohnung | Wien | ‚nicht gefunden‘ bestätigt |
| Hund | Burgenland | ok |
| Hund | Kärnten | ok |
| Hund | Niederösterreich | B13, B19 |
| Hund | Oberösterreich | Werte ok; B19 |
| Hund | Salzburg | ‚nicht gefunden‘ bestätigt; B14 |
| Hund | Steiermark | 60 bis 100, halb, 30 ok; B12, B19 |
| Hund | Tirol | ok |
| Hund | Vorarlberg | ‚nicht gefunden‘ bestätigt; B14 |
| Hund | Wien | B5, B19 |
| ORF | Burgenland | 4,60 ok, Rundung ok |
| ORF | Kärnten | 4,60 ok |
| ORF | Steiermark | 4,70 ok; eine Änderung für 2027 nicht eigens gesucht |
| ORF | Tirol | 3,10 ok |
| Bauen | Burgenland | ein Zehntel ok; B15, B16 |
| Bauen | Kärnten | Sätze und Straßenbeitrag ok; B15 |
| Bauen | Niederösterreich | Formel ok, § 39 bestätigt die Ergänzung; B19, B21 |
| Bauen | Oberösterreich | 1,45 und 0,73 ok (Betriebsgebiet halb, Gemeinde kann niedriger müssen); B6, B19 |
| Bauen | Salzburg | Viertel ok; Gehsteig nicht geprüft; B19 |
| Bauen | Steiermark | 13,04 nach heutiger Suche aktuell; B19 |
| Bauen | Tirol | 7 % ok; entsteht bei Neubau oder Vergrößerung, nicht ‚beim Bauplatz‘; B23 |
| Bauen | Vorarlberg | B16 |
| Bauen | Wien | Breiten ok; fällt bei erstmaligem Anbau an |

## Antworten auf die Fragen 2 bis 10

**2. Gefährliche Aussagen.** Zu niedrig rechnet man wegen B1, B2, B3, B5 und B6, zu hoch wegen B8, B9 und B12. ‚Nicht gefunden‘ ist mit dem Satz darunter verständlich. Wer zahlt, steht nicht da (B10). Die Suche in Landesrecht konsolidiert und in den authentischen Landesgesetzblättern (Stichworte Zweitwohnsitz, Zweitwohnungs-, Leerstands-, Wohnungsabgabe) fand für Burgenland, NÖ, OÖ und Wien nichts, auch kein Wiener Zweitwohnungsabgabegesetz. Das ist eine Stichwortsuche, kein Beweis.

**3. Text außerhalb der Tabellen.** FAG § 16 und § 17 samt Ausnahmen beim Hund sind richtig wiedergegeben. Der Satz zum Parken ist im Kern richtig. Der Hinweis zur alten Salzburger Verordnung passt zum Modul. Beim Salzburger Rundfunkabgabegesetz knüpft § 3 an die Schuld von Rundfunkgebühren nach dem RGG an (LSB40006408), die der ORF-Beitrag ersetzt hat. Das könnte man sagen. Die Daten der Abschaffung in NÖ, OÖ, Vorarlberg und Wien nennt die Seite nicht, ich habe sie nicht geprüft. Zu ‚gegen Entgelt‘ siehe B7.

**4. Lesbarkeit.** Zu lang (B23). Die Pauschale gehört in eine eigene Tabelle mit den Spalten Land, wer zahlt, Betrag, Link. Dort hat auch Platz, was B10 verlangt.

**5. CORRECTIONS.md.** Beide Berichtigungen sind richtig. § 16 Abs 1 Z 4 FAG ordnet nur ein (NOR40261443), die Liste in § 17 Abs 3 nennt Zweitwohnsitzabgaben nicht (NOR40258545). OÖ und Burgenland sind durch LOO40024551 und LBG40029031 belegt. VfGH 23. 6. 2022, E 710/2021, sieht die oö. Pauschale als Fremdenverkehrsabgabe und verlangt, dass eine Freizeitnutzung in Betracht kommt. Die Rechtssätze zu VwGH Ro 2022/13/0012 passen zum Modulkopf. LVwG OÖ und Ra 2021/13/0111 habe ich nicht gelesen. Eine VfGH-Suche zum freien Beschlussrecht (zwei Abfragen) ergab nichts. Andere Module, Fragen und Seiten mit dem alten Stand habe ich mit `git grep` nicht gefunden.

**6. Module.** Die Werte decken sich mit dem gelesenen Wortlaut bis auf B1 und B20. Einen Widerspruch zu `Naechtigungsabgabe`, `Wohnsitzabgaben` oder `GemeindeAbg` habe ich nicht gefunden. Die Übersicht ruft überwiegend die Fachfunktionen auf.

**7. Seitentest.** Er ist teils an das Modul gebunden, teils an Literale im Test, dazu Prüfsummen. Probe an einer Kopie außerhalb des Repos (nur Test ausgeführt, kein Lean): Drei Änderungen im Modul blieben unbemerkt, der Test meldete ‚OK‘.
1. Wiener Breite in `bauen_wien` 300 auf 350 (Seite: ‚3 bis 6 m‘).
2. Kärntner Wasserbeitrag in `bauen_kaernten` 27 auf 30 (Seite: 0,27).
3. In `hund_befreiungen` Burgenland zwei Befreiungsgründe gestrichen.

Lean würde eine falsche Gleichung nicht bauen. Ändert man aber Fachfunktion und Satz gemeinsam, bleibt die Seite alt. Außerdem lassen sich die Prüfsummen mit `--summen` neu erzeugen, ein vertauschter, formal gültiger RIS-Link fällt dann nicht auf.
Vorschlag: diese Werte aus dem Modul lesen.

**8. `site/steuern.json`.** Der neue Eintrag zur oö. Freizeitwohnungspauschale ist kein Doppel, Feld `land` ist gesetzt. Die Beträge ‚bei 2,60 Euro also …‘ brauchen den Hinweis aus B1, ebenso der bestehende Ortstaxe-Eintrag.

**9. Fragen.** Höchstens fünf Sätze, mit Land, in FRAGEN_GRUPPE eingetragen. Burgenland ist richtig. OÖ braucht den Vorbehalt aus B1, Kärnten ein Jahr (B8). Keinen Widerspruch zu `Fragen/Tourismusabgaben` gefunden.

**10. Navigation und Werkzeuge.** UEBERSICHT_SEITEN und FRAGEN_GRUPPE sind eingetragen, alle internen Links haben eine Quelle. Alle mit Rückgabewert 0: `stellen.py --streng` (0 Fehler), `hinweise.py --nur-fehler` (0 Fehler), `kernlogik.py`, `zitate_gate.py`, `check_sources.sh --ohne-tests`, Seitentest (40 Zeilen, 94 Zellen), `test_ris.py` (90 Tests), `doppelte-saetze.py`. Der Worktree ist danach unverändert.

## Zusammenfassung

| Klasse | Zahl |
|---|---|
| K1 | 6 |
| K2 | 11 |
| K3 | 3 |
| K4 | 3 |

* B1 (K1): OÖ Ortstaxe und Pauschale ohne Anhebungsverordnungen.
* B2 (K1): Vorarlberg, 3,80 ist nicht der heutige Höchstbetrag.
* B3 (K1): Vorarlberg, Zweitwohnungs-Höchstbeträge sind nur Ausgangswerte.
* B4 (K1): ‚ab 26‘ statt ‚mehr als 26 Wochen‘.
* B5 (K1): Wien, Hundebeträge gelten nur für den ersten Hund.
* B6 (K1): OÖ, 95 Euro ist kein fester Satz.
* B7 (K2): Befreiungen wegen Dauer und Beruf fehlen.
* B8 (K2): Kärnten, Pauschale 2026 nur für November und Dezember.
* B9 (K2): Salzburg, 50-%-Deckel fehlt.
* B10 (K2): wer zahlt und Ausnahmen fehlen.
* B11 (K2): Burgenland, Indexierung und Mobilheime fehlen.
* B12 (K2): Steiermark, Verdopplung nur bei Nachweispflicht.
* B13 (K2): NÖ, ‚mindestens‘ fehlt.
* B14 (K2): Assistenzhunde in Salzburg und Vorarlberg.
* B15 (K2): Anschlussbeiträge und Stellplatzabgabe fehlen.
* B16 (K2): Bauen Burgenland und Vorarlberg unvollständig.
* B17 (K2): Kurabgabe und Kurbezirke fehlen.
* B18 (K3): Seitentest mit blinden Stellen.
* B19 (K3): RIS-Links fehlen.
* B20 (K3): Schwächen in den Modulen.
* B21 (K4): Bauklassenkoeffizient.
* B22 (K4): uneinheitliches ‚nicht gefunden‘.
* B23 (K4): lange Zellen, Formeln, Anrede.

**Urteil: nicht reif.**

## Erledigung

Stand 26. 12. 2026. Jeder Befund wurde am Wortlaut nachgelesen. Die drei geänderten Module bauen mit `--wfail`. Keines steht auf einer Prüfungsseite, Schnappschüsse sind nicht betroffen.

Mutation (`ooeOrtstaxe`, `bgldPauschale`, `bgldMobilie`, `vbgPauschale`): 13 gültige Mutanten, 12 getötet, 1 Überlebender ohne Unterschied im Verhalten (`bgldMobilie` mit Fläche 1 statt 0: beide liegen bis 100 m² und geben denselben Betrag).

| Befund | Erledigung |
|---|---|
| B1 | Trifft zu (LOO40026868, LOO40025667, Tiroler Verordnungsblatt). Seite, Frage, `steuern.json` und Test sagen ‚mehr in vielen Gemeinden‘; `ooeOrtstaxe` hat die Verordnung als Eingabe; neu `ooe_pauschale_mit_verordnung`, `naechtigung_verordnung`. Niederösterreich: keine Verordnung gefunden. Kärnten und Burgenland: nur Indexanpassung. Salzburg: der Ort legt den Betrag ohnehin fest. |
| B2, B3 | Trifft zu. ‚Ausgangswert …, seither jährlich angepasst, heute höher‘. Der heutige Wert wurde im RIS nicht gefunden. |
| B4 | ‚mehr als 26 Wochen‘. |
| B5 | Erster und weiterer Hund, Listenhunde ab 2027, aus `HAG.Hundeabgabe` gelesen. |
| B6 | Landessatz, von dem die Gemeinde abweichen kann. |
| B7 | Liste je Land unter der Tabelle. Dazu, im Review nicht genannt: Kärnten beruflich mehr als zwei Nächte, Oberösterreich nach 60 Nächten. Diese Dauergrenzen sind Seitentext, nicht modelliert. |
| B8 | ‚ab 2027‘; die Kärntner Frage nennt das Jahr. |
| B9 | Halbierung steht in der Salzburger Zelle. |
| B10, B23 | Eigene Tabelle zur Pauschale mit ‚wer zahlt‘; Satz zum Zahlen und zu Ausnahmen; kürzere Zellen. |
| B11 | Indexierung trifft zu (`bgldPauschale` nur für 2026). Mobilheime und Boote: **nicht** 350 Euro. § 22 Abs 4 verweist auf ‚Abs. 3 Z 2‘, das sind in der heutigen Zählung 150 Euro (`bgld_mobilie`). |
| B12 bis B14 | Einschränkung in die Zelle; Salzburg und Vorarlberg nennen Assistenzhunde (nach § 17 Abs 3 Z 2 FAG 2024, nicht aus dem Hundemodul: dort ist die Liste leer, weil kein Landesgesetz gefunden wurde). |
| B15 | Satz mit Links auf Kanal, Wasser und Ausgleichsabgaben. |
| B16, B17 | 30 m und ‚mal Beitragssatz‘; Kurabgabe und Salzburger Kurbezirke. |
| B18 | Werte werden aus dem Modul gelesen; die drei Proben werden erkannt. |
| B19 | Links ergänzt; fehlende Nummern samt Hash in `stand/`. Verordnungsblatt und Wiener Verordnung (PDF) führt `stand/` nicht. |
| B20 | `ooeMusterWohnung` mit benannten Feldern; `vbgPauschale` gibt `nein` oder `offen`; Steiermark über `stmkPauschale`; `@nicht-modelliert` bei `sbgRahmen` ergänzt, § 11 SNAG vollständig zugeordnet. |
| B21, B22 | Bauklassenkoeffizient; einheitlich ‚kein Landesgesetz gefunden‘. |

Nachgeholt, was beim Review nicht geprüft war: Salzburg Gehsteigbeitrag § 6 (LSB40002239), eine Tiroler Verbandsverordnung (Seefeld), LVwG OÖ 451403/7 und VwGH Ra 2021/13/0111; die Aussage zu letzterem war zu weit und ist im Modulkopf neu gefasst.

Offen: heutige Vorarlberger Beträge; weitere Tiroler und oberösterreichische Anhebungsverordnungen.
