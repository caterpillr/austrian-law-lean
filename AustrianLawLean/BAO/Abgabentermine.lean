import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Energieabgaben.Gemeinsam
import AustrianLawLean.FLAG.Dienstgeberbeitrag
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.KommStG.Kommunalsteuer

/-! # Fristen und Lohnabgaben

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, KommStG 1993 § 9 (NOR40025065).

§ 9 Satz 1 (Auszug): „Die Steuer beträgt 3% der Bemessungsgrundlage.“

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* KommStG 1993 § 10 (NOR40104704)
* KommStG 1993 § 11 (NOR40178486)
* FLAG 1967 § 41 (NOR40279689)
* FLAG 1967 § 43 (NOR40217821)
* FLAG 1967 § 55 (NOR40280955)
* BAO § 108 (NOR12043881)
* BAO § 204 (NOR40246305)
* BAO § 210 (NOR40013957)

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Befunde

* **Modellabweichung** (`steuerSelbstberechnung2026`) — KommStG § 9 und BAO § 204. Bei 109.517 Cent ergibt die gerundete Selbstberechnung einen Cent, die bestehende Abrundung null. Der Satz hoechstensEinCent begrenzt die Differenz.
* **Annahme** (`nachDauer`) — KommStG § 10 Abs. 2. Zwei Gemeinden bei einem Wanderunternehmen. Die aufgeteilte Grundlage enthält bereits den Freibetrag. Ein erneuter Aufruf der Selbstberechnung je Anteil würde ihn doppelt abziehen.
* **Annahme** (`beitragMonat`) — FLAG §§ 41 und 43. Den Bezugsmonat vor dem Tarifwechsel 2027/28 zuerst zuordnen. Über die Meldung der einzelnen Lohnbestandteile entscheidet diese Funktion nicht.
* **Annahme** (`effektiv`) — BAO §§ 108 und 210. Die effektiven Termine nutzen den dynamischen ARG-Kalender aus Grundlagen.Fristende. Die vorgelagerte Monatszuordnung bleibt kalendarisch.

## Nicht modelliert

* Andere Zerlegungsfälle, die Aufteilung von Rundungsresten und der Zuschlag zum Dienstgeberbeitrag.
-/
-- Modultabelle: Fristen und Lohnabgaben | `gueltig`, `nominell`, `effektiv`

/- KommStG § 11, FLAG § 43, BAO § 210 Abs. 3. Nur Arbeitslöhne.
   Der dynamische Kalender berücksichtigt Karfreitag und den 24. Dezember. -/
namespace AustrianLawLean.BAO.Lohntermine
open AustrianLawLean.Grundlagen

inductive Abgabe where
  | komm | db
  deriving DecidableEq, Repr

structure Zahlung where
  datum : Datum
  bezugsmonat : Datum  -- erster Kalendertag
  regelmaessig : Bool
  laufend : Bool
  deriving DecidableEq, Repr

def gueltig (z : Zahlung) : Bool :=
  z.datum.gueltig && z.bezugsmonat.gueltig && z.bezugsmonat.tag == 1 &&
  2025 ≤ z.datum.jahr

/-- Nur bei gültigen Zahlungen. Die Zuordnungsgrenze wird nicht verschoben. -/
private def zuordnung (z : Zahlung) : Datum :=
  let erster : Datum := ⟨z.datum.jahr, z.datum.monat, 1⟩
  if z.regelmaessig && z.bezugsmonat.plusMonate 1 == erster && z.datum.tag ≤ 15 then
    z.bezugsmonat
  else erster

/-- Die Grenzen 15. Jänner und 15. Februar bleiben für die Zuordnung
    kalendarisch. Vorschüsse gelten mit Zahlung, sofern als Arbeitslohn qualifiziert. -/
def nominell (art : Abgabe) (z : Zahlung) : Option Datum :=
  let d := z.datum
  if !gueltig z then none
  else if z.bezugsmonat.jahr + 1 == d.jahr && (art == .db || z.laufend) &&
      (decide (d.monat = 1 ∧ 15 < d.tag) || decide (d.monat = 2 ∧ d.tag ≤ 15)) then
    some ⟨d.jahr, 2, 15⟩
  else some { (zuordnung z).plusMonate 1 with tag := 15 }

structure Kalenderbereich where
  von : Nat
  bisJahr : Nat

private def beispielKalender : Kalenderbereich := ⟨2026,2027⟩

def effektiv (k : Kalenderbereich) (art : Abgabe) (z : Zahlung) : Option Datum := do
  let d ← nominell art z
  if d.jahr < k.von || k.bisJahr < d.jahr then none else
    let ende := Fristende.fristendeAvg33 d
    if k.bisJahr < ende.jahr then none else some ende

example : Fristende.fristendeAvg33 ⟨2028,8,15⟩ = ⟨2028,8,16⟩ := by decide +kernel

