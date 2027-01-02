import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Weinbau in den Ländern: gemeinsame Bausteine

Keine Rechtsauskunft. Siehe README.

Das Kärntner Weinbaugesetz 2020 (§§ 2, 3, 14) und das NÖ Weinbaugesetz 2019 (§§ 2, 7, 14) verwenden dieselben Zahlen für die
Kleinfläche (500 m2), das Antragsfenster für Neuauspflanzungen (15. Jänner bis 15. Februar), die Prioritätsschwelle (1 %) und die
Mindestauslastung einer Genehmigung (80 %). Die Zitate stehen in den Modulen der beiden Länder; hier stehen nur die Rechnungen.

## Rechtsprechung

Keine eigene; siehe die Module der Länder.

## Nicht modelliert

* Art 62 Abs 3 der Verordnung (EU) Nr. 1308/2013 in der Fassung der Verordnung (EU) 2026/471: Hat ein Mitgliedstaat wegen höherer
  Gewalt in einem festgelegten Gebiet Genehmigungen für Neuauspflanzungen verlängert, entfällt die Sanktion auch bei einem Verzicht
  bis 31. Dezember des folgenden Wirtschaftsjahres. `unionsrechtOhneSanktion` rechnet diesen Fall nicht.
* Alles Übrige steht in den Modulen der Länder.
-/

namespace AustrianLawLean.WeinbauLaender

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (ja nein offen und oder nicht ofBool)

/-- Tatsachen zu einer Weingartenfläche. Pflichtfelder, keine Voreinstellung. -/
structure Flaeche where
  /-- Gesamtausmaß der Fläche in Quadratmetern. -/
  gesamtM2 : Nat
  /-- Bewirtschaftet zum Zweck des Inverkehrbringens hochwertiger Trauben. -/
  inverkehr : Bool
  /-- Die Weine sind ausschließlich für den Verbrauch im Haushalt bestimmt. -/
  nurHaushalt : Bool

/-- Weingartenfläche: zum Inverkehrbringen bewirtschaftet oder mindestens 500 m2 groß. -/
def istWeingartenflaeche (f : Flaeche) : Bool :=
  f.inverkehr || decide (500 ≤ f.gesamtM2)

/-- Weingartenfläche geringfügigen Ausmaßes: weniger als 500 m2 und nur für die Selbstversorgung. -/
def istGeringfuegig (f : Flaeche) : Bool :=
  decide (f.gesamtM2 < 500) && f.nurHaushalt

/-- Antragsfenster für Neuauspflanzungen: vom 15. Jänner bis einschließlich 15. Februar des Jahres `jahr`. Fällt der 15. Februar
auf einen Samstag, Sonntag oder Feiertag, entscheidet `rechtzeitigAvgOderArt5` (`offen`, wo AVG und Art 5 EuFrÜb
verschieden ausgehen). -/
def fensterAntrag (jahr : Nat) (t : Datum) : Wertung :=
  if Datum.lt t ⟨jahr, 1, 15⟩ then nein
  else Fristende.rechtzeitigAvgOderArt5 ⟨jahr, 2, 15⟩ t

/-- Übersteigt die Gesamtfläche der Anträge 1 % der bepflanzten Fläche? Bei genau 1 % nicht. -/
def ueberEinProzent (antragM2 bepflanztM2 : Nat) : Bool :=
  decide (bepflanztM2 < 100 * antragM2)

/-- Ist die Genehmigung zu weniger als 80 % in Anspruch genommen? Bei genau 80 % nicht. -/
def unterAchtzig (genehmigtM2 inAnspruchM2 : Nat) : Bool :=
  decide (inAnspruchM2 * 100 < 80 * genehmigtM2)

/-- Erster Tag der Neufassung des Art 62 Abs 3 der Verordnung (EU) Nr. 1308/2013 durch die Verordnung (EU) 2026/471. -/
def unionsAenderungAb : Datum := ⟨2026, 3, 18⟩

/-- Art der Genehmigung: Neuauspflanzung (Art 64), Wiederbepflanzung (Art 66) oder umgewandeltes Pflanzungsrecht (Art 68). -/
inductive Genehmigungsart where
  | neuauspflanzung
  | wiederbepflanzung
  | umgewandelt
deriving DecidableEq

