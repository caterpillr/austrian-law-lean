import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Bedienstetenschutzgesetz 2000: Geltungsbereich (§ 1 Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Bedienstetenschutzgesetz 2000, Gesetzesnummer 20000224, in Kraft am
31. Dezember 2026 (Abruf am 30. Dezember 2026). Dokumentnummer: § 1 `LST40003585` (seit 1. Mai 2000, keine Vorfassung).

Zitate:
* **§ 1 Abs 1**: „Dieses Gesetz regelt den Schutz des Lebens und der Gesundheit der Bediensteten des Landes, der Gemeinden und der
  Gemeindeverbände.“
* **§ 1 Abs 2**: „Dieses Gesetz gilt nicht für“, Z 1 „Lehrer an öffentlichen Pflichtschulen,“ Z 2 „Lehrer an land- und
  forstwirtschaftlichen Berufs- und Fachschulen und“ Z 3 „Landes-, Gemeinde- und Gemeindeverbandsbedienstete, soweit sie in Betrieben
  tätig sind.“

**Wortlautfrage ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 2 Abs 1 Z 11 lit b zählt ‚Anstalten und Betriebe des
Landes‘ (etwa Straßenmeistereien) zu den Dienststellen, § 1 Abs 2 Z 3 nimmt Bedienstete aus, soweit sie in Betrieben tätig sind.
Ob eine Stelle ein ‚Betrieb‘ im Sinn der Ausnahme ist, ist darum Eingabe (`inBetrieb : Wertung`). Die Ausnahme gilt nur, soweit
jemand dort tätig ist; `erfasst` beurteilt eine Tätigkeit.

Die übrigen Module dieses Ordners setzen voraus, dass `erfasst` `ja` ergibt.

## Geltungsbeginn

§ 66 Abs 1: 1. Mai 2000. Für einen früheren Tag gibt `erfasst` `none`.

## Befunde

* **Lehrkräfte an öffentlichen Pflichtschulen und Bedienstete in Betrieben sind ausgenommen,** auch wenn sie beim Land oder bei
  einer Gemeinde angestellt sind.

## Nicht modelliert

* § 1 Abs 3 und 4: abweichende Anordnungen bei Gefahren- und Katastrophenfällen, Alarm und Einsatzübungen sowie abweichende
  Verfügungen für eine Berufsfeuerwehr („können“; was angeordnet ist, steht nicht im Gesetz). Die Module rechnen den Regelfall ohne
  solche Anordnung.
* Welches Recht für die Ausgenommenen gilt.
* § 8 Abs 2 (Pflichten des Dienstgebers gegenüber Arbeitnehmern externer Arbeitgeber, die nicht Bedienstete sind).
-/

-- Modultabelle: § 1 Abs 2 Stmk BSG (Geltungsbereich und Ausnahmen) | `erfasst`

namespace AustrianLawLean.StmkBSG.Geltungsbereich

open AustrianLawLean.Grundlagen

/-- Fällt eine Person unter das Gesetz? `bediensteter`: Bediensteter des Landes, einer Gemeinde oder eines Gemeindeverbandes
(Abs 1); die drei weiteren Eingaben sind die Ausnahmen des Abs 2.

@key 20000224/p1@LST40003585/abs1
@key 20000224/p1@LST40003585/abs2
@nicht-modelliert 20000224/p1@LST40003585/abs3: „können“; was angeordnet ist, steht nicht im Gesetz.
@nicht-modelliert 20000224/p1@LST40003585/abs4: „können“; Verfügungen für eine Berufsfeuerwehr. -/
def erfasst (stichtag : Datum) (bediensteter lehrerPflichtschule lehrerLandwirtschaftsschule : Bool)
    (inBetrieb : Wertung.Wertung) :
    Option Wertung.Wertung :=
  if Datum.lt stichtag ⟨2000, 5, 1⟩ then none
  else if !bediensteter || lehrerPflichtschule || lehrerLandwirtschaftsschule then some .nein
  else match inBetrieb with
    | .ja => some .nein
    | .nein => some .ja
    | .offen => some .offen

example : erfasst ⟨2027, 2, 1⟩ true false false .nein = some .ja ∧ erfasst ⟨2027, 2, 1⟩ true true false .nein = some .nein
    ∧ erfasst ⟨2027, 2, 1⟩ true false true .nein = some .nein ∧ erfasst ⟨2027, 2, 1⟩ true false false .ja = some .nein
    ∧ erfasst ⟨2027, 2, 1⟩ true false false .offen = some .offen ∧ erfasst ⟨2027, 2, 1⟩ false false false .offen = some .nein
    ∧ erfasst ⟨2000, 4, 30⟩ true false false .nein = none := by
  decide

end AustrianLawLean.StmkBSG.Geltungsbereich
