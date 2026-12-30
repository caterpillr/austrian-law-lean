# Review AZHG (Auslandszulage, Bereitstellungsprämie)

> Nachtrag: Teile dieses Berichts sind durch die zweite Prüfung teilweise überholt; maßgeblich ist `reviews/2026-12-30-zulagen-bund-1-rest-pr.md`.

A = AustrianLawLean/AZHG/Auslandszulage.lean, F = AustrianLawLean/Fragen/ZulagenBundRest.lean. Beträge in Cent, Referenzbetrag 352235.

## Klasse 1 (falsches Ergebnis oder Fehllesung)
- 1 | A `praemienBetrag`, `Praemie.stichtag` | § 28 Abs 1 regelt nur den Beginn des Anspruchs, § 27 Abs 1 gibt die Prämie „pro Kalendermonat“; kein Text knüpft die Fassung an den Beginn. Fall: Annahme 1. 3. 2017, Monat Jänner 2026, voll: erwartet 61993 (bzw. ruht), Modell `nichtModelliert`.
- 1 | A `ergebnis`, `Lage.stichtag`, Kopf „Geltungsbeginn“ | ebenso: § 32 Abs 19 Z 2 setzt nur § 7 mit 1. Juli 2018 in Kraft, ohne Altfallregel. Fall: Entsendung ab 1. 5. 2018, Monat August 2018: neuer § 7 gilt, Modell `nichtModelliert`. Maßgeblich ist der Anspruchsmonat.
- 1 | F `frage_praemie_ruht` | Die Frage nennt Bereitschaft „seit März 2017“ und Jänner 2026, die Antwort sagt „die Prämie ruht“; für genau diese Eingabe (Stichtag 2017-03-01) beweist der Satz `nichtModelliert`. `nichtGebuehrt` ist nur mit dem erfundenen Stichtag 1. 1. 2026 bewiesen. Antworttext („für Ihren Fall ist das offen“) widerspricht sich.
- 1 | A `monatExakt` (`untaggeld`) | § 12 Abs 5 gilt „bei einem Einsatz der Vereinten Nationen“; Modell kürzt auch bei Z 2 (inländische Vorbereitung) und Z 4 (Übung nach § 1 Z 2 KSE-BVG). Fall: Z 2, G1, `untaggeld=true`: erwartet 100739, Modell 98802.
- 1 | A `zuschlagWE` | § 7 „bei einem Einsatz“, § 6 „bei einem Einsatz“, § 8 „eines Auslandseinsatzes“, § 10 „in einem Einsatz“; Modell addiert diese auch bei `.uebung` und `.sonstigeVorbereitung` ohne Bedingung. Fall: Z 4, G1, `einsatz := anhaltendeKonflikte`: erwartet 80591 (Übung ist kein Einsatz), Modell 266571. (Bei Z 3 lit a Lesart möglich; dann ausweisen.)

## Klasse 2 (fehlende Bedingung oder Ausnahme)
- 2 | A `zuschlagWE`, `Zuschlaege.klima` | § 4 Z 2: Klimazuschlag nur, „soweit diese nicht bereits mit dem Zonenzuschlag abgedeckt sind“. Modell addiert Zone und Klima immer; weder Feld noch Lesart. Fall: Zone 1 + `klima=true`, Klima schon durch Zone abgegolten: Modell +2 WE (30997) zu viel.
- 2 | A `Zuschlaege.ersteinsatz` | § 4 Z 4 verlangt „besonderen Erschwernisse“ in der Anlaufphase (VwGH Ra 2015/12/0007 L03); Docstring nennt nur „wenn der Einsatz in der Anlaufphase liegt“. Fall: Anlaufphase ohne besondere Erschwernisse, Eingabe nach Docstring: Modell +3 WE, erwartet 0.
- 2 | A `Funktion`, `funktionszuschlagWE` | § 9 Abs 2, 3, 5, 6, 7 ändern den Betrag; der Kopf weist sie aus, die Eingabe kann sie aber nicht als „nicht modelliert“ melden. Fall: Stellvertretung großer Verband: erwartet 8 WE, mit `some .grossVerband` rechnet das Modell 10; `none` rechnet bei Stabschef still 0 statt 6. Docstring sagt auch nicht „dauernde Tätigkeit“ (§ 9 Abs 1).
- 2 | A `Lage.untaggeld` | Kürzung nur bei Taggeld „gemäß § 1 Abs. 6 Z 2“, also „in Höhe von maximal einer Werteinheit“; Feld-Docstring nennt die Grenze nicht. Fall: UN-Taggeld über 1 WE (ist nach § 1 Abs 5 abzuführen): Modell kürzt trotzdem.
- 2 | A `Gefahr` | § 10 verlangt „überwiegend und unmittelbar“; Z 5 zusätzlich außergewöhnliche Gefährdung und keine Abgeltung durch § 1 Abs. 4. Weder Konstruktor- noch Feld-Docstring nennt das.
- 2 | A `Lage.tageAnspruch` | § 13 Z 2 gilt je Bestandteil (Zuschlag nur Teil des Monats, z. B. Ende der Anlaufphase am 10.); ein Aufruf kennt nur einen Anteil für Sockel und alle Zuschläge. Fall: Ersteinsatz 10 von 31 Tagen: nicht eingebbar (nur durch Zerlegen, mit doppelter Rundung); im Kopf nicht genannt.
- 2 | F `frage_einsatz_zone2` | Frage nennt weder „keine Klima-, Einsatz-, Ersteinsatz-, Funktions-, Gefahrenzuschläge“ noch kein UN-Taggeld; die Antwort gibt den Betrag als den Betrag aus. Fall: Einsatz mit latenter Bedrohung: +5 WE.

