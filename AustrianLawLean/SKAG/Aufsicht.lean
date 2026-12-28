import AustrianLawLean.OoeKAG.Bewilligung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.OoeKAG.Aufsicht

/-!
# Salzburger Krankenanstaltengesetz 2000: Gemeinnützigkeit und Strafbestimmungen (§§ 42, 93 Abs 3, 95 SKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20000045): § 42 (`LSB40003377`, seit 1. Jänner 2001), § 93 (`LSB40002482`, seit 1. Jänner 2002), § 95 (`LSB40001029`, seit 26. Februar 2000). Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

* **§ 93 Abs 3:** „Bei besonders erschwerenden Umständen können Geld- und Freiheitsstrafen nebeneinander verhängt werden.“
* **§ 95 lit b:** „die Gemeinnützigkeit privater Krankenanstalten, die bisher auf Grund ihrer Satzung gemeinnützig betrieben wurden, wenn sie die Voraussetzungen des § 42 erfüllen.“

## Geltungsbeginn

§ 42 ab 1. Jänner 2001, § 93 ab 1. Jänner 2002. Die Funktionen geben davor `none`.

## Rechtsprechung

* Zu § 42 ergab die Suche nach der Norm bei VwGH, VfGH und LVwG am 28. Dezember 2026 keine Treffer. Zu § 93 wurde nicht gesucht.

## Annahmen und Lesarten

* Die Merkmale der lit a bis f sind Wertungen.

## Nicht modelliert

* Die Strafrahmen des § 93 Abs 1 und 2 samt § 22 VStG: siehe `SKAG.Betrieb.strafrahmen`.
* Verleihung und Entziehung des Öffentlichkeitsrechts (§§ 41, 43 bis 45); Abs 4 (Anzeige der Werbeverstöße an die Landesregierung).
-/

-- Modultabelle: §§ 42, 93 Abs 3 SKAG (Gemeinnützigkeit, Geld- und Freiheitsstrafe nebeneinander) | `gemeinnuetzig_grenze`, `nebeneinander_faelle`

namespace AustrianLawLean.SKAG.Aufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.OoeKAG.Bewilligung (fassungAb)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 42 lit a bis g in der Reihenfolge des Textes; die Merkmale sind dieselben wie in Oberösterreich. § 95 lit b lässt die
    Gemeinnützigkeit schon bisher satzungsgemäß gemeinnütziger privater Anstalten nur unberührt, „wenn sie die Voraussetzungen des § 42
    erfüllen“, also auch die Viertelgrenze (lit g). -/
def gemeinnuetzigGeltend (a : OoeKAG.Aufsicht.Anstalt) : Wertung :=
  und (OoeKAG.Aufsicht.zifferEinsBisSechs a) (ofBool (OoeKAG.Aufsicht.sonderklasseImViertel a))

theorem gemeinnuetzig_grenze :
    gemeinnuetzigGeltend OoeKAG.Aufsicht.musterAnstalt = .ja
    ∧ gemeinnuetzigGeltend { OoeKAG.Aufsicht.musterAnstalt with sonderklasseBetten := 51 } = .nein
    ∧ gemeinnuetzigGeltend { OoeKAG.Aufsicht.musterAnstalt with keineEntlohnungDurchPatienten := .offen } = .offen := by decide

/-- § 93 Abs 3: Geld- und Freiheitsstrafe dürfen bei besonders erschwerenden Umständen nebeneinander verhängt werden. -/
def nebeneinanderZulaessigGeltend (besondersErschwerend : Wertung) : Wertung := besondersErschwerend

theorem nebeneinander_faelle :
    nebeneinanderZulaessigGeltend .offen = .offen ∧ nebeneinanderZulaessigGeltend .ja = .ja := by decide

/-! ## Mit Stichtag

Die Funktionen mit der Endung `Geltend` rechnen die heute geltende Fassung; die folgenden nehmen den Stichtag und sagen vor deren Beginn
nichts (`none`). -/

/-- `gemeinnuetzigGeltend` ab dem 1. 1. 2001. -/
def gemeinnuetzig (stichtag : Datum) (a : OoeKAG.Aufsicht.Anstalt) : Option Wertung :=
  fassungAb ⟨2001, 1, 1⟩ stichtag (gemeinnuetzigGeltend a)

/-- `nebeneinanderZulaessigGeltend` ab dem 1. 1. 2002. -/
def nebeneinanderZulaessig (stichtag : Datum) (besondersErschwerend : Wertung) : Option Wertung :=
  fassungAb ⟨2002, 1, 1⟩ stichtag (nebeneinanderZulaessigGeltend besondersErschwerend)

/-- Für alle Eingaben: am Tag vor dem Beginn der Fassung keine Antwort, ab dem Beginn die der geltenden Fassung. -/
theorem fassung_grenzen :
    (∀ (a : OoeKAG.Aufsicht.Anstalt), gemeinnuetzig ⟨2000, 12, 31⟩ a = none
      ∧ gemeinnuetzig ⟨2001, 1, 1⟩ a = some (gemeinnuetzigGeltend a)) ∧
    (∀ (besondersErschwerend : Wertung), nebeneinanderZulaessig ⟨2001, 12, 31⟩ besondersErschwerend = none
      ∧ nebeneinanderZulaessig ⟨2002, 1, 1⟩ besondersErschwerend = some (nebeneinanderZulaessigGeltend besondersErschwerend)) := by
  refine ⟨?_, ?_⟩ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.SKAG.Aufsicht
