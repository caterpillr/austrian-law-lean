import AustrianLawLean.OoeKAG.Bewilligung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.OoeKAG.Aufsicht

/-!
# Steiermärkisches Krankenanstaltengesetz 2012: Gemeinnützigkeit (§§ 51, 117 Abs 2 StKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20000106): § 51 (`LST40019882`, seit 26. April 2016), § 117 (`LST40022198`). Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

* **§ 51 Abs 1 Z 7:** „die für die Sonderklasse bestimmten Betten höchstens ein Viertel der für die Anstaltspflege bereitstehenden Betten ausmacht.“
* **§ 117 Abs 2:** „Private Krankenanstalten, die bisher auf Grund ihrer Satzung gemeinnützig betrieben wurden und die Voraussetzungen des § 51 Abs. 1 Z 1 bis 6 erfüllen, sind auch weiterhin als gemeinnützige Krankenanstalten im Sinne dieses Gesetzes zu betrachten.“

## Geltungsbeginn

§ 51 ab 26. April 2016. Die Funktionen mit Stichtag geben davor `none`.

## Rechtsprechung

* Zu § 51 ergab die Suche nach der Norm bei VwGH, VfGH und LVwG am 28. Dezember 2026 keine Treffer.

## Annahmen und Lesarten

* Die Merkmale der Z 1 bis 6 sind Wertungen; die Bedingung „bisher auf Grund ihrer Satzung gemeinnützig betrieben“ ist die Tatsache des § 117 Abs 2.

## Nicht modelliert

* Die Strafen des § 115: siehe `StKAG.Betrieb.hoechststrafe`.
-/

-- Modultabelle: §§ 51, 117 Abs 2 StKAG (Gemeinnützigkeit) | `gemeinnuetzig_grenze`

namespace AustrianLawLean.StKAG.Aufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.OoeKAG.Bewilligung (fassungAb)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 51 Abs 1 Z 1 bis 7 und § 117 Abs 2: Die Merkmale sind dieselben wie in Oberösterreich; auch die Steiermark lässt privaten Anstalten,
    die schon bisher satzungsgemäß gemeinnützig waren und Z 1 bis 6 erfüllen, die Gemeinnützigkeit ohne die Viertelgrenze. -/
def gemeinnuetzigGeltend (privatBisherSatzungsgemaessGemeinnuetzig : Bool) (a : OoeKAG.Aufsicht.Anstalt) : Wertung :=
  OoeKAG.Aufsicht.gemeinnuetzigGeltend privatBisherSatzungsgemaessGemeinnuetzig a

theorem gemeinnuetzig_grenze :
    gemeinnuetzigGeltend false OoeKAG.Aufsicht.musterAnstalt = .ja
    ∧ gemeinnuetzigGeltend false { OoeKAG.Aufsicht.musterAnstalt with sonderklasseBetten := 51 } = .nein
    ∧ gemeinnuetzigGeltend true { OoeKAG.Aufsicht.musterAnstalt with sonderklasseBetten := 51 } = .ja := by decide

/-! ## Mit Stichtag

Die Funktionen mit der Endung `Geltend` rechnen die heute geltende Fassung; die folgenden nehmen den Stichtag und sagen vor deren Beginn
nichts (`none`). -/

/-- `gemeinnuetzigGeltend` ab dem 26. 4. 2016. -/
def gemeinnuetzig (stichtag : Datum) (privatBisherSatzungsgemaessGemeinnuetzig : Bool) (a : OoeKAG.Aufsicht.Anstalt) : Option Wertung :=
  fassungAb ⟨2016, 4, 26⟩ stichtag (gemeinnuetzigGeltend privatBisherSatzungsgemaessGemeinnuetzig a)

/-- Für alle Eingaben: am Tag vor dem Beginn der Fassung keine Antwort, ab dem Beginn die der geltenden Fassung. -/
theorem fassung_grenzen :
    (∀ (privatBisherSatzungsgemaessGemeinnuetzig : Bool) (a : OoeKAG.Aufsicht.Anstalt), gemeinnuetzig ⟨2016, 4, 25⟩ privatBisherSatzungsgemaessGemeinnuetzig a = none
      ∧ gemeinnuetzig ⟨2016, 4, 26⟩ privatBisherSatzungsgemaessGemeinnuetzig a = some (gemeinnuetzigGeltend privatBisherSatzungsgemaessGemeinnuetzig a)) := by
  refine ?_ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.StKAG.Aufsicht
