import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.LAG.Schutz
import AustrianLawLean.LAG.Kuendigung
import AustrianLawLean.LAG.Urlaub
import AustrianLawLean.LAG.Elternteilzeit

/-!
# Fristen aus dem Landarbeitsgesetz 2021 für die Übersicht (§§ 54, 100, 110, 114, 115 LAG)

Die Zeilen der Fristen-Seite: Anfechtung der Kündigung oder Entlassung nach §§ 114 und 115 (`LAG.Schutz.anfechtungRechtzeitig`; ein freier letzter Tag ist `offen`), Schadenersatz wegen vorzeitiger Auflösung
(`LAG.Kuendigung.schadenersatzFristAbgelaufen`), Austritt nach der Karenz nach § 54 (`LAG.Elternteilzeit.lag_austrittKarenz`) und Verjährung des Urlaubs (`LAG.Urlaub.rechnerischAbgelaufen`; freie Tage und Hinweis des Betriebs in `LAG.Urlaub.verjaehrt`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Landarbeit, Anfechtung, Schadenersatz bei vorzeitiger Auflösung und Urlaubsverjährung (§§ 54, 100, 110, 114, 115 LAG) | `lag_fristen_austritt`, `lag_fristen_anfechtung`, `lag_fristen_schadenersatz`, `lag_fristen_urlaub`

namespace AustrianLawLean.Alltagsfristen.LAG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Anfechtung nach § 114 Abs 2 und § 115 Abs 2. -/
  | landarbeitAnfechtung
  /-- Schadenersatz wegen vorzeitiger Auflösung (§ 110 Abs 6). -/
  | landarbeitSchadenersatz
  /-- Verjährung des Urlaubs (§ 100 Abs 7). -/
  | landarbeitUrlaub
  /-- Austritt aus Anlass der Karenz (§ 54). -/
  | landarbeitAustrittKarenz
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .landarbeitAnfechtung => .wochen 2
  | .landarbeitSchadenersatz => .monate 6
  | .landarbeitUrlaub => .jahre 2
  | .landarbeitAustrittKarenz => .wochen 6

def beginn : Zeile → Beginn
  | .landarbeitAnfechtung => .zugangKuendigung
  | .landarbeitSchadenersatz => .anspruchErhebbar
  | .landarbeitUrlaub => .urlaubsjahrEnde
  | .landarbeitAustrittKarenz => .karenzEnde

def frei : Zeile → Frei
  | .landarbeitAnfechtung | .landarbeitSchadenersatz => .offen
  | .landarbeitUrlaub | .landarbeitAustrittKarenz => .ohneHeiligabend

/-- Zwei Wochen ab Zugang: am vierzehnten Tag rechtzeitig, am fünfzehnten nicht. -/
theorem lag_fristen_anfechtung :
    dauer .landarbeitAnfechtung = .wochen 2 ∧
    AustrianLawLean.LAG.Schutz.anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja ∧
    AustrianLawLean.LAG.Schutz.anfechtungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = .nein := by decide +kernel

/-- Sechs Monate ab dem Tag, an dem geklagt werden konnte: am Tag gleicher Benennung noch nicht abgelaufen, am Tag danach schon. -/
theorem lag_fristen_schadenersatz :
    dauer .landarbeitSchadenersatz = .monate 6 ∧
    AustrianLawLean.LAG.Kuendigung.schadenersatzFristAbgelaufen ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = false ∧
    AustrianLawLean.LAG.Kuendigung.schadenersatzFristAbgelaufen ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = true := by decide +kernel

/-- Zwei Jahre ab dem Ende des Urlaubsjahres (rechnerisch): am letzten Tag nicht abgelaufen, am Tag danach schon. -/
theorem lag_fristen_urlaub :
    dauer .landarbeitUrlaub = .jahre 2 ∧
    AustrianLawLean.LAG.Urlaub.rechnerischAbgelaufen ⟨2027, 3, 31⟩ ⟨2029, 3, 31⟩ 0 = false ∧
    AustrianLawLean.LAG.Urlaub.rechnerischAbgelaufen ⟨2027, 3, 31⟩ ⟨2029, 4, 1⟩ 0 = true := by decide +kernel

/-- Sechs Wochen ab dem Ende der Karenz: am 12. Mai noch rechtzeitig, am 13. nicht mehr (Karenz bis 31. März 2027). -/
theorem lag_fristen_austritt :
    dauer .landarbeitAustrittKarenz = .wochen 6 ∧
    AustrianLawLean.LAG.Elternteilzeit.lag_austrittKarenz ⟨2026, 1, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 5, 12⟩ = .ja ∧
    AustrianLawLean.LAG.Elternteilzeit.lag_austrittKarenz ⟨2026, 1, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 5, 13⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.LAG
