import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.TirFeldSchG.Feldschutz

/-!
# Frist aus dem Tiroler Feldschutzgesetz für die Übersicht (§ 7 Abs 4 lit a)

Die Zeile der Fristen-Seite zum Beseitigungsauftrag gegen eine Aufforstung an der Grenze. Gerechnet in vollendeten Monaten durch
`TirFeldSchG.Feldschutz.auftragAusgeschlossen`; das Fristende nach dem Kalender rechnet das Modell nicht.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Tirol, Beseitigungsauftrag nur vor Ablauf von fünf Jahren (§ 7 FSchG) | `tirfschg_auftrag_fuenf_jahre`

namespace AustrianLawLean.Alltagsfristen.TirFeldSchG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Auftrag zur Beseitigung der Aufforstung (§ 7 Abs 4 lit a). -/
  | tirAufforstung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .tirAufforstung => .jahre 5

def beginn : Zeile → Beginn
  | .tirAufforstung => .eintrittEreignis

def frei : Zeile → Frei
  | .tirAufforstung => .nichtErfasst

/-- Nach 59 vollendeten Monaten ist der Auftrag noch möglich, nach 60 nicht mehr. -/
theorem tirfschg_auftrag_fuenf_jahre :
    dauer .tirAufforstung = .jahre 5 ∧
    AustrianLawLean.TirFeldSchG.Feldschutz.auftragAusgeschlossen ⟨2027, 1, 1⟩
      { AustrianLawLean.TirFeldSchG.Feldschutz.musterBewuchsstand with aufforstungMonate := some 59 } = some false ∧
    AustrianLawLean.TirFeldSchG.Feldschutz.auftragAusgeschlossen ⟨2027, 1, 1⟩
      { AustrianLawLean.TirFeldSchG.Feldschutz.musterBewuchsstand with aufforstungMonate := some (12 * (dauer .tirAufforstung).zahl) }
        = some true := by decide +kernel

end AustrianLawLean.Alltagsfristen.TirFeldSchG
