import AustrianLawLean.Draussen.Begriffe

/-!
# Steiermärkisches Landes-Sicherheitsgesetz: Zelten außerhalb von Campingplätzen

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20000211`, Stand 25. Dezember 2026: § 1 (`LST40033359`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 1 Abs 3:** „insbesondere bei Zustimmung der Eigentümerin/des Eigentümers oder der/des sonst Verfügungsberechtigten der Liegenschaft“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Eine Verordnung muss Ausnahmen bestimmen, insbesondere bei Zustimmung; was die Ausnahme genau verlangt, steht in ihr.
  Mit Erlaubnis ist das Ergebnis deshalb offen (`stmk_zustimmung`).

## Nicht modelliert

* Inhalt und Grenzen der Verordnung im Einzelnen, Rettungseinsatz, Strafen, andere Verbote.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zelte, Wohnwagen und Wohnmobile: Verordnung der Gemeinde (§ 1 Abs 3 StLSG) | `stmk_zustimmung`

set_option autoImplicit false

namespace AustrianLawLean.StLSG.Zelten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 1 Abs 3: Verbot nur durch Verordnung der Gemeinde. Die Verordnung hat zu bestimmen, unter welchen Voraussetzungen es nicht
gilt, insbesondere bei Zustimmung der verfügungsberechtigten Person: Ob Ihre Erlaubnis genügt, steht in der Verordnung.

@key 20000211/p1/abs3 -/
def verboten (_u : Unterkunft) (o : Ort) : Wertung := und o.gemeindeVerbot (if o.zustimmung then .offen else .ja)

/-- **Satz:** Bei Zustimmung ist es nie sicher verboten. -/
theorem stmk_zustimmung (u : Unterkunft) (o : Ort) (h : o.zustimmung = true) : verboten u o ≠ .ja := by
  cases hv : o.gemeindeVerbot <;> simp [verboten, h, hv, und]

/-- **Satz:** Ohne Zustimmung gilt, was die Verordnung sagt. -/
theorem stmk_ohne_zustimmung (u : Unterkunft) (o : Ort) (h : o.zustimmung = false) : verboten u o = o.gemeindeVerbot := by
  cases hv : o.gemeindeVerbot <;> simp [verboten, h, hv, und]

/-- § 1 Abs 3 nennt Zelte, Wohnwagen, Wohnmobile und ähnliche bewegliche Unterkünfte, das Schlafen im Auto nicht. -/
def autoSchlafen : AutoRegel := .nichtGenannt

end AustrianLawLean.StLSG.Zelten
