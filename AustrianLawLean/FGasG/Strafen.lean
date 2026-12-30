import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fluorierte Treibhausgase-Gesetz 2009 (Gesetzesnummer 20006451): Verkaufsverbot (§ 6b) und Strafen (§ 7)

Fassung: RIS, Bundesrecht, Fluorierte Treibhausgase-Gesetz 2009 (Gesetzesnummer 20006451), geltende Fassung am 30. Dezember 2026
(Text in `.ris-cache/GF_20006451_2026-12-30.html`).
Dokumentnummern der geltenden Fassungen: § 6b `NOR40228369` und § 7 `NOR40228366` (beide seit 23. 12. 2020, § 9 Abs 1 und 2 Satz 2).

Modelliert werden die Strafrahmen des § 7 Abs 1 und 2 (als Tatfragen eingegeben) und das Verkaufsverbot des § 6b. Die
Verordnung (EU) Nr. 517/2014 selbst, ihre Anhänge (Liste der Erzeugnisse und Stichtage in Anhang III), die Zertifizierung nach
§ 3 und die Aufgaben nach §§ 4 bis 6a sind nicht modelliert (siehe „Nicht modelliert“).

Die Tatbestände des § 7 Abs 1 Z 1 lit a bis n und Z 2 lit a bis c sind Tatfragen; das Modell zählt sie nicht einzeln auf. Ein
Ergebnis `offen` heißt: nicht entschieden, nie „straflos“.

## Geltungsbeginn

Die Fassung von § 7 und § 6b gilt seit 23. 12. 2020 (RIS, § 9 Abs 1 und 2 Satz 2 mit den Änderungsgesetzen BGBl. I Nr. 118/2017 und
140/2020). Das RIS führt die geltende Fassung von § 7 seit 23. 12. 2020 (`NOR40228366`); § 9 Abs 2 Satz 2 setzt § 6b und § 7 Abs 1 Z 1 lit h mit
dem Tag nach der Kundmachung von BGBl. I Nr. 140/2020 in Kraft (RIS: 23. 12. 2020). Für Taten davor antwortet das Modell
`nichtModelliert`; die Fassung bis 22. 12. 2020 (`NOR40194107`) ist nicht gelesen und nicht berechnet. Die Verordnung (EU) Nr. 517/2014 selbst, ihre Anhänge und deren Daten sind nicht geprüft.

## Nicht modelliert

* Die Verordnung (EU) Nr. 517/2014 selbst, ihre Anhänge und die Verbotsdaten des Anhangs III (Eingabe `inAnhangIII`).
  Nach Kenntnis des Modells ist die Verordnung durch die Verordnung (EU) 2024/573 ersetzt; das ist hier nicht am Text oder über CELLAR
  geprüft. Die Verweise des Gesetzes auf 517/2014 sind daher offen, bis der geltende Text geprüft ist.
* § 7 Abs 1 Z 1 lit a bis n und Z 2 lit a bis c als Einzeltatbestände (Eingabe `abs1`).
* § 3 (Zertifizierung), §§ 4 bis 6a (Prüfstellen, Überwachung, Marktüberwachung), § 8 (Vollziehung): nicht geprüft.
* Verjährung (§ 31 VStG), Strafbemessung, günstigeres Recht (§ 1 Abs 2 VStG), Versuch (Eingabe nicht gesondert).
* Wiederholungsfall: das Gesetz bestimmt ihn nicht; Eingabe.

Keine Rechtsauskunft. Siehe README.
## Rechtsprechung

RIS-Suche am 30. Dezember 2026 (Volltext ‚Fluorierte Treibhausgase-Gesetz‘ beim Vwgh und beim Lvwg): keine
Treffer. Keine Rechtssätze eingebunden.

-/

-- Modultabelle: §§ 6b, 7 Fluorierte Treibhausgase-Gesetz 2009 (Strafrahmen, Verkaufsverbot) | `strafrahmen`, `verkaufsverbot`

