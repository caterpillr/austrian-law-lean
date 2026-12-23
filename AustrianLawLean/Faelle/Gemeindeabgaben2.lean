import AustrianLawLean.GemeindeAbg.Kanal
import AustrianLawLean.GemeindeAbg.Wasser
import AustrianLawLean.GemeindeAbg.Abfall
import AustrianLawLean.GemeindeAbg.Aufschliessung
import AustrianLawLean.GemeindeAbg.Ausgleichsabgaben

/-!
# Fall: Ein Haus in einer niederösterreichischen Gemeinde, einmalige Anschlussabgaben und die Gebühren des ersten Jahres

**Der Fall ist erfunden.** Alle Zahlen, Orte und Personen sind für den Fall angenommen, es sind keine Daten von Personen oder einer Gemeinde. Die Sätze der Gemeinde (Einheitssätze, Tarife, Gebühren) sind **angenommene Eingaben**,
keine Verordnung einer Gemeinde. Geprüft wird nur, ob sie in den Rahmen des Landesgesetzes passen.

## Sachverhalt

Eine Familie baut in einer Gemeinde in Niederösterreich ein Einfamilienhaus auf einem Bauplatz mit 900 m² (Bauklasse I). Das Haus hat 100 m² bebaute Fläche und zwei Geschoße, die an Kanal und Wasserleitung angeschlossen werden.
Ein Stellplatz kann auf dem Bauplatz nicht hergestellt werden. Im ersten Jahr nach dem Einzug fallen eine Kanalbenützungsgebühr, die Wasserbereitstellungs- und Wasserbezugsgebühr (150 m³ Verbrauch, Zähler bis 5 m³/h) und die Abfallgebühr
(eine 120-Liter-Tonne, 26 Abfuhren) an.

Was darf die Gemeinde einmalig verlangen, was laufend, und was bedeuten die Grenzen des Landesgesetzes?

## Was der Fall zeigt

* **Aufschließungsabgabe (NÖ Bauordnung 2014 § 38):** Die Berechnungslänge ist die Seite des flächengleichen Quadrates, bei 900 m² genau 30 m. Mit Bauklassenkoeffizient 1,00 und einem angenommenen Einheitssatz von 250 Euro je Laufmeter sind es 7.500 Euro (`fall_aufschliessung`).
* **Kanaleinmündungsabgabe (NÖ Kanalgesetz 1977 § 3):** Die Berechnungsfläche ist 225 m² (die Hälfte von 100 m² mal 3, dazu 15 vH der unbebauten Fläche, die nur bis 500 m² zählt, 75 m²). Der angenommene Einheitssatz von 6,50 Euro liegt unter der Grenze von 5 vH der Baukosten je Meter
  (15 Euro bei 3 Millionen Euro Baukosten und 10 000 m Netz): 1.462,50 Euro; 15,01 Euro wären unzulässig (`fall_kanalabgabe`).
* **Wasseranschlussabgabe (NÖ Gemeindewasserleitungsgesetz 1978 § 6):** Gleiche Berechnungsfläche 225 m², angenommener Einheitssatz 4 Euro unter der Grenze von 12,50 Euro: 900 Euro (`fall_wasserabgabe`).
* **Stellplatz-Ausgleichsabgabe (NÖ Bauordnung 2014 § 41):** Der Tarif der Gemeinde richtet sich nach den Grundbeschaffungs- und Baukosten für 30 m²; bei angenommenen 80 Euro Grund und 150 Euro Baukosten je m² sind das 6.900 Euro für den einen fehlenden Stellplatz.
  Der Wortlaut nennt keine Zahlengrenze (`fall_stellplatz`).
