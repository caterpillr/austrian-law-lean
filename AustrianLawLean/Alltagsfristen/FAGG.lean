import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.FAGG.Verbraucherkauf

/-!
# Fristen aus dem FAGG für die Übersicht (§ 15 Abs 1 FAGG)

Die Zeile der Fristen-Seite: Ware nach dem Rücktritt zurückschicken. Dauer und Beginn kommen aus `FAGG.Verbraucherkauf.rueckabwicklungEnde` und `rueckstellungGewahrt`; die Verschiebung an freien Tagen
rechnet das Modell nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Ware nach Rücktritt binnen 14 Tagen zurückschicken (§ 15 FAGG) | `fagg_ruecksendung_vierzehn_tage`

namespace AustrianLawLean.Alltagsfristen.FAGG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Ware zurückschicken (§ 15 Abs 1). -/
  | ruecksendung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .ruecksendung => .tage 14

def beginn : Zeile → Beginn
  | .ruecksendung => .eintrittEreignis

def frei : Zeile → Frei
  | .ruecksendung => .nichtErfasst

/-- Am 14. Tag ab der Erklärung abgesendet genügt, am 15. Tag nicht mehr. -/
theorem fagg_ruecksendung_vierzehn_tage (e : Nat) :
    dauer .ruecksendung = .tage 14 ∧
    AustrianLawLean.FAGG.Verbraucherkauf.rueckabwicklungEnde e = e + (dauer .ruecksendung).zahl ∧
    AustrianLawLean.FAGG.Verbraucherkauf.rueckstellungGewahrt false e (e + 14) = true ∧
    AustrianLawLean.FAGG.Verbraucherkauf.rueckstellungGewahrt false e (e + 15) = false := by
  refine ⟨rfl, rfl, ?_, ?_⟩ <;> simp [AustrianLawLean.FAGG.Verbraucherkauf.rueckstellungGewahrt, AustrianLawLean.FAGG.Verbraucherkauf.rueckabwicklungEnde] <;> omega

end AustrianLawLean.Alltagsfristen.FAGG
