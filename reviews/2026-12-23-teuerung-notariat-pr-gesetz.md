# Semantische Prüfung: KliBG, WHKZG, Gebührenbremse-Gesetz, Notariatstarifgesetz (23. Dezember 2026)

Grundlage: nur der Diff und die bereitgestellten Gesetzestexte; nichts gebaut, keine RIS- oder Webabfrage.
Klassen: 1 falsches Rechtsergebnis, 2 Widerspruch Prosa/Satz oder Text, 3 überzogen oder unvollständig, 4 Prosa.

## Klasse 1

**F1. § 17a NTG fehlt; die Wertgebühr ist ab 1 060,01 Euro falsch** (`NotTarif/Tarif.lean`: `stufen`, `zuschlag`, `wertgebuehr`).
§ 17a: Es „tritt eine weitere Steigerung dann nicht mehr ein, wenn die sich rechnerisch ergebende letzte Steigerungsstufe dieses
Rahmens weniger als 50 vH des Steigerungsbetrags ausmacht. In diesem Fall erhöht sich die letzte Bemessungsgrundlagenstufe um den
jeweiligen Restbetrag.“ Das Modell zählt jeden Rest als angefangene Stufe. § 17a steht in keinem Abschnitt des Modulkopfs, auch nicht
unter „Nicht modelliert“. (Die Abschnittsüberschrift hängt im RIS erst an § 18; Art. IV BGBl. I Nr. 132/2001 und der Inhalt zeigen,
dass § 17a die Tarifstufen regelt.)
Reststufen unter der Hälfte: Z 3 (30 von 70 Euro), Z 4 (10 von 180), Z 5 (20 von 360), Z 8 (50 von 3 630), Z 11 bis zum Deckel
(110 von 72 670). In Z 6, 7, 9, 10 zählt der Rest.

| Bemessungsgrundlage | Modell | richtig |
|---|---|---|
| 1 090 Euro | 120,30 | 113,40 |
| 1 090,01 | 140,60 | 133,70 |
| 1 500 | 181,20 | 174,30 |
| 1 500 mit § 4 Z 1 | 90,60 | 87,20 (87,15 aufgerundet) |
| 2 180 / 2 180,01 | 262,40 / 292,30 | 235,20 / 265,10 |
| 72 670 / 72 670,01 | 2 310,50 / 2 461,60 | 2 177,80 / 2 328,90 |
| 726 730 / 726 730,01 | 9 865,50 / 10 016,60 | 9 732,80 / 9 883,90 |
| ab Deckel | 16 060,60 | 15 776,80 |

Beim Deckel: 15 776,80, wenn Z 11 als durch den Deckel „umgrenzter Rahmen“ gilt; sonst 15 927,90. 16 060,60 ist in keiner Lesart
richtig. Ob Z 11 ein Rahmen ist, gehört als Lesart in den Kopf.
Betroffen: `wertgebuehr_grenzen`, `wertgebuehr_grenzen_hoch`, `wertgebuehr_deckel`, `wertgebuehr_deckel_allgemein`, die Beispiele
mit 150000, `Fragen/Notariatstarif.lean` (`frage_kaufvertrag_wertgebuehr`, `frage_entwurf_halbiert`), die Befunde (Stufengrenze,
Deckel, „41 Schritte“) und die Modultabelle.
Vorschlag: Höchstzahl der Schritte je Rahmen `(2 * (oben - unten) + schritt) / (2 * schritt)`, Schritte `min` aus angefangenen
Schritten und Höchstzahl; Sätze an 1 060 / 1 060,01 / 1 090 Euro und je ein Fall mit Rest über der Hälfte (Z 6).

## Klasse 2

**F2. Richtung verdreht** (`zeitgebuehr_monoton`, Docstring): „Die Zeitgebühr steigt nie, wenn die Dauer wächst“. Bewiesen ist
`a ≤ b → zeitgebuehr a ≤ zeitgebuehr b`, also: Sie **sinkt** nie.

## Klasse 3

**F3. 2022 und 2023 mit heutigem Wortlaut** (`KliBG/Anspruch.lean`, `anspruch`, `letztes_jahr_2024`): § 9a Abs 1 verlangt die
Voraussetzungen „im jeweiligen Anspruchsjahr“. § 2 Abs 1 wurde durch BGBl. I Nr. 71/2023 geändert (§ 10 Abs 4). `anspruch 2022`
gibt trotzdem `.ja`/`.nein` nach der heutigen Fassung; frühere Fassungen sind nicht gelesen. Entweder auf diese Annahme im
Docstring und Kopf hinweisen oder für 2022/2023 `.offen`.

**F4. Frage ohne Bedingung** (`Fragen/Teuerungszuschuesse.lean`, `frage_heizkostenzuschuss_wien`): „Erhält Wien … Ja“ nennt die
Voraussetzungen des § 1 Abs 3 nicht; der Satz rechnet nur den Anteil nach § 2. Ergänzen: „wenn die Voraussetzungen vorliegen“.

## Klasse 4

**F5.** `frage_heizkostenzuschuss_ausschluss`: „der Ausschluss der Bezieher ist eine davon“. Voraussetzung ist der Nicht-Ausschluss.
**F6.** `KliBG/Hoehe.lean`, Befund „Minderjährige erhalten die Hälfte (`minder_grenze`)“: gilt nur ohne Mobilitätseinschränkung.
**F7.** `NotTarif/Tarif.lean`, „Nicht modelliert“: § 3 Abs 1 erlaubt höchstens „auf das Doppelte“, nicht eine Erhöhung „um bis zum
Doppelten“. Bei § 28 fehlen die Ehepakte (Vierfaches) und Z 4 (Achtfaches).
## Ohne Fund
KliBG §§ 2 bis 4, 9a (183 Tage beidseitig, Jahre, Frist, Beträge, Lesarten), WHKZG (Anteile, Beträge, 5 Prozent, § 4a Abs 4),
Gebührenbremse (§§ 1 bis 3), NTG (Stufengrenzen und -beträge ab 1. Mai 2023, § 4, § 11, § 26). Zitate gegen die bereitgestellten
Texte gelesen, keine Abweichung gefunden. Angaben zur Rechtsprechung nicht geprüft.

## Erledigung

| Fund | Erledigung |
|---|---|
| F1 | § 17a NTG eingearbeitet (Höchstzahl der Schritte je Rahmen), Werte und Fragen neu; Z 11 als Lesart mit Gegenlesart (`lesarten_deckelung`) |
| F2 | Docstring: ‚sinkt nie‘ |
| F3 | 2022 und 2023 ergeben `.offen`; frühere Fassung des § 2 im RIS gelesen und im Kopf beschrieben |
| F4 | Antwort nennt die Voraussetzungen des § 1 Abs 3 |
| F5 | Antwort neu formuliert |
| F6 | Befund auf Minderjährige ohne Mobilitätseinschränkung beschränkt, Satz `minder_haelfte` |
| F7 | § 3 und § 28 nach dem Wortlaut |
