import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Beginn der Pflichtversicherung (§ 10 ASVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 10 (`NOR40262577`).

Die Pflichtversicherung beginnt mit dem Tag des jeweiligen Ereignisses, unabhängig von der Anmeldung. Je Personengruppe
steht hier, welcher Tag das ist.

Zitate:
* **§ 10 Abs 1 Satz 1 ASVG, Schluss:** „beginnt unabhängig von der Erstattung einer Anmeldung mit dem Tag des Beginnes
  der Beschäftigung bzw. des Lehr- oder Ausbildungsverhältnisses.“
* **§ 10 Abs 1a ASVG:** „Abweichend von Abs. 1 beginnt die Pflichtversicherung der im § 4 Abs. 4 bezeichneten Personen im
  Fall der Erlassung eines Bescheides gemäß § 410 Abs. 1 Z 8 mit dem Tag der Erlassung dieses Bescheides.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* OGH (ECLI:AT:OGH0002:1987:RS0083686): »Die Pflichtversicherung der Dienstnehmer beginnt gemäß § 10 Abs 1 ASVG unabhängig von der Erstattung einer Anmeldung mit dem Tag des Beginnes der Beschäftigung. Grundsätzlich kommt es nicht auf den vereinbarten Beginn des Beschäftigungsverhältnisses an, sondern auf die tatsächliche Arbeitsaufnahme. Erleidet der Dienstnehmer auf dem Weg zur erstmaligen Aufnahme der für einen bestimmten Tag mit dem Dienstgeber vereinbarten Arbeitstätigkeit einen Unfall, durch den er an der Arbeitsaufnahme gehindert wird, so beginnt die Pflichtversicherung im Sinne des § 10 Abs 1 ASVG für diesen Dienstnehmer bereits mit dem Beginn des Tages der vereinbarten Arbeitsaufnahme.«
* VwGH 27. 4. 2020, Ra 2019/08/0080 (ECLI:AT:VWGH:2020:RA2019080080.L02): »Die Pflichtversicherung der Dienstnehmer beginnt nach § 10 Abs. 1 ASVG in der Regel mit dem Tage des Beginnes (Antritt) ihrer Beschäftigung, sie dauert mit dem Beschäftigungsverhältnis fort, bis sie nach § 11 Abs. 1 ASVG in der Regel mit dem Ende der Beschäftigung erlischt.«

## Befunde

* **Anmeldung ist nicht nötig:** Ob der Dienstgeber angemeldet hat, ist keine Eingabe; der Beginn hängt nicht davon ab.

## Annahmen

* Antworten gelten für einen Versicherungsbeginn ab dem 1. Jänner 2026 (Stand der gelesenen Fassung).
* Tatsächlicher Arbeitsantritt, Aufnahme, Bewilligung, Anfall und Bezug sind Tatsachen als Eingaben.
* § 10 Abs 7: „wahrscheinlich“ ist die Prüfung des Versicherungsträgers (Eingabe).

## Nicht modelliert

@nicht-modelliert p10/abs1/satz2: Verweis auf § 11 Abs 5 für den Fall des Ausscheidens aus einem öffentlich-rechtlichen Dienstverhältnis; welcher Tag bei „entsprechend“ gilt, ist offen
@nicht-modelliert p10/abs5/satz2: Näheres regelt die Verordnung nach § 9
@nicht-modelliert p10/abs7/satz4: Zustellung der Bescheinigung, Verfahrensvorschrift
@nicht-modelliert p10/abs7/satz5: Rechtsmittelausschluss gegen die Bescheinigung, Verfahrensvorschrift

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 ASVG | `asvg_beginn_ohne_anmeldung_ist_arbeitsantritt`, `asvg_erziehung_folgemonat`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.VersicherungsBeginn10

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag)

