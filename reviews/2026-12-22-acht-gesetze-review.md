# Review PR #1254: HG 2005, IntG, Stmk. FischG 2000, TÄG, ZTG 2019, LTWO Salzburg/Tirol/Kärnten

Geprüft: Stand des Branches nach Einmergen von main. Nur gelesen; kein Build, kein Gate, keine Mutation. Normtexte aus dem RIS (22. 12. 2026).

## Ergebnis

| Klasse | Zahl |
|---|---|
| K1 (falsches Rechtsergebnis) | 1 |
| K2 (unehrlicher Typ, Umkehrschluss, Widerspruch) | 4 |
| K3 (fehlende Prüfung) | 7 |
| K4 (Text) | 6 |

Vor dem Merge zu beheben: 1 bis 5. Die Dokumentnummern und die Gesetzesseiten (7, 11, 12) sind Pflichten des Projekts.

## Befunde

### 1 (K1) Kärnten: Stichtag für Hauptwohnsitz und Ausschluss ist geregelt, das Modell sagt „offen“
`AustrianLawLean/KtnLWO/Wahlrecht.lean:11, 83, 114` (`wohnsitzWaehlbar`, `ausschluss`, `ktn_zuzug_offen`, `ktn_ausschluss_endet_vor_wahl_offen`, Annahmen 2 und 4), `Fragen/Landtagswahl.lean:66` (`frage_ktn_zuzug_nach_stichtag_offen`).

Der Kopf sagt „§ 1 (Stichtag) wurde nicht gelesen“. K-LTWO § 1 Abs 2 letzter Satz (`LKT40021234`, geltend), wörtlich:
„Nach dem Stichtag bestimmen sich die in den §§ 9, 10, 12 und 24 dieses Gesetzes festgesetzten Fristen sowie die Voraussetzungen des Wahlrechts (§ 17 Abs. 1) und der Wählbarkeit (§ 39).“

Wer erst nach dem Stichtag nach Kärnten zieht, ist also nicht wählbar. Die Frage antwortet Laien „Offen“, richtig ist „Nein“. Ebenso beurteilt sich der Ausschluss nach dem Stichtag.

Vorschlag: § 1 in Stand und Kopf aufnehmen; Hauptwohnsitz und Ausschluss nach dem Stichtag; Sätze, Frage, Annahmen (2) und (4) berichtigen. Das Alter bleibt am Wahltag (§ 39: „am Tag der Wahl das 18. Lebensjahr vollendet haben“). Die Aussage im PR-Text, die Zeitpunkte seien in Kärnten offen, ebenfalls streichen. Salzburg: § 4 LTWO bestimmt nicht, welcher Zeitpunkt für den Hauptwohnsitz gilt. § 37 Abs 1 Satz 1 („am Stichtag die österreichische Staatsbürgerschaft besitzen, in einer Gemeinde des Landes Salzburg ihren Hauptwohnsitz haben und am Tag der Wahl …“) legt sprachlich nahe, dass „am Stichtag“ auch den Hauptwohnsitz meint; „offen“ ist dort vertretbar, aber zu prüfen.

### 2 (K2) Salzburg und Tirol: vom Wahlrecht Ausgeschlossene sind „wählbar“
`SbgLTWO/Wahlrecht.lean:118` und `TirLTWO/Wahlrecht.lean:87` (`waehlbar`) lesen das Feld `wahlrechtAusgeschlossen` nicht. Mit `wahlrechtAusgeschlossen := true` und leerer Urteilsliste ergibt `waehlbar` den Wert `.ja`.

Salzburg L-VG Art 6 Abs 3 (so im Projekt zitiert, `Landesverfassung/Wahlrecht.lean`): „Wählbar sind alle Wahlberechtigten gemäß Art 6 Abs 2 Z 1, die am Tag der Wahl das 18. Lebensjahr vollendet haben.“
Tiroler Landesordnung Art 17 Abs 3 (ebenso): „Zum Landtag wählbar ist jeder nach Abs. 2 lit. a zum Landtag Wahlberechtigte, …“

§ 37 LTWO Salzburg und § 3 TLWO selbst nennen den Ausschluss vom Wahlrecht nicht; die Bedingung folgt aus der Verfassung. Praktisch trifft der Ausschluss vom Wahlrecht meist mit dem von der Wählbarkeit zusammen.

