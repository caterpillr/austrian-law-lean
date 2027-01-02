# Review Tiroler Krankenfürsorge (20001062, 20001063, Innsbruck 20000309)

Methode: erst Normtext und Fragen, dann Code (`AustrianLawLean/TirolKrankenfuersorge/`). Kein Build, keine RIS-Abfrage. Die sieben Fragen (95 Euro, 25 km, zweite Kur, 48 Euro, Zahn 100, 30. 9. und 1. 10. 2004) decken sich mit meiner eigenen Lösung. die Suche nach Nachbarnormen braucht "Tirol <Nummer>"; Nachbarnormen: nur Aufwertungszahl-Verordnungen bzw. Innsbrucker Tarife, keine mit Wirkung.

## Klasse 1 (falsches Rechtsergebnis)

1. `Gemeinsam.kuraufenthalt` (beide `kur`): Bei `tage ≠ 21` wird `direktverrechnung` nicht gelesen. `kuraufenthalt 10 ja ja nein 0 0 = ja`, ohne Direktverrechnung und ohne Aussage zu den Anwendungen. § 14 Abs 6: dann wird "nur" bei angemessener Zahl an Anwendungen geleistet. Der Docstring sagt "Ohne Direktverrechnung ... `offen`", das gilt nur für 21 Tage. Vorschlag: bei `direktverrechnung ≠ ja` unabhängig von der Dauer `offen` (bzw. Anwendungen als Eingabe); Beispiel dazu.
2. `hundertProzentAbs8` (beide), Zweig `nein`: fällt auf Abs 1 zurück. Eine nicht gelistete ärztliche Behandlung ergibt so 90 v.H. (Lehrer) bzw. 95 v.H. (Beamte), nach Abs 7 sind es 95 bzw. 100 v.H. (`hundertProzentAbs8 nein 10000 20000 nein` = 9000 / 9500). Auch Dienstunfall (Abs 9) geht vor. Docstring "Liegt keine der Leistungen vor (`nein`), gilt Abs 1" ist falsch. Vorschlag: `nein` → `offen`, oder Abs 1 nur mit ausdrücklicher Annahme "auch keine andere Sonderregel (Abs 7, 9, § 13)" und passendem Namen.

## Klasse 2 (Behauptung nicht gedeckt / Fehlzitat / Lücke nicht ausgewiesen)

3. Befund in `Landeslehrer.lean` ("Verordnungen über die Aufwertungszahl, Tirol, in den Nachbarnormen"), ebenso "Vorschriften mit Bezug zu anderen Normen" (20000729 bis 20000970) und Arbeitsblatt der Autoren Abschnitt 2: falsch. § 3 Abs 2 verweist auf die Aufwertungszahl nach § 108a Abs 1 ASVG (Bund). Die Tiroler Verordnungen ergehen nach § 23 Abs 4 Tiroler Teilhabegesetz (Präambel von 20000729, 20000861) und haben mit der Rezeptgebühr nichts zu tun. Streichen und ASVG nennen. Dabei vermerken: 7,55 Euro ist der Ausgangsbetrag, ab 1. 1. 2027 kann ein vervielfachter Betrag gelten.
4. § 13 Abs 1 (Vorsorgeuntersuchung und angeordnete Seuchenmaßnahmen: 100 v.H. der Tarife, Abs 2 einmal jährlich) steht in keinem der beiden Module, auch nicht unter "Nicht modelliert". `kostenersatzAbs1` gäbe dafür 90/95 v.H. Arbeitsblatt der Autoren "no effect" ist falsch: § 13 ändert das Ergebnis.
5. Arbeitsblatt der Autoren "no effect" auch falsch für § 6 (Abs 2: kein Ersatz bei Selbst- oder Angehörigenbehandlung; Abs 4 Sachaufwand) und § 2 Abs 1 (Leistung nur durch Arzt bzw. Berechtigte). `aerztlicheHilfe` liefert dort einen Betrag; weder Eingabe noch Annahme im Kopf. Ebenso § 7 Abs 3 und 5 (Bewilligung außerhalb des Erstattungskodex, Gratisimpfung) bei `heilmittelErsatz`. Unter "Nicht modelliert" aufnehmen.
6. `Landesbeamte.lean`: der ganze Absatz "Nicht gerechnet" der Lehrer-Datei fehlt (§ 8 Abs 6 Satz 2 und 3, § 43 Abs 3 BLKUFG, Sehstärkebedingung Z 14, Absehen von der Rezeptgebühr, §§ 4, 5, 11, § 14 Abs 5 Satz 2, Einmaligkeit zweiter Sehbehelf). Auch die Annahme zu § 8 Abs 2 "Z 9 und 13" und zu "Kontaktlinsen (weich)" fehlt. Arbeitsblatt der Autoren verweist für die Beamten auf dieses Modul.
7. `gebrauchsdauer .sehbehelf` gibt 24 Monate, auch wenn sich die Sehstärke um 0,5 Dioptrien geändert hat (Z 14: dann gilt diese Dauer nicht). Die `@key p8/abs1`-Docstrings sagen davon nichts; besser Eingabe. `verlust` prüft "einmalig" (§ 8 Abs 6 Satz 1) nicht; die Lehrer-Datei erwähnt "einmalig" nur bei Satz 2.