/-- Der Anlass, der den Beginn bestimmt. -/
inductive Anlass where
  /-- Abs 1: Beschäftigung, Lehr- oder Ausbildungsverhältnis. `vereinbartUndUnfallAmWeg`: Tag der vereinbarten ersten
      Arbeitsaufnahme, wenn ein Unfall am Weg dorthin sie verhinderte (OGH RS0083686). -/
  | beschaeftigung (antritt : Datum) (unfallAmWegVereinbart : Option Datum)
  /-- Abs 1a: freier Dienstvertrag; `bescheid`: Erlassung eines Bescheides nach § 410 Abs 1 Z 8. -/
  | freierDienstvertrag (antritt : Datum) (bescheid : Option Datum)
  /-- Abs 2 Satz 1: selbständig Erwerbstätige; bei GSVG-Versicherten der Beginn nach dem GSVG. -/
  | selbstaendig (aufnahme : Datum) (gsvgBeginn : Option Datum)
  /-- Abs 2 Satz 2: Laienrichter, Lehrgänge, Volontäre, Vertretungsorgane: Aufnahme der Tätigkeit. -/
  | funktionsAufnahme (aufnahme : Datum)
  /-- Abs 3: amtliche Bewilligung oder Bestellung. -/
  | bewilligungOderBestellung (tag : Datum)
  /-- Abs 4: Orden. -/
  | orden (aufnahme : Datum)
  /-- Abs 5: Eintritt des Tatbestandes (auch die nach § 9 Einbezogenen). -/
  | tatbestand (eintritt : Datum)
  /-- Abs 5a, 5b, 6, 6a, 6b Z 1 bis 3, 6, 8 bis 10: ab dem die Leistung gebührt oder bezogen wird; für Abs 5c, 6b Z 4
      und 5 der Antritt. -/
  | leistungAb (ab : Datum)
  /-- Abs 6a Satz 1: Kinderbetreuungsgeld, das gebührt oder nur wegen § 6 Abs 1 Z 1 KBGG ruht. -/
  | kinderbetreuungsgeld (gebuehrtAb : Option Datum) (ruhtAb : Option Datum)
  /-- Abs 6b Z 7 lit a: Kindererziehung ab Geburt. -/
  | geburt (tag : Datum)
  /-- Abs 6b Z 7 lit b: Annahme an Kindes Statt oder Übernahme der unentgeltlichen Pflege. -/
  | annahmeOderPflegeuebernahme (tag : Datum)
  /-- Abs 7: vorläufige Krankenversicherung nach Antrag auf Pension; `anfall`: voraussichtlicher Pensionsanfall,
      `verfahrenOderAntrag`: Antrag gestellt oder Sozialrechtsverfahren anhängig. -/
  | vorlaeufig (antragOderVerfahren wahrscheinlich : Bool) (anfall : Datum)
  deriving DecidableEq, Repr

/-- Der erste Tag des Folgemonats. -/
def naechsterMonatserster (d : Datum) : Datum :=
  if d.monat = 12 then ⟨d.jahr + 1, 1, 1⟩ else ⟨d.jahr, d.monat + 1, 1⟩

/-- § 10: Der Tag, mit dem die Pflichtversicherung beginnt; `none`: kein Beginn nach diesem Anlass.
    @key p10/abs1/satz1, p10/abs1a, p10/abs2/satz1, p10/abs2/satz2, p10/abs3, p10/abs4, p10/abs5/satz1, p10/abs5a
    @key p10/abs5b, p10/abs5c, p10/abs6, p10/abs6a/satz1, p10/abs6a/satz2, p10/abs6a/satz3, p10/abs6b/satz1
    @key p10/abs6b/z1, p10/abs6b/z2, p10/abs6b/z3, p10/abs6b/z4, p10/abs6b/z5, p10/abs6b/z6, p10/abs6b/z7/satz1
    @key p10/abs6b/z7/lita, p10/abs6b/z7/litb, p10/abs6b/z8, p10/abs6b/z9, p10/abs6b/z10, p10/abs7/satz1
    @key p10/abs7/satz2, p10/abs7/satz3, p10/abs7/satz6 -/
def beginnRoh : Anlass → Option Datum
  | .beschaeftigung antritt unfall => some (unfall.getD antritt)
  | .freierDienstvertrag antritt bescheid => some (bescheid.getD antritt)
  | .selbstaendig aufnahme gsvg => some (gsvg.getD aufnahme)
  | .funktionsAufnahme a => some a
  | .bewilligungOderBestellung t => some t
  | .orden a => some a
  | .tatbestand e => some e
  | .leistungAb ab => some ab
  | .kinderbetreuungsgeld (some g) (some r) => some (if g.le r then g else r)
  | .kinderbetreuungsgeld (some g) none => some g
  | .kinderbetreuungsgeld none r => r
  | .geburt t => some (naechsterMonatserster t)
  | .annahmeOderPflegeuebernahme t => some ⟨t.jahr, t.monat, 1⟩
  | .vorlaeufig antrag wahrscheinlich anfall => if antrag && wahrscheinlich then some anfall else none

