import AustrianLawLean.Grundlagen.Fristende

/-!
# Überweisung, Erklärungsverspätung und Anspruchszinsen
BAO §§ 135, 135a, 204, 205 Abs 1–5, 211 Abs 1 Z 1 und Abs 2.
Getrennte Prüfungen. Die Respirofrist verschiebt keine Fälligkeit.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, BAO § 135 (NOR40043933).

§ 135 Satz 1 (Auszug): „Abgabepflichtigen, die die Frist zur Einreichung einer Abgabenerklärung nicht wahren, kann die Abgabenbehörde einen Zuschlag bis“

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* BAO § 135a (NOR40104659)
* BAO § 205 (NOR40246307)
* BAO § 211 (NOR40274683)
* BAO § 204 (NOR40246305)

* ARG § 7 (NOR40213419)
* BAO § 108 (NOR12043881)
## Rechtsprechung
VwGH Ra 2025/15/0042 (ECLI:AT:VWGH:2026:RA2025150042.L00) zur Bedeutung entrichteter Anzahlungen. Die Ermessensentscheidung beim Zuschlag bleibt der Behörde vorbehalten.

## Nicht modelliert
Einzelner Zeitraum mit gleichbleibenden Größen und Überweisung. Andere Zahlungswege, spätere Änderungen und Antragsverfahren bleiben getrennt.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10003940/p135/t1/satz2, 10003940/p205/abs1, 10003940/p205/abs3, 10003940/p205/abs6, 10003940/p211/abs1/satz1, 10003940/p211/abs1/z2-5, 10003940/p211/abs3-8: Einzelner Zeitraum mit gleichbleibenden Größen und Überweisung. Andere Zahlungswege, spätere Änderungen und Antragsverfahren bleiben getrennt.
@nicht-modelliert 10003940/p204/abs2-3: Einzelner Zeitraum mit gleichbleibenden Größen und Überweisung. Andere Zahlungswege, spätere Änderungen und Antragsverfahren bleiben getrennt.
## Befunde
Bei Gutschriften ist nur die bereits saldierte Überzahlung anzusetzen. Nur Überweisung und konstante Zinsabschnitte. Bei Satzwechsel oder wechselnden Anzahlungen ist die Zeitreihe getrennt zu prüfen. Die Tageszählung ist eine Lesart. Bei Bundesabgaben von 499,95 bis 499,99 Euro und bei Landes- und Gemeindeabgaben von 5 bis 9 Cent bleibt offen, ob die Rundung nach § 204 Abs 1 die Zehnprozentgrenze nach § 135 überschreiten darf. Im zweiten Fall entfällt nach § 135a die Mindesthöhe von 50 Euro. Erst durch Aufrunden entsteht ein voller Cent.
-/
-- Modultabelle: Entrichtung, Verspätungszuschlag und Anspruchszinsen | `anzahlung_nur_bezahlt`, `anspruch_basis_begrenzt`, `keine_verspaetung`, `keine_nullfestsetzung`, `eingang_bleibt`
namespace AustrianLawLean.BAO.Zahlungsfolgen
open AustrianLawLean.Grundlagen

/-- Nur Überweisung. Effektives Fristende als Eingabe, dynamischer Kalender
    mit Samstag, Sonntag, Feiertag, Karfreitag und 24. Dezember.
    @key 10003940/p211/abs2
    -/
def ohneFolge (frist gutschrift : Datum) : Option Bool := do
  guard (frist.gueltig && gutschrift.gueltig && decide (2000 ≤ frist.jahr ∧ 2000 ≤ gutschrift.jahr))
  guard (Fristende.fristendeAvg33 frist == frist)
  let naechster := fun d : Datum => Fristende.fristendeAvg33 (d.plusTage 1)
  return gutschrift.le (naechster (naechster (naechster frist)))

inductive Zahlung where
  | rechtzeitig | respiro | verspaetet
  deriving DecidableEq, Repr

/-- Überweisung gemäß § 211 Abs 1 Z 1. Entrichtung bleibt am Gutschriftstag.
    @key 10003940/p211/abs1/z1
    -/
def entrichtung (frist gutschrift : Datum) : Option (Datum × Zahlung) := do
  let ok ← ohneFolge frist gutschrift
  return (gutschrift, if gutschrift.le frist then .rechtzeitig else if ok then .respiro else .verspaetet)

inductive Rahmen where
  | ausgeschlossen | offen | ermessen (maxZehntelcent : Nat)
  deriving Repr, DecidableEq

/-- § 135. Rechnerische Obergrenze vor Rundung, keine Festsetzung.
    Die 50-Euro-Grenze ist am tatsächlich erwogenen Zuschlag zu prüfen.
    @key 10003940/p135/t1/satz1
    -/
def zuschlag (spaet : Bool) (entschuldbar : Option Bool) (abgabeCent : Nat) (landOderGemeinde : Bool := false) : Rahmen :=
  if !spaet || abgabeCent < 5 || (!landOderGemeinde && abgabeCent < 49995) then .ausgeschlossen else match entschuldbar with
  | none => .offen
  | some true => .ausgeschlossen
  | some false => if abgabeCent < (if landOderGemeinde then 10 else 50000) then .offen else .ermessen abgabeCent

/-- Gesetzesbezug.
    @key 10003940/p135/t1/satz3, 10003940/p135a
    -/
