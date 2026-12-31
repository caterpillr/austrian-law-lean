# Review: WHLKG 2015, Vertiefung (§§ 12, 14a, 14b, 16 bis 18a, 20a, 22a, 34)

Unabhängige Durchsicht. Keine Rechtsauskunft.

## Vorgehen

1. Prüfverfahren `.agents/skills/semantische-pruefung/SKILL.md` gelesen.
2. Gesetzestext (lokale Fassung des WHLKG) gelesen: §§ 2, 12 bis 18a, 20 bis 26, 34. Kein Modell vorher gesehen.
3. Die öffentlichen Fragen und die Signaturen gelesen, eigene Antworten und Grenzfälle in der Sitzung notiert (keine eigene Datei).
4. Erst dann den Diff gelesen (`WHLKG/Grenzwerte.lean`, `Mittelgross.lean`, `Betreiber.lean`, `Effizienz.lean`, Zusätze in `Strafen.lean` und
   `Fragen/WienHeizung.lean`) und verglichen, die Tabellen und Fußnoten des § 18a sowie der §§ 16 bis 18 Zelle für Zelle.
5. Während der Prüfung wurden die Module geändert (Stellen-Tags, ein umbenannter Satz, jetzt `whlkg_stichtag_grenze`); an den Definitionen
   ändert das nach dem Vergleich nichts.
6. Gegenbeispiele zu K1.2, K1.3, K2.1, K2.2, K2.3 und K2.4 mit kleinen Prüfdateien außerhalb des Repos gegen die gebauten Module
   ausgewertet (`lake env lean` über `tools/begrenzt.sh`); auch K1.1.

Nicht getan: kein Projektbau, kein Gate, kein `tools/zitate.py`, keine Abfrage im RIS. Dokumentnummern, Fassungsdaten, Vorfassungen und
Rechtsprechung sind **nicht** geprüft.

**Eigene Antworten gegen die Fragen:** Die Ja/Nein/offen-Ergebnisse der neuen und bestehenden Fragen stimmen mit meinen überein; Vorbehalte zu
Annahmen stehen in Klasse 2 und 3. Die Werte der Tabellen der §§ 16, 18 und 18a sind, soweit nicht unten genannt, richtig übertragen, ebenso
die Grenzen (50 kW, 100 kW, 2 und 3 MW, 0,25 und 2,5 MW, 1, 5, 20 und 50 MW, 19./20. 12. 2018, 2025, 2030).

## Klasse 1: falsches Ergebnis

### K1.1 `Grenzwerte.gross`: § 16 Abs 2 für alle biogenen Brennstoffe und jeden Prüfanlass

§ 17 ordnet „die Grenzwerte gemäß § 16“ an, also auch Abs 1. § 16 Abs 2 gilt nach seinem Wortlaut nur für **nicht standardisierte** biogene
Brennstoffe und nur für die erstmalige Überprüfung; § 17 Z 1 erstreckt ihn auf die umfassende wiederkehrende, nicht auf die einfache. `Gross`
kennt weder „standardisiert“ noch den Prüfanlass.

Gegenbeispiel: Pelletskessel (standardisiert, § 2 Z 48), 80 kW, automatisch, `favRegelt = .nein`, CO 1 200 mg/m³.
Modell: `.hoechstens 800`, also `.nein`. Wortlaut: § 16 Abs 1 Z 1, 1 500 mg/m³, eingehalten. Ebenso NOx (Modell 500, Abs 1: 600) und
Staub/OGC (Modell 150/50, Abs 1: kein Wert). Dasselbe bei der einfachen jährlichen Überprüfung eines Strohkessels.

Der Docstring („§ 17 trifft die Unterscheidung nicht“) trägt das nicht: Die Unterscheidung steht in § 16, auf den verwiesen wird. Für unter
50 kW führt die eigene Lesart im Kopf wiederkehrende Überprüfungen nach Abs 1; ab 50 kW widerspricht `gross` dem.
Vorschlag: Eingaben `standardisiert` und Prüfanlass; sonst § 16 Abs 1 (die Schranke unter 50 kW aus `klein` dafür herauslösen) oder
mindestens `.offen`.

### K1.2 `Mittelgross.z3`, `z5`, `z5Isoliert`: Zweistoffmotor mit Gas, falscher NOx-Wert bei `gasBetrieb = false`

`gasBetrieb` wiederholt, was `brennstoff` schon sagt, und darf ihm widersprechen. Bei `brennstoff = .erdgas` (oder `.andereGase`) läuft der
Motor mit gasförmigem Brennstoff; die Fußnoten Z 3 (6) und Z 5 (7), (4) greifen aber nur mit `gasBetrieb = true`. `muster` setzt `false`.

