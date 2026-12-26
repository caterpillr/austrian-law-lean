import AustrianLawLean.Grundlagen.Meldefrist

/-!
# ASVG: Meldungen der Zahlungsempfänger (§§ 40 Abs 1, 298 Abs 1 ASVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. ASVG § 40 (`NOR40270804`), § 298 (`NOR40114517`). Gesetzesnummer `10008147`.

Zitate:
* **§ 40 Abs 1 Satz 1 und 2 ASVG** (`NOR40270804`): „Die Zahlungsempfänger (§ 106) sind verpflichtet, jede Änderung in den
  für den Fortbestand der Bezugsberechtigung maßgebenden Verhältnissen sowie jede Änderung ihres Wohnsitzes bzw. des
  Wohnsitzes des Anspruchsberechtigten, soweit im folgenden nichts anderes bestimmt wird, binnen zwei Wochen dem
  zuständigen Versicherungsträger anzuzeigen. Personen, die Anspruch haben 1. auf Kranken- oder Wochen- oder
  Rehabilitations- oder Wiedereingliederungsgeld, 2. auf Pensionen aus der Pensionsversicherung mit Ausnahme der Ansprüche
  auf Knappschaftspensionen und Knappschaftssold sowie Waisenpensionen, haben während des Leistungsbezuges jede Aufnahme
  einer Erwerbstätigkeit sowie die Höhe des Erwerbseinkommens und jede Änderung der Höhe des Erwerbseinkommens binnen
  sieben Tagen zu melden, soweit dies für den Fortbestand und das Ausmaß der Bezugsberechtigung maßgebend ist.“
* **§ 298 Abs 1 ASVG** (`NOR40114517`): „Der Pensionsberechtigte, der eine Ausgleichszulage bezieht, ist verpflichtet, jede
  Änderung des Nettoeinkommens oder der Umstände, die eine Änderung des Richtsatzes bedingen, dem Träger der
  Pensionsversicherung gemäß § 40 anzuzeigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. 12. 2026: `ris.py judikatur "ASVG §40"` bei Vwgh (2 Rechtssätze) und Justiz (19 Rechtssätze, 10
angezeigt), `"ASVG §298"` bei Justiz (10). Keine Entscheidung wurde für die hier gerechneten Fristen ausgewertet.

## Befunde

* Erwerbseinkommen ist bei Kranken-, Wochen-, Rehabilitations-, Wiedereingliederungsgeld und bei Pensionen (ohne Waisen-
  und Knappschaftspensionen) schon binnen sieben Tagen zu melden, sonst gilt die allgemeine Frist von zwei Wochen
  (`asvg_meldefristen`).

## Nicht modelliert

* Ob eine Änderung für den Bezug maßgebend ist, die Krankenordnung (§ 40 Abs 3), Antragsteller (§ 40 Abs 2) und die
  Meldepflichten anderer Versicherungsgesetze (GSVG, BSVG).

## Stellen

Nur die genannten Fristen sind modelliert.

@nicht-modelliert p40/abs1/s1/satz1: keine Meldefrist dieses Moduls
@nicht-modelliert p40/abs1/s1/satz2: keine Meldefrist dieses Moduls
@nicht-modelliert p40/abs1/z1: keine Meldefrist dieses Moduls
@nicht-modelliert p40/abs1/z2: keine Meldefrist dieses Moduls
@nicht-modelliert p40/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p40/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert p298/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert p298/abs3: keine Meldefrist dieses Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40 Abs 1, 298 Abs 1 ASVG | `asvg_meldefristen`

namespace AustrianLawLean.ASVG.Meldungen

open AustrianLawLean.Grundlagen (Meldefrist)

/-- § 40 Abs 1: Die Frist einer Meldung. `erwerbAusgenommen`: Die Person hat Anspruch auf eine Leistung nach Satz 2 und
    die Änderung betrifft Erwerbstätigkeit oder Erwerbseinkommen.
    @key p40/abs1/satz1, p40/abs1/satz2 -/
def frist (erwerbsmeldungSatz2 : Bool) : Meldefrist := if erwerbsmeldungSatz2 then .tage 7 else .wochen 2

/-- § 298 Abs 1: Die Änderung des Nettoeinkommens oder der Richtsatzumstände ist „gemäß § 40“ anzuzeigen; die Frist
    richtet sich danach, ob es eine Erwerbseinkommensmeldung nach Satz 2 ist.
    @key p298/abs1 -/
def ausgleichszulageFrist (erwerbsmeldungSatz2 : Bool) : Meldefrist := frist erwerbsmeldungSatz2

theorem asvg_meldefristen :
    frist false = .wochen 2 ∧ frist true = .tage 7 ∧ ausgleichszulageFrist false = .wochen 2 := by decide

end AustrianLawLean.ASVG.Meldungen
