import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Formalversicherung (§§ 21 und 22 ASVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 21 (`NOR40060007`), § 22
(`NOR12093461`).

Zitate:
* **§ 21 Abs 1 Satz 1 ASVG, Auszug:** „auf Grund der bei ihm vorbehaltlos erstatteten, nicht vorsätzlich unrichtigen
  Anmeldung den Bestand der Pflichtversicherung als gegeben angesehen“
* **§ 21 Abs 3 ASVG:** „Die Formalversicherung hat in allen in Betracht kommenden Versicherungen die gleichen
  Rechtswirkungen wie die Pflichtversicherung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* OGH (ECLI:AT:OGH0002:1991:RS0083752): Die Formalversicherung hat die gleichen Rechtswirkungen wie die Pflichtversicherung.

## Annahmen

* Antworten gelten ab dem 1. Jänner 2026 (Stand der gelesenen Fassung).
* „Drei Monate ununterbrochen“ Beiträge angenommen: die Zahl der ununterbrochen angenommenen Monate ist Eingabe.
-/

-- Modultabelle: §§ 21, 22 ASVG | `asvg_formalversicherung_vier_bedingungen`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Formalversicherung21

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag seit)

/-- Was § 21 Abs 1 (für § 22 Abs 1 entsprechend) abfragt. -/
structure Anmeldung where
  /-- Die Person unterliegt tatsächlich keiner Pflichtversicherung (nach ASVG oder anderem Bundesgesetz). -/
  nichtPflichtversichert : Bool
  vorbehaltlos : Bool
  vorsaetzlichUnrichtig : Bool
  /-- Beiträge für diese Zahl ununterbrochener Monate unbeanstandet angenommen. -/
  beitragsMonate : Nat
  /-- Der Fall des Satzes 2: vermeintliche Teilversicherung in der Pensionsversicherung nach § 8 Abs 1 Z 2 lit a bis g. -/
  vermeintlicheTeilversicherungPv : Bool
  deriving DecidableEq, Repr

/-- § 21 Abs 1 und § 22 Abs 1: Besteht eine Formalversicherung?
    @key p21/abs1/satz1, p21/abs1/satz2, p22/abs1 -/
def formalversicherung (tag : Datum) (a : Anmeldung) : Wertung :=
  seit ⟨2026, 1, 1⟩ tag
    (.ofBool (a.nichtPflichtversichert && a.vorbehaltlos && !a.vorsaetzlichUnrichtig && decide (3 ≤ a.beitragsMonate) &&
      !a.vermeintlicheTeilversicherungPv))

/-- Womit die Formalversicherung endet (§ 21 Abs 2, § 22 Abs 2). -/
structure FormalEnde where
  /-- Zustellung des Bescheids über das Ausscheiden. -/
  zustellung : Datum
  /-- Früheres Ende nach §§ 11, 12 (Pflicht) oder §§ 16 Abs 6, 17 Abs 8, 19 Abs 3, 19a Abs 3 (freiwillig). -/
  fruehereBeendigung : Option Datum
  /-- Stichtag der Pensionsversicherung (§ 223 Abs 2), nur für die Pensionsversicherung in § 21. -/
  pensionsStichtag : Option Datum
  deriving DecidableEq, Repr

/-- § 21 Abs 2, § 22 Abs 2: Letzter Tag der Formalversicherung; die in der Pensionsversicherung endet spätestens am Tag vor
    dem Stichtag.
    @key p21/abs2/satz1, p21/abs2/satz2, p22/abs2 -/
def formalEnde (e : FormalEnde) : Option Datum :=
  let a := match e.fruehereBeendigung with | some f => (if f.lt e.zustellung then f else e.zustellung) | none => e.zustellung
  let b := match e.pensionsStichtag with | some s => (if s.vortag.lt a then s.vortag else a) | none => a
  abStichtag ⟨2026, 1, 1⟩ b b

/-- § 21 Abs 3, § 22 Abs 3: Die Formalversicherung wirkt wie die Versicherung, für die sie gehalten wurde.
    @key p21/abs3, p22/abs3 -/
def wirktWie (formal : Wertung) (leistungDerEchtenVersicherung : Bool) : Wertung :=
  if formal = .ja then .ofBool leistungDerEchtenVersicherung else .offen

/-- Befund (Frage „Falsch angemeldet“): Ohne drei Monate Beiträge, mit Vorbehalt oder vorsätzlich falsch keine
    Formalversicherung. -/
theorem asvg_formalversicherung_vier_bedingungen (tag : Datum) (a : Anmeldung) (h : formalversicherung tag a = .ja) :
    a.vorbehaltlos = true ∧ a.vorsaetzlichUnrichtig = false ∧ 3 ≤ a.beitragsMonate ∧ a.nichtPflichtversichert = true := by
  cases a with
  | mk n v u m t =>
    unfold formalversicherung seit at h
    split at h
    · cases h
    · simp only [Wertung.ofBool] at h
      split at h
      · rename_i hb
        simp only [Bool.and_eq_true, decide_eq_true_eq, Bool.not_eq_true'] at hb
        exact ⟨hb.1.1.1.2, hb.1.1.2, hb.1.2, hb.1.1.1.1⟩
      · cases h

/-- Beispiele (Nicht-Leerheit). -/
example :
    formalversicherung ⟨2026, 3, 1⟩ ⟨true, true, false, 3, false⟩ = .ja ∧
    formalversicherung ⟨2026, 3, 1⟩ ⟨true, true, false, 2, false⟩ = .nein ∧
    formalversicherung ⟨2026, 3, 1⟩ ⟨true, false, false, 3, false⟩ = .nein ∧
    formalversicherung ⟨2026, 3, 1⟩ ⟨true, true, true, 3, false⟩ = .nein ∧
    formalversicherung ⟨2026, 3, 1⟩ ⟨true, true, false, 3, true⟩ = .nein ∧
    formalversicherung ⟨2025, 3, 1⟩ ⟨true, true, false, 3, false⟩ = .offen ∧
    formalEnde ⟨⟨2026, 3, 10⟩, none, none⟩ = some ⟨2026, 3, 10⟩ ∧
    formalEnde ⟨⟨2026, 3, 10⟩, some ⟨2026, 3, 1⟩, none⟩ = some ⟨2026, 3, 1⟩ ∧
    formalEnde ⟨⟨2026, 3, 10⟩, some ⟨2026, 4, 1⟩, some ⟨2026, 3, 5⟩⟩ = some ⟨2026, 3, 4⟩ ∧
    wirktWie .ja true = .ja := by
  decide

example :
    wirktWie .ja false = .nein ∧
    wirktWie .nein true = .offen := by
  decide

set_option maxRecDepth 10000 in
-- Randfälle: Stichtag 1. Jänner 2026 und Grenzwerte.
example :
    formalversicherung ⟨2026, 1, 1⟩ ⟨true, true, false, 3, false⟩ = .ja ∧
    formalversicherung ⟨2025, 12, 31⟩ ⟨true, true, false, 3, false⟩ = .offen ∧
    formalEnde ⟨⟨2026, 1, 1⟩, none, none⟩ = some ⟨2026, 1, 1⟩ ∧
    formalEnde ⟨⟨2025, 12, 31⟩, none, none⟩ = none := by
  decide

end AustrianLawLean.ASVG.Formalversicherung21
