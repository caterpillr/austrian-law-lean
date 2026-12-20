import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.BierStG.Steuer
import AustrianLawLean.DigiStG.Steuer
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.VersStG.Steuerschuld

/-! # Bier-, Versicherungs-, Werbe- und Digitalsteuer

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, WerbeAbgG 2000 § 4 (NOR40218376).

§ 4 Abs 1 (Auszug): „Der Abgabenschuldner hat die Abgabe selbst zu berechnen und bis zum 15. des zweitfolgenden Monats nach Entstehen des Abgabenanspruches zu entrichten, sobald die Summe der abgabepflichtigen Entgelte im Veranlagungszeitraum 10 000 Euro erreicht.“

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* BierStG 2022 § 3 (NOR40240562)
* VersStG 1953 § 7 (NOR40254578)
* VersStG 1953 § 8 (NOR40218888)
* VersStG 1953 § 9 (NOR40007753)
* VersStG 1953 § 12 (NOR40280865)
* DiStG 2020 § 2 (NOR40218641)
* DiStG 2020 § 3 (NOR40218642)
* DiStG 2020 § 5 (NOR40224234)
* BAO § 204 (NOR40246305)
* BAO § 210 (NOR40013957)

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Stellen außerhalb der Kernregel

@nicht-modelliert 20000689/p4/abs2: Nur laufende Zahlung. Bescheid, Veranlagung und Erklärung sind eigene Verfahren.
@nicht-modelliert 20000689/p4/abs3/satz1: Nur laufende Zahlung. Bescheid, Veranlagung und Erklärung sind eigene Verfahren.
@nicht-modelliert 20000689/p4/abs3/satz2: Nur laufende Zahlung. Bescheid, Veranlagung und Erklärung sind eigene Verfahren.
@nicht-modelliert 20000689/p4/abs3/satz3: Nur laufende Zahlung. Bescheid, Veranlagung und Erklärung sind eigene Verfahren.
@nicht-modelliert 20000689/p4/abs4/satz1: Nur laufende Zahlung. Bescheid, Veranlagung und Erklärung sind eigene Verfahren.
@nicht-modelliert 20000689/p4/abs4/satz2: Nur laufende Zahlung. Bescheid, Veranlagung und Erklärung sind eigene Verfahren.
@nicht-modelliert 20000689/p4/abs5: Nur laufende Zahlung. Bescheid, Veranlagung und Erklärung sind eigene Verfahren.

## Befunde

* **Modellabweichung** (`voraus`) — VersStG § 8 Abs. 1a und BAO § 204. Bei 1.206 Cent Jahressumme liefert die Rundung 101 Cent, die ganzzahlige Division in sondervorauszahlung 100 Cent. Negative Gesamtsummen bleiben gesondert zu prüfen.
* **Lesart** (`externe`) — DiStG § 2. Die Funktion verwendet onlinewerbeleister. Die alternative Bruttobetrachtung onlinewerbeleisterBrutto kann zu einer anderen Anbieterauswahl führen. Vor Anwendung ist die Bezugsgröße zu klären.
* **Annahme** (`zahlung`) — Für den Zahlungstermin wird die Verschiebung nach dem dynamischen Kalender berechnet. Der Grundtatbestand ist vorab zu prüfen.

## Nicht modelliert

* Bestellung eines Fiskalvertreters, automatische Einordnung von Kampagnen und Entscheidung über negative Jahressummen.
-/
-- Modultabelle: Bier-, Versicherungs-, Werbe- und Digitalsteuer | `differenz`, `antragsende`, `ohneEntrichtungsnachweis`

/-- BAO §§ 108 und 210. Die Anwendbarkeit der Verschiebung ist vorab zu prüfen.
    Dieselben freien Tage wie bei § 33 Abs. 2 AVG, dynamischer ARG-Kalender. -/
private def fristAT (d : AustrianLawLean.Grundlagen.Datum) :=
  if d.gueltig && d.jahr ≥ 2000 then some (AustrianLawLean.Grundlagen.Fristende.fristendeAvg33 d)
  else none

namespace AustrianLawLean.Biererstattung

