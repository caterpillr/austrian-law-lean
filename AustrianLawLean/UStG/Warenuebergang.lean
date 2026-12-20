import AustrianLawLean.UStG.Vorsteuer

/-!
# Steuerschuld bei inländischen Lieferungen und bestimmten Leistungen
UStG § 19 Abs 1d und 1e, § 11 Abs 1a, UStBBKV §§ 1–2 und Schrott-UStV §§ 1–3.
Steuerpflichtige Inlandsvorgänge 2026 ohne andere Übergangstatbestände.
Die Einreihung nach KN, die Anlage zur Schrott-UStV und das Entgelt einer
einheitlichen Rechnung sind vorab zu prüfen. Gemischte Warenkörbe bleiben offen.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 § 19 (NOR40273700).

§ 19 Abs 1e lit a (Auszug): „der Übertragung von Treibhausgasemissionszertifikaten im Sinne des Art. 3 der Richtlinie 2003/87/EG über ein System für“

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* UStG 1994 § 11 (NOR40273699)
* UStBBKV § 1 (NOR40158518)
* UStBBKV § 2 (NOR40162522)
* Schrott-UStV § 1 (NOR40087858)
* Schrott-UStV § 2 (NOR40142548)
* Schrott-UStV § 3 (NOR40087860)

## Rechtsprechung
VwGH 22.3.2023, Ra 2022/13/0088 (ECLI:AT:VWGH:2023:RA2022130088.L00) trennt Steuerpflicht und Schuldnerzuordnung. Die Steuerpflicht ist Vorbedingung, die Warenaufteilung eine eigene Prüfung.

## Nicht modelliert
Die Einreihung nach KN und die Haftung des Leistenden sind von der hier geprüften Steuerschuld getrennt.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004873/p19/abs1, 10004873/p19/abs1a, 10004873/p19/abs1b, 10004873/p19/abs1c, 10004873/p19/abs1d: Die Einreihung nach KN und die Haftung des Leistenden sind von der hier geprüften Steuerschuld getrennt.
@nicht-modelliert 10004873/p19/abs2-5, 20008656/p1/t1/satz1, 20008656/p2/t1, 20008656/p2/z4/lita, 20005349/p1/t1/satz1: Die Einreihung nach KN und die Haftung des Leistenden sind von der hier geprüften Steuerschuld getrennt.
@nicht-modelliert 20005349/p3/t1/satz2: Verarbeitung durch Reinigen, Sortieren, Schneiden, Fragmentieren oder Pressen ist bei der Einreihung vorab zu würdigen.
@nicht-modelliert 20005349/p2/t1: Die Einreihung nach KN und die Haftung des Leistenden sind von der hier geprüften Steuerschuld getrennt.
## Befunde
KN-Zuordnung, Steuerpflicht und Sonderfälle sind vorzuprüfen. Gemischte Bündel verschiedener Warengruppen bleiben offen. BMF-FAQ zur UStBBKV für getrennt zuordenbare Entgelte. Stand 20.12.2026 gilt Art 199a MwStSystRL bis Ende 2026. RL (EU) 2026/2653 verlängert die Ermächtigung ab 21.12.2026 bis Ende 2030. Die nationale Schwelle folgt daraus nicht.
-/
-- Modultabelle: Steuerschuld bei inländischen Lieferungen und bestimmten Leistungen | `warenuebergang_privat`, `metall_verzicht_grenze`, `mobilUnabhaengig`
namespace AustrianLawLean.UStG.Warenuebergang
open AustrianLawLean.UStG.Vorsteuer (Schuldner)
open AustrianLawLean.UStG.Rechnung (Umstaende Rechnung Mangel mangelReverseCharge)

inductive Ware where
  | mobilOderChip | konsoleLaptopTablet | emissionsrecht
  | gasStrom (weiterverkaufHauptsache eigenverbrauchUntergeordnet : Bool)
  | energieZertifikat | steuerpflichtigesAnlagegold
  | metallNachAusnahmen (verzicht : Option Bool)
  | schrottAnlage | schrottBearbeitungZ2 | bruchgoldZ3 | unklar
  deriving Repr, DecidableEq

