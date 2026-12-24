import AustrianLawLean.Grundlagen.Datum

/-!
# Suchtmittelgesetz: seit wann gilt der heutige Wortlaut (§ 47 SMG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Suchtmittelgesetz (SMG), BGBl. I Nr. 112/1997,
Gesetzesnummer `10011040`, in Kraft seit 1. Jänner 1998.

Diese Weiche ist die gemeinsame Antwort aller Module der §§ 1 bis 24c auf die Frage, ab wann ihr Wortlaut gilt. Die Module
geben für Tage davor **keine Antwort** (`none`); den früheren Wortlaut bilden sie nicht ab. Die Tage sind durch Vergleich
der im RIS gespeicherten Fassungen der einzelnen Bestimmungen ermittelt; wo sich nur die Bezeichnung eines Ministeriums
oder Ausdrücke wie ‚Gemeinschaft‘ und ‚Union‘ änderten, zählt das nicht als neuer Wortlaut.

| Regel | heutiger Wortlaut ab | Novelle |
|---|---|---|
| §§ 2, 3; § 6 Abs 1 Z 2, Abs 3, 5 und 7; § 9 Abs 1 und 2; § 15 Abs 2, 4, 5 Satz 2 und 3, Abs 6; § 16 | 1. 1. 1998 | Stammfassung |
| §§ 1, 4, 5; § 6 Abs 1 Z 1, Abs 2 und 4a; § 6a; § 7 Abs 1; § 8; § 8a Abs 1 Satz 1 und 2, Abs 2 und 3; §§ 17 bis 22 | 20. 12. 2008 | BGBl. I Nr. 143/2008 |
| § 14 Abs 1 Satz 1; § 15 Abs 5 Satz 1 | 20. 12. 2008 | BGBl. I Nr. 143/2008 |
| § 6 Abs 4b (§ 47 Abs 10) | 1. 1. 2011 | BGBl. I Nr. 111/2010 |
| § 14 Abs 1 Satz 2 bis 4, Abs 2; §§ 24a, 24b Abs 1 und 2 | 1. 1. 2016 | BGBl. I Nr. 144/2015 |
| § 8a Abs 1 Satz 3, Abs 1a, 1b, 4, 5; § 14 Abs 3 | 1. 8. 2017 | BGBl. I Nr. 116/2017 |
| § 8a Abs 6; §§ 23, 24 | 25. 5. 2018 | BGBl. I Nr. 37/2018 |
| § 6 Abs 4, 4c, 4d und 6; § 24c | 1. 1. 2021 | BGBl. I Nr. 7/2021 |
| § 7 Abs 1a und 2 | 1. 1. 2022 | BGBl. I Nr. 242/2021 |
| § 9 Abs 3 | 1. 7. 2022 | BGBl. I Nr. 91/2022 |
| § 8a Abs 1c und 1d (bis 31. 12. 2028, § 47 Abs 26) | 1. 7. 2023 | BGBl. I Nr. 70/2023 |
| § 6 Abs 4e und 4f; § 7 Abs 1b | 1. 1. 2024 | BGBl. I Nr. 191/2023 |
| §§ 30 bis 33, 36, 43 (Paket 2; § 47 Abs 9) | 1. 1. 2008 | BGBl. I Nr. 110/2007 |
| §§ 39, 40 (§ 47 Abs 10) | 1. 1. 2011 | BGBl. I Nr. 111/2010 |
| § 42 Abs 1 (§ 47 Abs 11) | 29. 4. 2011 | BGBl. I Nr. 21/2011 |
| § 42 Abs 2 (§ 47 Abs 12) | 1. 9. 2012 | BGBl. I Nr. 50/2012 |
| § 34 Abs 1 und 2 (§ 47 Abs 13) | 1. 1. 2015 | BGBl. I Nr. 71/2014 |
| § 41 | 1. 1. 2020 | BGBl. I Nr. 100/2018 |

Eine Funktion, die mehrere Bestimmungen zusammen beantwortet, beginnt mit dem spätesten ihrer Stände (etwa `darf`: § 5
mit § 6). §§ 2 und 3 rechnen die Hilfsfunktionen ohne Tag; die datierte Einordnung (`einordnen`) folgt §§ 1 und 4.

**Annahme:** Maßgeblich ist der Tag, an dem gehandelt oder entschieden wird; die Übergangsbestimmungen der §§ 48 und 50 und
der Art. 10 der SMG-Novelle 2002 betreffen das Strafrecht und das Register (siehe `Uebergang`).

## Rechtsprechung

Zum Übergang bei §§ 1 bis 24c ist keine Entscheidung gefunden (abgefragt: Rechtssätze zu den einzelnen Paragraphen).

## Spannungen

Keine.

## Befunde

* **Vor dem heutigen Wortlaut gibt es keine Antwort (`smgGeltungGrenze`):** Der Tag davor liefert nichts, der Stichtag selbst den Wert.
* **§ 8a Abs 1c und 1d läuft aus (`smgBefristungGrenze`):** Am 31. Dezember 2028 gilt die Regel, am 1. Jänner 2029 nicht mehr.

## Nicht modelliert

* Frühere Wortlaute der §§ 1 bis 24c.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 24c SMG, Übergang (§ 47 SMG: seit wann der heutige Wortlaut gilt) | `smgGeltungGrenze`, `smgBefristungGrenze`

namespace AustrianLawLean.SMG.Geltung

open AustrianLawLean.Grundlagen

