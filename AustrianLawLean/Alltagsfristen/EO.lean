import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.EO.Rekurs65
import AustrianLawLean.EO.Kontenschutz292i

/-!
# Fristen aus der EO für die Übersicht (§§ 68, 292i EO)

Die Zeilen der Fristen-Seite: Vollzugsbeschwerde (§ 68) und die Wartezeit der Bank beim gepfändeten Konto (§ 292i Abs 2). Die Sätze unten vergleichen sie mit `EO.Rekurs65` und `EO.Kontenschutz292i`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Vollzugsbeschwerde und Wartezeit der Bank (§§ 68, 292i EO) | `eo_beschwerde_vierzehn_tage`, `eo_bank_wartet_vierzehn_tage`

namespace AustrianLawLean.Alltagsfristen.EO

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- § 68: Beschwerde gegen einen Vorgang des Vollzugs. -/
  | vollzugsbeschwerde
  /-- § 292i Abs 2: erst 14 Tage nach der Zustellung an die Bank darf geleistet werden. -/
  | bankWartet
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .vollzugsbeschwerde => .tage 14
  | .bankWartet => .tage 14

def beginn : Zeile → Beginn
  | .vollzugsbeschwerde => .kenntnisTatsachen
  | .bankWartet => .zustellung

def frei : Zeile → Frei
  | .vollzugsbeschwerde => .ohneHeiligabend
  | .bankWartet => .keine

/-- § 68: Die Vollzugsbeschwerde ist am 14. Tag nach der Kenntnis rechtzeitig, am 15. nicht (Werktage, ohne Verschiebung). -/
theorem eo_beschwerde_vierzehn_tage :
    dauer .vollzugsbeschwerde = .tage 14 ∧
    AustrianLawLean.EO.Rekurs65.rechtzeitig68 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2027 3 1) (AustrianLawLean.ZPO.UebergangRegel.kt 2027 3 15) = some .ja ∧
    AustrianLawLean.EO.Rekurs65.rechtzeitig68 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) (AustrianLawLean.ZPO.UebergangRegel.kt 2027 3 1) (AustrianLawLean.ZPO.UebergangRegel.kt 2027 3 16) = some .nein := by
  decide +kernel

/-- § 292i Abs 2: Vor dem 14. Tag nach der Zustellung darf die Bank nicht zahlen, ab dem 16. steht Abs 2 nicht mehr entgegen. -/
theorem eo_bank_wartet_vierzehn_tage :
    dauer .bankWartet = .tage 14 ∧
    AustrianLawLean.EO.Kontenschutz292i.leistung292i true (AustrianLawLean.ZPO.UebergangRegel.kt 2027 3 1) (AustrianLawLean.ZPO.UebergangRegel.kt 2027 3 14) = .ausgeschlossen ∧
    AustrianLawLean.EO.Kontenschutz292i.leistung292i true (AustrianLawLean.ZPO.UebergangRegel.kt 2027 3 1) (AustrianLawLean.ZPO.UebergangRegel.kt 2027 3 16) = .nichtGeregelt := by
  decide +kernel

end AustrianLawLean.Alltagsfristen.EO
