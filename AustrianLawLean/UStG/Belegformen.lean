import AustrianLawLean.UStG.Rechnung
import AustrianLawLean.Grundlagen.Datum

/-!
# Ergänzende Belegformen
§ 11 Abs 2, 7 bis 10, § 12 UStG und § 1 E-Rechnung-UStV.
Einzelprüfungen, keine abschließende Entscheidung über den Vorsteuerabzug.
Keine Rechtsauskunft. Siehe README.

Fassung: RIS 20.12.2026, UStG 1994 § 11 (NOR40273699).

§ 11 Abs 7 Satz 3 (Auszug): „Die Gutschrift verliert die Wirkung einer Rechnung, soweit der Empfänger der Gutschrift dem in ihr enthaltenen“

Weitere Bezugspunkte, jeweils nur im beschriebenen Umfang:
* UStG 1994 § 12 (NOR40263528)
* E-Rechnung-UStV § 1 (NOR40188444)

* UStG 1994 § 16 (NOR12053215)
## Rechtsprechung
VwGH Ro 2015/15/0039 (ECLI:AT:VWGH:2017:RO2015150039.J00) und Ro 2015/15/0016 Rn 11–12. Bei isoliert nachgereichter UID zeigt die erste Komponente den Rückbezug, die zweite den Berichtigungszeitpunkt. Fremdbelege nach Ro 2019/13/0030 bleiben gesondert zu würdigen.

## Nicht modelliert
Nur der jeweils angegebene Nachweisweg. Der vollständige Anspruch und andere Belegarten werden hier nicht entschieden.
Die ausgewiesenen Stellen sind Bezugspunkte der jeweiligen Teilprüfung.
@nicht-modelliert 10004873/p11/abs1, 10004873/p11/abs1a, 10004873/p11/abs2/satz1-2, 10004873/p11/abs2/satz6-10, 10004873/p11/abs3-6, 10004873/p11/abs7/satz1-2, 10004873/p11/abs11-15: Nur der jeweils angegebene Nachweisweg. Der vollständige Anspruch und andere Belegarten werden hier nicht entschieden.
## Befunde
Senatex C-518/14 Rn 35–43 betrifft die UID des Leistenden. Im inländischen B2B-Grundfall ist die Empfänger-UID erst über 10.000 Euro brutto Pflicht. Fehlender Name oder fehlende Anschrift bleiben offen. Barlis C-516/14 Rn 43–46 erfordert eine Würdigung weiterer Unterlagen. Verwaltungslesart laut bestehendem Vorsteuermodul. VwGH 28.6.2017, Ro 2015/15/0016 Rn 11–12 erfasst die ergänzte Empfänger-UID bei sonst bestehender Rechnung im laufenden Verfahren. Vergleich mit der Verwaltungslesart, keine Aussage zur unionsrechtlichen Zulässigkeit der Pflicht oder zu fehlendem Namen und Anschrift. Der fehlende Schuldhinweis ist als gesonderter Dreiecksfall ohne rückwirkende Heilung zu behandeln.
-/
-- Modultabelle: Rechnungsberichtigung, elektronische Belege, Gutschriften und Tickets | `widerspruch_gutschrift_teil`
namespace AustrianLawLean.UStG.Belegformen
open AustrianLawLean.Grundlagen

inductive Wirkung where
  | unplausibel | entgeltAenderung | offen | dreieckGesondert
  | vergleich (ursprung korrektur : Datum)
  deriving DecidableEq, Repr

inductive Pfad where
  | verlaesslicheKontrolle | usp | peppol | qualifizierteSignatur | qualifiziertesSiegel
  | edi (vereinbarungMitVerfahren : Bool) | anderer
  deriving Repr, DecidableEq

/-- Hinreichende Wege. Bei anderem Weg ist ein gesonderter Befund über Echtheit und Unversehrtheit erforderlich. Zustimmung und dauernde
    Lesbarkeit werden im normalen elektronischen Inlandsfall zusätzlich vorausgesetzt.
    @key 20003090/p1, 10004873/p11/abs2/satz3-5, 10004873/p11/abs2/satz11
    -/
def elektronisch (p : Pfad) (zustimmung lesbar digitalAusgestellt digitalEmpfangen aufbewahrungSiebenJahre : Bool)
    (anderweitigNachgewiesen : Option Bool := none) : Option Bool :=
  if !(zustimmung && lesbar && digitalAusgestellt && digitalEmpfangen && aufbewahrungSiebenJahre) then some false
  else match p with | .anderer | .edi false => anderweitigNachgewiesen | _ => some true

inductive Abrechnung where
  | unplausibel | unwirksam | vollwiderspruch | wirksam (cent : Nat)
  deriving DecidableEq, Repr

/-- Wirkung der Gutschrift nur im unbestrittenen Umfang, positive Steuer in Cent.
    Die Angaben einschließlich der Bezeichnung sind vorgeprüft.
    @key 10004873/p11/abs7/satz3, 10004873/p11/abs8
    -/
def gutschrift (berechtigt einig angaben zugeleitet : Bool) (steuer bestritten : Nat) :
    Abrechnung :=
  if steuer < bestritten || steuer == 0 then .unplausibel
  else if !(berechtigt && einig && angaben && zugeleitet) then .unwirksam
  else if steuer == bestritten then .vollwiderspruch else .wirksam (steuer - bestritten)

/-- Gesetzesbezug.
    @key 10004873/p11/abs9, 10004873/p11/abs10
    -/
