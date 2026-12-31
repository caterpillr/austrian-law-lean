# Review Fleischuntersuchungsgebühren, Nacharbeit (Ktn Gesetz und Verordnung, Stmk Gesetz und StFlUGV 2024)

Ablauf: zuerst Gesetzestexte, Fragen und Signaturen, dann das Modell. Nichts gebaut, Gegenbeispiele von Hand nachgerechnet.
Blind: 7 Einheiten: nein. Halbe erste Einheit: ja, 18,80. Samstag 10 Uhr: ja (an Feiertags-Samstagen 100 %). Bescheid 10.3.: 10.4. reicht.
Vorschuss Stmk: nein. Ktn Aufzeichnungen 16.4.: nein. Ktn Vorschuss: ja, außer gestundet. Antrag 1.4.: Erklärung bleibt. Ersatzfreiheitsstrafe: nach diesem Gesetz nicht.
Kontrolle 2 Stunden: nein, außer Bundestarif. Unbestätigte Überprüfung: nein. Judikatur: VwGH-Rechtssätze „Fleischuntersuchungsgebühr“ am 31.12. erneut 0 Treffer.

## Klasse 1 (falsches Ergebnis für echte Personen)
Keine gefunden.

## Klasse 2 (irreführende Aussage, ungenannte Lesart mit anderem Betrag)
1. `KrntFleischUG/Tarif.lean`, Befund „Große Schlachtstätten zahlen je Tier weniger (`jeTier`)“: falsch für Reh-, Gams-, Muffel- und Damwild (klein 4,74, groß 6,70 Euro; `jeTier … .rehGamsMuffelDam 20` gibt 670). Die Funktion folgt dem Text, der Befund nicht.
2. `StmkFleischUGV/Gebuehren.lean`, `zeitgebuehr` für Hygienekontrollen (Z 3): die Fünf-Minuten-Regel stammt aus § 3 Abs 2 („soweit im Folgenden nicht anderes bestimmt ist“), Abs 3 sagt ohne sie „je angefangene Viertelstunde 24,80 Euro“. Bei 22 Minuten plus Rüstzeit: Modell 49,60, Wortlaut des Abs 3 wohl 74,40. Annahme (2) nennt das nicht (schon im Review vom 30.12., Nr. 14).
3. ebd., `rueckstandZuschlag`: rechnet anteilig, sobald ganze Cent herauskommen (500 Hühner 1,05, 150 Kaninchen 1,65, 10 Kaninchen 0,11 Euro). Der Text sagt nur „je 1000“ bzw. „je 100 Stück“; der Docstring nennt selbst „weder Anteil noch Rundung“ geregelt, gibt `offen` aber nur bei Bruchcent. Anteilig als Lesart nennen oder bei Teilmengen `offen`.
4. `KrntFleischUG/Tarif.lean`, `wegentschaedigung`: bei Betrieben nach § 64 Abs 4 auch der Zuschlag von 0,23 Euro gleich 0. § 6 Abs 4 schließt nur das „Kilometergeld“ aus; § 6 Abs 1 führt den Zuschlag daneben. Offene Lesart, weder genannt noch `offen`.
5. `Fragen`, `frage_fleisch_ktn_strafe`: „Nein“ ohne Vorbehalt; die Subsidiarität steht nur beim Geldbetrag, nach der strengeren anderen Bestimmung kann eine Freiheitsstrafe möglich sein. Besser „Nicht nach diesem Gesetz“. Der Satz beweist zudem nichts zur Ersatzfreiheitsstrafe.

## Klasse 3 (Lücken und Lesarten)
6. `KrntFleischUG/Tarif.lean`, `schlachtungGebuehr`: Hausschlachtung halbiert auch den Satz der großen Schlachtstätte (Rind, 10 je Stunde: 12,22). § 4 Abs 5 nennt nur „die Gebühr gemäß § 1 Abs. 1“; dort `offen` oder Lesart nennen.
7. ebd., `zuschlag`/`Zeitfenster`: Samstag, der Feiertag ist (15.8. und 26.12.2026), nicht geregelt oder benannt; `samstagTag` gibt 50. Die Stmk-Frage `frage_fleisch_stmk_samstag` sagt „Ja, um 50 Prozent“ ohne diesen Vorbehalt (Annahme (3) dort: 100 %) und ohne Bundestarif.
8. ebd., `probenAufwand`: 13,70 und 6,84 Euro je Probe multipliziert; der Text („Probenentnahme, Verpackung und Versand von Proben“) nennt keine Bezugseinheit. Lesart fehlt.
9. `StmkFleischUGV`, `endbeurteilung`: „Gebühr gemäß § 2 Abs. 2“ als 37,60 (statt 14,20) steht nur im Docstring, nicht in den Annahmen; kein Satz zeigt den Unterschied, die Funktion gibt nie `offen`.
10. `Fragen`, `frage_fleisch_ktn_vorschuss`: nennt nur Bezahlung; bei Stundung (§ 212 BAO) besteht ebenfalls kein Rückstand, die Eingabe `nochOffen` sagt das nicht.

