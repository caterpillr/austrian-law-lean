import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.EAG.Investitionszuschuss

/-!
# Fristen aus dem Erneuerbaren-Ausbau-Gesetz für die Übersicht (§ 56a Abs 7 EAG)

Die Zeile der Fristen-Seite zum Antrag auf den Investitionszuschuss für Stromspeicher. Dauer und Beginn kommen aus `EAG.Investitionszuschuss.speicherAntragBis`. Ob die Frist auf einen
Werktag rückt, sagt das EAG nicht; die Seite führt sie als nicht rückend (vorsichtige Lesart).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Stromspeicher-Zuschuss binnen zwölf Monaten nach Inbetriebnahme (§ 56a EAG) | `eag_speicher_antrag_binnen_zwoelf_monaten`

namespace AustrianLawLean.Alltagsfristen.EAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Antrag auf den Zuschuss für den Stromspeicher (§ 56a Abs 7 Satz 2). -/
  | speicherZuschuss
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .speicherZuschuss => .monate 12

def beginn : Zeile → Beginn
  | .speicherZuschuss => .eintrittEreignis

def frei : Zeile → Frei
  | .speicherZuschuss => .keine

set_option maxRecDepth 16384 in
/-- Zwölf Monate ab Inbetriebnahme des Speichers. -/
theorem eag_speicher_antrag_binnen_zwoelf_monaten :
    dauer .speicherZuschuss = .monate 12 ∧
    AustrianLawLean.EAG.Investitionszuschuss.speicherAntragBis AustrianLawLean.EAG.Investitionszuschuss.beispielSpeicher = some ⟨2028, 8, 1⟩ := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.EAG
