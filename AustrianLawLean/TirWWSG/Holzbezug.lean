import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tirol, Wald- und Weideservitutengesetz: Vorausbezug, Nachbezug und Holz nach Elementarschäden (§§ 33, 35, 36)

Wald- und Weideservitutengesetz (Tirol), Wortlaut aus dem RIS, abgerufen am 30. Dezember 2026 (Gesetzesnummer 20000116), CC BY 4.0.

§ 33 Abs 1 Satz 1: „Werden Holz- und Streugebühren verabfolgt, bevor sie fällig sind, oder über den in der Urkunde vorgesehenen
Vorausbezugszeitraum hinaus abgegeben, so kann der Vorausbezug einem Besitznachfolger nur insoweit entgegengehalten werden, als er
20 Jahre nicht überschreitet oder derselbe im Grundbuch bei der berechtigten Liegenschaft ersichtlich gemacht worden ist.“

§ 33 Abs 2: „Erklärt die Agrarbehörde ein Bauvorhaben für ein bauholzberechtigtes Objekt wirtschaftlich zweckmäßig, so kann zur
Deckung des Holzbedarfes der Nachbezug nach bestehenden Abrechnungsperioden bereits verfallener Holzmengen zu den sonstigen
Bedingungen der Berechtigungsurkunde bis zu 20 Jahren und ebenso der Vorausbezug bis zu 20 Jahren beansprucht werden, wenn es der
Holzvorrat des Waldes ohne Gefahr für seinen Bestand zuläßt.“

§ 35 Abs 1 Satz 1: Der Berechtigte hat, „wenn er von seinem Recht Gebrauch machen will, das Ereignis innerhalb vier Wochen, nachdem er
davon Kenntnis erlangt hat, dem Verpflichteten zu melden.“ Satz 2: „Verzögert er die Meldung, so hat er zu beweisen, welche Schäden auf
das Elementarereignis zurückzuführen sind, und muß er sich im Zweifel einen entsprechenden Abzug für Schäden gefallen lassen, die
nachträglich vermutlich durch Witterungseinflüsse oder fremden Zugriff entstanden sind.“

§ 35 Abs 5 Satz 1: „Wird die Bedachung eines eingeforsteten Objektes ganz oder teilweise feuersicher ausgeführt, so kann die
entsprechende Menge der jährlichen Dachholzgebühr auf 20 Jahre im voraus bezogen werden.“

§ 36: „Wurde das beschädigte oder zerstörte Objekt ohne Inanspruchnahme des Servitutsrechtes wiederhergestellt, so besteht kein
Anspruch, das verbaute oder durch harte Bauweise ersparte Holz für diesen Fall nachzufordern.“

Fassung: § 33 (`LTI40020929`); § 35 (`LTI40020931`); § 36 (`LTI40020932`); Gesetzesnummer `20000116`.

## Geltungsbeginn

Die modellierten Fassungen gelten seit dem 1. Juli 1952; frühere Fassungen führt das RIS nicht. Die Funktionen mit `stichtag` (Tag des
Vorausbezugs, des Anspruchs, der Wiederherstellung) antworten `none` für einen Tag davor. `meldeEnde` und `meldeFolge` antworten erst
für eine Kenntnis ab dem 1. Jänner 2000 (`none` davor), weil die Kalenderrechnung nur ab dann gilt. Die Novelle LGBl Nr 41/2026 hat
diese Paragraphen nicht geändert. Die Fristenunterbrechungen im Frühjahr 2020 (COVID-19-VwBG, 1. COVID-19-JuBG) betreffen Verfahren vor
Behörden und Gerichten, nicht die Meldung an den Verpflichteten.

## Rechtsprechung

Siehe die Suche im Bericht `reviews/2026-12-31-servituten-fristen-tir-vlbg.md`.

## Annahmen

* § 33 Abs 1 gilt nur für Gebühren, die vor Fälligkeit oder über den urkundlichen Vorausbezugszeitraum hinaus abgegeben wurden
  (`ausserplanmaessig`); für den Vorausbezug im Rahmen der Urkunde sagt der Text nichts (`none`).
