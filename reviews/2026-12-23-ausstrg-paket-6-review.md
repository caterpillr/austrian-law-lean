# Review AußStrG Paket 6 (§§ 143 bis 164)

Hinweis: Bericht eines KI-Agenten, 23. Dezember 2026. Inoffiziell, keine Rechtsauskunft.

Ergebnis: nicht mergefähig ohne Korrekturen. Die Befunde 1 bis 6 geben falsches Recht wieder. Nichts gebaut, keine Mutation, kein Gate (VM-Last). RIS-Abfragen mit 3 s Pause, weil Vorfassungen und Volltexte zu lesen waren.

## Befunde

### Klasse 1: falsches Recht

1. **§ 153 Abs 1, p153/abs1/satz1**, `AussStrG/AbhandlungUnterbleiben.lean:81`. Das Modell antwortet `offen`, sobald Eintragungen erforderlich sind und der Wert höchstens 5 000 Euro beträgt oder die Rechtsnachfolge von Gesetzes wegen eintritt. Richtig ist in diesen Fällen `nein`.
   * Die ErläutRV 688 BlgNR 25. GP (gelesen, ‚Zu § 153 AußStrG‘) begründen nur zwei Änderungen: das neue Glied für fremdes Recht mit Rechtsübergang ex lege und die Valorisierung des Betrags. Am Eintragungserfordernis beim Wert (Vorfassung: „nicht den Wert von 4 000 Euro und sind keine Eintragungen“) sollte sich nichts ändern.
   * OGH 2 Ob 83/19y (neue Fassung) gibt den Satz so wieder: »000 EUR nicht übersteigen, keine Eintragungen in die öffentlichen Bücher erforderlich sind«.
   * Beim Glied ‚von Gesetzes wegen‘ steht die Bedingung unmittelbar dabei. Bei Aktiven über 5 000 Euro mit Eintragung führt daher keine Lesart zum Unterbleiben, das Modell sagt `offen` (Test `900000 true true false`). Feststehend schlägt offen.
   * Die als Stütze genannten 4 Ob 73/08a und 8 Ob 15/14k betreffen den alten Text mit 4 000 Euro.
   * Folgebereinigung: Satz `ausstr_klammerung_offen`, `ausgang`, `frage_kleiner_nachlass` samt Antworttext, `GKTG/Amtshandlungen` (Kopf und Satz), Berichtstabelle. Das bisher veröffentlichte ‚unterbleibt‘ bei bis 5 000 Euro mit Eintragung war falsch; die Korrektur lautet ‚unterbleibt nicht‘. Literatur wurde nicht gelesen.
2. **§ 154 Abs 2 Z 1, p154/abs2/z1**, `AussStrG/ZahlungsStatt.lean:103` und `:107`. Zwei der sechs Ränge sind falsch beschrieben. § 47 Abs 2 IO nennt als Z 3 „der von Dritten erlegte Kostenvorschuß, soweit er zur Deckung der Kosten des Insolvenzverfahrens benötigt wurde“, nicht vom Verwalter vorgeschossene Beträge. Z 5 sind „Beendigungsansprüche der Arbeitnehmer“, nicht ‚Rückforderungen aus Vorschüssen nach dem Insolvenzrechtsänderungsgesetz‘; diese Beschreibung ist erfunden.
   * Richtig: Feld `sicherungsfonds` umbenennen, beide Texte nach dem Wortlaut; bei Z 4 und 5 ergänzen: soweit nicht nach dem IESG gesichert.
3. **§ 157 Abs 2 Satz 2, p157/abs2/satz2**, `AussStrG/Erbantrittsverfahren.lean:153`. `bedenkzeitZulaessig 365 false .nein = .ja`: Eine Bedenkzeit ist ohne erhebliche Gründe zulässig, wenn `verlaengert` falsch ist. Der Text verlangt für jede Bedenkzeit „Aus erheblichen Gründen“; den Parameter `verlaengert` kennt er nicht. Die alte Funktion verlangte den Grund, die Änderung fehlt in der Tabelle der geänderten Ergebnisse.
4. **§ 162 Satz 2, p162/t1/satz2**, `AussStrG/Erbrechtsfeststellung.lean:148`. Das Modell sagt, § 162 regle die Rechtsmittelinstanzen nicht (`.nichtGeregelt`; Befund im Kopf: ‚nur für die erste Instanz‘). § 6 Abs 2 behält § 162 gerade für Rekurs und Revisionsrekurs vor („weiters – vorbehaltlich des § 162 – in Verlassenschaftsverfahren“; so auch OGH 2 Ob 45/26w). § 162 spricht vom „Verfahren über das Erbrecht“ ohne Einschränkung auf eine Instanz. Im Erbrechtsstreit ist also auch im Rechtsmittel der Notar nicht vertretungsbefugt.
5. **§ 153, Doc-Texte**, `AussStrG/AbhandlungUnterbleiben.lean:73` und `:92`. Als Beispiel für ‚von Gesetzes wegen‘ steht der Eintritt nach § 14 WEG; die ErläutRV 688 meinen fremdes Recht mit Rechtsübergang ex lege, und ein Anwachsen nach § 14 WEG braucht eine Grundbuchseintragung. Zu Abs 2 steht ‚Hat der Gerichtskommissär mit Bestätigung zu ermächtigen‘ und ‚offenkundig berufen‘; der Text sagt „so hat das Gericht“ und „nach der Aktenlage bescheinigt“.
6. **§ 160a, p160a/t1**, `AussStrG/Erbantrittsverfahren.lean:254` (Doc-Text). ‚Einwände gegen die Erbberechtigung … oder gegen den Berufungsgrund bei Ausstellung eines Europäischen Nachlasszeugnisses (Art. 59 Abs. 3)‘ ist falsch. Art 59 Abs 3 EuErbVO betrifft die in einer öffentlichen Urkunde beurkundeten Rechtsgeschäfte, nicht das Nachlasszeugnis; die zweite Alternative sind Einwände gegen den Erbrechtstitel bei fremdem Erbstatut.

