import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GGG.Entrichtung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Die Beträge des Tarifs (GGG § 31 und § 32) mit ihrem Wirksamwerden

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, GGG (Gesetzesnummer `10002667`): Art. 1 § 32 (`NOR40280379`).

Der Gesetzestext nennt Grundbeträge; gelten tun seit 1. April 2025 die Beträge der Fußnoten (BGBl. II Nr. 51/2025) und seit
1. August 2026 jene von BGBl. II Nr. 227/2026 (Art. I; die Kundmachungen wurden gegen die Fußnoten abgeglichen).
Für Gebühren, deren Anspruch nach dem 31. März 2025 entsteht, gilt die erste, nach dem 31. Juli 2026 die zweite Verordnung
(jeweils Art. II). Der Grundbetrag ist für Tage ab dem 1. August 2023 aus der Fassung `NOR40254325` belegt (sie enthält keine
Fußnoten; die Beträge sind bis zur Fassung vom 31. März 2025 gleich). Vor dem 1. August 2023 antwortet keine Funktion.
Der Tag ist jeweils der Tag, an dem der Anspruch des Bundes entsteht (§ 2, Modul `Gebuehrenpflicht`).

## Befunde

**Befund:** Die Beträge ändern sich zum 1. April 2025 und zum 1. August 2026 durch Verordnung; für Tage vor August 2023 gibt es
keine Antwort (`ggg32_am_stufen`, `ggg32_am_vor_beginn`).

## Annahmen

* Vor dem 1. April 2025 gilt der im Text der Fassung `NOR40254325` stehende Betrag.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ Art. 1 32 GGG, Tarifbeträge | `ggg32_am_vor_beginn`, `ggg32_am_stufen`

namespace AustrianLawLean.GGG.TarifBetraege

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Ein Betrag des Tarifs in Cent: Grundbetrag, ab 1. April 2025, ab 1. August 2026. -/
structure Betrag where
  alt : Nat
  ab2025 : Nat
  ab2026 : Nat
  deriving DecidableEq, Repr

/-- Ab diesem Tag sind die Grundbeträge aus dem RIS belegt. -/
def beginn : Datum := ⟨2023, 8, 1⟩

/-- Der am Tag `tag` geltende Betrag; vor dem 1. August 2023 keine Antwort. -/
def Betrag.am (b : Betrag) (tag : Datum) : Option Nat :=
  if Datum.lt tag beginn then none
  else if Datum.lt tag ⟨2025, 4, 1⟩ then some b.alt
  else if Datum.lt tag ⟨2026, 8, 1⟩ then some b.ab2025
  else some b.ab2026

/-- Die erste Stufe, deren Obergrenze (in Cent) den Wert erfasst, sonst der Betrag darüber. -/
def staffel (stufen : List (Nat × Betrag)) (darueber : Betrag) (wert : Nat) : Betrag :=
  match stufen with
  | [] => darueber
  | (grenze, b) :: rest => if wert ≤ grenze then b else staffel rest darueber wert

/-- Ein Bruchteil `zaehler/nenner` eines Wertes (Cent): § 6 Abs 1 und 2, Bemessungsgrundlage und Gebühr auf volle Euro aufgerundet. -/
def anteil (wert zaehler nenner : Nat) : Nat := ((wert + 99) / 100 * zaehler + (nenner - 1)) / nenner * 100

/-- Höhe einer Gebühr in Cent, wenn der Text zwei Beträge trägt: `fest`, oder `offen` mit beiden. -/
inductive Hoehe where
  | fest (cent : Nat)
  | offen (ja nein : Nat)
  deriving DecidableEq, Repr

/-- Die Höhe nach einer Lesart: `ja` wählt den ersten Betrag, `nein` den zweiten; stimmen beide überein, ist die Lesart ohne
    Bedeutung. -/
def Hoehe.ausLesart (w : Wertung) (ja nein : Nat) : Hoehe :=
  if ja = nein then .fest ja
  else match w with
    | .ja => .fest ja
    | .nein => .fest nein
    | .offen => .offen ja nein

instance : Verfeinerbar Hoehe :=
  ⟨fun a b => a = b ∨ ∃ x y, a = .offen x y ∧ (b = .fest x ∨ b = .fest y), fun h => ∃ c, h = .fest c⟩

theorem hoehe_ausLesart_monoton (ja nein : Nat) : Monoton (fun w => Hoehe.ausLesart w ja nein) := by
  intro w w' h
  by_cases e : ja = nein
  · simp only [Hoehe.ausLesart, ite_eq_left e]; exact Or.inl rfl
  · cases w <;> cases w' <;> simp [Verfeinerbar.Verfeinert, Wertung.Verfeinert, Hoehe.ausLesart, e] at h ⊢
    · exact ⟨ja, nein, ⟨rfl, rfl⟩, Or.inl rfl⟩
    · exact ⟨ja, nein, ⟨rfl, rfl⟩, Or.inr rfl⟩

theorem ggg32_am_vor_beginn (b : Betrag) (tag : Datum) (h : Datum.lt tag beginn = true) : b.am tag = none := by
  simp [Betrag.am, h]

theorem ggg32_am_stufen (b : Betrag) :
    b.am ⟨2023, 8, 1⟩ = some b.alt ∧ b.am ⟨2025, 3, 31⟩ = some b.alt ∧ b.am ⟨2025, 4, 1⟩ = some b.ab2025 ∧
      b.am ⟨2026, 7, 31⟩ = some b.ab2025 ∧ b.am ⟨2026, 8, 1⟩ = some b.ab2026 := ⟨rfl, rfl, rfl, rfl, rfl⟩

example : (Betrag.mk 1 2 3).am ⟨2023, 7, 31⟩ = none := by decide
example : staffel [(10, ⟨1, 1, 1⟩)] ⟨2, 2, 2⟩ 10 = ⟨1, 1, 1⟩ := by decide
example : staffel [(10, ⟨1, 1, 1⟩)] ⟨2, 2, 2⟩ 11 = ⟨2, 2, 2⟩ := by decide
example : anteil 100000 15 1000 = 1500 := by decide
example : anteil 100001 15 1000 = 1600 := by decide

/-! ### Grenzfälle -/

example : anteil 100 1 1000 = 100 := by decide

end AustrianLawLean.GGG.TarifBetraege
