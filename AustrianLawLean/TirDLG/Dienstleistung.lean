import AustrianLawLean.LandesDLG.Fristen

/-!
# Tirol: Fristen im Tiroler Dienstleistungsgesetz (Gesetzesnummer 20000497)

Keine Rechtsauskunft. Siehe README.

* **§ 10 Abs 1 bis 3:** Genehmigung kraft Gesetzes, „Sofern die Verwaltungsvorschriften dies vorsehen“; Frist „drei Monate, wenn in den
  Verwaltungsvorschriften nichts anderes bestimmt ist“; sie beginnt erst mit einem mängelfreien Antrag.
* **§ 10 Abs 4:** „binnen vier Wochen nach der Zustellung der Bestätigung einen Bescheid“ begehren.
* **§ 17 Abs 3 und 4:** „frühestens 15 Werktage nach der Absendung“; in dringenden Fällen abweichend.
* **§ 3 Abs 4** regelt die Einbringung beim einheitlichen Ansprechpartner, ohne einen Beginn mit dem dritten Werktag.

Fassungen (Wortlaut in Kraft am 1. 1. 2027): § 3 LTI40043275 (seit 1. 1. 2020), § 10 LTI40032658 und § 17 LTI40032665 (seit
14. 12. 2011), § 13 LTI40032661. Rechenregeln und Lesarten: `LandesDLG.Fristen`.

## Geltungsbeginn

Ergebnisse gibt es für Ereignisse ab dem 1. Jänner 2021 (`LandesDLG.Fristen.stichtag`). Ältere Fassungen sind nicht gelesen; die
Fristenhemmung im Frühjahr 2020 liegt vor dem Stichtag.

## Rechtsprechung

Eine Suche im RIS nach dem Gesetzestitel (Vwgh, Lvwg, Vfgh) ergab am 31. 12. 2026 keinen Rechtssatz; je Bestimmung wurde nicht gesucht.

## Befunde

* Anders als im Burgenland, in Salzburg und in der Steiermark enthält § 3 Abs 4 keinen Satz, nach dem die Entscheidungsfrist erst mit dem
  dritten Werktag beginnt (`tirol_ende_ohne_dritten_werktag`).

## Nicht modelliert

* Die Schriftform des Antrags (§ 10 Abs 3) wird vorausgesetzt.
* Der Anwendungsbereich (§ 1, Dienstleistung im Sinne der Richtlinie) wird vorausgesetzt, nicht geprüft.
* §§ 1 und 2, § 3 Abs 1 bis 3, 5 und 6, §§ 4 bis 9 und 11 bis 16: Informations- und Kooperationspflichten ohne Frist in Tagen.
* § 10 Abs 5 und 6, § 17 Abs 1, 2 und 5, die §§ ab § 18.
-/

-- Modultabelle: § 10, § 17 Abs 3 und 4 Tiroler Dienstleistungsgesetz | `tirol_ende_ohne_dritten_werktag`

namespace AustrianLawLean.TirDLG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesDLG

/-- § 10 Abs 2 und 3: Ist der Bescheid am Tag `e` rechtzeitig (schriftlicher Antrag vorausgesetzt; `verlaengert = ja` heißt
wirksam verlängert)? Die Frist beginnt mit dem mängelfreien Antrag; einen Beginn erst mit dem
dritten Werktag kennt das Gesetz nicht. -/
def entscheidungRechtzeitig (vorgesehen andereFrist verlaengert : Wertung) (einlangen mangelfrei e : Datum) : Option Wertung :=
  Fristen.entscheidung .nein vorgesehen andereFrist verlaengert einlangen mangelfrei e

/-- § 10 Abs 1: Gilt die Genehmigung kraft Gesetzes, wenn der Bescheid am Tag `e` erlassen wurde? -/
def genehmigungFingiert (vorgesehen andereFrist verlaengert : Wertung) (einlangen mangelfrei e : Datum) : Option Wertung :=
  Fristen.fingiert vorgesehen (entscheidungRechtzeitig vorgesehen andereFrist verlaengert einlangen mangelfrei e)

/-- § 10 Abs 4 Satz 3: Bescheid innerhalb von vier Wochen nach der Zustellung der Bestätigung begehrt? -/
def begehrenRechtzeitig (zustellung e : Datum) : Option Wertung := Fristen.begehren zustellung e

/-- § 17 Abs 3 und 4: § 13: nicht bei einer anderen Verwaltungszusammenarbeit nach Unionsrecht. Steht die Wartefrist der Maßnahme am Tag `m`
nicht entgegen? -/
def wartefristGewahrt (andereZusammenarbeit dringend : Wertung) (absendung m : Datum) : Option Wertung :=
  Fristen.wartefrist andereZusammenarbeit dringend absendung m

/-- Antrag am Montag, 1. 3. 2027: Die drei Monate enden am Dienstag, 1. 6. 2027. -/
theorem tirol_ende_ohne_dritten_werktag :
    entscheidungRechtzeitig .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = some .ja ∧
    entscheidungRechtzeitig .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .nein := by
  decide +kernel

/-- Beispiel: Die gemeinsamen Fristen an Tiroler Fällen. -/
example : genehmigungFingiert .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .ja ∧
    genehmigungFingiert .ja .nein .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .offen ∧
    begehrenRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 2, 1⟩ = some .ja ∧ wartefristGewahrt .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = some .ja ∧
    wartefristGewahrt .ja .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = none := by
  decide +kernel

end AustrianLawLean.TirDLG
