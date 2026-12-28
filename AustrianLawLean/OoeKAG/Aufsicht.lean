import AustrianLawLean.OoeKAG.Bewilligung
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Oö. Krankenanstaltengesetz 1997: Gemeinnützigkeit und Strafbestimmungen (§§ 37, 96, 103 Abs 2 Oö. KAG 1997)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026 (Gesetzesnummer 10000568): § 37 (`LOO40001579`, seit 1. Jänner 2001), § 96 (`LOO40011363`, seit 5. August 2011), § 103 (Übergangsbestimmung, gelesen in der Gesamtfassung). Quelle: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

* **§ 37 Z 7:** „die Zahl der für die Sonderklasse bestimmten Betten ein Viertel der für die Anstaltspflege bereitstehenden Bettenzahl nicht übersteigt.“
* **§ 103 Abs 2:** „Sind private Krankenanstalten bisher auf Grund ihrer Satzung gemeinnützig betrieben worden und erfüllen sie die Voraussetzungen des § 37 Abs. 1 Z 1 bis 6, sind sie auch weiterhin als gemeinnützige Krankenanstalten im Sinn des § 37 zu betrachten.“

## Geltungsbeginn

§ 37 ab 1. Jänner 2001, § 96 ab 5. August 2011. Die Funktionen geben davor `none`. Für frühere Taten gelten die früheren Strafrahmen
(§ 1 VStG), die das Modell nicht rechnet.

## Rechtsprechung

* VwGH 27. 1. 2014, 2013/11/0123, ECLI:AT:VWGH:2014:2013110123.X02: Die Pflicht zum ununterbrochenen Betrieb (§ 78 Abs 1 iVm § 96 Abs 2
  Z 8) trifft den »Rechtsträger öffentlicher Krankenanstalten«, nicht schon einen Abteilungsleiter.
* Zu § 37 ergab die Suche keine einschlägige Entscheidung. Der eine Rechtssatz des VwGH (2013/04/0144) führt neben dem Wiener Gesetz auch
  § 37 Oö. KAG an, betrifft aber die Gebarungskontrolle des Rechnungshofs.

## Annahmen und Lesarten

* Die Merkmale der Z 1 bis 6 sind Wertungen; `privatBisherSatzungsgemaessGemeinnuetzig` ist die Tatsache des § 103 Abs 2.
* Die Strafen: Geldstrafe „bis zu“; Verjährung (§ 31 VStG) und Zusammentreffen mit gerichtlich strafbaren Handlungen (§ 22 VStG) außer bei der Verschwiegenheit nicht modelliert.

## Nicht modelliert

* Voraussetzungen des Öffentlichkeitsrechts (§ 36) und dessen Entziehung (§ 99).
-/

-- Modultabelle: §§ 37, 96 Oö. KAG 1997 (Gemeinnützigkeit, Strafen) | `gemeinnuetzig_grenze`, `ueber_viertel_nie`

namespace AustrianLawLean.OoeKAG.Aufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.OoeKAG.Bewilligung (fassungAb)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Die sieben Merkmale der Gemeinnützigkeit (§ 37 Z 1 bis 7). -/
structure Anstalt where
  ohneGewinnzweck : Wertung
  nimmtJedenAufnahmsbeduerftigen : Wertung
  dauerNachGesundheitszustand : Wertung
  nurGesundheitszustandMassgeblich : Wertung
  gleicheGebuehrenJeKlasse : Wertung
  keineEntlohnungDurchPatienten : Wertung
  sonderklasseBetten : Nat
  betten : Nat

/-- § 37 Z 1 bis 6. -/
def zifferEinsBisSechs (a : Anstalt) : Wertung :=
  und a.ohneGewinnzweck <| und a.nimmtJedenAufnahmsbeduerftigen <| und a.dauerNachGesundheitszustand <|
  und a.nurGesundheitszustandMassgeblich <| und a.gleicheGebuehrenJeKlasse a.keineEntlohnungDurchPatienten

/-- § 37 Z 7: Die Zahl der Sonderklassebetten übersteigt ein Viertel der Betten für die Anstaltspflege nicht. -/
def sonderklasseImViertel (a : Anstalt) : Bool := decide (4 * a.sonderklasseBetten ≤ a.betten)

/-- § 37 und die Übergangsbestimmung § 103 Abs 2: Eine private Anstalt, die schon bisher auf Grund ihrer Satzung gemeinnützig betrieben
    wurde und Z 1 bis 6 erfüllt, ist weiterhin gemeinnützig, auch wenn sie die Viertelgrenze der Z 7 nicht einhält. -/
def gemeinnuetzigGeltend (privatBisherSatzungsgemaessGemeinnuetzig : Bool) (a : Anstalt) : Wertung :=
  und (zifferEinsBisSechs a) (ofBool (sonderklasseImViertel a || privatBisherSatzungsgemaessGemeinnuetzig))

def musterAnstalt : Anstalt :=
  { ohneGewinnzweck := .ja, nimmtJedenAufnahmsbeduerftigen := .ja, dauerNachGesundheitszustand := .ja,
    nurGesundheitszustandMassgeblich := .ja, gleicheGebuehrenJeKlasse := .ja, keineEntlohnungDurchPatienten := .ja,
    sonderklasseBetten := 50, betten := 200 }

