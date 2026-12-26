import AustrianLawLean.Draussen.Begriffe

/-!
# NÖ Naturschutzgesetz 2000: Wohnmobile im Grünland, Baumschutz durch die Gemeinde

Fassung: RIS, Landesrecht Niederösterreich, Gesetzesnummer `20000814`, Stand 25. Dezember 2026: § 6 (`LNO40007760`), § 15 (`LNO40007769`), § 12 (Naturdenkmal). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 6 Z 3:** „das Auf- und Abstellen von Wohnwagen, Wohnmobilen oder mobilen Heimen im Grünland außerhalb von“
* **§ 15 Abs 1:** „Wenn es zur Erreichung dieses Zieles unumgänglich ist, kann der auf öffentlichem oder privatem Grund befindliche Baumbestand durch Verordnung des Gemeinderates unter Schutz gestellt werden.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** § 6 Z 3 nennt Zelte nicht; ob ein Zelt verboten ist, richtet sich nach Verordnungen der Gemeinde (§ 10 NÖ
  Polizeistrafgesetz) (`noe_zelt_nicht_genannt`).
* **Befund:** Eine kundgemachte Baumschutzverordnung gilt, bis sie aufgehoben ist (`noe_baum_verordnung_gilt`).

## Nicht modelliert

* Genehmigte Campingplätze, Baumschutzverordnungen und Naturdenkmal-Erklärungen im Einzelnen. Ob eine Verordnung nach § 15 Abs 1
  ‚unumgänglich‘ war, prüft der VfGH, nicht die Funktion.
* Ob ein Ort ‚Grünland‘ außerhalb des Ortsbereichs ist, ist Eingabe `frei`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: NÖ NSchG: Wohnmobile im Grünland (§ 6 Z 3), Baumschutz durch Gemeinderatsverordnung (§ 15) | `noe_zelt_nicht_genannt`, `noe_baum_verordnung_gilt`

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

/-- § 15: Ein Baum ist nach dieser Bestimmung geschützt, wenn eine kundgemachte Verordnung des Gemeinderates ihn erfasst.

@key 20000814/p15/abs1 -/
def baumGeschuetzt (verordnungErfasst : Wertung) : Wertung := verordnungErfasst

/-- **Satz:** Ohne Verordnung kein Schutz, mit erfassender Verordnung Schutz. -/
theorem noe_baum_verordnung_gilt : baumGeschuetzt .nein = .nein ∧ baumGeschuetzt .ja = .ja := ⟨rfl, rfl⟩

/-- **Satz:** Außerhalb des Grünlands außerhalb des Ortsbereichs greift § 6 Z 3 nicht. -/
theorem noe_wohnmobil_nicht_frei (o : Ort) (h : o.frei = false) : wohnwagenVerboten .wohnmobil o = .nein := by
  simp [wohnwagenVerboten, h, ofBool]

/-- Wer den Baum schützen kann: die Gemeinde durch Verordnung (§ 15) und die Behörde durch Bescheid (§ 12). -/
def baumSchuetzer : List Schuetzer := [.gemeinderatVerordnung, .behoerdeNaturdenkmal]

/-- § 15 Abs 2 Z 4: Die Verordnung legt fest, ob und in welchem Ausmaß Ersatz zu pflanzen ist. -/
def ersatzRegel : Ersatzregel := .verordnungLegtFest

end AustrianLawLean.NOeNSchG.Draussen
