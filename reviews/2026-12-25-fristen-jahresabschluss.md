# Fristen im Alltag: Jahresabschluss samt COVID-Verlängerungen (25. Dezember 2026)

## Auftrag und Ergebnis

Harald: „Jahresabschlüsse bei Gesellschaften (GmbH usw). Da gab es während der COVID Zeit Ausnahmen, 2x Verlängerungen, danach wieder wie üblich. Das sollte konsolidiert drinnen sein.“

Neu: `UGB/JahresabschlussPandemie.lean` (Aufstellung, Versammlung, Offenlegung je Bilanzstichtag), Abschnitt ‚Firma: Jahresabschluss‘ auf `site/fristen.md` mit der Tabelle ‚In der COVID-Zeit galt länger‘, drei Zeilen in `Alltagsfristen/Uebersicht.lean`, drei Fragen, Fehlerseite `site/fehler/covid-gesg-bilanzstichtage.md`.

## Herleitung je Zeitraum

Alle Grenzen sind Bilanzstichtage. „Frist für die Aufstellung am 16. März 2020 noch nicht abgelaufen“ (§ 4 Abs 3 Satz 1): beim Stichtag 13. Oktober 2019 endeten die fünf Monate am Freitag, 13. März 2020, beim 14. Oktober erst am Montag, 16. März.

| Stichtag | Aufstellung | Offenlegung | Grundlage |
|---|---|---|---|
| bis 21. Juni 2019 | 5 Monate | 9 Monate (21. Juni: offen, Fristende 21. März) | § 222 Abs 1, § 277 Abs 1 UGB |
| 22. Juni bis 13. Oktober 2019 | 5 Monate | 9 Monate + 40 Tage (22. März bis 30. April 2020 nicht eingerechnet) | § 2 1. COVID-19-JuBG; OGH 6Ob30/21m (Stichtag 30. 9. 2019: 9. 8. 2020) |
| 14. Oktober 2019 bis 30. Juni 2022 | 5 Monate, bis 9 wenn infolge der Pandemie nicht früher möglich | 12 Monate (ohne Bedingung) | § 3a, § 4 Abs 3 COVID-19-GesG; OGH 6Ob101/21b |
| 1. Juli bis 30. Oktober 2022 | wie vorher, höchstens bis 31. März 2023 | 30. Juni 2023; wo 9 Monate später enden, dazwischen offen | § 4 Abs 3 Satz 3 idF BGBl I 224/2022 |
| ab 31. Oktober 2022 | 5 Monate | 9 Monate | § 4 Abs 3 Satz 2, 3; OLG Innsbruck 3R56/24w (Stichtag 31. 12. 2022: 30. 9. 2023) |

Versammlung (§ 2 Abs 1 bis 3: zwölf Monate des Geschäftsjahrs, ohne Bedingung der Pandemie): Endeten die acht Monate vor dem 22. März 2020 (Stichtag bis 21. Juli 2019), bleiben acht; Stichtage 22. Juli 2019 bis 30. Juni 2022 zwölf; bis 31. Oktober 2022 offen (§ 2 galt nur bis 30. Juni 2023); danach acht.

## Fassungen

| BGBl I | ausgegeben | § 3a ganz für Stichtage vor | Übergangsregel | RIS-Dokument § 4 |
|---|---|---|---|---|
| 16/2020 | 21. März 2020 | noch kein § 3a | | |
| 24/2020 | 4. April 2020 (§ 3a, § 4 Abs 3 eingefügt) | 1. August 2020 | | `NOR40222714`, `NOR40223000`, `NOR40224118` |
| 156/2020 | 23. Dezember 2020 | 1. Jänner 2021 | | `NOR40229619` |
| 246/2021 | 31. Dezember 2021 | 1. Oktober 2021 | 1. 10. 2021 bis 30. 1. 2022: 30. 6. und 30. 9. 2022 | `NOR40240425` |
| 72/2022 | 10. Juni 2022 | 1. Jänner 2023 (siehe Fehlerseite) | 1. 1. bis 29. 4. 2022: 30. 9. und 31. 12. 2022 | `NOR40244256` |
| 224/2022 | 30. Dezember 2022 | 1. Juli 2022 | 1. 7. bis 30. 10. 2022: 31. 3. und 30. 6. 2023 | `NOR40249085` |