theorem gemeinnuetzig_grenze :
    gemeinnuetzigGeltend false musterAnstalt = .ja
    ∧ gemeinnuetzigGeltend false { musterAnstalt with sonderklasseBetten := 51 } = .nein
    ∧ gemeinnuetzigGeltend true { musterAnstalt with sonderklasseBetten := 51 } = .ja
    ∧ gemeinnuetzigGeltend false { musterAnstalt with ohneGewinnzweck := .nein } = .nein
    ∧ gemeinnuetzigGeltend false { musterAnstalt with nimmtJedenAufnahmsbeduerftigen := .nein } = .nein
    ∧ gemeinnuetzigGeltend false { musterAnstalt with dauerNachGesundheitszustand := .nein } = .nein
    ∧ gemeinnuetzigGeltend false { musterAnstalt with nurGesundheitszustandMassgeblich := .nein } = .nein
    ∧ gemeinnuetzigGeltend false { musterAnstalt with gleicheGebuehrenJeKlasse := .nein } = .nein
    ∧ gemeinnuetzigGeltend false { musterAnstalt with keineEntlohnungDurchPatienten := .nein } = .nein
    ∧ gemeinnuetzigGeltend true { musterAnstalt with ohneGewinnzweck := .offen } = .offen := by decide

/-- Für jede Anstalt mit mehr als einem Viertel Sonderklassebetten, die nicht unter die Übergangsbestimmung fällt, ist die
    Gemeinnützigkeit ausgeschlossen, wie die übrigen Merkmale auch ausfallen. -/
theorem ueber_viertel_nie (a : Anstalt) (h : a.betten < 4 * a.sonderklasseBetten) : gemeinnuetzigGeltend false a = .nein := by
  have h1 : sonderklasseImViertel a = false := by simp [sonderklasseImViertel]; omega
  simp only [gemeinnuetzigGeltend, h1, Bool.or_false, ofBool]
  cases zifferEinsBisSechs a <;> rfl

example : gemeinnuetzigGeltend false { musterAnstalt with sonderklasseBetten := 80 } = .nein := ueber_viertel_nie _ (by decide)

/-- Die Taten des § 96, nach den Ziffern zusammengefasst. -/
inductive Tat where
  /-- Abs 1 Z 1 bis 3: ohne Bewilligung errichten, betreiben, verlegen, verändern, verpachten oder übertragen, Bedingungen und Auflagen
      einer Bewilligung nicht einhalten. -/
  | bewilligungsverstoss
  /-- Abs 2: Anzeigen, Anstaltsordnung, Krankengeschichten, Werbebeschränkung, Qualitätssicherung und die übrigen dort genannten
      Pflichten. -/
  | pflichtenverstoss
  /-- Abs 2 Z 5: Verletzung der Verschwiegenheit; `gerichtlichStrafbar`: die Tat ist mit einer gerichtlichen Strafe bedroht. -/
  | verschwiegenheit (gerichtlichStrafbar : Bool)
  deriving DecidableEq, Repr

/-- Beginn der heute geltenden Fassung des § 96 (5. August 2011); frühere Strafrahmen sind nicht modelliert. -/
def strafenAb : Datum := ⟨2011, 8, 5⟩

/-- § 96 Abs 1 und 2: Höchststrafe in Euro. `none`: Tat vor dem Stand des Modells oder (bei der Verschwiegenheit) gerichtlich strafbar,
    dann gilt § 96 nicht. -/
def hoechststrafe (tatzeit : Datum) (t : Tat) : Option Nat :=
  if Datum.lt tatzeit strafenAb then none
  else match t with
    | .bewilligungsverstoss => some 14500
    | .pflichtenverstoss => some 3600
    | .verschwiegenheit false => some 3600
    | .verschwiegenheit true => none

theorem strafe_faelle :
    hoechststrafe ⟨2026, 3, 9⟩ .bewilligungsverstoss = some 14500
    ∧ hoechststrafe ⟨2026, 3, 9⟩ .pflichtenverstoss = some 3600
    ∧ hoechststrafe ⟨2026, 3, 9⟩ (.verschwiegenheit false) = some 3600
    ∧ hoechststrafe ⟨2026, 3, 9⟩ (.verschwiegenheit true) = none
    ∧ hoechststrafe ⟨2001, 12, 31⟩ .bewilligungsverstoss = none := by decide +kernel

/-! ## Mit Stichtag

Die Funktionen mit der Endung `Geltend` rechnen die heute geltende Fassung; die folgenden nehmen den Stichtag und sagen vor deren Beginn
nichts (`none`). -/

/-- `gemeinnuetzigGeltend` ab dem 1. 1. 2001. -/
def gemeinnuetzig (stichtag : Datum) (privatBisherSatzungsgemaessGemeinnuetzig : Bool) (a : Anstalt) : Option Wertung :=
  fassungAb ⟨2001, 1, 1⟩ stichtag (gemeinnuetzigGeltend privatBisherSatzungsgemaessGemeinnuetzig a)

/-- Für alle Eingaben: am Tag vor dem Beginn der Fassung keine Antwort, ab dem Beginn die der geltenden Fassung. -/
theorem fassung_grenzen :
    (∀ (privatBisherSatzungsgemaessGemeinnuetzig : Bool) (a : Anstalt), gemeinnuetzig ⟨2000, 12, 31⟩ privatBisherSatzungsgemaessGemeinnuetzig a = none
      ∧ gemeinnuetzig ⟨2001, 1, 1⟩ privatBisherSatzungsgemaessGemeinnuetzig a = some (gemeinnuetzigGeltend privatBisherSatzungsgemaessGemeinnuetzig a)) := by
  refine ?_ <;> intros <;> exact ⟨rfl, rfl⟩

end AustrianLawLean.OoeKAG.Aufsicht
