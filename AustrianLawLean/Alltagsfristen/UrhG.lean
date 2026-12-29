import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.UrhG.SammlungenUndBetriebe

/-!
# Fristen aus dem Urheberrechtsgesetz für die Übersicht (§ 56d UrhG)

Die Zeile der Fristen-Seite zum Film im Beherbergungsbetrieb. Dauer und Beginn kommen aus `UrhG.SammlungenUndBetriebe.hotelfilmGreift`. Die Frist ist eine Wartezeit; sie rückt
nicht auf einen Werktag. Am zweiten Jahrestag ist es offen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Film für Gäste erst zwei Jahre nach der Erstaufführung (§ 56d UrhG) | `urhg_film_im_gasthof_ab_zwei_jahren`

namespace AustrianLawLean.Alltagsfristen.UrhG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Film im Beherbergungsbetrieb (§ 56d Abs 1 Z 1). -/
  | filmImGasthof
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .filmImGasthof => .jahre 2

def beginn : Zeile → Beginn
  | .filmImGasthof => .eintrittEreignis

def frei : Zeile → Frei
  | .filmImGasthof => .keine

/-- Zwei Jahre nach der Erstaufführung: davor nicht, am Jahrestag offen, danach ja. -/
theorem urhg_film_im_gasthof_ab_zwei_jahren :
    dauer .filmImGasthof = .jahre 2 ∧
    AustrianLawLean.UrhG.SammlungenUndBetriebe.hotelfilmGreift ja ja ja ⟨2024, 5, 1⟩ ⟨2026, 4, 30⟩ = nein ∧
    AustrianLawLean.UrhG.SammlungenUndBetriebe.hotelfilmGreift ja ja ja ⟨2024, 5, 1⟩ ⟨2026, 5, 1⟩ = offen ∧
    AustrianLawLean.UrhG.SammlungenUndBetriebe.hotelfilmGreift ja ja ja ⟨2024, 5, 1⟩ ⟨2026, 5, 2⟩ = ja := by decide +kernel

end AustrianLawLean.Alltagsfristen.UrhG