### Klasse 2: fehlende Stelle oder unehrlicher Ergebnistyp

7. **§ 143 Abs 1**, `AussStrG/Todesfallverfahren.lean:123`. `einleitung` gibt bei `.sonst` stets `vonAmtsWegen`, auch wenn Österreich international unzuständig ist. OGH 2 Nc 27/15s: Eine Todesfallmitteilung mit Wohnort in einem anderen Mitgliedstaat »ist kein Anlass für ein Tätigwerden«; § 143 Abs 1 (dort noch als § 142 Abs 1 bezeichnet) setze inländische Gerichtsbarkeit voraus. Richtig: Zuständigkeit als Eingabe oder ausgewiesene Annahme. Der Rechtssatz (RS0130664) wird nur für § 147 Abs 4 verwertet.
8. **§ 144 Abs 1**, `Todesfallverfahren.lean:164`. Bei schriftlicher Abhandlungspflege und bei dritter Stelle ist das Ergebnis immer `offen`, auch nach Fristende. Verspätet ist nach jeder Lesart `nein`. Bei schriftlicher Abhandlungspflege ist die Eingabe nach § 3 Abs 1 GKoärG „unmittelbar dem Gericht“ vorzulegen, also dort rechtzeitig `ja`.
9. **§ 157 Abs 3 Satz 2**, `Erbantrittsverfahren.lean:170`. Bei Säumnis des gesetzlichen Vertreters wird die schutzberechtigte Person fest als ‚nicht zugezogen‘ ausgegeben. Ob Satz 1 neben der Sonderregel des Satzes 2 gilt, sagt der Text nicht ausdrücklich; bisher stand hier nur die Verständigung. Keine Entscheidung dazu gefunden (zwei Volltextsuchen). Richtig wäre `offen` oder eine benannte Lesart.
10. **§ 157 Abs 2 Satz 2**, `Erbantrittsverfahren.lean:153`. ‚366 Tage offen‘ ist keine Rechtsfrage: Das Jahr ist mit Beginn- und Enddatum nach dem Kalender zu rechnen (§ 902 ABGB, § 125 ZPO). Die Funktion braucht Daten statt einer Tageszahl.
11. **Fehlende Rechenstellen trotz Zuordnung:** § 156 Abs 1 Satz 1 (Kuratorentscheidung von Amts wegen oder auf Antrag; `kurator156` liest nur den Aufenthalt, `:112`); § 161 Abs 1 Satz 1 (Abweisung der übrigen Erklärungen); § 163 Abs 2 Satz 1 (Aufforderung nach Ablauf der Ruhensfrist; `saeumnis163` kennt weder Ruhensfrist noch Aufforderung, `Erbrechtsfeststellung.lean:185`); § 146 Abs 1 Satz 2 (Hilfeleistungspflicht der Vertrauenspersonen).
12. **§ 161 Abs 1 Satz 1**, `Erbrechtsfeststellung.lean:90`. `feststellbar161 false true = .ausgeschlossen`, obwohl der Doc-Text sagt, zu Umständen außerhalb des Vorbringens sage der Satz nichts. Richtig wäre `nichtGeregelt`, oder der Text muss die Lesart als solche begründen.
13. **§ 146 Abs 2**, `Todesfallverfahren.lean:281`. Fremdgelder und Kassenschlüssel ohne jeden Bezug zum öffentlichen Dienst sind `offen`. Ohne diesen Bezug gibt es keine Dienstbehörde, der zu übergeben wäre; die Offenheit trägt der Wortlaut kaum. Näher liegt ‚nicht geregelt‘.
14. **§ 149**, `Nachlasssicherung.lean:165`. `sperreFreigeben true false = .ausgeschlossen` ist ein Umkehrschluss: § 149 ermächtigt nur zur Freigabe nach § 148 und schließt andere Grundlagen nicht aus. Richtig: `nichtGeregelt`.
15. **§§ 158 Abs 2, 163 Abs 2, 157 Abs 1:** Ohne Hinweis tritt die Säumnisfolge im Modell sicher nicht ein (`ausgeschlossen`, `folgeTrittNichtEin`, `wirksam`). Der Text ordnet nur den Hinweis an, eine Folge seines Fehlens nennt er nicht. Die Lesart liegt nahe, ist aber nicht als Lesart ausgewiesen.
16. **Zeitbezug:** `anwendbar205` (`Geltung.lean:427`) hat keinen Aufrufer; `verstaendigung155` und `anwaltspflicht162` prüfen nur den Anhängigkeits- oder Antragstag, nicht ‚nicht früher einleitbar‘. `verteile` hat kein Datum: Vor dem 1. Juli 2018 lautete Z 2 „an den Sachwalter des Verstorbenen, soweit ihm für das letzte Jahr Beträge zuerkannt wurden“, das Modell gibt für alte Fälle die neue Regel. `geheimnisWahren` antwortet für 2004 ‚nicht geregelt‘ statt gar nicht.

### Klasse 3: schwache Sätze

17. `massnahmeFortsetzen`, `zeugenBefragen`, `gerichtskommissaerVerstaendigen`, `kurator156`, `verfuegungZuUnterlassen`, `kostenSicherung` geben im Wesentlichen ihre Eingabe zurück; `entscheidungsformen.length = 2` und `massnahmenBeispiele.length = 4` haben keinen Rechtsgehalt.

