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

**§ 1 Abs 1 und 2:** Abs 1 erfasst alle landesgesetzlich geregelten Dienstleistungen im Anwendungsbereich der Richtlinie 2006/123/EG,
also samt § 3 Abs 4; Abs 2 (seit 1. 7. 2017) erweitert den 2. Abschnitt und die §§ 9 und 12 auf weitere Personen. Vor 2017 bestand § 1 nur
aus dem heutigen Abs 1, und § 3 Abs 4 enthielt den Werktagssatz schon. Materialien: RV 269 BlgLT, 15. GP,
5. Session, Zu Art XVIII, Zu Z 1: ‚Der sachliche und persönliche Geltungsbereich wird bei den landesgesetzlich reglementierten Berufen
gemäß den Vorgaben der Richtlinie 2013/55/EU auf die Verfahren und die Informationspflicht des einheitlichen Ansprechpartners ausgedehnt.‘

Fassungen (Wortlaut in Kraft am 1. 1. 2027): § 1 LSB40019500 (seit 1. 7. 2017), § 3 LSB40021726 (seit 23. 11. 2018), § 10 LSB40013017,
§ 13 LSB40013020 und § 17 LSB40013024 (seit 16. 11. 2011). Rechenregeln und Lesarten: `LandesDLG.Fristen`.

## Geltungsbeginn

Ergebnisse gibt es für Ereignisse ab dem 1. Jänner 2021 (`LandesDLG.Fristen.stichtag`). Ältere Fassungen sind nicht gelesen; die
Fristenhemmung im Frühjahr 2020 liegt vor dem Stichtag.

## Rechtsprechung

Eine Suche im RIS nach dem Gesetzestitel (Vwgh, Lvwg, Vfgh) ergab am 31. 12. 2026 keinen Rechtssatz; je Bestimmung wurde nicht gesucht.

## Befunde

* Ein Antrag über den einheitlichen Ansprechpartner lässt die Entscheidungsfrist erst mit dem dritten Werktag beginnen, auch wenn es um
  keinen reglementierten Beruf geht (`ansprechpartner_dritter_werktag`).
* Die Genehmigung kraft Gesetzes und die Wartefrist des § 17 erstreckt § 1 Abs 2 nicht.

## Nicht modelliert

* Der Anwendungsbereich wird nicht geprüft: Vorausgesetzt ist eine Dienstleistung nach § 1 Abs 1. Für nur nach § 1 Abs 2 Erfasste
  gelten § 10 und § 17 nicht.
* Die Schriftform des Antrags (§ 10 Abs 3) wird vorausgesetzt.
* § 2, § 3 Abs 1 bis 3, 5 und 6, §§ 4 bis 9 und 11 bis 16: Anbringen, Informations- und Kooperationspflichten ohne Frist in Tagen.
* § 10 Abs 5 (§§ 68 bis 70 AVG sinngemäß), § 17 Abs 1, 2 und 5, §§ 18 bis 21.

## Stellen

* @nicht-modelliert 20000764/p1@LSB40019500/abs1: Anwendungsbereich: vorausgesetzt, nicht geprüft.
* @nicht-modelliert 20000764/p1@LSB40019500/abs2: Erweiterter Personenkreis: für ihn gelten § 10 und § 17 nicht; das Modell fragt nicht danach.
* @nicht-modelliert 20000764/p3@LSB40021726/abs1: Einrichtung und Einbringung beim Ansprechpartner: keine Frist; vorausgesetzt.
* @nicht-modelliert 20000764/p3@LSB40021726/abs2: Verweis auf das AVG für Anbringen; Folgen für Form und Postlauf rechnet das Modell nicht.
* @nicht-modelliert 20000764/p3@LSB40021726/abs3/satz1: Weiterleitung ohne unnötigen Aufschub: keine Zahl; ihre Verletzung ändert kein Ergebnis hier.
* @nicht-modelliert 20000764/p3@LSB40021726/abs3/z1: Weiterleitung ohne unnötigen Aufschub: keine Zahl; ihre Verletzung ändert kein Ergebnis hier.
* @nicht-modelliert 20000764/p3@LSB40021726/abs3/z2: Weiterleitung ohne unnötigen Aufschub: keine Zahl; ihre Verletzung ändert kein Ergebnis hier.
* @nicht-modelliert 20000764/p3@LSB40021726/abs3/s1: Weiterleitung ohne unnötigen Aufschub: keine Zahl; ihre Verletzung ändert kein Ergebnis hier.
* @nicht-modelliert 20000764/p3@LSB40021726/abs4/satz1: Einrichtung und Einbringung beim Ansprechpartner: keine Frist; vorausgesetzt.
* @nicht-modelliert 20000764/p3@LSB40021726/abs4/satz2: Hinweispflicht der Behörde; ihre Verletzung ändert kein Ergebnis hier.
* @key 20000764/p3@LSB40021726/abs4/satz3
* @nicht-modelliert 20000764/p3@LSB40021726/abs5: Andere Anbringen: Weiterleitung auf Gefahr der Person; ihre Frist wird dafür nicht gerechnet.
* @nicht-modelliert 20000764/p3@LSB40021726/abs6: Datenschutzrechtliche Rolle des Ansprechpartners.
* @key 20000764/p10/abs1
* @key 20000764/p10/abs2/satz1
* @key 20000764/p10/abs2/satz2
* @nicht-modelliert 20000764/p10/abs2/satz3: Begründung und Mitteilung der Verlängerung gehen in die Eingabe `verlaengert` ein; das Modell prüft sie nicht.
* @nicht-modelliert 20000764/p10/abs3/satz1: Schriftform wird vorausgesetzt; ein nicht schriftlicher Antrag ist nicht gerechnet.
* @key 20000764/p10/abs3/satz2
* @nicht-modelliert 20000764/p10/abs4/satz1: Bestätigung der Behörde; ihr Zustelltag ist Eingabe.
* @nicht-modelliert 20000764/p10/abs4/satz2: Bestätigung wird zugestellt; der Zustelltag ist Eingabe.
* @key 20000764/p10/abs4/satz3
* @nicht-modelliert 20000764/p10/abs5: Abänderung und Behebung von Bescheiden sinngemäß: nicht gerechnet.
* @key 20000764/p13/t1
* @nicht-modelliert 20000764/p17/abs1: Ersuchen an den Niederlassungsstaat: vorausgesetzt; ein `ja` zur Wartefrist sagt nichts darüber.
* @nicht-modelliert 20000764/p17/abs2/satz1: Inhalt der Mitteilung: vorausgesetzt; ein `ja` zur Wartefrist sagt nichts darüber.
* @nicht-modelliert 20000764/p17/abs2/z1: Inhalt der Mitteilung: vorausgesetzt; ein `ja` zur Wartefrist sagt nichts darüber.
* @nicht-modelliert 20000764/p17/abs2/z2: Inhalt der Mitteilung: vorausgesetzt; ein `ja` zur Wartefrist sagt nichts darüber.
* @key 20000764/p17/abs3
* @key 20000764/p17/abs4
* @nicht-modelliert 20000764/p17/abs5: Prüfpflicht auf Ersuchen eines anderen Staates: keine Zahl.
-/

