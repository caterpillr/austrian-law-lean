import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Tiroler Landwirtschaftliches Schulgesetz 2012: Berufsschulpflicht und Befreiung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Landwirtschaftliches Schulgesetz 2012, Tiroler, Gesetzesnummer `20000515`, abgerufen
am 30. Dezember 2026, Stand 31. Dezember 2026. § 12 (`LTI40053034`, seit 1. September 2025; die Fassung bis 31. August 2025
ist nicht gelesen) und § 16 (`LTI40043190`, seit 1. Jänner 2020). Vor dem 1. September 2025 gibt das Modell kein Ergebnis (`none`).

Zitate:
* **§ 12**: „Zum Besuch der Berufsschule sind land- und forstwirtschaftliche Lehrlinge sowie die nach den §§ 18 und 19 LFBAG 2024
  integrativ Auszubildenden verpflichtet, es sei denn, dass sie“
* **§ 12 lit a**: „bereits vor dem Beginn der Lehrzeit bzw. des Ausbildungsvertrags die Berufsschule für den entsprechenden Lehrberuf
  oder eine einschlägige Fachschule, durch deren Besuch die Berufsschulpflicht erfüllt wird, besucht haben“
* **§ 12 Schlussteil**: „Die Berufsschulpflicht besteht während der Lehrzeit bzw. der Dauer des Ausbildungsvertrags.“
* **§ 16 Abs 1 lit a**: „die bereits eine gleichwertige schulische Ausbildung absolviert haben“
* **§ 16 Abs 1 lit b**: „denen aus gesundheitlichen, wirtschaftlichen, sozialen oder sonstigen in ihrer Person liegenden Gründen der
  Besuch der Berufsschule nicht zumutbar ist“

## Geltungsbeginn

`ergebnisAm` gibt vor dem 1. September 2025 `none`, weil die Fassung von § 12 erst mit diesem Tag gilt. Für die Zeit davor steht
die Vorfassungen im RIS sind hier nicht gelesen.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (`Landwirtschaftliches Schulgesetz`, Normsuche bei Justiz, Verwaltungsgerichtshof und
Landesverwaltungsgerichten, nur Rechtssätze): kein Rechtssatz gefunden. Das Modell folgt deshalb dem Wortlaut.

## Übergangs- und Sonderregeln

* **§ 129a** (COVID-19): Die Landesregierung kann durch Verordnung Stichtage und Fristen abweichend festsetzen und den
  Schulleiter zu Abweichungen ermächtigen; Verordnungen können rückwirkend in Kraft treten. Ob es solche Verordnungen gibt und
  welche Regeln sie enthalten, ist nicht geprüft. Die Ergebnisse dieses Moduls gelten daher unter dem Vorbehalt solcher
  Verordnungen.
* **§ 129** (Übergang bestehender Schulen, Verordnungen bis 1. 9. 2013): nicht modelliert.

## Befunde

* **Vorheriger Schulbesuch befreit von der Pflicht** (`vorher_besucht_nicht_pflichtig`): Wer vor Beginn der Lehrzeit die Berufsschule
  des Lehrberufs oder eine einschlägige Fachschule besucht hat, durch die die Pflicht erfüllt wird, ist nach § 12 lit a nicht
  pflichtig. Das Gesetz sagt „vor dem Beginn“; ein Besuch während der Lehrzeit zählt hier nicht.
* **Gleichwertige Ausbildung ohne Antrag** (`gleichwertig_geboten`): § 16 Abs 1 lit a verlangt keinen Antrag; die Behörde befreit von
  Amts wegen. Anders als in Salzburg (§ 25 Abs 3) gibt es hier keine Ansuchen-Voraussetzung.
* **Keine Pflicht ohne Lehrverhältnis** (`ohne_lehrverhaeltnis_keine_pflicht`): Die Pflicht besteht nach § 12 Schlussteil nur während
  der Lehrzeit oder der Dauer des Ausbildungsvertrags.
* **Offen bleibt offen** (`tir_offen_nur_bei_offener_zumutbarkeit`): Ein Ergebnis `offen` kommt nur aus einer offenen Wertung nach § 16 Abs 1
  lit b.

## Lesarten

* `besteht` setzt voraus, dass die Berufsschule nicht schon mit der letzten Schulstufe abgeschlossen ist (§ 91 Abs 1 lit a) und
  berücksichtigt keine nach § 13 Abs 2 und 3 angerechneten Zeiten.

* ‚Gründe, die gesundheitlich, wirtschaftlich, sozial oder sonst in der Person liegen‘ sind eine Wertung der Zumutbarkeit; das Modell übernimmt
  sie als Eingabe und entscheidet sie nicht.
* Die Befreiung „ganz oder teilweise“ wird hier als eine Stufe behandelt (`befreiungGeboten`); welche Teile befreit sind, ist nicht
  modelliert.

## Nicht modelliert

* § 13 Abs 1 (Schule der Fachrichtung in Tirol, sonst Schule eines anderen Landes oder Fachkurs nach § 30 LFBAG 2024), Abs 2
  (Anrechnung von Lehrzeiten nach § 17 LFBAG 2024) und Abs 3 (Anrechnung der Schulzeit in einem anderen Land).
* § 14 (Verantwortlichkeit der Erziehungsberechtigten und des Lehrberechtigten), § 15 (Meldung durch die Lehrlingsstelle) und
  § 16 Abs 2 (Widerruf der Befreiung).