### Klasse 4: Prosa

18. `Erbantrittsverfahren.lean:135`: Der Hinweis nach Abs 3 wird als ‚Erklärung nicht berücksichtigt und Rechte dem Vorbehalt erhalten‘ beschrieben. Abs 3 ordnet die Nichtzuziehung bis zur Nachholung an.
19. Kopf `Erbantrittsverfahren` und Bericht: Die ‚Spannung‘ zwischen RS0125147 und § 164 besteht nicht. OGH 6 Ob 3/09y verweist bei »keine Endentscheidung über das Erbrecht (vgl 3.)« auf seine Ausführungen zu § 164, wonach erst der bindende Einantwortungsbeschluss maßgeblich ist.
20. `Erbrechtsfeststellung.lean:141`: `anwaltspflicht162` trägt `@key 20003047/p207k/abs2`; § 207k Abs 2 nennt § 162 nicht.
21. `frage_kleiner_nachlass` (`Fragen/Testament.lean:87`): ‚nach dem Wortlaut offen‘ hilft Laien nicht (siehe Befund 1); Annahme zum Todestag und der praktische Weg (Antrag auf Ermächtigung nach § 153 Abs 2, um an das Konto zu kommen) fehlen.
22. Kopf `AbhandlungUnterbleiben`: p153/abs1/satz2 ist zugleich `@key` und `@nicht-modelliert`. Dass die Ermächtigung das Unterbleiben voraussetzt, steht nicht in Abs 2; die Stütze (ErläutRV 688, zu § 798 ABGB: Ermächtigung ‚im Rahmen des Verfahrens bei Unterbleiben der Abhandlung‘) sollte genannt werden.

## Zusatzfragen

1. **Übergangsrecht:**

| Bestimmung | Ereignis, Stichtag, Grenztage | wo gerechnet | Urteil |
|---|---|---|---|
| § 205 | Anhängigkeit nach 31. 12. 2004 und nicht früher einleitbar; 31. 12. / 1. 1. | `anwendbar205` | Eingabe erkennbar, aber nirgends verbunden (Befund 16) |
| § 207k Abs 1, 2 (§§ 145, 145a, 155, 156, 158) | Anhängigkeit ab 1. 1. 2017; 31. 12. / 1. 1. | `Geltung`, `registerabfrageErledigt`, `verstaendigung155` | in Ordnung; für §§ 145, 156, 158 nur terminologische Änderungen, daher ohne Datum vertretbar |
| §§ 151, 152 | nur Abs 1 des § 207k: ab 1. 1. 2017 ohne Anhängigkeitsregel | `Geltung` | richtig unterschieden; keine Funktion liest ein Datum, Änderung laut ErläutRV 688 terminologisch |
| § 207k Abs 3 (§§ 143 Abs 2, 147 Abs 4, 150, 153, 154 Abs 1, 160a) | Todestag ab 17. 8. 2015; 16. / 17. 8. | je Funktion | in Ordnung |
| § 207g | § 154 Abs 1 ab 1. 8. 2010 (Insolvenz statt Konkurs) | nicht eigens | ohne inhaltliche Folge |
| § 207m Abs 1 | §§ 145a, 154: Anhängigkeit nach 30. 6. 2018 | `beendigungRegistrieren`; `verteile` ohne Datum | Befund 16 |
| § 207o | §§ 156, 157 ab 1. 8. 2018 | `vertreterDurchPflegschaftsgericht` | Vorfassung sagte „Pflegebefohlenen“, sachlich gleich |
| § 207s (zu § 146 Abs 4) | Handlung ab 1. 9. 2025; 31. 8. / 1. 9. | `geheimnisWahren` | in Ordnung bis auf Befund 16 |
| Art 16 Abs 5 BGBl. I Nr. 52/2009 (§ 162) | Antrag nach 30. 6. 2009; 30. 6. / 1. 7. | `vertretungsgrenze` | richtig; welcher Antrag im amtswegigen Verfahren zählt, sagt der Kopf nicht |

   Beträge an den Vorfassungen geprüft: § 153 4 000 → 5 000 (ErbRÄG 2015, Todestag); § 155 4 000/20 000 → 5 000/25 000 (ErbRÄG 2015, Anhängigkeit); § 162 4 000 → 5 000 (BGBl. I Nr. 52/2009, Antrag). Alle drei richtig.
