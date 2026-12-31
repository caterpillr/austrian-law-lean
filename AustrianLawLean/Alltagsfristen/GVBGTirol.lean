import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirGVBG.Ueberstundenpauschale
import AustrianLawLean.TirGVBG.Wohnungsdienst

/-!
# Fristen aus dem Tiroler G-VBG 2012 für die Übersicht (§§ 135 Abs 6, 21a Abs 3)

Die Zeilen der Fristen-Seite: Ansuchen um die Alternativberechnung der Überstundenzuschlagspauschale und Auflösung der
Vereinbarung über Dienstleistung in der Wohnung. Die Verschiebung am freien Tag beim Ansuchen ist eine Anwendung (siehe
`TirGVBG.Ueberstundenpauschale`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Ansuchen um die Alternativberechnung (§ 135 Abs 6) und Auflösung des Dienstes in der Wohnung (§ 21a Abs 3 G-VBG 2012 Tirol) | `gvbg_tirol_alternativberechnung_zwei_monate`, `gvbg_tirol_wohnungsdienst_zwei_wochen`

namespace AustrianLawLean.Alltagsfristen.GVBGTirol

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.TirGVBG.Ueberstundenpauschale (ansuchenBis ansuchenRechtzeitig)
open AustrianLawLean.TirGVBG.Wohnungsdienst (wirksamZum)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Alternativberechnung zur Überstundenzuschlagspauschale (§ 135 Abs 6). -/
  | alternativberechnung
  /-- Auflösung der Dienstleistung in der Wohnung (§ 21a Abs 3). -/
  | wohnungsdienstAufloesen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .alternativberechnung => .monate 2
  | .wohnungsdienstAufloesen => .wochen 2

def beginn : Zeile → Beginn
  | .alternativberechnung => .eintrittEreignis
  | .wohnungsdienstAufloesen => .zugangKuendigung

def frei : Zeile → Frei
  | .alternativberechnung => .ohneHeiligabend
  | .wohnungsdienstAufloesen => .keine

/-- Erstes Quartal 2027: Ende 31. Mai, am 1. Juni zu spät. -/
theorem gvbg_tirol_alternativberechnung_zwei_monate :
    dauer .alternativberechnung = .monate 2 ∧ ansuchenBis 2027 1 = some ⟨2027, 5, 31⟩ ∧
    ansuchenRechtzeitig 2027 1 ⟨2027, 5, 31⟩ = some .ja ∧ ansuchenRechtzeitig 2027 1 ⟨2027, 6, 1⟩ = some .nein := by
  decide +kernel

/-- Zugang am 17. Jänner 2027 wirkt zum 31. Jänner, am 18. Jänner erst zum 28. Februar (einem Sonntag). -/
theorem gvbg_tirol_wohnungsdienst_zwei_wochen :
    dauer .wohnungsdienstAufloesen = .wochen 2 ∧ wirksamZum ⟨2027, 1, 17⟩ = ⟨2027, 1, 31⟩ ∧
    wirksamZum ⟨2027, 1, 18⟩ = ⟨2027, 2, 28⟩ := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.GVBGTirol
