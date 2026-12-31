import AustrianLawLean.BgldWEG.Eintragung
import AustrianLawLean.Alltagsfristen.Uebersicht

/-!
# Fristen für die Übersichtsseiten: Burgenländische Wählerevidenz

Die Zeilen der Seite site/fristen.md stehen in site/beitraege/fristen/BgldWEG.md.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Burgenländische Wählerevidenz (Zeilen der Übersichtsseite Fristen) | `dauer`, `beginn`, `frei`

namespace AustrianLawLean.Alltagsfristen.BgldWEG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.BgldWEG (beschwerdeRechtzeitig)

/-- Die Zeilen. -/
inductive Zeile where
  /-- Beschwerde an das Landesverwaltungsgericht (§ 7 Abs 1). -/
  | beschwerde
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .beschwerde => .wochen 2

def beginn : Zeile → Beginn
  | .beschwerde => .zustellung

def frei : Zeile → Frei
  | .beschwerde => .auchHeiligabend

/-- Zustellung am 1. März 2027: am 15. März rechtzeitig, am 16. März verspätet. -/
theorem bgldweg_beschwerde_zwei_wochen :
    dauer .beschwerde = .wochen 2 ∧ beschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    beschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.BgldWEG
