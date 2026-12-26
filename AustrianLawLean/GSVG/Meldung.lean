import AustrianLawLean.Grundlagen.Meldefrist

/-!
# GSVG: Meldung bei Beginn und Ende der Pflichtversicherung (§ 18 Abs 1)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. GSVG § 18 (`NOR40182367`). Gesetzesnummer `10008422`.

Zitate:
* **§ 18 Abs 1 Satz 1 GSVG** (`NOR40182367`): „Die nach diesem Bundesgesetz Pflichtversicherten haben den Eintritt der
  Voraussetzungen für den Beginn und das Ende der Pflichtversicherung binnen einem Monat nach deren Eintritt dem
  Versicherungsträger zu melden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt; das Modul setzt den Wortlaut um.

## Befunde

* **Befund:** Wer selbständig wird und dadurch nach dem GSVG pflichtversichert ist, hat binnen einem Monat zu melden
  (`gsvg_meldung_beispiele`).

## Nicht modelliert

* Wer pflichtversichert ist (§§ 2 und 4), Ersatzmeldungen (Satz 3) und die weiteren Meldungen nach Abs 2 bis 4.

## Stellen

Nur die genannte Frist ist modelliert.

@nicht-modelliert p18/abs1/satz2: keine Meldefrist dieses Moduls
@nicht-modelliert p18/abs1/satz3: keine Meldefrist dieses Moduls
@nicht-modelliert p18/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p18/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert p18/abs3a: keine Meldefrist dieses Moduls
@nicht-modelliert p18/abs4: keine Meldefrist dieses Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18 Abs 1 GSVG | `gsvg_meldung_beispiele`

namespace AustrianLawLean.GSVG.Meldung

open AustrianLawLean.Grundlagen (Meldefrist)

/-- § 18 Abs 1 Satz 1: Frist der Meldung von Beginn oder Ende der Pflichtversicherung; `none`, wenn weder die
    Voraussetzungen des Beginns noch die des Endes eingetreten sind.
    @key p18/abs1/satz1 -/
def meldeFrist (beginnEingetreten endeEingetreten : Bool) : Option Meldefrist :=
  if beginnEingetreten || endeEingetreten then some (.monate 1) else none

theorem gsvg_meldung_beispiele :
    meldeFrist true false = some (.monate 1) ∧ meldeFrist false true = some (.monate 1) ∧ meldeFrist false false = none := by
  decide

end AustrianLawLean.GSVG.Meldung
