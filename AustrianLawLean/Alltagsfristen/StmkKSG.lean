import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.StmkKSG.Entschaedigung
import AustrianLawLean.StmkKSG.Notfallplaene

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
  /-- Informationen für den externen Notfallplan (§ 8 Abs 4). -/
  | informationenLiefern
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .entschaedigungAnmelden => .monate 6
  | .informationenLiefern => .monate 3

def beginn : Zeile → Beginn
  | .entschaedigungAnmelden => .kenntnisEintritt
  | .informationenLiefern => .rueckwaertsBetriebsbeginn

def frei : Zeile → Frei
  | .entschaedigungAnmelden => .offen
  | .informationenLiefern => .offen

/-- Sechs Monate ab Kenntnis: am letzten Tag rechtzeitig, am Tag danach nicht. -/
theorem stmkksg_anmeldung_sechs_monate :
    dauer .entschaedigungAnmelden = .monate 6 ∧ AustrianLawLean.StmkKSG.Entschaedigung.anmeldung ⟨2010, 6, 1⟩ ⟨2010, 12, 1⟩ = .ja ∧
    AustrianLawLean.StmkKSG.Entschaedigung.anmeldung ⟨2010, 6, 1⟩ ⟨2010, 12, 2⟩ = .nein := by
  decide +kernel

/-- Inbetriebnahme am 15. Juni 2027: Lieferung am 15. März rechtzeitig, am 16. März nicht. -/
theorem stmkksg_informationen_drei_monate :
    dauer .informationenLiefern = .monate 3 ∧
    AustrianLawLean.StmkKSG.Notfallplaene.informationenRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧
    AustrianLawLean.StmkKSG.Notfallplaene.informationenRechtzeitig ⟨2027, 6, 15⟩ ⟨2027, 3, 16⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.StmkKSG
