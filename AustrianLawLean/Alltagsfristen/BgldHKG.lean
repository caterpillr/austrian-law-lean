import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BgldHKV.Feuerungsanlagen
import AustrianLawLean.BgldHKV.Maengel

/-!
# Burgenland: Fristen rund um die Heizung (§§ 23, 32 Bgld. HKG)

Zwei Zeilen der Fristen-Seite.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Burgenland, Heizung melden und sanieren (§§ 23, 32 Bgld. HKG) | `bgldhkg_melden_vier_wochen`, `bgldhkg_sanieren_acht_wochen`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.BgldHKG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Meldung einer neuen Feuerungsanlage oder eines Blockheizkraftwerks (nicht Wärmepumpe, Elektroheizung oder Fernwärme). -/
  | heizungMelden
  /-- Sanierung bei Emissionsmangel. -/
  | heizungSanieren
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .heizungMelden => .wochen 4
  | .heizungSanieren => .wochen 8

def beginn : Zeile → Beginn
  | .heizungMelden => .inbetriebnahmeAnlage
  | .heizungSanieren => .behebungsfristBeginn

def frei : Zeile → Frei
  | .heizungMelden => .offen
  | .heizungSanieren => .offen

/-- Vier Wochen ab Inbetriebnahme: am letzten Tag rechtzeitig, am Tag danach nicht. -/
theorem bgldhkg_melden_vier_wochen :
    dauer .heizungMelden = .wochen 4 ∧
    AustrianLawLean.BgldHKV.Feuerungsanlagen.binnenVierWochen ⟨2027, 3, 8⟩ ⟨2027, 4, 5⟩ = .ja ∧
    AustrianLawLean.BgldHKV.Feuerungsanlagen.binnenVierWochen ⟨2027, 3, 8⟩ ⟨2027, 4, 6⟩ = .nein := by
  decide +kernel

/-- Acht Wochen ab Feststellung bei 20 kW: am letzten Tag rechtzeitig, am Tag danach nicht. -/
theorem bgldhkg_sanieren_acht_wochen :
    dauer .heizungSanieren = .wochen 8 ∧
    AustrianLawLean.BgldHKV.Maengel.sanierungRechtzeitig 20000 ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧
    AustrianLawLean.BgldHKV.Maengel.sanierungRechtzeitig 20000 ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.BgldHKG
