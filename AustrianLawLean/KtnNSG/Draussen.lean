import AustrianLawLean.Draussen.Begriffe

/-!
# Kärntner Naturschutzgesetz 2002: Zelten in der freien Landschaft, örtliche Naturdenkmale

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer `20000118`, Stand 25. Dezember 2026: § 15 (`LKT40015748`), § 32a (`LKT40003631`), § 5 (freie Landschaft), §§ 28, 29, 31 (Naturdenkmale der Bezirksverwaltungsbehörde). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 15 Abs 1:** „In der freien Landschaft ist es verboten, außerhalb von behördlich bewilligten Campingplätzen und sonstigen im Zusammenhang mit Wohngebäuden stehenden, besonders gestalteten Flächen wie Vorgärten, Haus- und Obstgärten zu zelten oder Wohnwagen abzustellen. Als Wohnwagen gelten auch Wohnmobile.“
* **§ 32a Abs 1:** „dürfen von der Gemeinde durch Bescheid zu örtlichen Naturdenkmalen erklärt werden.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Zelten im Haus- oder Obstgarten bei einem Wohngebäude ist nicht verboten (`ktn_garten`); außerhalb der freien
  Landschaft greift § 15 nicht (`ktn_nicht_frei`).

## Nicht modelliert

* Ausnahmen des § 15 Abs 2 (alpines Biwakieren, Fischer-Wetterschutz, Zeltlager, kurzes Abstellen auf Flächen des ruhenden Verkehrs, Baustellen).
* Was die freie Landschaft ist (§ 5), ist Eingabe `frei`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zelten in der freien Landschaft (§ 15 K-NSG), örtliche Naturdenkmale (§ 32a) | `ktn_garten`, `ktn_zustimmung_egal`

set_option autoImplicit false

namespace AustrianLawLean.KtnNSG.Draussen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 15 Abs 1: Zelte und Wohnwagen (auch Wohnmobile) in der freien Landschaft (`frei`), außer in Gärten bei Wohngebäuden.

@key 20000118/p15/abs1

@nicht-modelliert 20000118/p15/abs2: Ausnahmen vom Zeltverbot (Biwak, Fischerei, Zeltlager u. a.) sind nicht modelliert
@nicht-modelliert 20000118/p15/abs3: Ausnahmen vom Zeltverbot (Biwak, Fischerei, Zeltlager u. a.) sind nicht modelliert
@nicht-modelliert 20000118/p15/abs4: Ausnahmen vom Zeltverbot (Biwak, Fischerei, Zeltlager u. a.) sind nicht modelliert -/
def verboten (_u : Unterkunft) (o : Ort) : Wertung := ofBool (o.frei && !o.hausgarten)

/-- Im Garten beim Wohnhaus nicht verboten. -/
theorem ktn_garten (u : Unterkunft) (o : Ort) (h : o.hausgarten = true) : verboten u o = .nein := by
  simp [verboten, h, ofBool]

/-- Zustimmung ändert nichts. -/
theorem ktn_zustimmung_egal (u : Unterkunft) (o : Ort) (z : Bool) :
    verboten u { o with zustimmung := z } = verboten u o := rfl

/-- **Satz:** Außerhalb der freien Landschaft greift § 15 nicht. -/
theorem ktn_nicht_frei (u : Unterkunft) (o : Ort) (h : o.frei = false) : verboten u o = .nein := by
  simp [verboten, h, ofBool]

/-- §§ 28, 32a: Naturdenkmale erklärt die Bezirksverwaltungsbehörde, örtliche die Gemeinde. -/
def baumSchuetzer : List Schuetzer := [.behoerdeNaturdenkmal, .gemeindeBescheid]

/-- §§ 29, 31, 32a: Eingriffe brauchen eine Bewilligung; Ersatz nennen die Bestimmungen nicht. -/
def ersatzRegel : Ersatzregel := .nichtGenannt

/-- § 15 nennt Zelte, Wohnwagen und Wohnmobile, das Schlafen im Auto nicht. -/
def autoSchlafen : AutoRegel := .nichtGenannt

end AustrianLawLean.KtnNSG.Draussen
