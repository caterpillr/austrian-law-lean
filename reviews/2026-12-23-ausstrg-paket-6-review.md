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