Vorschlag: `!p.wahlrechtAusgeschlossen` als notwendige Bedingung (bzw. den vorhandenen Baustein der Landesverfassungen verwenden), Negativbeispiel dazu.

### 3 (K2) Kärnten: die alte Fassung des § 39 liegt im RIS vor
`KtnLWO/Wahlrecht.lean:46` („Diese Fassung liegt nicht vor“), `:88-89`, `ktn_alte_tat_offen`.

`LKT40009467` (Abfrage `ris.py --land Kärnten --datum 2016-06-01 "Kärntner Landtagswahlordnung" § 39`): „Wählbar sind alle Männer und Frauen, die am Stichtag die österreichische Staatsbürgerschaft besitzen, am Tag der Wahl das 18. Lebensjahr vollendet haben, in Kärnten den Hauptwohnsitz im Sinne des Art. 6 Abs. 3 B-VG haben und nicht durch ein inländisches ordentliches Gericht wegen einer oder mehrerer mit Vorsatz begangener strafbarer Handlungen zu einer mehr als einjährigen Freiheitsstrafe rechtskräftig verurteilt worden sind. […]“ Abs 2: „Der Ausschluss von der Wählbarkeit tritt ferner nicht ein, soweit das ordentliche Gericht die Strafe bedingt nachgesehen hat.“

Alte Taten sind damit entscheidbar (zwei Monate unbedingt: kein Ausschluss; das Modell sagt „offen“). Vorschlag: alte Fassung modellieren oder wenigstens den Satz im Kopf berichtigen und die Fundstelle nennen.

### 4 (K2) IntG: Beispiel behauptet einen Anspruch im Jahr 2005
`IntG/Zielgruppen.lean:270` (`alter_grenze_beidseitig`, in der Modultabelle beworben): `deutschkursParagraph4 beispielAsyl ⟨2005, 6, 1⟩ = .ja`. 2005 gab es das IntG nicht (BGBl I 68/2017; § 4 in geltender Form seit 1. 1. 2020), und der Status der Beispielperson ist von 2016. Ebenso `zu_jung_trotz_offen_nein` (`:308`). `:166` sagt „Stichtage der Beispiele: 2026“, was nicht stimmt.

Vorschlag: Geburtsdatum der Beispielperson so wählen, dass die Altersgrenze 2026 liegt, und die zeitliche Grenze im Kopf nennen.

### 5 (K2) TÄG: eine Wertung steckt in einem Bool
`TAeG/Berufsberechtigung.lean:106` (`nachweisVertrauenswuerdigkeit : Bool`). § 6 Abs 4 Satz 1: „In den Bescheinigungen gemäß Abs. 2 Z 2 darf keine Verurteilung enthalten sein, die eine verlässliche Berufsausübung nicht erwarten lässt.“ Ob eine Verurteilung das nicht erwarten lässt, ist eine Wertung; die Sprachkenntnis wird richtig so behandelt. „Nicht modelliert“ nennt nur die „Inhalte der Strafregisterbescheinigung“.

Vorschlag: zweite Eingabe als `Wertung`.

### 6 (K3) IntG: Übergangsrecht des NAG fehlt
`IntG/Vereinbarung.lean:381-402` (`Modul1Nachweis`, `modul1Erfuellt`). NAG § 81 Abs 36 (`NOR40278009`): „Das Modul 1 der Integrationsvereinbarung gemäß § 9 IntG gilt als erfüllt, wenn Drittstaatsangehörige das Modul 1 der Integrationsvereinbarung gemäß § 14a in der Fassung vor dem Bundesgesetz BGBl. I Nr. 68/2017 vor dem Zeitpunkt des Inkrafttretens des Bundesgesetzes BGBl. I Nr. 68/2017 erfüllt haben oder von der Erfüllung ausgenommen waren.“ Dazu Abs 37, 38 und 43 (Übergangsfristen, Weiterwirken, Pflicht erst mit der ersten Verlängerung). VwGH Ra 2023/22/0145 nennt § 81 Abs 36.

