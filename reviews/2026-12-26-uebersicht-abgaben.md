# Übersichtsseite „Abgaben in Land und Gemeinde“ (26. 12. 2026)

Seite `site/landesabgaben.md` (49 Zeilen in sechs Tabellen), Werte aus `LandesAbg/Uebersicht.lean`, neu modelliert `TourismusAbg/Ferienwohnungen.lean`, Fragen in `Fragen/Landesabgabenuebersicht.lean`.

## Zeile → Funktion → Paragraf → Dokument

Alle RIS-Nummern je Zeile stehen in der Spalte „Gesetz und Modell“ der Seite und in `stand/`.

| Tabelle (je Land) | Funktionen | Bestimmungen |
|---|---|---|
| Übernachten (9) | `Naechtigungsabgabe.satz`, `abgabe.altersgrenze`, `wienSatz` | Bgld §§ 20, 21; K-AAG §§ 3, 4; NÖ §§ 14 bis 16; Oö § 48; SNAG §§ 4, 5; StNAG § 4 samt Verordnung; Tir §§ 4, 6; Vbg §§ 15, 16; Wien §§ 11, 14 |
| Zweitwohnung und Leerstand (9) | `Wohnsitzabgaben.rahmen`, `vbgJeQm` | K-ZWAG §§ 7, 8; ZWAG §§ 7, 9, 10, 13; StZWAG §§ 4, 7, 8; TFLAG §§ 3, 4, 6, 7, 9, Verordnung; Vbg ZAG §§ 2, 5 |
| Pauschale (9) | `Ferienwohnungen.*`, `kaerntenPauschale`, `stmkPauschale` | Bgld §§ 2, 22; K-AAG §§ 2, 4, 14; NÖ § 13; Oö §§ 54, 55, 57; SNAG §§ 11, 12; StNAG § 4; Tir AufenthaltsabgabeG §§ 6, 7; Vbg TourismusG §§ 15, 18; Wien § 11 |
| Hund (9) | `Hundeabgabe.grenze`, `befreiungen`, `HAG.hoechstbetrag` | Bgld §§ 2, 3; K-HAG §§ 2, 5; NÖ §§ 2, 3; Oö § 15; Stmk §§ 4, 5; Tir §§ 1, 4; FAG § 17; Wien § 3 |
| ORF (4) | `Sonderabgaben.orfLandesabgabe` | Bgld § 3; K-LMFG § 3; StKSAG § 2; Tir § 2 |
| Bauen (9) | `Aufschliessung.*`, `Verkehrsflaechenbeitrag.*`, `Sonderabgaben.bauabgabe` | Bgld KanalabgabeG § 4; K-GKG § 21, K-GWVG § 20; NÖ BauO § 38; Oö ROG § 26, BauO § 20; Salzburg §§ 3, 11; Stmk BauG § 15; TVAG § 7; Vbg § 13; Wien § 51 |

## Auslegungen

* Oö: Freizeitwohnungspauschale und Zuschlag wie im neuen Modul. Die Ortstaxe seit November 2026 ist 2,60 Euro, für einzelne Gemeinden heben Verordnungen der Landesregierung sie an; das Modell führt die Verordnung als Eingabe.
* Tirol: Assistenzhunde sind befreit, weil § 17 Abs 3 Z 2 FAG 2024 sie ausnimmt (das Tiroler Gesetz nennt sie nicht).
* FAG 2024: § 16 Abs 1 Z 4 ordnet Zweitwohnsitzabgaben nur ein; das freie Beschlussrecht (§ 17 Abs 3) nennt sie nicht.

## Korrekturen (auch in CORRECTIONS.md)

* Vorher: für Oberösterreich nur Grundverkehrsgesetz und Beitragsgruppenordnung gefunden. Nachher: Freizeitwohnungspauschale (§§ 54 bis 57 Oö. Tourismusgesetz) und Burgenland § 22.
* Vorher: Gemeinden könnten sich unmittelbar auf § 16 Abs 1 Z 4 FAG 2024 stützen. Nachher: § 16 ist keine Ermächtigung.

## Offen und nicht erfasst

* Ferienwohnungspauschale für Niederösterreich und Wien nicht gefunden; Steiermark nur für Wohnwagen und Mobilheime.
* Kärnten: Straßenbeitrag (§ 23 K-StrG) nur verlinkt, nicht modelliert.
* Salzburg: älterer Höchstbetrag der Verordnung LGBl. Nr. 83/2023 neben dem Gesetz; Anwendung des Rundfunkabgabegesetzes unklar.
* Von den Verordnungen der Gemeinden ist nur die Wiener Hundeabgabe gelesen. Von den Anhebungsverordnungen in Oberösterreich und Tirol sind nur Beispiele gelesen.
* Vorarlberg: die heutigen, angepassten Beträge zu Gästetaxe und Zweitwohnungsabgabe wurden im RIS nicht gefunden.
* Kein Entscheidungsbaum „Zahle ich für meine Zweitwohnung?“: neun Länder mit zwei Fassungen und drei Abgabenarten ergeben kein lesbares Bild; die Tabelle leistet das besser.

## Prüfungen

* Die Befunde des Reviews und ihre Erledigung stehen im Review-Bericht.
* Seitentest: 49 Zeilen, 103 Zellen. Die drei Proben aus dem Review (Wiener Breite, Kärntner Wasserbeitrag, gestrichene Befreiungen) werden erkannt.
* Nach dem Fix: die geänderten Module bauen mit `--wfail`; Mutation der geänderten Funktionen 13 gültig, 12 getötet, 1 gleichwertiger Überlebender (`bgldMobilie`, Fläche 1 statt 0).

## Gate

Volles Gate am 26. Dezember 2026 auf `778ed2cfa`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
