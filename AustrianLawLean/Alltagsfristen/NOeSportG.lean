import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.NOeSportG.Fortbetrieb

/-!
# NÖ Sportgesetz: Fortbetrieb einer Schischule anzeigen (§ 20)

Eine Zeile der Fristen-Seite.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Niederösterreich, Fortbetrieb einer Schischule (§ 20 NÖ Sportgesetz) | `noe_sport_fortbetrieb_zwei_monate`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.NOeSportG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Anzeige des Fortbetriebs nach dem Tod des Schischulbetreibers. -/
  | fortbetriebAnzeigen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .fortbetriebAnzeigen => .monate 2

def beginn : Zeile → Beginn
  | .fortbetriebAnzeigen => .todVersicherten

def frei : Zeile → Frei
  | .fortbetriebAnzeigen => .auchHeiligabend

/-- Zwei Monate ab dem Tod (3. März 2026, der 3. Mai ist ein Sonntag): am 4. Mai rechtzeitig, am 5. Mai nicht. -/
theorem noe_sport_fortbetrieb_zwei_monate :
    dauer .fortbetriebAnzeigen = .monate 2 ∧
    AustrianLawLean.NOeSportG.Fortbetrieb.fortbetriebsanzeigeRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 5, 4⟩ = .ja ∧
    AustrianLawLean.NOeSportG.Fortbetrieb.fortbetriebsanzeigeRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 5, 5⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.NOeSportG
