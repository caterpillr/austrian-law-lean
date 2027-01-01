import AustrianLawLean.LandesDLG.Fristen

/-!
# Salzburg: Fristen im Salzburger Allgemeinen Landesdienstleistungsgesetz (Gesetzesnummer 20000764)

Keine Rechtsauskunft. Siehe README.

* **§ 1 Abs 2:** Der 2. Abschnitt (mit § 3) ist „für landesgesetzlich reglementierte Berufe und auf Staatsangehörige“ bestimmter Staaten
  „anzuwenden“, die ihre Qualifikation in einem anderen Staat erworben haben.
* **§ 3 Abs 4:** „Behördliche Entscheidungsfristen beginnen erst mit dem 3. Werktag nach der Einbringung.“
* **§ 10:** Genehmigung kraft Gesetzes, „soweit die Verwaltungsvorschriften dies vorsehen“; Frist „drei Monate, wenn in den
  Verwaltungsvorschriften nicht anderes bestimmt ist“, mit mängelfreiem Antrag; Abs 4: „binnen vier Wochen nach Zustellung der
  Bestätigung“ einen Bescheid begehren.
* **§ 17 Abs 3 und 4:** „frühestens 15 Werktage nach Absendung“; in dringenden Fällen abweichend.

Fassungen (Wortlaut in Kraft am 1. 1. 2027): § 1 LSB40019500 (seit 1. 7. 2017), § 3 LSB40021726 (seit 23. 11. 2018), § 10 LSB40013017
und § 17 LSB40013024 (seit 16. 11. 2011). Rechenregeln und Lesarten: `LandesDLG.Fristen`.

## Geltungsbeginn

Ergebnisse gibt es für Ereignisse ab dem 1. Jänner 2021 (`LandesDLG.Fristen.stichtag`). Ältere Fassungen sind nicht gelesen; die
Fristenhemmung im Frühjahr 2020 liegt vor dem Stichtag.

## Rechtsprechung

Eine Suche im RIS nach dem Gesetzestitel (Vwgh, Lvwg, Vfgh) ergab am 31. 12. 2026 keinen Rechtssatz; je Bestimmung wurde nicht gesucht.

## Befunde

* Wer keinen landesgesetzlich reglementierten Beruf ausüben will, kann aus dem Wortlaut nicht sicher sagen, ob die Entscheidungsfrist bei
  einem Antrag über den Ansprechpartner erst mit dem dritten Werktag beginnt (`ausserhalb_abs2_offen`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 1 Abs 2 kann den 2. Abschnitt erweitern (auf die
Berufsanerkennung) oder auf sie beschränken; das Modell lässt beides offen.

## Nicht modelliert

* Der Anwendungsbereich (§ 1, Dienstleistung im Sinne der Richtlinie) wird vorausgesetzt, nicht geprüft.
* § 2, § 3 Abs 1 bis 3, 5 und 6, §§ 4 bis 9 und 11 bis 16: Anbringen, Informations- und Kooperationspflichten ohne Frist in Tagen.
* § 10 Abs 5 (§§ 68 bis 70 AVG sinngemäß), § 17 Abs 1, 2 und 5, §§ 18 bis 21.
-/

-- Modultabelle: § 1 Abs 2, § 3 Abs 4, § 10, § 17 Abs 3 und 4 Salzburger Allgemeines Landesdienstleistungsgesetz | `ausserhalb_abs2_offen`

namespace AustrianLawLean.SbgLDLG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesDLG

/-- § 1 Abs 2 und § 3 Abs 4: Gilt der Beginn mit dem dritten Werktag? Ohne Ansprechpartner `nein`. Mit ihm `ja` im Fall des § 1 Abs 2
(`reglementiert`: landesgesetzlich reglementierter Beruf und die dort genannten Personen). Sonst `offen`: § 1 Abs 2 sagt nicht „nur“,
und § 1 Abs 1 erfasst auch andere Dienstleistungen (Lesart). -/
def dritterWerktag (ansprechpartner reglementiert : Bool) : Wertung :=
  if !ansprechpartner then .nein else if reglementiert then .ja else .offen

/-- § 10 Abs 2 und 3: Ist der Bescheid am Tag `e` rechtzeitig? -/
def entscheidungRechtzeitig (ansprechpartner reglementiert : Bool) (vorgesehen andereFrist verlaengert : Wertung)
    (einlangen mangelfrei e : Datum) : Option Wertung :=
  Fristen.entscheidung (dritterWerktag ansprechpartner reglementiert) vorgesehen andereFrist verlaengert einlangen mangelfrei e

/-- § 10 Abs 1: Gilt die Genehmigung kraft Gesetzes, wenn der Bescheid am Tag `e` erlassen wurde? -/
def genehmigungFingiert (ansprechpartner reglementiert : Bool) (vorgesehen andereFrist verlaengert : Wertung)
    (einlangen mangelfrei e : Datum) : Option Wertung :=
  Fristen.fingiert vorgesehen
    (entscheidungRechtzeitig ansprechpartner reglementiert vorgesehen andereFrist verlaengert einlangen mangelfrei e)

/-- § 10 Abs 4 Satz 3: Bescheid innerhalb von vier Wochen nach Zustellung der Bestätigung begehrt? -/
def begehrenRechtzeitig (zustellung e : Datum) : Option Wertung := Fristen.begehren zustellung e

/-- § 17 Abs 3 und 4: Steht die Wartefrist der Maßnahme am Tag `m` nicht entgegen? -/
def wartefristGewahrt (dringend : Wertung) (absendung m : Datum) : Option Wertung := Fristen.wartefrist dringend absendung m

/-- Außerhalb des Falls des § 1 Abs 2 bleibt ein Bescheid, der nur mit dem späteren Beginn rechtzeitig wäre, `offen`: Antrag am Montag,
1. 3. 2027, Bescheid am Freitag, 4. 6. 2027. -/
theorem ausserhalb_abs2_offen :
    entscheidungRechtzeitig true false .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 4⟩ = some .offen ∧
    entscheidungRechtzeitig true true .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 4⟩ = some .ja := by
  decide +kernel

/-- Beispiel: Die gemeinsamen Fristen an Salzburger Fällen. -/
example : genehmigungFingiert false true .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .ja ∧
    begehrenRechtzeitig ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ = some .ja ∧ begehrenRechtzeitig ⟨2027, 2, 26⟩ ⟨2027, 3, 31⟩ = some .nein ∧
    wartefristGewahrt .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 17⟩ = some .nein ∧ dritterWerktag false true = .nein := by
  decide +kernel

end AustrianLawLean.SbgLDLG