/-- § 10: Beginn der Pflichtversicherung, nur für einen Beginn ab 2026 (sonst `none`: offen). Ein `some none` heißt:
    nach diesem Anlass beginnt keine Versicherung. -/
def beginn (a : Anlass) : Option (Option Datum) :=
  match beginnRoh a with
  | none => some none
  | some d => abStichtag ⟨2026, 1, 1⟩ d (some d)

/-- Befund (Frage ‚Nicht angemeldet, trotzdem versichert?‘): Der Beginn ist der Tag des Arbeitsantritts, ohne dass eine
    Anmeldung eine Rolle spielt. -/
theorem asvg_beginn_ohne_anmeldung_ist_arbeitsantritt (t : Datum) (h : t.lt ⟨2026, 1, 1⟩ = false) :
    beginn (.beschaeftigung t none) = some (some t) := by
  simp [beginn, beginnRoh, abStichtag, h]

/-- Befund: Die Kindererziehungsversicherung beginnt mit dem auf die Geburt folgenden Kalendermonat, bei Annahme mit dem
    Monat der Annahme. -/
theorem asvg_erziehung_folgemonat :
    beginn (.geburt ⟨2026, 12, 3⟩) = some (some ⟨2027, 1, 1⟩) ∧
    beginn (.annahmeOderPflegeuebernahme ⟨2026, 12, 3⟩) = some (some ⟨2026, 12, 1⟩) := by
  decide

/-- Beispiele (Nicht-Leerheit) zu allen Anlässen. -/
example :
    beginn (.beschaeftigung ⟨2026, 3, 5⟩ (some ⟨2026, 3, 2⟩)) = some (some ⟨2026, 3, 2⟩) ∧
    beginn (.beschaeftigung ⟨2025, 12, 31⟩ none) = none ∧
    beginn (.freierDienstvertrag ⟨2026, 3, 1⟩ (some ⟨2026, 7, 1⟩)) = some (some ⟨2026, 7, 1⟩) ∧
    beginn (.freierDienstvertrag ⟨2026, 3, 1⟩ none) = some (some ⟨2026, 3, 1⟩) ∧
    beginn (.selbstaendig ⟨2026, 3, 1⟩ (some ⟨2026, 2, 1⟩)) = some (some ⟨2026, 2, 1⟩) ∧
    beginn (.selbstaendig ⟨2026, 3, 1⟩ none) = some (some ⟨2026, 3, 1⟩) ∧
    beginn (.funktionsAufnahme ⟨2026, 3, 1⟩) = some (some ⟨2026, 3, 1⟩) ∧
    beginn (.bewilligungOderBestellung ⟨2026, 3, 1⟩) = some (some ⟨2026, 3, 1⟩) ∧
    beginn (.orden ⟨2026, 3, 1⟩) = some (some ⟨2026, 3, 1⟩) ∧
    beginn (.tatbestand ⟨2026, 3, 1⟩) = some (some ⟨2026, 3, 1⟩) := by
  decide

example :
    beginn (.leistungAb ⟨2026, 3, 1⟩) = some (some ⟨2026, 3, 1⟩) ∧
    beginn (.kinderbetreuungsgeld (some ⟨2026, 3, 1⟩) (some ⟨2026, 2, 1⟩)) = some (some ⟨2026, 2, 1⟩) ∧
    beginn (.kinderbetreuungsgeld (some ⟨2026, 3, 1⟩) (some ⟨2026, 4, 1⟩)) = some (some ⟨2026, 3, 1⟩) ∧
    beginn (.kinderbetreuungsgeld (some ⟨2026, 3, 1⟩) none) = some (some ⟨2026, 3, 1⟩) ∧
    beginn (.kinderbetreuungsgeld none (some ⟨2026, 4, 1⟩)) = some (some ⟨2026, 4, 1⟩) ∧
    beginn (.kinderbetreuungsgeld none none) = some none ∧
    beginn (.geburt ⟨2026, 3, 31⟩) = some (some ⟨2026, 4, 1⟩) ∧
    beginn (.vorlaeufig true true ⟨2026, 3, 1⟩) = some (some ⟨2026, 3, 1⟩) ∧
    beginn (.vorlaeufig true false ⟨2026, 3, 1⟩) = some none ∧
    beginn (.vorlaeufig false true ⟨2026, 3, 1⟩) = some none := by
  decide

end AustrianLawLean.ASVG.VersicherungsBeginn10
