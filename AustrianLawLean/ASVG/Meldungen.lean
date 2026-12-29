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

* **Befund:** Wer arbeitet und Kranken- oder Wochengeld oder eine Pension bezieht, muss das binnen sieben Tagen melden, bei
  Waisen- und Knappschaftspension binnen zwei Wochen (`asvg_meldefristen`).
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
@nicht-modelliert p298/abs2: gerechnet in `AusgleichszulageFeststellung`
@nicht-modelliert p298/abs3: keine Meldefrist dieses Moduls

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 40 Abs 1, 298 Abs 1 ASVG | `asvg_meldefristen`

namespace AustrianLawLean.ASVG.Meldungen

open AustrianLawLean.Grundlagen (Meldefrist)

/-- Für welche Leistung wird bezogen (§ 40 Abs 1 Satz 2)? -/
inductive Leistung where
  /-- Kranken-, Wochen-, Rehabilitations- oder Wiedereingliederungsgeld (Z 1). -/
  | krankenWochenRehaWiedereingliederung
  /-- Pension aus der Pensionsversicherung außer den folgenden (Z 2). -/
  | pension
  /-- Knappschaftspension, Knappschaftssold oder Waisenpension (von Z 2 ausgenommen). -/
  | knappschaftOderWaisenpension
  /-- Andere Leistung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Was ändert sich? -/
inductive Aenderung where
  /-- Wohnsitz des Zahlungsempfängers oder des Anspruchsberechtigten. -/
  | wohnsitz
  /-- Sonst ein Umstand, der für den Fortbestand der Bezugsberechtigung maßgebend ist. -/
  | bezug
  /-- Aufnahme einer Erwerbstätigkeit, Höhe oder Änderung des Erwerbseinkommens. -/
  | erwerb
  deriving DecidableEq, Repr

/-- § 40 Abs 1: Die Frist der Meldung. Sieben Tage gelten nur für Erwerbsmeldungen der in Satz 2 genannten Leistungen.
    @key p40/abs1/satz1, p40/abs1/satz2 -/
def meldeFrist : Leistung → Aenderung → Meldefrist
  | .krankenWochenRehaWiedereingliederung, .erwerb => .tage 7
  | .pension, .erwerb => .tage 7
  | _, _ => .wochen 2

/-- § 298 Abs 1: Die Änderung des Nettoeinkommens oder der Richtsatzumstände ist „gemäß § 40“ anzuzeigen; die Frist
    ergibt sich aus § 40 Abs 1 (`l` ist die Pension, zu der die Ausgleichszulage gehört).
    @key p298/abs1 -/
def ausgleichszulageFrist (l : Leistung) (a : Aenderung) : Meldefrist := meldeFrist l a

theorem asvg_meldefristen :
    meldeFrist .pension .erwerb = .tage 7 ∧ meldeFrist .krankenWochenRehaWiedereingliederung .erwerb = .tage 7 ∧
    meldeFrist .knappschaftOderWaisenpension .erwerb = .wochen 2 ∧ meldeFrist .pension .wohnsitz = .wochen 2 ∧
    meldeFrist .sonstige .erwerb = .wochen 2 ∧ ausgleichszulageFrist .pension .bezug = .wochen 2 := by decide

end AustrianLawLean.ASVG.Meldungen
