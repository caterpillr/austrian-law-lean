# Übersichtsseite „Beträge des Jahres: 2026 und 2027“ (26. Dezember 2026)

Seite `site/betraege.md`, Werte in `Betraege/Uebersicht.lean` (47 Zeilen, je ein Satz `zeile…`), Test
`verify/test_uebersicht_betraege.py`.

## Zeile → Funktion → Quelle

| Zeile | Funktion oder Konstante | Paragraf, Kundmachung (NOR) |
|---|---|---|
| Geringfügigkeit | `ASVG.Pflichtversicherung.grenze2026`, `grenze2027` | § 5 (NOR40264322), § 810, § 824 (NOR40279637) ASVG |
| Höchstbeitragsgrundlage je Monat | `ASVG.Beitragsgrundlage.beitragsgrundlageMonat` | § 45 (NOR12113450), § 108 ASVG, BGBl. II 386/2026 |
| Rezeptgebühr | `ASVG.RezeptgebuehrAufwertung.kundgemacht` | § 136 (NOR40269464), BGBl. II 386/2026 |
| Wochengeld Selbstversicherte | `ASVG.Wochengeld.selbstversichertTag2026/2027` | § 162 (NOR40262585), BGBl. II 386/2026 |
| Selbstversicherung § 19a | `ASVG.Pflichtversicherung.selbstversicherungBeitrag2026/2027` | § 77 (NOR40188778), BGBl. II 386/2026 |
| Familienbeihilfe, Zuschlag Behinderung, Schulstartgeld | `FLAG.Familienbeihilfe.grundbetragImJahrCent`, `behinderungszuschlagImJahrCent`, `augustzuschlagImJahrCent` | § 8 (NOR40269646), § 55 Abs 68 (NOR40280955) FLAG |
| Service-Entgelt e-card | `ASVG.RezeptgebuehrAufwertung.serviceEntgeltCent` | § 31c (NOR40279628), BGBl. II 386/2026 |
| Kinderabsetzbetrag | `EStG.Absetzbetraege.kabMonatCent` | § 33 (NOR40279893), § 124b Z 475 (NOR40280839) EStG |
| Mehrkindzuschlag | `FLAG.Mehrkindzuschlag.betragCent` | § 9 FLAG (NOR40272263) |
| Kinderbetreuungsgeld | `KBGG.Kinderbetreuungsgeld.kontoTagesbetrag365ImJahrCent`, `eaeTagesbetragImJahrCent` | § 3 (NOR40269655), § 24a (NOR40269656) KBGG |
| Familienzeitbonus | `FamZeitbG.Hoehe.tagesbetrag` | § 3 FamZeitbG (NOR40269660) |
| Richtsätze (3) | `ASVG.Beitragsgrundlage.richtsatz…2026/2027` | § 293 (NOR40270820), § 823 Abs 5 (NOR40279636), BGBl. II 386/2026 |
| Pflegegeld 1–7 | `BPGG.Pflegegeld.betraege2026/2027` | § 5 BPGG (NOR40215950), BGBl. II 386/2026 |
| Angehörigenbonus | `BPGG.Angehoerigenbonus.bonusBetrag` | § 21g (NOR40277593) BPGG |
| Tarifgrenzen (5) | `EStG.Tarif.tarif2026/2027` | § 33 EStG, BGBl. II 260/2026 |
| Absetzbeträge, Pensionistenabsetzbetrag, Pendlereuro, Familienbonus | `EStG.Absetzbetraege` | § 33 EStG (NOR40279893) |
| Kinderzuschlag | `EStG.Kinderzuschlag.kinderzuschlagBetrag` | § 104 EStG (NOR40274904) |
| Pfändung (4) | `EO.Existenzminimum.allgemeinerGrundbetrag`, `unterhaltsgrundbetrag`, `hoechstgrundlage` | § 291a EO (NOR40233792) |
| Vignette (4) | `BStMG.Vignette.preis` | § 12 BStMG (NOR40272739), Vignettenpreisverordnung 2025 (NOR40272304) |
| Reisepass, Personalausweis | `GebG.Reisedokumente.gebuehrImJahrCent` | § 14 TP 9 GebG (NOR40278450) |
| ORF-Beitrag | `ORFBeitrG.Beitragspflicht.beitragMonatImJahr` | § 31 Abs 19 ORF-G (NOR40277103) |

