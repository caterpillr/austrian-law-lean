import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BKUVG.KvBehandlung

/-!
# Fristen aus dem Beamten-Kranken- und Unfallversicherungsgesetz für die Übersicht (§ 63 Abs 4 B-KUVG)

Die Zeile der Fristen-Seite: Behandlungsbeitrag binnen eines Monats nach der Vorschreibung bezahlen, sonst 10 v. H. Zuschlag.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Behandlungsbeitrag nach dem B-KUVG (§ 63 Abs 4 B-KUVG) | `bkuvg_behandlungsbeitrag_ein_monat`

namespace AustrianLawLean.Alltagsfristen.BKUVG3

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Behandlungsbeitrag bezahlen (§ 63 Abs 4 Satz 7). -/
  | behandlungsbeitrag
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .behandlungsbeitrag => .monate 1

def beginn : Zeile → Beginn
  | .behandlungsbeitrag => .zustellung

def frei : Zeile → Frei
  | .behandlungsbeitrag => .offen

/-- Ein Monat ab der Vorschreibung: am Endtag ohne, am Tag danach mit Zuschlag. -/
theorem bkuvg_behandlungsbeitrag_ein_monat :
    dauer .behandlungsbeitrag = .monate 1 ∧
    AustrianLawLean.BKUVG.KvBehandlung.behandlungsbeitragBeiZahlung 2000 ⟨2027, 3, 10⟩ ⟨2027, 4, 10⟩ = 2000 ∧
    AustrianLawLean.BKUVG.KvBehandlung.behandlungsbeitragBeiZahlung 2000 ⟨2027, 3, 10⟩ ⟨2027, 4, 11⟩ = 2200 := by decide

end AustrianLawLean.Alltagsfristen.BKUVG3
