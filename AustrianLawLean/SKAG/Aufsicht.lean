import AustrianLawLean.OoeKAG.Bewilligung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.OoeKAG.Aufsicht

/-!
# Salzburger Krankenanstaltengesetz 2000: Gemeinnützigkeit und Strafbestimmungen (§§ 42, 93, 95 SKAG)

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

* Die Merkmale der lit a bis f sind Wertungen. Die Strafrahmen sind Höchstbeträge; die Ersatzfreiheitsstrafe steht daneben.
* § 22 VStG nur, soweit Abs 2 selbst die Subsidiarität anordnet.

## Nicht modelliert

* Verleihung und Entziehung des Öffentlichkeitsrechts (§§ 41, 43 bis 45); Abs 4 (Anzeige der Werbeverstöße an die Landesregierung).
-/

-- Modultabelle: §§ 42, 93 SKAG (Gemeinnützigkeit, Strafen) | `gemeinnuetzig_grenze`, `strafe_faelle`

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

/-- Die Taten des § 93. -/
inductive Tat where
  /-- Abs 1: eine Krankenanstalt entgegen dem Gesetz errichten oder betreiben. -/
  | errichtenOderBetreiben
  /-- Abs 2: andere Übertretungen; `strengerOderGerichtlich`: die Tat ist gerichtlich strafbar oder nach einer anderen Vorschrift
      strenger bedroht. -/
  | andere (strengerOderGerichtlich : Bool)
  deriving DecidableEq, Repr

/-- Höchststrafe: Geld in Euro und Ersatzfreiheitsstrafe in Wochen. -/
structure Strafrahmen where
  euro : Nat
  ersatzfreiheitWochen : Nat
  deriving DecidableEq, Repr

/-- Beginn der Fassung des § 93 (1. Jänner 2002, Eurobeträge). -/
def strafenAb : Datum := ⟨2002, 1, 1⟩

/-- § 93 Abs 1 und 2. `none`: Tat vor dem Stand des Modells oder nach Abs 2 nicht strafbar, weil strenger oder gerichtlich bedroht. -/
def hoechststrafe (tatzeit : Datum) (t : Tat) : Option Strafrahmen :=
  if Datum.lt tatzeit strafenAb then none
  else match t with
    | .errichtenOderBetreiben => some ⟨7300, 6⟩
    | .andere false => some ⟨2200, 2⟩
    | .andere true => none

/-- § 93 Abs 3: Geld- und Freiheitsstrafe dürfen bei besonders erschwerenden Umständen nebeneinander verhängt werden. -/
def nebeneinanderZulaessigGeltend (besondersErschwerend : Wertung) : Wertung := besondersErschwerend

theorem strafe_faelle :
    hoechststrafe ⟨2026, 3, 9⟩ .errichtenOderBetreiben = some ⟨7300, 6⟩
    ∧ hoechststrafe ⟨2026, 3, 9⟩ (.andere false) = some ⟨2200, 2⟩
    ∧ hoechststrafe ⟨2026, 3, 9⟩ (.andere true) = none
    ∧ hoechststrafe ⟨2001, 12, 31⟩ .errichtenOderBetreiben = none
    ∧ nebeneinanderZulaessigGeltend .offen = .offen ∧ nebeneinanderZulaessigGeltend .ja = .ja := by decide +kernel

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