open AustrianLawLean.BierStG.Steuer
/- BierStG 10004874 § 3 Abs. 1–3,7–8. Einheitliche Brauerei und volles
   Kalenderjahr. Antragsteller ist Zahler. Frist einschließlich möglicher
   Verschiebungen als gesonderte Eingabe. Ausgabe in Hundertstelcent. -/
structure Charge where
  liter : Nat
  zehntelPlato : Nat
  aussetzung : Bool
  lizenz : Bool

inductive Herkunft where | inland | auslandMitAmtlicherBestaetigung | auslandOhneBestaetigung
  deriving DecidableEq, Repr

/-- Nur Chargen aus der angegebenen Jahreserzeugung, keine Lagerüberträge.
    Die amtliche Bestätigung umfasst Jahreserzeugung und Unabhängigkeit. -/
def differenz (ort : Herkunft) (b : Brauerei) (cs : List Charge) (volljahr nachweis frist unterlagen : Bool) :
    Option Nat :=
  let liz := ((cs.filter (·.lizenz)).map Charge.liter).sum
  let andere := ((cs.filter (fun c => !c.lizenz)).map Charge.liter).sum
  if ort == .auslandOhneBestaetigung || b.lizenzLiter > b.gesamtjahreserzeugungLiter ||
      liz > b.lizenzLiter || andere > b.gesamtjahreserzeugungLiter - b.lizenzLiter then none
  else if volljahr && nachweis && frist && unterlagen then
    some (cs.map fun c => erstattungHc b c.aussetzung c.lizenz c.liter (ganzeGrad c.zehntelPlato)).sum
  else none

def antragsende (schuldjahr : Nat) :=
  fristAT ⟨schuldjahr+1,12,31⟩

theorem ohneEntrichtungsnachweis (o : Herkunft) (b : Brauerei) (cs : List Charge) (f t u : Bool) :
    differenz o b cs f false t u = none := by simp [differenz]

private def test (o : Herkunft) (c : Charge) :=
  differenz o kleineBrauerei [c] true true true true
example : test .inland ⟨100,129,true,false⟩ = some 96000 ∧
  test .inland ⟨100,129,true,true⟩ = none ∧
  test .inland ⟨2000000,129,true,false⟩ = none ∧
  test .auslandOhneBestaetigung ⟨100,129,true,false⟩ = none := by decide
end AustrianLawLean.Biererstattung

namespace AustrianLawLean.Versicherungstermin
open AustrianLawLean AustrianLawLean.VersStG.Steuerschuld
/- VersStG 10003834 §§ 7–9 und 12 Abs. 3 Z 36, BAO § 204. Nur 2026.
   November Vorjahr bis Oktober, chronologisch. Selbstberechnung nach
   Erstattung (Cent) und zusätzliche Haftungsbeträge ohne Doppelzählung.
   Anrechnung auf November. Negative Jahressumme bleibt offen. -/
inductive Rolle where | versicherer | fiskalvertreter | bevollmaechtigter | versicherungsnehmer deriving DecidableEq
inductive Sonder where | entfällt | unvollstaendig | ausserhalb | negativ | betragCent (cent : Nat)
  deriving DecidableEq, Repr

/-- Modellabweichung — VersStG § 8 Abs. 1a und BAO § 204. Bei 1.206 Cent Jahressumme liefert die
    Rundung 101 Cent, die ganzzahlige Division in sondervorauszahlung 100 Cent. Negative
    Gesamtsummen bleiben gesondert zu prüfen. -/
def voraus (jahr : Nat) (rolle : Rolle) (ms : List (Int × Nat))
    (novBerechnetBisTermin novVollBezahltBisTermin : Bool) : Sonder :=
  if jahr != 2026 || rolle == .versicherungsnehmer then .ausserhalb
  else if novBerechnetBisTermin && novVollBezahltBisTermin then .entfällt
  else if ms.length ≠ 12 then .unvollstaendig
  else
    let summe := (ms.map fun m => m.1 + (m.2 : Int)).sum
    if summe < 0 then .negativ else .betragCent ((summe.toNat + 6) / 12)