* § 16 Abs 1 lit b: die Zumutbarkeit selbst (Gesundheit, Wirtschaft, Soziales) ist eine Wertung.
* § 89 ff. (Beendigung des Schulbesuchs, Wiederholung), § 92 ff. (Abschlussprüfung) und § 129 (Übergang).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 16 Tiroler Landwirtschaftliches Schulgesetz 2012 (Berufsschulpflicht, Befreiung) | `vorher_besucht_nicht_pflichtig`, `gleichwertig_geboten`

namespace AustrianLawLean.TirLWSchG.Berufsschulpflicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Tatsachen über eine Person. Alle Felder sind Pflichtfelder; es gibt keine Voreinstellung. -/
structure Lage where
  /-- § 12: Lehrling oder integrativ Auszubildender während der Lehrzeit bzw. des Ausbildungsvertrags. -/
  lehrling : Bool
  /-- § 12 lit a: vor Beginn der Lehrzeit die Berufsschule des Lehrberufs oder eine einschlägige Fachschule besucht, durch deren Besuch
      die Berufsschulpflicht erfüllt wird. -/
  vorherBesucht : Bool
  /-- § 16 Abs 1 lit a: bereits eine gleichwertige schulische Ausbildung absolviert. -/
  gleichwertigeAusbildung : Bool
  /-- § 16 Abs 1 lit b: der Besuch der Berufsschule ist nicht zumutbar. Eine Wertung. -/
  unzumutbar : Wertung

/-- Ergebnis für die Berufsschulpflicht während der Lehrzeit. -/
inductive Ergebnis where
  /-- Die Berufsschulpflicht besteht (§ 12). -/
  | besteht
  /-- Keine Pflicht nach § 12, weil kein Lehrling oder Auszubildender vorliegt. -/
  | keinLehrling
  /-- Keine Pflicht nach § 12 lit a: die Berufsschule oder eine einschlägige Fachschule ist vor der Lehrzeit besucht. -/
  | vorherBesucht
  /-- Die Schulbehörde hat ganz oder teilweise zu befreien (§ 16 Abs 1). -/
  | befreiungGeboten
  /-- Das Modell entscheidet nicht: die Zumutbarkeit nach § 16 Abs 1 lit b ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Berufsschulpflicht (§ 12, § 16 Abs 1). Feststehende Tatsachen gehen vor der offenen Wertung. -/
def ergebnis (l : Lage) : Ergebnis :=
  if l.lehrling then
    if l.vorherBesucht then .vorherBesucht
    else if l.gleichwertigeAusbildung then .befreiungGeboten
    else match l.unzumutbar with
      | .ja => .befreiungGeboten
      | .nein => .besteht
      | .offen => .offen
  else .keinLehrling

/-- Die Fassung gilt seit dem 1. September 2025 (§ 12 `LTI40053034`). -/
def fassungsbeginn : Datum := ⟨2025, 9, 1⟩

/-- Ergebnis am Tag `tag`; vor der Fassung `none`. -/
def ergebnisAm (tag : Datum) (l : Lage) : Option Ergebnis :=
  AustrianLawLean.Grundlagen.Fassungsstichtag.abStichtag fassungsbeginn tag (ergebnis l)

/-! ## Beweise -/

/-- Wer vor Beginn der Lehrzeit eine einschlägige Ausbildung besucht hat, ist nicht pflichtig (§ 12 lit a). -/
theorem vorher_besucht_nicht_pflichtig (l : Lage) (h1 : l.lehrling = true) (h2 : l.vorherBesucht = true) :
    ergebnis l = .vorherBesucht := by
  unfold ergebnis
  simp [h1, h2]

/-- Eine gleichwertige Ausbildung verlangt keinen Antrag: die Befreiung ist geboten (§ 16 Abs 1 lit a). -/
theorem gleichwertig_geboten (l : Lage) (h1 : l.lehrling = true) (h2 : l.vorherBesucht = false)
    (h3 : l.gleichwertigeAusbildung = true) : ergebnis l = .befreiungGeboten := by
  unfold ergebnis
  simp [h1, h2, h3]

/-- Ohne Lehrverhältnis gibt es keine Pflicht nach § 12, auch bei allen anderen Tatsachen. -/
theorem ohne_lehrverhaeltnis_keine_pflicht (l : Lage) (h : l.lehrling = false) : ergebnis l = .keinLehrling := by
  unfold ergebnis
  simp [h]

/-- Ein Ergebnis `offen` kommt nur aus einer offenen Zumutbarkeit (§ 16 Abs 1 lit b). -/
theorem tir_offen_nur_bei_offener_zumutbarkeit (l : Lage) (h : ergebnis l = .offen) : l.unzumutbar = .offen := by
  obtain ⟨a, b, c, u⟩ := l
  cases a <;> cases b <;> cases c <;> cases u <;> simp_all [ergebnis]

/-- Beispiel: Lehrling ohne Vorbesuch, ohne gleichwertige Ausbildung und mit zumutbarem Besuch ist pflichtig. -/
example : ergebnis ⟨true, false, false, .nein⟩ = .besteht := rfl

/-- Beispiel: Eine einschlägige Fachschule vor der Lehrzeit befreit von der Pflicht (§ 12 lit a). -/
example : ergebnis ⟨true, true, false, .offen⟩ = .vorherBesucht := rfl

/-- Beispiel: Offene Zumutbarkeit ohne andere Befreiung ergibt ein offenes Ergebnis. -/
example : ergebnis ⟨true, false, false, .offen⟩ = .offen := rfl

/-- Beispiel: Vor dem 1. September 2025 gibt es kein Ergebnis. -/
example : ergebnisAm ⟨2025, 8, 31⟩ ⟨true, false, false, .nein⟩ = none := by decide

end AustrianLawLean.TirLWSchG.Berufsschulpflicht
