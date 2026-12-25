import AustrianLawLean.Draussen.Begriffe

/-!
# Steiermärkisches Landes-Sicherheitsgesetz: Zelten außerhalb von Campingplätzen

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20000211`, Stand 25. Dezember 2026: § 1 (`LST40033359`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 1 Abs 3:** „insbesondere bei Zustimmung der Eigentümerin/des Eigentümers oder der/des sonst Verfügungsberechtigten der Liegenschaft“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* `stmk_zustimmung`: Eine Verordnung der Gemeinde muss die Zustimmung als Ausnahme vorsehen.

## Nicht modelliert

* Inhalt und Grenzen der Verordnung im Einzelnen, Rettungseinsatz, Strafen, andere Verbote.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zelte, Wohnwagen und Wohnmobile: Verordnung der Gemeinde (§ 1 Abs 3 StLSG) | `stmk_zustimmung`

set_option autoImplicit false

namespace AustrianLawLean.StLSG.Zelten

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 1 Abs 3: Verbot nur durch Verordnung der Gemeinde; die Verordnung muss Ausnahmen bestimmen, jedenfalls bei Zustimmung der
verfügungsberechtigten Person (*Lesart*: die Funktion rechnet die gesetzmäßige Verordnung).

@key 20000211/p1/abs3 -/
def verboten (_u : Unterkunft) (o : Ort) : Wertung := und o.gemeindeVerbot (ofBool (!o.zustimmung))

/-- Bei Zustimmung kein Verbot. -/
theorem stmk_zustimmung (u : Unterkunft) (o : Ort) (h : o.zustimmung = true) : verboten u o = .nein := by
  cases o with
  | mk f hg z v e t => cases v <;> simp_all [verboten, und, ofBool]

end AustrianLawLean.StLSG.Zelten
