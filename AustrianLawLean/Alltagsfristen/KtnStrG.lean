import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.KtnStrG.Bewilligung

/-!
# Fristen aus dem Kärntner Straßengesetz 2017 für die Übersicht (§ 13 K-StrG)

Die Zeile der Fristen-Seite zur Beschwerde gegen eine Straßenbewilligung. Sie gilt für die Umweltorganisationen und
Grundeigentümer nach § 13 Abs 8, denen der Bescheid zwei Wochen nach der Kundmachung als zugestellt gilt (Abs 9). Das Ende rechnet
`KtnStrG.Bewilligung.beschwerdeEnde`.

## Geltungsbeginn

Die Zeile gilt für Kundmachungen ab dem 1. Jänner 2025 (Stand des Moduls `KtnStrG.Bewilligung`); davor rechnet das Modell kein Ende.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Beschwerde gegen eine Kärntner Straßenbewilligung (§ 13 K-StrG) | `ktnstrg_beschwerde_vier_wochen`

namespace AustrianLawLean.Alltagsfristen.KtnStrG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen (Datum)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Beschwerde gegen die Straßenbewilligung (§ 13 Abs 8 und 9). -/
  | ktnStrassenBeschwerde
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .ktnStrassenBeschwerde => .wochen 4

def beginn : Zeile → Beginn
  | .ktnStrassenBeschwerde => .zustellung

def frei : Zeile → Frei
  | .ktnStrassenBeschwerde => .auchHeiligabend

/-- Geltungsbeginn der gerechneten Fassung. -/
def geltungsbeginn : Datum := ⟨2025, 1, 1⟩

/-- Bei Kundmachung am Freitag, 8. Jänner 2027, gilt der Bescheid am 22. Jänner als zugestellt; der 19. Februar ist rechtzeitig, der
20. nicht. Endet die Frist an einem Samstag (Kundmachung 9. Jänner), zählt der folgende Montag noch, der Dienstag nicht. -/
theorem ktnstrg_beschwerde_vier_wochen :
    (AustrianLawLean.KtnStrG.Bewilligung.beschwerdeEnde ⟨2027, 1, 8⟩).map (fun e =>
      (e.rechtzeitig ((dauer .ktnStrassenBeschwerde).ab ⟨2027, 1, 22⟩).toTag, e.rechtzeitig (Datum.toTag ⟨2027, 2, 20⟩))) = some (.ja, .nein) ∧
    (AustrianLawLean.KtnStrG.Bewilligung.beschwerdeEnde ⟨2027, 1, 9⟩).map (fun e =>
      (e.rechtzeitig (Datum.toTag ⟨2027, 2, 22⟩), e.rechtzeitig (Datum.toTag ⟨2027, 2, 23⟩))) = some (.ja, .nein) ∧
    frei .ktnStrassenBeschwerde = .auchHeiligabend ∧
    AustrianLawLean.KtnStrG.Bewilligung.beschwerdeEnde ⟨2024, 12, 31⟩ = none ∧
    (AustrianLawLean.KtnStrG.Bewilligung.beschwerdeEnde geltungsbeginn).isSome = true := by decide +kernel

end AustrianLawLean.Alltagsfristen.KtnStrG
