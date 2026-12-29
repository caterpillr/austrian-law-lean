import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.MRG.Abloese

/-!
# Fristen aus dem Mietrechtsgesetz für die Übersicht (§ 27 Abs 3 MRG)

Die Zeile der Fristen-Seite zur Rückforderung verbotener Zahlungen beim Einzug. Die Dauer kommt aus `MRG.Abloese.verjaehrungJahre`; die Frist beginnt mit der Zahlung (OGH RS0034454).
Hemmung (§ 27 Abs 3 Satz 4: Verfahren über die Mietzinshöhe), Unterbrechung und die Verschiebung am Wochenende rechnet das Modell nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: verbotene Ablöse zehn Jahre lang zurückfordern (§ 27 Abs 3 MRG) | `mrg_abloese_zehn_jahre`

namespace AustrianLawLean.Alltagsfristen.MRG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen (Datum)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Rückforderung entgegen § 27 Abs 1 geleisteter Zahlungen. -/
  | abloeseZurueck
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .abloeseZurueck => .jahre 10

def beginn : Zeile → Beginn
  | .abloeseZurueck => .eintrittEreignis

def frei : Zeile → Frei
  | .abloeseZurueck => .offen

/-- Die Dauer der Zeile ist die des Modells; bis zum zehnten Jahrestag der Zahlung ist der Anspruch nicht verjährt, am Tag danach schon (Beispiel: Zahlung am 3. März 2026). -/
theorem mrg_abloese_zehn_jahre :
    dauer .abloeseZurueck = .jahre (AustrianLawLean.MRG.Abloese.verjaehrungJahre true) ∧
    AustrianLawLean.MRG.Abloese.rueckforderungVerjaehrt27 ⟨2026, 3, 3⟩ ⟨2036, 3, 3⟩ = false ∧
    AustrianLawLean.MRG.Abloese.rueckforderungVerjaehrt27 ⟨2026, 3, 3⟩ ⟨2036, 3, 4⟩ = true := by decide +kernel

end AustrianLawLean.Alltagsfristen.MRG