2. **§ 143:** Einstellung richtig (beide Voraussetzungen). EuErbVO-Zuständigkeit für Abs 2 ist als Eingabe erkennbar; `none` vor dem 17. 8. 2015 ist ehrlich. Zur Gerichtsbarkeit bei Abs 1 siehe Befund 7.
3. **§ 144:** Beide Richtungen wahren die Frist, richtig; Ausnahme § 3 GKoärG siehe Befund 8.
4. **§§ 145 bis 149:** Sechs Angaben vollständig; zwei volljährige Personen und beide Sicherungsanlässe richtig; einfaches Begräbnis nach 8 Ob 55/14t richtig. Kontosperre Befund 14, Fremdgelder Befund 13.
5. **§ 153:** Nicht offen, Befund 1. Die geänderte Antwort ‚kleiner Nachlass‘ ist für Laien nicht brauchbar. Ermächtigung setzt Unterbleiben voraus: durch System und ErläutRV 688 gedeckt.
6. **§§ 154, 155:** Von Hand nachgerechnet: (1000; 100, 200, 0, 0, 0, 200; Vertreter 100; 300 belegt, 500 unbelegt, 900 belegt) → 100, 200, 200; 100; 100 und 300; Summe 1000. (250; 100, 200, 50, 0, 0, 200) → 100, 150, sonst 0. (1000; 1000, 1, 1) → 998, 0, 0; 2 Cent Rest. Alles richtig. Rangfolge der Beträge richtig, Beschreibungen Befund 2. Sperrgründe und Schwellen (streng ‚übersteigt‘) richtig.
7. **§§ 156 bis 158:** Befunde 3, 9, 10, 15, 18. Vier Wochen richtig; Sechsmonatsfrist mit § 23 richtig.
8. **§§ 159 bis 160a:** Keine zweite Antwort zu unbedingt oder bedingt gesehen; Befund 6.
9. **§§ 161 bis 164:** Genau 5 000 Euro: keine Pflicht, richtig; ‚können sich nur‘ richtig für die erste Instanz, Befund 4 für Rechtsmittel. Ruhen und Hinweis: Befunde 11, 15. § 164 folgen ist haltbar (Befund 19; ebenso OGH 2 Ob 34/26b: Nachschieben »bis zur Abgabe des Einantwortungsbeschlusses zur Ausfertigung«). Gleichtag `offen`: Eine Reihenfolge am selben Tag wäre nur als zusätzliche Eingabe möglich; derzeit ist `offen` ehrlich.
10. **Verschobene Funktionen:** Keine doppelte Funktion und kein alter Name mehr in den Aufrufern gefunden (Suche, nicht gebaut). In der Tabelle fehlen die Bedenkzeit ohne Gründe (Befund 3) und die zusätzlichen Bedingungen in `kuratorNachFristablauf` (früher nur ‚keine Erklärung‘).
11. **Ergebnistypen:** Befunde 1, 8, 12, 13, 14, 15, 16.
12. **Rechtsprechung:** Im Volltext gelesen: 2 Nc 27/15s, 8 Ob 55/14t, 2 Ob 66/17w, 2 Ob 4/25i, 6 Ob 3/09y, 3 Ob 272/07g, 4 Ob 50/08v, 2 Ob 78/17k, 2 Ob 122/20k (teils nur die tragenden Stellen), dazu 2 Ob 83/19y, 2 Ob 21/26s, 2 Ob 34/26b. Volltextsuchen zu §§ 153, 154, 157, 162, 164 ergaben, soweit gesichtet, keine abweichende Judikatur; nicht alle Treffer gelesen.
13. **Widersprüche:** Zu Vertretung siehe Befund 4. In ABGB-Erbmodulen keine Gegenaussage gefunden (nur Stichwortsuche).
14. **Fragen:** ‚Frist versäumt‘, ‚Testament gefunden‘ und ‚Konto gesperrt‘ sind richtig, verständlich und nennen den Weg. ‚Kleiner Nachlass‘: Befunde 1 und 21.
15. **Mutanten von Hand:** `unterbleiben153` (`≤` zu `<`; alte Grenze durch neue ersetzen): beide getötet. `saeumnis157` (`!erklaert` streichen; Zweige `schutzberechtigt` tauschen): getötet. `spaeteErklaerung` (`b < e` zu `≤`; `f < e` zu `≤`): getötet. `verteile` (Vertreter vor Kosten: getötet; `summe ≤ rest` zu `<`: gleichwertig). Stichprobe von 15 Marken: Lücken siehe Befund 11.
16. **Zitate und Bestand:** `verify/zitate_gate.py` endet mit 0, keine Datei über Bestand. `verify/bool_defaults.json` darf gesenkt werden: ja (`Verlassenschaftsverfahren` 16 → 15), im selben Commit.

## Werkzeuge

* `stellen.py --streng` (sechs neue Module, Verlassenschaftsverfahren, Beschluesse): 71/71 Absätze, 122/122 Sätze, 0 Fehler, 0 Warnungen. Die Zuordnung sagt nichts über die Rechnung (Befund 11).
* `hinweise.py` (acht Module mit Geltung): 0 Fehler, 0 Hinweise.
* `kernlogik.py`: 0 harte Verstöße.
* `mutiere.py`: nicht gelaufen; Zahlen aus dem Paketbericht nicht geprüft. Dort 62 Überlebende in `Geltung` aus früheren Paketen, ausdrücklich nicht behandelt.

## Satz für Satz

§ 143: Befund 7. § 144: 8. §§ 145, 145a: in Ordnung. § 146: 11, 13, 16. §§ 147, 148: in Ordnung. § 149: 14. §§ 150, 151, 152: in Ordnung. § 153: 1, 5, 22. § 154: 2, 16. § 155: in Ordnung. § 156: 11. § 157: 3, 9, 10, 15, 18. § 158: 15. § 159: in Ordnung. § 160: in Ordnung. § 160a: 6. § 161: 11, 12. § 162: 4, 20. § 163: 11, 15. § 164: in Ordnung.

## Eigene Mutanten

Keine gebaut (Vorgabe VM-Last); nur die Überlegungen unter Zusatzfrage 15.

## Gegenprobe Offenes Recht

Nicht gemacht.

## RIS-Schreibfehler (nur genannt)

§ 207k Abs 2: ‚§§ 59, 123 145‘ ohne Beistrich und ‚178, und 181‘. § 155 Abs 1: „Pflichtteilberechtigte“.

## Nicht geprüft

Bau, Beweise, Mutation, Gate, Linkprüfung; Literatur; RS0153197 gegen RS0122476; VwGH und VfGH; Vorfassungen der §§ 143, 146, 147, 150 nicht neu gelesen.

## Zahl je Klasse

Klasse 1: 6 (Befunde 1 bis 6). Klasse 2: 10 (7 bis 16). Klasse 3: 1 (17). Klasse 4: 5 (18 bis 22).

## Je Befund eine Zeile