namespace AustrianLawLean.FGasG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Geldstrafe in ganzen Cent: Untergrenze (`none`, wenn keine bestimmt ist) und Obergrenze. -/
structure Rahmen where
  /-- Untergrenze in Cent; `none` heißt: keine gesetzliche Untergrenze. -/
  untergrenze : Option Nat
  /-- Obergrenze in Cent. -/
  obergrenze : Nat
  deriving DecidableEq, Repr

/-- Eingaben zu einem Verstoß nach § 7. -/
structure Verstoss where
  /-- Tatzeit. Vor dem 23. 12. 2020 gilt die Fassung bis 22. 12. 2020 (`NOR40194107`), die hier nicht modelliert ist. -/
  tatzeit : Datum
  /-- § 7 Abs 1 (Z 1 lit a bis n oder Z 2 lit a bis c): Verwaltungsübertretung mit dem höheren Rahmen. Tatfrage, Eingabe. -/
  abs1 : Wertung
  /-- § 7 Abs 2: Zuwiderhandlung gegen die Verordnung (EU) Nr. 517/2014, eine Durchführungsverordnung oder diese Verordnungen in
      Verbindung mit dem Gesetz. Tatfrage, Eingabe. Gilt nur, wenn die Tat nicht bereits nach Abs 1 strafbar ist. -/
  abs2 : Wertung
  /-- Wiederholungsfall (Eingabe; ob er vorliegt, ist nicht im Gesetz bestimmt). -/
  wiederholung : Wertung
  deriving Repr

/-- Ergebnis des Strafrahmens nach § 7. -/
inductive Ergebnis where
  /-- Strafbar nach § 7 mit diesem Rahmen. -/
  | strafbar (r : Rahmen)
  /-- Weder Abs 1 noch Abs 2 erfüllt. Das heißt nicht, dass die Handlung erlaubt ist. -/
  | keinTatbestand
  /-- Eine Tatfrage oder der Wiederholungsfall ist offen. -/
  | offen
  /-- Tat vor dem 23. 12. 2020: die frühere Fassung des § 7 ist hier nicht modelliert. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Beginn der Fassung von § 7 (und § 6b) nach § 9 Abs 1 und 2: der Tag nach der Kundmachung von BGBl. I Nr. 118/2017 bzw. 140/2020
    (RIS: 23. 12. 2020, `NOR40228366`). -/
def stichtag : Datum := ⟨2020, 12, 23⟩

/-- Strafrahmen des § 7 nach Abs 1 und Abs 2.

    Abs 1: „mit Geldstrafe von mindestens 360 € bis zu 19 000 €, im Wiederholungsfall bis zu 38 000 €“ (Lesart: die Untergrenze gilt
    auch im Wiederholungsfall, wie im Satzbau des Gesetzes angelegt).
    Abs 2 (nur, wenn nicht schon Abs 1): „Geldstrafe bis zu 9 000 €, im Wiederholungsfall bis zu 18 000 €“, ohne Untergrenze. -/
def strafrahmen (v : Verstoss) : Ergebnis :=
  if v.tatzeit.lt stichtag then .nichtModelliert
  else match v.abs1 with
    | .ja => match v.wiederholung with
      | .ja => .strafbar ⟨some 36000, 3800000⟩
      | .nein => .strafbar ⟨some 36000, 1900000⟩
      | .offen => .offen
    | .offen => .offen
    | .nein => match v.abs2 with
      | .ja => match v.wiederholung with
        | .ja => .strafbar ⟨none, 1800000⟩
        | .nein => .strafbar ⟨none, 900000⟩
        | .offen => .offen
      | .nein => .keinTatbestand
      | .offen => .offen

