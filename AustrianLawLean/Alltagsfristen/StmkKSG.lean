import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkKSG.Entschaedigung

/-!
# Steiermärkischer Katastrophenschutz: Entschädigung anmelden (§ 15)

Eine Zeile der Fristen-Seite.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Steiermark, Entschädigung nach Katastropheneinsatz (§ 15 Stmk. KatSchG) | `stmkksg_anmeldung_sechs_monate`

namespace AustrianLawLean.Alltagsfristen.StmkKSG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Anmeldung bei sonstigem Verlust. -/
  | entschaedigungAnmelden
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .entschaedigungAnmelden => .monate 6

def beginn : Zeile → Beginn
  | .entschaedigungAnmelden => .kenntnisEintritt

def frei : Zeile → Frei
  | .entschaedigungAnmelden => .offen

/-- Sechs Monate ab Kenntnis: am letzten Tag rechtzeitig, am Tag danach nicht. -/
theorem stmkksg_anmeldung_sechs_monate :
    dauer .entschaedigungAnmelden = .monate 6 ∧ AustrianLawLean.StmkKSG.Entschaedigung.anmeldung ⟨2010, 6, 1⟩ ⟨2010, 12, 1⟩ = .ja ∧
    AustrianLawLean.StmkKSG.Entschaedigung.anmeldung ⟨2010, 6, 1⟩ ⟨2010, 12, 2⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.StmkKSG