Kein falscher Verzug, weil bei Erteilung vor dem 1. 10. 2017 höchstens „offen“ herauskommt. `modul1Erfuellt` sagt für diese Personen aber „nein“, und „Nicht modelliert“ nennt § 81 NAG nicht.

Vorschlag: Eingabe „Modul 1 nach § 14a NAG alt erfüllt oder ausgenommen“ oder ausdrücklich unter „Nicht modelliert“ und `modul1Erfuellt` entsprechend beschränken.

### 7 (K3) Zitierte und modellierte Bestimmungen ohne Stand
`verify/hash_gate.py` läuft durch, prüft aber nur, was in `stand/` steht. Es fehlen:
* IntG § 16c (`NOR40214351`), modelliert in `anwendbar4bis6`. Die Behauptung im PR, die Nummer fehle, lässt sich beheben (`ris.py gesetz "Integrationsgesetz" --gesetzesnummer 20009891 --text`).
* IntG § 27 (`NOR40214346`): Grenze 1. 10. 2017 und § 27 Abs 7.
* HG § 80 (`NOR40282034`): § 80 Abs 20 Z 6, Parameter `zulassungAbWs2022`.
* K-LTWO § 1 (`LKT40021234`) und Art. XV der Novelle 25/2017 (`LKT40021295`).
* Stmk. FischG § 9 in der bis 31. 8. 2026 geltenden Fassung (`LST40035343`), auf der die Beträge 2026 beruhen (falls das Standformat historische Fassungen zulässt).

### 8 (K3) HG: Stichtag und Semesterzahl werden nicht gekoppelt
`HG/Erloeschen.lean:237` (`erloeschenStichtag`): `s j` (Stichtag) und `semester` sind unabhängig; gezählt werden alle Leistungen bis zur Nachfrist des angegebenen Semesters. § 63a stellt auf die ersten vier Semester ab. Wer die Nachfrist eines späteren Semesters eingibt, bekommt Leistungen aus Semester 5 und später angerechnet und damit „erlischt nicht“. Vorschlag: Stichtag aus dem Zulassungssemester ableiten oder die Voraussetzung im Docstring und als Annahme nennen.

### 9 (K3) TÄG: Übergangsbestimmung nicht genannt
§ 43 Abs 1: „Personen, die nach den bis zum Inkrafttreten dieses Bundesgesetzes geltenden Vorschriften zur Ausübung der Veterinärmedizin berechtigt waren, behalten diese Berechtigung im bisherigen Umfang bei. Die Eintragung in die Tierärzteliste ist von Amts wegen vorzunehmen.“
`ohne_eintragung_nicht_befugt` gilt für jede Eingabe, also auch für diese Personen. Vorschlag: im Kopf und am Satz nennen (Inkrafttreten 1. 6. 2021, § 42 Abs 1).

### 10 (K3) ZTG: Kurzarbeit unter der halben Zeit wird nicht gezählt
`ZTG/Befugnis.lean:104` (`Praxisblock.gewicht`). § 6 Abs 5: „Praktische Betätigung gemäß Abs. 1, die in Kurzarbeit erbracht wurde, wird verhältnismäßig zur tatsächlich geleisteten Arbeitszeit angerechnet.“ Abs 5 nennt keine Untergrenze; das Modell unterscheidet Kurzarbeit nicht und gibt unter 50 % „offen“. Vorschlag: Feld `kurzarbeit`, oder die Lesart (Abs 1 Satz 3 begrenzt auch Abs 5) als Annahme ausweisen.

### 11 (K3) Gesetzesseiten fehlen
Von den Gesetzen des PR hat nur das Stmk. Fischereigesetz eine Seite. Es fehlen (Kurzbezeichnung wie im Stand bzw. im Werkzeug; vor dem Eintragen mit dem RIS abgleichen):
* Bund (`site/gesetze/liste.json`): HG (20004626), IntG (20009891), TÄG (20011642), ZTG 2019 (20010625).
* Länder (`site/gesetze/land/`): LTWO 1998 (Salzburg, 10001107), TLWO 2017 (Tirol, 20000686), K-LTWO (Kärnten, 20000022), Schonzeiten und Mindestfanglängen von Wassertieren (Steiermark, 20000321).