/-- Gesetzesbezug.
    @key 20008656/p1/t1/satz2, 20008656/p2/z1, 20008656/p2/z2, 20008656/p2/z3, 20008656/p2/z4/litb, 20008656/p2/z5, 20005349/p1/t1/satz2, 20005349/p2/z1, 20005349/p2/z2, 20005349/p2/z3, 10004873/p19/abs1e/lita, 10004873/p19/abs1e/litb
    -/
def schuld (w : Ware) (unternehmer : Bool) (cent : Nat) : Option Schuldner := do
  if !unternehmer then return .leistender
  guard (cent > 0)
  let rc ← match w with
    | .unklar => none
    | .mobilOderChip | .konsoleLaptopTablet => some (decide (500000 ≤ cent))
    | .gasStrom h e => some (h && e)
    | .metallNachAusnahmen v => if cent < 500000 then v.map (!·) else some true
    | _ => some true
  return if rc then .empfaenger else .leistender

/-- Nur die zusätzlichen RC-Merkmale nach der bestehenden Lesart. -/
def zusatz (w : Ware) (unternehmer : Bool) (u : Umstaende) (cent : Nat) (r : Rechnung) : Option (List Mangel) := do
  guard (!u.anUnternehmer || unternehmer)
  let s ← schuld w unternehmer cent
  guard (!u.reverseCharge || decide (s = .empfaenger))
  return mangelReverseCharge {u with reverseCharge := decide (s = .empfaenger)} r

/-- § 3 Schrott-UStV, überwiegender Entgeltanteil, nicht Gewicht. Satz 2 setzt die Einordnung voraus.
    @key 20005349/p3/t1/satz1
    -/
def mischung (anlage gesamt : Nat) : Option Bool := do
  guard (0 < gesamt ∧ anlage ≤ gesamt)
  return decide (gesamt < 2 * anlage)

/-- Für die erfassten Fälle ist die Haftung des Leistenden vom Übergang zu trennen.
    @key 20008656/p1/t1/satz3, 20005349/p1/t1/satz3, 10004873/p19/abs1e/satz1
    -/
def haftung (w : Ware) (u : Bool) (cent : Nat) : Option Bool :=
  (schuld w u cent).map (fun s => decide (s = .empfaenger))

example : mischung 50 100 = some false ∧ mischung 51 100 = some true := by decide

theorem warenuebergang_privat (w : Ware) (n : Nat) :
    schuld w false n = some .leistender := by simp [schuld]
theorem metall_verzicht_grenze (v : Option Bool) (n : Nat) (h : 500000 ≤ n) :
    schuld (.metallNachAusnahmen v) true n = some .empfaenger := by
  simp [schuld, Nat.not_lt.mpr h, show 0 < n by omega, guard]

example : schuld .konsoleLaptopTablet true 499999 = some .leistender ∧
    schuld .konsoleLaptopTablet true 500000 = some .empfaenger ∧
    schuld .schrottAnlage true 1 = some .empfaenger ∧
    schuld (.metallNachAusnahmen none) true 499999 = none ∧
    schuld (.metallNachAusnahmen (some true)) true 499999 = some .leistender := by decide
/-- Zwei getrennte Entgeltgruppen einer Rechnung. Mobiltelefone getrennt von
    Konsolen, Laptops und Tablets. Einschlägige Nebenleistungen vorab zuordnen,
    bei Anzahlungen das Gesamtentgelt zugrunde legen. Null bedeutet keine Ware. -/
def gruppen (mobil konsolen laptops tablets : Nat) : Option Schuldner × Option Schuldner :=
  (schuld .mobilOderChip true mobil, schuld .konsoleLaptopTablet true (konsolen + laptops + tablets))

theorem mobilUnabhaengig (m k l t : Nat) : (gruppen m k l t).1 = schuld .mobilOderChip true m := rfl

example : gruppen 300000 0 300000 200000 = (some .leistender, some .empfaenger) ∧
    gruppen 499999 0 1 0 = (some .leistender, some .leistender) := by decide

end AustrianLawLean.UStG.Warenuebergang
