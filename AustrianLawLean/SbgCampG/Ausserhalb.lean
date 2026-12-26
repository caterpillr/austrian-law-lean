import AustrianLawLean.Draussen.Begriffe

/-!
# Salzburger Campingplatzgesetz: Campieren außerhalb von Campingplätzen

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20000849`, Stand 25. Dezember 2026: § 2 (`LSB40031099`), § 13 (`LSB40014888`). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 2 Z 1:** „Campieren: das Aufstellen von Zelten, Wohnmobilen und Wohnwagen zum Zweck des Aufenthaltes und des Übernachtens;“
* **§ 13 Abs 1:** „Das Campieren außerhalb von Campingplätzen kann vom Bürgermeister – unbeschadet anderer gesetzlicher Verbote – untersagt werden“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* `sbg_zustimmung_egal`: Die Zustimmung der Grundeigentümerin oder des Grundeigentümers ist keine Ausnahme von einer Untersagung.

## Nicht modelliert

* Die Voraussetzungen der Untersagung und der Verordnung (§ 13), Strafen, andere Verbote (Forstgesetz, Schutzgebiete).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Campieren außerhalb von Campingplätzen: Untersagung und Verordnung (§ 13 S.CampG) | `sbg_nur_gemeinde`, `sbg_zustimmung_egal`

set_option autoImplicit false

namespace AustrianLawLean.SbgCampG.Ausserhalb

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- § 13 Abs 1 und 2: Verbot nur, wenn der Bürgermeister untersagt oder eine Verordnung der Gemeinde den Ort ausschließt
(`gemeindeVerbot`).

@key 20000849/p13/abs1
@key 20000849/p13/abs2

@nicht-modelliert 20000849/p13/abs3: Zuständigkeit der Gemeinde, kein Tatbestand -/
def verboten (u : Unterkunft) (o : Ort) : Wertung := und (ofBool (u == .zelt || u == .wohnmobil)) o.gemeindeVerbot

/-- Das Gesetz selbst verbietet nichts. -/
theorem sbg_nur_gemeinde (u : Unterkunft) (o : Ort) (h : o.gemeindeVerbot = .nein) : verboten u o = .nein := by
  cases u <;> simp [verboten, h, und, ofBool]

/-- **Satz:** Mit Untersagung ist auch das Wohnmobil verboten. -/
theorem sbg_wohnmobil_verbot (o : Ort) (h : o.gemeindeVerbot = .ja) : verboten .wohnmobil o = .ja := by
  simp [verboten, h, und, ofBool]

/-- § 2 Z 1: Campieren ist das Aufstellen von Zelten, Wohnmobilen und Wohnwagen; das Schlafen im Auto nennt das Gesetz nicht. -/
def autoSchlafen : AutoRegel := .nichtGenannt

/-- Die Zustimmung ändert nichts. -/
theorem sbg_zustimmung_egal (u : Unterkunft) (o : Ort) (z : Bool) :
    verboten u { o with zustimmung := z } = verboten u o := rfl

end AustrianLawLean.SbgCampG.Ausserhalb
