# Review: Tirol, Krankenfürsorge der Bediensteten (Landeslehrer 20001062, Landesbeamte 20001063, Innsbruck 20000309)

Unabhängige Prüfung durch einen frischen Prüfer (Sonnet), der nur Gesetzestext und Code sah; zuerst aus dem Text, dann Vergleich mit dem Modell.
Dateien: `AustrianLawLean/TirolKrankenfuersorge/{Gemeinsam,Landeslehrer,Landesbeamte,Innsbruck}.lean`, `AustrianLawLean/Fragen/TirolKrankenfuersorge.lean`.

Vorab am Text geprüft und richtig: Prozentsätze (90/95, 95/100, 100, 2/4 Euro, 7,55), Tabelle § 8 Abs 1, Abs 6/7, § 9, 20 km (strikt), 3 Wochen, 1/2/20, Stichtage Innsbruck, Dokumentnummern und Fassungsdaten.

| Nr | Kl | Ort | Befund | Erledigung |
|---|---|---|---|---|
| 1 | 1 | `verlust`, § 8 Abs 6 S 2 | Instandsetzung mit Gesamtgrenze 50 v.H. und „einmalig“ nicht eingegangen | Nicht gerechnet, im Kopf und als `@key`-Absatz benannt; offen |
| 2 | 1 | `gebrauchsdauer`, Zeile 14 | Sehstärkebedingung (0,5 Dioptrien) nicht geprüft | Nicht gerechnet, im Kopf benannt; offen |
| 3 | 1 | `zweiterSehbehelf`, § 9 Abs 2 lit b | Kombination Gleitsicht und Einmaligkeit fehlten | Behoben: Parameter `kombination`; ohne Kombination `offen` |
| 4 | 1 | `beitragsZeitraum`, § 1 Abs 2 Innsbruck | Zeitraum über den Tag hinaus ergab `nein` | Behoben: zwei Daten (Beginn, Ende); über den Tag hinaus `offen`; Beispiel 1.1. bis 31.12.2004 |
| 5 | 1 | `kuraufenthalt`, § 14 Abs 6 | Ohne Direktverrechnung `ja` bei drei Anwendungen | Behoben: Parameter `direktverrechnung`; ohne Direktverrechnung `offen` |
| 6 | 1 | `kuranwendungenAngemessen` | „in drei Wochen“ nicht geprüft | Behoben: Parameter `tage`; über 21 Tage `offen` |
| 7 | 2 | § 8 Abs 6 S 3 (Härtefall) | nicht erwähnt | Im Kopf unter „Nicht gerechnet“ benannt |
| 8 | 2 | § 3a, § 4, § 5 | nicht erwähnt; Beträge galten auch für Angehörige mit eigener Versicherung | Behoben im Kopf und als `@nicht-modelliert p3a/abs1` und `p3a/abs2`; Eingabe muss ausschließen |
| 9 | 2 | § 3 Abs 1 Schlussteil | Fall ohne Höchstgrenze | Als Annahme genannt (Höchstgrenze vorausgesetzt) |
| 10 | 2 | § 3 Abs 2 letzter Satz | Absehen von der Rezeptgebühr | Im Kopf unter „Nicht gerechnet“ |
| 11 | 2 | `gebrauchsdauerMonate`, „Z 9 und 13“ | Lesart nicht mit Beleg | Annahme im Kopf; Beleg `gebrauchsdauerMonate .rollstuhl 14 = 60` |
| 12 | 2 | § 8 Abs 1 Vorbehalt BLKUFG § 43 Abs 3; „weich“ | Vorbehalt fehlte | Im Kopf und als Annahme benannt |
| 13 | 2 | `aerztlicheHilfe` (Beamte) stationär | stationärer Zahnersatz | Im Kopf unter „Nicht gerechnet“ benannt; offen |
| 14 | 2 | Befund Lehrer, Kieferregulierung | falsche Altersgrenze | Behoben |
| 15 | 2 | Befund Beamte, „höherer Satz je Leistung“ | falsch | Behoben |
| 16 | 2 | § 14 Abs 5 S 2, Jahreslesart | ärztlich verordnete Kuranwendungen nicht genannt | Im Kopf unter „Nicht gerechnet“; Lesart steht in Annahmen |
| 17 | 2 | § 9 Abs 1 S 1, § 12 Abs 2 S 2 bis 4 | nicht deklariert | Als `@nicht-modelliert p9/abs1` und im Kopf |
| 18 | 2 | § 3 Abs 10 Privatleistung | Ausschluss fehlte | Als `@nicht-modelliert`-Zusatz in `p3/abs10` |
| 19 | 3 | Satznamen in Modultabellen und Befunden | `beitrag_grenze`, `kostenersatz_abs1_95`, `abs1_deckel_tarif` existierten nicht | Behoben |
| 20 | 3 | Befund Beamte zu Abs 8 | Ergo/Logo/Psycho unterschlagen | Behoben |
| 21 | 3 | Fragen; Rechtsprechungssatz | „48 Euro im Jahr“; „kein Entscheidungstext“ ungenau | Behoben: Frage „insgesamt 48 Euro“; Kopf: nur Rechtssätze unter dem Titel abgefragt |

Offene Punkte (nicht behoben): Befund 2 (Sehstärkebedingung), Befund 1 (Instandsetzung und Gesamtgrenze), Befund 13 (stationärer Zahnersatz), Rechtsprechung je Bestimmung nicht abgefragt.