* **Einmalig insgesamt:** 16.762,50 Euro (`fall_einmalig`).
* **Kanalbenützungsgebühr (§§ 5, 5a):** Berechnungsfläche der Gebühr ist die Summe der angeschlossenen Geschoßflächen (§ 5 Abs 3), hier 200 m² (zwei Geschoße zu je 100 m², ohne Keller), nicht die 225 m² der Einmündungsabgabe; 200 m² mal 2,30 Euro je m² sind 460 Euro. Die Grenze des Einheitssatzes ist 2,35 Euro (doppelter Jahresaufwand von 480 000 Euro abzüglich 20 000 Euro Ertrag des schmutzfrachtbezogenen Anteils, bei 400 000 m² Geschoßfläche der Gemeinde); 2,40 Euro wären unzulässig (`fall_kanalgebuehr`).
* **Wassergebühren (§§ 9, 10):** Der Zähler bis 5 m³/h hat die Verrechnungsgröße 3; bei 2 Euro Bereitstellungsbetrag (mindestens 1,80 Euro) sind es 6 Euro, bei 150 m³ zu 2,20 Euro 330 Euro Bezugsgebühr (`fall_wassergebuehr`).
* **Abfallgebühr (§ 24):** Tonne mit 8,50 Euro Grundgebühr und 26 Abfuhren: 221 Euro; der Jahresertrag der Gemeinde darf das Doppelte des Jahresaufwandes nicht überschreiten (`fall_abfall`).
* **Im ersten Jahr laufend:** 1.017 Euro (`fall_laufend`).

## Verwendete Normen

RIS, geltende Fassung am 7. Dezember 2026 (die gelesenen Gesetze sind ab 1. Jänner 2027 gleich). Der Wortlaut steht in den importierten Modulen `GemeindeAbg.Kanal`, `Wasser`, `Abfall`, `Aufschliessung`, `Ausgleichsabgaben`: NÖ Bauordnung 2014 §§ 38, 41, NÖ Kanalgesetz 1977 §§ 3, 5, 5a,
NÖ Gemeindewasserleitungsgesetz 1978 §§ 6, 9, 10, NÖ Abfallwirtschaftsgesetz 1992 § 24.

## Nicht modelliert

* Die Anrechnung früherer Leistungen auf die Aufschließungsabgabe (§ 38 Abs 7), die Vorauszahlungen, der schmutzfrachtbezogene Gebührenanteil der Kanalgebühr, die Befreiungen, die Bereitstellungsgebühr des Abfalls, Fälligkeiten und Umsatzsteuer, Verordnungen der Gemeinde (Sätze sind erfundene Eingaben).
* Kein Praxisfall angelegt: Rechtssätze ohne Zahlen; zwei VwGH-Beschlüsse zur Kanaleinmündungsabgabe nennen Zahlen (Ra 2024/13/0013, Ra 2021/13/0021, Vorschlag unter `GemeindeAbg.Kanal`, Rechtsprechung). Die Zahlen und der Sachverhalt dieses Falls sind erfunden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: erfundener Fall: Einfamilienhaus in Niederösterreich mit Aufschließungsbeitrag, Kanaleinmündungsabgabe, Wasseranschlussabgabe und Stellplatz-Ausgleichsabgabe (einmalig) sowie Kanal-, Wasser- und Abfallgebühr (laufend); erfundene Zahlen | `fall_aufschliessung`, `fall_kanalabgabe`, `fall_wasserabgabe`, `fall_stellplatz`, `fall_einmalig`, `fall_kanalgebuehr`, `fall_wassergebuehr`, `fall_abfall`, `fall_laufend`

namespace AustrianLawLean.Faelle.Gemeindeabgaben2

open GemeindeAbg

/-- Das Haus für die Kanalabgabe: 100 m² bebaut, zwei Geschoße (200 m² angeschlossene Geschoßfläche), 800 m² unbebaut (zählt bis 500 m²). -/
def hausKanal : Kanal.Objekt := { Kanal.haus with unbebaut := 800 }

/-- Das Haus für die Wasserabgabe (Wohngebäude, zwei Geschoße). -/
def hausWasser : Wasser.Anschluss := { Wasser.haus with unbebaut := 800 }

/-- **Frage:** Was verlangt die Gemeinde für die Aufschließung des Bauplatzes mit 900 m² in Bauklasse I bei 250 Euro Einheitssatz? **Antwort:** 7.500 Euro (30 m Berechnungslänge mal 1,00 mal 250 Euro). -/
theorem fall_aufschliessung :
    Aufschliessung.seitenlaengeCm 900 = 3000 ∧ Aufschliessung.noeBKK 1 = 100 ∧ Aufschliessung.noeAufschliessung 900 100 25000 = 750000 := by decide

