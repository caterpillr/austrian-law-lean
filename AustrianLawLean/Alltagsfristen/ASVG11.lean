import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.ASVG.AusgleichszulageFeststellung
import AustrianLawLean.ASVG.Ueberweisungsbetrag308

/-!
# Fristen zu Ausgleichszulage und Erstattungsbetrag für die Übersicht (§§ 296, 298, 311, 312 ASVG)

Die Zeilen der Fristen-Seite, aus `ASVG.AusgleichszulageFeststellung` und `ASVG.Ueberweisungsbetrag308`. Ob der
31. März an einem freien Tag rückt, bleibt offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Jahresausgleich der Ausgleichszulage bis 31. März (§ 296 ASVG) | `asvg_frist_jahresausgleich`

namespace AustrianLawLean.Alltagsfristen.ASVG11

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Pakets. -/
inductive Zeile where
  /-- Jahresausgleich der Ausgleichszulage (§ 296 Abs 5). -/
  | jahresausgleichAz
  /-- Erstattungsbetrag zurückzahlen, solange die Monate erst ab dem 61. Monat zählen (§§ 311, 312). -/
  | rueckzahlungBis61
  /-- Erstattungsbetrag zurückzahlen, wenn die Monate früher zählen (§ 312 Abs 1). -/
  | rueckzahlung18
  /-- Aufforderung zur Meldung bei der Ausgleichszulage (§ 298 Abs 2). -/
  | azMeldeaufforderung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .jahresausgleichAz => .monate 3
  | .rueckzahlungBis61 => .monate 60
  | .rueckzahlung18 => .monate 18
  | .azMeldeaufforderung => .monate 2

def beginn : Zeile → Beginn
  | .jahresausgleichAz => .eintrittEreignis
  | .rueckzahlungBis61 | .rueckzahlung18 => .ausscheiden
  | .azMeldeaufforderung => .zustellung

def frei : Zeile → Frei
  | .jahresausgleichAz => .offen
  | .rueckzahlungBis61 | .rueckzahlung18 | .azMeldeaufforderung => .offen

/-- Drei Monate nach dem Jahresende, bis 31. März; der 1. April ist zu spät. -/
theorem asvg_frist_jahresausgleich :
    dauer .jahresausgleichAz = .monate 3 ∧
    AustrianLawLean.ASVG.AusgleichszulageFeststellung.jahresausgleichRechtzeitig 2027 ⟨2028, 3, 31⟩ = ja ∧
    AustrianLawLean.ASVG.AusgleichszulageFeststellung.jahresausgleichRechtzeitig 2027 ⟨2028, 4, 1⟩ = nein := by decide +kernel

/-- Die Rückzahlung läuft in der Regel bis zum 61. Monat (mindestens 60 Monate nach dem Ausscheiden), sonst 18 Monate. -/
theorem asvg_frist_rueckzahlung :
    dauer .rueckzahlungBis61 = .monate 60 ∧ dauer .rueckzahlung18 = .monate 18 ∧
    AustrianLawLean.ASVG.Ueberweisungsbetrag308.rueckzahlungsfrist ⟨2027, 1, 15⟩ ⟨2099, 1, 1⟩ false false =
      .bisLeistungswirksam ⟨2032, 2, 1⟩ ∧
    AustrianLawLean.ASVG.Ueberweisungsbetrag308.rueckzahlungsfrist ⟨2027, 1, 15⟩ ⟨2028, 6, 1⟩ false false =
      .achtzehnMonate ⟨2028, 7, 15⟩ := by decide +kernel

/-- Zwei Monate ab Zustellung der Aufforderung. -/
theorem asvg_frist_meldeaufforderung :
    dauer .azMeldeaufforderung = .monate 2 ∧
    AustrianLawLean.ASVG.AusgleichszulageFeststellung.meldefristEnde ⟨2027, 1, 15⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.ASVG11