Maßgeblich ist der zuletzt kundgemachte Text. Er ersetzt die früheren Übergangsregeln (224/2022 nimmt Stichtagen 31. Oktober bis 30. Dezember 2022 die 72/2022 gegebene Verlängerung, bevor eine dieser Fristen abgelaufen war).

**Verlängerung nach Fristablauf:** 246/2021 (31. 12. 2021) erfasst auch Abschlüsse, deren übliche Frist schon abgelaufen war (Offenlegung bis Ende März 2021, Aufstellung bis Ende Juli 2021 für Stichtage ab 1. Jänner 2021). 224/2022 hob die Endtage für Stichtage 1. Jänner bis 29. April 2022 auf, obwohl der Aufstellungsendtag 30. September 2022 schon vorbei war. Das Modell rechnet den Wortlaut; was mit verhängten Zwangsstrafen geschieht, ist nicht modelliert.

## Freie Tage

* Aufstellung und Einreichung: nächster Werktag (Art 5 EuFrÜb, § 903 ABGB, RS0017550), wie `RechnungslegungFristen.rechtzeitigBis`; eine eigene Entscheidung zu § 277 UGB fand sich nicht (Suchen: ‚'§ 277 UGB' UND 'Art 5 EuFrÜb'‘ 0, ‚'§ 277 UGB' UND '§ 903 ABGB'‘ 0).
* Versammlung: offen (`GmbHG.Generalversammlung34.achtMonateEnde35`); die Seite sagt ‚nicht sicher, früher handeln‘.
* Der 24. Dezember zählt mit.

## Funktionen und tragende Worte

| Funktion | Stelle | tragende Worte |
|---|---|---|
| `regel` | § 4 Abs 3 COVID-19-GesG | „letztmalig anzuwenden, die vor dem 1. Juli 2022 liegen“; „nach dem 30. Juni 2022, aber vor dem 31. Oktober 2022“ |
| `aufstellungRechtzeitig` | § 3a Abs 1 | „nicht möglich“, „um höchstens vier Monate überschritten“ |
| `offenlegungEnden` | § 3a Abs 2 | „spätestens zwölf Monate nach dem Bilanzstichtag“ |
| `versammlungRechtzeitig` | § 2 Abs 1, 3 | „innerhalb der ersten zwölf Monate“ |

## Geänderte veröffentlichte Ergebnisse und Signaturen

* `UGB.OffenlegungJahresabschluss.einreichungRechtzeitig`: Vorher neun Monate für jeden Stichtag. Nachher je Stichtag (Tabelle oben). Beispiel Stichtag 31. Dezember 2019: Einreichung am 1. Oktober 2020 vorher `nein`, nachher `ja`. Bestimmung § 3a Abs 2 COVID-19-GesG. Eintrag in `CORRECTIONS.md`.
* `UGB.UeberwachungUebermittlungspflicht.fristAbgelaufen` übernimmt das (Docstring angepasst). Signaturen unverändert.
* Neu: `OffenlegungJahresabschluss.offenlegung_pandemie`.
* Nach dem Review: `JahresabschlussPandemie.versammlungRechtzeitig` gibt `Option Wertung` (`none` am oder vor dem Bilanzstichtag).

## Vergleich mit anderen Modulen

* `GenG.Rechnungswesen`: `abschlussRechtzeitig` (offen für Stichtage 14. 10. 2019 bis 30. 10. 2022 in den Monaten 6 bis 9, Ende 31. 3. 2023) und `offenlegungRechtzeitig` (erst ab Stichtag 31. 10. 2022) widersprechen dem neuen Modul nicht. Nicht geändert.
* `PSG.Pruefung`: Die Privatstiftung legt nicht offen (§ 18 PSG), § 3a nennt sie nicht.
* `UGB.OffenlegungJahresabschluss`: siehe oben.

## Lesarten und Widersprüche

