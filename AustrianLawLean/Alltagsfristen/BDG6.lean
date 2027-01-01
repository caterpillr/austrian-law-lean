import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BDG.LehrerLeitung

/-!
# Fristen der Bundeslehrpersonen für die Übersicht (§§ 207d, 207h BDG)

Die Zeilen der Fristen-Seite: Bewerbung um eine schulische Leitung und Antrag auf Einrechnung früherer Leitungszeiten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Bewerbung um eine Schulleitung, Antrag auf Einrechnung von Leitungszeiten (§§ 207d, 207h BDG) | `bdg_frist_leitung_bewerbung`, `bdg_frist_leitung_einrechnung`

namespace AustrianLawLean.Alltagsfristen.BDG6

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.BDG

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Bewerbung um eine leitende Funktion (§ 207d). -/
  | leitungBewerbung
  /-- Antrag auf Einrechnung früherer Leitungszeiten (§ 207h Abs 1). -/
  | leitungEinrechnung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .leitungBewerbung => .monate 1
  | .leitungEinrechnung => .jahre 2

def beginn : Zeile → Beginn
  | .leitungBewerbung => .bekanntgabe
  | .leitungEinrechnung => .wirksamkeitBestimmung

def frei : Zeile → Frei
  | .leitungBewerbung | .leitungEinrechnung => .offen

/-- Bewerbung binnen eines Monats ab Ausschreibung. -/
theorem bdg_frist_leitung_bewerbung :
    dauer .leitungBewerbung = .monate 1 ∧ LehrerLeitung.leitungsbewerbungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 0 = .ja ∧
    LehrerLeitung.leitungsbewerbungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ 0 = .nein := by decide +kernel

/-- Einrechnungsantrag bis zwei Jahre nach Wirksamkeit der Ernennung. -/
theorem bdg_frist_leitung_einrechnung :
    dauer .leitungEinrechnung = .jahre 2 ∧ LehrerLeitung.einrechnungsantragRechtzeitig ⟨2027, 2, 1⟩ ⟨2029, 2, 1⟩ = .ja ∧
    LehrerLeitung.einrechnungsantragRechtzeitig ⟨2027, 2, 1⟩ ⟨2029, 2, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.BDG6
