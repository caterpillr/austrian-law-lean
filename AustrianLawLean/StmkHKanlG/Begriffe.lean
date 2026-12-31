import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Heizungs- und Klimaanlagengesetz 2021 (StHKanlG 2021): Begriffe

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Heizungs- und Klimaanlagengesetz 2021 – StHKanlG 2021
(Gesetzesnummer 20001304), in Kraft am 31. Dezember 2026. § 2 in der Fassung seit 8. Oktober 2021 (Dokumentnummer
`LST40028417`). Der Text ist am 30. und 31. Dezember 2026 abgerufen worden (Vorrat: `topics/feuerpolizei-heizung-2`).

## Geltungsbeginn

Die Begriffe gelten in der Fassung seit 8. Oktober 2021. Frühere Fassungen des § 2 (bis 7. Oktober 2021 und
von 2016 bis 20. März 2019) sind nicht gelesen. Die Funktionen unterscheiden deshalb
keinen Stichtag; sie gelten nur für die Fassung in Kraft.

## Lesarten

* **Größen in Kilowatt.** Die Eingaben sind ganze Kilowatt (kW), damit die Grenzen des Gesetzes genau gelten:
  Kleinfeuerung „bis zu einer Nennwärmeleistung von 400 kW“ (eingeschlossen), mittelgroß „mindestens 1 MW und weniger als 50 MW“.
* **Nennwärmeleistung und Brennstoffwärmeleistung sind verschiedene Größen.** Die Kleinfeuerung nach § 2 Z 22 misst die
  Nennwärmeleistung, die mittelgroße Feuerungsanlage nach Z 23a die Brennstoffwärmeleistung (Z 13). Das Modell rechnet
  nicht zwischen ihnen um; beide Eingaben stehen getrennt.
* **Lücke zwischen den Größen.** Eine Anlage mit mehr als 400 kW Nennwärmeleistung und weniger als 1 MW Brennstoffwärme ist
  weder Kleinfeuerung noch mittelgroß. Der Text nennt für sie keinen eigenen Begriff. Die Verordnung erfasst sie über
  „Nennleistung über 400 kW“; im Gesetzesmodul `StmkHKanlG.Ueberpruefung.erstpruefung` wird sie umfassend geprüft. Die beiden
  Begriffsfunktionen dieses Moduls geben für sie `false`; das heißt nur, dass keiner der zwei Begriffe zutrifft, nicht dass die
  Anlage ungeprüft bleibt.

## Nicht modelliert

* § 2 Z 1 bis 8b, 9 bis 11, 14 bis 21 und 24 bis 37 (Begriffe des Inverkehrbringens, der Emissionen, der Prüfberechtigten
  und der Registrierung); nur Z 12.1, 12.3, 13, 22, 23a und 38 sind hier gebraucht.
* Die Einordnung der Feuerungsanlagen nach Brennstoffen im Einzelfall (welche Brennstoffe „standardisiert“ sind, nennt
  Z 12.1 nur beispielhaft); das Modell übernimmt die Einordnung als Tatsache.

@key 20001304/p2/z12
@key 20001304/p2/z13
@key 20001304/p2/z22
@key 20001304/p2/z23/z23a
@nicht-modelliert 20001304/p2: übrige Begriffe des § 2 (Inverkehrbringen, Emissionen, Prüfberechtigte, Register, Verfahren) werden für die Überprüfung nicht gebraucht.

## Rechtsprechung

Abfrage nach dem Titel des Steiermärkischen Heizungs- und Klimaanlagengesetzes im RIS (Vwgh, Lvwg, Vfgh) am 30. Dezember 2026: kein Rechtssatz
zu diesem Gesetz gefunden. Kein Ergebnis dieses Moduls stützt sich auf eine Entscheidung.
-/

namespace AustrianLawLean.StmkHKanlG.Begriffe

/-- Brennstoffe, nach denen § 11 der Verordnung unterscheidet (§ 2 Z 12.1 und 12.3): standardisierte oder fossile
Brennstoffe und nicht standardisierte biogene Brennstoffe. Die Einordnung ist eine Tatsache der Eingabe. -/
inductive Brennstoff where
  /-- Fossil oder standardisiert biogen (§ 2 Z 12.1, z. B. Stückholz, Holzpellets, Biogas in Erdgasqualität). -/
  | fossilOderStandardisiert
  /-- Nicht standardisiert biogen (§ 2 Z 12.3, z. B. Stroh, Miscanthus, Pflanzenöle). -/
  | nichtStandardisiertBiogen
  deriving DecidableEq, Repr

/-- § 2 Z 22: Kleinfeuerung ist eine technische Einrichtung bis zu einer Nennwärmeleistung von 400 kW (Grenze
eingeschlossen; Eingabe in kW). -/
def istKleinfeuerung (nennKW : Nat) : Bool := decide (nennKW ≤ 400)

/-- § 2 Z 23a: mittelgroße Feuerungsanlage (auch Blockheizkraftwerk und Gasturbine) mit einer Brennstoffwärmeleistung von
mindestens 1 MW und weniger als 50 MW (Eingabe in kW; 1 000 kW eingeschlossen, 50 000 kW nicht mehr). -/
def istMittelgross (bwlKW : Nat) : Bool := decide (1000 ≤ bwlKW ∧ bwlKW < 50000)

/-- **Satz:** Die Kleinfeuerungsgrenze ist eingeschlossen: 400 kW gehören noch dazu, 401 kW nicht. -/
theorem klein_grenze : istKleinfeuerung 400 = true ∧ istKleinfeuerung 401 = false := by decide

/-- **Satz:** Mittelgroß beginnt bei 1 MW (eingeschlossen) und endet vor 50 MW. -/
theorem stmk_mittelgross_grenzen :
    istMittelgross 999 = false ∧ istMittelgross 1000 = true ∧ istMittelgross 49999 = true ∧ istMittelgross 50000 = false := by
  decide

/-- **Nicht-Leerheit:** Eine Anlage mit 300 kW Nennwärme ist Kleinfeuerung; eine mit 2 MW Brennstoffwärme ist mittelgroß.
Beide Begriffe sind bewohnt. -/
theorem beispiele_bewohnt : istKleinfeuerung 300 = true ∧ istMittelgross 2000 = true := by decide

/-- **Satz (Lücke):** Eine Anlage mit 600 kW Nennwärme und 900 kW Brennstoffwärme ist weder Kleinfeuerung noch mittelgroß;
der Text nennt für diesen Bereich keinen Begriff (siehe Kopf). -/
theorem luecke_zwischen_400_und_1000 : istKleinfeuerung 600 = false ∧ istMittelgross 900 = false := by decide

end AustrianLawLean.StmkHKanlG.Begriffe
