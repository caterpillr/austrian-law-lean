import AustrianLawLean.UStG.Steuersatz
import AustrianLawLean.UStG.Veranlagung

/-!
# Anzahlungen vor Leistung und Endrechnung
UStG § 11 Abs 1 Z 4, § 12 Abs 1 Z 1 lit b und § 19 Abs 2 Z 1 lit a.
Ein Auftrag und Steuersatz, vollständige Zahlung jeder ausgewiesenen Tranche.
Centbeträge der richtigen Rechnungen, alle sonstigen Voraussetzungen geprüft.
Keine Teil-Leistungen, Rückabwicklung oder taggleiche Abfolge ohne Uhrzeit.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 § 11 (NOR40273699).

§ 11 Abs 1 Z 4 Satz 2 (Auszug): „Wird eine Endrechnung erteilt, so sind in ihr die vor Ausführung der Lieferung oder sonstigen Leistung“

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* UStG 1994 § 12 (NOR40263528)
* UStG 1994 § 19 (NOR40273700)

## Rechtsprechung
EuGH C-419/02 BUPA betrifft unbestimmte künftige Lieferungen. Eine hinreichend bestimmte Leistung wird hier vorausgesetzt. Terra Baubedarf (C-152/02) ist nur ein Vergleich zum Rechnungsbesitz.

## Nicht modelliert
Nur Zahlung vor Leistung und Absetzung in der Endrechnung. Rechnungseigenschaft und allgemeines Abzugsrecht sind Voraussetzungen.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004873/p11/abs1/z1-2, 10004873/p11/abs1/z2a, 10004873/p11/abs1/z3, 10004873/p11/abs1/z4/satz1, 10004873/p11/abs1a, 10004873/p11/abs2-15: Nur Zahlung vor Leistung und Absetzung in der Endrechnung. Rechnungseigenschaft und allgemeines Abzugsrecht sind Voraussetzungen.
@nicht-modelliert 10004873/p12/abs1/satz1, 10004873/p12/abs1/z1/lita, 10004873/p12/abs1/z2-3, 10004873/p12/abs1/s1, 10004873/p12/abs1/strich1-4, 10004873/p12/abs1/s2: Nur Zahlung vor Leistung und Absetzung in der Endrechnung. Rechnungseigenschaft und allgemeines Abzugsrecht sind Voraussetzungen.
@nicht-modelliert 10004873/p12/abs2-15: Nur Zahlung vor Leistung und Absetzung in der Endrechnung. Rechnungseigenschaft und allgemeines Abzugsrecht sind Voraussetzungen.
## Befunde
Die Belegidentität muss verlässlich sein. Mehrere Sätze, Rückzahlungen und nicht auflösbare taggleiche Abfolgen bleiben gesonderte Fälle. Ergänzt den Ratenfall nach Leistung aus #1182. Die erstmalige Ausübung setzt Rechnungsbesitz voraus. EuGH C-152/02 Terra Baubedarf betrifft keine rückwirkende Berichtigung. Liegt das Quartalsende nach dem Leistungsmonat, bleibt das Verhältnis zu Satz 1 offen. Bei nicht stornierten Teilrechnungen ist § 11 Abs 12 separat zu prüfen. Unterschiedliche Centreste bei vollständig abgesetztem Netto bleiben offen.
-/
-- Modultabelle: Anzahlungen und Endrechnungen | `anzahlung_steuer_erhalten`
namespace AustrianLawLean.UStG.Anzahlungsabgleich
open AustrianLawLean.Grundlagen

structure Tranche where
  id : Nat
  netto : Nat
  steuer : Nat
  ausstellung : Datum
  eingang : Datum
  zahlung : Option Datum
  deriving Repr, DecidableEq

/-- Nur vor Leistung bezahlte und belegte Beträge. Bei späterem Rechnungseingang
    bleibt die allgemeine Prüfung nach Leistung erforderlich.
    @key 10004873/p12/abs1/z1/litb
    -/
def abzugsbeginn (leistung : Datum) (t : Tranche) : Option Datum := do
  let p ← t.zahlung
  guard (t.ausstellung.gueltig && t.ausstellung.le t.eingang && leistung.gueltig && p.gueltig && t.eingang.gueltig && p.lt leistung &&
    t.eingang.lt leistung && decide (0 < t.netto ∧ 0 < t.steuer))
  return if p.le t.eingang then t.eingang else p

/-- Ausstellerseite. Alle angeführten Teilrechnungen sind spätestens zur Endabrechnung ausgestellt. Satz und Steuer extern geprüft.
    Unbezahlte Teilrechnungen werden nicht abgesetzt. Keine Überzahlung.
    @key 10004873/p11/abs1/z4/satz2
    -/