* „nur insoweit“ nennt eine Obergrenze: Das Modell gibt an, für wie viele Jahre der Vorausbezug dem Besitznachfolger **höchstens**
  entgegengehalten werden kann, nicht, dass er es wird. Ist er im Grundbuch ersichtlich, begrenzt § 33 Abs 1 nicht.
* § 35 Abs 1 nennt keine Verschiebung eines Endes am Wochenende. Das Ergebnis folgt der Verschiebung für materiellrechtliche
  Fristen (§ 903 Satz 3 ABGB und Art 5 EuFrÜb, `Grundlagen.Fristende.endeAvgOderArt5`; wo § 33 AVG und Art 5 EuFrÜb verschieden ausgehen, eine Spanne).
  Lesart: Die Meldung an den Verpflichteten ist eine Erklärung innerhalb einer gesetzlichen Frist.
* Eine verspätete Meldung nimmt den Anspruch nicht; sie verschiebt die Beweislast und erlaubt im Zweifel einen Abzug.

## Befunde

* **Eine verspätete Meldung eines Elementarschadens kostet den Holzanspruch nicht** (`tir_meldung_ein_jahr_spaeter`): Der Berechtigte
  trägt dann die Beweislast und muss sich im Zweifel einen Abzug gefallen lassen.
* **Ohne Grundbuchseintrag bindet ein Vorausbezug den Besitznachfolger höchstens für 20 Jahre** (`vorausbezug_hoechstens_20`).

## Nicht modelliert

* § 35 Abs 2 bis 4 und 6 (Entscheidung der Agrarbehörde über Menge und Art, Holz bei feuerfestem Wiederaufbau, unstrittige
  Mengen): billiges Ermessen und Sachverständige.
* § 35 Abs 5 Satz 2 bis 4 (Veräußerung, Ablösung des nicht benötigten Erlöses, sinngemäße Anwendung).
* § 33 Abs 1 Satz 2 (Ersichtlichmachung auf Verlangen) und § 34 (Rentenbezugsrechte).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33, 35 und 36 Wald- und Weideservitutengesetz (Tirol): Vorausbezug, Nachbezug, Meldung und Holz nach Elementarschäden | `tir_meldung_ein_jahr_spaeter`, `vorausbezug_hoechstens_20`

namespace AustrianLawLean.TirWWSG.Holzbezug

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und)

/-- Beginn der modellierten Fassungen der §§ 33, 35 und 36.
@nicht-modelliert p33/abs1/satz2: Ersichtlichmachung im Grundbuch auf Verlangen des verpflichteten Eigentümers; Verfahrenshandlung.
@nicht-modelliert p35/abs2: Entscheidung der Agrarbehörde nach billiger Rücksichtnahme.
@nicht-modelliert p35/abs3: Holzmenge beim feuerfesten Wiederaufbau; Sachverständige.
@nicht-modelliert p35/abs4: Neuerlicher Elementarschaden; Sachverständige.
@nicht-modelliert p35/abs5/satz2-4: Veräußerung, Ablösung und sinngemäße Anwendung.
@nicht-modelliert p35/abs6: Keine Verzögerung unstrittiger Mengen; keine Zahl im Gesetz. -/
def fassungBeginn : Datum := ⟨1952, 7, 1⟩

/-- § 33 Abs 1 Satz 1: für wie viele Jahre ein außerplanmäßiger Vorausbezug dem Besitznachfolger höchstens entgegengehalten werden
kann. `ausserplanmaessig`: verabfolgt vor Fälligkeit oder über den urkundlichen Vorausbezugszeitraum hinaus. `ersichtlich`: im
Grundbuch bei der berechtigten Liegenschaft ersichtlich gemacht. `none`, wenn § 33 Abs 1 nicht gilt. @key p33/abs1/satz1 -/
def entgegenhaltbarJahre (stichtag : Datum) (ausserplanmaessig ersichtlich : Bool) (jahre : Nat) : Option Nat :=
  if Datum.lt stichtag fassungBeginn then none else
  if ausserplanmaessig then some (if ersichtlich then jahre else min jahre 20) else none

