import AustrianLawLean.Nationalparks.Begriffe

/-!
# Nationalpark Neusiedler See – Seewinkel: Regeln für Besucher

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer `20001561`, Stand 26. Dezember 2026: § 5 (`LBG40029135`).
Natur- und Landschaftsschutzverordnung Neusiedlersee, Gesetzesnummer `20000374`: § 1 (`LBG40006056`), § 2 (`LBG40006057`),
§ 7 (`LBG40006062`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 5 Abs 1:** „In der Naturzone (§ 3 Z 4) ist das Betreten, der Aufenthalt sowie jeder Eingriff verboten.“
* **§ 5 Abs 2:** „Das Betreten der Bewahrungszone ist grundsätzlich nur auf markierten Wegen gestattet.“
* **§ 2 lit f der Verordnung:** „die Schilfflächen außerhalb der dem öffentlichen Verkehr dienenden Wege und Kanäle in der Zeit vom 1. April bis 31. Juli unbefugt zu betreten,“
* **§ 2 lit h der Verordnung:** „zu zelten, zu lagern sowie Wohnwagen abzustellen,“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** In der Naturzone darf die Fläche nicht betreten werden; die Ausnahmen (§ 5 Abs 3) betreffen Vereinbarungen und die
  Nationalparkgesellschaft, nicht Besucher (`naturzone_nicht_betreten`).
* **Befund:** Zelten und Lagern verbietet die Verordnung Neusiedlersee, aber nur in ihrem Gebiet (§ 1): am See und in den
  Gemeinden um ihn, nicht im ganzen Nationalpark (`zelten_nur_im_gebiet`).
* **Befund:** Hunde, Feuer und Rad nennt weder das Gesetz noch die Verordnung eigens; in der Bewahrungszone ist jeder Aufenthalt
  und Eingriff verboten, der die Ziele gefährdet (§ 5 Abs 2).

## Nicht modelliert

* Ausnahmen des § 5 Abs 3 und 4 und Bewilligungen nach § 6.
* Die Zonenpläne und die Jagd- und Fischereipläne (§ 7 des Gesetzes).
* Von der Verordnung Neusiedlersee: die übrigen Verbote des § 2 (geschützte Pflanzen, Tiere, Brutkolonien, Schilfbrand,
  Wohnboote), die Ausnahmen der Nutzung (§ 4) und Bewilligungen (§ 6).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Nationalpark Neusiedler See – Seewinkel: Regeln für Besucher | `naturzone_nicht_betreten`

set_option autoImplicit false

namespace AustrianLawLean.Nationalparks.NeusiedlerSee

open AustrianLawLean.Nationalparks

/-- Kern- oder Naturzone. -/
def kern : Thema → Wert
  | .wege => .betretenVerboten
  | .hund => .betretenVerboten
  | .zelten => .betretenVerboten
  | .feuer => .betretenVerboten
  | .pflanzen => .betretenVerboten
  | .rad => .betretenVerboten

/-- § 2 lit h der Verordnung: Zelten und Lagern ist in ihrem Gebiet (`imGebiet`, § 1) verboten; außerhalb bleibt
    § 5 Abs 2 des Gesetzes. -/
def zelten (imGebiet : Bool) : Wert := if imGebiet then .zeltenLagernVerboten else .gefaehrdend

/-- § 2 lit f der Verordnung: Schilfflächen vom 1. April bis 31. Juli (`aprilBisJuli`) abseits der öffentlichen Wege und
    Kanäle (`abseits`) unbefugt zu betreten ist verboten. `false` heißt nur: lit f verbietet es nicht. -/
def schilfsperre (aprilBisJuli abseits befugt : Bool) : Bool := aprilBisJuli && abseits && !befugt

/-- Außen- oder Bewahrungszone. -/
def aussen : Thema → Wert
  | .wege => .nurMarkierteWege
  | .hund => .gefaehrdend
  | .zelten => .zeltenLagernVerboten
  | .feuer => .gefaehrdend
  | .pflanzen => .gefaehrdend
  | .rad => .gefaehrdend

/-- Beide Zonen. -/
def regel : Zone → Thema → Wert
  | .kern => kern
  | .aussen => aussen

/-- **Naturzone:** zu keinem der sechs Themen etwas anderes als das Betretungsverbot. -/
theorem naturzone_nicht_betreten (t : Thema) : regel .kern t = .betretenVerboten := by
  cases t <;> rfl

/-- **Bewahrungszone:** Betreten nur auf markierten Wegen. -/
theorem bewahrung_wege : regel .aussen .wege = .nurMarkierteWege := rfl

/-- **Satz:** Das Zeltverbot der Verordnung gilt im Gebiet des § 1; die Tabelle gibt diesen Wert an. -/
theorem zelten_nur_im_gebiet :
    zelten true = regel .aussen .zelten ∧ zelten false = .gefaehrdend := ⟨rfl, rfl⟩

/-- **Satz:** Die Schilfsperre greift nur im Zeitraum, abseits der Wege und ohne Befugnis. -/
theorem schilfsperre_genau (z a b : Bool) :
    schilfsperre z a b = true ↔ z = true ∧ a = true ∧ b = false := by
  cases z <;> cases a <;> cases b <;> decide

end AustrianLawLean.Nationalparks.NeusiedlerSee