def rest (leistung : Datum) (netto steuer : Nat) (ts : List Tranche) : Option (Nat × Nat) := do
  guard (leistung.gueltig && decide (ts.map Tranche.id).Nodup)
  guard (ts.all fun t => t.ausstellung.gueltig && t.eingang.gueltig && t.ausstellung.le t.eingang && decide (0 < t.netto ∧ 0 < t.steuer) &&
    match t.zahlung with | none => true | some p => p.gueltig && p != leistung)
  let bezahlt := ts.filter fun t => t.zahlung.any (fun p => p.lt leistung)
  let n := (bezahlt.map Tranche.netto).sum
  let s := (bezahlt.map Tranche.steuer).sum
  guard (n ≤ netto ∧ s ≤ steuer ∧ (n = netto → s = steuer))
  return (netto - n, steuer - s)

theorem anzahlung_steuer_erhalten (d : Datum) (n s : Nat) (ts : List Tranche) (x y : Nat)
    (h : rest d n s ts = some (x,y)) :
    y + ((ts.filter fun t => t.zahlung.any (fun p => p.lt d)).map Tranche.steuer).sum = s := by
  simp [rest, guard] at h
  split at h <;> simp_all <;> try contradiction
  split at h <;> simp_all <;> try contradiction
  split at h <;> simp_all <;> try contradiction
  omega

/-- § 19 Abs 2 Z 1 lit a für Sollbesteuerung, tatsächliche Vereinnahmung
    unabhängig vom Zugang einer Rechnung. Nur die Vorauszahlung nach Satz 2.
    @key 10004873/p19/abs2/z1/lita/satz2
    -/
def steuerschuld (z : Veranlagung.Zeitraum) (leistung geld : Datum) : Option Datum := do
  guard (leistung.gueltig && geld.gueltig && geld.lt leistung)
  let m := match z with | .monat => geld.monat | .quartal => (geld.monat+2)/3*3
  -- Kein Vorrang des späteren Quartalsendes vor einem früheren Leistungsmonat.
  guard (geld.jahr < leistung.jahr ∨ m ≤ leistung.monat)
  return ⟨geld.jahr,m,Datum.tageImMonat geld.jahr m⟩

/-- Einheitliche Rundungsmethode für alle Tranchen und die Gesamtrechnung. -/
def steuerbetrag (satz : Steuersatz.Satz) (n : Nat) (kaufmaennisch : Bool) :=
  if kaufmaennisch then (n * satz.promille + 500) / 1000 else Steuersatz.steuer satz n

def gepruefterRest (satz : Steuersatz.Satz) (d : Datum) (netto : Nat) (ts : List Tranche) (kaufmaennisch : Bool := false) :=
  if ts.all (fun t => t.steuer == steuerbetrag satz t.netto kaufmaennisch) then
    rest d netto (steuerbetrag satz netto kaufmaennisch) ts
  else none

def gepruefterBeginn (satz : Steuersatz.Satz) (d : Datum) (t : Tranche) (kaufmaennisch : Bool := false) : Option Datum := do
  guard (t.steuer == steuerbetrag satz t.netto kaufmaennisch)
  abzugsbeginn d t

private def rate : Tranche := ⟨1,300000,60000,⟨2026,2,28⟩,⟨2026,3,1⟩,some ⟨2026,4,1⟩⟩
example : gepruefterBeginn .normal ⟨2026,5,1⟩ {rate with steuer := 1} = none ∧
    gepruefterRest .normal ⟨2026,5,1⟩ 1000000 [{rate with ausstellung := ⟨2026,5,2⟩, eingang := ⟨2026,5,3⟩}] = some (700000,140000) := by decide

example : abzugsbeginn ⟨2026,5,1⟩ rate = some ⟨2026,4,1⟩ ∧
    rest ⟨2026,5,1⟩ 1000000 200000 [rate] = some (700000,140000) ∧
    rest ⟨2026,5,1⟩ 1000000 200000 [rate,rate] = none ∧
    rest ⟨2026,5,1⟩ 1000000 200000 [rate,{rate with id := 2}] = some (400000,80000) ∧
    rest ⟨2026,5,1⟩ 1000000 200000 [{rate with zahlung := none}] = some (1000000,200000) := by decide
example : steuerschuld .quartal ⟨2026,5,1⟩ ⟨2026,4,1⟩ = none ∧
    steuerschuld .quartal ⟨2026,7,1⟩ ⟨2026,4,1⟩ = some ⟨2026,6,30⟩ ∧
    gepruefterBeginn .normal ⟨2026,5,1⟩ {rate with netto := 10003, steuer := 2001} true = some ⟨2026,4,1⟩ ∧
    rest ⟨2026,5,1⟩ 300000 60001 [rate] = none ∧
    rest ⟨2026,5,1⟩ 300000 60000 [{rate with eingang := ⟨2026,2,31⟩}] = none ∧
    gepruefterRest .normal ⟨2026,5,1⟩ 1000000 [{rate with eingang := ⟨2026,6,1⟩}] =
      some (700000,140000) ∧
    gepruefterRest .zehn ⟨2026,5,1⟩ 1000000 [rate] = none := by decide
end AustrianLawLean.UStG.Anzahlungsabgleich