def mindestbetrag (landOderGemeinde : Bool) (vorschlagCent : Nat) : Bool :=
  vorschlagCent > 0 && (landOderGemeinde || decide (5000 ≤ vorschlagCent))

inductive Richtung where
  | nachforderung (bekannt bezahlt : Nat)
  /-- Bereits saldierter entrichteter Teil der Differenz, keine Bruttozahlung. -/
  | gutschrift (entrichteterTeil : Nat)
  deriving Repr, DecidableEq

/-- Gesetzesbezug.
    @key 10003940/p205/abs4, 10003940/p205/abs5
    -/
def basis (differenz : Nat) : Richtung → Nat
  | .nachforderung b p => differenz - min b p
  | .gutschrift n => min differenz n

/-- Einfacher Vorauszahlungsfall ohne weitere Verrechnungen, in Cent. -/
def gutschriftBasis (vorgeschrieben entrichtet festgesetzt : Nat) : Option Nat := do
  guard (festgesetzt ≤ vorgeschrieben ∧ entrichtet ≤ vorgeschrieben)
  return basis (vorgeschrieben - festgesetzt) (.gutschrift (entrichtet - festgesetzt))

example : gutschriftBasis 1000000 800000 400000 = some 400000 := by decide

/-- Lesart für konstante Basis und konstanten Zinssatz, kein Abs 6.
    Beginn einschließlich, Bekanntgabe ausschließlich. Satz in Basispunkten,
    Tagesprozent auf vier Stellen, Endsumme in Cent. Negative Gesamtsätze offen.
    Ausgabe ist der Betrag, Richtung nach dem Eingabetyp.
    @key 10003940/p205/abs2, 10003940/p204/abs1, 10003940/p204/abs4
    -/
def zinsen (jahr : Nat) (bescheid : Datum) (bp : Int) (differenz : Nat)
    (r : Richtung) : Option Nat := do
  guard (bescheid.gueltig && decide (2000 ≤ jahr ∧ jahr ≤ bescheid.jahr ∧ -200 ≤ bp))
  let start : Datum := ⟨jahr+1,10,1⟩
  let tage := min bescheid.toTag (start.plusMonate 48).toTag - start.toTag
  let satz := ((bp+200).toNat * 100 + 182) / 365
  let cent := (basis differenz r * satz * tage + 500000) / 1000000
  return if cent < 5000 then 0 else cent

theorem anzahlung_nur_bezahlt (d b : Nat) :
    basis d (.nachforderung b 0) = d := by simp [basis]
theorem anspruch_basis_begrenzt (d : Nat) (r : Richtung) : basis d r ≤ d := by
  cases r <;> simp [basis] <;> omega

theorem keine_verspaetung (e : Option Bool) (a : Nat) : zuschlag false e a = .ausgeschlossen := by
  simp [zuschlag]
theorem keine_nullfestsetzung (l : Bool) : mindestbetrag l 0 = false := by simp [mindestbetrag]
theorem eingang_bleibt (f g d : Datum) (z : Zahlung) (h : entrichtung f g = some (d,z)) :
    d = g := by
  cases h0 : ohneFolge f g <;> simp [entrichtung, h0] at h
  exact h.1.symm

example : [5, 6, 7, 8, 9].all (fun n => decide (zuschlag true (some false) n true = .offen)) = true ∧
    zuschlag true (some false) 10 true = .ermessen 10 ∧
    zuschlag true (some true) 5 true = .ausgeschlossen ∧
    zuschlag false (some false) 9 true = .ausgeschlossen := by decide +kernel

example : zuschlag true (some false) 4 true = .ausgeschlossen ∧
    zuschlag true (some false) 50000 = .ermessen 50000 ∧
    entrichtung ⟨2026,12,23⟩ ⟨2026,12,23⟩ = some (⟨2026,12,23⟩,.rechtzeitig) ∧
    entrichtung ⟨2026,12,23⟩ ⟨2026,12,31⟩ = some (⟨2026,12,31⟩,.verspaetet) := by decide +kernel

example : zuschlag true (some false) 49995 = .offen ∧
    zuschlag true (some false) 49999 = .offen ∧
    zuschlag true (some false) 49994 = .ausgeschlossen ∧
    mindestbetrag true 0 = false ∧
    zinsen 2025 ⟨2025,12,20⟩ 165 50000000 (.gutschrift 50000000) = some 0 ∧
    zinsen 2025 ⟨2030,10,1⟩ 165 50000000 (.gutschrift 50000000) =
    zinsen 2025 ⟨2031,10,1⟩ 165 50000000 (.gutschrift 50000000) ∧
    entrichtung ⟨2026,12,23⟩ ⟨2026,12,30⟩ = some (⟨2026,12,30⟩,.respiro) := by decide +kernel

example : ohneFolge ⟨2026,12,23⟩ ⟨2026,12,30⟩ = some true ∧
    ohneFolge ⟨2026,12,23⟩ ⟨2026,12,31⟩ = some false := by decide +kernel
example : zuschlag true none 100000 = .offen ∧
    mindestbetrag false 4999 = false ∧ mindestbetrag false 5000 = true ∧
    mindestbetrag true 4999 = true ∧
    zinsen 2025 ⟨2026,10,2⟩ 165 50000000 (.nachforderung 10000 0) = some 5000 ∧
    zinsen 2025 ⟨2026,10,2⟩ 165 50000000 (.nachforderung 10000 10000) = some 0 := by decide +kernel
end AustrianLawLean.BAO.Zahlungsfolgen
