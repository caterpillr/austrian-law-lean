import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Salzburger Landwirtschaftliches Schulgesetz 2018: Berufsschulpflicht und Befreiung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Salzburger Landwirtschaftliches Schulgesetz 2018, Gesetzesnummer `20001169`, abgerufen
am 30. Dezember 2026, Stand 31. Dezember 2026. § 22 (`LSB40021145`), § 23 (`LSB40021146`), § 25 (`LSB40021148`) stehen seit
1. Juni 2018 unverändert im Text. Vor dem 1. Juni 2018 gibt das Modell kein Ergebnis (`none`); der Stichtag ist aus § 134 Abs 1
(Monatserster nach der Kundmachung) abgeleitet und nicht im Landesgesetzblatt nachgelesen.

Zitate:
* **§ 22 Abs 1**: „sind während der Dauer des Lehrverhältnisses zum Besuch der Berufsschule verpflichtet.“
* **§ 22 Abs 3**: „die Pflicht und das Recht zum Besuch der Berufsschule“ (integrative Berufsausbildung nach § 12b LFBAO 1991)
* **§ 23 Abs 2**: „Die Schulpflicht kann auch durch den erfolgreichen Besuch einer Fachschule gemäß § 30 Abs 4 lit. a der gleichen
  Fachrichtung erfüllt werden; dies gilt für das betreffende Schuljahr.“
* **§ 25 Abs 1**: „Jugendliche mit physischer oder psychischer Behinderung, denen der Schulbesuch nicht zumutbar ist, von der
  Schulpflicht ganz oder teilweise zu befreien“
* **§ 25 Abs 3**: „über Ansuchen vom Besuch der Berufsschule insoweit zu befreien“

## Geltungsbeginn

`ergebnisAm` gibt vor dem 1. Juni 2018 `none`.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (`Landwirtschaftliches Schulgesetz` und `Berufsschulpflicht`, Normsuche bei Justiz, Verwaltungsgerichtshof
und Landesverwaltungsgerichten, nur Rechtssätze): kein Rechtssatz gefunden. Das Modell folgt deshalb dem Wortlaut.

## Übergangsregeln

* **§ 133b** (Schuljahre 2019/20 bis 2022/23, COVID-19) erlaubt der Schulbehörde Verordnungen über Stichtage und Fristen. Ob eine
  solche Verordnung galt, ist nicht geprüft. Die hier modellierten Befreiungen hängen an keinem Stichtag und an keiner Frist,
  deshalb ist § 133b nicht eingerechnet; das gilt nur, solange keine Verordnung eine Befreiungsfrist verändert (nicht geprüft).
* **§ 134 Abs 4** (anhängige Verfahren nach den bisher geltenden Vorschriften): nicht modelliert.
* **§ 129** (Übergang bestehender Schulen): nicht modelliert.

## Befunde

* **Keine Pflicht ohne Lehrverhältnis** (`keinLehrling_nicht_pflichtig`): § 22 Abs 1 verpflichtet die Lehrlinge; § 22 Abs 2 lässt
  andere Personen nur auf Zulassung der Schulbehörde zu. Die Zulassung ist hier nicht modelliert.
* **Fachschule erfüllt nur für das Schuljahr** (`fachschule_erfuellt`): Das Modell kennt kein Schuljahr; der Befund gilt für die
  Eingabe `fachschuleErfolgreich`, die für das betreffende Schuljahr gesetzt werden muss.
* **Befreiung nach § 25 Abs 3 braucht ein Ansuchen** (`ohne_ansuchen_keine_befreiung`): Ohne Ansuchen greift dieser Weg nicht.
* **Eine Befreiung wegen Unzumutbarkeit trifft nur Jugendliche** (`nur_jugendliche_oder_ansuchen`): § 25 Abs 1 Satz 1 nennt
  „Jugendliche mit physischer oder psychischer Behinderung“. Ein Ergebnis `befreiungGeboten` setzt also eine der beiden Wege voraus.
* **Ein Ergebnis `offen` kommt nur aus einer offenen Zumutbarkeit** (`offen_nur_bei_offener_zumutbarkeit`).

## Lesarten

* `besteht` setzt voraus, dass die Berufsschule nicht schon mit der letzten Schulstufe abgeschlossen ist (§ 61 Abs 1 lit a) und
  nicht durch eine Fachschule ersetzt wurde (§ 29 Abs 4 lit a; § 23 Abs 2 spricht nur vom ‚betreffenden Schuljahr‘). Bei
  integrativer Berufsausbildung gilt die Pflicht nur nach den Festlegungen nach § 12d LFBAO 1991 (§ 22 Abs 3).

