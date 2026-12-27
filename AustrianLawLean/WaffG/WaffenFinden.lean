import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
@@KOPF@@
-/

namespace AustrianLawLean.WaffG.WaffenFinden

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung

/-! ### Finden (§ 42 Abs 1, 2 und 4) -/

/-- Was jemand findet. -/
inductive Fund where
  /-- Schusswaffe, zum Beispiel eine Pistole oder ein Jagdgewehr. -/
  | schusswaffe
  /-- Verbotene Waffe, zum Beispiel ein Schlagring. -/
  | verboteneWaffe
  /-- Kriegsmaterial, etwa eine Granate. -/
  | kriegsmaterial
  /-- Minderwirksame Waffe nach § 45, etwa ein Luftdruckgewehr unter 6 mm. § 42 gilt für sie nicht. -/
  | minderwirksam
  /-- Andere Waffe oder gewöhnliche Munition. -/
  | anderes
  deriving DecidableEq, Repr

/-- Was der Finder tun muss. -/
inductive Pflicht where
  /-- Anzeigen und die Waffe abliefern, spätestens binnen zwei Tagen. -/
  | anzeigenUndAbliefern
  /-- Ohne unnötigen Aufschub melden. Mitnehmen soll man es nicht. -/
  | nurMelden
  /-- Es bleibt bei den allgemeinen Regeln über das Finden. -/
  | allgemeineRegeln
  deriving DecidableEq, Repr

/-- § 42 Abs 1, 2 und 4: Was muss der Finder tun?
    * @key p42/abs1
    * @key p42/abs2/satz1
    * @key p42/abs4/satz1 -/
def Fund.pflicht : Fund → Pflicht
  | .schusswaffe | .verboteneWaffe => .anzeigenUndAbliefern
  | .kriegsmaterial => .nurMelden
  | .minderwirksam | .anderes => .allgemeineRegeln

/-- § 42 Abs 2: Darf der Finder die Schusswaffe oder verbotene Waffe so viele Tage nach dem Fund noch ohne Bewilligung haben?
    * @key p42/abs2/satz2 -/
def besitzErlaubt (tage : Nat) : Bool := tage ≤ 2

/-! ### Der Verlierer wird nicht gefunden (§ 42 Abs 3, 7 und 8) -/

/-- Lage nach Ablauf der Jahresfrist des § 395 ABGB. -/
structure NachEinemJahr where
  /-- Der Finder darf die Waffe besitzen, etwa mit Waffenbesitzkarte. -/
  finderBerechtigt : Bool
  /-- Er hat jemanden genannt, der sie besitzen darf. -/
  benannterBerechtigt : Bool
  deriving DecidableEq, Repr

/-- Wer am Ende etwas bekommt. -/
inductive Ausgang where
  | waffeAnFinder
  | waffeAnBenannten
  /-- Die Waffe wird versteigert oder verkauft, der Finder bekommt den Erlös. -/
  | erloesAnFinder
  deriving DecidableEq, Repr

/-- § 42 Abs 3: Was geschieht mit der Waffe?
    * @key p42/abs3/z1
    * @key p42/abs3/z2 -/
def NachEinemJahr.ausgang (n : NachEinemJahr) : Ausgang :=
  if n.benannterBerechtigt then .waffeAnBenannten else if n.finderBerechtigt then .waffeAnFinder else .erloesAnFinder

/-- § 42 Abs 3 Z 1: Muss die Behörde dem Finder auf Antrag eine passende Waffenbesitzkarte geben? `mindestalter`: das Alter für diese Art von Waffe. -/
def finderBekommtBesitzkarte (verlaesslich ewrBuerger : Bool) (alter mindestalter : Nat) : Bool := verlaesslich && ewrBuerger && mindestalter ≤ alter

/-- § 42 Abs 7: Gehört das Kriegsmaterial jetzt dem Bund? Nur, wenn es nicht zu vernichten und niemandem auszufolgen war.
    * @key p42/abs7 -/
def gehoertDemBund (sichergestelltAm heute : Datum) (vernichten berechtigter : Bool) : Bool := !vernichten && !berechtigter && Datum.lt (sichergestelltAm.plusMonate 36) heute

/-- § 42 Abs 5: So viel Euro zahlt der Bund für einen Schaden höchstens.
    * @key p42/abs5/satz2 -/
def ersatzInEuro (schaden : Nat) : Nat := if schaden ≤ 72600 then schaden else 72600

/-- § 42 Abs 8: Muss der Finder das Gewehr registrieren lassen? Erst, wenn es ihm gehört.
    * @key p42/abs8 -/
def finderRegistriert (kategorieC eigentumErworben : Bool) : Bool := kategorieC && eigentumErworben

/-! ### Unbrauchbar machen (§ 42b) -/

/-- § 42b Abs 1: Gilt die Schusswaffe als deaktiviert?
    * @key p42b/abs1/satz1
    * @key p42b/abs1/z1
    * @key p42b/abs1/z2 -/
