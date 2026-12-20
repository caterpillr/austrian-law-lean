import AustrianLawLean.UStG.Steuersatz
import AustrianLawLean.Grundlagen.Datum

/-!
# Steuergruppen und Fremdwährungsbelege
UStG § 11 Abs 1 Z 3 lit f und Abs 5, § 20 Abs 6.
Nettopositionen in Cent, Steuersatz je Position bereits materiell bestimmt.
Vergleich von Abrundung und kaufmännischer Rundung je Position oder Gruppe.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 § 11 (NOR40273699).

§ 11 Abs 1 Z 3 lit f Satz 2 (Auszug): „Wird die Rechnung in einer anderen Währung als Euro ausgestellt, ist der Steuerbetrag nach Anwendung einer“

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* UStG 1994 § 20 (NOR40218715)

* UStG 1994 § 19 (NOR40273700)
## Rechtsprechung
EuGH C-484/06 Koninklijke Ahold und C-302/07 Wetherspoon entscheiden keine konkrete österreichische Rundungsmethode. Die Varianten erlauben einen Vergleich ohne Wahl eines verbindlichen Verfahrens.

## Nicht modelliert
Prüfung der Darstellung und Umrechnung. Steuerbarkeit, Satzwahl und andere Rechnungsmerkmale werden vorausgesetzt.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004873/p11/abs1/z1-2, 10004873/p11/abs1/z2a, 10004873/p11/abs1/z3/satz1, 10004873/p11/abs1/z3/lita, 10004873/p11/abs1/z3/litb, 10004873/p11/abs1/z3/litc: Prüfung der Darstellung und Umrechnung. Steuerbarkeit, Satzwahl und andere Rechnungsmerkmale werden vorausgesetzt.
@nicht-modelliert 10004873/p11/abs1/z3/litd, 10004873/p11/abs1/z3/lite, 10004873/p11/abs1/z3/litf/satz1, 10004873/p11/abs1/z3/litf/satz4, 10004873/p11/abs1/z3/litg, 10004873/p11/abs1/z3/lith: Prüfung der Darstellung und Umrechnung. Steuerbarkeit, Satzwahl und andere Rechnungsmerkmale werden vorausgesetzt.
@nicht-modelliert 10004873/p11/abs1/z3/liti, 10004873/p11/abs1/z4, 10004873/p11/abs1a, 10004873/p11/abs2-4, 10004873/p11/abs6-15, 10004873/p20/abs1-3: Prüfung der Darstellung und Umrechnung. Steuerbarkeit, Satzwahl und andere Rechnungsmerkmale werden vorausgesetzt.
@nicht-modelliert 10004873/p20/abs7: Prüfung der Darstellung und Umrechnung. Steuerbarkeit, Satzwahl und andere Rechnungsmerkmale werden vorausgesetzt.
## Befunde
Rundung je Position und je Gruppe sind getrennte Modellannahmen. Bei Teilanzahlungen ist jeder zeitlich getrennte Teilbetrag mit eigenem Datum zu prüfen. Beim festen Ausweis ist die Centregel ausdrücklich vorzugeben. Externe Kurse werden nicht aus dem Gesetz abgeleitet. Bezug zu #1183. Art 91 MwStSystRL gibt den Bezug zum Steueranspruch vor. Die Rundungsvarianten bleiben ausdrücklich Modellannahmen. Bei Yen eine Untereinheit je Haupteinheit angeben, bei Eurocent hundert.
-/
-- Modultabelle: Gemischte Sätze und Fremdwährungsbelege | `maschine_braucht_positionen`, `tageskurs_ohne_nachweis`
namespace AustrianLawLean.UStG.Rechnungsbetraege
open AustrianLawLean.Grundlagen
open AustrianLawLean.UStG.Steuersatz (Satz steuer)

abbrev Posten := Satz × Nat

/-- Kompatibilität mit #1183 ohne Abhängigkeit vom offenen PR. -/
def gerundet (s : Satz) (x : Nat) := (x * s.promille + 500) / 1000

def gruppe (ps : List Posten) (s : Satz) (einzeln : Bool := true) (kaufmaennisch : Bool := false) : Nat × Nat :=
  let rechnen := if kaufmaennisch then gerundet s else steuer s
  let werte := (ps.filter (fun p => decide (p.1 = s))).map Prod.snd
  (werte.sum, if einzeln then (werte.map rechnen).sum else rechnen werte.sum)

inductive Ausweis where
  | getrennt (werte : Satz → Nat × Nat)
  | gesamt (maschine jePosten entgelteGetrennt : Bool) (steuerCent : Nat)

/-- Der Maschinenausweis bei mehreren Sätzen setzt hier zusätzlich getrennte Entgelte voraus.
    @key 10004873/p11/abs5
    -/
def passend (ps : List Posten) (a : Ausweis) (einzeln : Bool := true) (kaufmaennisch : Bool := false) : Bool :=
  !ps.isEmpty && match a with
  | .getrennt f => [Satz.normal,.zehn,.dreizehn,.viereinhalbNeun,.jungholzMittelberg].all
      fun s => decide (f s = gruppe ps s einzeln kaufmaennisch)
  | .gesamt m j e t =>
    let saetze := (ps.map Prod.fst).eraseDups
    (decide (saetze.length = 1) || (m && j && e)) &&
      decide (t = (saetze.map fun s => (gruppe ps s einzeln kaufmaennisch).2).sum)