theorem laufendGleich (z : Zahlung) (h : z.laufend = true) :
    nominell .db z = nominell .komm z := by simp [nominell, h]

theorem keineFristBeiFehler (k : Kalenderbereich) (art : Abgabe)
    (z : Zahlung) (h : gueltig z = false) : effektiv k art z = none := by
  simp [effektiv, nominell, h]

private def maerz (t : Nat) : Zahlung := ⟨⟨2026,3,t⟩,⟨2026,2,1⟩,true,true⟩
private def vorjahr : Zahlung := ⟨⟨2026,2,15⟩,⟨2025,12,1⟩,false,false⟩

example : nominell .komm ⟨⟨2026,3,31⟩,⟨2026,4,1⟩,true,true⟩ = some ⟨2026,4,15⟩ ∧
    nominell .db ⟨⟨2025,12,30⟩,⟨2026,1,1⟩,true,true⟩ = some ⟨2026,1,15⟩ := by decide

private def juli : Zahlung := ⟨⟨2025,7,31⟩,⟨2025,7,1⟩,true,true⟩
private def augustTest : Kalenderbereich :=
  ⟨2025,2025⟩

example : effektiv beispielKalender .db juli = none ∧
    effektiv augustTest .db juli = some ⟨2025,8,18⟩ := by decide +kernel

example : nominell .db (maerz 15) = some ⟨2026,3,15⟩ ∧
    nominell .db (maerz 16) = some ⟨2026,4,15⟩ ∧
    nominell .db vorjahr = some ⟨2026,2,15⟩ ∧
    nominell .komm vorjahr = some ⟨2026,3,15⟩ ∧
    nominell .db ⟨⟨2026,1,15⟩,⟨2025,12,1⟩,true,true⟩ = some ⟨2026,1,15⟩ ∧
    nominell .db ⟨⟨2026,1,16⟩,⟨2025,12,1⟩,true,true⟩ = some ⟨2026,2,15⟩ := by decide

example : effektiv beispielKalender .db (maerz 15) = some ⟨2026,3,16⟩ ∧
    effektiv beispielKalender .komm (maerz 16) = some ⟨2026,4,15⟩ ∧
    effektiv beispielKalender .db vorjahr = some ⟨2026,2,16⟩ := by decide +kernel
end AustrianLawLean.BAO.Lohntermine




/- RIS 10004841 §§ 9,11 und 10003940 § 204 Abs. 1–2, Stand 20.12.2026.
   Unternehmensmonat 2026, eine Gemeinde. Grundmodell mit Abrundung bleibt bestehen. -/
namespace AustrianLawLean.KommStG.Kommunalsteuer
open AustrianLawLean.Energieabgaben.Gemeinsam (inCentGerundet)

/-- Modellabweichung — KommStG § 9 und BAO § 204. Bei 109.517 Cent ergibt die gerundete
    Selbstberechnung einen Cent, die bestehende Abrundung null. Der Satz hoechstensEinCent
    begrenzt die Differenz.
    @key 10004841/p9/t1/satz1, 10004841/p9/t1/satz2 -/
def steuerSelbstberechnung2026 (basisCent : Nat) : Nat :=
  let g := if basisCent ≤ 146000 then basisCent - 109500 else basisCent
  inCentGerundet (g * 30)

theorem hoechstensEinCent (b : Nat) :
    steuer b ≤ steuerSelbstberechnung2026 b ∧ steuerSelbstberechnung2026 b ≤ steuer b + 1 := by
  unfold steuerSelbstberechnung2026 steuer inCentGerundet
  split <;> simp only <;> omega

theorem nullgrenze2026 (b : Nat) : steuerSelbstberechnung2026 b = 0 ↔ b ≤ 109516 := by
  unfold steuerSelbstberechnung2026 inCentGerundet
  split <;> simp only <;> omega

example : steuerSelbstberechnung2026 109517 = 1 ∧
    steuerSelbstberechnung2026 146000 = 1095 ∧ steuerSelbstberechnung2026 146001 = 4380 ∧
    steuerSelbstberechnung2026 146050 * 2 > steuerSelbstberechnung2026 292100 := by decide
end AustrianLawLean.KommStG.Kommunalsteuer

/- FLAG § 41, § 55 Abs. 59 und Abs. 72 Z 1–2 (BGBl. I 62/2026),
   BAO § 204 Abs. 1–2. RIS 10008220, 10003940. Stand 20.12.2026.
   Ein Dienstgeber, ein Monat ab 2025, andere Befreiungen bereits ausgesondert.
   Bezugsmonat vorab nach § 43 bestimmen, insbesondere beim Wechsel 2027/28. -/
namespace AustrianLawLean.FLAG.Dienstgeberbeitrag
open AustrianLawLean.Energieabgaben.Gemeinsam (inCentGerundet)

