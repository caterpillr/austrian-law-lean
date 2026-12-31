import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Bedienstetenschutzgesetz 2000: wiederholte Begehung (§ 51 Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer 20000224, in Kraft am 31. Dezember 2026 (Abruf am 30. Dezember 2026).
Dokumentnummer: § 51 `LST40003637` (seit 1. Mai 2000, keine Vorfassung).

Zitate:
* **§ 51 Abs 2 Satz 1**: „Der Dienstgeber hat für Büroräume eine neuerliche Begehung zu veranlassen, wenn durch einen Umbau,
  eine Sanierung oder Umgestaltung von Amtsgebäuden oder Amtsräumen das Gefährdungspotential wesentlich erhöht oder verändert
  wird.“
* **§ 51 Abs 2 Satz 2 und 3**: „In allen übrigen Bereichen hat der Dienstgeber wiederholte Begehungen zu veranlassen, wenn die
  beauftragte Sicherheitsfachkraft (§ 47 Abs. 1 Z 1) dies beantragt. Wenn keine Sicherheitsfachkraft nach § 47 Abs. 1 Z 1
  beauftragt wurde, ist die wiederholte Begehung auf begründeten Antrag“ (der Personalvertretung oder der Hälfte der Bediensteten
  der Dienststelle) „zu veranlassen.“

## Geltungsbeginn

§ 66 Abs 1: 1. Mai 2000; für einen früheren Tag `none`.

Lesarten:
* „Hälfte der Bediensteten“ heißt mindestens die Hälfte.
* Die Bediensteten fallen unter das Gesetz (`Geltungsbereich.erfasst`).

## Befunde

* **Der Antrag der Belegschaft zählt nach diesem Satz nur ohne eigene Fachkraft:** Ist ein Bediensteter als Sicherheitsfachkraft
  beauftragt (§ 47 Abs 1 Z 1), nennt § 51 Abs 2 nur deren Antrag; ob die Personalvertretung dann anders eine Begehung verlangen
  kann, bleibt `offen`.

## Nicht modelliert

* § 51 Abs 1 (Erstbegehung jeder Dienststelle, keine Frist), die Verordnung nach § 61 Z 6 (Verordnung LGBl. Nr. 35/2004 (Land, Gesetzesnummer 20000225; für Gemeinden über LGBl. Nr. 36/2006, 20000227)).
-/

-- Modultabelle: § 51 Abs 2 Stmk BSG (wiederholte Begehung) | `begehungBuero`, `begehungUebrige`

namespace AustrianLawLean.StmkBSG.Begehung

open AustrianLawLean.Grundlagen

/-- § 51 Abs 2 Satz 1, Büroräume: `ja`, wenn ein Umbau, eine Sanierung oder Umgestaltung das Gefährdungspotential wesentlich erhöht
oder verändert. Sonst `offen`.

@key 20000224/p51/abs2
@nicht-modelliert 20000224/p51/abs1: Erstbegehung jeder Dienststelle, keine Frist.
-/
def begehungBuero (stichtag : Datum) (umbau : Bool) (wesentlich : Wertung.Wertung) : Option Wertung.Wertung :=
  if Datum.lt stichtag ⟨2000, 5, 1⟩ then none
  else if umbau && wesentlich == .ja then some .ja
  else some .offen

example : begehungBuero ⟨2027, 2, 1⟩ true .ja = some .ja ∧ begehungBuero ⟨2027, 2, 1⟩ true .offen = some .offen
    ∧ begehungBuero ⟨2027, 2, 1⟩ false .ja = some .offen ∧ begehungBuero ⟨1999, 2, 1⟩ true .ja = none := by
  decide

/-- § 51 Abs 2 Satz 2 und 3, übrige Bereiche. `fachkraftBedienstet`: eine Sicherheitsfachkraft nach § 47 Abs 1 Z 1 ist beauftragt;
`antragFachkraft`: sie beantragt die Begehung; `begruendet`: der Antrag der Personalvertretung oder der Bediensteten ist begründet;
`pv`: die zuständige Personalvertretung beantragt; `antragende` von `bedienstete`: so viele Bedienstete beantragen.

@key 20000224/p51/abs2 -/
def begehungUebrige (stichtag : Datum) (fachkraftBedienstet antragFachkraft : Bool) (begruendet : Wertung.Wertung) (pv : Bool)
    (bedienstete antragende : Nat) :
    Option Wertung.Wertung :=
  if Datum.lt stichtag ⟨2000, 5, 1⟩ then none
  else if bedienstete = 0 || bedienstete < antragende then none
  else if fachkraftBedienstet then
    if antragFachkraft then some .ja else some .offen
  else if begruendet == .ja && (pv || decide (bedienstete ≤ 2 * antragende)) then some .ja
  else some .offen

example : begehungUebrige ⟨2027, 2, 1⟩ true true .offen false 10 0 = some .ja
    ∧ begehungUebrige ⟨2027, 2, 1⟩ true false .ja true 10 10 = some .offen
    ∧ begehungUebrige ⟨2027, 2, 1⟩ false false .ja true 10 0 = some .ja
    ∧ begehungUebrige ⟨2027, 2, 1⟩ false false .ja false 10 5 = some .ja
    ∧ begehungUebrige ⟨2027, 2, 1⟩ false false .ja false 10 4 = some .offen
    ∧ begehungUebrige ⟨2027, 2, 1⟩ false false .offen true 10 10 = some .offen
    ∧ begehungUebrige ⟨2027, 2, 1⟩ false false .ja true 0 0 = none
    ∧ begehungUebrige ⟨1999, 2, 1⟩ true true .ja true 10 10 = none := by
  decide

end AustrianLawLean.StmkBSG.Begehung