## Klasse 3 (Text oder Docstring nicht gedeckt)
- 3 | A Kopf „Befunde“, 3. Punkt | „die Steigerung des Einsatzzuschlages gilt nicht bei Z 1“ steht neben Anspruchsart Z 1/3/4 und liest sich als § 1 Z 1. Gemeint ist § 7 Abs 1 Z 1; bei Entsendung Z 1 mit `aufflammendeKonflikte` gilt +1. Ebenso Docstring `steigerung_nicht_bei_z1`.
- 3 | A `Lage.stichtag` | „Fassung nach § 13 Satz 1“: § 13 sagt nichts über die Fassung (nur anteilige Gebühr). Auch die Lesart im Kopf („§ 13 knüpft den Anspruch an den Beginn und das Ende“) trägt das nicht.
- 3 | A „Rechtsprechung“ | VwGH-Datum ist 19. 2. 2018, nicht 18. 2. 2018 (Cache: `Vwgh 2018-02-19, Ra 2015/12/0007`).
- 3 | A „Rechtsprechung“ | „das Modell nimmt den Stichtag der Anlaufphase als Eingabe“: es gibt keinen solchen Stichtag, nur `Option Einsatzzweck`. „§ 27 bis § 29“: in den Normangaben der 14 Rechtssätze kommt § 28 nicht vor.
- 3 | A Kopf „Fassung“ | „Die Fassung des § 2 Abs 3 vom 30. 6. 2015 (`NOR40172080`) nennt dieselbe Werteinheit“: das ist dieselbe Dokumentnummer wie die geltende § 2; kein Vergleich mit einer früheren Fassung.
- 3 | F `frage_einsatz_zone2` | „16 Werteinheiten zu je 154,98 Euro“ ergibt 2 479,68, nicht 2 479,73 (WE ungerundet 154,9834). Antwort beginnt mit „Ja“ auf eine Wie-hoch-Frage.
- 3 | F `frage_inlandsvorbereitung`, `frage_praemie_ruht` | Antwort spricht vom „Klimazuschlag, den Sie in der Eingabe haben“, den die Frage nicht nennt (Eingabe hat zudem Zone 1). Dritte Frage: „gekürzt“, obwohl die Prämie ganz eingestellt wird (§ 28 Abs 2); „Nein“ auf „Was gilt?“.

## Ergebnis der Blindrechnung (WE = 15498,34; Rundung einmal am Ende)
- (a) Z 1, G1, Zone 2: 16 WE = 247973,44 → 247973. Modell gleich.
- (b) Z 2, G1, Zone 1 + Klima: 6,5 WE = 100739,21 → 100739. Modell gleich.
- (c) Z 1, G1, Zone 2, 16/31 Kalendertage (Annahme): 127986,29 → 127986. Modell gleich.
- (d) Prämie 7/31: 4 WE × 7/31 = 13998,50 → 13999 (bei Rundung vor der Teilung 13998; § 27 Abs 4 lässt beides zu). Modell 13999.

## Erledigung

| Fund | Klasse | Erledigung |
| --- | --- | --- |
| Stichtag = Beginn der Entsendung entscheidet die Fassung | 1 | Stichtag ist jetzt der Monat, für den gerechnet wird (Lesart im Kopf, Befund); Beispiel und Frage angepasst |
| `frage_praemie_ruht` widersprüchlich | 1 | Frage auf Monat Jänner 2026 umgestellt, 2017 nur als eigener Konjunkt |
| UN-Taggeldkürzung auch bei Z 2 und 4 | 1 | nur noch bei Anspruchsart Z 1 (`monatExakt`), Lesart im Kopf |
| Einsatz-, Ersteinsatz-, Klima- und Gefahrenzuschlag bei Übung und Vorbereitung | 1 | nur bei Anspruchsart Z 1; Zone und Funktion bleiben bei allen; im Kopf begründet |
| Klimavorbehalt § 4 Z 2 fehlt | 2 | Eingabe nur, wenn nicht schon durch den Zonenzuschlag erfasst (Kopf und Feld) |
| „besondere Erschwernisse“ § 4 Z 4 | 2 | als Eingabe im Feld `ersteinsatz` benannt |
| Funktion § 9 Abs 2 bis 7 | 2 | bleibt offen: nur Abs 1 und 8 modelliert; im Kopf unter „Nicht modelliert“ (offen, kein Feld dafür) |
| Taggeld-Grenze, § 10 Bedingungen, Anteile je Bestandteil § 13 | 2 | offen: Anteil wird auf den ganzen Betrag angewandt (Lesart); Gefahr bleibt eine Kategorie (Lesart); nicht erfasst |
| VwGH-Datum 18. 2. 2018 statt 19. 2. 2018 | 3 | korrigiert (Kopf, Prüfblatt) |
| § 13 als Grund der Fassung | 3 | Berufung entfernt |
| „16 × 154,98“ ergibt nicht 2 479,73 | 3 | Frage nennt jetzt 15.498,34 Cent (genau 154,9834 Euro) |
| „Steigerung nicht bei Z 1“ verwechselbar | 3 | offen, wörtlich im Befund und in der Funktion (`steigerung`) belassen |
