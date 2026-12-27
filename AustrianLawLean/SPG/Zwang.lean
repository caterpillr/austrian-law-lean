import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wann darf die Polizei Gewalt anwenden? (§ 50 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 50 (`NOR40236090`) in Kraft ab 1. Dezember 2021.

* **Grundsatz:** Was die Polizei nach diesem Gesetz darf, darf sie auch mit Zwang durchsetzen, wenn das Gesetz nichts anderes sagt.
* **Vorher warnen:** Sie muss die Gewalt androhen und ankündigen, wenn der Betroffene da ist.
* **Ausnahme:** bei Notwehr und beim Beenden eines gefährlichen Angriffs, soweit das unerlässlich scheint.
* **Nur so viel wie nötig:** Es gilt das gelindeste Mittel, das zum Erfolg führt.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach § 50 SPG.

* **VwGH 2006/01/0182** (Dokumentnummer `JWR_2006010182_20100908X03`): Körperkraft »darf nur dann Platz greifen, wenn sie notwendig ist, um Menschen angriffs-, widerstands- oder fluchtunfähig zu machen«. »Dies gilt auch für das Anlegen von Handfesseln«.
* **VwGH 2003/09/0040** (Dokumentnummer `JWR_2003090040_20060529X04`): Ist die Festnahme von vornherein rechtswidrig, müssen »auch alle nachfolgenden Akte zur Durchsetzung derselben (etwa auch das Anlegen von Handfesseln) rechtswidrig sein«.

## Befunde

* **Ohne Befugnis kein Zwang** (`spg_zwang`): War schon die Maßnahme rechtswidrig, ist es auch die Gewalt.
* **Handfesseln nicht automatisch** (`spg_zwang`): Auch bei einer erlaubten Festnahme müssen sie notwendig sein.
* **Gefahr allein ersetzt die Warnung nicht** (`spg_zwang_androhen`): Selbst bei einem Angriff entfällt sie nur, soweit das zur Verteidigung unerlässlich scheint.

## Auslegung

* **Selbst wehren:** Aus einem Fehler der Polizei folgt nicht, dass man Widerstand leisten darf. Dagegen gibt es die Beschwerde (§ 88 SPG).

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder. § 50 gilt so seit 1. Dezember 2021.

## Nicht modelliert

* @nicht-modelliert p50/abs3: Das Waffengebrauchsgesetz 1969 regelt Waffen und ihren Einsatz gegen Menschen; siehe `WaffGG.Waffengebrauch`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 50 SPG, VwGH 2006/01/0182, 2003/09/0040 | `spg_zwang`, `spg_zwang_androhen`, `spg_zwang_sachen`

namespace AustrianLawLean.SPG.Zwang

open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

structure Zwangslage where
  /-- Die Voraussetzungen der Befugnis, die durchgesetzt wird, liegen vor. -/
  befugnis : Wertung
  /-- Das Gesetz schließt Zwang für diese Befugnis aus. -/
  zwangAusgeschlossen : Bool
  /-- Die Gewalt ist notwendig, um das Ziel zu erreichen. -/
  notwendig : Wertung
  /-- Sie ist das gelindeste Mittel und bleibt maßvoll. -/
  gelindestesMittel : Wertung
  deriving DecidableEq, Repr

/-- § 50 Abs 1: Darf die Polizei Körperkraft oder Handfesseln einsetzen?
    * @key p50/abs1 -/
def Zwangslage.erlaubt (z : Zwangslage) : Wertung := und z.befugnis (und (ofBool (!z.zwangAusgeschlossen)) (und z.notwendig z.gelindestesMittel))

/-- § 50 Abs 2: Muss sie die Gewalt vorher androhen und ankündigen? `ohneWarnungUnerlaesslich`: Der Verzicht auf die Warnung erscheint für die Verteidigung unerlässlich.
    * @key p50/abs2/satz1
    * @key p50/abs2/satz2 -/
def mussAndrohen (betroffenerAnwesend notwehrOderAngriffBeenden : Bool) (ohneWarnungUnerlaesslich : Wertung) : Wertung :=
  und (ofBool betroffenerAnwesend) (nicht (und (ofBool notwehrOderAngriffBeenden) ohneWarnungUnerlaesslich))

/-- § 50 Abs 4: Darf sie Gewalt gegen Sachen anwenden, etwa eine Tür aufbrechen? `menschenGeschuetzt`: Sie setzt alles daran, dass niemand gefährdet wird.
    * @key p50/abs4/satz1
    * @key p50/abs4/satz2 -/
def gegenSachen (befugnis unerlaesslich menschenGeschuetzt : Wertung) : Wertung := und befugnis (und unerlaesslich menschenGeschuetzt)

/-- Befund: Zwang braucht eine Befugnis, Notwendigkeit und das gelindeste Mittel. -/
theorem spg_zwang :
    Zwangslage.erlaubt ⟨ja, false, ja, ja⟩ = ja ∧ Zwangslage.erlaubt ⟨nein, false, ja, ja⟩ = nein ∧ Zwangslage.erlaubt ⟨ja, true, ja, ja⟩ = nein ∧
    Zwangslage.erlaubt ⟨ja, false, nein, ja⟩ = nein ∧ Zwangslage.erlaubt ⟨ja, false, ja, nein⟩ = nein ∧ Zwangslage.erlaubt ⟨ja, false, offen, ja⟩ = offen := by
  decide

/-- Befund: Die Warnung entfällt nur bei Notwehr oder beim Beenden eines Angriffs, und nur, soweit es unerlässlich ist. -/
theorem spg_zwang_androhen :
    mussAndrohen true false ja = ja ∧ mussAndrohen true true ja = nein ∧ mussAndrohen true true nein = ja ∧ mussAndrohen true true offen = offen ∧ mussAndrohen false false nein = nein := by
  decide

/-- Eine Tür darf die Polizei nur aufbrechen, wenn sie hineindarf und es unerlässlich ist. -/
theorem spg_zwang_sachen :
    gegenSachen ja ja ja = ja ∧ gegenSachen nein ja ja = nein ∧ gegenSachen ja nein ja = nein ∧ gegenSachen ja ja nein = nein ∧ gegenSachen ja offen ja = offen := by
  decide

end AustrianLawLean.SPG.Zwang
