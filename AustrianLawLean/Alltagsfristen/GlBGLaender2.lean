import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.OoeGlBG.Fristen
import AustrianLawLean.SbgGlBG.Fristen
import AustrianLawLean.StmkLGlBG.Fristen

/-!
# Diskriminierung bei Bewerbung oder Aufstieg im Landesdienst (Oberösterreich, Salzburg, Steiermark)

Die Zeilen dieser drei Landesgesetze auf der Seite Fristen: Geltendmachung oder Klage, Anfechtung einer Kündigung, Antrag
provisorischer Beamtinnen und Beamter und Antrag an die Gleichbehandlungskommission.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Ansprüche wegen Diskriminierung bei Bewerbung oder Aufstieg in Oberösterreich, Salzburg und der Steiermark (§§ 19, 24 Oö. GlBG 2021, §§ 20, 36 Sbg. GlBG, §§ 27, 40 StLGBG 2023) | `glbg_laender2_ooe`, `glbg_laender2_anfechtung`, `glbg_laender2_kommission`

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
  /-- § 19 Abs 1 Satz 4 Oö. GlBG 2021: Anfechtung einer Kündigung bei Gericht. -/
  | ooeAnfechtung
  /-- § 20 Abs 1 Z 2 Sbg. GlBG: Anfechtung bei Gericht. -/
  | sbgAnfechtung
  /-- § 27 Abs 4 StLGBG 2023: Anfechtung bei Gericht. -/
  | stmkAnfechtung
  /-- § 19 Abs 4 Satz 1 Oö. GlBG 2021: Antrag provisorischer Beamter bei der Dienstbehörde. -/
  | ooeProvisorisch
  /-- § 20 Abs 3 Satz 1 Sbg. GlBG: Antrag provisorischer Beamter bei der Dienstbehörde. -/
  | sbgProvisorisch
  /-- § 27 Abs 5 StLGBG 2023: Antrag provisorischer Beamter bei der Dienstbehörde. -/
  | stmkProvisorisch
  /-- § 24 Abs 4 Oö. GlBG 2021: Antrag an die Gleichbehandlungskommission. -/
  | ooeKommission
  /-- § 36 Abs 4 Sbg. GlBG: Antrag an die Gleichbehandlungskommission. -/
  | sbgKommission
  /-- § 40 Abs 6 StLGBG 2023: Antrag an die Gleichbehandlungskommission. -/
  | stmkKommission
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .ooeAufforderung => .monate 3
  | .sbgKlage => .monate 9
  | .stmkKlage => .monate 6
  | .ooeAnfechtung | .sbgAnfechtung | .stmkAnfechtung => .tage 14
  | .ooeProvisorisch | .sbgProvisorisch | .stmkProvisorisch => .tage 14
  | .ooeKommission => .monate 3
  | .sbgKommission | .stmkKommission => .monate 6

def beginn : Zeile → Beginn
  | .ooeAufforderung => .eintrittOderKenntnis
  | .sbgKlage => .kenntnisAblehnung
  | .stmkKlage => .zustellung
  | .ooeAnfechtung | .sbgAnfechtung | .stmkAnfechtung => .zugangBeendigung
  | .ooeProvisorisch | .sbgProvisorisch => .kenntnisKuendigung
  | .stmkProvisorisch => .zustellung
  | .ooeKommission | .sbgKommission | .stmkKommission => .kenntnisDiskriminierung

def frei : Zeile → Frei
  | .ooeAufforderung | .sbgKlage | .stmkKlage => .offen
  | .ooeAnfechtung | .sbgAnfechtung | .stmkAnfechtung => .offen
  | .ooeProvisorisch | .sbgProvisorisch | .stmkProvisorisch => .offen
  | .ooeKommission | .sbgKommission | .stmkKommission => .offen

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

/-- Anfechtung einer Kündigung bei Gericht, Zugang am 15. Jänner 2027: am 29. Jänner rechtzeitig, am 30. ohne Hemmung nicht. -/
theorem glbg_laender2_anfechtung :
    dauer .ooeAnfechtung = .tage 14 ∧ dauer .sbgAnfechtung = .tage 14 ∧ dauer .stmkAnfechtung = .tage 14 ∧
    AustrianLawLean.OoeGlBG.Fristen.rechtzeitigMitHemmung .anfechtung14Tage ⟨2027, 1, 15⟩ ⟨2027, 1, 29⟩ .nein = .ja ∧
    AustrianLawLean.OoeGlBG.Fristen.rechtzeitigMitHemmung .anfechtung14Tage ⟨2027, 1, 15⟩ ⟨2027, 1, 30⟩ .nein = .nein ∧
    AustrianLawLean.SbgGlBG.Fristen.vierzehnTage ⟨2027, 1, 15⟩ = ⟨2027, 1, 29⟩ ∧
    AustrianLawLean.StmkLGlBG.Fristen.anfechtung14Tage ⟨2027, 1, 15⟩ = ⟨2027, 1, 29⟩ := by
  decide +kernel

/-- Antrag provisorischer Beamtinnen und Beamter bei der Dienstbehörde: 14 Tage. -/
theorem glbg_laender2_provisorisch :
    dauer .ooeProvisorisch = .tage 14 ∧ dauer .sbgProvisorisch = .tage 14 ∧ dauer .stmkProvisorisch = .tage 14 ∧
    AustrianLawLean.OoeGlBG.Fristen.endeVon .provisorischAntrag14Tage ⟨2027, 1, 15⟩ = ⟨2027, 1, 29⟩ ∧
    AustrianLawLean.SbgGlBG.Fristen.vierzehnTage ⟨2027, 1, 15⟩ = ⟨2027, 1, 29⟩ ∧
    AustrianLawLean.StmkLGlBG.Fristen.provisorischAntrag14Tage ⟨2027, 1, 15⟩ = ⟨2027, 1, 29⟩ := by
  decide +kernel

/-- Antrag an die Gleichbehandlungskommission: in Oberösterreich drei, in Salzburg und der Steiermark sechs Monate. -/
theorem glbg_laender2_kommission :
    dauer .ooeKommission = .monate 3 ∧ dauer .sbgKommission = .monate 6 ∧ dauer .stmkKommission = .monate 6 ∧
    AustrianLawLean.OoeGlBG.Fristen.endeVon .kommissionDreiMonate ⟨2027, 2, 1⟩ = ⟨2027, 5, 1⟩ ∧
    AustrianLawLean.SbgGlBG.Fristen.gutachtenAntragFrist .diskriminierung ⟨2027, 2, 1⟩ = ⟨2027, 8, 1⟩ ∧
    AustrianLawLean.StmkLGlBG.Fristen.gutachtenAntragFrist .diskriminierung ⟨2027, 2, 1⟩ = ⟨2027, 8, 1⟩ := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.GlBGLaender2
