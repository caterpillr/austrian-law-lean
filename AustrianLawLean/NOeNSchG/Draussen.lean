import AustrianLawLean.Draussen.Begriffe

/-!
# NÖ Naturschutzgesetz 2000: Wohnmobile im Grünland, Baumschutz durch die Gemeinde

Fassung: RIS, Landesrecht Niederösterreich, Gesetzesnummer `20000814`, Stand 25. Dezember 2026: § 6 (`LNO40007760`), § 15 (`LNO40007769`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 6 Z 3:** „das Auf- und Abstellen von Wohnwagen, Wohnmobilen oder mobilen Heimen im Grünland außerhalb von“
* **§ 15 Abs 1:** „Wenn es zur Erreichung dieses Zieles unumgänglich ist, kann der auf öffentlichem oder privatem Grund befindliche Baumbestand durch Verordnung des Gemeinderates unter Schutz gestellt werden.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* `noe_zelt_nicht_genannt`: § 6 Z 3 nennt Zelte nicht; ob ein Zelt verboten ist, richtet sich nach Verordnungen der Gemeinde (§ 10 NÖ Polizeistrafgesetz).

## Nicht modelliert

* Die Ausnahmen im § 6 Z 3 (Flächen, die dem ruhenden Verkehr dienen, u. a.) und die genehmigten Campingplätze, Baumschutzverordnungen im Einzelnen, Naturdenkmale.
* Ob ein Ort ‚Grünland‘ außerhalb des Ortsbereichs ist, ist Eingabe `frei`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: NÖ NSchG: Wohnmobile im Grünland (§ 6 Z 3), Baumschutz durch Gemeinderatsverordnung (§ 15) | `noe_zelt_nicht_genannt`, `noe_baum_nur_verordnung`

set_option autoImplicit false

namespace AustrianLawLean.NOeNSchG.Draussen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 6 Z 3: Ist das Abstellen außerhalb vom Ortsbereich im Grünland (`frei`) verboten? Zelte nennt die Ziffer nicht. -/
def wohnwagenVerboten (u : Unterkunft) (o : Ort) : Wertung :=
  match u with
  | .zelt => .nein
  | .wohnmobil => ofBool o.frei

/-- Das Naturschutzgesetz verbietet Zelte nicht.

@key 20000814/p6/z3

@nicht-modelliert 20000814/p15/abs2: Inhalt der Baumschutzverordnung, nicht modelliert
@nicht-modelliert 20000814/p6/t1/satz1: andere Verbote des § 6, nicht Gegenstand der Übersicht
@nicht-modelliert 20000814/p6/z1/satz1: andere Verbote des § 6, nicht Gegenstand der Übersicht
@nicht-modelliert 20000814/p6/z1/strich1: andere Verbote des § 6, nicht Gegenstand der Übersicht
@nicht-modelliert 20000814/p6/z1/strich2: andere Verbote des § 6, nicht Gegenstand der Übersicht
@nicht-modelliert 20000814/p6/z2: andere Verbote des § 6, nicht Gegenstand der Übersicht -/
theorem noe_zelt_nicht_genannt (o : Ort) : wohnwagenVerboten .zelt o = .nein := rfl

/-- § 15: Ein Baum ist nur geschützt, wenn eine Verordnung des Gemeinderates ihn erfasst.

@key 20000814/p15/abs1 -/
def baumGeschuetzt (verordnungErfasst : Wertung) (unumgaenglich : Wertung) : Wertung := und unumgaenglich verordnungErfasst

/-- Ohne Verordnung kein Schutz nach § 15. -/
theorem noe_baum_nur_verordnung (u : Wertung) : baumGeschuetzt .nein u = .nein := by
  cases u <;> rfl

/-- Wer den Baum schützen kann. -/
def baumSchuetzer : Schuetzer := .gemeinderatVerordnung

end AustrianLawLean.NOeNSchG.Draussen