/-- § 33 Abs 1: Ohne Grundbuchseintrag sind es höchstens 20 Jahre, gleich wie lang der Vorausbezug ist. @key p33/abs1/satz1 -/
theorem vorausbezug_hoechstens_20 (t : Datum) (jahre n : Nat) (h : entgegenhaltbarJahre t true false jahre = some n) : n ≤ 20 := by
  unfold entgegenhaltbarJahre at h
  split at h
  · simp at h
  · simp at h; omega

/-- § 33 Abs 1: 30 Jahre ohne Eintrag: 20 Jahre; mit Eintrag: 30; 20 Jahre ohne Eintrag: 20. @key p33/abs1/satz1 -/
example : entgegenhaltbarJahre ⟨2026, 6, 1⟩ true false 30 = some 20 ∧ entgegenhaltbarJahre ⟨2026, 6, 1⟩ true true 30 = some 30 ∧
    entgegenhaltbarJahre ⟨2026, 6, 1⟩ true false 20 = some 20 ∧ entgegenhaltbarJahre ⟨2026, 6, 1⟩ true false 5 = some 5 ∧
    entgegenhaltbarJahre ⟨2026, 6, 1⟩ false false 30 = none ∧ entgegenhaltbarJahre ⟨1952, 6, 30⟩ true false 30 = none ∧
    entgegenhaltbarJahre ⟨1952, 7, 1⟩ true false 30 = some 20 := by decide

/-- § 33 Abs 2: Kann der Nachbezug verfallener Mengen oder der Vorausbezug über `jahre` Jahre beansprucht werden? Voraussetzungen:
die Agrarbehörde hat das Bauvorhaben für wirtschaftlich zweckmäßig erklärt (`zweckmaessig`), und der Holzvorrat lässt es ohne Gefahr
zu (`vorrat`). Beide Richtungen sind jeweils auf 20 Jahre begrenzt. Nicht geprüft werden die „sonstigen Bedingungen der
Berechtigungsurkunde“. @key p33/abs2 -/
def nachOderVorausbezug (stichtag : Datum) (zweckmaessig vorrat : Wertung) (jahre : Nat) : Option Wertung :=
  if Datum.lt stichtag fassungBeginn then none else some (if 20 < jahre then .nein else und zweckmaessig vorrat)

/-- § 33 Abs 2 gibt keinen Anspruch über 20 Jahre hinaus, auch bei Zweckmäßigkeit und ausreichendem Vorrat (ein nach § 33 Abs 1
ersichtlich gemachter längerer Vorausbezug ist davon nicht berührt). @key p33/abs2 -/
theorem mehr_als_20_nie (t : Datum) (z v : Wertung) (jahre : Nat) (h : 20 < jahre) (ht : Datum.lt t fassungBeginn = false) :
    nachOderVorausbezug t z v jahre = some .nein := by
  simp [nachOderVorausbezug, h, ht]

/-- § 33 Abs 2: Bis 20 Jahre entscheiden die beiden Voraussetzungen. @key p33/abs2 -/
example : nachOderVorausbezug ⟨2026, 6, 1⟩ .ja .ja 20 = some .ja ∧ nachOderVorausbezug ⟨2026, 6, 1⟩ .ja .ja 21 = some .nein ∧
    nachOderVorausbezug ⟨2026, 6, 1⟩ .nein .ja 5 = some .nein ∧ nachOderVorausbezug ⟨2026, 6, 1⟩ .ja .nein 5 = some .nein ∧
    nachOderVorausbezug ⟨2026, 6, 1⟩ .ja .offen 5 = some .offen ∧ nachOderVorausbezug ⟨1952, 6, 30⟩ .ja .ja 5 = none := by decide

/-- § 35 Abs 1 Satz 1: Ende der vier Wochen (28 Tage) ab Kenntnis, mit der Verschiebung für materiellrechtliche Fristen. `none` vor
dem 1. Jänner 2000. @key p35/abs1 -/
def meldeEnde (kenntnis : Datum) : Option Fristende.Ende :=
  if Datum.lt kenntnis ⟨2000, 1, 1⟩ then none else some (Fristende.endeAvgOderArt5 (kenntnis.plusTage 28))