1. § 153 Abs 1: `offen` statt `nein` bei erforderlicher Eintragung.
2. § 154 Abs 2 Z 1: IO-Ränge Z 3 und Z 5 falsch beschrieben.
3. § 157 Abs 2: Bedenkzeit ohne erhebliche Gründe zulässig.
4. § 162: gilt auch im Rechtsmittel, Modell verneint das.
5. § 153: § 14 WEG als Beispiel, ‚Gerichtskommissär‘ statt Gericht.
6. § 160a: Art 59 Abs 3 EuErbVO falsch erklärt.
7. § 143 Abs 1: inländische Gerichtsbarkeit fehlt.
8. § 144: `offen` trotz feststehender Verspätung und bei Eingabe ans Gericht.
9. § 157 Abs 3: Nichtzuziehung Schutzberechtigter fest entschieden.
10. § 157 Abs 2: Jahresfrist in Tagen statt nach Kalender.
11. §§ 146, 156, 161, 163: zugeordnete Sätze ohne Rechnung.
12. § 161: `ausgeschlossen` gegen den eigenen Doc-Text.
13. § 146 Abs 2: `offen` kaum vom Wortlaut getragen.
14. § 149: Umkehrschluss.
15. §§ 157, 158, 163: Hinweis-Lesart nicht ausgewiesen.
16. §§ 154, 155, 162, 205: Übergangsrecht unverbunden oder ohne Datum.
17. Eingabe-gleich-Ausgabe-Funktionen.
18. § 157 Abs 1: Hinweis falsch beschrieben.
19. § 164: behauptete Spannung zu RS0125147 besteht nicht.
20. § 162: falscher `@key`.
21. Frage ‚kleiner Nachlass‘ für Laien unbrauchbar.
22. § 153: doppelte Zuordnung, Stütze der Unterbleibens-Voraussetzung fehlt.

## Erledigung

Stand 23. Dezember 2026. Jeden Befund am Normtext und, wo er sich auf Rechtsprechung oder Materialien stützt, an diesen geprüft. Inoffiziell, keine Rechtsauskunft.

### Je Befund

| Nr. | Erledigung |
|---|---|
| 1 | Geändert. Eintragung erforderlich: die Abhandlung unterbleibt nicht. Gelesen: ErläutRV 688 zu § 153 (Änderungen nur beim Glied für Rechtsübergang von Gesetzes wegen und beim Betrag) und OGH 2 Ob 83/19y (»000 EUR nicht übersteigen, keine Eintragungen in die öffentlichen Bücher erforderlich sind«). Die Gegenlesart steht im Modulkopf als verworfen mit Begründung; Aufrufer und Sätze nachgezogen. |
| 2 | Geändert. Z 3 und Z 5 nach dem Wortlaut der §§ 46, 47 IO, Feld `sicherungsfonds` heißt `beendigungsansprueche`. |
| 3 | Geändert. Jede Bedenkzeit braucht erhebliche Gründe; der Parameter `verlaengert` ist weg. |
| 4 | Geändert. § 162 gilt in allen Instanzen; `Vertretung` kennt das Erbrechtsverfahren und gibt dieselbe Antwort. Bisherige Ergebnisse in `Vertretung` ändern sich nicht (neuer Konstruktor), daher keine Zeile in CORRECTIONS.md. |
| 5 | Geändert. Beispiel § 14 WEG gestrichen; „so hat das Gericht“, „nach der Aktenlage bescheinigt“. |
| 6 | Geändert. Art 59 Abs 3 EuErbVO betrifft die in der öffentlichen Urkunde beurkundeten Rechtsgeschäfte und Rechtsverhältnisse. |
| 7 | Geändert. Inländische Gerichtsbarkeit ist Eingabe (OGH 2 Nc 27/15s, RS0130664: »kein Anlass für ein Tätigwerden der österreichischen Gerichte«). |
| 8 | Geändert. Nach Fristende `nein`; an das Gericht bei schriftlicher Abhandlungspflege rechtzeitig (§ 3 Abs 1 GKoärG). |
| 9 | Geändert. Nichtzuziehung Schutzberechtigter ist `offen`, die Verständigung folgt aus Satz 2. |
| 10 | Geändert. Beginn und Ende als Datum, Jahresgrenze nach dem Kalender. Ob die erste Frist mitzählt, sagt der Text nicht eindeutig: Lesart nein, mit Gegenlesart; wo die Antworten auseinandergehen, `offen`. |
| 11 | Geändert. § 156 Abs 1 Satz 1, § 161 Abs 1 Satz 1 (Abweisung), § 163 Abs 2 Satz 1, § 146 Abs 1 Satz 2 werden gerechnet. Bei der Durchsicht aller Marken des Pakets zusätzlich `@key` p145/abs1/satz1 entfernt (nicht modelliert), ebenso p147/abs2 (nicht modelliert). |
| 12 | Geändert: außerhalb des Vorbringens `nichtGeregelt`. |
| 13 | Geändert: ohne Bezug zum öffentlichen Dienst `nichtGeregelt`. |
| 14 | Geändert: `nichtGeregelt`. |
| 15 | Geändert: ohne Hinweis `offen` beziehungsweise als Lesart benannt. |
| 16 | Geändert. `verteile` hat den Tag der Anhängigkeit (vor dem 1. 7. 2018 keine Antwort); `geheimnisWahren` antwortet vor 2005 nicht; der Vorbehalt zu § 205 steht je Modul im Kopf (nicht in jeder Funktion gerechnet). |
| 17 | Geändert, mit einer Ausnahme: `verfuegungZuUnterlassen` bleibt, weil § 147 Abs 3 als einzige Voraussetzung die dritte Person nennt. `zeugenBefragen`, `kostenSicherung`, die Listenlängen sind ersetzt oder entfernt. |
| 18 | Geändert. |
| 19 | Geändert: Spannung gestrichen (6 Ob 3/09y verweist selbst auf § 164). |
| 20 | Geändert: falscher `@key` entfernt. |
| 21 | Geändert: Antwort neu, mit Grenze ohne Abzug der Schulden, Ausnahme Grundstück, Ermächtigung nach § 153 Abs 2 und Annahmen. |
| 22 | Geändert: doppelte Zuordnung entfernt, Stütze (ErläutRV 688 zu § 798 ABGB) genannt. |

