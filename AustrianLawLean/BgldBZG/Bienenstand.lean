import AustrianLawLean.Grundlagen.Datum

/-!
# Burgenländisches Bienenzuchtgesetz (BgldBZG): Abstände der Hausbienenstände und Wanderbienenstände (§ 3, § 9, § 13)

Fassung: RIS, Landesrecht Burgenland, Fassung vom 24. Dezember 2026, CC BY 4.0. Bienenzuchtgesetz (Gesetzesnummer
`10000056`, LGBl.Nr. 14/1965, Kundmachung vom 18. März 1965). Dokumentnummern der zitierten Bestimmungen (Fassung vom
24. Dezember 2026): § 3 `LBG12000894`, § 9 `LBG40009482`, § 13 `LBG12000904`.

Zitate (wörtlich, Fassung vom 24. Dezember 2026):
* **§ 3 Abs 1:** „Bei der Neuaufstellung von Hausbienenständen, deren Flugöffnungen gegen ein fremdes Grundstück gerichtet sind, ist ein Mindestabstand von 10 m von der Grenze bis zum Hausbienenstand einzuhalten.“
* **§ 3 Abs 2:** „Ein geringerer Abstand als 10 m ist zulässig, wenn a) … oder b) die Flugöffnungen gegenüber unbebauten Flächen mindestens 3 m höher als diese liegen oder c) der Verfügungsberechtigte des Nachbargrundstückes mit einem geringeren Abstand einverstanden ist.“
* **§ 3 Abs 3:** „Sind die Flugöffnungen von den in Abs. 1 genannten Örtlichkeiten abgewendet, können Hausbienenstände auch in beliebig geringerer Entfernung und ohne eine Trennwand aufgestellt werden.“
* **§ 9 Abs 2:** „Bei der Aufstellung von Wanderbienenständen ist ein Abstand von mindestens 600 m Luftlinie vom nächsten besiedelten Hausbienenstand einzuhalten.“
* **§ 13 Abs 1:** „Die Aufstellung der Wandervölker hat ohne Rücksicht auf deren Zahl so zu erfolgen, daß sie wenigstens 300 m nach beiden Seitenrichtungen von anderen Wanderbienenständen und mindestens 500 m von der Flugfront bereits stehender Wanderbienenstände entfernt sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 im RIS: ‚Bienenzuchtgesetz‘ bei Vwgh, Lvwg und Justiz (Rechtssätze und Entscheidungstexte): keine Treffer. Vfgh nicht abgefragt. Das Modell stützt sich auf keine Entscheidung.

## Befunde

* **Ein Hausbienenstand braucht 10 m zur Grenze, wenn die Flugöffnungen zum fremden Grundstück zeigen (`bgld_heim_zehn`).** Neun Meter sind zu wenig, zehn genügen.
* **Ohne Blick zum Nachbarn gibt es keinen festen Abstand (`bgld_abgewendet_kein_mindest`):** Sind die Flugöffnungen abgewendet, nennt Abs 3 keine Zahl; das Modell gibt `0` aus und sagt damit ‚kein Mindestabstand‘.
* **Ein geringerer Abstand als 10 m ist nicht fest zahlenmäßig geregelt (`bgld_unter_zehn_offen`):** Die Wand, die Höhe oder die Zustimmung lassen einen kleineren Abstand zu, aber das Gesetz nennt dafür keine Zahl. Das Modell sagt `none`.
* **Die Regel gilt nur bei Neuaufstellung (`bgld_nur_neuaufstellung`):** Für Bestandsstände nennt § 3 Abs 1 keine Zahl; das Modell sagt `none`, nicht ‚zulässig‘.
* **Wanderstände: 600 m zum Hausbienenstand, 300 m seitlich und 500 m zur Flugfront (`bgld_wander_600`, `bgld_wander_300_500`).** Der Fünfjahres-Anspruch auf einen Wanderplatz (§ 9 Abs 2 Satz 2) ist nicht als Zahl gerechnet (`none`).

