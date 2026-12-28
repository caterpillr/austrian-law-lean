import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Stichtag

/-!
# Praktische Motorradausbildung: A2 und A, Code 111 (§§ 6a und 7 FSG-DV)

Sieben Einheiten für den Stufenaufstieg, sechs für kleine Motorräder mit Klasse B.

**Befund:** § 7 nennt für die sechs Einheiten keine Dauer, § 6a für die sieben schon (50 Minuten); die 18 Monate für die Anrechnung nennen keinen Bezugstag (`fsgdv_code111_anrechnung`).

Fassung: RIS, geltende Fassung am 28. Dezember 2026, CC BY 4.0: § 6a (`NOR40216789`), § 7 (`NOR40228843`) FSG-DV, Gesetzesnummer `10012724`. § 6a gerechnet ab dem 1. September 2019, § 7 ab dem 1. Jänner 2021, davor `offen`.

§ 6a Abs 1 (Satz 2): „Drei Unterrichtseinheiten entfallen auf Übungen im verkehrsfreien Raum und vier Unterrichtseinheiten auf Fahrten im Verkehr, wobei die Verschiebung von einer Unterrichtseinheit in die eine oder andere Richtung zulässig ist.“

§ 7 Abs 1 (Satz 2): „Dabei können einige dieser Unterrichtseinheiten auch auf Krafträdern mit höheren technischen Werten absolviert werden, zumindest eine Unterrichtseinheit hat jedoch auf einem Kraftrad mit einem Hubraum von nicht mehr als 125 ccm und einer Motorleistung von nicht mehr als 11 kW zu erfolgen.“

§ 7 Abs 1 (Satz 3): „Einem Bewerber um eine Berechtigung gemäß § 2 Abs. 1 Z 5 lit. c FSG der im Rahmen einer Ausbildung zum Erwerb der Lenkberechtigung für die Klassen A2 oder A praktische Unterrichtseinheiten absolviert hat, sind diese Ausbildungsteile anzurechnen, wenn die letzte absolvierte Unterrichtseinheit nicht länger als 18 Monate zurückliegt.“

## Rechtsprechung

Abgefragt am 28. 12. 2026: VwGH zur Norm „FSG-DV 1997 §7“ (1 Treffer, nicht zum Code 111), LVwG „FSG-DV 1997 §7“ und OGH „FSG-DV §7“ (je 0). Mit den Suchworten „Code 111 FSG-DV“ im Entscheidungstext: VwGH 0.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* „nicht länger als 18 Monate zurückliegt“ sagt nicht, ob vom Antrag auf den Code 111 oder vom Ausbildungsbeginn gerechnet wird.

## Befunde

* § 7 Abs 1 spricht von „sechs Unterrichtseinheiten“ ohne Dauer; § 6a Abs 1 legt 50 Minuten nur für die sieben Einheiten fest.

## Annahmen

* Der Bezugstag der 18 Monate ist eine Eingabe; die Grenze zählt taggenau, 18 Monate nach dem letzten Tag noch eingeschlossen.
* Die Übungen des § 7 Abs 2 sind „insbesondere“ genannt, also nicht abschließend.

## Nicht modelliert

* @nicht-modelliert 10012724/p6a/abs1/satz6: Erlaubnis, die Ausbildung an einem Tag durchzuführen; keine Voraussetzung.
* @nicht-modelliert 10012724/p7/abs1/satz6: ebenso für die sechs Einheiten.
* @nicht-modelliert 10012724/p6a/abs3/satz2: Einleitung der Inhalte der Eignungsbestätigung.
* @nicht-modelliert 10012724/p6a/abs4: sinngemäße Anwendung des § 114 Abs 3 KFG (Aufschrift der Fahrzeuge).
* @nicht-modelliert 10012724/p6a/abs5: Aufzeichnungen nach § 64b Abs 8 bis 8b KDV.
* @nicht-modelliert 10012724/p7/abs2/satz1: Einleitung der Übungen.
* @nicht-modelliert 10012724/p7/abs2/z1: enge Rechtskurve aus dem Stand (Lehrinhalt, nicht abschließende Liste).
* @nicht-modelliert 10012724/p7/abs2/z2: Kreis fahren, ebenso.
* @nicht-modelliert 10012724/p7/abs2/z3: Slalom, ebenso.
* @nicht-modelliert 10012724/p7/abs2/z4: Bremsübungen, ebenso.
* @nicht-modelliert 10012724/p7/abs2/z5: in eine Kurve hineinbremsen, ebenso.
* @nicht-modelliert 10012724/p7/abs2/z6: enge Spurgasse, ebenso.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6a und 7 FSG-DV (Ausbildung A2 und A, Code 111) | `fsgdv_ausbildung_6a`, `fsgdv_code111_ausbildung`, `fsgdv_code111_anrechnung`, `fsgdv_motorrad_stichtage`

set_option autoImplicit false

