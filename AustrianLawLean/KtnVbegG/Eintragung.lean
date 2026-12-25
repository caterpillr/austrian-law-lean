import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.KtnVbegG.Volksbegehren

/-!
# Kärntner Volksbegehren: Eintragungsrecht, Eintragungszeiten und Kundmachung (§§ 10 bis 12 K-VbegG 2023)

Fassung: RIS, Landesrecht in der geltenden Fassung am 25. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Gesetzesnummer `20000574`. Dokumentnummern: § 10 `LKT40017750`, § 11 `LKT40017751`, § 12 `LKT40017752`, § 22 `LKT40018248`.

Zitate:
* **§ 10 Abs 1 K-VbegG 2023:** „Zur Eintragung berechtigt sind bei Volksbegehren alle Personen, die am letzten Tag des Eintragungszeitraumes
  zum Landtag wahlberechtigt und zum Stichtag in der Wählerevidenz der Gemeinde eingetragen sind.“
* **§ 10 Abs 2 K-VbegG 2023:** „Für jedes Volksbegehren darf ein Eintragungsberechtigter nur eine Eintragung tätigen.“
* **§ 11 Abs 2 K-VbegG 2023 (Satz 2):** „Die Eintragungslokale in diesen Orten sind Montag bis Freitag von 8 Uhr bis 16 Uhr und an einem
  dieser Tage pro Woche zusätzlich bis 20 Uhr offenzuhalten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Gesetz gilt seit dem 1. Juli 2025 (§ 22 Abs 1). Für Einleitungsanträge davor gilt das Gesetz von 1975 (§ 22 Abs 3); welche
Fassung für ein Eintragungsverfahren gilt, hängt am Tag des Einleitungsantrags. `berechtigt` nimmt diesen Tag als Eingabe.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 im RIS beim Verfassungsgerichtshof, beim Verwaltungsgerichtshof und bei den Landesverwaltungsgerichten
(Rechtssätze) mit ‚Volksbegehren‘ UND ‚Unterstützungserklärung‘: keine Entscheidung zu diesem Gesetz.

## Befunde

* **Wer bereits unterstützt hat, trägt sich nicht noch einmal ein (`unterstuetzt_nicht_nochmals`):** Die Unterstützungserklärung gilt als
  Eintragung (§ 6 Abs 5 Satz 2).
* **Online endet der letzte Tag um 20 Uhr (`online_grenze`)**, auf dem Gemeindeamt während der Eintragungszeiten.

**Annahmen (Lesarten):**
(1) „bis um 20 Uhr des letzten Tages“ (§ 12 Abs 1 Z 1): 20 Uhr selbst gilt noch.
(2) Außerhalb des in § 11 Abs 2 genannten Mindestöffnens sagt das Gesetz nichts; was kundgemacht ist, ist eine Eingabe. `mindestoeffnung` sagt
nur, was offen sein muss.
(3) Die Kundmachungsfrist (§ 11 Abs 1) wird zurückgerechnet (`Fristfunktion.rueckwaerts`); ob ein freier Tag sie vorverlegt, sagt der Text nicht.

## Nicht modelliert

* Die Eintragungsorte und ihre Zahl (§ 11 Abs 2 Satz 1), die Textauslage (§ 11 Abs 3), Räume (§ 11 Abs 4), die Aufbewahrung der Formulare
  (§ 12 Abs 3), die sinngemäße LTWO (§ 13) und die Eintragung Bettlägeriger (§ 12 Abs 5) außer dass sie im Zeitraum stattfindet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 bis 12 K-VbegG 2023 (Eintragungsrecht, Zeiten) | `unterstuetzt_nicht_nochmals`, `online_grenze`, `mindestoeffnung_grenzen`, `kundmachung_grenze`

namespace AustrianLawLean.KtnVbegG.Eintragung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.KtnVbegG.Volksbegehren

/-- Eine eintragungswillige Person. -/
structure Person where
  /-- § 10 Abs 1: am letzten Tag des Eintragungszeitraums zum Landtag wahlberechtigt. -/
  wahlberechtigtLetzterTag : Bool
  /-- § 10 Abs 1: zum Stichtag in der Wählerevidenz der Gemeinde eingetragen. -/
  inEvidenzAmStichtag : Bool
  /-- § 6 Abs 5: hat für dieses Volksbegehren eine Unterstützungserklärung abgegeben. -/
  unterstuetzt : Bool
  /-- § 10 Abs 2: hat für dieses Volksbegehren schon eine Eintragung getätigt. -/
  eingetragen : Bool

/-- § 10 und § 12 Abs 2: Darf die Person eine Eintragung tätigen? `none`, wenn der Einleitungsantrag vor dem 1. Juli 2025 eingebracht wurde. -/
def berechtigt (einleitungsantrag : Datum) (p : Person) : Option Bool :=
  if Datum.le geltungsbeginn einleitungsantrag then
    some (p.wahlberechtigtLetzterTag && p.inEvidenzAmStichtag && !p.unterstuetzt && !p.eingetragen)
  else none

/-- § 6 Abs 5: Wer unterstützt hat, trägt sich nicht noch einmal ein. -/
theorem unterstuetzt_nicht_nochmals (t : Datum) (p : Person) (h : p.unterstuetzt = true) : berechtigt t p ≠ some true := by
  unfold berechtigt
  split <;> simp [h]