## Klasse 4
11. `KrntFleischUG/Gesetz.lean`, `uebermittlungRechtzeitig`: prüft 2020 mit dem unverschobenen 15. März (Sonntag). Untersuchung Februar 2020, Übermittlung 17.3.2020 gibt `nein`, obwohl die Frist bis 16.3. reichte; widerspricht Annahme (4).
12. ebd. (auch `istErklaerung`, `zahlungRechtzeitig`): der Zweig 2020 gibt `offen` ohne obere Grenze, auch für Handlungen Jahre später.
13. `KrntFleischUG/Tarif.lean`, `Tier.kalb`/`.ferkel`: Gewichtsgrenzen (220 kg, 30 kg) stehen nicht am Konstruktor. Die zusätzliche Gebühr nach § 2 Abs 3 fehlt unter „Nicht modelliert“ (genannt nur Laborkosten und Kilometer).
14. `StmkFleischUGV`, `pauschaleErgebnis`: 0 Einheiten geben `betrag 0` statt `offen`.
15. Köpfe: „Für davor und danach geben die Funktionen `nichtImModell`“ (beide Tarifmodule) trifft Funktionen ohne Stichtag nicht (`gebuehr`, `zuschlag`, `grundbetrag`, `viertelstunden`, `mitZuschlag`).
16. `reviews/2026-12-30-fleischuntersuchung-gebuehren.md`, Erledigung: Nr. 1 („drei Wochen, 21 Tage“) und Nr. 3 („bleibt `offen`“) widersprechen dem jetzigen Code (14 Tage, `nein`); der Code ist richtig.
17. `theorem ueberpruefung_unbestaetigt` und `vorschuss_nur_grossbetrieb`: Docstrings allgemein, Sätze nur für einen festen Stichtag.

## Geprüft und richtig
Alle Tabellenzeilen des Ktn § 1 (Ziffer für Ziffer), Tagesdeckel 150,78, Schwellen 10/20/25, § 2 Abs 1 und 2, § 3, § 4 Abs 6 und 7, § 5.
Stmk 37,60/14,20/18,80, Grenze 6/7, § 2 Abs 4 bis 8, Aufwandersatz, Zuschläge; Valorisierung § 2 Abs 3 (mehr als 2 %, Rundung auf 10 Cent, 30-Cent-Grenze 16,66/16,67 %).
Fristen nach § 108 Abs 3 BAO (16.3., 23.3., 12.1.2026), Übermittlung und sechs Monate Verlängerung, Vorschussgrenzen, Strafrahmen.
Nicht geprüft: § 211 Abs 2 BAO (Nachfrist bei Überweisung) zu `frage_fleisch_stmk_faellig`; Text nicht vorliegend.

## Erledigung

| Nr. | Was getan wurde |
| --- | --- |
| 1 | Befund nennt die Ausnahme für Reh-, Gams-, Muffel- und Damwild, Beispiel an der Schwelle. |
| 2 | Neue Funktion `hygienekontrolle` mit `offen`, wo die Lesarten verschieden rechnen; `zeitgebuehr` nur noch für Z 1 und 2. |
| 3 | `rueckstandZuschlag` rechnet nur volle Mengen, angefangene sind `offen`. |
| 4 | Bei § 64 Abs 4 entfällt nur das Kilometergeld, der Zuschlag von 0,23 Euro bleibt. |
| 5 | Frage auf „nach diesem Gesetz“ eingeschränkt; `Strafe.hoechstens` trägt die Ersatzfreiheitsstrafe. |
| 6 | Hausschlachtung in großen Schlachtstätten ist `offen`, Lesart (5) im Kopf. |
| 7 | `Zeitfenster.samstagFeiertag` ist in Kärnten offen; die Steiermark-Frage nennt Feiertag und Bundestarif. |
| 8 | Mehr als eine Probe je Art ist `offen`, Lesart (6). |
| 9 | `endbeurteilung` entfernt; § 4 Abs 4 steht mit Grund unter „Nicht modelliert“. |
| 10 | Stundung steht in der Frage und am Parameter `nochOffen`. |
| 11 | Das Jahr 2020 wird gegen das verschobene Fristende geprüft. |
| 12 | Bleibt: ein verlängertes Ende ist nicht gerechnet, das steht in den Annahmen. |
| 13 | Gewichtsgrenzen an den Konstruktoren, § 2 Abs 3 unter „Nicht modelliert“. |
| 14 | Null Einheiten geben `offen`. |
| 15 | Köpfe sprechen von den Funktionen mit Stichtag. |
| 16 | Der Bericht vom 30. Dezember beschreibt den früheren Stand; maßgeblich ist der Code und dieser Bericht. |
| 17 | Docstrings nennen den festen Stichtag. |
