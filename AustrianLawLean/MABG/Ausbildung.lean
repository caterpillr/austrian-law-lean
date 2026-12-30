import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Mindestumfang der Ausbildungen in den medizinischen Assistenzberufen (§§ 20, 21 Medizinische Assistenzberufe-Gesetz)

Fassung: RIS, geltende Fassung am 29. Dezember 2026. Medizinische Assistenzberufe-Gesetz (MABG), Gesetzesnummer `20007997`.
Dokumentnummern: § 20 `NOR40142493`, § 21 `NOR40142494` (beide in Kraft seit 1. 1. 2013; das RIS führt keine frühere Fassung). Übergangsrecht: § 35 `NOR40142508`, § 35a
`NOR40161787`, § 35b `NOR40161788` (§§ 35a und 35b seit 25. 4. 2014).

Zitate (am 29. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 20 Abs 1 (Desinfektionsassistenz):** „Die Ausbildung in der Desinfektionsassistenz umfasst mindestens 650 Stunden, wobei
  mindestens die Hälfte auf die praktische Ausbildung und mindestens ein Drittel auf die theoretische Ausbildung zu entfallen hat.“
  Dieselbe Formel in Abs 2 bis 7 für: Gipsassistenz 650, Laborassistenz 1 300, Obduktionsassistenz 650, Operationsassistenz 1 100,
  Ordinationsassistenz 650, Röntgenassistenz 1 300 Stunden.
* **§ 21 Abs 1:** „Die Ausbildung in der medizinischen Fachassistenz umfasst 1. die erfolgreiche Absolvierung von Ausbildungen gemäß
  Abs. 2 sowie 2. die Erstellung einer Fachbereichsarbeit im Gesamtausmaß von mindestens 2500 Stunden.“ Die Worte „im
  Gesamtausmaß von mindestens 2500 Stunden“ sind im RIS der Schlussteil des Absatzes nach beiden Ziffern.
* **§ 35 Abs 6:** „Die Ausbildung in der medizinischen Fachassistenz von Personen gemäß Abs. 1 bis 5 umfasst 1. mindestens zwei
  weitere Ausbildungen in medizinischen Assistenzberufen sowie 2. eine Fachbereichsarbeit gemäß § 21 Abs. 1 Z 2 nach den
  Bestimmungen dieses Bundesgesetzes.“ Nach § 35a Abs 3 und § 35b Abs 3 gilt das auch für die dort Genannten.
* **§ 21 Abs 2:** „Ausbildungen, die zur medizinischen Fachassistenz führen, sind: 1. mindestens drei Ausbildungen in medizinischen
  Assistenzberufen gemäß § 20 oder 2. eine Ausbildung in der Pflegehilfe gemäß GuKG oder als medizinische/r Masseur/in gemäß MMHmG
  sowie mindestens eine Ausbildung in einem medizinischen Assistenzberuf gemäß § 20.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§§ 20 und 21 gelten seit 1. 1. 2013 unverändert (RIS: keine ältere Fassung). Das Gesetz selbst ist mit diesem Tag in Kraft getreten;
die Funktionen gelten für Ausbildungen, die danach beginnen (`stichtag` ist der Beginn). Sanitätshilfsdienstausbildungen, die nach
§ 35 Abs 5 noch bis 31. 12. 2013 nach altem Recht begonnen wurden, fallen nicht darunter.

## Rechtsprechung

Abgefragt am 29. Dezember 2026: `ris.py judikatur "MABG §20"` bei Vwgh, je als Rechtssatz und als Entscheidungstext: 0 Treffer. Titelsuche ‚Medizinische Assistenzberufe-Gesetz‘ bei Vwgh, Lvwg und Vfgh: kein Rechtssatz. Zu den Stundenzahlen (§ 20) und der Fachassistenz (§ 21) keine Entscheidung, die eine Lesart trägt oder widerlegt.

## Lesarten

* **Bezugsgröße der Hälfte und des Drittels:** „mindestens die Hälfte auf die praktische Ausbildung“ wird am Gesamtausmaß der
  Ausbildung gemessen, nicht an der Summe der beiden Teile (*Lesart*). Gibt es Stunden außerhalb beider Teile, ändert das
  die Grenze nicht; das Modell rechnet die Grenze am Gesamtausmaß.
* **2 500 Stunden:** Als Schlussteil des Abs 1 bezieht sich das Gesamtausmaß auf die ganze Ausbildung (Ausbildungen und
  Fachbereichsarbeit), nicht auf die Arbeit allein (*Lesart* nach dem Aufbau des Absatzes).
* **Personen nach §§ 35 bis 35b:** Ob für sie auch die 2 500 Stunden gelten und ob ihnen daneben der Weg über Pflegehilfe oder
  Masseur offensteht, sagt § 35 Abs 6 nicht; das Modell gibt dort `offen`.
* **Unmögliche Angaben:** Sind praktische und theoretische Stunden zusammen mehr als das Gesamtausmaß, gibt `umfangAm` `offen`.

## Befunde

* **Drei Bedingungen zugleich (`umfang_drei_bedingungen`):** Mindeststunden, Hälfte praktisch und Drittel theoretisch.
* **Drittelgrenze bei 1 300 Stunden (`drittel_grenze_laborassistenz`):** 434 theoretische Stunden genügen, 433 nicht.
* **Fachassistenz (`fachassistenz_2500`):** Unter 2 500 Stunden Gesamtausmaß oder ohne Fachbereichsarbeit liefert das Modell nie `ja`.

## Nicht modelliert

* @nicht-modelliert 20007997/p35a/abs1: Berechtigung zur Ordinationsassistenz aus früheren Seminaren (Antrag).
* @nicht-modelliert 20007997/p35a/abs2: Antragsfrist bis 30. 6. 2015 (abgelaufen).
* @nicht-modelliert 20007997/p35b/abs1: Berechtigung aus der Sanitätsausbildung im Bundesheer (Antrag).
* @nicht-modelliert 20007997/p35b/abs2: Antragsfrist bis 30. 6. 2015 (abgelaufen).
* @nicht-modelliert 20007997/p20/abs8: Anordnung und Anleitung in der praktischen Ausbildung (kein Rechenwert).
* Inhalt der Fachbereichsarbeit und Prüfungen.
* Schulen (§ 22), Lehrgänge, Bewilligung durch den Landeshauptmann, berufliche Erstausbildung,
  Ausbildung im Dienstverhältnis, Ausbildungsverordnung.
* Ausbildung in der Operationstechnischen Assistenz (eigener Beruf; Dauer und Stunden in `MABG.Ergaenzung`).
* Das Gesetz nennt die Pflegehilfe nach dem GuKG und die Ausbildung zum medizinischen Masseur nach dem MMHmG nur als Verweis; deren
  Stunden sind hier nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 20, 21 und 35 Abs 6 Medizinische Assistenzberufe-Gesetz | `umfang_drei_bedingungen`, `drittel_grenze_laborassistenz`, `fachassistenz_2500`

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen

namespace AustrianLawLean.MABG.Ausbildung

/-- Die Assistenzberufe des § 20 Abs 1 bis 7. -/
inductive Beruf where
  | desinfektion
  | gips
  | labor
  | obduktion
  | operation
  | ordination
  | roentgen
  deriving DecidableEq, Repr

/-- @key 20007997/p20

§ 20 Abs 1 bis 7: Mindeststunden des Gesamtausmaßes. -/
def mindestStunden : Beruf → Nat
  | .desinfektion => 650
  | .gips => 650
  | .labor => 1300
  | .obduktion => 650
  | .operation => 1100
  | .ordination => 650
  | .roentgen => 1300

/-- § 20 Abs 1 bis 7: „mindestens die Hälfte auf die praktische Ausbildung“, gemessen am Gesamtausmaß
(`2 · praktisch ≥ gesamt`). -/
def praxisGenug (gesamt praktisch : Nat) : Bool := decide (gesamt ≤ 2 * praktisch)

/-- § 20 Abs 1 bis 7: „mindestens ein Drittel auf die theoretische Ausbildung“ (`3 · theoretisch ≥ gesamt`). -/
def theorieGenug (gesamt theoretisch : Nat) : Bool := decide (gesamt ≤ 3 * theoretisch)

/-- § 20 Abs 1 bis 7 insgesamt: Mindeststunden, Hälfte praktisch und Drittel theoretisch, alle drei zugleich. -/
def umfangOK (b : Beruf) (gesamt praktisch theoretisch : Nat) : Bool :=
  decide (mindestStunden b ≤ gesamt) && praxisGenug gesamt praktisch && theorieGenug gesamt theoretisch

/-- Inkrafttreten der §§ 20 und 21 (1. 1. 2013, erste Fassung laut RIS). -/
def fassungAb : Datum := ⟨2013, 1, 1⟩

/-- Der Umfang zu einem Stichtag (`stichtag` ist der **Beginn** der Ausbildung; eine nach § 35 Abs 5 bis 31. 12. 2013 begonnene
Sanitätshilfsdienstausbildung nach altem Recht fällt nicht darunter): vor dem 1. 1. 2013 und bei unmöglichen Angaben `offen`. -/
def umfangAm (stichtag : Datum) (b : Beruf) (gesamt praktisch theoretisch : Nat) : Wertung :=
  if Datum.le fassungAb stichtag ∧ praktisch + theoretisch ≤ gesamt then ofBool (umfangOK b gesamt praktisch theoretisch)
  else offen

/-- Vor dem Inkrafttreten gibt das Modell kein „ja“ und kein „nein“ aus. -/
theorem vor_2013_offen (d : Datum) (b : Beruf) (g p t : Nat) (h : Datum.lt d fassungAb = true) :
    umfangAm d b g p t = offen := by
  simp [umfangAm, Datum.le_eq_false_of_lt fassungAb d h]

/-- Grenze des Inkrafttretens: am 31. 12. 2012 offen, am 1. 1. 2013 die Rechnung. -/
example : umfangAm ⟨2012, 12, 31⟩ .labor 1300 650 434 = offen ∧ umfangAm ⟨2013, 1, 1⟩ .labor 1300 650 434 = ja := by
  decide

/-- Unmögliche Angaben (650 + 651 > 1 300) und die Grenze der Hälfte (650 ja, 649 nein). -/
example : umfangAm ⟨2026, 12, 29⟩ .labor 1300 650 651 = offen ∧ umfangAm ⟨2026, 12, 29⟩ .labor 1300 649 434 = nein := by
  decide

/-- Ausgewiesen (folgt aus der Definition). Befund `umfang_drei_bedingungen`: Ein bestandener Umfang erfüllt alle drei Bedingungen (notwendige Richtung). -/
theorem umfang_drei_bedingungen (b : Beruf) (g p t : Nat) (h : umfangOK b g p t = true) :
    mindestStunden b ≤ g ∧ g ≤ 2 * p ∧ g ≤ 3 * t := by
  simp only [umfangOK, praxisGenug, theorieGenug, Bool.and_eq_true, decide_eq_true_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩

/-- Grenze der Drittelregel bei 1 300 Stunden (Labor- und Röntgenassistenz): 434 theoretische Stunden genügen, 433 nicht. -/
theorem drittel_grenze_laborassistenz :
    umfangOK .labor 1300 650 434 = true ∧ umfangOK .labor 1300 650 433 = false := by decide

/-- Grenze der Stundenzahl der Laborassistenz: 1 300 genügen, 1 299 nicht (bei sonst passenden Anteilen). -/
theorem mindeststunden_grenze_labor :
    umfangOK .labor 1300 650 434 = true ∧ umfangOK .labor 1299 650 434 = false := by decide

/-- Angaben zur Fachassistenz. -/
structure Fachassistenz where
  /-- Zahl der Ausbildungen in Assistenzberufen nach § 20; bei Personen nach §§ 35 bis 35b nur die **weiteren**. -/
  assistenzAusbildungen : Nat
  /-- § 21 Abs 2 Z 2: Ausbildung in der Pflegehilfe oder als medizinischer Masseur. -/
  pflegeOderMasseur : Bool
  /-- § 21 Abs 1 Z 2: Fachbereichsarbeit erstellt. -/
  fachbereichsarbeit : Bool
  /-- § 21 Abs 1, Schlussteil: Gesamtausmaß der Ausbildung in Stunden. -/
  gesamtStunden : Nat
  /-- § 35 Abs 1 bis 5, § 35a, § 35b: Berechtigung aus dem früheren Sanitätshilfsdienst (oder gleichgestellt). -/
  nachSanitaetshilfsdienst : Bool

/-- § 21 Abs 2: drei Ausbildungen, oder Pflegehilfe beziehungsweise Masseur und mindestens eine. -/
def ausbildungenNach21 (f : Fachassistenz) : Bool :=
  decide (3 ≤ f.assistenzAusbildungen) || (f.pflegeOderMasseur && decide (1 ≤ f.assistenzAusbildungen))

/-- @key 20007997/p21
@key 20007997/p35a/abs3
@key 20007997/p35b/abs3

§ 21 Abs 1 und 2, für Personen nach §§ 35 bis 35b mit § 35 Abs 6 (mindestens zwei weitere Ausbildungen). -/
def fachassistenzW (f : Fachassistenz) : Wertung :=
  if f.fachbereichsarbeit = false then nein
  else if f.nachSanitaetshilfsdienst then
    if 2 ≤ f.assistenzAusbildungen then
      if 2500 ≤ f.gesamtStunden then ja else offen
    else if f.pflegeOderMasseur && decide (1 ≤ f.assistenzAusbildungen) then offen
    else nein
  else ofBool (ausbildungenNach21 f && decide (2500 ≤ f.gesamtStunden))

/-- Muster: drei Assistenzausbildungen, Arbeit erstellt, 2 500 Stunden. -/
def musterFachassistenz : Fachassistenz :=
  { assistenzAusbildungen := 3, pflegeOderMasseur := false, fachbereichsarbeit := true, gesamtStunden := 2500,
    nachSanitaetshilfsdienst := false }

example : fachassistenzW musterFachassistenz = ja := by decide
example : fachassistenzW { musterFachassistenz with assistenzAusbildungen := 2 } = nein ∧
    fachassistenzW { musterFachassistenz with assistenzAusbildungen := 1, pflegeOderMasseur := true } = ja ∧
    fachassistenzW { musterFachassistenz with assistenzAusbildungen := 0, pflegeOderMasseur := true } = nein := by decide
example : fachassistenzW { musterFachassistenz with assistenzAusbildungen := 2, nachSanitaetshilfsdienst := true } = ja ∧
    fachassistenzW { musterFachassistenz with assistenzAusbildungen := 2, nachSanitaetshilfsdienst := true, gesamtStunden := 2499 } = offen ∧
    fachassistenzW { musterFachassistenz with assistenzAusbildungen := 1, nachSanitaetshilfsdienst := true } = nein ∧
    fachassistenzW { musterFachassistenz with assistenzAusbildungen := 1, nachSanitaetshilfsdienst := true, pflegeOderMasseur := true } = offen := by
  decide

/-- Ohne die 2 500 Stunden Gesamtausmaß oder ohne Fachbereichsarbeit liefert das Modell für die Fachassistenz nie `ja`. -/
theorem fachassistenz_2500 (f : Fachassistenz) (h : f.gesamtStunden < 2500 ∨ f.fachbereichsarbeit = false) :
    fachassistenzW f ≠ ja := by
  have hs : f.fachbereichsarbeit = true → decide (2500 ≤ f.gesamtStunden) = false := by
    intro ha; cases h with
    | inl h => exact decide_eq_false (by omega)
    | inr h => simp [ha] at h
  unfold fachassistenzW
  cases ha : f.fachbereichsarbeit
  · simp
  · have h2 : ¬ 2500 ≤ f.gesamtStunden := of_decide_eq_false (hs ha)
    by_cases hn : f.nachSanitaetshilfsdienst = true <;> by_cases h3 : 2 ≤ f.assistenzAusbildungen <;>
      by_cases h4 : (f.pflegeOderMasseur && decide (1 ≤ f.assistenzAusbildungen)) = true <;>
      simp [hn, h2, h3, h4, ofBool]

example : fachassistenzW { musterFachassistenz with gesamtStunden := 2499 } ≠ ja :=
  fachassistenz_2500 _ (.inl (by decide))

end AustrianLawLean.MABG.Ausbildung