Dazu Gliederung und Unterseiten, wo mehr als 60 Bestimmungen (Muster: Commit 1e175ea4). `gesetze_gliederung.py pruefen` nennt die vier Landesvorschriften als „HINWEIS“; die Bundesgesetze meldet es nicht.

### 12 (K3) `THEMA_GESETZ`: vier Verzeichnisse fehlen
`site/build.py`: `KtnLWO`, `LTWO`, `SbgLTWO`, `TirLTWO` sind nicht eingetragen; ihre Module fallen unter „Weitere“. Thema 7 (bei NRWO). HG, IntG, StmkFischG, TAeG, ZTG sind eingetragen (HG 2, IntG 7, StmkFischG 4, TAeG/ZTG 5).

### 13 (K4) Wahlzahl und Restteilung nachgebaut
`LTWO/Mandate.lean:61-77` definiert eigene Funktionen; `wahlzahlInJedemFall` und `sitze` entsprechen `NRWO/Mandatsverteilung.lean:107-112` (`wahlzahl`, `regionalMandate`). Vorschlag: wiederverwenden oder die Gleichheit als Satz zeigen. Die Hürde (5 % gegen 4 %) ist zu Recht eigen.

### 14 (K4) Tirol, Auslandsösterreicher: Antrag nicht erwähnt
`Fragen/Landtagswahl.lean:42-51`: „Ja, sie ist wahlberechtigt“ ohne den Hinweis, dass die Eintragung in die Wählerevidenz für Wahlberechtigte im Ausland einen Antrag braucht (TLWO § 17 Abs 2, `LTI40055499`: „In die Wählerevidenz für Wahlberechtigte im Ausland sind auf Antrag österreichische Staatsbürger einzutragen, …“; dort auch: letzter Hauptwohnsitz in Österreich, noch im Ausland). Ein Halbsatz genügt.

### 15 (K4) IntG-Fragen ohne Hinweis auf die Folgen
`Fragen/Integration.lean:28-40, 74-90` (`frage_modul1_frist`, `frage_strafe_modul1`) nennen nur die Geldstrafe. Dass Nichterfüllung aufenthaltsrechtliche Folgen haben kann (Verlängerung des Titels, § 52 Abs 4 Z 5 FPG), steht nur unter „Nicht modelliert“ der Module. Für Betroffene ist das die schwerere Folge; ein Vorbehaltssatz in der Antwort fehlt.

### 16 (K4) Fall Integrationspflicht, Person B: B1-Pflicht fehlt
`Faelle/Integrationspflicht.lean:29, 102`: „Bezöge er Sozialhilfe …“ nennt Deutschkurs, Wertekurs und Mitwirkung, nicht die B1-Integrationsprüfung nach § 16c Abs 1, die nicht modelliert ist. Vorschlag: einen Satz ergänzen.

### 17 (K4) Zwei unvollständige bzw. verunglückte Sätze
* `Fragen/Integration.lean:53`: „Ein Schulabschluss auf Maturaniveau … würde allerdings genügen“; § 9 Abs 4 Z 3 erfasst auch den Abschluss einer berufsbildenden mittleren Schule.
* `Faelle/Mindeststudienleistung.lean:15`: „Bei den Beiträgen des Wintersemesters 2026/27 meldet sie die Fortsetzung am 20. Oktober 2026“ ist unverständlich (gemeint etwa: „Die Fortsetzung für das Wintersemester 2026/27 meldet sie am …“).

### 18 (K4) Rechtsprechungsangabe ZTG
`ZTG/Befugnis.lean` nennt 0 Treffer für „Ziviltechnikergesetz“. Die Abfrage mit der Norm „ZTG §6“ (VwGH) findet Rechtssätze zu § 6 ZTG 1958 (1158/75, 2851/51; 96/16/0176 betrifft ein anderes „ZTG“). Sie zu älterem Recht zu erwähnen oder die Abfrage genauer anzugeben, genügt.

## Antworten zu den Prüfpunkten

