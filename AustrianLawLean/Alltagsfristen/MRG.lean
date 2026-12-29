import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.MRG.Abloese
import AustrianLawLean.MRG.Eintritt

/-!
# Fristen aus dem Mietrechtsgesetz für die Übersicht (§§ 14, 27 Abs 3 MRG)

Die Zeilen der Fristen-Seite zur Rückforderung verbotener Zahlungen beim Einzug und zur Ablehnung des Eintritts nach dem Tod des Mieters (§ 14 Abs 2 Satz 1 MRG). Die Dauer der ersten kommt aus
`MRG.Abloese.verjaehrungJahre`; die Frist beginnt mit der Zahlung (OGH RS0034454). Die 14 Tage der zweiten sind die von `MRG.Eintritt.verzichtFristEnde`.
Hemmung (§ 27 Abs 3 Satz 4: Verfahren über die Mietzinshöhe), Unterbrechung und die Verschiebung am Wochenende rechnet das Modell nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: verbotene Ablöse zehn Jahre lang zurückfordern und den Eintritt nach dem Tod binnen 14 Tagen ablehnen (§§ 14, 27 MRG) | `mrg_abloese_zehn_jahre`, `mrg_eintritt_vierzehn_tage`

namespace AustrianLawLean.Alltagsfristen.MRG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen (Datum)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Rückforderung entgegen § 27 Abs 1 geleisteter Zahlungen. -/
  | abloeseZurueck
  /-- Ablehnung des Eintritts nach dem Tod des Mieters. -/
  | eintrittAblehnen
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .abloeseZurueck => .jahre 10
  | .eintrittAblehnen => .tage 14

def beginn : Zeile → Beginn
  | .abloeseZurueck => .eintrittEreignis
  | .eintrittAblehnen => .todVersicherten

def frei : Zeile → Frei
  | .abloeseZurueck => .offen
  | .eintrittAblehnen => .offen

/-- Die Dauer der Zeile ist die des Modells; bis zum zehnten Jahrestag der Zahlung ist der Anspruch nicht verjährt, am Tag danach schon (Beispiel: Zahlung am 3. März 2026). -/
theorem mrg_abloese_zehn_jahre :
    dauer .abloeseZurueck = .jahre (AustrianLawLean.MRG.Abloese.verjaehrungJahre true) ∧
    AustrianLawLean.MRG.Abloese.rueckforderungVerjaehrt27 ⟨2026, 3, 3⟩ ⟨2036, 3, 3⟩ = false ∧
    AustrianLawLean.MRG.Abloese.rueckforderungVerjaehrt27 ⟨2026, 3, 3⟩ ⟨2036, 3, 4⟩ = true := by decide +kernel

/-- Die Dauer der zweiten Zeile ist die des Modells: Tod am 3. März 2027, letzter Tag der 17. März. -/
theorem mrg_eintritt_vierzehn_tage :
    dauer .eintrittAblehnen = .tage 14 ∧
    AustrianLawLean.MRG.Eintritt.verzichtFristEnde ⟨2027, 3, 3⟩ = ⟨2027, 3, 17⟩ := by decide +kernel

end AustrianLawLean.Alltagsfristen.MRG
