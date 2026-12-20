import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.UmgrStG.Einbringung

/-! # Betriebsübertragung und Einbringung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UmgrStG § 13 (NOR40254341).

§ 13 Abs 2 Satz 1 (Auszug): „Einbringungsstichtag kann nur ein Tag sein, zu dem das einzubringende Vermögen dem Einbringenden zuzurechnen war.“

Weitere Rechtsgrundlagen und Abgrenzungen (Auswahl, keine Vollabdeckung):
* NeuFöG § 4 (NOR40220732)
* NeuFöG § 5a (NOR40062134)
* NeuFöG § 6 (NOR40192173)
* UmgrStG § 12 (NOR40254340)
* BAO § 108 (NOR12043881)

## Rechtsprechung

Für die hier geprüfte Abgrenzung ist kein direkt tragender Rechtssatz belegt. Die Beispiele prüfen das Modell.

## Stellen außerhalb der Kernregel

@nicht-modelliert 10004679/p13/abs1/satz1: Die ursprüngliche Anmeldung, Auslandsfälle und Buchwertfortführung werden separat vorausgesetzt oder ausgegrenzt.
@nicht-modelliert 10004679/p13/abs1/satz2: Die ursprüngliche Anmeldung, Auslandsfälle und Buchwertfortführung werden separat vorausgesetzt oder ausgegrenzt.
@nicht-modelliert 10004679/p13/abs1/satz3: Die ursprüngliche Anmeldung, Auslandsfälle und Buchwertfortführung werden separat vorausgesetzt oder ausgegrenzt.
@nicht-modelliert 10004679/p13/abs1/strich1: Die ursprüngliche Anmeldung, Auslandsfälle und Buchwertfortführung werden separat vorausgesetzt oder ausgegrenzt.
@nicht-modelliert 10004679/p13/abs1/strich2: Die ursprüngliche Anmeldung, Auslandsfälle und Buchwertfortführung werden separat vorausgesetzt oder ausgegrenzt.
@nicht-modelliert 10004679/p13/abs1/s1/satz1: Die ursprüngliche Anmeldung, Auslandsfälle und Buchwertfortführung werden separat vorausgesetzt oder ausgegrenzt.
@nicht-modelliert 10004679/p13/abs1/s1/satz2: Die ursprüngliche Anmeldung, Auslandsfälle und Buchwertfortführung werden separat vorausgesetzt oder ausgegrenzt.
@nicht-modelliert 10004679/p13/abs1/s1/satz3: Die ursprüngliche Anmeldung, Auslandsfälle und Buchwertfortführung werden separat vorausgesetzt oder ausgegrenzt.
@nicht-modelliert 10004679/p13/abs1/s1/satz4: Die ursprüngliche Anmeldung, Auslandsfälle und Buchwertfortführung werden separat vorausgesetzt oder ausgegrenzt.
@nicht-modelliert 10004679/p13/abs2/satz2: Die ursprüngliche Anmeldung, Auslandsfälle und Buchwertfortführung werden separat vorausgesetzt oder ausgegrenzt.
@nicht-modelliert 10004679/p13/abs2/satz4: Die ursprüngliche Anmeldung, Auslandsfälle und Buchwertfortführung werden separat vorausgesetzt oder ausgegrenzt.

## Befunde

* **Modellgrenze** (`uebergabe`) — NeuFöG § 5a. Die Grenze von 75.000 Euro betrifft den begünstigten Wert für die Grunderwerbsteuer bei einem Vorgang. Eine laufende Bindungsfrist ergibt nur eine vorläufige Beurteilung.
* **Annahme** (`zurechnung`) — UmgrStG § 13 Abs. 2. Die Zurechnung am Ersatzstichtag ist eine eigene Eingabe. Bei unbekannter Zurechnung bleibt der Ersatzstichtag offen.

## Nicht modelliert

* Aufteilung auf mehrere Erwerbsvorgänge, Buchwerterbfälle und eigenständige Prüfung der Zurechnung am Ersatzstichtag.
-/
-- Modultabelle: Betriebsübertragung und Einbringung | `uebergabe`, `deckel`, `zurechnung`

namespace AustrianLawLean.Betriebswechsel
/- NeuFöG 10005172 § 5a Abs. 1 und Abs. 2 Z 2–3, § 6 Abs. 1 Z 2.
   Ein unmittelbar zugehöriger steuerbarer Vorgang. Form gemäß § 4 vorab geprüft.
   Beobachtungen betreffen die gesetzliche Zweijahres- bzw. Fünfjahresfrist.
   Nur der befreite Wert in Cent, keine Steuerberechnung. -/