/-- § 35 Abs 1: Ist die Meldung an den Verpflichteten am `meldung` rechtzeitig? `offen` zwischen den beiden möglichen Enden; `none` für
eine Meldung vor der Kenntnis. -/
def meldungRechtzeitig (kenntnis meldung : Datum) : Option Wertung :=
  if Datum.lt meldung kenntnis then none else
  (meldeEnde kenntnis).map fun e => e.rechtzeitig meldung.toTag

/-- Folge der Meldung nach § 35 Abs 1. -/
inductive MeldeFolge where
  /-- Rechtzeitig: keine Folge aus Satz 2. -/
  | rechtzeitig
  /-- Verspätet: Beweislast des Berechtigten und im Zweifel Abzug für nachträgliche Schäden. Der Anspruch bleibt. -/
  | beweislastUndAbzug
  /-- Rechtzeitigkeit offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 35 Abs 1 Satz 2: Die Folge einer verspäteten Meldung. @key p35/abs1 -/
def meldeFolge (kenntnis meldung : Datum) : Option MeldeFolge :=
  (meldungRechtzeitig kenntnis meldung).map fun
    | .ja => .rechtzeitig
    | .nein => .beweislastUndAbzug
    | .offen => .offen

/-- § 35 Abs 1: Kenntnis am 1. Juni 2026 (Montag): 28 Tage später ist der 29. Juni, ein Montag. Der 29. Juni ist rechtzeitig, der
30. Juni verspätet. Kenntnis am 2. Mai 2026 (Samstag): 30. Mai ist ein Samstag, das Ende rückt auf Montag, den 1. Juni. -/
theorem tir_meldefrist :
    meldeFolge ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = some .rechtzeitig ∧ meldeFolge ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .beweislastUndAbzug ∧
    meldeFolge ⟨2026, 5, 2⟩ ⟨2026, 6, 1⟩ = some .rechtzeitig ∧ meldeFolge ⟨2026, 5, 2⟩ ⟨2026, 6, 2⟩ = some .beweislastUndAbzug ∧
    meldeFolge ⟨1999, 12, 31⟩ ⟨2000, 1, 3⟩ = none := by
  decide +kernel

/-- § 35 Abs 5 Satz 1: Menge an Dachholz (in Festmeter-Tausendsteln), die nach feuersicherer Ausführung der Bedachung im Voraus
bezogen werden kann: die entsprechende jährliche Menge auf 20 Jahre. `feuersicher`: die Bedachung wird ganz oder teilweise
feuersicher ausgeführt. `none` ohne feuersichere Ausführung: dazu sagt der Satz nichts. @key p35/abs5/satz1 -/
def dachholzVoraus (stichtag : Datum) (feuersicher : Bool) (jahresMenge : Nat) : Option Nat :=
  if Datum.lt stichtag fassungBeginn then none else if feuersicher then some (20 * jahresMenge) else none

example : dachholzVoraus ⟨2026, 6, 1⟩ true 1500 = some 30000 ∧ dachholzVoraus ⟨2026, 6, 1⟩ false 1500 = none ∧
    dachholzVoraus ⟨1952, 6, 30⟩ true 1500 = none := by decide

/-- § 36: Nachforderung des verbauten oder ersparten Holzes, wenn ohne Inanspruchnahme des Servitutsrechts wiederhergestellt wurde.
Wurde das Recht in Anspruch genommen, sagt § 36 nichts (`offen`). @key p36 -/
def nachforderung (stichtag : Datum) (ohneServitutWiederhergestellt : Bool) : Option Wertung :=
  if Datum.lt stichtag fassungBeginn then none else some (if ohneServitutWiederhergestellt then .nein else .offen)

example : nachforderung ⟨2026, 6, 1⟩ true = some .nein ∧ nachforderung ⟨2026, 6, 1⟩ false = some .offen ∧
    nachforderung ⟨1952, 6, 30⟩ true = none := by decide

/-- § 35 Abs 1 Satz 2: Auch eine Meldung ein Jahr nach der Kenntnis führt nur zu Beweislast und Abzug; der Text nennt keinen
Verlust des Anspruchs. @key p35/abs1 -/
theorem tir_meldung_ein_jahr_spaeter :
    meldeFolge ⟨2026, 6, 1⟩ ⟨2027, 6, 1⟩ = some .beweislastUndAbzug := by
  decide +kernel

end AustrianLawLean.TirWWSG.Holzbezug