structure Kalendermonat where
  jahr : Nat
  monat : Nat
  deriving DecidableEq, Repr

def Kalendermonat.gueltig (m : Kalendermonat) : Bool :=
  0 < m.jahr && 1 ≤ m.monat && m.monat ≤ 12

private def index (m : Kalendermonat) := m.jahr * 12 + m.monat

structure Bezug where
  lohnCent : Nat
  monat60 : Kalendermonat
  deriving DecidableEq, Repr

/-- Annahme — FLAG §§ 41 und 43. Den Bezugsmonat vor dem Tarifwechsel 2027/28 zuerst zuordnen. Über
    die Meldung der einzelnen Lohnbestandteile entscheidet diese Funktion nicht. -/
def beitragMonat (zeit : Kalendermonat) (posten : List Bezug) : Option Nat :=
  if zeit.jahr < 2025 || !zeit.gueltig then none
  else if !(posten.all (fun p => p.monat60.gueltig)) then none
  else if 2028 ≤ zeit.jahr then
    some (inCentGerundet (grundlage (posten.map Bezug.lohnCent).sum * satz zeit.jahr))
  else
    let aktiv := posten.filter fun p => !befreitAlter (index p.monat60) (index zeit)
    some (inCentGerundet (grundlage (aktiv.map Bezug.lohnCent).sum * satz zeit.jahr))

theorem ab2028 (m : Kalendermonat) (ps : List Bezug) (h : 2028 ≤ m.jahr) (g : m.gueltig = true)
    (gp : ps.all (fun p => p.monat60.gueltig) = true) :
    beitragMonat m ps = some (inCentGerundet (grundlage (ps.map Bezug.lohnCent).sum * 27)) := by
  simp [beitragMonat, satz, h, g, gp, show ¬ m.jahr < 2025 by omega]

example : beitragMonat ⟨2024,12⟩ [] = none ∧
    beitragMonat ⟨2027,12⟩ [⟨200000,⟨2026,13⟩⟩] = none ∧
    beitragMonat ⟨2028,1⟩ [⟨200000,⟨2026,13⟩⟩] = none := by decide

example : beitragMonat ⟨2026,1⟩ [⟨120000,⟨2030,1⟩⟩,⟨120000,⟨2030,1⟩⟩] = some 8880 ∧
    beitragMonat ⟨2026,1⟩ [⟨120000,⟨2030,1⟩⟩,⟨200000,⟨2025,1⟩⟩] = some 389 ∧
    beitragMonat ⟨2028,1⟩ [⟨120000,⟨2030,1⟩⟩,⟨200000,⟨2025,1⟩⟩] = some 8640 ∧
    beitragMonat ⟨2026,12⟩ [⟨200000,⟨2026,12⟩⟩] = some 7400 ∧
    beitragMonat ⟨2027,1⟩ [⟨200000,⟨2026,12⟩⟩] = some 0 ∧
    beitragMonat ⟨2026,0⟩ [] = none ∧ beitragMonat ⟨2026,13⟩ [] = none := by decide
end AustrianLawLean.FLAG.Dienstgeberbeitrag

namespace AustrianLawLean.BAO.Abgabentermine
open AustrianLawLean AustrianLawLean.Grundlagen
/- KommStG §§ 9,10 Abs. 2. Zwei Gemeinden bei Wanderunternehmen,
   keine abweichende Einigung. Erst Unternehmensfreibetrag, dann anteilige
   Bemessungsgrundlage. Kein erneuter Freibetrag durch Aufruf von
   steuerSelbstberechnung2026 auf Teilbeträge. Exakte Bruchteile vor Rundung, keine Bescheidlogik. -/
structure Zerlegung where
  erste : Nat
  zweite : Nat
  nenner : Nat
  deriving DecidableEq, Repr

/-- Annahme — KommStG § 10 Abs. 2. Zwei Gemeinden bei einem Wanderunternehmen. Die aufgeteilte
    Grundlage enthält bereits den Freibetrag. Ein erneuter Aufruf der Selbstberechnung je Anteil
    würde ihn doppelt abziehen. -/
def nachDauer (cent a b : Nat) : Option Zerlegung :=
  let basis := if cent ≤ 146000 then cent-109500 else cent
  if a = 0 ∨ b = 0 then none else some ⟨basis*a,basis*b,a+b⟩

theorem erhaltung (x a b : Nat) : x*a + x*b = x*(a+b) := (Nat.mul_add x a b).symm
example : nachDauer 146000 1 1 = some ⟨36500,36500,2⟩ ∧
  nachDauer 146001 1 2 = some ⟨146001,292002,3⟩ ∧
  KommStG.Kommunalsteuer.steuerSelbstberechnung2026 146000 = 1095 := by decide
end AustrianLawLean.BAO.Abgabentermine
