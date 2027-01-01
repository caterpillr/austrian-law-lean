# Review: Geodateninfrastruktur Oberösterreich, Tirol, Vorarlberg

**Urteil:** Annehmen nach zwei Korrekturen in Prosa (1, 2). Kein falsches Rechenergebnis gefunden: die Gründelisten je Dienst, die
Emissionsausnahmen (Oö Z 2, 4, 6, 7; Tirol lit b, d, f, g; Vlbg lit a, c, d, f), Deckel und Grenzkosten (jeweils „≤“), die Zeiträume 24/84
Monate und die Stichtage der Fassungen stimmen mit den Texten. K1: 0, K2: 2, K3: 5, K4: 4. Nicht gebaut, keine RIS-Abfrage.

## Funde

1. **K2** `Fragen/GeodatenLaender.lean`, `frage_ooe_download_deckel`. § 9 Abs 3 Oö erlaubt Entgelte nur, „sofern nicht sonstige
   Rechtsvorschriften die Unentgeltlichkeit oder geringere Entgelte vorsehen“. Die Antwort „Ja, bis zu den Kosten zuzüglich …“ nennt die
   Ausnahme nicht (der Satz setzt `sonst = nein`). Vorschlag: „Ja, soweit keine andere Vorschrift Unentgeltlichkeit oder geringere Entgelte
   vorsieht, bis zu …“; auch klarstellen, dass der Deckel die Gesamteinnahmen meint.
2. **K2** `GeoDIG/Gemeinsam.lean`, Modulkopf „Nutzung durch öffentliche Stellen“ und Docstring `NutzungGruende`. Für alle drei Länder steht:
   „gefährdet würden … oder die Vertraulichkeit personenbezogener Daten verletzt würde“. Vorarlberg § 11 Abs 2 verlangt dagegen „nachteilige
   Auswirkungen“ und beim Personenbezug ein „überwiegendes Geheimhaltungsinteresse“ (lit e); Oö und Tirol nur ein schutzwürdiges.
   Vorschlag: den Unterschied im Kopf, in `VlbgGeoDIG/Zugang.lean` (Befunde) und am Feld `personenbezogen` nennen.
3. **K3** `VlbgGeoDIG/Zugang.lean`, Befunde, erster Punkt. „Dafür nimmt Vorarlberg … die Verfahrensvertraulichkeit, das Geschäftsgeheimnis …
   aus“ liest sich als Gegensatz, aber Oö (Z 2, 4) und Tirol (lit b, d) nehmen beide ebenfalls aus. Abweichend sind nur geistiges Eigentum
   (dazu die freiwillige Information, die es nur in Vorarlberg gibt) sowie Personenbezug und Umweltschutz. Vorschlag: so formulieren.
4. **K3** `VlbgGeoDIG/Entgelt.lean` (Befunde, Beispiel) und `site/befunde.md`: „dieselben Beträge gehen deshalb verschieden aus“. Verglichen
   werden Gesamteinnahmen gegen Kosten plus Spanne (Oö) mit einem Einzelentgelt gegen Grenzkosten (Vlbg), die im Beispiel gleich den
   Gesamtkosten gesetzt sind. Vorschlag: nur die verschiedene Bezugsgröße nennen.
5. **K3** `GeoDIG/Gemeinsam.lean`, „Nicht modelliert“. „Die Abgrenzung der Geodatensätze sind Eingaben, nicht im Modell“: keine Funktion hat
   eine solche Eingabe. Es fehlen auch Oö § 2 Abs 4, Tirol § 2 Abs 4, Vlbg § 3 Abs 3 (andere Stellen nur bei rechtlich vorgeschriebener
   Sammlung) als Vorbehalt. Vorschlag: „Geltungsbereich wird vorausgesetzt“.
6. **K3** Tirol § 3 Abs 11 (im Prüfblatt „no effect“, nachgelesen): Für § 8 und § 10 Abs 2 gilt ein eigener Stellenbegriff, und nur „soweit
   Geodatensätze … Angelegenheiten zugehören, die in Gesetzgebung Landessache sind“. Steht weder in `TirGeoDIG/Zugang.lean` noch in „Nicht
   modelliert“. Vorschlag: als Voraussetzung dort nennen.
7. **K3** `beschraenktAm`, `entgeltErlaubtAm` (alle Länder): kein Grenzbeispiel am ersten Tag und am Vortag (nur ein Allsatz „vor Beginn“ für
   Oö Zugang). Vorschlag: je ein Beispielpaar.
8. **K4** `Fragen`, `frage_vlbg_emission_personenbezug` und `frage_ooe_emission_personenbezug`: „zurückhalten“/„herausgeben“ ist weiter als das
   Gesetz (öffentlicher Zugang über Netzdienste; bei Suchdiensten ist der Personenbezug nie ein Grund). Beim „Ja“ für Vlbg die Abwägung nach
   § 9 Abs 3 nennen.
9. **K4** Oö § 15 / Vlbg § 13 (Prüfblatt „no effect“, nachgelesen, Einstufung trifft zu): das Recht auf Festlegung des Entgelts durch Bescheid
   fehlt nur in „Nicht modelliert“. Oö § 2 (nachgelesen): siehe Nr. 5.
10. **K4** `OoeGeoDIG/Zugang.lean`, Docstring `oeZugang_emission_sperrt_nicht`: „Sind nur die Abs 2-Gründe Gericht, Geistiges Eigentum betroffen
    (alle `nein`)“ ist verdreht; gemeint: Gericht und geistiges Eigentum `nein`, die übrigen beliebig.
11. **K4** `GeoDIG/Gemeinsam.lean`: `sonstRegelung` zitiert den Wortlaut „sofern nicht …“ auch für Vlbg § 10 Abs 2, der anders lautet; Befund „Ein
    Entgelt über dem Deckel“ meint die Gesamteinnahmen.

## Erledigung

| Befund | Was geschah |
|---|---|
| 1 | Behoben: Antwort nennt den Vorbehalt anderer Vorschriften und die Einnahmen insgesamt. |
| 2 | Behoben: Unterschied der Schwellen im Kopf und in den Befunden für Vorarlberg. |
| 3, 4 | Behoben: Befunde und Befundeintrag umformuliert. |
| 5, 6 | Behoben: Geltungsbereich und § 3 Abs 11 Tirol als Voraussetzung genannt. |
| 7 | Behoben: Beispiele am Vortag und am ersten Tag je Funktion. |
| 8 | Behoben: Fragen sprechen vom Zugang über Netzdienste, Abwägung genannt. |
| 9, 10, 11 | Behoben. |