/-- Ergebnis des Verkaufsverbots nach § 6b. -/
inductive Verbot where
  /-- Angebot oder Verkauf ist nach § 6b verboten. -/
  | verboten
  /-- Kein Verbot nach § 6b (das Erzeugnis steht nicht in Anhang III, oder der Nachweis ist erbracht). -/
  | nichtVerboten
  /-- Eine Tatfrage ist offen. -/
  | offen
  /-- Tat vor dem 23. 12. 2020: § 6b gilt nach dieser Fassung nicht; die Verordnung selbst ist hier nicht geprüft. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Eingaben zu § 6b. Der Anhang III der Verordnung (EU) Nr. 517/2014 und die darin festgelegten Verbotsdaten sind Eingaben. -/
structure Erzeugnis where
  /-- Tag des Angebots oder Verkaufs. -/
  tag : Datum
  /-- Das Erzeugnis gehört zu den Erzeugnissen des Anhangs III, deren Verbot an einem festgelegten Datum wirksam ist (Tatfrage). -/
  inAnhangIII : Wertung
  /-- Nachweis, dass das Erzeugnis vor dem jeweils festgelegten Datum erstmals in Verkehr gebracht worden ist (`ja` = erbracht). -/
  nachweis : Wertung
  deriving Repr

/-- § 6b: Erzeugnisse nach Anhang III dürfen nicht angeboten oder verkauft werden, wenn nicht nachgewiesen werden kann, dass sie
    vor dem Verbotsdatum erstmals in Verkehr gebracht worden sind. Lesart: `nachweis = nein` heißt „nicht nachgewiesen werden kann“,
    `offen` bleibt offen. -/
def verkaufsverbot (e : Erzeugnis) : Verbot :=
  if e.tag.lt stichtag then .nichtModelliert
  else match Wertung.und e.inAnhangIII (Wertung.nicht e.nachweis) with
    | .ja => .verboten
    | .nein => .nichtVerboten
    | .offen => .offen

/-! ## Nicht-Leerheit: jeder Ausgang wird erreicht -/

example : strafrahmen ⟨⟨2021, 3, 1⟩, .ja, .nein, .nein⟩ = .strafbar ⟨some 36000, 1900000⟩ := by decide
example : strafrahmen ⟨⟨2021, 3, 1⟩, .ja, .nein, .ja⟩ = .strafbar ⟨some 36000, 3800000⟩ := by decide
example : strafrahmen ⟨⟨2021, 3, 1⟩, .nein, .ja, .nein⟩ = .strafbar ⟨none, 900000⟩ := by decide
example : strafrahmen ⟨⟨2021, 3, 1⟩, .nein, .ja, .ja⟩ = .strafbar ⟨none, 1800000⟩ := by decide
example : strafrahmen ⟨⟨2021, 3, 1⟩, .nein, .nein, .nein⟩ = .keinTatbestand := by decide
example : strafrahmen ⟨⟨2021, 3, 1⟩, .nein, .offen, .nein⟩ = .offen := by decide
example : strafrahmen ⟨⟨2020, 6, 1⟩, .ja, .nein, .nein⟩ = .nichtModelliert := by decide
example : strafrahmen ⟨⟨2020, 12, 23⟩, .ja, .nein, .nein⟩ = .strafbar ⟨some 36000, 1900000⟩ := by decide

example : verkaufsverbot ⟨⟨2021, 3, 1⟩, .ja, .nein⟩ = .verboten := by decide
example : verkaufsverbot ⟨⟨2021, 3, 1⟩, .ja, .ja⟩ = .nichtVerboten := by decide
example : verkaufsverbot ⟨⟨2021, 3, 1⟩, .nein, .nein⟩ = .nichtVerboten := by decide
example : verkaufsverbot ⟨⟨2021, 3, 1⟩, .ja, .offen⟩ = .offen := by decide
example : verkaufsverbot ⟨⟨2020, 6, 1⟩, .ja, .nein⟩ = .nichtModelliert := by decide

end AustrianLawLean.FGasG.Strafen