**2 Übergangsrecht.** IntG: § 28 Abs 1 (Altfälle vor 2015) und Abs 5 modelliert, 1. 10. 2017 führt zu „offen“; NAG § 81 fehlt (6), § 16c seit 1. 6. 2019 nur als Annahme, Beispiel 2005 (4). HG: § 80 Abs 20 Z 6 richtig modelliert, ohne Stand (7). K-LTWO: Art. XV Abs 2 der Sache nach richtig, alte Fassung vorhanden (3). Salzburg: § 37 gilt laut § 113 Abs 3 seit 1. 1. 2018; eine Übergangsregel für ältere Taten fand sich in §§ 111a bis 113 nicht (siehe „Nicht geprüft“). Tirol: § 77 enthält keine für die modellierten Fragen. TÄG: § 43 fehlt (9). ZTG: § 117 Abs 1 bis 4 berühren die Verleihung neuer Befugnisse nicht, Abs 5 ist als nicht modelliert genannt. Schonzeiten-Verordnung: §§ 3, 4 (in Kraft 28. 12. 2000), Stmk § 30 Abs 9 richtig gelesen.

**3 IntG.** §§ 3 bis 6, 9 bis 12, 14, 16a, 23, 28 stimmen mit dem geltenden Text: Frist 24 Monate, Verlängerung bis zwölf Monate nur mit Bescheid, Ausnahmen (Unmündige, Gesundheit mit zwei Maßstäben), Gleichstellung von Nachweisen, Strafrahmen des § 23 (500; 500 bis 2 500; 1 000; 1 000 bis 5 000 Euro mit Ersatzfreiheitsstrafen) richtig. § 16c Abs 2 modelliert, Abs 1 nicht (ausgewiesen). Offene Punkte: 4, 6, 7, 15, 16. § 28 Abs 7 ist als nicht modelliert ausgewiesen.

**4 Landtagswahlen.** Alter 16/18 am Wahltag richtig; Staatsbürgerschaft, Auslandsregel (Salzburg, Tirol zehn Jahre; Kärnten keine) stimmen. Ausschluss: mehr als sechs Monate unbedingt, mehr als ein Jahr bedingt, §§ 304 bis 307b StGB mehr als sechs Monate; nur durch Gericht. Hürde 5 % oder Grundmandat richtig. Nachrechnung (1 000 Stimmen, 3 Mandate): Tirol W = aufgerundet 1000/3,5 = 286; Salzburg/Kärnten W = 334. Parteien 400/310/290: Tirol 1/1/1, Salzburg/Kärnten 1/0/0 (zwei Restmandate ins zweite Verfahren). Glatte Fälle: 300/3 → 101, 350/3,5 → 100. Offen: 1, 2, 3, 13, 14. Die Haftregel des Art 6 Abs 4 B-VG ist nicht modelliert.

**5 HG.** §§ 44, 51, 52, 55, 56, 59, 63a stimmen mit dem Text: 16 ECTS in vier Semestern, für ab WS 2022/23 Zugelassene, anerkannte Leistungen nur, wenn in den Semestern erbracht. Der Satz `erloeschenMindest_wie_ug` vergleicht nur die Entscheidungsfunktion (in `site/befunde.md` so gesagt). Offen: 7, 8. `pauschalHoechstmass` prüft „facheinschlägig“ nicht (ausgewiesen).

**6 TÄG/ZTG.** Die Erfordernisse der §§ 5, 6 TÄG und §§ 4, 5 ZTG sind vollständig abgebildet bis auf 5; notwendige Bedingungen ergeben kein „besteht“; Dienstleistung und § 5 Abs 3 TÄG sind „nicht modelliert“; Staatsangehörigkeit ohne Fall des § 4 Abs 1 ergibt „offen“. Offen: 5, 9, 10. Die Fristbeispiele (22. 12. 2026; Pfingsten 2027) stimmen.

**7 Fischerei.** §§ 9, 10, 12, 26, 26a und die Tabelle der Verordnung stimmen für alle 18 modellierten Arten (Zeiten und Maße einzeln verglichen). Jahreswechsel und Grenztage richtig; Verfall nach § 26a Abs 1 richtig; die Wechselwirkung mit der Ausnahme unter 14 ist ausgewiesen. Gastkarte: beide Lesarten richtig gerechnet. Beträge stimmen mit `LandesAbg/JagdFischerei` überein. Kein Befund außer dem Stand (7) und der Seite (11).

