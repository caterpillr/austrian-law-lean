import AustrianLawLean.LandesDLG.Fristen

/-!
# Burgenland: Fristen im Burgenländischen Landesdienstleistungsgesetz (Gesetzesnummer 20000862)

Keine Rechtsauskunft. Siehe README.

* **§ 2 Abs 4 Satz 3:** „Behördliche Entscheidungsfristen beginnen erst mit dem dritten Werktag nach der Einbringung.“
* **§ 8 Abs 1 und 2:** „Soweit die Verwaltungsvorschriften dies vorsehen, gilt die Genehmigung eines Antrages von Gesetzes wegen als
  erteilt, wenn der Bescheid nicht innerhalb der Entscheidungsfrist erlassen wurde.“ „Die Frist gemäß Abs. 1 beträgt drei Monate, wenn in
  den Verwaltungsvorschriften nicht anderes bestimmt ist.“ Abs 3: Die Frist beginnt erst mit einem mängelfreien Antrag.
* **§ 8 Abs 4:** „binnen vier Wochen nach Zustellung dieser Mitteilung einen Bescheid über den Eintritt der Genehmigung“ begehren.
* **§ 16 Abs 3 und 4:** „frühestens fünfzehn Werktage nach Absendung“; in dringenden Fällen abweichend.

Fassungen (Wortlaut in Kraft am 1. 1. 2027): § 2 LBG40020067 (seit 25. 5. 2018), § 8 LBG40012906 und § 16 LBG40012914 (seit
28. 12. 2011), § 12 LBG40012910. Rechenregeln und Lesarten: `LandesDLG.Fristen`.

## Geltungsbeginn

Ergebnisse gibt es für Ereignisse ab dem 1. Jänner 2021 (`LandesDLG.Fristen.stichtag`). Ältere Fassungen sind nicht gelesen; die
Fristenhemmung im Frühjahr 2020 liegt vor dem Stichtag.

## Rechtsprechung

Eine Suche im RIS nach dem Gesetzestitel (Vwgh, Lvwg, Vfgh) ergab am 31. 12. 2026 keinen Rechtssatz; je Bestimmung wurde nicht gesucht.

## Befunde

* Ein Antrag über den einheitlichen Ansprechpartner kann der Behörde mehr Zeit lassen als derselbe Antrag bei ihr selbst, zum Beispiel
  beim Antrag am 1. 3. 2027 (`ansprechpartner_verlaengert_bis_zum_dritten_werktag`).

**Wortlaut des § 16:** Abs 2, 3 und 4 verweisen um einen Absatz versetzt (Abs 2 auf „Abs. 2“ statt auf Abs 1, Abs 3 auf die „in Abs. 3
genannte“ Mitteilung statt auf die des Abs 2, Abs 4 auf „Abs. 2 bis 4“). Das Modell liest die gemeinten Absätze.

## Nicht modelliert

* Die Schriftform des Antrags (§ 8 Abs 3) wird vorausgesetzt.
* Der Anwendungsbereich (§ 1, Dienstleistung im Sinne der Richtlinie) wird vorausgesetzt, nicht geprüft.
* § 1, § 2 Abs 1 bis 3, 5 und 6, §§ 3 bis 7 und 9 bis 15: Anbringen, Informations- und Kooperationspflichten ohne Frist in Tagen.
* § 8 Abs 5 (§§ 68 bis 70 AVG sinngemäß), § 16 Abs 1, 2 und 5, § 17 (Vorwarnung „unverzüglich“), §§ 18 bis 20.
-/

-- Modultabelle: § 2 Abs 4, § 8, § 16 Abs 3 und 4 Burgenländisches Landesdienstleistungsgesetz | `ansprechpartner_verlaengert_bis_zum_dritten_werktag`

namespace AustrianLawLean.BgldLDLG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesDLG

/-- § 2 Abs 4 Satz 3 und § 8 Abs 2 und 3: Ist der Bescheid am Tag `e` rechtzeitig (schriftlicher Antrag vorausgesetzt; `verlaengert = ja` heißt
wirksam verlängert)? Bei einem Anbringen über den einheitlichen
Ansprechpartner (`ansprechpartner`) beginnt die Frist erst mit dem dritten Werktag. -/
def entscheidungRechtzeitig (ansprechpartner : Bool) (vorgesehen andereFrist verlaengert : Wertung) (einlangen mangelfrei e : Datum) :
    Option Wertung :=
  Fristen.entscheidung (Wertung.ofBool ansprechpartner) vorgesehen andereFrist verlaengert einlangen mangelfrei e

/-- § 8 Abs 1: Gilt die Genehmigung kraft Gesetzes, wenn der Bescheid am Tag `e` erlassen wurde? -/
def genehmigungFingiert (ansprechpartner : Bool) (vorgesehen andereFrist verlaengert : Wertung) (einlangen mangelfrei e : Datum) :
    Option Wertung :=
  Fristen.fingiert vorgesehen (entscheidungRechtzeitig ansprechpartner vorgesehen andereFrist verlaengert einlangen mangelfrei e)

/-- § 8 Abs 4 Satz 3: Bescheid innerhalb von vier Wochen nach Zustellung der Bestätigung begehrt? Vorausgesetzt ist, dass die
Verwaltungsvorschriften nichts anderes bestimmen. -/
def begehrenRechtzeitig (zustellung e : Datum) : Option Wertung := Fristen.begehren zustellung e

/-- § 16 Abs 3 und 4: § 12: nicht bei einer anderen Verwaltungszusammenarbeit nach Unionsrecht. Steht die Wartefrist der Maßnahme am Tag `m`
nicht entgegen? -/
def wartefristGewahrt (andereZusammenarbeit dringend : Wertung) (absendung m : Datum) : Option Wertung :=
  Fristen.wartefrist andereZusammenarbeit dringend absendung m

/-- Mit Ansprechpartner zählt ein Bescheid drei Monate nach dem dritten Werktag noch als rechtzeitig, ohne ihn nicht mehr: Antrag am
Montag, 1. 3. 2027, Bescheid am Freitag, 4. 6. 2027. -/
theorem ansprechpartner_verlaengert_bis_zum_dritten_werktag :
    entscheidungRechtzeitig true .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 4⟩ = some .ja ∧
    entscheidungRechtzeitig false .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 4⟩ = some .nein := by
  decide +kernel

/-- Beispiel: Ein Mängelbehebungsauftrag verschiebt den Beginn; ohne Vorsehung gibt es keine Frist und keine Genehmigung kraft Gesetzes. -/
example : entscheidungRechtzeitig false .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 26⟩ ⟨2027, 6, 25⟩ = some .ja ∧
    genehmigungFingiert false .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .ja ∧
    entscheidungRechtzeitig false .nein .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = none ∧
    genehmigungFingiert false .nein .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .nein ∧
    begehrenRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 2, 1⟩ = some .ja ∧ begehrenRechtzeitig ⟨2027, 1, 2⟩ ⟨2027, 2, 2⟩ = some .nein ∧
    wartefristGewahrt .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = some .ja ∧
    wartefristGewahrt .ja .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = none := by
  decide +kernel

end AustrianLawLean.BgldLDLG