def faellig := fristAT ⟨2026,12,15⟩
theorem exakt (xs : List Nat) :
    sondervorauszahlung xs * 12 + xs.sum % 12 = xs.sum := by unfold sondervorauszahlung; omega

private def probe (m : Int) := voraus 2026 .versicherer ((m,0)::List.replicate 11 (100,0)) false false
example : probe 105 = .betragCent 100 ∧ probe 106 = .betragCent 101 ∧
  probe (-20) = .betragCent 90 ∧ probe (-1200) = .negativ ∧
  voraus 2026 .versicherungsnehmer [] true true = .ausserhalb ∧
  voraus 2026 .bevollmaechtigter [] true true = .entfällt ∧
  voraus 2027 .versicherer [] true true = .ausserhalb := by decide
end AustrianLawLean.Versicherungstermin

namespace AustrianLawLean.Werbungstermine
open AustrianLawLean AustrianLawLean.WerbeAbgG.Abgabe AustrianLawLean.Grundlagen
/- WerbeAbgG 20000689 § 4, DiStG 20010780 §§ 2–5. Rechtsstand 2026,
   nach Leistungszuordnung. Kein Rückschluss auf Nachholung früherer Monate. -/
inductive Art where | digital | klassisch deriving DecidableEq, Repr
inductive Termin where | ungueltig | ausserhalb | keinUmsatz | unterGrenze | kalenderOffen | faellig (d : Datum)
  deriving DecidableEq, Repr
/-- Annahme — Für den Zahlungstermin wird die Verschiebung nach dem dynamischen Kalender berechnet. Der Grundtatbestand ist vorab zu prüfen.
    @key 20000689/p4/abs1 -/
def zahlung (art : Art) (jahr monat bisherCent laufendCent : Nat) :
    Termin :=
  if monat < 1 ∨ monat > 12 then .ungueltig
  else if jahr != 2026 then .ausserhalb
  else if laufendCent = 0 then .keinUmsatz
  else if art == .klassisch && bisherCent + laufendCent < freigrenze then .unterGrenze
  else match fristAT (Datum.plusMonate ⟨jahr,monat,15⟩ 2) with
    | none => .kalenderOffen
    | some d => .faellig d

structure Vorleistung where
  cent : Nat
  gleicheGruppe : Bool
  andererAnbieter : DigiStG.Steuer.Unternehmen

/-- Lesart — DiStG § 2. Die Funktion verwendet onlinewerbeleister. Die alternative Bruttobetrachtung
    onlinewerbeleisterBrutto kann zu einer anderen Anbieterauswahl führen. Vor Anwendung ist die
    Bezugsgröße zu klären. -/
def externeLesart (brutto : Bool) (leistungen : List Vorleistung) :=
  ((leistungen.filter fun l => !l.gleicheGruppe &&
    (if brutto then DigiStG.Steuer.onlinewerbeleisterBrutto else DigiStG.Steuer.onlinewerbeleister) l.andererAnbieter).map Vorleistung.cent).sum

def externe (leistungen : List Vorleistung) : Option Nat :=
  let v := externeLesart false leistungen
  if v = externeLesart true leistungen then some v else none

theorem rundungsvergleichVersicherung :
    AustrianLawLean.VersStG.Steuerschuld.sondervorauszahlung (106 :: List.replicate 11 100) = 100 ∧
    AustrianLawLean.Versicherungstermin.voraus 2026 .versicherer ((106,0)::List.replicate 11 (100,0)) false false = .betragCent 101 := by decide

example : zahlung .klassisch 2026 10 999998 1 = .unterGrenze ∧
  zahlung .klassisch 2026 11 999999 1 = .faellig ⟨2027,1,15⟩ ∧
  zahlung .digital 2026 1 0 1 = .faellig ⟨2026,3,16⟩ ∧
  zahlung .digital 2026 12 0 0 = .keinUmsatz ∧
  externeLesart false [⟨100,true,DigiStG.Steuer.konzern⟩,⟨200,false,DigiStG.Steuer.konzern⟩,
    ⟨500,false,⟨false,0,0,0⟩⟩] = 200 := by decide +kernel
end AustrianLawLean.Werbungstermine
