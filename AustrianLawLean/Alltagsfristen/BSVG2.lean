import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BSVG.Grundlage
import AustrianLawLean.BSVG.Eintreibung

/-!
# Fristen aus dem BSVG für die Übersicht (§§ 23, 34, 40)

Zeilen der Fristen-Seite zu den Beiträgen der Bäuerinnen und Bauern. Dauer und Beginn stammen aus `BSVG.Grundlage` und
`BSVG.Eintreibung`. Ob ein Fristende an einem freien Tag rückt, ist offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Option, Mahnung und Rückforderung bei den Bauernbeiträgen (§§ 23, 34, 40 BSVG) | `bsvg2_option_frist`, `bsvg2_mahnung_frist`, `bsvg2_rueckforderung_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.BSVG2

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Beitragsgrundlage nach Einkommensteuerbescheid beantragen (§ 23 Abs 1a). -/
  | bsvgOptionAntrag
  /-- Nach der Mahnung zahlen (§ 34 Abs 2). -/
  | bsvgMahnungZahlen
  /-- Zu Ungebühr entrichtete Beiträge zurückfordern (§ 40 Abs 1). -/
  | bsvgBeitraegeZurueck
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bsvgOptionAntrag => .monate 4
  | .bsvgMahnungZahlen => .wochen 2
  | .bsvgBeitraegeZurueck => .jahre 5

def beginn : Zeile → Beginn
  | .bsvgOptionAntrag => .jahresende
  | .bsvgMahnungZahlen => .zustellung
  | .bsvgBeitraegeZurueck => .zahlungBeitraege

def frei : Zeile → Frei
  | .bsvgOptionAntrag => .offen
  | .bsvgMahnungZahlen => .offen
  | .bsvgBeitraegeZurueck => .offen

/-- Vier Monate nach Ende des Beitragsjahres, also bis 30. April. -/
theorem bsvg2_option_frist :
    dauer .bsvgOptionAntrag = .monate 4 ∧
    AustrianLawLean.BSVG.Grundlage.optionAntragRechtzeitig 2026 ⟨2027, 4, 30⟩ = .ja ∧
    AustrianLawLean.BSVG.Grundlage.optionAntragRechtzeitig 2026 ⟨2027, 5, 10⟩ = .nein := by decide +kernel

/-- Zwei Wochen ab Zustellung der Mahnung. -/
theorem bsvg2_mahnung_frist :
    dauer .bsvgMahnungZahlen = .wochen 2 ∧
    AustrianLawLean.BSVG.Eintreibung.zahlungInMahnfrist (AustrianLawLean.Grundlagen.Fristende.argKalender .offen)
      ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = .ja ∧
    AustrianLawLean.BSVG.Eintreibung.zahlungInMahnfrist (AustrianLawLean.Grundlagen.Fristende.argKalender .offen)
      ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = .nein := by decide +kernel

/-- Fünf Jahre ab der Zahlung. -/
theorem bsvg2_rueckforderung_frist :
    dauer .bsvgBeitraegeZurueck = .jahre 5 ∧
    AustrianLawLean.BSVG.Eintreibung.rueckforderbar .ja .nein ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ ⟨2021, 6, 1⟩ none
      ⟨2026, 6, 1⟩ = .ja ∧
    AustrianLawLean.BSVG.Eintreibung.rueckforderbar .ja .nein ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ ⟨2021, 6, 1⟩ none
      ⟨2026, 6, 10⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.BSVG2