**8 Fragen und Fälle.** Im Kern verständlich und mit Vorbehalten. Falsch: `frage_ktn_zuzug_nach_stichtag_offen` (1). Zu knapp für Betroffene: 15, 16, 14. Die Studienabbruch-Folge (Erlöschen, Neuzulassung) ist im Fall richtig dargestellt.

**9.** Keine stillen Voreinstellungen bei Tatsachen gefunden; `behindert : Wertung := .offen` (Fischerkarte) ist offen voreingestellt. „ja“ trotz fehlender notwendiger Bedingung: 2. Unnötig offen: 1, 3, 10. Freie Tage bei Fristen sind offen gehalten.

**10 Einordnung.** `verify/test_ris.py` (88 Tests) und `verify/test_gesetze.py` (58 Tests) grün, `verify/hash_gate.py` ohne Meldung; die Dokumentnummern im Stand der geprüften Gesetze stehen alle in der geltenden Liste. Lücken: 7, 11, 12. `site/befunde.md`: die neuen Einträge sind richtig und verständlich, so weit hier nachgerechnet.

**11 Rechtsprechung.** IntG: die zitierten VwGH-Entscheidungen (Ra 2024/22/0102, Ra 2023/22/0145, Ra 2021/21/0252, Ra 2020/21/0185) mit `--text` gegengelesen, Wiedergabe passt; Ra 2026/01/0063 in der Trefferliste. Wahlordnungen: VfGH mit `--entscheidungstexte` fünf Wahlanfechtungen (u. a. WI1/2022 zur Tir LWO 2017 § 32), keine nach den Normlisten zu den modellierten Paragraphen; die Texte wurden nicht gelesen. HG: BVwG hat Entscheidungen zu § 59 (u. a. W129 2269897-3, W203 2191342-1); die Köpfe nennen nur VwGH und VfGH, das ist nicht falsch. TÄG: VwGH „Tierärztegesetz §6“ 0 Treffer. ZTG: siehe 18. Fischerei: LVwG-Suche „Schonzeit“ ein Treffer zum JagdG, nichts zu § 12.

**12 Werkzeuge.** `stellen.py --streng`: 0 Fehler, 0 Warnungen. `zitate.py --offline`: kein nicht gefundenes Zitat in Dateien dieses PR (die Fehlermeldungen betreffen andere Dateien; viele Dokumente liegen nicht im Zwischenspeicher und wurden daher nicht geprüft). `hinweise.py`: zwei Hinweise im PR (`LTWO/Ausschluss.lean:149` Name, `SbgLTWO/Wahlrecht.lean:9` „GeltendeFassung“ als unbekannter Name). `kernlogik.py`: 0 harte Verstöße. Keine lokalen Pfade in den geänderten Dateien.

## Definitionen, die eine Mutation brauchen (nach den Korrekturen)
`KtnLWO.waehlbar`/`ausschluss` (Stichtag), `SbgLTWO.waehlbar` und `TirLTWO.waehlbar` (Ausschluss vom Wahlrecht), `LTWO.wahlzahlTirol`, `wahlzahlInJedemFall`, `huerdeErfuellt`, `Ausschluss` (Grenzen 6/12 Monate), `HG.erloeschenMindest` (16, vier Semester) und `erloeschenStichtag`, `IntG` `fristEnde`, `verzug` (Grenze 1. 10. 2017) und `anwendbar4bis6`, `ZTG.Praxisblock.gewicht` (50 %) und `innerhalbDreiJahre`, `TAeG.ergebnis` (Reihenfolge), `Schonzeit.enthaelt`, `sperreZ2`.

## Nicht geprüft
* Build, Gate, Axiome, Mutationen (Vorgabe).
* Höchstsatz-Verordnung nach § 14 Abs 3 IntG (`frage_kostenbeteiligung` nimmt an, es gebe keinen Höchstsatz).
* Ob eine Verordnung nach § 9 Abs 5a Stmk. FischG für 2027 kundgemacht ist.
* Übergangsrecht der Salzburger Novelle zu § 37 außerhalb der §§ 111a bis 113 (Übergangsartikel der Novelle selbst).
* Volltexte der VfGH- und BVwG-Treffer; die Befunde im Kopf von `LTWO/Mandate.lean` zu G 266/94.
* Die mitgelieferten Berichte unter `reviews/` nur stichprobenweise.
