import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.BgldRPG.Bausperre
import AustrianLawLean.BgldRPG.Einkaufszentren

/-!
# Fristen aus dem Burgenländischen Raumplanungsgesetz für die Übersicht (§§ 22b, 53 Bgld. RPG 2019)

Die Zeilen der Fristen-Seite. Dauer und Beginn kommen aus `BgldRPG.Bausperre.antragRechtzeitig` (§ 53 Abs 1) und aus
`BgldRPG.Einkaufszentren` (§ 22b Abs 14). Ob das Ende auf einen Werktag rückt, ist nicht sicher.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Entschädigungsantrag und Erlöschen der Einkaufszentren-Bewilligung im Burgenland (§§ 22b, 53 Bgld. RPG 2019) | `bgldrpg_entschaedigung_ein_jahr`

namespace AustrianLawLean.Alltagsfristen.BgldRPG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BgldRPG

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Entschädigungsantrag (§ 53 Abs 1). -/
  | entschaedigungsantrag
  /-- Baubeginn (§ 22b Abs 14 Z 1). -/
  | baubeginnEkz
  /-- Fertigstellung (§ 22b Abs 14 Z 2). -/
  | fertigstellungEkz
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .entschaedigungsantrag => .jahre 1
  | .baubeginnEkz => .jahre 2
  | .fertigstellungEkz => .jahre 5

def beginn : Zeile → Beginn
  | .entschaedigungsantrag => .eintrittEreignis
  | .baubeginnEkz => .rechtskraft
  | .fertigstellungEkz => .beginnMassnahme

def frei : Zeile → Frei
  | .entschaedigungsantrag => .offen
  | .baubeginnEkz => .offen
  | .fertigstellungEkz => .offen

/-- Ein Jahr ab Kundmachung: am Jahrestag rechtzeitig, am Tag danach nicht mehr. -/
theorem bgldrpg_entschaedigung_ein_jahr :
    dauer .entschaedigungsantrag = .jahre 1 ∧
    Bausperre.antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 3, 1⟩ = ja ∧
    Bausperre.antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2028, 3, 2⟩ = nein := by decide +kernel

/-- Zwei Jahre für den Baubeginn ab Rechtskraft, fünf für die Fertigstellung ab Baubeginn. -/
theorem bgldrpg_ekz_zwei_und_fuenf_jahre :
    dauer .baubeginnEkz = .jahre 2 ∧ dauer .fertigstellungEkz = .jahre 5 ∧
    Einkaufszentren.baubeginnRechtzeitig ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ none none = ja ∧
    Einkaufszentren.baubeginnRechtzeitig ⟨2027, 3, 1⟩ ⟨2029, 3, 5⟩ none none = nein ∧
    Einkaufszentren.fertigstellungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ ⟨2032, 6, 1⟩ none none = ja ∧
    Einkaufszentren.fertigstellungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ ⟨2032, 6, 7⟩ none none = nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.BgldRPG
