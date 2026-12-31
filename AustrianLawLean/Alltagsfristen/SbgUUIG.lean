import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.SbgUIG.Anlagen
import AustrianLawLean.SbgUIG.Umweltschaden

/-!
# Fristen im Salzburger UUIG (§§ 3, 4, 39, 43)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

## Geltungsbeginn

Die Zeilen folgen den Funktionen in `SbgUIG.Anlagen` und `SbgUIG.Umweltschaden`: Vor dem Geltungsbeginn der dort modellierten
Fassungen (Anlagen: 1. Juni 2014, Umweltschäden: 1. Juli 2010) antworten diese mit `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Anzeige, Stellungnahme, Ersatz und Parteistellung nach dem Salzburger UUIG | `sbg_uuig_uebersichtsfristen`

namespace AustrianLawLean.Alltagsfristen.SbgUUIG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- § 3 Abs 2. -/
  | aenderungAnzeige
  /-- § 4 Abs 4 und 7. -/
  | stellungnahme
  /-- § 39 Abs 3. -/
  | duldungErsatz
  /-- § 43 Abs 4 Z 2. -/
  | parteiErklaerung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .aenderungAnzeige => .wochen 4
  | .stellungnahme => .wochen 6
  | .duldungErsatz => .monate 3
  | .parteiErklaerung => .wochen 2

def beginn : Zeile → Beginn
  | .aenderungAnzeige => .rueckwaertsGewollterBeginn
  | .stellungnahme => .eintrittEreignis
  | .duldungErsatz => .kenntnisSchaden
  | .parteiErklaerung => .zustellung

def frei : Zeile → Frei
  | .aenderungAnzeige => .offen
  | .stellungnahme => .auchHeiligabend
  | .duldungErsatz => .offen
  | .parteiErklaerung => .auchHeiligabend

/-- Ein rechtzeitiger und ein verspäteter Tag je Zeile. -/
theorem sbg_uuig_uebersichtsfristen :
    AustrianLawLean.SbgUIG.Anlagen.anzeigeRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 6, 3⟩ = .ja ∧
    AustrianLawLean.SbgUIG.Anlagen.anzeigeRechtzeitig ⟨2026, 7, 1⟩ ⟨2026, 6, 5⟩ = .nein ∧
    AustrianLawLean.SbgUIG.Anlagen.stellungnahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = .ja ∧
    AustrianLawLean.SbgUIG.Anlagen.stellungnahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = .nein ∧
    AustrianLawLean.SbgUIG.Umweltschaden.ersatzRechtzeitig ⟨2024, 3, 16⟩ ⟨2024, 6, 17⟩ = .ja ∧
    AustrianLawLean.SbgUIG.Umweltschaden.ersatzRechtzeitig ⟨2024, 3, 16⟩ ⟨2024, 6, 18⟩ = .nein ∧
    AustrianLawLean.SbgUIG.Umweltschaden.erklaerungRechtzeitig (some ⟨2024, 3, 1⟩) none ⟨2024, 3, 15⟩ = .ja ∧
    AustrianLawLean.SbgUIG.Umweltschaden.erklaerungRechtzeitig (some ⟨2024, 3, 1⟩) none ⟨2024, 3, 16⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.SbgUUIG