**Annahmen (Lesarten):** (1) Die Grenze gilt inklusive (‚mindestens‘). (2) Die Trennwand nach § 3 Abs 2 lit a und die Höhe nach lit b sind Tatsachen, die der Aufrufer feststellt; das Modell prüft sie nicht. (3) Die Eingaben `neuaufstellung`, `flugGegenFremd`, `trennwand`, `hoeher`, `zustimmung` sind Pflichtfelder, keine Voreinstellung.

## Geltungsbeginn

Die Abstände gelten in der Fassung vom 24. Dezember 2026 und gelten für Neuaufstellungen. Für Bestandsstände von vor dieser Fassung wird nichts gerechnet; dafür gibt das Modell `none` aus. Die 600-m-Regel des § 9 Abs 2 gilt für die Aufstellung eines Wanderbienenstandes, der Fünfjahres-Anspruch des Satzes 2 setzt einen früheren Bezug voraus (Eingabe `altplatz`).

## Nicht modelliert

§ 2 (Begriffe, Wiederbesiedlung innerhalb von 10 Jahren, Erweiterung bis 50 Prozent), § 3 Abs 4 (Abstand zu öffentlichen Verkehrswegen und zur Autobahn), § 4 (Abwehr von Übergriffen), § 5 bis § 7 (Raubbienen, Transport, Bienenzuchtkonsulenten), § 8 (Seuchenfreiheit der Wandervölker), § 9 Abs 3 und 4 (Vereinbarung und Bürgermeister-Entscheidung), § 10 (Zustimmung des Grundstücksbesitzers), § 11 (Anmeldung der Zuwanderung), § 12 (Haftpflichtversicherung), § 14 (Betreuung), § 15 (Maßnahmen gegen unberechtigte Zuwanderung), § 16 bis § 17a (Belegstellen und Schutzgebiete), § 19 (Strafen), § 20 (Inkrafttreten).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldBZG.Bienenstand

/-! ## Hausbienenstand: Abstand zur Grenze (§ 3) -/

/-- § 3 Abs 1 bis 3: Mindestabstand des Hausbienenstandes von der Grenze in Metern. `none`: das Gesetz nennt keine feste Zahl
(kleinerer Abstand nach Abs 2 lit a bis c, oder nicht Neuaufstellung). `some 0`: Abs 3, Flugöffnungen abgewendet, ‚beliebig geringere Entfernung‘. `some 10`: Abs 1. -/
def heimMindestabstand (neuaufstellung flugGegenFremd trennwand hoeher zustimmung : Bool) : Option Nat :=
  if !neuaufstellung then none
  else if !flugGegenFremd then some 0
  else if trennwand || hoeher || zustimmung then none
  else some 10

/-- § 3 Abs 1: Bei Neuaufstellung mit Flugöffnungen zum fremden Grundstück sind 9 m zu wenig, 10 m genügen. -/
theorem bgld_heim_zehn :
    (decide (9 < 10)) = true ∧ heimMindestabstand true true false false false = some 10 := by
  decide

/-- § 3 Abs 3: Abgewendete Flugöffnungen haben keinen festen Mindestabstand; das Modell gibt 0 aus. -/
theorem bgld_abgewendet_kein_mindest :
    heimMindestabstand true false false false false = some 0 := by
  decide

/-- § 3 Abs 2: Ein kleinerer Abstand als 10 m ist nicht als Zahl geregelt; das Modell sagt `none`, nicht ‚zulässig‘. -/
theorem bgld_unter_zehn_offen :
    heimMindestabstand true true true false false = none ∧
    heimMindestabstand true true false true false = none ∧
    heimMindestabstand true true false false true = none := by
  decide

/-- § 3 Abs 1 (‚Bei der Neuaufstellung‘): Für Bestandsstände sagt das Modell `none`. -/
theorem bgld_nur_neuaufstellung :
    heimMindestabstand false true false false false = none := by
  decide

/-- Nicht-Leerheit: je ein Beispiel für 10, 0 und `none`. -/
example : heimMindestabstand true true false false false = some 10 ∧
    heimMindestabstand true false false false false = some 0 ∧
    heimMindestabstand true true false false true = none := by
  decide

