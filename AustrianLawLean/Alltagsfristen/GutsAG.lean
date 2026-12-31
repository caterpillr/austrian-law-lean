import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.GutsAG.Ersatz
import AustrianLawLean.GutsAG.Dienstwohnung
import AustrianLawLean.GutsAG.Selbstkuendigung

/-!
# Fristen des Gutsangestelltengesetzes für die Übersicht (§§ 22a, 23, 27, 34)

## Geltungsbeginn

Die §§ 23, 27 und 34 gelten seit 1. November 1923, § 22a in der geltenden Fassung seit 23. Dezember 2018. Die gebundenen Funktionen geben
vor diesen Tagen (§§ 23, 27, 34: vor 2000, Wochentage erst ab dann gerechnet) `none`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Ersatzansprüche, Räumung der Dienstwohnung, Austritt in der Karenz (GutsAngG §§ 22a, 23, 27, 34) | `gutsag_klage_frist`, `gutsag_raeumung_frist`, `gutsag_raeumung_aufloesung_frist`, `gutsag_austritt_frist`

set_option autoImplicit false

namespace AustrianLawLean.Alltagsfristen.GutsAG

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Ersatzansprüche gerichtlich geltend machen (§ 34). -/
  | klage
  /-- Räumung der Dienstwohnung nach dem Tod, eigener Haushalt (§ 23 Abs 1). -/
  | raeumungTod
  /-- Räumung der Dienstwohnung nach vorzeitiger Auflösung (§ 27). -/
  | raeumungAufloesung
  /-- Austritt mit halber Abfertigung in der Karenz (§ 22a Abs 3 und 4). -/
  | austrittKarenz
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .klage => .monate 6
  | .raeumungTod => .monate 1
  | .raeumungAufloesung => .tage 14
  | .austrittKarenz => .monate 3

def beginn : Zeile → Beginn
  | .klage => .anspruchErhebbar
  | .raeumungTod => .todArbeitnehmer
  | .raeumungAufloesung => .endeArbeitsverhaeltnis
  | .austrittKarenz => .karenzEnde

def frei : Zeile → Frei
  | .klage => .ohneHeiligabend
  | .raeumungTod => .ohneHeiligabend
  | .raeumungAufloesung => .ohneHeiligabend
  | .austrittKarenz => .offen

/-- Anspruch am 2. März 2027 erhebbar: Klage am 2. September rechtzeitig, am 3. September nicht. -/
theorem gutsag_klage_frist :
    dauer .klage = .monate 6 ∧
    AustrianLawLean.GutsAG.Ersatz.klageRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 9, 2⟩ false = some ja ∧
    AustrianLawLean.GutsAG.Ersatz.klageRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 9, 3⟩ false = some nein := by
  decide +kernel

/-- Tod am 9. März 2026 mit eigenem Haushalt: die Frist endet am 9. April. -/
theorem gutsag_raeumung_frist :
    dauer .raeumungTod = .monate 1 ∧
    AustrianLawLean.GutsAG.Dienstwohnung.raeumungNachTod ⟨2026, 3, 9⟩ true = some (.am (Datum.toTag ⟨2026, 4, 9⟩)) := by
  decide +kernel

/-- Vorzeitige Auflösung am 9. März 2026: ohne eigenen Haushalt bis 12. März, sonst bis 23. März. -/
theorem gutsag_raeumung_aufloesung_frist :
    dauer .raeumungAufloesung = .tage 14 ∧
    AustrianLawLean.GutsAG.Dienstwohnung.raeumungNachAufloesung ⟨2026, 3, 9⟩ false = some (.am (Datum.toTag ⟨2026, 3, 12⟩)) ∧
    AustrianLawLean.GutsAG.Dienstwohnung.raeumungNachAufloesung ⟨2026, 3, 9⟩ true = some (.am (Datum.toTag ⟨2026, 3, 23⟩)) := by
  decide +kernel

/-- Karenz endet am 15. September 2026: Austritt bis 15. Juni rechtzeitig, am 16. Juni nicht. -/
theorem gutsag_austritt_frist :
    dauer .austrittKarenz = .monate 3 ∧
    AustrianLawLean.GutsAG.Selbstkuendigung.austrittRechtzeitig ⟨2026, 9, 15⟩ false ⟨2026, 6, 15⟩ = some ja ∧
    AustrianLawLean.GutsAG.Selbstkuendigung.austrittRechtzeitig ⟨2026, 9, 15⟩ false ⟨2026, 6, 16⟩ = some nein := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.GutsAG
