# Review: Bundes-Umwelthaftungsgesetz und Bundes-Stiftungs- und Fondsgesetz 2015 (erste Module)

## Umfang
`AustrianLawLean/BUHG/Anwendung.lean` (§§ 2, 3, 8, 14, 18, 20006304), `AustrianLawLean/BStFG/Schwellen.lean` (§§ 2, 8, 19, 20, 21, 25, 27, 20009435), `AustrianLawLean/Fragen/StiftungUmwelthaftung.lean`. Gelesen: beide Gesamttexte (Stand 29. 12. 2026), zuerst nur die Signaturen, Sätze und Fragen; dazu Kopfdaten der NOR-Dokumente im Zwischenspeicher, Vorfassungen, gespeicherte Judikatur. `tools/stellen.py`: 0 Fehler, 9 Warnungen. NOR-Nummern und „seit“-Daten der zwölf geltenden Fassungen stimmen.

## Schritt 1 (eigene Antworten vor dem Lesen der Begründungen)
* § 19 Abs 2 / § 20 Abs 6: 1.000.000,00 Euro übersteigt nicht, 1.000.000,01 schon (je beide Jahre). § 20 Abs 6 Satz 3: zwei Jahre nicht darüber, dann entfällt die Pflicht. Ob in § 19 Abs 2 die Arten zwischen den Jahren gemischt werden dürfen, ist offen.
* § 8 Abs 1 Z 3: 49.999,99 nein, 50.000,00 ja (nur diese Ziffer). § 27 Abs 1 Z 4: 49.999,99 ja bei Kostendeckung, 50.000,00 nein; ob ein später wieder aufgefülltes Vermögen zählt, ist offen.
* § 18 Z 3, Emission 20. 6. 2009: am 20. 6. 2039 nicht ausgeschlossen, am 21. 6. 2039 ausgeschlossen; welcher Tag der Prüfungstag ist, sagt der Text nicht.
* § 21 Abs 2: Z 2 bei 40 nein, bei 41 nach Beträgen; Z 3 bei 300 nein, bei 301 nach der Leitung. § 25 Abs 1: 59 Monate nein, 60 nach den übrigen Merkmalen.
* § 2 Abs 1 Satz 2 sagt, wann die Verwendung nicht schadet, nicht, dass eine Stiftung mit Ausschlussklausel keine ist. § 18 Z 2: „unzweifelhaft“ heißt, im Zweifel kein Ausschluss. Nicht abgedeckt: § 8 Abs 3 Schlussteil (Ersatzanspruch), § 20 Abs 6 („ab dem folgenden Rechnungsjahr“, Entfall).

Die Randtag-Beispiele beider Module sind rechnerisch richtig und stimmen mit diesen Werten.

