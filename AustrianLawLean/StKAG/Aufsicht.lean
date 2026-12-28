import AustrianLawLean.OoeKAG.Bewilligung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.OoeKAG.Aufsicht

/-!
# Steiermärkisches Krankenanstaltengesetz 2012: Gemeinnützigkeit und Strafbestimmungen (§§ 51, 115, 117 Abs 2 StKAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 20000106): § 51 (`LST40019882`, seit 26. April 2016), § 115 (`LST40014876`, seit 1. Jänner 2014), § 117. Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

* **§ 51 Abs 1 Z 7:** „die für die Sonderklasse bestimmten Betten höchstens ein Viertel der für die Anstaltspflege bereitstehenden Betten ausmacht.“
* **§ 117 Abs 2:** „Private Krankenanstalten, die bisher auf Grund ihrer Satzung gemeinnützig betrieben wurden und die Voraussetzungen des § 51 Abs. 1 Z 1 bis 6 erfüllen, sind auch weiterhin als gemeinnützige Krankenanstalten im Sinne dieses Gesetzes zu betrachten.“
* **§ 115 Abs 2:** „Verwaltungsübertretungen gemäß Abs. 1 sind von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 4500 Euro zu bestrafen.“

## Geltungsbeginn

§ 51 ab 26. April 2016, § 115 ab 1. Jänner 2014. Die Funktionen geben davor `none`.

## Rechtsprechung

* Zu §§ 51 und 115 ergab die Suche nach der Norm bei VwGH, VfGH und LVwG am 28. Dezember 2026 keine Treffer.

## Annahmen und Lesarten

* Die Merkmale der Z 1 bis 6 sind Wertungen; die Bedingung „bisher auf Grund ihrer Satzung gemeinnützig betrieben“ ist die Tatsache des § 117 Abs 2.

## Nicht modelliert

* § 115 Abs 3 bis 5 (Verfall der Werbemittel, Widmung, Mitteilung), Verjährung (§ 31 VStG).
-/

-- Modultabelle: §§ 51, 115 StKAG (Gemeinnützigkeit, Strafen) | `gemeinnuetzig_grenze`, `strafe_faelle`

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

/-- Beginn der heute geltenden Fassung des § 115 (1. Jänner 2014); frühere Fassungen sind nicht modelliert. -/
def strafenAb : Datum := ⟨2014, 1, 1⟩

/-- § 115 Abs 1 und 2: Wer das Gesetz oder die darauf beruhenden Verordnungen und Anordnungen nicht einhält, ist mit Geldstrafe bis zu
    4 500 Euro zu bestrafen; der Text unterscheidet nicht nach der Art des Verstoßes. `none`: Tat vor dem Stand des Modells oder kein Verstoß. -/
def hoechststrafe (tatzeit : Datum) (gesetzNichtEingehalten : Bool) : Option Nat :=
  if Datum.lt tatzeit strafenAb || !gesetzNichtEingehalten then none else some 4500

theorem strafe_faelle :
    hoechststrafe ⟨2026, 3, 9⟩ true = some 4500
    ∧ hoechststrafe ⟨2026, 3, 9⟩ false = none
    ∧ hoechststrafe ⟨2012, 12, 31⟩ true = none := by decide +kernel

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
