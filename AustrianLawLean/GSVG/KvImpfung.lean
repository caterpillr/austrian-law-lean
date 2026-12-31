import AustrianLawLean.ASVG.Anwendungsregeln718

/-!
# GSVG: Impfung gegen SARS-CoV-2 (§ 384, § 418 Abs 2)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Gesetzesnummer `10008422`. § 384 (`NOR40269482`), § 418
(`NOR40269484`). BGBl. I Nr. 147/2026 ändert diese Paragraphen nicht.

§ 384 in dieser Fassung gilt vom 1. April 2025 (§ 418 Abs 1 Z 4) bis zum Außerkrafttreten ‚mit 31. März 2027‘ (§ 418 Abs 2),
wie § 747 ASVG; die Zeit und die Regel zur Zuzahlung stehen in `ASVG.Anwendungsregeln718`. Anders als das ASVG nennt das GSVG
keine öffentlichen Apotheken.

Zitate:
* **§ 384 Abs 1 GSVG:** „sind berechtigt, Impfungen gegen SARS-CoV-2 mit dem vom Bund zur Verfügung gestellten und finanzierten Impfstoff auf Rechnung der Sozialversicherungsanstalt durchzuführen.“
* **§ 384 Abs 2 GSVG:** „ein pauschales Honorar in Höhe von 15 Euro zu bezahlen.“ „Zuzahlungen der Patientinnen und Patienten sind unzulässig.“
* **§ 418 Abs 2 GSVG:** „§ 384 samt Überschrift tritt mit 31. März 2027 außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu diesen Paragraphen nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz**
* ‚Mit 31. März 2027 außer Kraft‘: Das RIS führt die Fassung bis 30. März 2027; das Modell folgt dem (wie im ASVG-Modul).
  Gegenlesart: Der 31. März ist noch erfasst.

## Befunde

* Versicherte zahlen an diesen Stellen nichts zu (`gsvg_impfung384`).

## Annahmen und Lesarten

* Die Sozialversicherungsanstalt nach § 384 ist die der Selbständigen; wer versichert ist, ist Voraussetzung der Frage.
* Außerhalb des Zeitraums oder an einer nicht genannten Stelle sagt § 384 nichts (offen).

## Nicht modelliert

@nicht-modelliert p384/abs2/satz3: Kostenersatz des Bundes an die Anstalt
@nicht-modelliert p418/abs4/satz1-2: Fristen des Trägers für den Kostenersatz durch den Bund, ohne Folge für Versicherte

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 384, 418 Abs 2 GSVG (Impfung gegen SARS-CoV-2) | `gsvg_impfung384`

set_option autoImplicit false

namespace AustrianLawLean.GSVG.KvImpfung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.ASVG.Anwendungsregeln718 (Impfstelle)

/-- § 384 Abs 1 mit § 418 Abs 2: Darf die Stelle mit dem Bundesimpfstoff auf Rechnung der Anstalt impfen? Ja für
    niedergelassene Ärzte, Gruppenpraxen, Primärversorgungseinheiten und selbständige Ambulatorien im Geltungszeitraum; sonst
    sagt Abs 1 nichts (offen).
    @key p384/abs1
    @key p418/abs2 -/
def darfImpfen384 (tag : Datum) (stelle : Impfstelle) (bundesimpfstoff : Bool) : Wertung :=
  if ASVG.Anwendungsregeln718.gelesen747 tag && bundesimpfstoff && (stelle == .niedergelassen || stelle == .ambulatorium)
  then .ja else .offen

/-- § 384 Abs 2 Satz 2 und Abs 3: Darf von der geimpften Person eine Zuzahlung verlangt werden? `nein` im Geltungszeitraum an
    einer genannten Stelle (auch öffentliche Impfstelle) mit dem Bundesimpfstoff, sonst offen.
    @key p384/abs2/satz2
    @key p384/abs3 -/
def zuzahlung384 (tag : Datum) (stelle : Impfstelle) (bundesimpfstoff : Bool) : Wertung :=
  ASVG.Anwendungsregeln718.zuzahlung747 tag stelle bundesimpfstoff

/-- § 384 Abs 2 Satz 1 und Abs 3: Honorar der Anstalt in Cent für `anzahl` Impfungen; `none`, wo § 384 nichts sagt.
    @key p384/abs2/satz1 -/
def honorar384 (tag : Datum) (stelle : Impfstelle) (bundesimpfstoff : Bool) (anzahl : Nat) : Option Nat :=
  ASVG.Anwendungsregeln718.honorar747 tag bundesimpfstoff (.impfungen stelle anzahl)

/-! ## Sätze -/

/-- Im Zeitraum zahlt an den genannten Stellen niemand zu; 1. April 2025 und 30. März 2027 sind die Grenztage. -/
theorem gsvg_impfung384 :
    zuzahlung384 ⟨2025, 4, 1⟩ .niedergelassen true = .nein ∧ zuzahlung384 ⟨2025, 3, 31⟩ .niedergelassen true = .offen ∧
    zuzahlung384 ⟨2027, 3, 30⟩ .oeffentlich true = .nein ∧ zuzahlung384 ⟨2027, 3, 31⟩ .oeffentlich true = .offen ∧
    zuzahlung384 ⟨2026, 6, 1⟩ .sonst true = .offen ∧ zuzahlung384 ⟨2026, 6, 1⟩ .ambulatorium false = .offen ∧
    darfImpfen384 ⟨2026, 6, 1⟩ .niedergelassen true = .ja ∧ darfImpfen384 ⟨2026, 6, 1⟩ .ambulatorium true = .ja ∧
    darfImpfen384 ⟨2026, 6, 1⟩ .oeffentlich true = .offen ∧ darfImpfen384 ⟨2026, 6, 1⟩ .niedergelassen false = .offen ∧
    darfImpfen384 ⟨2027, 3, 31⟩ .niedergelassen true = .offen ∧ honorar384 ⟨2026, 6, 1⟩ .oeffentlich true 3 = some 4500 ∧
    honorar384 ⟨2026, 6, 1⟩ .sonst true 1 = none ∧ honorar384 ⟨2025, 3, 31⟩ .niedergelassen true 1 = none := by
  decide +kernel

end AustrianLawLean.GSVG.KvImpfung
