import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Inländer nach dem Devisengesetz 2004 (§ 1 Abs 1 Z 11)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026. Devisengesetz 2004 (DevG), Gesetzesnummer 20003062,
§ 1 (`NOR40118632`, seit 1. Juli 2010; die Z 11 und Z 12 in dieser Fassung).

Zitat (Wortlaut, RIS):
* § 1 Abs 1 Z 11: „Inländer: Natürliche Personen, die ihren Wohnsitz im Inland haben oder sich länger als drei Monate im Inland aufhalten;“
* § 1 Abs 1 Z 12: „Ausländer: Natürliche Personen, die nicht Inländer sind;“

## Lesarten

* **„länger als drei Monate“ (Lesart):** Ein Aufenthalt, der mit dem Tag `beginn` anfängt, ist am Stichtag `stichtag` länger
  als drei Monate, wenn der Stichtag nach dem Tag liegt, an dem drei Monate ab `beginn` vollendet sind
  (`Datum.plusMonate beginn 3`, Klemmregel: am Monatsende endet ein Monat am letzten Tag des Zielmonats). Gegenlesart:
  Tage statt Monate (dann fällt die Grenze auf eine andere Zahl).
* **Stichtag und Prognose (Lesart):** Die Eigenschaft gilt für einen Stichtag. Der Wortlaut „sich länger als drei Monate
  … aufhalten“ lässt auch eine Prognose zu (der Aufenthalt wird länger dauern). Das Modell verlangt dagegen, dass der
  Aufenthalt am Stichtag schon länger als drei Monate gedauert hat; vor diesem Tag ist die Antwort also nein, auch
  wenn der Aufenthalt später länger dauert. Gegenlesart: Prognose, dann ist die Antwort schon am ersten Tag ja.
  Beispiel: Aufenthalt ab 11. Jänner 2027, am 11. April 2027 nein, am 12. April 2027 ja (Satz `drei_monate_grenze`).
* **Aufenthalt als Beginn (Eingabe):** Der Beginn ist der Tag des ununterbrochenen, am Stichtag noch andauernden
  Aufenthalts im Inland (`none`, wenn kein solcher Aufenthalt besteht). Unterbrechungen sind nicht modelliert.

## Nicht modelliert

* Juristische Personen und Personengesellschaften (Schlussteil der Z 11): nicht Teil dieses Moduls.
* Die übrigen Begriffe des § 1 (zum Beispiel Drittstaat in Z 14): nicht hier. Ausländer (Z 12) ist hier nicht
  eigens definiert; es ist die Verneinung von Inländer.
* Wohnsitz (Begriff des § 1 Abs 1 Z 11, Eingabe als Tatsache) wird nicht geprüft.

## Geltungsbeginn

Die geltende Fassung des § 1 gilt seit 1. Juli 2010 (RIS: `NOR40118632`); die Fassung von 2004 bis 30. Juni 2010
(`NOR40047011`) ist nicht gelesen. `inlaenderW` gibt für einen Stichtag davor `offen` aus.

Ausgewiesen (Definitionen): `inlaender_wohnsitz`.
-/

namespace AustrianLawLean.DevG.Inlaender

open AustrianLawLean.Grundlagen

/-- Inländer nach § 1 Abs 1 Z 11 am Stichtag: Wohnsitz im Inland, oder ein Aufenthalt im Inland, der am Stichtag länger
als drei Monate gedauert hat (Lesart, siehe Dateikopf). -/
def inlaender (wohnsitzInland : Bool) (aufenthaltBeginn : Option Datum) (stichtag : Datum) : Bool :=
  wohnsitzInland ||
    match aufenthaltBeginn with
    | none => false
    | some b => Datum.lt (Datum.plusMonate b 3) stichtag

/-- Beginn der geltenden Fassung des § 1 (RIS). -/
def geltungsbeginn : Datum := ⟨2010, 7, 1⟩

/-- Inländer am Stichtag mit Wertung: vor dem Geltungsbeginn `offen`, sonst `ja` oder `nein`. -/
def inlaenderW (wohnsitzInland : Bool) (aufenthaltBeginn : Option Datum) (stichtag : Datum) :
    AustrianLawLean.Grundlagen.Wertung.Wertung :=
  if Datum.lt stichtag geltungsbeginn then .offen
  else if inlaender wohnsitzInland aufenthaltBeginn stichtag then .ja else .nein

/-- Ausgewiesen: mit Wohnsitz im Inland ist man Inländer, unabhängig vom Aufenthalt. -/
theorem inlaender_wohnsitz (aufenthalt : Option Datum) (stichtag : Datum) :
    inlaender true aufenthalt stichtag = true := by
  cases aufenthalt <;> rfl

/-- Vor dem Geltungsbeginn 2010 ist die Antwort offen. -/
theorem inlaenderW_vor_geltung :
    inlaenderW false (some ⟨2010, 1, 1⟩) ⟨2010, 6, 30⟩ = .offen := by decide

/-- Grenze: Aufenthalt ab 11. Jänner 2027. Am 11. April 2027 ist er noch nicht länger als drei Monate, am 12. April 2027 schon. -/
theorem inlaender_drei_monate_grenze :
    inlaender false (some ⟨2027, 1, 11⟩) ⟨2027, 4, 11⟩ = false ∧
    inlaender false (some ⟨2027, 1, 11⟩) ⟨2027, 4, 12⟩ = true := by
  decide

/-- Monatsende: Aufenthalt ab 31. Jänner 2027 endet der Monat rechnerisch am 30. April 2027. Am 1. Mai 2027 ist die Grenze überschritten. -/
theorem monatsende_grenze :
    inlaender false (some ⟨2027, 1, 31⟩) ⟨2027, 4, 30⟩ = false ∧
    inlaender false (some ⟨2027, 1, 31⟩) ⟨2027, 5, 1⟩ = true := by
  decide

end AustrianLawLean.DevG.Inlaender
