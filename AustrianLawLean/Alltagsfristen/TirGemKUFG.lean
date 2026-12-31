import AustrianLawLean.TirGemKUFG.Fristen
import AustrianLawLean.Alltagsfristen.Uebersicht

/-!
# Fristen für die Übersichtsseiten: Tiroler Gemeindebedienstete (GKUFG 2026), Todesfall

Die Zeilen der Seite site/fristen.md stehen in site/beitraege/fristen/TirGemKUFG.md.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Tiroler Gemeindebedienstete (GKUFG 2026), Todesfall (Zeilen der Übersichtsseite Fristen) | `dauer`, `beginn`, `frei`

namespace AustrianLawLean.Alltagsfristen.TirGemKUFG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.TirGemKUFG.Fristen (rechtzeitig anfallTag)

/-- Die Zeilen. -/
inductive Zeile where
  /-- Witwenbeihilfe und Bestattungskostenbeitrag (§ 24 Abs 4 und 5). -/
  | nachTod
  /-- Rentenantrag früherer Ehegatten, Eltern und Geschwister mit Rückwirkung (§ 47 Abs 2, § 49). -/
  | renteAntrag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .nachTod => .jahre 2
  | .renteAntrag => .monate 3

def beginn : Zeile → Beginn
  | .nachTod => .todVersicherten
  | .renteAntrag => .todVersicherten

def frei : Zeile → Frei
  | .nachTod => .offen
  | .renteAntrag => .offen

/-- Tod am 3. Mai 2027: am 3. Mai 2029 rechtzeitig, am 4. Mai zu spät (ohne Nachsicht). -/
theorem gkufg_nach_tod_zwei_jahre :
    dauer .nachTod = .jahre 2 ∧ rechtzeitig .nachTod ⟨2027, 5, 3⟩ ⟨2029, 5, 3⟩ .nein = .ja ∧
    rechtzeitig .nachTod ⟨2027, 5, 3⟩ ⟨2029, 5, 4⟩ .nein = .nein := by
  decide +kernel

/-- Tod am 15. Jänner 2027: Antrag bis 15. April wirkt ab 1. Februar, am 16. April erst ab 1. Mai. -/
theorem gkufg_rentenantrag_drei_monate :
    dauer .renteAntrag = .monate 3 ∧ anfallTag ⟨2027, 1, 15⟩ ⟨2027, 4, 15⟩ = some ⟨2027, 2, 1⟩ ∧
    anfallTag ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ = some ⟨2027, 5, 1⟩ := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.TirGemKUFG
