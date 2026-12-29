import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.VbgLDBG.Fristen

/-!
# Fristen aus dem Vorarlberger Landes-Dienstleistungs- und Berufsrechtsgesetz für die Übersicht (§ 10 Abs 4 Vbg. LDBG)

Die Zeile der Fristen-Seite zum Bescheidbegehren nach der Bestätigung. Am Wochenende rückt das Ende auf den nächsten Werktag; für den 24. Dezember gehen die Regeln auseinander: offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Bescheid nach der Bestätigung der Genehmigungsfiktion verlangen (§ 10 Abs 4 Vbg. LDBG) | `vbgldbg_bescheid_vier_wochen`

namespace AustrianLawLean.Alltagsfristen.VbgLDBG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Bescheid über die Genehmigungsfiktion (§ 10 Abs 4). -/
  | bescheidBegehren
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .bescheidBegehren => .wochen 4

def beginn : Zeile → Beginn
  | .bescheidBegehren => .zustellung

def frei : Zeile → Frei
  | .bescheidBegehren => .offen

/-- Vier Wochen ab Zustellung: am letzten Tag rechtzeitig, am Tag danach nicht; fällt das Ende auf den 24. Dezember, bleibt der nächste Werktag offen. -/
theorem vbgldbg_bescheid_vier_wochen :
    AustrianLawLean.VbgLDBG.bescheidbegehrenRechtzeitig ⟨2026, 3, 2⟩ ((dauer .bescheidBegehren).ab ⟨2026, 3, 2⟩) = some .ja ∧
    AustrianLawLean.VbgLDBG.bescheidbegehrenRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein ∧
    AustrianLawLean.VbgLDBG.bescheidbegehrenRechtzeitig ⟨2026, 11, 26⟩ ⟨2026, 12, 28⟩ = some .offen := by decide +kernel

end AustrianLawLean.Alltagsfristen.VbgLDBG