* `besteht` gilt nur, soweit keine Befreiung wegen besonderer Härte nach § 25 Abs 1 Satz 2 in Betracht kommt. Diese Härtebefreiung
  ist nicht modelliert; das Modell sagt daher nur, dass die Pflicht ohne sie besteht.
* `Jugendlich` ist im Gesetz nicht definiert; die Eingabe `jugendlich` ist eine Annahme des Aufrufers.
* Die Zumutbarkeit ist eine Wertung und wird nicht entschieden (`offen`).

## Nicht modelliert

* § 22 Abs 2 (Zulassung anderer Personen) und Abs 3 (integrative Berufsausbildung nach den Festlegungen nach § 12d LFBAO 1991:
  die Pflicht ist dort anders geregelt und wird vom Modell nicht gesondert geprüft).
* § 25 Abs 1 Satz 2 (Härtebefreiung „in besonders berücksichtigungswürdigen Fällen“) und Abs 2 (Widerruf der Befreiung).
* § 23 Abs 1 und 3 (Fachrichtung, Berufsschule eines anderen Bundeslandes, Anrechnung der dort verbrachten Zeit).
* § 24 (Zuweisung), § 26 (Verantwortlichkeit der Erziehungsberechtigten), § 27 (Meldung und Feststellung der Schulpflicht).
* § 59 (Wiederholen einer Schulstufe, Berechtigung zum Aufsteigen) und § 60 (Höchstdauer des Schulbesuchs, zweite Wiederholung nur
  mit Verlängerung durch die Schulleitung): nicht modelliert, weil § 60 Abs 2 ohne § 59 nicht richtig gelesen werden kann.
* § 7 (Unentgeltlichkeit, Lern- und Arbeitsmittelbeiträge) und § 8 (Schülerheimbeitrag): Festsetzung durch die Schulbehörde.
* § 61 ff. (Beendigung des Schulbesuchs, Abschlussprüfung), § 69 ff. (Schulordnung), §§ 129, 133a.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22, 23 Abs 2, 25 Abs 1 und 3 Salzburger Landwirtschaftliches Schulgesetz 2018 (Berufsschulpflicht, Befreiung) | `keinLehrling_nicht_pflichtig`, `ohne_ansuchen_keine_befreiung`

namespace AustrianLawLean.SbgLWSchG.Berufsschulpflicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Tatsachen über eine Person. Alle Felder sind Pflichtfelder; es gibt keine Voreinstellung. Die Zumutbarkeit ist eine Wertung,
    die das Modell nicht entscheidet. -/
structure Lage where
  /-- § 22 Abs 1 und 3: Lehrling im Lehrverhältnis (§ 20 Abs 1) oder integrativ Auszubildender; die Pflicht besteht während seiner Dauer. -/
  lehrling : Bool
  /-- § 23 Abs 2: erfolgreicher Besuch einer Fachschule gemäß § 30 Abs 4 lit. a der gleichen Fachrichtung, für das betreffende Schuljahr. -/
  fachschuleErfolgreich : Bool
  /-- § 25 Abs 3: Unterricht, der dem Lehrplan der Berufsschule entspricht oder mindestens gleichwertig ist, bereits mit Erfolg besucht. -/
  gleichwertigBesucht : Bool
  /-- § 25 Abs 3: Ansuchen an die Schulbehörde gestellt. -/
  ansuchen : Bool
  /-- § 25 Abs 1: Jugendlicher im Sinn des Gesetzes (nicht definiert; Annahme des Aufrufers). -/
  jugendlich : Bool
  /-- § 25 Abs 1 Satz 1: mit physischer oder psychischer Behinderung, dem Schulbesuch nicht zumutbar. Eine Wertung. -/
  unzumutbar : Wertung

/-- Ergebnis für die Berufsschulpflicht in einem Schuljahr. -/
inductive Ergebnis where
  /-- Die Berufsschulpflicht besteht (§ 22 Abs 1), soweit keine Härtebefreiung nach § 25 Abs 1 Satz 2 in Betracht kommt (nicht modelliert). -/
  | besteht
  /-- Keine Pflicht nach § 22 Abs 1, weil kein Lehrling vorliegt (§ 22 Abs 2 lässt nur eine Zulassung zu). -/
  | keinLehrling
  /-- Die Pflicht ist für das Schuljahr durch eine erfolgreiche Fachschule erfüllt (§ 23 Abs 2). -/
  | erfuelltDurchFachschule
  /-- Die Schulbehörde ist zur ganzen oder teilweisen Befreiung verpflichtet (§ 25 Abs 3 oder Abs 1). -/
  | befreiungGeboten
  /-- Das Modell entscheidet nicht: die Zumutbarkeit nach § 25 Abs 1 ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Berufsschulpflicht in einem Schuljahr (§§ 22, 23 Abs 2, 25). Feststehende Tatsachen gehen vor der offenen Wertung. -/
