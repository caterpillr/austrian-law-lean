import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Notare: Die Notarenrichter im Disziplinarsenat (§§ 173–175 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, NO (Gesetzesnummer `10001677`): § 173 (`NOR40154382`),
§ 174 (`NOR40015853`), § 175 (`NOR40015854`). Frühere Fassung des § 173: `NOR40015852` (bis 31. August 2013, ohne die Bedingung ‚zwei
Notarenrichter‘). Die Funktion zur Stimmenfolge antwortet ab 1. September 2013. Die Zusammensetzung des Senats steht in §§ 171 und 172.

Zitate:
* **§ 173 NO:**
  * § 173 Abs 1: „Die Berichterstattung ist einem Notarenrichter zu übertragen. Gehören dem Disziplinargericht zwei Notarenrichter an, so stimmt bei der Abstimmung zuerst der an Lebensjahren ältere Notar, dann ein staatlicher Richter, dann der jüngere Notar.“
  * § 173 Abs 2: „Die Notarenrichter tragen bei mündlichen Verhandlungen das für die Richter des Disziplinarsenates vorgeschriebene Amtskleid.“
* **§ 174 NO:**
  * § 174 Abs 1: „Die Notarenrichter haben, bevor sie das erstemal ihres Amtes walten, die gewissenhafte und unparteiische Erfüllung ihrer Amtspflichten in die Hände des Senatsvorsitzenden anzugeloben.“
  * § 174 Abs 2: „Sie unterstehen wegen Pflichtverletzungen, die ihnen in Ausübung dieses Amtes zur Last fallen, der Disziplinargewalt des Obersten Gerichtshofes. Hiebei sind die Bestimmungen dieses Gesetzes über Disziplinarstrafen anzuwenden.“
* **§ 175 NO:**
  * § 175 Abs 1: „Die Notarenrichter üben ihr Amt als unentgeltliches Ehrenamt aus. Wenn sie nicht am Orte des Disziplinargerichtes wohnen, werden ihnen die Reise- und Aufenthaltskosten nach den für Amtsreisen der Beamten der V. Rangsklasse geltenden Vorschriften von der Notariatskammer am Sitze des Disziplinargerichtes vergütet.“
  * § 175 Abs 2: „Diese Auslagen werden nach Ablauf jedes Jahres nach Abschlag der von den Beschuldigten ersetzten Beträge (§. 184) unter die Notariatskammern des betreffenden oder aller Oberlandesgerichtssprengel nach dem Verhältnisse der Mitgliederzahl (der systemisierten Notarstellen) aufgeteilt, je nachdem sie für Mitglieder des Disziplinarsenates erster oder zweiter Instanz verwendet wurden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, Rechtssätze: `NO §173` 0, `NO §174` 0 Treffer; `NO §175` 5 Treffer (RS0026380, RS0071076, RS0071090, RS0071102, RS0071114), die nach den
Trefferlisten einen früheren § 175 über Gebühren betreffen und hier nicht übernommen sind.

## Spannungen

**Wortlautfragen:**
* § 173 Abs 1 Satz 2 spricht von der Stimmenfolge nur für den Fall zweier Notarenrichter; für die Reihenfolge bei einem Notarenrichter sagt er nichts.
* § 175 Abs 1 Satz 2 verweist auf die Vorschriften für Amtsreisen der Beamten der ‚V. Rangsklasse‘; die Rangsklassen gehören zu einem früheren Dienstrecht. Welche Sätze heute gelten, ist offen.
* Gleich alte Notare: Wer zuerst stimmt, sagt das Gesetz nicht.

## Befunde

* Reise- und Aufenthaltskosten werden Notarenrichtern vergütet, die nicht am Ort des Disziplinargerichts wohnen; für die anderen sagt § 175 nichts.
  Bei zwei Notarenrichtern stimmt der ältere zuerst (`stimmenfolge_zwischen_den_notaren`).
* Die Aufteilung der Auslagen auf die Kammern rechnet die Funktion in ganzen Cent mit Abrundung; wie gerundet wird, sagt das Gesetz nicht.

**Annahmen:**
* Alter und Wohnort sind Eingaben.

## Nicht modelliert

* Die Höhe der Reise- und Aufenthaltskosten (Reisegebührenvorschriften).
* @nicht-modelliert 10001677/p173/abs2: Bekleidungsvorschrift (Amtskleid bei mündlichen Verhandlungen) ohne eigene Rechtsfolge.
* @nicht-modelliert 10001677/p174/abs1: Angelobung vor dem ersten Amtswalten; keine Rechtsfolge geregelt, wenn sie unterbleibt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 173–175 NO (Berichterstattung, Stimmenfolge, Disziplinargewalt und Auslagen der Notarenrichter) | `stimmenfolge_zwischen_den_notaren`, `ohne_zwei_notarenrichter_keine_folge`

namespace AustrianLawLean.NO.Disziplinarsenat

open AustrianLawLean.Grundlagen
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Wer im Disziplinarsenat abstimmt. -/
inductive Stimme173 where
  | aeltererNotar
  | staatlicherRichter
  | juengererNotar
  deriving DecidableEq, Repr

/-- § 173 Abs 1 Satz 1: Kann diesem Mitglied die Berichterstattung übertragen werden? Sie ist einem Notarenrichter zu übertragen.
    @key 10001677/p173/abs1/satz1 -/
def berichterstattung173 (istNotarenrichter : Bool) : Ausgang := if istNotarenrichter then .besteht else .ausgeschlossen

/-- § 173 Abs 1 Satz 2: Die Stimmenfolge bei zwei Notarenrichtern. `none` vor dem 1. September 2013 und wenn nicht zwei Notarenrichter
    angehören.
    @key 10001677/p173/abs1/satz2 -/
def stimmenfolge173 (stichtag : Datum) (zweiNotarenrichter : Bool) : Option (List Stimme173) :=
  if Datum.lt stichtag ⟨2013, 9, 1⟩ || !zweiNotarenrichter then none
  else some [.aeltererNotar, .staatlicherRichter, .juengererNotar]

/-- Wer über eine Pflichtverletzung des Notarenrichters urteilt. -/
inductive Disziplinargewalt174 where
  | obersterGerichtshof
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 174 Abs 2: Wegen Pflichtverletzungen in Ausübung des Amtes untersteht der Notarenrichter dem Obersten Gerichtshof; dabei gelten die
    Bestimmungen dieses Gesetzes über Disziplinarstrafen.
    @key 10001677/p174/abs2/satz1
    @key 10001677/p174/abs2/satz2 -/
def disziplinargewalt174 (pflichtverletzungInAmtsausuebung : Bool) : Disziplinargewalt174 :=
  if pflichtverletzungInAmtsausuebung then .obersterGerichtshof else .nichtGeregelt

/-- § 175 Abs 1: Sind Reise- und Aufenthaltskosten zu vergüten (von der Kammer am Sitz des Disziplinargerichts)? Für Notarenrichter, die nicht
    am Ort des Disziplinargerichts wohnen. Ein Entgelt für das Amt gibt es nicht.
    @key 10001677/p175/abs1/satz1
    @key 10001677/p175/abs1/satz2 -/
def reisekosten175 (wohntAmOrt : Bool) : Ausgang := if wohntAmOrt then .nichtGeregelt else .besteht

/-- § 175 Abs 2: Der Anteil einer Kammer an den Auslagen eines Jahres in Cent: Auslagen abzüglich der von den Beschuldigten ersetzten Beträge,
    nach dem Verhältnis der „Mitgliederzahl (der systemisierten Notarstellen)“, also der Stellen und nicht der Mitglieder mit Kandidaten
    (abgerundet). Beteiligt sind die Kammern des betreffenden Oberlandesgerichtssprengels oder aller Sprengel, „je nachdem“ die Auslagen für
    Mitglieder des Disziplinarsenats erster oder zweiter Instanz verwendet wurden; `systemisierteStellenBeteiligte` ist die Summe über diese.
    `none` ohne Stellen.
    @key 10001677/p175/abs2/satz1
    @key 10001677/p175/abs2/satz2 -/
def anteilKammer175 (auslagenCent ersetztCent systemisierteStellenKammer systemisierteStellenBeteiligte : Nat) : Option Nat :=
  if systemisierteStellenBeteiligte = 0 then none
  else some ((auslagenCent - ersetztCent) * systemisierteStellenKammer / systemisierteStellenBeteiligte)

/-- Bei zwei Notarenrichtern stimmt der ältere zuerst, der jüngere zuletzt, dazwischen ein staatlicher Richter. -/
theorem stimmenfolge_zwischen_den_notaren :
    stimmenfolge173 ⟨2026, 1, 1⟩ true = some [.aeltererNotar, .staatlicherRichter, .juengererNotar] ∧
    stimmenfolge173 ⟨2013, 8, 31⟩ true = none ∧ stimmenfolge173 ⟨2013, 9, 1⟩ true ≠ none := by
  decide

/-- Ohne zwei Notarenrichter nennt Satz 2 keine Folge. -/
theorem ohne_zwei_notarenrichter_keine_folge (s : Datum) : stimmenfolge173 s false = none := by
  simp [stimmenfolge173]

example : berichterstattung173 false = .ausgeschlossen ∧ disziplinargewalt174 true = .obersterGerichtshof ∧ reisekosten175 true = .nichtGeregelt ∧
    reisekosten175 false = .besteht := by
  decide

example : anteilKammer175 100000 40000 30 100 = some 18000 ∧ anteilKammer175 100000 120000 30 100 = some 0 ∧
    anteilKammer175 100 0 1 0 = none := by
  decide

example : disziplinargewalt174 false = .nichtGeregelt := by decide

end AustrianLawLean.NO.Disziplinarsenat
