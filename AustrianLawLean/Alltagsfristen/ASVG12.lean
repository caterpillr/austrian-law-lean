import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.ASVG.Auszahlung104

/-!
# Fristen aus dem ASVG für die Übersicht (§ 102 ASVG)

Die Zeilen der Fristen-Seite zum Verfall von Leistungen. Dauer und Beginn kommen aus `ASVG.Auszahlung104`. Ob das Ende auf einen Werktag rückt, sagt
die Bestimmung nicht; die Zeilen lassen es offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Verfall von Leistungen der Krankenversicherung, Kostenerstattung und Pensionsraten (§ 102 ASVG) | `asvg_verfall_uebersicht`

namespace AustrianLawLean.Alltagsfristen.ASVG12

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Pakets. -/
inductive Zeile where
  /-- Leistungen der Krankenversicherung (§ 102 Abs 1). -/
  | kvLeistung
  /-- Kostenerstattung und Kostenzuschuss (§ 102 Abs 2). -/
  | kostenerstattung
  /-- Fällige Rate einer Rente oder Pension (§ 102 Abs 3). -/
  | pensionsrate
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .kvLeistung => .jahre 2
  | .kostenerstattung => .monate 42
  | .pensionsrate => .jahre 1

def beginn : Zeile → Beginn
  | .kvLeistung => .eintrittEreignis
  | .kostenerstattung => .leistungOderAufwand
  | .pensionsrate => .faelligkeit

def frei : Zeile → Frei
  | .kvLeistung => .offen
  | .kostenerstattung => .offen
  | .pensionsrate => .offen

/-- Die Enden der drei Fristen an je einem Beispiel: am Stichtag rechtzeitig, am Tag danach nicht. -/
theorem asvg_verfall_uebersicht :
    dauer .kvLeistung = .jahre 2 ∧ dauer .kostenerstattung = .monate 42 ∧ dauer .pensionsrate = .jahre 1 ∧
    AustrianLawLean.ASVG.Auszahlung104.kvRechtzeitig ⟨2027, 2, 3⟩ none ⟨2029, 2, 6⟩ = nein ∧
    AustrianLawLean.ASVG.Auszahlung104.erstattungRechtzeitig ⟨2027, 1, 4⟩ none ⟨2030, 7, 4⟩ = ja ∧
    AustrianLawLean.ASVG.Auszahlung104.erstattungRechtzeitig ⟨2027, 1, 4⟩ none ⟨2030, 7, 5⟩ = nein ∧
    AustrianLawLean.ASVG.Auszahlung104.rateNichtVerfallen ⟨2027, 3, 1⟩ 0 ⟨2028, 3, 1⟩ = ja ∧
    AustrianLawLean.ASVG.Auszahlung104.rateNichtVerfallen ⟨2027, 3, 1⟩ 0 ⟨2028, 3, 2⟩ = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.ASVG12