### Je Funktion

Gelesen gegen den heutigen Wortlaut, verwiesene Bestimmungen (§§ 46, 47 IO, § 3 GKoärG, Art 59 EuErbVO, § 5 AußStrG) gegen deren Text. ‚passt‘ heißt: Parameter, Alternativen, Ausnahmen, Rechtsfolge, Stellenschlüssel und Doc-Text stimmen.

| Funktion | Stelle | tragende Worte | Ergebnis |
|---|---|---|---|
| `ausnahmeLage` | § 143 Abs 2 | „ausschließlich im Ausland oder besteht für bewegliches Vermögen im Inland die Abhandlungszuständigkeit“ | passt |
| `einleitung` | § 143 Abs 1, 2 | „sobald ein Todesfall durch eine öffentliche Urkunde oder sonst auf unzweifelhafte Weise bekannt wird“; „nur auf Antrag einer Partei einzuleiten, die ihre Erbenstellung bescheinigt“ | geändert (Gerichtsbarkeit) |
| `einstellung143` | § 143 Abs 2 Satz 2 | „keine Erbberechtigung zukommt und ist das Verfahren nicht auf Grund anderer Anträge fortzusetzen“ | passt |
| `richtigeStelle` | § 144 Abs 1, 2 | „außer bei schriftlicher Abhandlungspflege (§ 3 GKoärG) - an den Gerichtskommissär zu richten“; „sind an das Gericht zu richten“ | geändert |
| `rechtzeitig144` | § 144 Abs 1, 2 | „gelten sie auch dann als rechtzeitig, wenn sie innerhalb der Frist an das Gericht statt an den Gerichtskommissär gerichtet worden sind“ | geändert |
| `aktVorlegen` | § 144 Abs 3 | „wenn es dies verlangt oder eine Entscheidung des Gerichtes erforderlich ist“ | passt |
| `alleAngaben` | § 145 Abs 2 Z 1–6 | „Die Todesfallaufnahme hat zu umfassen“ | passt |
| `fehlendeAngaben` | § 145 Abs 2 Z 1–6 | „Die Todesfallaufnahme hat zu umfassen“ | passt |
| `zuErheben` | § 145 Abs 1 Satz 2 | „für die Verlassenschaftsabhandlung und allfällige pflegschaftsgerichtliche Maßnahmen erforderlich sind“ | geändert (Doc, Marke) |
| `ermittlungsweg` | § 145a Abs 1 | „auf einfache Weise und ohne weitwendige Erhebungen, tunlichst ohne Beiziehung eines Sachverständigen“ | passt |
| `registerabfrageErledigt` | § 145a Abs 2 | „eine Abfrage des Österreichischen Zentralen Testamentsregisters und des Testamentsregisters der österreichischen Rechtsanwälte durchzuführen und das Ergebnis zu dokumentieren“ | passt |
| `beendigungRegistrieren` | § 145a Abs 3 | „sei es als Vertretener oder Vertreter“ | passt |
| `oeffnenBefugt` | § 146 Abs 1 | „zum Zweck der Erhebungen“; „zwei volljährige Personen“ | geändert |
| `hilfeleistungPflicht` | § 146 Abs 1 Satz 2 | „diese sind zur Hilfeleistung verpflichtet“ | geändert (neu) |
| `sicherzustellen` | § 146 Abs 2 | „die sich auf die Tätigkeit des Verstorbenen im öffentlichen Dienst beziehen“ | geändert |
| `todMelden` | § 146 Abs 3 | „wenn diese nicht schon offenkundig Kenntnis davon hat“ | passt |
| `geheimnisWahren` | § 146 Abs 4 | „einer gesetzlichen Geheimhaltungspflicht“ | geändert (vor 2005 keine Antwort) |
| `sicherung147` | § 147 Abs 1 | „Gefahr, dass Vermögensbestandteile der Verlassenschaftsabhandlung entzogen werden, oder“ … „zur Verwahrung nicht fähig oder doch nicht bereit“ | passt |
| `verfuegungZuUnterlassen` | § 147 Abs 3 | „Dritte Personen“ … „jede Verfügung über sie zu unterlassen“ | passt (bewusst schlicht) |
| `sicherungBeiAuslaendischerZustaendigkeit` | § 147 Abs 4 | „die Abs. 1 und 2 sowie § 146 Abs. 1 entsprechend anzuwenden“ | passt |
| `freigabeHoechstens` | § 148 Abs 1 | „die zur Berichtigung der Kosten eines einfachen Begräbnisses erforderlichen Beträge“ | passt |
| `freigabeInBetracht` | § 148 Abs 1 | „kann“ … „ausfolgen oder freigeben“ (Nachrang nach 8 Ob 55/14t) | passt |
| `rechtDrittenAusuebbar` | § 148 Abs 2 | „unbestritten oder durch unbedenkliche Urkunden erwiesen“ | passt |
| `sperreFreigeben` | § 149 | „kann der Gerichtskommissär die Freigabe (§ 148) erklären“ | geändert |
| `genehmigungDesGerichtsNoetig` | § 149 | „bedarf keiner Genehmigung des Gerichtes“ | passt |
| `ausfolgung150` | § 150 | „auf Antrag einer Person, die auf Grund einer Erklärung der Heimatbehörde“ … „wenn eine Abhandlung unterbleibt“ | passt |
| `uebermittlungspflicht` | § 151 | „unverzüglich dem Gerichtskommissär zu übermitteln, selbst wenn“ | passt |
| `protokollVollstaendig` | § 152 Abs 1 | „alle für die Beurteilung der Echtheit und Gültigkeit allenfalls bedeutenden Umstände“ | passt |
| `abschriftZuzustellen` | § 152 Abs 2 Satz 3 | „Den Parteien und jenen, die nach der Aktenlage auf Grund des Gesetzes zur Erbfolge berufen wären“ | passt |
| `abschriftZumAkt` | § 152 Abs 2 Satz 1, 2 | „Eine beglaubigte Abschrift“; „Der Tag der Aufnahme in den Akt ist auf der Abschrift zu vermerken“ | passt |
| `urschriftVerwahren` | § 152 Abs 3 | „soweit sich aus § 111 Abs. 2 NO nichts anderes ergibt“ | passt |
| `muendlicheErklaerungErledigt` | § 152 Abs 4 | „über den Inhalt der Erklärung und über die Umstände, von denen ihre Gültigkeit abhängt, zu befragen und dies im Übernahmeprotokoll anzuführen“ | geändert |
| `wertgrenze, wertgrenzeBis2015` | § 153 Abs 1 | „nicht den Wert von 5 000 Euro“ (bis 2015: 4 000 Euro) | passt |
| `unterbleiben153` | § 153 Abs 1 Satz 1 | „und sind keine Eintragungen in die öffentlichen Bücher erforderlich“; „wenn kein Antrag auf Fortsetzung“ | geändert |
| `ermaechtigung153` | § 153 Abs 2 | „so hat das Gericht auf Antrag“; „nach der Aktenlage bescheinigt“ | geändert (Doc) |
| `ueberschuldet` | § 154 Abs 1 | „einer überschuldeten Verlassenschaft“ | passt |
| `ueberlassung154` | § 154 Abs 1 | „auf Antrag“; „wenn nicht schon eine unbedingte Erbantrittserklärung oder ein Antrag auf Überlassung als erblos vorliegt und kein Verlassenschaftsinsolvenzverfahren eröffnet wurde“ | passt |
| `erbantrittNachUeberlassung` | § 154 (RS0135437) | »nur bei Fortsetzung des Verfahrens aufgrund des Bekanntwerdens weiterer Vermögenswerte« | passt |
| `Massekosten.rangfolge, nacheinander` | § 154 Abs 2 Z 1 | „in sinngemäßer Anwendung der §§ 46 und 47 IO“ | geändert (Doc der Felder) |
| `verteileNeu, verteile` | § 154 Abs 2 | „soweit ihm beschlussmäßig Beträge zuerkannt wurden“; „im Verhältnis der Höhe ihrer unbestrittenen oder durch unbedenkliche Urkunden bescheinigten Forderungen“ | geändert (Datum) |
| `fassungAbVertreter154` | § 207m Abs 1 | Fassung ab 1. 7. 2018 (‚Anhängigkeit nach dem 30. Juni 2018‘) | geändert (neu) |
| `Verteilung.gesamt` | § 154 Abs 2 | Rechenhilfe | passt |
| `verstaendigung155` | § 155 Abs 1, 2 | „Übersteigt der Wert der Aktiven voraussichtlich 5 000 Euro“; „25 000 Euro“; „soweit deren Aufenthalt bekannt ist“ | passt |
| `beschlussVollstaendig` | § 155 Abs 3 | „die Gegenstände, die übergeben werden“; „allenfalls zur bücherlichen Durchführung erforderliche sonstige Angaben“ | passt |
| `kuratorEntscheidung156` | § 156 Abs 1 Satz 1 | „in den Fällen des § 5 Abs. 2 Z 1 lit. a und Z 2 lit. a sowie für die Verlassenschaft von Amts wegen oder auf Antrag zu entscheiden“ | geändert (neu) |
| `kurator156` | § 156 Abs 1 Satz 2 | „Aufenthalt bekannter Erben oder Pflichtteilsberechtigter unbekannt“ | geändert |
| `benanntePersonBestellen` | § 156 Abs 2 | „so ist diese tunlichst zum Verlassenschaftskurator zu bestellen“ | passt |
| `vertreterDurchPflegschaftsgericht` | § 156 Abs 3 | „ein Minderjähriger oder eine sonst schutzberechtigte Person“ | passt |
| `aufforderungWirksam` | § 157 Abs 1 | „nachweislich aufzufordern“; „soweit diese Personen nicht von einem Rechtsanwalt oder Notar vertreten sind“ | geändert |
| `fristZulaessig` | § 157 Abs 2 Satz 1 | „eine angemessene Frist von mindestens vier Wochen“ | passt |
| `innerhalbJahr, bedenkzeitZulaessig` | § 157 Abs 2 Satz 2 | „Aus erheblichen Gründen“; „insgesamt ein Jahr nicht überschreiten darf“ | geändert |
| `saeumnis157` | § 157 Abs 3 | „solange sie die Erklärung nicht nachholt“; „so ist das Pflegschaftsgericht zu verständigen“ | geändert |
| `kuratorNachFristablauf` | § 157 Abs 4 | „Wird keine Erbantrittserklärung abgegeben“; „sofern dies nicht schon geschehen ist“ | passt |
| `bekanntmachung158` | § 158 Abs 1 | „Sind keine Erben bekannt oder bestehen nach der Aktenlage Anhaltspunkte“ | passt |
| `fristEnde158` | § 158 Abs 1 | „binnen sechs Monaten“ | passt |
| `nachFristUebergebbar` | § 158 Abs 2 | „so kann“; „Auf diese Rechtsfolge ist in der Bekanntmachung hinzuweisen“ | geändert |
| `erklaerungVollstaendig` | § 159 | „Ist dies im Zeitpunkt der Abgabe der Erklärung möglich, so ist auch die Erbquote anzugeben“; „eigenhändig zu unterschreiben“ | passt |
| `widerspruch160` | § 160 | „darauf hinzuwirken, dass das Erbrecht zwischen den Parteien anerkannt wird; gelingt dies nicht“ | passt |
| `verfahren160a` | § 160a | „nach Art. 59 Abs. 3 EuErbVO sowie über Einwände gegen den Erbrechtstitel, wenn das Erbstatut fremdes Recht ist“ | geändert (Doc) |
| `feststellbar161` | § 161 Abs 1 Satz 1 | „im Rahmen des Vorbringens der Parteien und ihrer Beweisanbote“ | geändert |
| `erklaerungAbweisen` | § 161 Abs 1 Satz 1 | „die übrigen Erbantrittserklärungen abzuweisen“ | geändert (neu) |
| `beweislast` | § 161 (Rechtsprechung) | keine Gesetzesworte; Zuordnung aus der im Modulkopf genannten Judikatur, ohne Stellenschlüssel | passt (Marke entfernt) |
| `massnahmeFortsetzen` | § 161 Abs 2 | „die von der Feststellung des Erbrechts unabhängig sind“ | geändert |
| `anerkenntnisWiderrufbar` | § 164 (Rechtsprechung) | keine Gesetzesworte; Judikatur im Modulkopf | passt (Marke entfernt) |
| `vertretungsgrenze` | § 162, Art 16 Abs 5 BGBl. I Nr. 52/2009 | ‚4 000 Euro bei Anträgen bis 30. Juni 2009, danach 5 000‘ | passt |
| `anwaltspflicht162` | § 162 Satz 2 | „übersteigt der Wert der Aktiven der Verlassenschaft voraussichtlich 5 000 Euro“ | passt (falsche Marke entfernt) |
| `handelnKann162` | § 162 Satz 2 | „können sich nur durch einen Rechtsanwalt vertreten lassen“ | geändert |
| `muendlicheVerhandlungNoetig` | § 162 Satz 1 | „ist mündlich zu verhandeln“ | geändert (Lesart für Rechtsmittel) |
| `nachtraeglicheVertretungspflichtMitteilen` | § 162 Satz 3 | „zur Bevollmächtigung eines Vertreters eine Frist zu setzen“ | passt |
| `gerichtskommissaerVerstaendigen` | § 163 Abs 1 | „vor dem Gericht Ruhen“; „andere Fälle der §§ 25 bis 29“ | geändert |
| `aufforderung163` | § 163 Abs 2 Satz 1 | „nach Ablauf der Ruhensfrist nicht fort“ | geändert (neu) |
| `saeumnis163` | § 163 Abs 2 Satz 2, 3 | „ohne Berücksichtigung seiner Erbantrittserklärung fortzusetzen“; „im Aufforderungsbeschluss hinzuweisen“ | geändert |
| `spaeteErklaerung` | § 164 | „erst nach Feststellung des Erbrechts, aber bevor das Gericht an den Beschluss über die Einantwortung gebunden ist“ | passt |