Ausgewertet (`muster 2000 … .zweistoffmotor .erdgas`):

| Fall | Modell | Wortlaut |
|---|---|---|
| Z 3, bestehend, 2030 | 190 | 380 (Fußnote 6) |
| Z 5, neu, 2026 | 95 | 190 (Fußnote 7) |
| Z 5, isoliertes Netz, 2024 | **1 850** | 380 (Fußnote 4; siehe aber K2.1) |

1 850 ist der Wert „mit flüssigen Brennstoffen“, angewandt auf Erdgas. Vorschlag: den Betrieb aus `brennstoff` ableiten und `gasBetrieb`
streichen. Umgekehrt nimmt das Modell heute `gasBetrieb = true` mit `.gasoel` still an.

### K1.3 `Mittelgross.z5Isoliert`: Dieselmotor über 20 MW

Z 5 Fußnote (4): „1.850 mg/Nm³ bei Dieselmotoren mit einer Feuerungswärmeleistung von mehr als 20 MW“. „1.200 U/min“ steht nur beim Wert
1 300 (höchstens 20 MW). Das Modell verlangt für 1 850 `drehzahl = 1200`.

Ausgewertet (25 MW, isoliertes Netz, 2024, Gasöl): 750 U/min ergibt 190 statt 1 850. 1 500 U/min ergibt 750; nach dem Wortlaut treffen 1 850
und 750 beide zu, also `offen`. Kein Satz und kein Beispiel deckt den Zweig.

## Klasse 2: zu weit gehende Behauptung oder fehlende Bedingung

### K2.1 `Mittelgross.z5`: Die Werte der Fußnote (4) für Zweistoffmotoren kommen nie heraus

Im isolierten Netz vor 2025 stehen Fußnote (4) und die allgemeine Fußnote (5) bzw. (7) nebeneinander, und `aus` macht daraus `offen`:
Gasbetrieb {380, 190}, flüssig {1 850, 225}, ebenso Dieselmotor 1 200 U/min mit schwerem Öl {1 300, 225}. Ausgewertet: alle drei `offen`.
Fußnote (4) ist eine befristete Sonderregel für isolierte Netze; „offen“ ist höchstens als Lesart vertretbar und steht dann weder im
Abschnitt `## Spannungen` noch unter Lesarten. Entweder (4) vorgehen lassen (als Lesart benannt) oder die Kollision ausweisen.

### K2.2 `Mittelgross.motoren_faelle`: Docstring widerspricht Satz und Modell

„… mit 6 MW nur 1 850 und 225, also jeweils `offen`“. Für den alten Dieselmotor mit 6 MW und Gasöl liefert das Modell `.hoechstens 1850`
(ausgewertet); `offen` ergibt sich nur bei flüssigem Brennstoff außer Gasöl. Der Satz prüft bei 6 MW außerdem die Anlage **ohne** Altbau
(190 und 225). Docstring berichtigen und die beiden Altbau-Fälle als Aussagen aufnehmen.

### K2.3 `Betreiber.abhilfe`: Bedingung des § 20a Abs 7 Satz 2 fehlt

Die Behörde fordert erst auf, wenn die Betreiberin ihrer Pflicht, „ohne vermeidbare Verzögerungen“ abzuhelfen, **nicht nachkommt**.
`abhilfe false false false` ergibt sofort `.behoerdeFordertAuf`; eine Eingabe dafür fehlt (ausgewertet). Vorschlag: Wertung
`selbstAbgeholfenOhneVerzoegerung` und ein Konstruktor für die eigene Pflicht der Betreiberin.

### K2.4 `Effizienz.ausruestung`, `realisierbar`: § 14b Abs 3 auf die Beleuchtung angewandt

Abs 3 bestimmt die Wirtschaftlichkeit nur für „Systeme für die Gebäudeautomatisierung und -steuerung“. `ausruestung` nimmt eine einzige
Wertung für beide Ausstattungen, und der Docstring sagt, sie fasse die Rechnung nach Abs 3 zusammen. Wer so rechnet, verliert die
Beleuchtungspflicht, weil sich die Automatisierung nicht rechnet (ausgewertet: 300 kW, Kosten 2, Einsparung 1, `.beleuchtung`: `.keine`).

### K2.5 Vier Modulköpfe berufen sich auf diese Datei