def deaktiviert (alleTeileEndgueltigUnbrauchbar gekennzeichnet : Bool) : Bool := alleTeileEndgueltigUnbrauchbar && gekennzeichnet

/-- § 42b Abs 3: Darf der Betrieb die Kennzeichnung anbringen? `waffengewerbe`, `militaerwaffengewerbe`: Gewerbeberechtigungen nach § 139 GewO.
    `ermaechtigtInneres`, `ermaechtigtVerteidigung`: Ermächtigung durch diesen Bundesminister.
    * @key p42b/abs3/satz1
    * @key p42b/abs3/satz2
    * @key p42b/abs3/satz3 -/
def darfKennzeichnen (istKriegsmaterial waffengewerbe militaerwaffengewerbe ermaechtigtInneres ermaechtigtVerteidigung : Bool) : Bool :=
  if istKriegsmaterial then waffengewerbe && militaerwaffengewerbe && ermaechtigtVerteidigung else waffengewerbe && (ermaechtigtInneres || ermaechtigtVerteidigung)

/-- § 42b Abs 6: Bis wann meldet der Betrieb die Kennzeichnung?
    * @key p42b/abs6/satz1 -/
def kennzeichnungMeldenBis (gekennzeichnetAm : Datum) : Datum := gekennzeichnetAm.plusTage 42

/-! ### Sätze -/

/-- Befund: Eine gefundene Pistole muss man abliefern, eine Granate nur melden. Für ein Luftdruckgewehr gelten die gewöhnlichen Regeln über Fundsachen. -/
theorem waffg_fund_pflicht :
    Fund.schusswaffe.pflicht = .anzeigenUndAbliefern ∧ Fund.verboteneWaffe.pflicht = .anzeigenUndAbliefern ∧ Fund.kriegsmaterial.pflicht = .nurMelden ∧ Fund.minderwirksam.pflicht = .allgemeineRegeln ∧ Fund.anderes.pflicht = .allgemeineRegeln ∧
    besitzErlaubt 2 = true ∧ besitzErlaubt 3 = false := by
  decide

/-- Befund: Meldet sich ein Jahr lang niemand, bekommt der Finder die Waffe nur, wenn er sie haben darf. Sonst bekommt er den Erlös. -/
theorem waffg_fund_nach_einem_jahr :
    NachEinemJahr.ausgang ⟨true, false⟩ = .waffeAnFinder ∧ NachEinemJahr.ausgang ⟨false, true⟩ = .waffeAnBenannten ∧ NachEinemJahr.ausgang ⟨true, true⟩ = .waffeAnBenannten ∧ NachEinemJahr.ausgang ⟨false, false⟩ = .erloesAnFinder := by
  decide

/-- Befund: Ein verlässlicher Finder aus dem EWR bekommt im richtigen Alter eine Waffenbesitzkarte, ohne einen weiteren Grund zu nennen. -/
theorem waffg_fund_besitzkarte :
    finderBekommtBesitzkarte true true 25 25 = true ∧ finderBekommtBesitzkarte true true 24 25 = false ∧ finderBekommtBesitzkarte false true 40 25 = false ∧ finderBekommtBesitzkarte true false 40 25 = false ∧
    finderRegistriert true true = true ∧ finderRegistriert true false = false ∧ finderRegistriert false true = false := by
  decide

/-- § 42 Abs 5 und 7: Der Bund ersetzt höchstens 72 600 Euro. Nicht abgeholtes Kriegsmaterial gehört ihm nach drei Jahren. -/
theorem waffg_fund_kriegsmaterial :
    ersatzInEuro 10000 = 10000 ∧ ersatzInEuro 100000 = 72600 ∧ gehoertDemBund ⟨2027, 5, 1⟩ ⟨2030, 5, 2⟩ false false = true ∧ gehoertDemBund ⟨2027, 5, 1⟩ ⟨2030, 5, 1⟩ false false = false ∧
    gehoertDemBund ⟨2027, 5, 1⟩ ⟨2031, 5, 1⟩ true false = false ∧ gehoertDemBund ⟨2027, 5, 1⟩ ⟨2031, 5, 1⟩ false true = false := by
  decide

/-- Befund: Unbrauchbar allein genügt nicht. Deaktiviert ist eine Waffe erst mit der Kennzeichnung durch einen ermächtigten Betrieb. -/
theorem waffg_deaktiviert :
    deaktiviert true true = true ∧ deaktiviert true false = false ∧ deaktiviert false true = false ∧
    darfKennzeichnen false true false true false = true ∧ darfKennzeichnen false true false false true = true ∧ darfKennzeichnen false true false false false = false ∧ darfKennzeichnen false false true true true = false ∧
    darfKennzeichnen true true true false true = true ∧ darfKennzeichnen true true true true false = false ∧ darfKennzeichnen true true false false true = false ∧ darfKennzeichnen true false true false true = false ∧
    kennzeichnungMeldenBis ⟨2027, 3, 1⟩ = ⟨2027, 4, 12⟩ := by
  decide

end AustrianLawLean.WaffG.WaffenFinden
