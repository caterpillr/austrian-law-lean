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
  /-- § 23 Abs 3 und 7 Tir. GlBG, § 32 Abs 2 und 7 Bgld. GADG, § 32 Abs 2 Z 1 und § 33 Abs 3 Z 1 K-LGlBG: beruflicher Aufstieg. -/
  | laenderAufstieg
  /-- § 23 Abs 8 Tir. GlBG, § 32 Abs 8 Bgld. GADG, § 33 Abs 3 Z 2 K-LGlBG: Kündigung im provisorischen Dienstverhältnis. -/
  | laenderProvisorisch
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .tirAntrag => .monate 6
  | .bgldAntrag => .monate 6
  | .ktnAntrag => .jahre 1
  | .laenderAufstieg => .monate 6
  | .laenderProvisorisch => .tage 14

def beginn : Zeile → Beginn
  | .tirAntrag | .bgldAntrag | .ktnAntrag => .kenntnisDiskriminierung
  | .laenderAufstieg => .kenntnisAblehnung
  | .laenderProvisorisch => .kenntnisKuendigung

def frei : Zeile → Frei
  | .tirAntrag | .bgldAntrag | .ktnAntrag => .auchHeiligabend
  | .laenderAufstieg | .laenderProvisorisch => .offen

/-- Letzter Tag ja, Tag danach nein, mit den Daten aus den Fachmodulen. -/
theorem glbg_laender_kommissionsantrag :
    dauer .tirAntrag = .monate 6 ∧ dauer .bgldAntrag = .monate 6 ∧ dauer .ktnAntrag = .jahre 1 ∧
    AustrianLawLean.TirGlBG.antragKommissionTir .gebot ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    AustrianLawLean.TirGlBG.antragKommissionTir .gebot ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2027, 1, 5⟩ = some .nein ∧
    AustrianLawLean.BgldGlBG.antragKommissionBgld .gebot ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 5⟩ .nein = some .ja ∧
    AustrianLawLean.BgldGlBG.antragKommissionBgld .gebot ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 6⟩ .nein = some .nein ∧
    AustrianLawLean.KtnLGlBG.antragKommissionKtn false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = some .ja ∧
    AustrianLawLean.KtnLGlBG.antragKommissionKtn false ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = some .nein := by decide +kernel

/-- Beruflicher Aufstieg (Vertragsbedienstete, die Beamtenfrist ist dieselbe): sechs Monate, mit den Daten aus den Fachmodulen. -/
theorem glbg_laender_aufstieg :
    dauer .laenderAufstieg = .monate 6 ∧
    AustrianLawLean.TirGlBG.vertragAufstiegRechtzeitigTir ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ .nein = some .ja ∧
    AustrianLawLean.TirGlBG.vertragAufstiegRechtzeitigTir ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 2⟩ .nein = some .nein ∧
    AustrianLawLean.BgldGlBG.vertragAufstiegRechtzeitigBgld ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 5⟩ .nein = some .ja ∧
    AustrianLawLean.BgldGlBG.vertragAufstiegRechtzeitigBgld ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 6⟩ .nein = some .nein ∧
    AustrianLawLean.KtnLGlBG.vertragAufstiegRechtzeitigKtn ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 9, 2⟩ .nein = some .ja ∧
    AustrianLawLean.KtnLGlBG.vertragAufstiegRechtzeitigKtn ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ .nein = some .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.GlBGLaender