## Befunde
1. **Klasse 1** · `Fragen/StiftungUmwelthaftung.lean:57`. „Ein folgendes Jahr über 1 Million Euro kann die Pflicht trotzdem auslösen“ ist falsch: Nach 900.000 Euro im zweiten Jahr braucht es „in zwei aufeinander folgenden Rechnungsjahren jeweils höher als 1 Million Euro“, also noch zwei Jahre. Offen ist die Antwort nur, weil die Pflicht aus früheren Jahren noch bestehen kann („entfällt, sobald der Schwellenwert in zwei aufeinander folgenden Rechnungsjahren nicht mehr überschritten wird“). Antwort so begründen.
2. **Klasse 1** · `BStFG/Schwellen.lean:164` `stiftungBleibt`. `ausschluss = ja` ergibt immer `nein`, auch wenn gar kein Vermögen verwendet wird: Jede Stiftung mit Klausel nach § 7 Abs 2 Z 7 wäre keine mehr. Ebenso folgt aus fehlender Sicherstellung ein `nein` durch Umkehrschluss („Vorbehaltlich eines Ausschlusses … schadet die Verwendung … nicht, wenn sichergestellt ist …“). Vorschlag: `verwendungUnschaedlich` mit `ja` oder `offen` bzw. die Verwendung als Voraussetzung eingeben und den Sinn von `nein` als Lesart ausweisen. Kommentar Zeile 167 ist zudem verstümmelt.
3. **Klasse 1** · `BStFG/Schwellen.lean:174,197`. `jahresabschlussPflicht 0 0 = offen`, obwohl Satz 3 für zwei Jahre nicht darüber den Entfall anordnet. Vorschlag: beide ≤ Grenze → `nein` (nach Abs 6), genau eines darüber → `offen`.
4. **Klasse 1** · `BUHG/Anwendung.lean:62-67`. „in Vwgh, Lvwg und Vfgh … kein Treffer“ ist überholt: Im Zwischenspeicher der Flotte (`state/ris-web/umwelthaftung-laender-uhg/`) liegen KLVwG-691/6/2016 (27. 10. 2016) zu § 18 Z 1, Z 2 und § 2 Abs 2 sowie VwGH Ra 2015/07/0169 (28. 1. 2016), Ra 2017/07/0001 und KLVwG-440/4/2019 zum B-UHG. Das LVwG nennt „unzweifelhaft“ eine „Beweislastregelung zugunsten des Fortbestehens der Tätigkeit“; der VwGH wies die Revision wegen Bindung an die Rechtsansicht zu § 2 Abs 2 zurück (keine Sachentscheidung dazu). Entscheidungen lesen und eintragen; RIS-WEB sagt selbst „Bvwg und Lvwg nicht gesucht“.
5. **Klasse 2** · `BUHG/Anwendung.lean:56,123`. § 18 Z 2 „die unzweifelhaft vor dem Inkrafttreten … beendet war“: Bloße Zweifel am Ende schließen nicht aus. `offen` liefert `offen`; der Kopf muss sagen, dass die Eingabe „unzweifelhaft beendet“ meint und Zweifel `nein` sind (oder umrechnen). Die behauptete „Voreinstellung `offen`“ gibt es in der Signatur nicht.
6. **Klasse 2** · `BUHG/Anwendung.lean:111`, `Fragen…:27`. „wenn seit den … Emissionen … mehr als 30 Jahre vergangen sind“ nennt keinen Prüfungstag; die Frage setzt still die Feststellung des Schadens. Lesart unter „Annahmen“ nennen.
7. **Klasse 2** · `BStFG/Schwellen.lean:60,289`. „unterschritten hat“ als niedrigster Stand aller Zeiten ist eine offene Lesart, fest im Code und ohne Satz, der den Unterschied zum wieder aufgefüllten Vermögen zeigt. `offen` ausgeben oder die Lesart als Eingabe führen.
8. **Klasse 2** · `BStFG/Schwellen.lean:58,184`. Dasselbe für den Höchstbetrag je Jahr: Einnahmen im Jahr 1 und Ausgaben im Jahr 2 ergeben `ja`; der Satz „gewöhnliche Einnahmen oder gewöhnliche Ausgaben oder Ausschüttungen jährlich … in zwei aufeinanderfolgenden Jahren übersteigen“ erlaubt auch „dieselbe Art“. Mischfall `offen`.
9. **Klasse 2** · Tags: `BStFG:160` `@key …/p2/abs1` deckt Satz 1 (Stiftungsbegriff) mit, modelliert ist nur `abs1/satz2`. `BStFG:189` `@key p20/abs6` deckt „ab dem folgenden Rechnungsjahr“, den UGB-Verweis und den Entfall nicht. `BUHG:183` § 8 Abs 3 Schlussteil („Anspruch auf Ersatz“) hat weder `@key` noch `@nicht-modelliert`.
10. **Klasse 2** · `BStFG:138`. § 28 Abs 2 dritter Satz: Für Stiftungen von Todes wegen, „die bereits vor Inkrafttreten dieses Bundesgesetzes letztwillig angeordnet wurden“, gilt das Gesetz von 1975, auch bei späterem Errichtungstag. `errichtungsvermoegenAm` prüft nur den Tag; als Annahme nennen.
11. **Klasse 3** · `BStFG:81`. Der Befund zu § 19 Abs 2 nennt `ein_jahr_genuegt_nicht`; der Satz handelt von `jahresabschlussPflicht` (§ 20 Abs 6). Für § 19 einen eigenen Satz nennen; „genügt nicht“ heißt dort `offen`, nicht „nein“.
12. **Klasse 3** · Zitate: `BStFG:44` „zusammen in Summe 300 übersteigen“, Gesetz: „übersteigt“. `BStFG:49` lässt „, RGBl. Nr. 337/1914,“ ohne „…“ weg. `BUHG:57,164,182` und `BStFG:61` u. a.: eigene Wörter in „…“ statt ‚…‘.
13. **Klasse 3** · `BStFG:22`. „Abs 6 Satz 2 (Entfall …) ist dort nicht verglichen“: Der Entfall ist Satz 3, und Abs 6 in `NOR40178257` (gespeichert, W4) ist in allen drei Sätzen gleich der geltenden Fassung.
14. **Klasse 3** · `BUHG:120` `uebergangsausschluss`: `nein` heißt ausgeschlossen, `ja` nicht ausgeschlossen, also umgekehrt zum Namen (etwa `anwendbarNachUebergang`; `ja` prüft nur § 18). Die Erklärung von `ja`/`nein`/`offen` ist in die `@nicht-modelliert`-Zeile (116) gerutscht. `zusammenhangNoetig` sagt ebenfalls nicht, was `ja` heißt.
15. **Klasse 3** · `Fragen…:45`. „Für einen Fonds gilt dieselbe Grenze“ hat keinen Satz (nur `istStiftung = true`); `errichtungsvermoegen false 4500000 … = nein` ergänzen. `BStFG:310` „bei einziger Leitung“ → „einheitlicher“. Beide Modulköpfe nennen interne Pfade bzw. „Leserbericht“; für das öffentliche Repository ersetzen.