example : passend [(.normal,10003)] (.gesamt false false false 2001) true true = true ∧
    passend [(.normal,10003)] (.gesamt false false false 2000) true false = true := by decide

theorem maschine_braucht_positionen (ps : List Posten) (t : Nat)
    (h : (ps.map Prod.fst).eraseDups.length ≠ 1) :
    passend ps (.gesamt true false true t) = false := by simp [passend, h]

inductive Kurs where
  | bmfMonat | letzterEZB | tag (bankOderKurszettel : Bool)
  deriving DecidableEq, Repr

/-- Referenzdatum nach dem jeweiligen Besteuerungstatbestand.
    @key 10004873/p20/abs6/satz1
    -/
def bezug (leistung : Datum) (eingang : Option Datum) (ist : Bool) (rcNachLitB : Bool := false) : Option Datum := do
  let ist := ist && !rcNachLitB
  guard leistung.gueltig
  match eingang with
  | none => if ist then none else some leistung
  | some p => if !p.gueltig then none else some (if ist || p.lt leistung then p else leistung)

/-- Extern geprüfter Kurs in Eurocent pro Fremdwährungsuntereinheit.
    Exakter Bruch ohne Rundungsannahme.
    @key 10004873/p20/abs6/satz2, 10004873/p20/abs6/satz3
    -/
def euro (k : Kurs) (betrag zaehler nenner : Nat) : Option (Nat × Nat) :=
  if k = .tag false ∨ zaehler = 0 ∨ nenner = 0 then none else some (betrag * zaehler, nenner)

/-- Umrechnung der kleinsten Währungseinheit in Eurocent. Kurs in
    Haupteinheiten je Euro, z.B. 160 JPY pro Euro, eine Einheit je Yen. -/
def euroCent (k : Kurs) (betrag einheitenJeHaupt kursZ kursN : Nat) : Option (Nat × Nat) := do
  guard (einheitenJeHaupt > 0)
  euro k (betrag * 100) kursN (kursZ * einheitenJeHaupt)

example : euroCent .bmfMonat 16000 1 160 1 = some (1600000,160) := by decide

inductive Centregel where
  | abschneiden | kaufmaennisch
  deriving Repr, DecidableEq

/-- Fester Ausweis nach vorgegebener Rundungsmethode. Bei offenem Kurs bleibt die Methode nachzuweisen.
    @key 10004873/p11/abs1/z3/litf/satz2, 10004873/p11/abs1/z3/litf/satz3
    -/
def waehrungsausweis (regel : Centregel) (fest : Bool) (ausweis : Option Nat) (methodeErkennbar : Bool)
    (k : Kurs) (betrag fremdeJeEuroZ fremdeJeEuroN : Nat) (einheitenJeHaupt : Nat := 100) : Option (Nat × Nat) := do
  let wert ← if einheitenJeHaupt == 100 then euro k betrag fremdeJeEuroN fremdeJeEuroZ
    else euroCent k betrag einheitenJeHaupt fremdeJeEuroZ fremdeJeEuroN
  if fest then
    let a ← ausweis
    let erwartet := match regel with
      | .abschneiden => wert.1 / wert.2
      | .kaufmaennisch => (2 * wert.1 + wert.2) / (2 * wert.2)
    guard (a = erwartet)
    return (a,1)
  guard methodeErkennbar
  return wert

/-- Prüfung bei Ausstellung vor Kursfeststellung, getrennt von der späteren
    Umrechnung. Die Centregel beim festen Ausweis ist eine Rechenannahme. -/
def vorKurs (methodeErkennbar : Bool) (k : Kurs) : Bool :=
  methodeErkennbar && k != .tag false

example : vorKurs true .bmfMonat = true ∧
    waehrungsausweis .abschneiden true (some 50) false .bmfMonat 101 2 1 = some (50,1) ∧
    waehrungsausweis .kaufmaennisch true (some 50) false .bmfMonat 101 2 1 = none ∧
    waehrungsausweis .kaufmaennisch true (some 51) false .bmfMonat 101 2 1 = some (51,1) ∧
    bezug ⟨2026,1,15⟩ (some ⟨2026,2,10⟩) true true = some ⟨2026,1,15⟩ := by decide
example : waehrungsausweis .kaufmaennisch true (some 10000) false .bmfMonat 16000 160 1 1 = some (10000,1) ∧
    waehrungsausweis .kaufmaennisch true (some 100) false .letzterEZB 120 120 100 = some (100,1) ∧
    passend [(.normal,4),(.normal,4),(.normal,4)] (.gesamt false false false 2) false = true := by decide

theorem tageskurs_ohne_nachweis (n a b : Nat) : euro (.tag false) n a b = none := by simp [euro]
private def muster : List Posten := [(.normal,10000),(.zehn,10000)]
example : passend muster (.gesamt true true true 3000) = true ∧
    passend muster (.getrennt (fun _ => (10000,1500))) = false ∧
    passend muster (.getrennt (fun s => gruppe muster s)) = true ∧
    euro (.tag true) 101 92 100 = some (9292,100) ∧ euro .bmfMonat 42 1 0 = none ∧
    bezug ⟨2026,1,1⟩ (some ⟨2026,2,1⟩) false = some ⟨2026,1,1⟩ := by decide
end AustrianLawLean.UStG.Rechnungsbetraege
