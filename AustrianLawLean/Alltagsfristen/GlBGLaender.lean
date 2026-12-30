import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirGlBG.Verfahren
import AustrianLawLean.BgldGlBG.Verfahren
import AustrianLawLean.KtnLGlBG.Verfahren

/-!
# Antrag an die Gleichbehandlungskommission (Tirol, Burgenland, Kärnten)

Die Zeilen dieser drei Landesgesetze auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Antrag an die Gleichbehandlungskommission in Tirol, Burgenland und Kärnten (§ 42 Tir. GlBG, § 50 Bgld. GADG, § 56 K-LGlBG) | `glbg_laender_kommissionsantrag`

namespace AustrianLawLean.Alltagsfristen.GlBGLaender

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieser Gesetze. -/
inductive Zeile where
  /-- § 42 Abs 2 Tir. GlBG. -/
  | tirAntrag
  /-- § 50 Abs 4 Bgld. GADG. -/
  | bgldAntrag
  /-- § 56 Abs 4 K-LGlBG. -/
  | ktnAntrag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .tirAntrag => .monate 6
  | .bgldAntrag => .monate 6
  | .ktnAntrag => .jahre 1

def beginn : Zeile → Beginn
  | .tirAntrag | .bgldAntrag | .ktnAntrag => .kenntnisDiskriminierung

def frei : Zeile → Frei
  | .tirAntrag | .bgldAntrag | .ktnAntrag => .auchHeiligabend

/-- Letzter Tag ja, Tag danach nein, mit den Daten aus den Fachmodulen. -/
theorem glbg_laender_kommissionsantrag :
    dauer .tirAntrag = .monate 6 ∧ dauer .bgldAntrag = .monate 6 ∧ dauer .ktnAntrag = .jahre 1 ∧
    AustrianLawLean.TirGlBG.antragKommissionTir .gebot ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    AustrianLawLean.TirGlBG.antragKommissionTir .gebot ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2027, 1, 5⟩ = some .nein ∧
    AustrianLawLean.BgldGlBG.antragKommissionBgld .gebot ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 5⟩ .nein = some .ja ∧
    AustrianLawLean.BgldGlBG.antragKommissionBgld .gebot ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 6⟩ .nein = some .nein ∧
    AustrianLawLean.KtnLGlBG.antragKommissionKtn ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some .ja ∧
    AustrianLawLean.KtnLGlBG.antragKommissionKtn ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.GlBGLaender
