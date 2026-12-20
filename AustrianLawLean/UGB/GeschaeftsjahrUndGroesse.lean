import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UGB.Rechnungslegung

/-! # Geschäftsjahr und Größenklassen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UGB § 193 (NOR40069930).

§ 193 Abs 3 (Auszug): „Die Dauer des Geschäftsjahrs darf zwölf Monate nicht überschreiten.“

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* UGB § 221 (NOR40275559)
* UGB-Schwellenwerte-Verordnung § 1 (NOR40266328)
* UGB-Schwellenwerte-Verordnung § 3 (NOR40266330)

## Rechtsprechung

Für den 29. Februar fehlt ein direkt einschlägiger Beleg. Eine Analogie zu § 902 Abs. 2 ABGB wird nicht vorausgesetzt.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10001702/p193/abs1: Das Zeitintervall ermittelt weder Aufstellungspflicht noch Abschlussbestandteile.
@nicht-modelliert 10001702/p193/abs2: Das Zeitintervall ermittelt weder Aufstellungspflicht noch Abschlussbestandteile.
@nicht-modelliert 10001702/p193/abs4: Das Zeitintervall ermittelt weder Aufstellungspflicht noch Abschlussbestandteile.

## Befunde

* **Modellgrenze** (`folgejahr`) — UGB § 221 Abs. 1a und 4. Ein Wechsel des Investment- oder Beteiligungsstatus liefert kein Ergebnis. Zwei reguläre Jahre sind vorab zu bestätigen. Die Dauerprüfung ist nicht automatisch vorgeschaltet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Wortlautfrage** (`zeitraum`) — UGB § 193 Abs. 3. Zählt der 28. Februar 2029 bei Beginn am 29. Februar 2028 noch zum ersten Geschäftsjahr? Das Grundmodul meldet eine Überschreitung. Hier bleibt genau dieser Grenztag offen.

## Nicht modelliert

* Neugründungen, Umgründungen, konsolidierte Daten der Mutter-AG und eine automatische Verbindung von Rumpfjahr und Größenprüfung.
-/
-- Modultabelle: Geschäftsjahr und Größenklassen | `zeitraum`, `umgekehrt`, `vergleich`

/- UGB § 193 Abs. 3, RIS 10001702. Nur Dauerprüfung. Anwendbarkeit gemäß
   §§ 189 ff. bzw. § 251 ist vorgelagert. Gregorianischer Kalender,
   keine Aussage über das Inkrafttreten in historischen Zeiträumen. -/
namespace AustrianLawLean.UGB.Jahresabschluss
open AustrianLawLean.Grundlagen

inductive Dauer where
  | ungueltig | eingehalten | zuLang | grenzfall
  deriving DecidableEq, Repr

/-- Inklusives Ende vor dem ersten Jahrestag. Keine Tageszählung ab 2000.
    Beim 29. Februar nur den strittigen 28. Februar des Folgejahrs offenlassen.

    Wortlautfrage — UGB § 193 Abs. 3. Zählt der 28. Februar 2029 bei Beginn am 29. Februar 2028 noch
    zum ersten Geschäftsjahr? Das Grundmodul meldet eine Überschreitung. Hier bleibt genau
    dieser Grenztag offen.
    @key 10001702/p193/abs3 -/
def zeitraum (beginn ende : Datum) : Dauer :=
  if !(beginn.gueltig && ende.gueltig && beginn.le ende) then .ungueltig
  else if beginn.monat = 2 ∧ beginn.tag = 29 ∧ ende.jahr = beginn.jahr + 1 ∧
      ende.monat = 2 ∧ ende.tag = 28 then .grenzfall
  else if ende.lt (beginn.plusJahre 1) then .eingehalten else .zuLang

theorem umgekehrt (a b : Datum) (h : a.le b = false) :
    zeitraum a b = .ungueltig := by simp [zeitraum, h]

example : zeitraum ⟨1990,1,1⟩ ⟨1999,12,31⟩ = .zuLang ∧
    zeitraum ⟨1999,7,1⟩ ⟨1999,12,31⟩ = .eingehalten ∧
    zeitraum ⟨2026,7,1⟩ ⟨2027,6,30⟩ = .eingehalten ∧
    zeitraum ⟨2026,7,1⟩ ⟨2027,7,1⟩ = .zuLang ∧
    zeitraum ⟨2026,7,1⟩ ⟨2026,6,30⟩ = .ungueltig ∧
    zeitraum ⟨2028,2,29⟩ ⟨2029,2,27⟩ = .eingehalten ∧
    zeitraum ⟨2028,2,29⟩ ⟨2029,2,28⟩ = .grenzfall ∧
    zeitraum ⟨2028,2,29⟩ ⟨2029,3,1⟩ = .zuLang := by decide
