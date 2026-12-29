import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.ASVG.Auszahlung104
import AustrianLawLean.ASVG.Verwirkung88

/-!
# Fristen aus dem ASVG für die Übersicht (§§ 85, 86, 102 ASVG)

Die Zeilen der Fristen-Seite zum Verfall und Anfall von Leistungen. Dauer und Beginn kommen aus `ASVG.Auszahlung104` und `ASVG.Verwirkung88`. Ob das Ende auf einen Werktag rückt, sagt
die Bestimmung nicht; die Zeilen lassen es offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Verfall von Leistungen der Krankenversicherung, Kostenerstattung und Pensionsraten, Dienstleistungsschecks und Antrag in der Unfallversicherung (§§ 85, 86, 102 ASVG) | `asvg_verfall_uebersicht`, `asvg_anfall_uebersicht`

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
  /-- Dienstleistungsschecks an die ÖGK (§ 85 Abs 2). -/
  | dienstleistungsscheck
  /-- Antrag oder Unfallmeldung in der Unfallversicherung (§ 86 Abs 4). -/
  | unfallantrag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .kvLeistung => .jahre 2
  | .kostenerstattung => .monate 42
  | .pensionsrate => .jahre 1
  | .dienstleistungsscheck => .monate 1
  | .unfallantrag => .jahre 2

def beginn : Zeile → Beginn
  | .kvLeistung => .eintrittEreignis
  | .kostenerstattung => .leistungOderAufwand
  | .pensionsrate => .faelligkeit
  | .dienstleistungsscheck => .ablaufBeitragsmonat
  | .unfallantrag => .arbeitsunfall

def frei : Zeile → Frei
  | .kvLeistung => .offen
  | .kostenerstattung => .offen
  | .pensionsrate => .offen
  | .dienstleistungsscheck => .offen
  | .unfallantrag => .offen

/-- Die Enden der drei Fristen an je einem Beispiel: am Stichtag rechtzeitig, am Tag danach nicht. -/
theorem asvg_verfall_uebersicht :
    dauer .kvLeistung = .jahre 2 ∧ dauer .kostenerstattung = .monate 42 ∧ dauer .pensionsrate = .jahre 1 ∧
    AustrianLawLean.ASVG.Auszahlung104.kvRechtzeitig ⟨2027, 2, 3⟩ none ⟨2029, 2, 6⟩ = nein ∧
    AustrianLawLean.ASVG.Auszahlung104.erstattungRechtzeitig ⟨2027, 1, 4⟩ none ⟨2030, 7, 4⟩ = ja ∧
    AustrianLawLean.ASVG.Auszahlung104.erstattungRechtzeitig ⟨2027, 1, 4⟩ none ⟨2030, 7, 5⟩ = nein ∧
    AustrianLawLean.ASVG.Auszahlung104.rateNichtVerfallen ⟨2027, 3, 1⟩ 0 ⟨2028, 3, 1⟩ = ja ∧
    AustrianLawLean.ASVG.Auszahlung104.rateNichtVerfallen ⟨2027, 3, 1⟩ 0 ⟨2028, 3, 2⟩ = nein := by decide +kernel

/-- Die Fristen der §§ 85 und 86: am Ende rechtzeitig, danach nicht. -/
theorem asvg_anfall_uebersicht :
    dauer .dienstleistungsscheck = .monate 1 ∧ dauer .unfallantrag = .jahre 2 ∧
    AustrianLawLean.ASVG.Verwirkung88.scheckHindert 10 11 nein = nein ∧ AustrianLawLean.ASVG.Verwirkung88.scheckHindert 10 12 nein = ja ∧
    AustrianLawLean.ASVG.Verwirkung88.innerhalbZweiJahren ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ = ja ∧
    AustrianLawLean.ASVG.Verwirkung88.innerhalbZweiJahren ⟨2027, 3, 1⟩ ⟨2029, 3, 2⟩ = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.ASVG12