def ergebnis (l : Lage) : Ergebnis :=
  if l.lehrling then
    if l.fachschuleErfolgreich then .erfuelltDurchFachschule
    else if l.gleichwertigBesucht && l.ansuchen then .befreiungGeboten
    else if !l.jugendlich then .besteht
    else match l.unzumutbar with
      | .ja => .befreiungGeboten
      | .nein => .besteht
      | .offen => .offen
  else .keinLehrling

/-- Die Fassung gilt seit dem 1. Juni 2018 (`LSB40021145` bis `LSB40021148`). -/
def fassungsbeginn : Datum := ⟨2018, 6, 1⟩

/-- Ergebnis am Tag `tag`; vor der Fassung `none`. -/
def ergebnisAm (tag : Datum) (l : Lage) : Option Ergebnis :=
  AustrianLawLean.Grundlagen.Fassungsstichtag.abStichtag fassungsbeginn tag (ergebnis l)

/-! ## Beweise -/

/-- Ohne Lehrverhältnis gibt es keine Pflicht nach § 22 Abs 1, auch bei allen anderen Tatsachen. -/
theorem keinLehrling_nicht_pflichtig (l : Lage) (h : l.lehrling = false) : ergebnis l = .keinLehrling := by
  unfold ergebnis
  simp [h]

/-- Eine erfolgreiche Fachschule erfüllt die Pflicht, unabhängig von der offenen Zumutbarkeit (§ 23 Abs 2). -/
theorem fachschule_erfuellt (l : Lage) (h1 : l.lehrling = true) (h2 : l.fachschuleErfolgreich = true) :
    ergebnis l = .erfuelltDurchFachschule := by
  unfold ergebnis
  simp [h1, h2]

/-- Ohne Ansuchen greift die Befreiung nach § 25 Abs 3 nicht: bei einem Erwachsenen bleibt die Pflicht. -/
theorem ohne_ansuchen_keine_befreiung (l : Lage) (h1 : l.lehrling = true) (h2 : l.fachschuleErfolgreich = false)
    (h3 : l.ansuchen = false) (h4 : l.jugendlich = false) : ergebnis l = .besteht := by
  unfold ergebnis
  simp [h1, h2, h3, h4]

/-- Eine Befreiung wegen Unzumutbarkeit trifft nur Jugendliche; ohne sie braucht die Befreiung ein Ansuchen (§ 25 Abs 1 und 3). -/
theorem nur_jugendliche_oder_ansuchen (l : Lage) (h : ergebnis l = .befreiungGeboten) :
    l.jugendlich = true ∨ (l.gleichwertigBesucht = true ∧ l.ansuchen = true) := by
  obtain ⟨a, b, c, d, e, u⟩ := l
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases u <;> simp_all [ergebnis]

/-- Ein Ergebnis `offen` kommt nur aus einer offenen Zumutbarkeit (§ 25 Abs 1). -/
theorem offen_nur_bei_offener_zumutbarkeit (l : Lage) (h : ergebnis l = .offen) : l.unzumutbar = .offen := by
  obtain ⟨a, b, c, d, e, u⟩ := l
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases u <;> simp_all [ergebnis]

/-- Beispiel: Erwachsener Lehrling ohne Fachschule und ohne Ansuchen ist pflichtig. -/
example : ergebnis ⟨true, false, false, false, false, .nein⟩ = .besteht := rfl

/-- Beispiel: Mit Ansuchen und gleichwertigem Unterricht ist die Befreiung nach § 25 Abs 3 geboten. -/
example : ergebnis ⟨true, false, true, true, false, .nein⟩ = .befreiungGeboten := rfl

/-- Beispiel: Jugendlicher mit unzumutbarem Schulbesuch: Befreiung geboten (§ 25 Abs 1 Satz 1). -/
example : ergebnis ⟨true, false, false, false, true, .ja⟩ = .befreiungGeboten := rfl

/-- Beispiel: Offene Zumutbarkeit eines Jugendlichen ergibt ein offenes Ergebnis; eine Fachschule entscheidet trotzdem. -/
example : ergebnis ⟨true, false, false, false, true, .offen⟩ = .offen := rfl
example : ergebnis ⟨true, true, false, false, true, .offen⟩ = .erfuelltDurchFachschule := rfl

/-- Beispiel: Vor dem 1. Juni 2018 gibt es kein Ergebnis. -/
example : ergebnisAm ⟨2018, 5, 31⟩ ⟨true, false, false, false, false, .nein⟩ = none := by decide

end AustrianLawLean.SbgLWSchG.Berufsschulpflicht
