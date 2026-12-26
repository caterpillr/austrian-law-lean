import AustrianLawLean.Nationalparks.Begriffe

/-!
# Nationalpark Neusiedler See – Seewinkel: Regeln für Besucher

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer `20001561`, Stand 26. Dezember 2026: § 5 (`LBG40029135`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 5 Abs 1:** „In der Naturzone (§ 3 Z 4) ist das Betreten, der Aufenthalt sowie jeder Eingriff verboten.“
* **§ 5 Abs 2:** „Das Betreten der Bewahrungszone ist grundsätzlich nur auf markierten Wegen gestattet.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** In der Naturzone darf die Fläche nicht betreten werden; die Ausnahmen (§ 5 Abs 3) betreffen Vereinbarungen und die
  Nationalparkgesellschaft, nicht Besucher (`naturzone_nicht_betreten`).
* **Befund:** Hunde, Zelten, Feuer und Rad nennt das Gesetz nicht; in der Bewahrungszone ist jeder Aufenthalt und Eingriff
  verboten, der die Ziele gefährdet.

## Nicht modelliert

* Ausnahmen des § 5 Abs 3 und 4 und Bewilligungen nach § 6.
* Die Zonenpläne der Verordnung und die Jagd- und Fischereipläne (§ 7).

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

/-- Außen- oder Bewahrungszone. -/
def aussen : Thema → Wert
  | .wege => .nurMarkierteWege
  | .hund => .nichtGenannt
  | .zelten => .nichtGenannt
  | .feuer => .nichtGenannt
  | .pflanzen => .gefaehrdend
  | .rad => .nichtGenannt

/-- Beide Zonen. -/
def regel : Zone → Thema → Wert
  | .kern => kern
  | .aussen => aussen

/-- **Naturzone:** zu keinem der sechs Themen etwas anderes als das Betretungsverbot. -/
theorem naturzone_nicht_betreten (t : Thema) : regel .kern t = .betretenVerboten := by
  cases t <;> rfl

/-- **Bewahrungszone:** Betreten nur auf markierten Wegen. -/
theorem bewahrung_wege : regel .aussen .wege = .nurMarkierteWege := rfl

end AustrianLawLean.Nationalparks.NeusiedlerSee
