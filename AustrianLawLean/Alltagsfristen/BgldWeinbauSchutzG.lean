import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BgldWeinbauSchutzG.Weinbaukulturen

/-!
# Fristen aus dem Burgenländischen Weinbaukulturenschutz für die Übersicht

Zeile der Fristen-Seite: Anzeige geeigneter Netze bis 1. August für den ermäßigten Beitrag (§ 8 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Netzanzeige Burgenland | `bgld_weinbau_netzanzeige_bis_august`

namespace AustrianLawLean.Alltagsfristen.BgldWeinbauSchutzG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Anzeige der Netze bei der Gemeinde. -/
  | bgldNetzAnzeige
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bgldNetzAnzeige => .monate 7

def beginn : Zeile → Beginn
  | .bgldNetzAnzeige => .stichtag

/-- Ob ein freier letzter Tag das Ende verschiebt, sagt die Tabelle nicht sicher. -/
def frei : Zeile → Frei
  | .bgldNetzAnzeige => .offen

/-- Anzeige bis 1. August (2027 ein Sonntag, daher bis Montag) ermäßigt den Beitrag, danach nicht. -/
theorem bgld_weinbau_netzanzeige_bis_august :
    dauer .bgldNetzAnzeige = .monate 7 ∧
    AustrianLawLean.BgldWeinbauSchutzG.Weinbaukulturen.beitrag ⟨2020, 4, 1⟩ ⟨2027, 8, 10⟩ true (some ⟨2027, 8, 2⟩) = some .ermaessigt ∧
    AustrianLawLean.BgldWeinbauSchutzG.Weinbaukulturen.beitrag ⟨2020, 4, 1⟩ ⟨2027, 8, 10⟩ true (some ⟨2027, 8, 3⟩) = some .voll := by decide +kernel

end AustrianLawLean.Alltagsfristen.BgldWeinbauSchutzG
