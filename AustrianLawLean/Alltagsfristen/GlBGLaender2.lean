import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.OoeGlBG.Fristen
import AustrianLawLean.SbgGlBG.Fristen
import AustrianLawLean.StmkLGlBG.Fristen

/-!
# Diskriminierung bei Bewerbung oder Aufstieg im Landesdienst (Oberösterreich, Salzburg, Steiermark)

Die Zeilen dieser drei Landesgesetze auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Ansprüche wegen Diskriminierung bei Bewerbung oder Aufstieg in Oberösterreich, Salzburg und der Steiermark (§ 19 Abs 1 Oö. GlBG 2021, § 20 Abs 1 Sbg. GlBG, § 27 Abs 1 StLGBG 2023) | `glbg_laender2_ooe`, `glbg_laender2_sbg`, `glbg_laender2_stmk`

namespace AustrianLawLean.Alltagsfristen.GlBGLaender2

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieser Gesetze. -/
inductive Zeile where
  /-- § 19 Abs 1 Satz 1 und 2 Oö. GlBG 2021: schriftlich beim Dienstgeber. -/
  | ooeAufforderung
  /-- § 20 Abs 1 Z 1 Sbg. GlBG: Klage. -/
  | sbgKlage
  /-- § 27 Abs 1 StLGBG 2023: Klage. -/
  | stmkKlage
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .ooeAufforderung => .monate 3
  | .sbgKlage => .monate 9
  | .stmkKlage => .monate 6

def beginn : Zeile → Beginn
  | .ooeAufforderung | .sbgKlage => .kenntnisAblehnung
  | .stmkKlage => .zustellung

def frei : Zeile → Frei
  | .ooeAufforderung | .sbgKlage | .stmkKlage => .offen

/-- Oberösterreich, ohne Hemmung: letzter Tag ja, Tag danach nein. -/
theorem glbg_laender2_ooe :
    dauer .ooeAufforderung = .monate 3 ∧
    AustrianLawLean.OoeGlBG.Fristen.rechtzeitigMitHemmung .dienstgeberDreiMonate ⟨2027, 3, 2⟩ ⟨2027, 6, 2⟩ .nein = .ja ∧
    AustrianLawLean.OoeGlBG.Fristen.rechtzeitigMitHemmung .dienstgeberDreiMonate ⟨2027, 3, 2⟩ ⟨2027, 6, 3⟩ .nein = .nein := by
  decide +kernel

/-- Salzburg, ohne Hemmung: letzter Tag ja, Tag danach nein. -/
theorem glbg_laender2_sbg :
    dauer .sbgKlage = .monate 9 ∧
    AustrianLawLean.SbgGlBG.Fristen.rechtzeitigMitHemmung
      (AustrianLawLean.SbgGlBG.Fristen.neunMonate ⟨2027, 3, 2⟩) ⟨2027, 12, 2⟩ .nein = .ja ∧
    AustrianLawLean.SbgGlBG.Fristen.rechtzeitigMitHemmung
      (AustrianLawLean.SbgGlBG.Fristen.neunMonate ⟨2027, 3, 2⟩) ⟨2027, 12, 3⟩ .nein = .nein := by
  decide +kernel

/-- Steiermark, ohne Hemmung: letzter Tag ja, Tag danach nein. -/
theorem glbg_laender2_stmk :
    dauer .stmkKlage = .monate 6 ∧
    AustrianLawLean.StmkLGlBG.Fristen.bewerberFrist ⟨2027, 3, 2⟩ = some ⟨2027, 9, 2⟩ ∧
    AustrianLawLean.StmkLGlBG.Fristen.rechtzeitigMitHemmung ⟨2027, 9, 2⟩ ⟨2027, 9, 2⟩ .nein = .ja ∧
    AustrianLawLean.StmkLGlBG.Fristen.rechtzeitigMitHemmung ⟨2027, 9, 2⟩ ⟨2027, 9, 3⟩ .nein = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.GlBGLaender2