namespace AustrianLawLean.FSGDV.MotorradAusbildung7

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 6a Abs 1 Satz 1: sieben Einheiten zu 50 Minuten mit allen Themen des Prüfungsprotokolls.

* @key 10012724/p6a/abs1/satz1 -/
def umfang6aGenuegt (tag : Datum) (einheiten minutenJeEinheit : Nat) (alleThemen : Bool) : Wertung :=
  FSG.Stichtag.seit ⟨2019, 9, 1⟩ tag (ofBool (decide (7 ≤ einheiten) && decide (50 ≤ minutenJeEinheit) && alleThemen))

/-- § 6a Abs 1 Satz 2: drei verkehrsfrei und vier im Verkehr, je eine Einheit verschiebbar (also 2/5, 3/4 oder 4/3).

* @key 10012724/p6a/abs1/satz2 -/
def aufteilung6aZulaessig (tag : Datum) (verkehrsfrei verkehr : Nat) : Wertung :=
  FSG.Stichtag.seit ⟨2019, 9, 1⟩ tag (ofBool (decide (verkehrsfrei + verkehr = 7) && decide (2 ≤ verkehrsfrei) && decide (verkehrsfrei ≤ 4)))

/-- § 6a Abs 1 Satz 3 bis 5: Gruppengrößen (höchstens 10 verkehrsfrei, 2 im Verkehr), eigenes Motorrad der höheren Klasse, Begleitung auf einspurigem Kfz.

* @key 10012724/p6a/abs1/satz3
* @key 10012724/p6a/abs1/satz4
* @key 10012724/p6a/abs1/satz5 -/
def durchfuehrung6aZulaessig (gruppeVerkehrsfrei gruppeVerkehr : Nat) (motorradDerHoeherenKlasse begleitungEinspurig : Bool) : Bool :=
  decide (gruppeVerkehrsfrei ≤ 10) && decide (gruppeVerkehr ≤ 2) && motorradDerHoeherenKlasse && begleitungEinspurig

/-- § 6a Abs 2: Fahrschule oder Verein mit Kraftfahrbeirats-Mitgliedschaft, Fahrlehrer A oder geeigneter Instruktor A, Bestätigung danach.

* @key 10012724/p6a/abs2/satz1
* @key 10012724/p6a/abs2/satz2 -/
def stelle6aZulaessig (fahrschuleOderVereinImBeirat fahrlehrerOderInstruktorA : Bool) : Bool := fahrschuleOderVereinImBeirat && fahrlehrerOderInstruktorA

/-- § 6a Abs 3: Die Eignungsbestätigung, die ein Instruktor mitführt, enthält Stelle, Name und Datum der Kommissionsentscheidung.

* @key 10012724/p6a/abs3/satz1
* @key 10012724/p6a/abs3/z1
* @key 10012724/p6a/abs3/z2
* @key 10012724/p6a/abs3/z3 -/
def eignungsbestaetigungVollstaendig (stelle name entscheidungsdatum : Bool) : Bool := stelle && name && entscheidungsdatum

/-- Ein Kraftrad der sechs Einheiten. -/
structure Kraftrad where
  ccm : Nat
  watt : Nat

/-- § 7 Abs 1 Satz 2: höchstens 125 ccm **und** höchstens 11 kW. -/
def klein (k : Kraftrad) : Bool := decide (k.ccm ≤ 125) && decide (k.watt ≤ 11000)

/-- § 7 Abs 1 Satz 1 und 2: sechs Einheiten Fahrübungen (auch angerechnete), davon mindestens eine auf einem kleinen Kraftrad. Jeder Eintrag steht für eine Einheit.
Nur die Zahl und das Fahrzeug: Ob die Übungen des § 7 Abs 2 enthalten sind und wer sie durchführt (Satz 4 und 5, `uebungZulaessig`), prüft diese Funktion nicht.

* @key 10012724/p7/abs1/satz1
* @key 10012724/p7/abs1/satz2 -/
def ausbildung111Genuegt (tag : Datum) (einheiten : List Kraftrad) : Wertung :=
  FSG.Stichtag.seit ⟨2021, 1, 1⟩ tag (ofBool (decide (6 ≤ einheiten.length) && einheiten.any klein))

/-- § 7 Abs 1 Satz 3: Einheiten aus der A2- oder A-Ausbildung zählen, wenn die letzte nicht länger als 18 Monate vor dem Bezugstag liegt. Den Bezugstag nennt § 7 nicht; er ist eine Eingabe.
`none`: die letzte Einheit läge nach dem Bezugstag (unmögliche Eingabe).

* @key 10012724/p7/abs1/satz3 -/
def anrechenbar (letzteEinheit bezugstag : Datum) : Option Wertung :=
  if Datum.lt bezugstag letzteEinheit then none
  else some (FSG.Stichtag.seit ⟨2021, 1, 1⟩ bezugstag (ofBool (Datum.le bezugstag (letzteEinheit.plusMonate 18))))

