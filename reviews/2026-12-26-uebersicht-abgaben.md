# Übersichtsseite „Abgaben in Land und Gemeinde“ (26. 12. 2026)

Seite `site/landesabgaben.md` (40 Zeilen), Werte aus `LandesAbg/Uebersicht.lean`, neu modelliert `TourismusAbg/Ferienwohnungen.lean`, Fragen in `Fragen/Landesabgabenuebersicht.lean`.

## Zeile → Funktion → Paragraf → Dokument

Alle RIS-Nummern je Zeile stehen in der Spalte „Gesetz und Modell“ der Seite und in `stand/`.

| Tabelle (je Land) | Funktionen | Bestimmungen |
|---|---|---|
| Übernachten (9) | `Naechtigungsabgabe.satz`, `abgabe.altersgrenze`, `wienSatz` | Bgld §§ 20, 21; K-AAG §§ 3, 4; NÖ §§ 14 bis 16; Oö § 48; SNAG §§ 4, 5; StNAG § 4 samt Verordnung; Tir §§ 4, 6; Vbg §§ 15, 16; Wien §§ 11, 14 |
| Zweitwohnung, Leerstand, Pauschale (9) | `Wohnsitzabgaben.rahmen`, `vbgJeQm`, `Ferienwohnungen.*`, `kaerntenPauschale` | Bgld § 22; K-ZWAG §§ 7, 8, K-AAG § 4; NÖ § 13; Oö §§ 54, 55, 57; ZWAG §§ 7, 13, SNAG § 11; StZWAG §§ 7, 8, StNAG § 4; TFLAG §§ 4, 9, Verordnung, AufenthaltsabgabeG § 6; Vbg ZAG § 5, TourismusG § 18; Wien § 11 |
| Hund (9) | `Hundeabgabe.grenze`, `befreiungen`, `HAG.hoechstbetrag` | Bgld §§ 2, 3; K-HAG §§ 2, 5; NÖ §§ 2, 3; Oö § 15; Stmk §§ 4, 5; Tir §§ 1, 4; FAG § 17; Wien § 3 |
| ORF (4) | `Sonderabgaben.orfLandesabgabe` | Bgld § 3; K-LMFG § 3; StKSAG § 2; Tir § 2 |
| Bauen (9) | `Aufschliessung.*`, `Verkehrsflaechenbeitrag.*`, `Sonderabgaben.bauabgabe` | Bgld KanalabgabeG § 4; K-GKG § 21, K-GWVG § 20; NÖ BauO § 38; Oö ROG § 26, BauO § 20; Salzburg §§ 3, 11; Stmk BauG § 15; TVAG § 7; Vbg § 13; Wien § 51 |

## Auslegungen

* Oö: Freizeitwohnungspauschale und Zuschlag wie im neuen Modul; Ortstaxe seit November 2026 2,60 Euro.
* Tirol: Assistenzhunde sind befreit, weil § 17 Abs 3 Z 2 FAG 2024 sie ausnimmt (das Tiroler Gesetz nennt sie nicht).
* FAG 2024: § 16 Abs 1 Z 4 ordnet Zweitwohnsitzabgaben nur ein; das freie Beschlussrecht (§ 17 Abs 3) nennt sie nicht.

## Korrekturen (auch in CORRECTIONS.md)

* Vorher: für Oberösterreich nur Grundverkehrsgesetz und Beitragsgruppenordnung gefunden. Nachher: Freizeitwohnungspauschale (§§ 54 bis 57 Oö. Tourismusgesetz) und Burgenland § 22.
* Vorher: Gemeinden könnten sich unmittelbar auf § 16 Abs 1 Z 4 FAG 2024 stützen. Nachher: § 16 ist keine Ermächtigung.

## Offen und nicht erfasst

* Ferienwohnungspauschale für Niederösterreich und Wien nicht gefunden; Steiermark nur für Wohnwagen und Mobilheime.
* Kärnten: Straßenbeitrag (§ 23 K-StrG) nur verlinkt, nicht modelliert.
* Salzburg: älterer Höchstbetrag der Verordnung LGBl. Nr. 83/2023 neben dem Gesetz; Anwendung des Rundfunkabgabegesetzes unklar.
* Verordnungen der Gemeinden sind nicht gelesen.
* Kein Entscheidungsbaum „Zahle ich für meine Zweitwohnung?“: neun Länder mit zwei Fassungen und drei Abgabenarten ergeben kein lesbares Bild; die Tabelle leistet das besser.

## Prüfungen

* Mutation: `Ferienwohnungen` 105 gültig, 104 getötet, 1 Überlebender (unerreichbarer Zweig in `ooeOrtstaxe`, für Oberösterreich liefert `satz` immer einen Wert). `LandesAbg/Uebersicht` 3 gültig, 3 getötet.
* Seitentest: 16 absichtliche Änderungen (Betrag, Alter, RIS-Nummer, Modulpfad, Stand, mindestens/höchstens, Land, gelöschte Zeile und andere) alle erkannt.
* Stichproben am RIS (Nächtigung, Hund, ORF, FAG) ohne Abweichung.