end AustrianLawLean.UGB.Jahresabschluss

namespace AustrianLawLean.Groessenvergleich

open AustrianLawLean.UGB.Rechnungslegung
/- UGB 10001702 § 221 Abs. 1–4 und 6, VO 20012736 §§ 1,3.
   Zwei reguläre Beobachtungsjahre vor Zieljahr ab 2024. Monatsletzte
   vollständig und geordnet vorgegeben. Aufrundung ausschließlich als
   Vergleichsschlüssel für strikte ganzzahlige Grenzen. -/
structure Beobachtung where
  bilanzCent : Nat
  umsatzCent : Nat
  monatsletzte : List Nat
  investment : Bool -- Investmentunternehmen oder Beteiligungsgesellschaft (§ 221 Abs. 1a)
  oeffentlich : Bool

def vergleich (x : Beobachtung) : Option Klasse :=
  if x.monatsletzte.length ≠ 12 then none else
    some (klasse ⟨(x.bilanzCent+99)/100,(x.umsatzCent+99)/100,
      (x.monatsletzte.sum+11)/12,x.investment,x.oeffentlich⟩)

/-- Beginn des Zielgeschäftsjahrs. Keine Neugründung, Umgründung oder Aufgabe
    eines Teilbetriebs. Wechsel aus öffentlichem Interesse gesondert klären.
    Mutter-AG nach Abs. 4a benötigt konsolidierte Daten.
    Statuswechsel nach Abs. 1a bleiben offen. Bei unverändertem Ausschluss
    darf auch eine fortgeschriebene Altklasse nicht kleinst sein.

    Modellgrenze — UGB § 221 Abs. 1a und 4. Ein Wechsel des Investment- oder Beteiligungsstatus
    liefert kein Ergebnis. Zwei reguläre Jahre sind vorab zu bestätigen. Die Dauerprüfung ist
    nicht automatisch vorgeschaltet. -/
def folgejahr (ziel : AustrianLawLean.Grundlagen.Datum) (pieJetzt mutterAG investmentJetzt : Bool) (alt : Klasse) (a b : Beobachtung) : Option Klasse := do
  if !ziel.gueltig || ziel.jahr < 2024 then none
  else if pieJetzt then some .gross
  else if mutterAG || a.oeffentlich || b.oeffentlich ||
      a.investment != b.investment || b.investment != investmentJetzt then none else
    let k := wirksam alt (← vergleich a) (← vergleich b)
    if investmentJetzt ∧ k = .kleinst then none else some k

theorem groessenMonatsgrenze (s g : Nat) : g < (s+11)/12 ↔ g*12 < s := by omega
private def test (x : Nat) : Beobachtung := ⟨45000001,90000000,x :: List.replicate 11 10,false,false⟩
example : folgejahr ⟨2023,7,1⟩ false false false .klein (test 10) (test 10) = none ∧
  folgejahr ⟨2024,1,1⟩ true false false .klein (test 10) (test 10) = some .gross ∧
  folgejahr ⟨2024,1,1⟩ false true false .klein (test 10) (test 10) = none := by decide
example : vergleich (test 10) = some .kleinst ∧ vergleich (test 11) = some .klein ∧
  folgejahr ⟨2024,1,1⟩ false false false .kleinst (test 11) (test 11) = some .klein ∧
  folgejahr ⟨2024,1,1⟩ false false false .kleinst (test 10) (test 11) = some .kleinst := by decide
private def mikro (inv : Bool) : Beobachtung :=
  ⟨10000000,10000000,List.replicate 12 5,inv,false⟩
example : folgejahr ⟨2024,1,1⟩ false false true .kleinst (mikro false) (mikro true) = none ∧
  folgejahr ⟨2024,1,1⟩ false false true .kleinst (mikro false) (mikro false) = none ∧
  folgejahr ⟨2024,1,1⟩ false false true .klein (mikro true) (mikro true) = some .klein ∧
  folgejahr ⟨2024,1,1⟩ false false false .kleinst (mikro false) (mikro false) = some .kleinst := by decide
end AustrianLawLean.Groessenvergleich