* **31. Dezember 2021:** OLG Wien 6R266/25v nennt als Ende den 30. Dezember 2022; nach dem Wortlaut und § 902 ABGB ist es der 31. Dezember 2022, ein Samstag, also 2. Jänner 2023. Seite und Frage nennen den 2. Jänner 2023; der Beschluss steht als Spannung im Modul.
* **Oktober 2022:** Der 30. Juni 2023 ist kürzer als neun Monate; ob § 277 daneben bleibt, sagt der Text nicht.
* **Unmöglichkeit (§ 3a Abs 1):** `Wertung` des Einzelfalls; die zwölf Monate zur Offenlegung hängen nicht an ihr.
* **Frühjahr 2020 bei der Offenlegung:** OGH 6Ob101/21b gibt keine 40 Tage zu den zwölf Monaten.

## Rechtsprechung: Abfragen (25. Dezember 2026, Justiz)

‚COVID-19-GesG Offenlegung‘ (14), ‚'§ 2 1. COVID-19-JuBG' UND Offenlegung‘ (4), ‚'§ 4 Abs 3 COVID-19-GesG'‘ (3), ‚COVID-19-GesG rückwirkend Offenlegung‘ (0), ‚COVID-19-GesG Aufstellungsfrist‘ (0), dazu die beiden Abfragen oben. VwGH ‚COVID-19-GesG‘ (2 Treffer, nicht zum Jahresabschluss gelesen). VfGH nicht abgefragt.

## Seite und Test

Die Tabelle hat drei Zeilen, die COVID-Tabelle drei Zeiträume. Steuererklärungen sind nicht erfasst: Es gibt kein Modul zu § 134 BAO; die Seite sagt das. Der Test `verify/test_uebersicht_fristen.py` vergleicht die COVID-Zeilen zeichengenau, jede Tabellenzeile und den Text außerhalb mit Prüfsummen und jedes Datum der COVID-Teile mit einem Satz des Moduls. Probeänderungen (alle erkannt): Dauer 9 → 6, COVID-Zeile 12 → 10, Endtag 2023 → 2024, Grenztag 22. → 23. Juni, NOR von § 277, Domain eines Links, Modulpfad, gelöschte COVID-Zeile, Datum der Versammlung, ‚und‘ → ‚oder‘, Beispieldatum, ‚neun Monaten‘ → ‚acht‘, Freie-Tage-Zelle, vertauschter Spaltenkopf, Datum im Satz ‚wieder die übliche Frist‘, gelöschte Haupttabellenzeile.

## Mutationsprüfung

`tools/mutiere.py -j 1` auf `UGB/JahresabschlussPandemie.lean`: 106 Mutanten, 95 gültig. Im ersten Lauf überlebten 17, davon 13 an der Versammlungsregel; dafür kam `pandemie_versammlung_grenzen` dazu (Nachlauf `--def versammlungRechtzeitig versammlungsregelBis`: 30 gültig, 30 getötet). Die übrigen vier sind gleichwertig:

* `verlaengertBis`, `&&` → `||` und `Datum.lt` → `Datum.le`: Für jeden gedeckelten Stichtag sind die neun Monate nicht vor dem 31. März 2023, für keinen verlängerten danach.
* `offenlegungEnden`, Kalender `.offen` → `.ja`: `HemmungFruehjahr2020.endenMonate` legt die Karfreitagsfrage in `tageMit` selbst fest.
* `offenlegungEnden`, `Datum.lt` → `Datum.le` am Deckel: Bei Gleichheit sind beide Zweige derselbe Tag.

`offenlegungRechtzeitig` hat keinen gültigen Mutanten.

## Offen

* Materialien zu BGBl I 224/2022 (IA 2982/A, AB 1850) nicht gelesen. Zu 72/2022 ist AB 1466 gelesen (26. Dezember 2026).
* Zwangsstrafen nach verlängerten Fristen, virtuelle Versammlung (§ 1), § 2 Abs 4 nicht modelliert.
* Fristen der Steuererklärung nicht auf der Seite.

## Gate

Volles Gate am 26. Dezember 2026 auf `6df734070`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