/-- Beispiele für das Eintragungsrecht und den Stichtag des Gesetzes. -/
theorem berechtigt_grenzen :
    berechtigt ⟨2027, 3, 1⟩ ⟨true, true, false, false⟩ = some true ∧
    berechtigt ⟨2027, 3, 1⟩ ⟨true, false, false, false⟩ = some false ∧
    berechtigt ⟨2027, 3, 1⟩ ⟨false, true, false, false⟩ = some false ∧
    berechtigt ⟨2027, 3, 1⟩ ⟨true, true, true, false⟩ = some false ∧
    berechtigt ⟨2027, 3, 1⟩ ⟨true, true, false, true⟩ = some false ∧
    berechtigt ⟨2025, 6, 30⟩ ⟨true, true, false, false⟩ = none := by
  decide +kernel

/-- Wege der Eintragung (§ 12 Abs 1). -/
inductive Weg where
  | online
  | gemeinde
  deriving DecidableEq, Repr

/-- § 12 Abs 1: Ist die Handlung noch innerhalb des Zeitraums? `tag` ist der Tag im Zeitraum (nicht danach), `minute` die Uhrzeit in Minuten
    nach Mitternacht, `imLokalOffen` ob das Lokal zu dieser Zeit offen ist (Eintragungszeiten nach § 11). -/
def rechtzeitig (weg : Weg) (tag letzterTag : Datum) (minute : Nat) (imLokalOffen : Bool) : Bool :=
  Datum.le tag letzterTag &&
    match weg with
    | .online => Datum.lt tag letzterTag || decide (minute ≤ 20 * 60)
    | .gemeinde => imLokalOffen

/-- Am letzten Tag online bis 20:00, nicht um 20:01; davor zu jeder Zeit; auf dem Gemeindeamt nur, wenn es offen ist. -/
theorem online_grenze :
    rechtzeitig .online ⟨2027, 3, 8⟩ ⟨2027, 3, 8⟩ 1200 false = true ∧
    rechtzeitig .online ⟨2027, 3, 8⟩ ⟨2027, 3, 8⟩ 1201 false = false ∧
    rechtzeitig .online ⟨2027, 3, 7⟩ ⟨2027, 3, 8⟩ 1400 false = true ∧
    rechtzeitig .online ⟨2027, 3, 9⟩ ⟨2027, 3, 8⟩ 0 true = false ∧
    rechtzeitig .gemeinde ⟨2027, 3, 8⟩ ⟨2027, 3, 8⟩ 600 true = true ∧
    rechtzeitig .gemeinde ⟨2027, 3, 8⟩ ⟨2027, 3, 8⟩ 600 false = false := by
  decide +kernel

/-- § 11 Abs 2: Die Öffnungszeiten (Schlussminute je Tag Montag bis Freitag, 0 = nicht offen; alle ab spätestens 8 Uhr) genügen, wenn jeder
    der fünf Tage bis mindestens 16 Uhr und wenigstens einer bis mindestens 20 Uhr offen ist. -/
def mindestoeffnung (oeffnetUm8 : Bool) (schluss : List Nat) : Bool :=
  oeffnetUm8 && decide (schluss.length = 5) && schluss.all (fun s => decide (16 * 60 ≤ s)) && schluss.any (fun s => decide (20 * 60 ≤ s))

/-- Vier Tage bis 16 Uhr und einer bis 20 Uhr genügen; ohne den langen Tag oder mit einem Tag bis 15 Uhr nicht. -/
theorem mindestoeffnung_grenzen :
    mindestoeffnung true [960, 960, 960, 1200, 960] = true ∧ mindestoeffnung true [960, 960, 960, 960, 960] = false ∧
    mindestoeffnung true [900, 960, 960, 1200, 960] = false ∧ mindestoeffnung false [960, 960, 960, 1200, 960] = false ∧
    mindestoeffnung true [1200, 960, 960, 960] = false := by
  decide

/-- § 11 Abs 1: Die Kundmachung der Orte und Stunden erfolgt spätestens sechs Wochen vor Beginn des Eintragungszeitraums. Zurückgerechnete
    Frist: Fällt der rechnerische Tag auf einen Sonn- oder Feiertag, ist zwischen ihm und dem vorangehenden Werktag `offen`; vor dem 1. Juli 2025 (altes Gesetz) ist alles `offen`. -/
def kundmachungRechtzeitig (kundmachung beginn : Datum) : Wertung :=
  if Datum.le geltungsbeginn beginn then
    (Fristfunktion.rueckwaerts.ende argKalender (beginn.toTag - 42)).rechtzeitig kundmachung.toTag
  else .offen

/-- Beginn Freitag, 15. Oktober 2027: spätestens am 3. September. Beginn Donnerstag, 8. Juli 2027: der 42. Tag davor ist Fronleichnam
    (27. Mai); am 26. ja, am 27. offen, am 28. nein. -/
theorem kundmachung_grenze :
    kundmachungRechtzeitig ⟨2027, 9, 3⟩ ⟨2027, 10, 15⟩ = .ja ∧ kundmachungRechtzeitig ⟨2027, 9, 4⟩ ⟨2027, 10, 15⟩ = .nein ∧
    kundmachungRechtzeitig ⟨2027, 5, 26⟩ ⟨2027, 7, 8⟩ = .ja ∧ kundmachungRechtzeitig ⟨2027, 5, 27⟩ ⟨2027, 7, 8⟩ = .offen ∧
    kundmachungRechtzeitig ⟨2027, 5, 28⟩ ⟨2027, 7, 8⟩ = .nein ∧ kundmachungRechtzeitig ⟨2025, 5, 1⟩ ⟨2025, 6, 30⟩ = .offen := by
  decide +kernel

end AustrianLawLean.KtnVbegG.Eintragung
