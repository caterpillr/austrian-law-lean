import AustrianLawLean.PassG.Versagung
import AustrianLawLean.Grundlagen.Meldefrist

/-!
# Passgesetz 1992: wieder gefundener Reisepass (§ 10a Abs 2 PassG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. PassG § 10a (`NOR40076273`). Gesetzesnummer `10005798`.

Zitate:
* **§ 10a Abs 2 PassG** (`NOR40076273`): „Gelangt ein verlorener oder entfremdeter Reisepass, dessen Gültigkeitsdauer nicht
  länger als fünf Jahre abgelaufen ist, wieder in den Besitz des Passinhabers, so hat er dies der Behörde unverzüglich zu
  melden; wurde ihm bereits ein neuer Reisepass ausgestellt, hat er anlässlich dieser Mitteilung den wieder in seinen Besitz
  gelangten Reisepass der Behörde zur Entwertung vorzulegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "PassG 1992 §10a" --gericht Vwgh` (5 Rechtssätze). Keiner wurde für diese
Pflicht ausgewertet.

## Befunde

* Die Meldepflicht besteht nur, wenn der Pass nicht länger als fünf Jahre abgelaufen ist (`wiederfinden_beispiele`).

## Nicht modelliert

* Die Anzeige des Verlusts selbst (im Passgesetz wurde dafür keine Pflicht gefunden) und Personalausweise (§ 19).

## Stellen

Nur die genannten Fristen sind modelliert.

@nicht-modelliert p10a/abs1: keine Meldefrist dieses Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10a Abs 2 PassG | `wiederfinden_beispiele`

namespace AustrianLawLean.PassG.Meldung

open AustrianLawLean.Grundlagen (Meldefrist Datum)
open AustrianLawLean.PassG.Versagung (Dokument hoechstensFuenfJahreAbgelaufen)

/-- § 10a Abs 2: Frist der Meldung, wenn ein verlorener Pass am Tag `stichtag` wieder auftaucht; `none`, wenn er länger als
    fünf Jahre abgelaufen ist.
    @key p10a/abs2 -/
def wiederfindenFrist (d : Dokument) (stichtag : Datum) : Option Meldefrist :=
  if hoechstensFuenfJahreAbgelaufen d stichtag then some .unverzueglich else none

/-- Pass abgelaufen am 1. 6. 2022: bis zum fünften Jahrestag ist zu melden, danach nicht mehr. -/
theorem wiederfinden_beispiele :
    wiederfindenFrist ⟨.gewoehnlicherReisepass, ⟨2022, 6, 1⟩⟩ ⟨2027, 6, 1⟩ = some .unverzueglich ∧
    wiederfindenFrist ⟨.gewoehnlicherReisepass, ⟨2022, 6, 1⟩⟩ ⟨2027, 6, 2⟩ = none ∧
    wiederfindenFrist ⟨.gewoehnlicherReisepass, ⟨2030, 1, 1⟩⟩ ⟨2027, 6, 2⟩ = some .unverzueglich := by
  decide

end AustrianLawLean.PassG.Meldung