`Grenzwerte`, `Mittelgross`, `Betreiber`, `Effizienz`: „Am 30. Dezember 2026 gesucht (Stand der Abfrage in
`reviews/2026-12-30-whlkg-vertiefung.md`): kein Rechtssatz …“. Dieses Review hat **keine** Abfrage gemacht und belegt das nicht. Entweder
trägt die Autorin oder der Autor die tatsächlich gelaufenen Abfragen (Suchausdruck, Gericht, Trefferzahl) hier nach, oder der Verweis und
gegebenenfalls der Satz werden gestrichen.

### K2.6 `frage_wien_holzkessel_verlust`: Annahme „standardisierter Brennstoff“ fehlt

20 % steht in § 16 Abs 1. Mit nicht standardisiertem biogenem Brennstoff gilt bei der erstmaligen Überprüfung § 16 Abs 2 Z 1: 19 %, die
Antwort wäre „Nein“. Annahme in Frage oder Antwort nennen.

### K2.7 `frage_wien_thermostate`: Anzeigepflicht fehlt

Auch der Nichteinbau ist nach § 14a Abs 3 **vor Inbetriebnahme anzuzeigen und zu belegen**, und die Verletzung ist strafbar (§ 34 Abs 1 Z 3).
„Nein“ ohne diesen Satz führt in die Irre. Der zweite Teil des Satzes setzt `realisierbar = .nein` von Hand und ist nicht an die Rechnung
gebunden. § 14a Abs 2 nennt zudem „gegebenenfalls ein hydraulisches Abgleichssystem“, das die Antwort nicht erwähnt.

### K2.8 `frage_wien_messung_jaehrlich` und Befund zu `messabstand`: § 21 Abs 1 Satz 2 fehlt

Über 10 MW Brennstoffwärmeleistung ist **zusätzlich kontinuierlich** zu überwachen. „alle drei Jahre reicht nur von 1 bis 20 MW“ und „bis
20 MW alle drei Jahre gemessen, darüber jährlich“ lesen sich so, als genüge das. Nicht modelliert ist es laut `Heizanlagen`; `Betreiber`
nennt es nicht. Einschränkung in Antwort und Befund aufnehmen.

### K2.9 `frage_wien_wenige_stunden` und Beispiele zu `befreit`: unmögliche Eingaben

Die Anlage ist am 1. 1. 2026 in Betrieb gegangen, der Satz gibt ihr am 30. 12. 2026 fünf Jahre zu je 300 Stunden; das Beispiel mit
Stichtag 12. 7. 2022 und Inbetriebnahme 2020 ebenso. `befreit` nimmt das still an. Entweder abfangen oder ein mögliches Alter wählen und
sagen, wie bei weniger als fünf Jahren zu rechnen ist (heute nur `offen` über die Listenlänge).

### K2.10 Sätze und Befunde sagen mehr als bewiesen

* `Grenzwerte.fuenfzig_kw_grenze`: „unter 50 kW sagt § 17 nichts“ ist nicht Teil des Satzes (nur `klein … = .nichtErfasst`).
* `Mittelgross.bestehend_beginn` und erster Befund: bewiesen ist nur „bis 5 MW, `.sonstige`, vor 2030 `nochNicht`“. „eine größere ab 2025“
  steht nur in Beispielen, und im Befund fehlt die Ausnahme der isolierten Netze (§ 18a Abs 5).

## Klasse 3: Kleineres

* `frage_wien_gastherme_co`: „Nein“ setzt voraus, dass die Therme kein Warmwasserbereiter im Sinn des § 2 Z 56 ist (Kombitherme), und dass
  150 mg schon um die Fehlergrenze bereinigt und auf 3 % O2 bezogen sind. Beides steht nicht in Frage oder Antwort.
* `frage_wien_buerohaus`: „rechnet sich“ deckt nur die wirtschaftliche Realisierbarkeit; die technische ist Annahme.
* `Mittelgross.z3`, SO2: Dieselbe Fußnote (2) führt Koksofengas außerhalb der Stahlindustrie auf `offen`, Hochofengas außerhalb auf 15.
  Entweder gilt „in der Eisen- und Stahlindustrie“ für beide (dann auch Koks: 15) oder die Behandlung ist gleich zu machen.
* `Mittelgross.grenze`: Ein bestehender Motor mit festem Brennstoff ist vor 2025/2030 `offen`, obwohl Abs 2 noch nicht gilt (`nochNicht`).
* `Mittelgross.staubTrotzBefreiung`: liefert 200/100 auch für nicht befreite Anlagen; die Voraussetzung („in diesen Anlagen“) im Docstring
  als Annahme nennen oder als Eingabe führen.
* `Mittelgross.mischEingehalten`: Wie ein Brennstoff ohne Wert („-“) in die Mischung eingeht, ist weder geregelt noch unter „Nicht
  modelliert“ genannt.
