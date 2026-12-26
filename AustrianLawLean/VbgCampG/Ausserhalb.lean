import AustrianLawLean.Draussen.Begriffe

/-!
# Vorarlberger Campingplatzgesetz: Kampieren außerhalb von Campingplätzen

Fassung: RIS, Landesrecht Vorarlberg, Gesetzesnummer `20000745`, Stand 25. Dezember 2026: § 14 (`LVB40041568`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 14 Abs 2:** „Die Gemeindevertretung kann aus den im Abs. 1 genannten Gründen durch Verordnung bestimmen, dass Zelte, Wohnwagen und ähnliche bewegliche Unterkünfte außerhalb von Campingplätzen nur an bestimmten Orten oder an bestimmten Orten nicht aufgestellt werden dürfen.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* `vbg_nur_gemeinde`: Das Gesetz selbst verbietet nichts; Bürgermeister (Bescheid bei grober Verletzung) und Gemeindevertretung (Verordnung) können.

## Nicht modelliert

* Die Voraussetzungen der Untersagung nach § 14 Abs 1, Strafen, andere Verbote.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Kampieren außerhalb von Campingplätzen: Untersagung und Verordnung (§ 14 VbgCampG) | `vbg_nur_gemeinde`

set_option autoImplicit false

namespace AustrianLawLean.VbgCampG.Ausserhalb

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 14: Verbot nur durch Bescheid des Bürgermeisters oder Verordnung (`gemeindeVerbot`).

@key 20000745/p14/abs1
@key 20000745/p14/abs2 -/
def verboten (u : Unterkunft) (o : Ort) : Wertung := und (ofBool (u == .zelt || u == .wohnmobil)) o.gemeindeVerbot

/-- Ohne Untersagung oder Verordnung kein Verbot. -/
theorem vbg_nur_gemeinde (u : Unterkunft) (o : Ort) (h : o.gemeindeVerbot = .nein) : verboten u o = .nein := by
  cases u <;> simp [verboten, h, und, ofBool]

/-- **Satz:** Mit Untersagung ist auch das Wohnmobil verboten. -/
theorem vbg_wohnmobil_verbot (o : Ort) (h : o.gemeindeVerbot = .ja) : verboten .wohnmobil o = .ja := by
  simp [verboten, h, und, ofBool]

/-- § 14 nennt Zelte, Wohnwagen und ähnliche bewegliche Unterkünfte, das Schlafen im Auto nicht. -/
def autoSchlafen : AutoRegel := .nichtGenannt

end AustrianLawLean.VbgCampG.Ausserhalb