### Offen

* Lesarten, nicht durch Rechtsprechung entschieden: Eintragungsbedingung für alle Fälle des § 153 Abs 1; Ermächtigung setzt Unterbleiben voraus; Jahresfrist des § 157 Abs 2 ohne die erste Frist; Folge eines fehlenden Hinweises.
* § 205 wird nicht in jeder Funktion gerechnet, der Vorbehalt steht je Modul.
* Literatur nicht gelesen; VwGH und VfGH zu diesen Fragen nicht neu abgefragt.

### Mutation

`tools/mutiere.py`, `-j 1`, nach den Korrekturen (`Vertretung` nur `nurRechtsanwalt` und `vertreterBefugt6`):

| Modul | gültig | getötet | überlebt |
|---|---|---|---|
| `Todesfallverfahren` | 86 | 85 | 1 |
| `Nachlasssicherung` | 62 | 60 | 2 |
| `AbhandlungUnterbleiben` | 38 | 34 | 4 |
| `ZahlungsStatt` | 62 | 59 | 3 |
| `Erbantrittsverfahren` | 75 | 73 | 2 |
| `Erbrechtsfeststellung` | 56 | 56 | 0 |
| `Verlassenschaftsverfahren` | 21 | 20 | 1 |
| `Vertretung` (zwei Definitionen) | 7 | 7 | 0 |

Alle 13 Überlebenden sind gleichwertig:

* 5 mal vertauschte Argumente von `Wertung.oder` oder `Wertung.und` (`zuErheben`, `sicherung147`, `sicherungBeiAuslaendischerZustaendigkeit`, `ermaechtigung153`, `bedenkzeitZulaessig`).
* 7 mal ein anderer Paragraf oder Absatz in `Geltung.stand`/`nurGeltend` mit demselben Stichtag (`unterbleiben153`, `ermaechtigung153`, `ueberlassung154`, `verstaendigung155`, `vertreterDurchPflegschaftsgericht`).
* 1 mal `eintragungNoetig` und `fortsetzungsantrag` vertauscht in `ausgang`: `unterbleiben153` behandelt beide gleich.
`Geltung` ist durch die Korrekturen nicht geändert und nicht neu mutiert.
