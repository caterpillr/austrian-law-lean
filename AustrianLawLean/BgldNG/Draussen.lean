import AustrianLawLean.Draussen.Begriffe

/-!
# Burgenländisches Naturschutzgesetz 1990: Campieren in der freien Landschaft, Naturdenkmale

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer `10000254`, Stand 25. Dezember 2026: § 11 (`LBG40022999`), § 12 (`LBG12006146`), § 27 (`LBG12003957`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 12 Abs 1:** „In der freien Landschaft (§ 11) ist es verboten, außerhalb von behördlich bewilligten Camping- oder Mobilheimplätzen zu campieren oder Wohnwagen bzw. Wohnmobile abzustellen.“
* **§ 27 Abs 1:** „Zu Naturdenkmalen können durch Bescheid der Behörde erklärt werden:“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* `bgld_zustimmung_egal`: Die Zustimmung der Person, der der Grund gehört, ist keine Ausnahme.

## Nicht modelliert

* § 12 Abs 2 (kurzes Abstellen auf Flächen des ruhenden Verkehrs, Baustellen, Zeltlager) und die Fassung ab 1. Jänner 2027 (angezeigte Stell- und Mikrocampingplätze).
* Was freie Landschaft ist (§ 11), ist Eingabe `frei`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Campieren in der freien Landschaft (§ 12 Bgld. NG) | `bgld_zustimmung_egal`

set_option autoImplicit false

namespace AustrianLawLean.BgldNG.Draussen

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 12 Abs 1: Campieren und Abstellen in der freien Landschaft außerhalb bewilligter Plätze.

@key 10000254/p12/abs1

@nicht-modelliert 10000254/p12/abs2: Ausnahmen vom Verbot, in den Hinweisen der Seite nur genannt -/
def verboten (_u : Unterkunft) (o : Ort) : Wertung := ofBool o.frei

/-- Zustimmung ändert nichts. -/
theorem bgld_zustimmung_egal (u : Unterkunft) (o : Ort) (z : Bool) :
    verboten u { o with zustimmung := z } = verboten u o := rfl

/-- § 27: Naturdenkmal nur durch Bescheid der Behörde. -/
def baumSchuetzer : Schuetzer := .behoerdeNaturdenkmal

end AustrianLawLean.BgldNG.Draussen