/-- Art 62 Abs 3 der Verordnung (EU) Nr. 1308/2013 in der Fassung der Verordnung (EU) 2026/471: Schließt das Unionsrecht die
Verwaltungssanktion für eine nicht genutzte Genehmigung aus? Nur für Genehmigungen, deren Gültigkeit nicht vor dem 18. März 2026
endete (`ablauf`): Wiederbepflanzungen immer; Neuauspflanzungen und umgewandelte Rechte, wenn vor dem 1. Jänner 2025 erteilt und der
Behörde vor dem Tag des Ablaufs, spätestens am 31. Dezember 2026, mitgeteilt wurde, dass sie nicht genutzt werden (`mitgeteilt`).
`false` schließt den Verzicht nach einer Verlängerung wegen höherer Gewalt in einem Gebiet nicht aus (Kopf, nicht modelliert). -/
def unionsrechtOhneSanktion (art : Genehmigungsart) (erteilt ablauf : Datum) (mitgeteilt : Option Datum) : Bool :=
  Datum.le unionsAenderungAb ablauf &&
    (decide (art = .wiederbepflanzung) ||
      (Datum.lt erteilt ⟨2025, 1, 1⟩ &&
        match mitgeteilt with
        | none => false
        | some m => Datum.lt m ablauf && Datum.le m ⟨2026, 12, 31⟩))

example : unionsrechtOhneSanktion .wiederbepflanzung ⟨2023, 5, 1⟩ ⟨2026, 7, 31⟩ none = true := rfl
example : unionsrechtOhneSanktion .wiederbepflanzung ⟨2022, 5, 1⟩ ⟨2025, 7, 31⟩ none = false := rfl
example : unionsrechtOhneSanktion .neuauspflanzung ⟨2024, 12, 31⟩ ⟨2027, 7, 31⟩ (some ⟨2026, 12, 31⟩) = true := rfl
example : unionsrechtOhneSanktion .neuauspflanzung ⟨2024, 12, 31⟩ ⟨2027, 7, 31⟩ (some ⟨2027, 1, 1⟩) = false := rfl
example : unionsrechtOhneSanktion .neuauspflanzung ⟨2025, 1, 1⟩ ⟨2028, 7, 31⟩ (some ⟨2026, 6, 1⟩) = false := rfl
example : unionsrechtOhneSanktion .umgewandelt ⟨2024, 5, 1⟩ ⟨2027, 7, 31⟩ none = false := rfl

/-- Eine Fläche, die nur für den Haushalt erzeugt und deshalb nicht zum Inverkehrbringen bewirtschaftet wird (`hw`) und
geringfügig ist, ist keine Weingartenfläche. Ohne `hw` ließen die Eingaben beides zu. -/
theorem geringfuegig_keine_weingartenflaeche (f : Flaeche) (hw : f.nurHaushalt = true → f.inverkehr = false)
    (h : istGeringfuegig f = true) : istWeingartenflaeche f = false := by
  unfold istGeringfuegig at h
  unfold istWeingartenflaeche
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  rw [hw h.2]
  simp only [Bool.false_or, decide_eq_false_iff_not]
  omega

example : istWeingartenflaeche ⟨100, false, true⟩ = false :=
  geringfuegig_keine_weingartenflaeche ⟨100, false, true⟩ (fun _ => rfl) rfl

example : istWeingartenflaeche ⟨499, false, true⟩ = false := rfl
example : istWeingartenflaeche ⟨500, false, true⟩ = true := rfl
example : istWeingartenflaeche ⟨100, true, false⟩ = true := rfl
example : istGeringfuegig ⟨499, false, true⟩ = true := rfl
example : istGeringfuegig ⟨500, false, true⟩ = false := rfl
example : istGeringfuegig ⟨100, true, false⟩ = false := rfl
example : fensterAntrag 2027 ⟨2027, 1, 14⟩ = nein := rfl
example : fensterAntrag 2027 ⟨2027, 1, 15⟩ = ja := rfl
example : fensterAntrag 2027 ⟨2027, 2, 15⟩ = ja := rfl
example : fensterAntrag 2027 ⟨2027, 2, 16⟩ = nein := rfl
/-- Der 15. Februar 2026 ist ein Sonntag: Am Montag, 16. Februar, geht der Antrag nach beiden Regeln noch durch. -/
example : fensterAntrag 2026 ⟨2026, 2, 16⟩ = ja := by decide +kernel
example : ueberEinProzent 100 10000 = false := rfl
example : ueberEinProzent 101 10000 = true := rfl
example : unterAchtzig 10000 7999 = true := rfl
example : unterAchtzig 10000 8000 = false := rfl

end AustrianLawLean.WeinbauLaender