/-- Stammfassung (BGBl. I Nr. 112/1997). -/
def ab1998 : Datum := ⟨1998, 1, 1⟩
/-- BGBl. I Nr. 143/2008. -/
def ab2008 : Datum := ⟨2008, 12, 20⟩
/-- BGBl. I Nr. 111/2010 (§ 47 Abs 10). -/
def ab2011 : Datum := ⟨2011, 1, 1⟩
/-- BGBl. I Nr. 144/2015. -/
def ab2016 : Datum := ⟨2016, 1, 1⟩
/-- BGBl. I Nr. 116/2017. -/
def ab2017 : Datum := ⟨2017, 8, 1⟩
/-- BGBl. I Nr. 37/2018. -/
def ab2018 : Datum := ⟨2018, 5, 25⟩
/-- BGBl. I Nr. 7/2021. -/
def ab2021 : Datum := ⟨2021, 1, 1⟩
/-- BGBl. I Nr. 242/2021. -/
def ab2022 : Datum := ⟨2022, 1, 1⟩
/-- BGBl. I Nr. 91/2022. -/
def abMitte2022 : Datum := ⟨2022, 7, 1⟩
/-- BGBl. I Nr. 70/2023. -/
def abMitte2023 : Datum := ⟨2023, 7, 1⟩
/-- BGBl. I Nr. 191/2023. -/
def ab2024 : Datum := ⟨2024, 1, 1⟩
/-- BGBl. I Nr. 110/2007 (§ 47 Abs 9). -/
def abStraf2008 : Datum := ⟨2008, 1, 1⟩
/-- BGBl. I Nr. 21/2011, Tag nach der Kundmachung (§ 47 Abs 11). -/
def abAuskunft2011 : Datum := ⟨2011, 4, 29⟩
/-- BGBl. I Nr. 50/2012 (§ 47 Abs 12). -/
def ab2012 : Datum := ⟨2012, 9, 1⟩
/-- BGBl. I Nr. 71/2014 (§ 47 Abs 13). -/
def ab2015 : Datum := ⟨2015, 1, 1⟩
/-- Heutige Bezeichnung der Versicherungsanstalt in § 41 Abs 2. -/
def ab2020 : Datum := ⟨2020, 1, 1⟩
/-- Letzter Geltungstag von § 8a Abs 1c und 1d (§ 47 Abs 26). -/
def ende2028 : Datum := ⟨2028, 12, 31⟩

/-- Der Wert `w`, wenn am Tag `tag` der seit `beginn` geltende Wortlaut zu beurteilen ist; davor keine Antwort. -/
def ab {α : Type} (beginn tag : Datum) (w : α) : Option α :=
  if Datum.lt tag beginn then none else some w

/-- Stand einer befristeten Regel. -/
inductive Befristet where
  /-- Vor dem Beginn des heutigen Wortlauts: keine Antwort. -/
  | vorher
  /-- Die Regel gilt. -/
  | gilt
  /-- Die Regel ist außer Kraft getreten. -/
  | ausgelaufen
  deriving DecidableEq, Repr

/-- Stand einer mit Ablauf des 31. Dezember 2028 außer Kraft tretenden Regel, die seit `beginn` so lautet. -/
def befristet (beginn tag : Datum) : Befristet :=
  if Datum.lt tag beginn then .vorher
  else if Datum.lt ende2028 tag then .ausgelaufen
  else .gilt

/-- Ein Tag vor dem Stichtag liefert nichts, der Stichtag den Wert. -/
theorem smgGeltungGrenze :
    ab ab2008 ⟨2008, 12, 19⟩ true = none ∧ ab ab2008 ⟨2008, 12, 20⟩ true = some true := by decide

/-- Die Stichtage der Tabelle im Kopf: Tag davor und Stichtag selbst. -/
theorem smgStichtage :
    [ab1998, ab2008, ab2011, ab2016, ab2017, ab2018, ab2021, ab2022, abMitte2022, abMitte2023, ab2024, ende2028]
      = [⟨1998, 1, 1⟩, ⟨2008, 12, 20⟩, ⟨2011, 1, 1⟩, ⟨2016, 1, 1⟩, ⟨2017, 8, 1⟩, ⟨2018, 5, 25⟩, ⟨2021, 1, 1⟩,
        ⟨2022, 1, 1⟩, ⟨2022, 7, 1⟩, ⟨2023, 7, 1⟩, ⟨2024, 1, 1⟩, ⟨2028, 12, 31⟩] := by decide

/-- Die Stichtage der Strafrechtsbestimmungen (§ 47 Abs 9 und 11 bis 13, § 41 in der heutigen Fassung). -/
theorem smgStichtageStrafrecht :
    [abStraf2008, abAuskunft2011, ab2012, ab2015, ab2020]
      = [⟨2008, 1, 1⟩, ⟨2011, 4, 29⟩, ⟨2012, 9, 1⟩, ⟨2015, 1, 1⟩, ⟨2020, 1, 1⟩] := by decide

/-- § 47 Abs 26: am 31. 12. 2028 gilt die Regel, am 1. 1. 2029 nicht mehr. -/
theorem smgBefristungGrenze :
    befristet abMitte2023 ⟨2023, 6, 30⟩ = .vorher ∧ befristet abMitte2023 ⟨2023, 7, 1⟩ = .gilt
      ∧ befristet abMitte2023 ⟨2028, 12, 31⟩ = .gilt ∧ befristet abMitte2023 ⟨2029, 1, 1⟩ = .ausgelaufen := by decide

end AustrianLawLean.SMG.Geltung