## Nicht geprüft
Volltexte der in Befund 4 genannten Entscheidungen nur ausschnittsweise (LVwG-691 und VwGH 2015), die übrigen nicht; Judikatur zum BStFG nicht gelesen; VStG-Fassungen (§§ 19, 22, 31) im Kopf von BUHG nicht nachgeprüft; kein `lake build`, keine Zitat- oder Mutationsläufe. `stand/BUHG-20006304.json` und `stand/BStFG-2015-20009435.json` waren zum Zeitpunkt des Reviews nicht eingecheckt (`git status`).

## Erledigung

| Nr. | Klasse | Erledigung |
|---|---|---|
| 1 | 1 | Frage 4 neu gefasst: ein späteres Jahr über 1 Mio. löst die Pflicht nicht aus; frühere Pflicht offen (`Fragen/StiftungUmwelthaftung.lean`). |
| 2 | 1 | `stiftungBleibt` hat die Eingabe `verwendet`; ohne Verwendung bleibt die Stiftung; Ausschluss und Sicherstellung nur bei Verwendung (`verwendungUnschaedlich`). Kein `nein` aus fehlender Sicherstellung (Umkehrschluss vermieden). |
| 3 | 1 | Nicht geändert: zwei Jahre unter der Schwelle geben `offen`. Begründung im Modul: die Pflicht kann aus früheren Jahren fortwirken (§ 20 Abs 6 Satz 3), ein späteres Jahrespaar kann sie auslösen. |
| 4 | 1 | Rechtsprechung neu: KLVwG-691/6/2016 (27. 10. 2016) zu § 18 Z 2: „unzweifelhaft“ als Beweislastregelung. Daraus die Eingabe `taetigkeitVorInkraftBeendet` (Zweifel = nicht nachgewiesen). Die Titelsuchen bleiben als Trefferzahl genannt. |
| 5 | 2 | Eingabe definiert (ja = nachgewiesen, nein oder Zweifel = nicht nachgewiesen, offen = nicht geprüft); „Voreinstellung offen“ gestrichen. |
| 6 | 2 | Annahme „Prüfungstag“ im Kopf: Eingabe `heute`, der Text nennt keinen Tag. |
| 7 | 2 | Lesart beibehalten (Eingabe ist der niedrigste Stand, Vermögen nach Unterschreitung spielt keine Rolle); im Kopf als Lesart benannt. Kein Alternativwert eingebaut. |
| 8 | 2 | Mischfälle: Eingabe `gleicheArt` in `schwelleZweiJahre`, `pruefpflicht`, `jahresabschlussPflicht`, `aufsichtZ2`; ohne ja ist das Ergebnis `offen`. |
| 9 | 2 | Tags: `p2/abs1/satz2` mit `satz1` nicht modelliert; `p20/abs6/satz1` mit Satz 2 und 3 nicht modelliert; `p8/abs3/s1` als Schlussteil zu `kostenbefreit` getaggt. |
| 10 | 2 | § 28 Abs 2 Satz 3 (Todes wegen, Gesetz von 1975) als nicht modelliert genannt. |
| 11 | 3 | Befund § 19 nennt jetzt `ein_jahr_genuegt_nicht_pruefer` (eigener Satz für § 19). |
| 12 | 3 | „übersteigt“ nach dem Wortlaut von § 21 Abs 2 Z 3 lit b (Cache NOR40178258); RGBl. im § 27-Zitat ergänzt. Eigene Wörter in „…“ nicht alle geprüft (offen). |
| 13 | 3 | Entfall ist Satz 3; Abs 6 in der Fassung 2016 gleich in allen drei Sätzen. |
| 14 | 3 | Umbenennung: `uebergangsausschluss` → `uebergangAnwendbar` (ja = anwendbar); `zusammenhangNoetig` im Kopf erklärt. |
| 15 | 3 | Fonds-Beispiel `errichtungsvermoegen false 4500000` ergänzt; „einziger Leitung“ → „einheitlicher Leitung“; Leserbericht- und Pfadangaben aus den Modulköpfen entfernt. |