## Klasse 3

8. § 8 Abs 2 "Z 9 und 13" → 9 und 14 ist eine fest verdrahtete Lesart (wörtlich bliebe für Z 14 die Dauer 24 Monate; 13 sind Rollstühle). Nur Beispiel, kein Satz zum Unterschied; Kandidat für `site/fehler/` (AGENTS 8a) oder `.sehbehelf` unter 15 offen.
9. `Landesbeamte.aerztlicheHilfe`: "stationär → offen" auch für Zahnhilfe. Das "soweit diese nicht tagesklinisch oder stationär" in Abs 7 bezieht sich auf die ärztliche Hilfe, nicht auf Zahnhilfe, Zahnersatz, Kieferregulierung.
10. `Gemeinsam.verlustErsatz`: Docstring "Satz 1 und 2", Satz 2 ("bis insgesamt höchstens") ist nicht gerechnet. `kostenersatzAbs1`: "Z a bis c" heißt lit a bis c.
11. `heilmittel`: § 3 Abs 2 Satz 1 gilt nur für "im Inland bezogene" Heilmittel; fehlt im Docstring. `krankentransport`: "notwendig" und "nächstgelegene Behandlungsstelle" stillschweigend erfüllt.
12. Innsbruck-Kopf: "löst ... ab" ist zu weit (nur für die Innsbrucker Beamten). `rechtsmittel .stadtsenat = nein` meint nur das ordentliche Rechtsmittel im Gemeindeweg. Die Fragen und `gkufgAnwendbar` setzen Anspruchsberechtigung nach §§ 1, 21 GKUFG voraus; in der Frage nicht genannt.
13. Sprache: "Darunter ist das offen" (`kuranwendungenAngemessen`), "Ein Satz mit `offen` wird nicht entschieden: ein Prozentsatz ..." (`Gemeinsam`, Befunde) unverständlich.

## Erledigung

| Fund | Was geschehen ist |
|---|---|
| 1 | Behoben: `Gemeinsam.kuraufenthalt` liest die Direktverrechnung bei jeder Dauer; Beispiel ergänzt. |
| 2 | Behoben: `hundertProzentAbs8` gibt bei `nein` jetzt `offen` und hat den nicht mehr gelesenen Parameter verloren. |
| 3 | Behoben: Die Aufwertungszahl ist die nach § 108a ASVG; die Tiroler Verordnungen sind als nicht einschlägig genannt. |
| 4, 5 | Behoben durch Ausweisung: § 13, § 2 Abs 1, § 6 Abs 2, § 7 Abs 3 und 5 stehen in beiden Modulen unter „Nicht modelliert“. |
| 6 | Behoben: „Nicht gerechnet“ und die Annahme zu § 8 Abs 2 auch im Beamtenmodul. |
| 7, 8 | Nicht geändert: Sehstärkebedingung und Verweis „Z 9 und 13“ bleiben als Annahme ausgewiesen. |
| 9 | Nicht geändert: Zahnhilfe bei stationärer Behandlung bleibt `offen`. |
| 10 bis 13 | Teilweise: Satz in `kuranwendungenAngemessen` verständlich gemacht; übrige Wortlaute nicht geändert. |