inductive Verlauf where | offen | laufend | erfuellt | verletzt deriving DecidableEq
inductive Stand where
  | ausserhalb | offen | nichtBeguenstigt | rueckwirkendEntfallen
  | vorlaeufig (wert : Nat) | beguenstigt (wert : Nat)
  deriving DecidableEq, Repr

/-- Modellgrenze — NeuFöG § 5a. Die Grenze von 75.000 Euro betrifft den begünstigten Wert für die
    Grunderwerbsteuer bei einem Vorgang. Eine laufende Bindungsfrist ergibt nur eine vorläufige
    Beurteilung. -/
def uebergabe (jahr wert : Nat) (wechsel form anfangsQualifiziert : Bool)
    (inhaberZweiJahre bindungFuenf : Verlauf) : Stand :=
  if jahr < 2002 then .ausserhalb
  else if !wechsel || !form || !anfangsQualifiziert then .nichtBeguenstigt
  else if inhaberZweiJahre == .verletzt || bindungFuenf == .verletzt then .rueckwirkendEntfallen
  else if inhaberZweiJahre == .offen || bindungFuenf == .offen then .offen
  else if inhaberZweiJahre == .laufend || bindungFuenf == .laufend then .vorlaeufig (min wert 7500000)
  else .beguenstigt (min wert 7500000)

theorem deckel (w : Nat) :
    uebergabe 2026 w true true true .erfuellt .erfuellt = .beguenstigt (min w 7500000) := by rfl
example : uebergabe 2001 1 true true true .laufend .laufend = .ausserhalb ∧
  uebergabe 2026 7500001 true true true .laufend .laufend = .vorlaeufig 7500000 ∧
  uebergabe 2026 1 true true false .verletzt .laufend = .nichtBeguenstigt ∧
  uebergabe 2026 1 true true true .verletzt .laufend = .rueckwirkendEntfallen := by decide
end AustrianLawLean.Betriebswechsel

namespace AustrianLawLean.Zurechnung

open AustrianLawLean AustrianLawLean.Grundlagen AustrianLawLean.UmgrStG.Einbringung
/- UmgrStG 10004679 § 13 Abs. 2, BAO § 108. Zusatzprüfung bei rechtzeitiger
   Anmeldung nach Abs. 1. Erbfälle mit Buchwert gesondert beurteilen.
   Zurechnung einschließlich Mitunternehmer und richtige Meldestelle vorgeprüft.
   voraussetzungen = § 12 Abs. 1 am Ersatzstichtag. meldung ist das
   maßgebliche Datum nach § 108 Abs. 4 BAO, bei anwendbarem Postenlauf
   die rechtzeitige Aufgabe bei nachgewiesenem Eingang. none bedeutet
   endgültig ausgebliebene Meldung. -/
/-- Annahme — UmgrStG § 13 Abs. 2. Die Zurechnung am Ersatzstichtag ist eine eigene Eingabe. Bei unbekannter Zurechnung bleibt der Ersatzstichtag offen.
    @key 10004679/p13/abs2/satz1, 10004679/p13/abs2/satz3 -/
def zurechnung (vertrag : Datum) (meldung : Option Datum)
    (zugerechnet erbBuchwert voraussetzungen : Bool) (ersatzZurechnung : Option Bool) : Option Stichtag :=
  if !vertrag.gueltig || vertrag.jahr < 2000 || erbBuchwert then none
  else if zugerechnet then some .gilt
  else match meldung with
    | none => some .versaeumt
    | some m =>
      if !m.gueltig || !vertrag.le m then none
      else if voraussetzungen && m.le (Fristende.fristendeAvg33 (vertrag.plusMonate 9)) then
        ersatzZurechnung.map (fun ok => if ok then .ersatzstichtag else .versaeumt)
      else some .versaeumt

theorem erbfall (v : Datum) (m : Option Datum) (z p : Bool) :
    zurechnung v m z true p none = none := by simp [zurechnung]
private def probe (t : Nat) (z : Option Bool) := zurechnung ⟨2027,8,1⟩
  (some ⟨2028,5,t⟩) false false true z
example : probe 2 (some true) = some .ersatzstichtag ∧ probe 3 (some true) = some .versaeumt ∧
  probe 2 (some false) = some .versaeumt ∧ probe 2 none = none := by decide +kernel
end AustrianLawLean.Zurechnung
