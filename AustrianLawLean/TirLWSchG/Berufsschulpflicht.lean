import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Tiroler Landwirtschaftliches Schulgesetz 2012: Berufsschulpflicht, Befreiung und Strafen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Landwirtschaftliches Schulgesetz 2012, Tiroler, Gesetzesnummer `20000515`, abgerufen
am 30. und 31. Dezember 2026, Stand 31. Dezember 2026. Fassung: § 12 (`LTI40053034`), § 13 (`LTI40053035`),
§ 14 (`LTI40033926`), § 16 (`LTI40043190`), § 128 (`LTI40043194`). § 12 gilt seit 1. September 2025 (die frühere Fassung ist
nicht gelesen), § 16 seit 1. Jänner 2020. Vor dem 1. September 2025 gibt das Modell kein Ergebnis (`none`).

Zitate zu den Strafen:
* **§ 14 Abs 2**: „Sofern der Berufsschulpflichtige im Haushalt des Lehrberechtigten (Arbeitgebers) wohnt, tritt dieser
  hinsichtlich der im Abs. 1 genannten Verpflichtung an die Stelle der Erziehungsberechtigten.“
* **§ 128 Abs 1**: „Erziehungsberechtigte (Lehrberechtigte), die ihrer Verpflichtung nach § 14 nicht nachkommen, sowie
  volljährige Berufsschulpflichtige, die ihrer Berufsschulpflicht nicht nachkommen“, „mit einer Geldstrafe bis zu 1.000,– Euro“.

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

`ergebnisAm` gibt vor dem 1. September 2025 `none`, weil die Fassung von § 12 erst mit diesem Tag gilt. Die
Vorfassungen im RIS sind hier nicht gelesen.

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

* `besteht` setzt voraus, dass die Berufsschule nicht schon mit der letzten Schulstufe abgeschlossen ist (§ 91 Abs 1 lit a).
  Angerechnete Zeiten zählen nur, wenn alle Schulstufen zur Gänze angerechnet sind (§ 13 Abs 2); einzelne Stufen und die
  Schulzeit in einem anderen Land (§ 13 Abs 3) rechnet das Modell nicht.
* **Strafe:** § 128 Abs 1 nennt Erziehungs- oder Lehrberechtigte und volljährige Berufsschulpflichtige. Für Minderjährige nennt
  er keine Strafe nach diesem Absatz (`keinTatbestand`). Welche Strafe nach dem Verwaltungsstrafgesetz (Verschulden,
  Alter) im Einzelfall folgt, ist nicht gerechnet.

* ‚Gründe, die gesundheitlich, wirtschaftlich, sozial oder sonst in der Person liegen‘ sind eine Wertung der Zumutbarkeit; das Modell übernimmt
  sie als Eingabe und entscheidet sie nicht.
* Die Befreiung „ganz oder teilweise“ wird hier als eine Stufe behandelt (`befreiungGeboten`); welche Teile befreit sind, ist nicht
  modelliert.

## Nicht modelliert

* § 15 (Meldung durch die Lehrlingsstelle).
* @nicht-modelliert 20000515/p13/abs1: Schulsprengel und Ersatzfachkurs (§ 30 LFBAG 2024), keine Rechnung zur Pflicht
* @nicht-modelliert 20000515/p13/abs3: Anrechnung der Schulzeit in einem anderen Land, je Schulstufe, nicht gerechnet
* @nicht-modelliert 20000515/p16/abs2: Widerruf der Befreiung, Verfahren
* @nicht-modelliert 20000515/p128/abs2: Strafen für Privatschulen und Schülerheime, bis 3.000 Euro, nicht Gegenstand dieses Moduls
* § 16 Abs 1 lit b: die Zumutbarkeit selbst (Gesundheit, Wirtschaft, Soziales) ist eine Wertung.
* § 89 ff. (Beendigung des Schulbesuchs, Wiederholung), § 92 ff. (Abschlussprüfung) und § 129 (Übergang).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12 bis 14, 16 und 128 Tiroler Landwirtschaftliches Schulgesetz 2012 (Berufsschulpflicht, Befreiung, Strafen) | `vorher_besucht_nicht_pflichtig`, `gleichwertig_geboten`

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
  /-- § 13 Abs 2: alle Schulstufen der Berufsschule sind durch zur Gänze angerechnete Jahre erfüllt. -/
  alleStufenAngerechnet : Bool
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
  /-- Die Pflicht gilt durch angerechnete Zeiten für alle Schulstufen als erfüllt (§ 13 Abs 2). -/
  | erfuelltDurchAnrechnung
  /-- Die Schulbehörde hat ganz oder teilweise zu befreien (§ 16 Abs 1). -/
  | befreiungGeboten
  /-- Das Modell entscheidet nicht: die Zumutbarkeit nach § 16 Abs 1 lit b ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Berufsschulpflicht (§ 12, § 13 Abs 2, § 16 Abs 1). Feststehende Tatsachen gehen vor der offenen Wertung.

@key 20000515/p12/t1/satz1
@key 20000515/p12/lita
@key 20000515/p12/litb
@key 20000515/p12/s1
@key 20000515/p13/abs2
@key 20000515/p16/abs1 -/
def ergebnis (l : Lage) : Ergebnis :=
  if l.lehrling then
    if l.vorherBesucht then .vorherBesucht
    else if l.alleStufenAngerechnet then .erfuelltDurchAnrechnung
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

/-! ## Strafen (§ 128 Abs 1) -/

