import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.HEG.Entschaedigung

/-!
# Versehrtenrente und Einkommensänderungen (§§ 1, 37 HEG)

Die Zeilen dieses Gesetzes auf der Seite Fristen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Antrag auf Versehrtenrente binnen zwei Jahren und Einkommensänderungen bei Leistungen nach dem HEG binnen zwei Wochen anzeigen (§§ 1, 37 HEG) | `heg_rentenantrag_zwei_jahre`, `heg_anzeige_zwei_wochen`

namespace AustrianLawLean.Alltagsfristen.HEG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf Versehrtenrente (§ 1 Abs 7 Satz 4). -/
  | rentenantrag
  /-- Anzeige der Veränderung der Einkommensverhältnisse (§ 37). -/
  | einkommensaenderung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .rentenantrag => .jahre 2
  | .einkommensaenderung => .wochen 2

def beginn : Zeile → Beginn
  | .rentenantrag => .eintrittEreignis
  | .einkommensaenderung => .bekanntwerdenVeraenderung

def frei : Zeile → Frei
  | .rentenantrag => .offen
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

/-- Schädigung am 10. März 2017: Ein Antrag am 8. März 2019 wahrt die zwei Jahre (frühestens April 2017), einer am 12. März führt
zum Beginn im April 2019. -/
theorem heg_rentenantrag_zwei_jahre :
    dauer .rentenantrag = .jahre 2 ∧
    AustrianLawLean.HEG.Entschaedigung.rentenbeginnMonat AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht
      AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2017, 3, 10⟩ ⟨2019, 3, 8⟩ = some (2017, 4) ∧
    AustrianLawLean.HEG.Entschaedigung.rentenbeginnMonat AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht
      AustrianLawLean.Grundlagen.Fristende.argKalender ⟨2017, 3, 10⟩ ⟨2019, 3, 12⟩ = some (2019, 4) := by decide +kernel

end AustrianLawLean.Alltagsfristen.HEG
