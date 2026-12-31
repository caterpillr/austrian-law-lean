import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.HDG.Rechtsmittel
import AustrianLawLean.HDG.Verjaehrung

/-!
# Fristen des Heeresdisziplinargesetzes 2014 für die Übersicht (§§ 65, 66, 82 HDG)

Die längeren Fristen für den Miliz- und Reservestand stehen im Anlass der Zeile und in den Beispielen.

## Geltungsbeginn

Einspruch und Beschwerde: für Entscheidungen vor dem 22. Jänner 2014 `offen`. Überprüfung nach § 82 Abs 6: gerechnet
ab 9. Juli 2019, davor `offen`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Einspruch und Beschwerde im Disziplinarverfahren beim Bundesheer, Überprüfung einer im Einsatz verhängten Disziplinarstrafe (HDG §§ 65, 66, 82 Abs 6) | `hdg_einspruch_frist`, `hdg_beschwerde_frist`, `hdg_ueberpruefung_vier_wochen`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.HDG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Einspruch gegen eine Disziplinarverfügung (§ 66 Abs 1 HDG). -/
  | einspruch
  /-- Beschwerde gegen ein Erkenntnis im Kommandantenverfahren (§ 65 Abs 1 HDG). -/
  | beschwerde
  /-- Antrag auf Überprüfung (§ 82 Abs 6). -/
  | ueberpruefung
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .einspruch => .wochen 1
  | .beschwerde => .wochen 2
  | .ueberpruefung => .wochen 4

def beginn : Zeile → Beginn
  | .einspruch => .zustellung
  | .beschwerde => .zustellung
  | .ueberpruefung => .einsatzende

def frei : Zeile → Frei
  | .einspruch => .auchHeiligabend
  | .beschwerde => .auchHeiligabend
  | .ueberpruefung => .auchHeiligabend

/-- Verfügung und Zustellung am 4. Jänner 2027: am 11. Jänner ist der Einspruch rechtzeitig, am 12. nicht; im Miliz- oder
    Reservestand endet die Frist am 18. Jänner. -/
theorem hdg_einspruch_frist :
    dauer .einspruch = .wochen 1 ∧
    AustrianLawLean.HDG.Rechtsmittel.einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ false none = ja ∧
    AustrianLawLean.HDG.Rechtsmittel.einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ false none = nein ∧
    AustrianLawLean.HDG.Rechtsmittel.einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ true none = ja ∧
    AustrianLawLean.HDG.Rechtsmittel.einspruchRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2027, 1, 19⟩ true none = nein := by
  decide +kernel

/-- Erkenntnis und Zustellung am 11. März 2027: am 25. März ist die Beschwerde rechtzeitig, am 26. nicht; im Miliz- oder
    Reservestand ist sie bei Zustellung am 26. Februar am 30. März noch rechtzeitig. -/
theorem hdg_beschwerde_frist :
    dauer .beschwerde = .wochen 2 ∧
    AustrianLawLean.HDG.Rechtsmittel.beschwerdeRechtzeitig false ⟨2027, 3, 11⟩ ⟨2027, 3, 11⟩ ⟨2027, 3, 25⟩ false = ja ∧
    AustrianLawLean.HDG.Rechtsmittel.beschwerdeRechtzeitig false ⟨2027, 3, 11⟩ ⟨2027, 3, 11⟩ ⟨2027, 3, 26⟩ false = nein ∧
    AustrianLawLean.HDG.Rechtsmittel.beschwerdeRechtzeitig false ⟨2027, 2, 26⟩ ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ true = ja := by
  decide +kernel

/-- Einsatzende 1. März 2021: am 29. März rechtzeitig, am 30. März nicht mehr. -/
theorem hdg_ueberpruefung_vier_wochen :
    dauer .ueberpruefung = .wochen 4 ∧
    AustrianLawLean.HDG.Verjaehrung.ueberpruefungsantragRechtzeitig ⟨2021, 3, 1⟩ ⟨2021, 3, 29⟩ = ja ∧
    AustrianLawLean.HDG.Verjaehrung.ueberpruefungsantragRechtzeitig ⟨2021, 3, 1⟩ ⟨2021, 3, 30⟩ = nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.HDG
