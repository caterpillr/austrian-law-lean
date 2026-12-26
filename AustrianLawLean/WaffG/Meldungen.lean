import AustrianLawLean.Grundlagen.Meldefrist

/-!
# Waffengesetz 1996: Meldungen bei Verlust und im Erbfall (§§ 41g, 43 Abs 1 WaffG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. WaffG § 41g (`NOR40271930`), § 43 (`NOR40271925`). Gesetzesnummer `10006016`.

Zitate:
* **§ 41g WaffG** (`NOR40271930`): „Der Verlust oder Diebstahl von Schusswaffen sowie deren allfälliges Wiedererlangen sind
  unverzüglich der nächsten Sicherheitsdienststelle oder Sicherheitsbehörde zu melden.“
* **§ 43 Abs 1 Satz 1 WaffG** (`NOR40271925`): „Befinden sich im Nachlaß eines Verstorbenen Schusswaffen der Kategorie B oder
  C, Kriegsmaterial oder verbotene Waffen, so hat derjenige, in dessen Obhut sich die Gegenstände im Erbfall befinden, dies
  unverzüglich der Behörde oder – sofern es sich um Kriegsmaterial handelt – der nächsten Militär- oder Sicherheitsdienststelle
  anzuzeigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "WaffG 1996 §43" --gericht Vwgh` (12 Treffer) und `"WaffG 1996 §41g"` (0).
Keine Entscheidung wurde für diese Pflichten ausgewertet.

## Befunde

* **Befund:** Im Erbfall hängt die Pflicht an der Obhut, nicht am Erbrecht; andere Waffen als die genannten löst § 43 Abs 1 nicht aus
  (`erbfall_beispiele`).

## Nicht modelliert

* Fristen für die Berechtigung der Erben (§ 43 Abs 2 bis 6) und die Meldung bei Kategorie A-Verboten im Einzelnen.

## Stellen

Nur die genannten Fristen sind modelliert.

@nicht-modelliert p43/abs1/satz2: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs4: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs5: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs6: keine Meldefrist dieses Moduls
@nicht-modelliert p43/abs7: keine Meldefrist dieses Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 41g, 43 Abs 1 WaffG | `erbfall_beispiele`, `waffg_verlust_frist`

namespace AustrianLawLean.WaffG.Meldungen

open AustrianLawLean.Grundlagen (Meldefrist)

/-- § 43 Abs 1: Frist der Anzeige im Erbfall. `kategorieBOderC`, `kriegsmaterial`, `verboten`: was im Nachlass ist;
    `none`, wenn nichts davon.
    @key p43/abs1/satz1 -/
def erbfallFrist (kategorieBOderC kriegsmaterial verboten : Bool) : Option Meldefrist :=
  if kategorieBOderC || kriegsmaterial || verboten then some .unverzueglich else none

/-- § 41g: Frist der Verlust- oder Diebstahlsmeldung.
    @key p41g -/
def verlustFrist : Meldefrist := .unverzueglich

theorem erbfall_beispiele :
    erbfallFrist true false false = some .unverzueglich ∧ erbfallFrist false true false = some .unverzueglich ∧
    erbfallFrist false false true = some .unverzueglich ∧ erbfallFrist false false false = none := by decide

theorem waffg_verlust_frist : verlustFrist = .unverzueglich := by decide

end AustrianLawLean.WaffG.Meldungen