* `Effizienz.ausruestung`: ein Parameter `nennW` für „effektive Nennleistung“ (Abs 1) und „Nennleistung“ (Abs 1a).
* `Effizienz.regelungPflicht`: § 14a Abs 1 lässt beim Neubau, sofern möglich, auch den hydraulischen Abgleich genügen; `.ja` heißt dort nicht
  zwingend „selbstregulierende Einrichtungen“.
* `Grenzwerte.gross`: kein Hinweis, dass ab 1 MW zusätzlich § 18a gilt (Ergebnis `.fav` sieht abschließend aus).
* Stellen-Tags: `@key p12/abs5` deckt nur den letzten Satz (Stilllegung), `@key p34/abs1` nicht die Z 4, 6 und 7.

## Klasse 4: Prosa

* `frage_wien_wenige_stunden`: Antwort beginnt mit „Das ist offen“ statt mit „Offen“; „bestehende“ steht in „…“, im Gesetz „Bestehende“.
* `Mittelgross`, „Nicht modelliert“: Der Punkt „Die Angabe „mg/Nm³“ für die Tabellen und die Definitionen …“ ist kein verständlicher Satz.
* `Mittelgross.misch_zwischen`: Der Docstring behauptet beide Richtungen; die zweite steht in `misch_darueber`.
* `Mittelgross`, Spannungen, Z 3: Die Kollision (3) gegen (4)/(5) trifft auch Zweistoffmotoren im Flüssigbetrieb und 5 bis 20 MW, nicht nur
  Dieselmotoren bis 5 MW.
* `Grenzwerte`, Befunde: „Ein Gasgerät unter 50 kW … Warmwasserbereiter das Doppelte“ gilt für § 16 Abs 1, nicht für die erstmalige
  Überprüfung mit nicht standardisiertem Gas (Abs 2 Z 3: 100 mg für alle).

## Erledigung

| Fund | Erledigung |
| --- | --- |
| K1.1 | `Grenzwerte.gross` fragt nach standardisiertem Brennstoff und Anlass; § 16 Abs 2 nur für nicht standardisierte bei erstmaliger oder umfassender Überprüfung, sonst Abs 1 (`abs1Tabelle`); Z 4 ohne Abs 2 `offen`; neuer Satz `standardisiert_abs1`. |
| K1.2 | Die Eingabe `gasBetrieb` ist entfallen, der Betrieb folgt aus dem Brennstoff (`Anlage.gasBetrieb`); Satz `zweistoff_und_isoliert`. |
| K1.3 | `z5Isoliert` gibt alle zutreffenden Werte: 1 850 über 20 MW ohne Rücksicht auf die Drehzahl, daneben 750 über 1 200 U/min. |
| K2.1 | Als Wortlautfrage in den Kopf von `Mittelgross` aufgenommen. |
| K2.2 | Docstring von `motoren_faelle` berichtigt, Altbau mit 6 MW geprüft. |
| K2.3 | `Betreiber.abhilfe` hat die Eingabe `kommtNach` und den Schritt `betreiberSorgt`. |
| K2.4 | Umbenannt in `realisierbarAutomatisierung`; für die Beleuchtung ist die Realisierbarkeit eine Wertung (Lesart im Kopf). |
| K2.5 | Die Köpfe nennen nur die tatsächlich erfolgte Titelsuche. |
| K2.6 | Annahme „normgerechtes Holz“ in der Frage. |
| K2.7 | Antwort nennt Anzeige und Beleg vor der Inbetriebnahme; Satz prüft die Anzeige mit. Der hydraulische Abgleich steht unter „Nicht modelliert“. |
| K2.8 | Frage und Befund nennen die laufende Überwachung über 10 MW (§ 21 Abs 1). |
| K2.9 | Frage auf eine Anlage seit 2020 geändert. |
| K2.10 | Neue Sätze `gross_unter_fuenfzig` und `bestehend_gross_beginn`; Befund nennt isolierte Netze. |
| K3 | Annahmen in den Fragen ergänzt; Hochofengas außerhalb der Stahlindustrie `offen`; bestehende Anlagen vor dem Beginn `nochNicht` auch bei festen Brennstoffen; Docstrings zu `staubTrotzBefreiung`, `gross` und Nennleistung ergänzt. Die Tags `p12/abs5` und `p34/abs1` bleiben (Registereintrag bzw. Z 4, 6, 7 stehen als nicht modelliert im Kopf). `mischEingehalten` setzt je Brennstoff einen Wert voraus. |
| K4 | Wortlaut der Antwort, Sätze unter „Nicht modelliert“ und Docstrings berichtigt. |