/-- Wer nach § 128 Abs 1 in Frage kommt. -/
inductive Person where
  | erziehungsberechtigte
  | lehrberechtigte
  | berufsschulpflichtige (volljaehrig : Bool)
  deriving DecidableEq, Repr

/-- Ergebnis der Strafdrohung. -/
inductive Strafe where
  /-- Geldstrafe bis zu so vielen Cent. -/
  | bisZu (cent : Nat)
  /-- § 128 Abs 1 nennt diese Person nicht oder sie hat keine Pflicht verletzt. -/
  | keinTatbestand
  deriving DecidableEq, Repr

/-- § 14 und § 128 Abs 1: Höchstbetrag 1.000 Euro, ohne Mindestbetrag. Lehrberechtigte sind verantwortlich, wenn der
    Berufsschulpflichtige in ihrem Haushalt wohnt; dann treten sie an die Stelle der Erziehungsberechtigten (§ 14 Abs 2).
    Volljährige Berufsschulpflichtige, die ihrer Pflicht nicht nachkommen, sind selbst strafbar.

@key 20000515/p14/abs1
@key 20000515/p14/abs2
@key 20000515/p128/abs1 -/
def strafe (wer : Person) (wohntBeimLehrberechtigten pflichtVerletzt : Bool) : Strafe :=
  if pflichtVerletzt = false then .keinTatbestand
  else match wer with
    | .erziehungsberechtigte => if wohntBeimLehrberechtigten then .keinTatbestand else .bisZu 100000
    | .lehrberechtigte => if wohntBeimLehrberechtigten then .bisZu 100000 else .keinTatbestand
    | .berufsschulpflichtige v => if v then .bisZu 100000 else .keinTatbestand

example : strafe .erziehungsberechtigte false true = .bisZu 100000 := by decide
example : strafe .erziehungsberechtigte true true = .keinTatbestand := by decide
example : strafe .erziehungsberechtigte false false = .keinTatbestand := by decide
example : strafe .lehrberechtigte true true = .bisZu 100000 := by decide
example : strafe .lehrberechtigte false true = .keinTatbestand := by decide
example : strafe (.berufsschulpflichtige true) false true = .bisZu 100000 := by decide
example : strafe (.berufsschulpflichtige false) false true = .keinTatbestand := by decide
example : strafe (.berufsschulpflichtige true) false false = .keinTatbestand := by decide

/-! ## Beweise -/

/-- Wer vor Beginn der Lehrzeit eine einschlägige Ausbildung besucht hat, ist nicht pflichtig (§ 12 lit a). -/
theorem vorher_besucht_nicht_pflichtig (l : Lage) (h1 : l.lehrling = true) (h2 : l.vorherBesucht = true) :
    ergebnis l = .vorherBesucht := by
  unfold ergebnis
  simp [h1, h2]

/-- Eine gleichwertige Ausbildung verlangt keinen Antrag: die Befreiung ist geboten (§ 16 Abs 1 lit a). -/
theorem gleichwertig_geboten (l : Lage) (h1 : l.lehrling = true) (h2 : l.vorherBesucht = false)
    (h4 : l.alleStufenAngerechnet = false) (h3 : l.gleichwertigeAusbildung = true) : ergebnis l = .befreiungGeboten := by
  unfold ergebnis
  simp [h1, h2, h3, h4]

/-- Ohne Lehrverhältnis gibt es keine Pflicht nach § 12, auch bei allen anderen Tatsachen. -/
theorem ohne_lehrverhaeltnis_keine_pflicht (l : Lage) (h : l.lehrling = false) : ergebnis l = .keinLehrling := by
  unfold ergebnis
  simp [h]

/-- Ein Ergebnis `offen` kommt nur aus einer offenen Zumutbarkeit (§ 16 Abs 1 lit b). -/
theorem tir_offen_nur_bei_offener_zumutbarkeit (l : Lage) (h : ergebnis l = .offen) : l.unzumutbar = .offen := by
  obtain ⟨a, b, s, c, u⟩ := l
  cases a <;> cases b <;> cases s <;> cases c <;> cases u <;> simp_all [ergebnis]

/-- Beispiel: Lehrling ohne Vorbesuch, ohne gleichwertige Ausbildung und mit zumutbarem Besuch ist pflichtig. -/
example : ergebnis ⟨true, false, false, false, .nein⟩ = .besteht := rfl

/-- Beispiel: Sind alle Schulstufen angerechnet, ist die Pflicht erfüllt (§ 13 Abs 2), auch bei offener Zumutbarkeit. -/
example : ergebnis ⟨true, false, true, false, .offen⟩ = .erfuelltDurchAnrechnung := rfl
example : ergebnis ⟨false, false, true, false, .offen⟩ = .keinLehrling := rfl

/-- Beispiel: Eine einschlägige Fachschule vor der Lehrzeit befreit von der Pflicht (§ 12 lit a). -/
example : ergebnis ⟨true, true, false, false, .offen⟩ = .vorherBesucht := rfl

/-- Beispiel: Offene Zumutbarkeit ohne andere Befreiung ergibt ein offenes Ergebnis. -/
example : ergebnis ⟨true, false, false, false, .offen⟩ = .offen := rfl

/-- Beispiel: Vor dem 1. September 2025 gibt es kein Ergebnis. -/
example : ergebnisAm ⟨2025, 8, 31⟩ ⟨true, false, false, false, .nein⟩ = none := by decide
example : ergebnisAm ⟨2025, 9, 1⟩ ⟨true, false, false, false, .nein⟩ = some .besteht := by decide

end AustrianLawLean.TirLWSchG.Berufsschulpflicht