/-- **Frage:** Was kostet die Kanaleinmündungsabgabe bei 6,50 Euro Einheitssatz, und ist der Satz zulässig? **Antwort:** 1.462,50 Euro bei 225 m² Berechnungsfläche; der Satz liegt unter der Grenze von 15 Euro, 15,01 Euro wären unzulässig. -/
theorem fall_kanalabgabe :
    Kanal.noeBerechnungsflaeche hausKanal = 225 ∧
    Kanal.beitragGeprueft .niederoesterreich Kanal.kosten false hausKanal 650 = .betrag 146250 ∧
    Kanal.beitragGeprueft .niederoesterreich Kanal.kosten false hausKanal 1501 = .satzUnzulaessig := by decide

/-- **Frage:** Was kostet die Wasseranschlussabgabe bei 4 Euro Einheitssatz? **Antwort:** 900 Euro (225 m² mal 4 Euro); der Satz liegt unter der Grenze von 12,50 Euro, 12,51 Euro wären unzulässig. -/
theorem fall_wasserabgabe :
    Wasser.beitragGeprueft .niederoesterreich Wasser.kosten hausWasser 400 = .betrag 90000 ∧
    Wasser.beitragGeprueft .niederoesterreich Wasser.kosten hausWasser 1251 = .satzUnzulaessig := by decide

/-- **Frage:** Was verlangt die Gemeinde für den einen fehlenden Stellplatz bei 80 Euro Grund und 150 Euro Baukosten je m² (30 m²)? **Antwort:** 6.900 Euro; der Wortlaut nennt keine Zahlengrenze. -/
theorem fall_stellplatz :
    Ausgleichsabgaben.noeTarifGrundlage 30 8000 15000 = 690000 ∧ Ausgleichsabgaben.noeStellplatz 1 690000 = 690000 := by decide

/-- **Frage:** Was zahlt die Familie einmalig insgesamt? **Antwort:** 16.762,50 Euro (7.500 plus 1.462,50 plus 900 plus 6.900 Euro). -/
theorem fall_einmalig :
    Aufschliessung.noeAufschliessung 900 100 25000 + Kanal.noeBerechnungsflaeche hausKanal * 650 + 225 * 400 + Ausgleichsabgaben.noeStellplatz 1 690000 = 1676250 := by decide

/-- **Frage:** Was kostet die Kanalbenützungsgebühr bei 2,30 Euro Einheitssatz, und wie hoch darf der Satz sein? **Antwort:** 460 Euro (200 m² Geschoßfläche mal 2,30 Euro); der Satz darf höchstens 2,35 Euro betragen, 2,40 Euro wären unzulässig. -/
theorem fall_kanalgebuehr :
    Kanal.noeGebuehr hausKanal 230 false = 46000 ∧ Kanal.noeEinheitssatzGrenze 48000000 2000000 400000 = 235 ∧
    ¬ (240 ≤ Kanal.noeEinheitssatzGrenze 48000000 2000000 400000) := by decide

/-- **Frage:** Was kosten Bereitstellung und Bezug des Wassers im ersten Jahr? **Antwort:** 6 Euro Bereitstellungsgebühr (Verrechnungsgröße 3 mal 2 Euro; mindestens 1,80 Euro) und 330 Euro Bezugsgebühr (150 m³ zu 2,20 Euro). -/
theorem fall_wassergebuehr :
    Wasser.noeBereitstellung 5 200 = 600 ∧ Wasser.noeBereitstellungPruefen 200 10000000 30000000 = .zulaessig ∧
    Wasser.bezugsgebuehr 150 220 = 33000 := by decide

/-- **Frage:** Was kostet die Tonne im Jahr, und was gilt für den Jahresertrag der Gemeinde? **Antwort:** 221 Euro (8,50 Euro Grundgebühr mal 26 Abfuhren); der Jahresertrag darf das Doppelte des Jahresaufwandes nicht überschreiten. -/
theorem fall_abfall :
    Abfall.noeTonnen 850 1 26 = 22100 ∧ Abfall.aufkommenPruefen .niederoesterreich 100000000 200000000 = .bisZumDoppelten ∧
    Abfall.aufkommenPruefen .niederoesterreich 100000000 200000001 = .unzulaessig := by decide

/-- **Frage:** Was zahlt die Familie im ersten Jahr laufend? **Antwort:** 1.017 Euro (460 plus 6 plus 330 plus 221 Euro). -/
theorem fall_laufend :
    Kanal.noeGebuehr hausKanal 230 false + Wasser.noeBereitstellung 5 200 + Wasser.bezugsgebuehr 150 220 + Abfall.noeTonnen 850 1 26 = 101700 := by decide

end AustrianLawLean.Faelle.Gemeindeabgaben2
