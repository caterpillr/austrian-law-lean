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

## Stellen

* @nicht-modelliert 20000497/p3@LTI40043275/abs1/satz1: Einrichtung und Einbringung beim Ansprechpartner: keine Frist; vorausgesetzt.
* @nicht-modelliert 20000497/p3@LTI40043275/abs1/satz2: Einrichtung und Einbringung beim Ansprechpartner: keine Frist; vorausgesetzt.
* @nicht-modelliert 20000497/p3@LTI40043275/abs2: Verweis auf das AVG für Anbringen; Folgen für Form und Postlauf rechnet das Modell nicht.
* @nicht-modelliert 20000497/p3@LTI40043275/abs3/satz1: Weiterleitung ohne unnötigen Aufschub: keine Zahl; ihre Verletzung ändert kein Ergebnis hier.
* @nicht-modelliert 20000497/p3@LTI40043275/abs3/lita: Weiterleitung ohne unnötigen Aufschub: keine Zahl; ihre Verletzung ändert kein Ergebnis hier.
* @nicht-modelliert 20000497/p3@LTI40043275/abs3/litb: Weiterleitung ohne unnötigen Aufschub: keine Zahl; ihre Verletzung ändert kein Ergebnis hier.
* @nicht-modelliert 20000497/p3@LTI40043275/abs3/s1: Weiterleitung ohne unnötigen Aufschub: keine Zahl; ihre Verletzung ändert kein Ergebnis hier.
* @nicht-modelliert 20000497/p3@LTI40043275/abs4/satz1: Einrichtung und Einbringung beim Ansprechpartner: keine Frist; vorausgesetzt.
* @nicht-modelliert 20000497/p3@LTI40043275/abs4/satz2: Hinweispflicht der Behörde; ihre Verletzung ändert kein Ergebnis hier.
* @nicht-modelliert 20000497/p3@LTI40043275/abs5: Andere Anbringen: Weiterleitung auf Gefahr der Person; ihre Frist wird dafür nicht gerechnet.
* @nicht-modelliert 20000497/p3@LTI40043275/abs6: Datenschutzrechtliche Rolle des Ansprechpartners.
* @key 20000497/p10@LTI40032658/abs1
* @key 20000497/p10@LTI40032658/abs2/satz1
* @key 20000497/p10@LTI40032658/abs2/satz2
* @nicht-modelliert 20000497/p10@LTI40032658/abs2/satz3: Begründung und Mitteilung der Verlängerung gehen in die Eingabe `verlaengert` ein; das Modell prüft sie nicht.
* @nicht-modelliert 20000497/p10@LTI40032658/abs3/satz1: Schriftform wird vorausgesetzt; ein nicht schriftlicher Antrag ist nicht gerechnet.
* @key 20000497/p10@LTI40032658/abs3/satz2
* @nicht-modelliert 20000497/p10@LTI40032658/abs3/satz3: Hinweispflicht der Behörde; ihre Verletzung ändert kein Ergebnis hier.
* @nicht-modelliert 20000497/p10@LTI40032658/abs4/satz1: Bestätigung der Behörde; ihr Zustelltag ist Eingabe.
* @nicht-modelliert 20000497/p10@LTI40032658/abs4/satz2: Bestätigung wird zugestellt; der Zustelltag ist Eingabe.
* @key 20000497/p10@LTI40032658/abs4/satz3
* @nicht-modelliert 20000497/p10@LTI40032658/abs4/satz4: Hinweispflicht der Behörde; ihre Verletzung ändert kein Ergebnis hier.
* @nicht-modelliert 20000497/p10@LTI40032658/abs5: Abänderung und Behebung von Bescheiden sinngemäß: nicht gerechnet.
* @nicht-modelliert 20000497/p10@LTI40032658/abs6: Inhalt der Empfangsbestätigung: Hinweispflicht der Behörde; ihre Verletzung ändert kein Ergebnis hier.
* @key 20000497/p13@LTI40032661/t1
* @nicht-modelliert 20000497/p17@LTI40032665/abs1: Ersuchen an den Niederlassungsstaat: vorausgesetzt; ein `ja` zur Wartefrist sagt nichts darüber.
* @nicht-modelliert 20000497/p17@LTI40032665/abs2/satz1: Inhalt der Mitteilung: vorausgesetzt; ein `ja` zur Wartefrist sagt nichts darüber.
* @nicht-modelliert 20000497/p17@LTI40032665/abs2/lita: Inhalt der Mitteilung: vorausgesetzt; ein `ja` zur Wartefrist sagt nichts darüber.
* @nicht-modelliert 20000497/p17@LTI40032665/abs2/litb: Inhalt der Mitteilung: vorausgesetzt; ein `ja` zur Wartefrist sagt nichts darüber.
* @key 20000497/p17@LTI40032665/abs3
* @key 20000497/p17@LTI40032665/abs4
* @nicht-modelliert 20000497/p17@LTI40032665/abs5: Prüfpflicht auf Ersuchen eines anderen Staates: keine Zahl.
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