-- Modultabelle: § 1 Abs 2, § 3 Abs 4, § 10, § 17 Abs 3 und 4 Salzburger Allgemeines Landesdienstleistungsgesetz | `ansprechpartner_dritter_werktag`

namespace AustrianLawLean.SbgLDLG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.LandesDLG

/-- § 1 Abs 1 und § 3 Abs 4: Gilt der Beginn mit dem dritten Werktag? Mit Ansprechpartner `ja`, sonst `nein`. -/
def dritterWerktag (ansprechpartner : Bool) : Wertung := Wertung.ofBool ansprechpartner

/-- § 10 Abs 2 und 3: Ist der Bescheid am Tag `e` rechtzeitig? Vorausgesetzt ist ein schriftlicher
Antrag zu einer Dienstleistung nach § 1 Abs 1; `verlaengert = ja` heißt wirksam verlängert. -/
def entscheidungRechtzeitig (ansprechpartner : Bool) (vorgesehen andereFrist verlaengert : Wertung)
    (einlangen mangelfrei e : Datum) : Option Wertung :=
  Fristen.entscheidung (dritterWerktag ansprechpartner) vorgesehen andereFrist verlaengert einlangen mangelfrei e

/-- § 10 Abs 1: Gilt die Genehmigung kraft Gesetzes, wenn der Bescheid am Tag `e` erlassen wurde? Nur für § 1 Abs 1 (`entscheidungRechtzeitig`). -/
def genehmigungFingiert (ansprechpartner : Bool) (vorgesehen andereFrist verlaengert : Wertung)
    (einlangen mangelfrei e : Datum) : Option Wertung :=
  Fristen.fingiert vorgesehen
    (entscheidungRechtzeitig ansprechpartner vorgesehen andereFrist verlaengert einlangen mangelfrei e)

/-- § 10 Abs 4 Satz 3: Bescheid innerhalb von vier Wochen nach Zustellung der Bestätigung begehrt? Vorausgesetzt ist, dass die
Verwaltungsvorschriften nichts anderes bestimmen. -/
def begehrenRechtzeitig (zustellung e : Datum) : Option Wertung := Fristen.begehren zustellung e

/-- §§ 13 und 17 Abs 3 und 4: Steht die Wartefrist der Maßnahme am Tag `m` nicht entgegen? -/
def wartefristGewahrt (andereZusammenarbeit dringend : Wertung) (absendung m : Datum) : Option Wertung :=
  Fristen.wartefrist andereZusammenarbeit dringend absendung m

/-- Mit Ansprechpartner zählt ein Bescheid drei Monate nach dem dritten Werktag noch als rechtzeitig, ohne ihn nicht mehr: Antrag am
Montag, 1. 3. 2027, Bescheid am Freitag, 4. 6. 2027. -/
theorem ansprechpartner_dritter_werktag :
    entscheidungRechtzeitig true .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 4⟩ = some .ja ∧
    entscheidungRechtzeitig false .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 4⟩ = some .nein := by
  decide +kernel

/-- Beispiel: Die gemeinsamen Fristen an Salzburger Fällen. -/
example : genehmigungFingiert false .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .ja ∧
    begehrenRechtzeitig ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ = some .ja ∧ begehrenRechtzeitig ⟨2027, 2, 26⟩ ⟨2027, 3, 31⟩ = some .nein ∧
    wartefristGewahrt .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 17⟩ = some .nein ∧
    wartefristGewahrt .ja .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = none ∧ dritterWerktag false = .nein := by
  decide +kernel

end AustrianLawLean.SbgLDLG
