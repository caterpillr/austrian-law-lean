import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fristen und Dokumente im Frühjahr 2020 (§ 132a KFG, COVID-19)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), frühere Fassung vom 1. Juni 2020. § 132a (`NOR40222667`). Heute steht § 132a nicht mehr im Gesetz.

* **Hemmung:** Fristen nach dem KFG, die nach dem 13. März 2020 abgelaufen wären, standen bis 31. Mai 2020 still, wenn man sie wegen der Beschränkungen nicht verlängern konnte. Befristete Dokumente galten bis dahin weiter.
* **Verlängerung:** Eine Verordnung konnte das bis 31. Dezember 2020 ausdehnen und Ausnahmen vorsehen.
* **Im Modell:** Lief eine Frist in dieser Zeit, wird aus „abgelaufen“ ein `offen`, aber nur so lange, wie die Hemmung sie höchstens verlängern konnte. Andere Module verwenden das.

## Rechtsprechung

Zu § 132a nicht gesucht.

## Zweifel

* **Welche Fristen** wegen der Beschränkungen nicht verlängert werden konnten, hängt vom Einzelfall ab.
* **Verordnung nach Abs 2:** Das Modell prüft nicht, welche es gab. Es nimmt die ganze mögliche Zeit bis 31. Dezember 2020.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 132a KFG (2020): Fristen und Dokumente während der COVID-19-Beschränkungen, für andere Module | `kfg_hemmung_2020_grenzen`, `hemmung_nur_statt_nein`

namespace AustrianLawLean.KFG.Fristenhemmung

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-- § 132a Abs 1 und 2: Kann eine Frist, die am Tag `beginn` begann und am Tag `ende` geendet hätte, wegen der Hemmung am Tag `tag` noch offen gewesen sein? Vom 14. März bis 31. Dezember 2020 sind es 293 Tage. Das Modell gibt sieben Tage dazu, weil sich das Ende an freien Tagen verschieben kann.
    * @key 10011384/p132a/abs1/satz1
    * @key 10011384/p132a/abs1/satz2
    * @key 10011384/p132a/abs2/satz1
    * @key 10011384/p132a/abs2/satz2 -/
def vielleichtGehemmt (beginn ende tag : Datum) : Bool :=
  Datum.le beginn ⟨2020, 12, 31⟩ && Datum.lt ⟨2020, 3, 13⟩ ende && Datum.le tag (ende.plusTage 300)

/-- Ergebnis einer Frist oder befristeten Berechtigung am Tag `tag` unter Berücksichtigung des § 132a: `nein` (abgelaufen) wird `offen`, wenn die Frist gehemmt gewesen sein kann. -/
def mitHemmung (beginn ende tag : Datum) (ergebnis : Wertung) : Wertung :=
  if ergebnis = .nein ∧ vielleichtGehemmt beginn ende tag = true then .offen else ergebnis

/-- **Grenzen:** Eine Frist, die am 13. März 2020 endete, war nicht gehemmt, eine mit Ende am 14. März vielleicht. Fristen, die ab 1. Jänner 2021 begannen, sind nicht betroffen. Nach 300 Tagen ist jede Hemmung vorbei. -/
theorem kfg_hemmung_2020_grenzen :
    vielleichtGehemmt ⟨2019, 3, 13⟩ ⟨2020, 3, 13⟩ ⟨2020, 4, 1⟩ = false ∧ vielleichtGehemmt ⟨2019, 3, 14⟩ ⟨2020, 3, 14⟩ ⟨2020, 4, 1⟩ = true ∧ vielleichtGehemmt ⟨2020, 12, 31⟩ ⟨2021, 12, 31⟩ ⟨2022, 1, 1⟩ = true ∧ vielleichtGehemmt ⟨2021, 1, 1⟩ ⟨2022, 1, 1⟩ ⟨2022, 1, 2⟩ = false ∧
    vielleichtGehemmt ⟨2019, 3, 14⟩ ⟨2020, 3, 14⟩ ⟨2021, 1, 8⟩ = true ∧ vielleichtGehemmt ⟨2019, 3, 14⟩ ⟨2020, 3, 14⟩ ⟨2021, 1, 9⟩ = false := by decide +kernel

/-- **Nur aus „abgelaufen“ wird „offen“.** Alles andere bleibt, wie es ist. -/
theorem hemmung_nur_statt_nein (b e t : Datum) :
    mitHemmung b e t .ja = .ja ∧ mitHemmung b e t .offen = .offen ∧ (vielleichtGehemmt b e t = true → mitHemmung b e t .nein = .offen) ∧ (vielleichtGehemmt b e t = false → mitHemmung b e t .nein = .nein) := by
  refine ⟨by simp [mitHemmung], by simp [mitHemmung], fun h => by simp [mitHemmung, h], fun h => by simp [mitHemmung, h]⟩

end AustrianLawLean.KFG.Fristenhemmung