## Neu in den Fachmodulen (Werte 2027)

Höchstbeitragsgrundlage (247 € je Tag), Richtsätze, Rezeptgebühr 7,90 €, Wochengeld 12,60 €,
Selbstversicherungsbeitrag 87,33 €, Pflegegeld, Einkommensgrenze § 21h 1 789,60 €, Richtsatz der
Exekution 1 351,57 €, Kinderabsetzbetrag als Funktion, neues Modul `ASVG.Pensionsanpassung2027` (§ 823 ASVG).

Geänderte veröffentlichte Ergebnisse:

* `ASVG.RezeptgebuehrAufwertung.jahrStimmt 2027`: vorher `false` (keine Kundmachung), jetzt `true` (BGBl. II 386/2026).
* `BPGG.Angehoerigenbonus.einkommensgrenze 2027`: vorher `none`, jetzt 1 789,60 € (BGBl. II 386/2026).

## Auslegungen und Annahmen

* Die Höchstbeitragsgrundlage je Monat ist die eines vollen Monats (30 Tage).
* Pensionserhöhung 2027: Rundung auf Cent kaufmännisch (Annahme).
* „unverändert“ 2027: Anpassung bis 2028 ausgesetzt, § 824 Abs 2a ASVG, oder keine Änderung kundgemacht und
  keine jährliche Anpassung im Gesetz; beim ORF-Beitrag Höchstbetrag 2024 bis 2029.

## Offen

* Vignettenpreise 2027: im RIS keine neue Preisverordnung (Stand 26. Dezember 2026). Die Seite sagt als Lesart, dass
  die Verordnung 2025 weiter gilt (§ 6 Abs 2 nennt kein Ende), und nennt keinen Preis für 2027.
* Sozialhilfe: Die Seite nennt keinen Betrag. § 5 SH-GG knüpft an den Netto-Richtsatz an; eine Kundmachung dafür
  wurde nicht gelesen.
* Kilometergeld: nicht aufgenommen, ein Wert für 2027 ist nicht belegt.

## Berichtigungen

Nach dem Review (siehe dort „Erledigung“): `Faelle.Abgabenexekution` (Richtsatz 2027, 254,50 statt 285 Euro),
`Pruefungen.Arbeitsvertragscheck.hbgTagFuer 2027` (247 Euro statt `none`), die Frage zur Höchstbeitragsgrundlage 2027.
Sonst keine. Die für die Zeilen gelesenen Bestimmungen stimmen am 26. Dezember 2026 mit den Modulen überein.

## Mutationstest

`ASVG.Pensionsanpassung2027`: 3 gleichwertige Überlebende. `Betraege.Uebersicht`: Überlebende gleichwertig
(gleicher Wert im Nachbarjahr oder in derselben Altersstufe).

## Im Dezember 2027

1. Kundmachungen lesen: Aufwertung und Anpassung nach ASVG/BPGG, Anpassungsfaktor, Inflationsanpassung EStG,
   Vignettenpreise, Aussetzungen (FLAG § 55, EStG § 124b, KBGG, FamZeitbG, ASVG-Übergangsrecht).
2. Werte in die Fachmodule eintragen, dann `Jahr` und die Zeilen in `Betraege.Uebersicht` auf 2027 und 2028 stellen.
3. Seite und `JAHRE` im Test nachziehen, Prüfsummen mit `--summen` erneuern.

## Gate

Volles Gate am 26. Dezember 2026 auf `778ed2cfa`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