def ticket (datum anschriftUndName summe satz international inlandAnteil satzBestaetigt : Bool) : Bool :=
  datum && anschriftUndName && summe && (if international then inlandAnteil && satzBestaetigt else satz)

/-- Nur Abrechnung durch den Abnehmer über eine steuerpflichtige Leistung
    mit gesondertem Ausweis oder zulässiger Vereinfachung, keine RC-Belege oder Lieferantenstornos. -/
def selbstabrechnung (u : Rechnung.Umstaende) (r : Rechnung.Rechnung)
    (abnehmer berechtigt einig bezeichnet zugeleitet : Bool) (steuer bestritten : Nat) : Option Abrechnung := do
  guard (!u.kleinunternehmer && !u.reverseChargeEu && decide (steuer < r.gesamtbetrag))
  guard (!u.leistenderInland || decide (r.gesamtbetrag ≤ Rechnung.uidGrenze) || r.uidEmpfaenger)
  guard (abnehmer && !u.reverseCharge && (r.steuerbetrag || Rechnung.kleinbetrag u r) && decide (0 < steuer))
  return gutschrift berechtigt einig (bezeichnet && Rechnung.ordnungsgemaess {u with anUnternehmer := true, vorsteuerabzugsrecht := true} r) zugeleitet steuer bestritten

/-- Senatex C-518/14 Rn 35–43 im UID-Fall, abweichender Vergleich mit
    UStR Rz 1828 laut Vorsteuer. Andere Mängel nur nach Einzelfallprüfung.
    Barlis C-516/14 Rn 43–46 erfordert eine eigene Nachweiswürdigung.
    Keine Festlegung nach Versagungsbescheid. -/
inductive Grund where
  | uidLeistender
  | uidEmpfaenger (bruttoCent : Nat) (inlandB2B : Bool)
  | erstmalsSteuer | andere | preis | dreieckVermerk
  deriving Repr, DecidableEq

def abzugstage (anspruch alt neu : Datum) (g : Grund)
    (spezifischVollstaendig vorVersagung : Bool) : Wirkung :=
  if !(anspruch.gueltig && alt.gueltig && neu.gueltig && alt.le neu) then .unplausibel
  else if g == .dreieckVermerk then .dreieckGesondert
  else if g == .preis then .entgeltAenderung
  else if !spezifischVollstaendig || !vorVersagung then .offen
  else
    let a := if anspruch.le alt then alt else anspruch
    let b := if anspruch.le neu then neu else anspruch
    match g with
    | .uidLeistender => .vergleich a b
    | .uidEmpfaenger brutto inland =>
      if !inland || brutto == 0 then .offen
      else if brutto ≤ Rechnung.uidGrenze then .vergleich a a else .vergleich a b
    | .erstmalsSteuer => .vergleich b b
    | _ => .offen

example : abzugstage ⟨2025,12,10⟩ ⟨2025,12,12⟩ ⟨2026,1,7⟩ (.uidEmpfaenger 1000000 true) true true =
    .vergleich ⟨2025,12,12⟩ ⟨2025,12,12⟩ ∧
    selbstabrechnung {} {gesamtbetrag := 2000000, uidEmpfaenger := true} true true true true true 100 0 = some .unwirksam ∧
    selbstabrechnung {} {gesamtbetrag := 2000000, uidEmpfaenger := true, uidLeistender := true} true true true true true 100 0 = some (.wirksam 100) := by decide

example : selbstabrechnung {kleinunternehmer := true} {gesamtbetrag := 1200} true true true true true 200 0 = none ∧
    selbstabrechnung {} {gesamtbetrag := 100} true true true true true 200 0 = none ∧
    selbstabrechnung {} {gesamtbetrag := 2000000} true true true true true 100 0 = none ∧
    abzugstage ⟨2025,12,10⟩ ⟨2025,12,12⟩ ⟨2026,1,7⟩ .dreieckVermerk true true = .dreieckGesondert := by decide

example : abzugstage ⟨2025,12,1⟩ ⟨2025,12,12⟩ ⟨2026,1,1⟩ .uidLeistender true true =
    .vergleich ⟨2025,12,12⟩ ⟨2026,1,1⟩ ∧
    ticket true true true false true true true = true := by decide

theorem widerspruch_gutschrift_teil (s b : Nat) (h : b < s) :
    gutschrift true true true true s b = .wirksam (s-b) := by
  simp [gutschrift, show ¬s < b by omega, show s ≠ 0 by omega, show s ≠ b by omega]

example : abzugstage ⟨2025,12,10⟩ ⟨2025,12,10⟩ ⟨2026,1,7⟩ .andere true true = .offen ∧
    abzugstage ⟨2025,12,10⟩ ⟨2025,12,10⟩ ⟨2026,1,7⟩ .preis false true = .entgeltAenderung ∧
    elektronisch .anderer true true true true true (some true) = some true ∧
    elektronisch .anderer true true true true true (some false) = some false ∧
    elektronisch .anderer true true true true true = none ∧ elektronisch .peppol true true true true true = some true ∧
    gutschrift true true true true 200 30 = .wirksam 170 ∧
    gutschrift true true true true 200 200 = .vollwiderspruch ∧
    ticket true true true true false false false = true ∧
    ticket true true true true true false false = false := by decide
example : abzugstage ⟨2025,12,10⟩ ⟨2025,12,12⟩ ⟨2026,1,7⟩ (.uidEmpfaenger 1000001 true) true true =
    .vergleich ⟨2025,12,12⟩ ⟨2026,1,7⟩ := by decide

end AustrianLawLean.UStG.Belegformen