/-! ## Wanderbienenstände (§ 9 Abs 2, § 13 Abs 1) -/

/-- § 9 Abs 2: Mindestabstand des Wanderbienenstandes zum nächsten besiedelten Hausbienenstand in Metern (Luftlinie). Der
Fünfjahres-Anspruch des Satzes 2 (`altplatz`) ist nicht als Zahl gerechnet: dann `none`. -/
def wanderAbstandHaus (altplatz : Bool) : Option Nat :=
  if altplatz then none else some 600

/-- § 13 Abs 1: Mindestabstand zu anderen Wanderbienenständen nach beiden Seitenrichtungen in Metern. -/
def wanderSeitlich : Nat := 300

/-- § 13 Abs 1: Mindestabstand zur Flugfront bereits stehender Wanderbienenstände in Metern. -/
def wanderFront : Nat := 500

/-- § 9 Abs 2: 600 m genügen, 599 m nicht. -/
theorem bgld_wander_600 :
    (decide (600 ≤ 599)) = false ∧ wanderAbstandHaus false = some 600 := by
  decide

/-- § 13 Abs 1: 300 m seitlich und 500 m zur Flugfront. -/
theorem bgld_wander_300_500 :
    wanderSeitlich = 300 ∧ wanderFront = 500 := by
  decide

/-- § 9 Abs 2 Satz 2: Für einen Platz im Fünfjahres-Anspruch gibt das Modell keine Zahl aus. -/
theorem bgld_altplatz_offen : wanderAbstandHaus true = none := by
  decide

/-- Nicht-Leerheit: Ein Wanderstand 500 m vom Hausbienenstand genügt nicht (600 nötig), eine Zahl liegt fest. -/
example : (decide (600 ≤ 500)) = false ∧ wanderAbstandHaus false = some 600 := by
  decide

/-! ## Stichtag: Fassung nach Datum (§ 3 seit 18. März 1965, § 9 seit 31. Jänner 1970) -/

/-- Beginn der Fassung von § 3 (`LBG12000894`, RIS: ab 1965-03-18). -/
def fassungSection3 : Grundlagen.Datum := ⟨1965, 3, 18⟩

/-- Beginn der Fassung von § 9 Abs 2 (`LBG40009482`, RIS: ab 1970-01-31). -/
def fassungSection9 : Grundlagen.Datum := ⟨1970, 1, 31⟩

/-- § 3 am Stichtag: Vor dem 18. März 1965 gibt es die Regel nicht; das Modell sagt `none`. -/
def heimMindestabstandAm (stichtag : Grundlagen.Datum) (neuaufstellung flugGegenFremd trennwand hoeher zustimmung : Bool) :
    Option Nat :=
  if Grundlagen.Datum.lt stichtag fassungSection3 then none
  else heimMindestabstand neuaufstellung flugGegenFremd trennwand hoeher zustimmung

/-- § 9 Abs 2 am Stichtag: Vor dem 31. Jänner 1970 sagt das Modell `none`, nicht 600 m. -/
def wanderAbstandHausAm (stichtag : Grundlagen.Datum) (altplatz : Bool) : Option Nat :=
  if Grundlagen.Datum.lt stichtag fassungSection9 then none
  else wanderAbstandHaus altplatz

/-- Grenztage: 17. März 1965 vor der Fassung (`none`), 18. März 1965 gilt § 3 (10 m). -/
theorem bgld_stichtag_section3 :
    heimMindestabstandAm ⟨1965, 3, 17⟩ true true false false false = none ∧
    heimMindestabstandAm ⟨1965, 3, 18⟩ true true false false false = some 10 := by
  decide

/-- Grenztage: 30. Jänner 1970 vor § 9 Abs 2 in dieser Fassung (`none`), 31. Jänner 1970 gilt die 600-m-Regel. -/
theorem bgld_stichtag_section9 :
    wanderAbstandHausAm ⟨1970, 1, 30⟩ false = none ∧
    wanderAbstandHausAm ⟨1970, 1, 31⟩ false = some 600 := by
  decide

end AustrianLawLean.BgldBZG.Bienenstand
