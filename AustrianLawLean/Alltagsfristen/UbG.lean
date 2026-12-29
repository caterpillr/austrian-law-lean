import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.UbG.Kontrolle
import AustrianLawLean.UbG.Ueberpruefung

/-!
# Fristen aus dem UbG für die Übersicht (§§ 28, 38a UbG)

Zwei Zeilen: Rekurs gegen den Beschluss über die Unterbringung (§ 28 Abs 1, 14 Tage, `UbG.Kontrolle.rekurs`) und die nachträgliche Überprüfung (§ 38a Abs 1, drei Jahre ab dem
Ende der Unterbringung, `UbG.Ueberpruefung.innerhalbDreiJahre`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Rekurs und nachträgliche Prüfung der Unterbringung (§§ 28, 38a UbG) | `ubg_fristen_uebersicht`

namespace AustrianLawLean.Alltagsfristen.UbG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Rekurs gegen „zulässig“ (§ 28 Abs 1). -/
  | rekurs
  /-- Nachträgliche Überprüfung (§ 38a Abs 1). -/
  | nachpruefung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .rekurs => .tage 14
  | .nachpruefung => .jahre 3

def beginn : Zeile → Beginn
  | .rekurs => .zustellung
  | .nachpruefung => .endeUnterbringung

def frei : Zeile → Frei
  | .rekurs => .ohneHeiligabend
  | .nachpruefung => .nichtErfasst

theorem ubg_fristen_uebersicht :
    (dauer .rekurs).zahl = 14 ∧
    AustrianLawLean.UbG.Kontrolle.rekurs .patient .zulaessig 100 = .bis (AustrianLawLean.UbG.Fristen.fristendeTage 100 14) ∧
    (dauer .nachpruefung).zahl = 3 ∧
    AustrianLawLean.UbG.Ueberpruefung.innerhalbDreiJahre (some ⟨2024, 3, 4⟩) ⟨2027, 3, 4⟩ = true ∧
    AustrianLawLean.UbG.Ueberpruefung.innerhalbDreiJahre (some ⟨2024, 3, 4⟩) ⟨2027, 3, 8⟩ = false := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.UbG
