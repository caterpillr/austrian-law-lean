import AustrianLawLean.Draussen.Begriffe

/-!
# Oö. Tourismusgesetz 2018: Campieren außerhalb von Campingplätzen

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer `20000953`, Stand 25. Dezember 2026: § 70 (`LOO40022333`), § 76 (`LOO40022339`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 76 Abs 4:** „Ungeachtet einer Verordnung nach Abs. 1 ist das Campieren außerhalb von Campingplätzen zulässig, sofern die bzw. der über diese Grundfläche Verfügungsberechtigte das Campieren ohne die Absicht auf Erzielung eines wirtschaftlichen Vorteils duldet.“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* `ooe_duldung`: Duldet die verfügungsberechtigte Person ohne Gewinnabsicht, wirkt die Verordnung nicht.

## Nicht modelliert

* § 70 (Begriff des Campierens: über ein kurzes Verweilen hinaus; wann eine Fläche als Campingplatz gilt), Kennzeichnung, Strafen.
* Andere Verbote (Forstgesetz, Naturschutz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Campieren: Verordnung der Gemeinde, Duldung ohne Gewinnabsicht (§ 76 Oö. TourismusG) | `ooe_duldung`

set_option autoImplicit false

namespace AustrianLawLean.OoeTourismusG.Campieren

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 76 Abs 1 und 4: Verbot nur durch Verordnung der Gemeinde; `zustimmung` heißt hier: die verfügungsberechtigte Person duldet
ohne Gewinnabsicht.

@key 20000953/p76/abs1
@key 20000953/p76/abs4

@nicht-modelliert 20000953/p76/abs2: Kennzeichnung und Durchsetzung der Verordnung, kein Tatbestand
@nicht-modelliert 20000953/p76/abs3: Kennzeichnung und Durchsetzung der Verordnung, kein Tatbestand -/
def verboten (_u : Unterkunft) (o : Ort) : Wertung := und o.gemeindeVerbot (ofBool (!o.zustimmung))

/-- Bei Duldung ohne Gewinnabsicht kein Verbot. -/
theorem ooe_duldung (u : Unterkunft) (o : Ort) (h : o.zustimmung = true) : verboten u o = .nein := by
  cases hv : o.gemeindeVerbot <;> simp [verboten, h, hv, und, ofBool]

/-- **Satz:** Ohne Duldung gilt, was die Verordnung sagt, auch wenn es offen ist. -/
theorem ooe_ohne_duldung (u : Unterkunft) (o : Ort) (h : o.zustimmung = false) : verboten u o = o.gemeindeVerbot := by
  cases hv : o.gemeindeVerbot <;> simp [verboten, h, hv, und, ofBool]

/-- § 70 Abs 2: Campieren ist der Aufenthalt über ein kurzes Verweilen hinaus (mehr als 90 Minuten in drei Stunden), auch in oder
neben einem abgestellten Fahrzeug. -/
def autoSchlafen : AutoRegel := .erfasst

end AustrianLawLean.OoeTourismusG.Campieren
