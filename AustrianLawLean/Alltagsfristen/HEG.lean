import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.HEG.Entschaedigung

/-!
# Meldung von Einkommensänderungen (§ 37 HEG)

Die Zeile dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Einkommensänderungen bei Leistungen nach dem HEG binnen zwei Wochen anzeigen (§ 37 HEG) | `heg_anzeige_zwei_wochen`

namespace AustrianLawLean.Alltagsfristen.HEG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Anzeige der Veränderung der Einkommensverhältnisse (§ 37). -/
  | einkommensaenderung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .einkommensaenderung => .wochen 2

def beginn : Zeile → Beginn
  | .einkommensaenderung => .bekanntwerdenVeraenderung

def frei : Zeile → Frei
  | .einkommensaenderung => .ohneHeiligabend

/-- Kenntnis am 3. März 2017: Die Anzeige am 17. März ist rechtzeitig, am 18. März nicht. -/
theorem heg_anzeige_zwei_wochen :
    dauer .einkommensaenderung = .wochen 2 ∧
    AustrianLawLean.HEG.Entschaedigung.anzeigeRechtzeitig AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht
      AustrianLawLean.Grundlagen.Fristende.argKalender false ⟨2017, 3, 3⟩ ⟨2017, 3, 17⟩ = some ja ∧
    AustrianLawLean.HEG.Entschaedigung.anzeigeRechtzeitig AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht
      AustrianLawLean.Grundlagen.Fristende.argKalender false ⟨2017, 3, 3⟩ ⟨2017, 3, 18⟩ = some nein ∧
    AustrianLawLean.HEG.Entschaedigung.anzeigeRechtzeitig AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht
      AustrianLawLean.Grundlagen.Fristende.argKalender true ⟨2017, 3, 3⟩ ⟨2017, 3, 18⟩ = none := by decide +kernel

end AustrianLawLean.Alltagsfristen.HEG