/-- § 7 Abs 1 Satz 4 und 5: Fahrschule oder Verein im Beirat; auf öffentlichen Straßen nur unter einem Fahrlehrer A.

* @key 10012724/p7/abs1/satz4
* @key 10012724/p7/abs1/satz5 -/
def uebungZulaessig (fahrschuleOderVereinImBeirat oeffentlicheStrasse fahrlehrerA : Bool) : Bool :=
  fahrschuleOderVereinImBeirat && (!oeffentlicheStrasse || fahrlehrerA)

/-- § 6a an den Grenzen. -/
theorem fsgdv_ausbildung_6a :
    umfang6aGenuegt ⟨2019, 9, 1⟩ 7 50 true = .ja ∧ umfang6aGenuegt ⟨2019, 8, 31⟩ 7 50 true = .offen ∧ umfang6aGenuegt ⟨2026, 1, 1⟩ 6 50 true = .nein ∧
    umfang6aGenuegt ⟨2026, 1, 1⟩ 7 49 true = .nein ∧ umfang6aGenuegt ⟨2026, 1, 1⟩ 7 50 false = .nein ∧
    aufteilung6aZulaessig ⟨2026, 1, 1⟩ 3 4 = .ja ∧ aufteilung6aZulaessig ⟨2026, 1, 1⟩ 2 5 = .ja ∧ aufteilung6aZulaessig ⟨2026, 1, 1⟩ 4 3 = .ja ∧
    aufteilung6aZulaessig ⟨2026, 1, 1⟩ 1 6 = .nein ∧ aufteilung6aZulaessig ⟨2026, 1, 1⟩ 5 2 = .nein ∧ aufteilung6aZulaessig ⟨2026, 1, 1⟩ 3 5 = .nein ∧
    durchfuehrung6aZulaessig 10 2 true true = true ∧ durchfuehrung6aZulaessig 11 2 true true = false ∧ durchfuehrung6aZulaessig 10 3 true true = false ∧
    durchfuehrung6aZulaessig 10 2 false true = false ∧ durchfuehrung6aZulaessig 10 2 true false = false ∧
    stelle6aZulaessig true true = true ∧ stelle6aZulaessig false true = false ∧ stelle6aZulaessig true false = false ∧
    eignungsbestaetigungVollstaendig true true true = true ∧ eignungsbestaetigungVollstaendig true true false = false := by
  decide

/-- § 7: sechs Einheiten, eine davon klein. -/
theorem fsgdv_code111_ausbildung :
    ausbildung111Genuegt ⟨2026, 1, 1⟩ (⟨125, 11000⟩ :: List.replicate 5 ⟨600, 35000⟩) = .ja ∧
    ausbildung111Genuegt ⟨2026, 1, 1⟩ (⟨126, 11000⟩ :: List.replicate 5 ⟨600, 35000⟩) = .nein ∧
    ausbildung111Genuegt ⟨2026, 1, 1⟩ (⟨125, 11001⟩ :: List.replicate 5 ⟨600, 35000⟩) = .nein ∧
    ausbildung111Genuegt ⟨2026, 1, 1⟩ (List.replicate 5 ⟨125, 11000⟩) = .nein ∧
    ausbildung111Genuegt ⟨2020, 12, 31⟩ (List.replicate 6 ⟨125, 11000⟩) = .offen ∧
    uebungZulaessig true true true = true ∧ uebungZulaessig true true false = false ∧ uebungZulaessig true false false = true ∧
    uebungZulaessig false false true = false := by
  decide

/-- § 7 Abs 1 Satz 3: 18 Monate, beide Grenztage; eine letzte Einheit nach dem Bezugstag gibt es nicht. -/
theorem fsgdv_code111_anrechnung :
    anrechenbar ⟨2025, 6, 30⟩ ⟨2026, 12, 30⟩ = some .ja ∧ anrechenbar ⟨2025, 6, 30⟩ ⟨2026, 12, 31⟩ = some .nein ∧
    anrechenbar ⟨2019, 6, 30⟩ ⟨2020, 12, 31⟩ = some .offen ∧ anrechenbar ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = some .ja ∧ anrechenbar ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none := by
  decide +kernel

/-- Die Stichtage am ersten Tag und am Tag davor. -/
theorem fsgdv_motorrad_stichtage :
    aufteilung6aZulaessig ⟨2019, 9, 1⟩ 3 4 = .ja ∧ aufteilung6aZulaessig ⟨2019, 8, 31⟩ 3 4 = .offen ∧
    ausbildung111Genuegt ⟨2021, 1, 1⟩ (List.replicate 6 ⟨125, 11000⟩) = .ja ∧ anrechenbar ⟨2020, 6, 1⟩ ⟨2021, 1, 1⟩ = some .ja := by
  decide +kernel

end AustrianLawLean.FSGDV.MotorradAusbildung7
