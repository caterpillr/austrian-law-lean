import AustrianLawLean.Draussen.Begriffe
import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Naturschutzgesetz 1990: Campieren in der freien Landschaft, Naturdenkmale

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer `10000254`, Stand 25. Dezember 2026: § 11 (`LBG40022999`), § 12 (`LBG12006146`), § 27 (`LBG12003957`), §§ 31, 32 (Eingriffe in Naturdenkmale); § 12 in der ab 1. Jänner 2027 geltenden Fassung (`LBG40029906`); § 18 Bgld. Camping- und Mobilheimplatzgesetz (`LBG40009480`, Zeltlager). CC BY 4.0.

Zitate (Wortlaut im RIS):
* **§ 12 Abs 1 (bis 31. Dezember 2026):** „In der freien Landschaft (§ 11) ist es verboten, außerhalb von behördlich bewilligten Camping- oder Mobilheimplätzen zu campieren oder Wohnwagen bzw. Wohnmobile abzustellen.“
* **§ 11:** „außerhalb des Ortsgebietes bzw. der Ortschaft und des Ortsrandes oder“
* **§ 27 Abs 1:** „Zu Naturdenkmalen können durch Bescheid der Behörde erklärt werden:“

## Rechtsprechung

Nicht recherchiert: Das Modul gibt nur den Wortlaut der genannten Bestimmungen wieder.

## Befunde

* **Befund:** Die Erlaubnis der Person, der der Grund gehört, ist keine Ausnahme (`bgld_zustimmung_egal`); ab 2027 sind angezeigte
  Stellplätze frei (`bgld_angezeigt_ab_2027`).
* **Befund:** Im Garten eines Hauses außerhalb des Orts lässt der Wortlaut offen, ob er zur freien Landschaft gehört (`bgld_garten_offen`).

## Nicht modelliert

* § 12 Abs 2 (kurzes Abstellen auf Flächen des ruhenden Verkehrs, Baustellen, Zeltlager).
* Was freie Landschaft ist (§ 11), ist Eingabe `frei`. *Lesart zu § 11 Z 2:* Ein Vor- oder Hausgarten bei verstreut liegenden
  Wohnbauten außerhalb des Ortsgebietes kann nach Z 1 freie Landschaft sein und nach Z 2 nicht: Ergebnis `offen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Campieren in der freien Landschaft (§ 12 Bgld. NG) | `bgld_zustimmung_egal`, `bgld_angezeigt_ab_2027`

set_option autoImplicit false

namespace AustrianLawLean.BgldNG.Draussen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung AustrianLawLean.Draussen

/-- Der erste Tag der Fassung mit den angezeigten Wohnmobilstell- und Mikrocampingplätzen. -/
def novelle2027 : Datum := ⟨2027, 1, 1⟩

/-- § 12 Abs 1: Campieren und Abstellen in der freien Landschaft außerhalb bewilligter Plätze. Ab 1. Jänner 2027 sind auch
angezeigte und nicht untersagte Wohnmobilstellplätze und Mikrocampingplätze ausgenommen (`angezeigt`). Ein Garten beim Wohnhaus
in freier Lage ist wegen § 11 Z 2 offen (Lesart, siehe oben).

@key 10000254/p12/abs1

@nicht-modelliert 10000254/p12/abs2: Ausnahmen vom Verbot, in den Hinweisen der Seite nur genannt -/
def verboten (stichtag : Datum) (angezeigt : Bool) (_u : Unterkunft) (o : Ort) : Wertung :=
  if !o.frei then .nein
  else if Datum.le novelle2027 stichtag && angezeigt then .nein
  else if o.hausgarten then .offen else .ja

/-- **Satz:** Zustimmung ändert nichts. -/
theorem bgld_zustimmung_egal (d : Datum) (a : Bool) (u : Unterkunft) (o : Ort) (z : Bool) :
    verboten d a u { o with zustimmung := z } = verboten d a u o := rfl

/-- **Satz:** Eine angezeigte Fläche ist ab 2027 nicht verboten, am 31. Dezember 2026 noch verboten. -/
theorem bgld_angezeigt_ab_2027 (u : Unterkunft) (o : Ort) (h : o.frei = true) (g : o.hausgarten = false) :
    verboten ⟨2027, 1, 1⟩ true u o = .nein ∧ verboten ⟨2026, 12, 31⟩ true u o = .ja ∧
    verboten ⟨2027, 1, 1⟩ false u o = .ja := by
  have h1 : Datum.le novelle2027 ⟨2027, 1, 1⟩ = true := by decide
  have h2 : Datum.le novelle2027 ⟨2026, 12, 31⟩ = false := by decide
  simp [verboten, h, g, h1, h2]

/-- **Satz:** Außerhalb der freien Landschaft greift § 12 nicht. -/
theorem bgld_nicht_frei (d : Datum) (a : Bool) (u : Unterkunft) (o : Ort) (h : o.frei = false) : verboten d a u o = .nein := by
  simp [verboten, h]

/-- **Satz:** Im Garten eines Hauses in freier Lage ist das Ergebnis offen. -/
theorem bgld_garten_offen (u : Unterkunft) (o : Ort) (h : o.frei = true) (g : o.hausgarten = true) :
    verboten ⟨2026, 12, 26⟩ false u o = .offen := by
  simp [verboten, h, g]

/-- § 27: Naturdenkmal nur durch Bescheid der Behörde. -/
def baumSchuetzer : List Schuetzer := [.behoerdeNaturdenkmal]

/-- §§ 31, 32: Eingriffe brauchen eine Bewilligung; Ersatz nennen die Bestimmungen nicht. -/
def ersatzRegel : Ersatzregel := .nichtGenannt

/-- § 12 nennt Campieren, Wohnwagen und Wohnmobile, das Schlafen im Auto nicht. -/
def autoSchlafen : AutoRegel := .nichtGenannt

end AustrianLawLean.BgldNG.Draussen
