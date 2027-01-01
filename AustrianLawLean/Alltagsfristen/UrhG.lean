import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.UrhG.SammlungenUndBetriebe
import AustrianLawLean.UrhG.Durchsetzung
import AustrianLawLean.UrhG.Strafen

/-!
# Fristen aus dem Urheberrechtsgesetz für die Übersicht (§§ 56d, 90, 93 UrhG)

Die Zeilen der Fristen-Seite: Film im Beherbergungsbetrieb (`UrhG.SammlungenUndBetriebe.hotelfilmGreift`; eine Wartezeit, sie rückt nicht auf einen Werktag, am
zweiten Jahrestag ist es offen), Klage auf Geld wegen einer Urheberrechtsverletzung (`UrhG.Durchsetzung.klageNach90Rechtzeitig`) und Beschwerde gegen eine Beschlagnahme
(`UrhG.Strafen.beschwerdeRechtzeitig`, Beginn als Lesart mit der Bekanntgabe).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Film für Gäste, Geldklage und Beschlagnahmebeschwerde (§§ 56d, 90, 93 UrhG) | `urhg_film_im_gasthof_ab_zwei_jahren`, `urhg_geldklage_drei_jahre`, `urhg_beschlagnahme_14_tage`

namespace AustrianLawLean.Alltagsfristen.UrhG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Film im Beherbergungsbetrieb (§ 56d Abs 1 Z 1). -/
  | filmImGasthof
  /-- Entgelt, Schadenersatz, Gewinn oder Rechnungslegung einklagen (§ 90 Abs 1). -/
  | urheberGeld
  /-- Beschwerde gegen einen Beschluss über die Beschlagnahme (§ 93 Abs 4). -/
  | urheberBeschlagnahme
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .filmImGasthof => .jahre 2
  | .urheberGeld => .jahre 3
  | .urheberBeschlagnahme => .tage 14

def beginn : Zeile → Beginn
  | .filmImGasthof => .eintrittEreignis
  | .urheberGeld => .kenntnisSchaden
  | .urheberBeschlagnahme => .bekanntgabe

def frei : Zeile → Frei
  | .filmImGasthof => .keine
  | .urheberGeld | .urheberBeschlagnahme => .ohneHeiligabend

/-- Zwei Jahre nach der Erstaufführung: davor nicht, am Jahrestag offen, danach ja. -/
theorem urhg_film_im_gasthof_ab_zwei_jahren :
    dauer .filmImGasthof = .jahre 2 ∧
    AustrianLawLean.UrhG.SammlungenUndBetriebe.hotelfilmGreift ja ja ja ⟨2024, 5, 1⟩ ⟨2026, 4, 30⟩ = nein ∧
    AustrianLawLean.UrhG.SammlungenUndBetriebe.hotelfilmGreift ja ja ja ⟨2024, 5, 1⟩ ⟨2026, 5, 1⟩ = offen ∧
    AustrianLawLean.UrhG.SammlungenUndBetriebe.hotelfilmGreift ja ja ja ⟨2024, 5, 1⟩ ⟨2026, 5, 2⟩ = ja := by decide +kernel

/-- Drei Jahre ab Kenntnis: am Jahrestag noch rechtzeitig, am Tag danach nicht. Ein freier letzter Tag rückt, der 24. Dezember zählt. -/
theorem urhg_geldklage_drei_jahre :
    dauer .urheberGeld = .jahre 3 ∧
    AustrianLawLean.UrhG.Durchsetzung.klageNach90Rechtzeitig AustrianLawLean.UrhG.Durchsetzung.fotofall .entgelt .selbst false ⟨2029, 3, 5⟩ = .ja ∧
    AustrianLawLean.UrhG.Durchsetzung.klageNach90Rechtzeitig AustrianLawLean.UrhG.Durchsetzung.fotofall .entgelt .selbst false ⟨2029, 3, 6⟩ = .nein := by
  decide +kernel

/-- 14 Tage: am vierzehnten Tag rechtzeitig, am fünfzehnten nicht; ein letzter Tag am 24. Dezember 2027 (Freitag) rückt nicht. -/
theorem urhg_beschlagnahme_14_tage :
    dauer .urheberBeschlagnahme = .tage 14 ∧
    AustrianLawLean.UrhG.Strafen.beschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = true ∧
    AustrianLawLean.UrhG.Strafen.beschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = false ∧
    AustrianLawLean.UrhG.Strafen.beschwerdeRechtzeitig ⟨2027, 12, 10⟩ ⟨2027, 12, 27⟩ = false := by decide +kernel

end AustrianLawLean.Alltagsfristen.UrhG
