import AustrianLawLean.BSchEG.Anspruch

/-!
# Bauarbeiter-Schlechtwetterentschädigung bei langfristigen Entsendungen (§§ 12a, 12b BSchEG 1957)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026 (abgefragt am 24. 12. 2026), CC BY 4.0.
Bauarbeiter-Schlechtwetterentschädigungsgesetz 1957 (BSchEG 1957), BGBl. Nr. 129/1957, Gesetzesnummer `10008167`:
§ 12a (`NOR40232218`, ab 1. 4. 2021), § 12b (`NOR40232219`, ab 1. 4. 2021), § 19 (`NOR40279687`, ab 30. 7. 2026).

Zitate:
* **§ 12a Abs 1 BSchEG:** „Dieser Abschnitt gilt für die Beschäftigung von Arbeitnehmern ohne gewöhnlichen Arbeitsort in Österreich,
  die von einem Arbeitgeber im Sinne des § 1 zur Arbeitsleistung oder im Rahmen einer Arbeitskräfteüberlassung nach Österreich
  entsandt werden, sofern die tatsächliche Entsendung oder Überlassung die Dauer von zwölf Monaten überschreitet. Legt der
  Arbeitgeber der Bauarbeiter-Urlaubs- und Abfertigungskasse eine mit einer Begründung versehene Mitteilung in deutscher oder
  englischer Sprache vor, so verlängert sich der Zeitraum nach dem ersten Satz dieser Bestimmung auf 18 Monate. Bei der Berechnung der
  Entsendungsdauer ist die Dauer einer Entsendung eines ersetzten Arbeitnehmers zu berücksichtigen.“
* **§ 12a Abs 2 BSchEG:** „Dieser Abschnitt gilt auch für die Beschäftigung von Arbeitnehmern in Betrieben im Sinne des § 1 mit
  gewöhnlichem Arbeitsort in Österreich, wenn die Beschäftigung im Rahmen eines Arbeitsverhältnisses zu einem Arbeitgeber mit Sitz
  außerhalb Österreichs erfolgt.“
* **§ 12b BSchEG:** „eine Schlechtwetterentschädigung in Höhe von mindestens 60 vH des Lohnes, der unter Zugrundelegung der auf das
  jeweilige Arbeitsverhältnis anzuwendenden Normalarbeitszeit ohne Arbeitsausfall gebührt hätte, zu gewähren. Unter Lohn ist das
  gemäß § 3 Lohn- und Sozialdumping-Bekämpfungsgesetz – LSD-BG, BGBl. I Nr. 44/2016, zustehende Entgelt zu verstehen.“
* **§ 19 Abs 17 letzter Satz BSchEG:** „§ 12b in der Fassung des Bundesgesetzes BGBl. I Nr. 71/2021 ist auf Entsendungen und
  Überlassungen anzuwenden, die nach dem 31. März 2021 begonnen haben.“

## Geltungsbeginn

Der Abschnitt tritt mit 1. 4. 2021 in Kraft (§ 19 Abs 17); § 12b erfasst nur Entsendungen, die nach dem 31. 3. 2021 begonnen haben.
Für frühere Tage gibt `abschnittGilt` `none`; beginnt die Entsendung des Arbeitnehmers bis zum 31. 3. 2021, gibt `mindestens` `none`.

## Rechtsprechung

Abfrage `ris.py judikatur "BArbSchlwEntschG §12a"` (Justiz) und `"BArbSchlwEntschG"` (Vwgh, Vfgh), 24. 12. 2026: kein Rechtssatz zu
§§ 12a, 12b.

## Befunde

* **Ein Jahr, mit begründeter Mitteilung achtzehn Monate** (`zwoelf_monate_grenze`, `entsendung_mitteilung_grenze`): Erst wenn die Entsendung
  länger dauert, gilt der Abschnitt für Arbeitnehmer ohne gewöhnlichen Arbeitsort in Österreich.
* **Die Ablöse rechnet mit** (`abloese_zaehlt`): Wer einen Kollegen ersetzt, übernimmt dessen Entsendungsdauer.
* **60 vH sind nur die Untergrenze** (`genuegt_grenze`).

## Lesarten

* **Fristende:** Die zwölf (achtzehn) Monate enden am Tag vor dem Tag mit derselben Zahl; fehlt diese Zahl im Zielmonat, ist dieser Tag
  offen. Eine Entsendung bis dahin „überschreitet“ nicht.
* **Erste zwölf Monate einer längeren Entsendung:** Ob der Abschnitt dann schon gilt oder erst ab dem dreizehnten Monat, sagt der Text
  nicht; das Modell gibt `offen`.
* **Ersetzte Arbeitnehmer:** Die Kette wird als lückenlos angenommen; `kettenbeginn` ist der erste Tag der Entsendung des ersten
  ersetzten Arbeitnehmers. Ein Kettenbeginn nach dem eigenen Beginn ist eine unmögliche Eingabe: `none`.
* **Entsendung der Kette vor dem 1. 4. 2021:** Ob § 12b für den Ersatz gilt, dessen eigene Entsendung später begann: Das Modell
  stellt auf den eigenen Beginn ab, wie § 19 Abs 17 von Entsendungen spricht, die „begonnen haben“.

* **§ 12b bei § 12a Abs 2:** § 19 Abs 17 spricht nur von Entsendungen und Überlassungen. Im Fall des Abs 2 ohne Entsendung stellt
  `mindestens` ebenso auf den Beginn (des Arbeitsverhältnisses) nach dem 31. 3. 2021 ab.

## Nicht modelliert

* § 12a Abs 1 letzter Satz (Übermittlung der Mitteilung mit der Meldung nach § 22 BUAG) und Lücken in einer Ersetzungskette.
* Die Ermittlung des Entgelts nach § 3 LSD-BG: Eingabe. Rückerstattung nach § 8 bei Entsendung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12a, 12b BSchEG 1957 | `zwoelf_monate_grenze`, `entsendung_mitteilung_grenze`, `abloese_zaehlt`, `genuegt_grenze`

namespace AustrianLawLean.BSchEG.Entsendung

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung (und oder nicht ofBool)

/-- Ein Fall. `kettenbeginn` ist der Beginn der Entsendungsdauer (bei Ersetzung der Beginn beim ersten ersetzten Arbeitnehmer),
    `beginn` der Beginn der Entsendung dieses Arbeitnehmers, `ende` ihr tatsächlicher letzter Tag (§ 12a Abs 1: „tatsächliche
    Entsendung“). -/
structure Fall where
  /-- Gewöhnlicher Arbeitsort in Österreich. -/
  arbeitsortOesterreich : Bool
  /-- Arbeitgeber im Sinn des § 1 (Abs 1) bzw. Betrieb im Sinn des § 1 (Abs 2). -/
  betriebParagraph1 : Wertung
  /-- Arbeitgeber mit Sitz außerhalb Österreichs. -/
  sitzAusland : Bool
  /-- Entsendung oder Überlassung nach Österreich. -/
  entsandt : Bool
  /-- Mit Begründung versehene Mitteilung in deutscher oder englischer Sprache an die Kasse vorgelegt. -/
  mitteilung : Bool
  kettenbeginn : Datum
  /-- Erster Tag der Entsendung, bei § 12a Abs 2 der Beschäftigung. -/
  beginn : Datum
  /-- Letzter Tag der Entsendung, bei § 12a Abs 2 der Beschäftigung. -/
  ende : Datum

/-- Die Schwelle in Monaten (§ 12a Abs 1 Satz 1 und 2). -/
def Fall.monate (f : Fall) : Nat := if f.mitteilung then 18 else 12

/-- Wie ein Tag zur Schwelle von `n` Monaten ab `von` liegt: `nein` innerhalb, `ja` darüber, `offen` am Monatsletzten, wenn die
    Zahl des Anfangstags dort fehlt (**Lesart**). -/
def ueber (von : Datum) (n : Nat) (tag : Datum) : Wertung :=
  let stichtag := von.plusMonate n
  if tag.lt stichtag then .nein
  else if stichtag.tag ≠ von.tag && tag == stichtag then .offen
  else .ja

/-- § 12a: Gilt der Abschnitt für diesen Arbeitnehmer am Tag `tag`? `none` vor dem 1. 4. 2021. Abs 2 (gewöhnlicher Arbeitsort in
    Österreich, Arbeitgeber im Ausland) braucht keine Dauer, nur dass der Tag in der Beschäftigung liegt (`beginn` bis `ende`). Abs 1 setzt eine Entsendung voraus, die die Schwelle überschreitet; an
    Tagen innerhalb der Schwelle einer solchen Entsendung ist das Ergebnis `offen`, an Tagen vor `beginn` oder nach `ende` `nein`.
    `none` auch, wenn die Kette nach der eigenen Entsendung beginnt (Abs 1). -/
def abschnittGilt (tag : Datum) (f : Fall) : Option Wertung :=
  if tag.lt ⟨2021, 4, 1⟩ then none
  else if !f.arbeitsortOesterreich && f.beginn.lt f.kettenbeginn then none
  else some <|
    if f.arbeitsortOesterreich then
      und f.betriebParagraph1 (ofBool (f.sitzAusland && f.beginn.le tag && tag.le f.ende))
    else
      und (und f.betriebParagraph1 (ofBool (f.entsandt && f.beginn.le tag && tag.le f.ende))) <|
        match ueber f.kettenbeginn f.monate f.ende with
        | .nein => .nein
        | e => match ueber f.kettenbeginn f.monate tag with
          | .ja => e
          | _ => und .offen e

/-- Muster: ohne gewöhnlichen Arbeitsort in Österreich, ab 1. 1. 2026 bis 1. 3. 2027 entsandt. -/
def musterFall : Fall :=
  { arbeitsortOesterreich := false, betriebParagraph1 := .ja, sitzAusland := true, entsandt := true, mitteilung := false,
    kettenbeginn := ⟨2026, 1, 1⟩, beginn := ⟨2026, 1, 1⟩, ende := ⟨2027, 3, 1⟩ }

/-- Zwölf Monate: Eine Entsendung bis 31. 12. 2026 überschreitet sie nicht, eine bis 1. 1. 2027 schon. -/
theorem zwoelf_monate_grenze :
    abschnittGilt ⟨2027, 1, 1⟩ { musterFall with ende := ⟨2026, 12, 31⟩ } = some .nein ∧
    abschnittGilt ⟨2027, 1, 1⟩ { musterFall with ende := ⟨2027, 1, 1⟩ } = some .ja ∧
    abschnittGilt ⟨2026, 12, 31⟩ musterFall = some .offen ∧
    abschnittGilt ⟨2027, 1, 1⟩ musterFall = some .ja := by decide

/-- § 12a Abs 2: nur an Tagen der Beschäftigung. -/
example : abschnittGilt ⟨2026, 6, 1⟩ { musterFall with arbeitsortOesterreich := true } = some .ja ∧
    abschnittGilt ⟨2030, 1, 1⟩ { musterFall with arbeitsortOesterreich := true } = some .nein := by decide

/-- Mit Mitteilung 18 Monate: Ende am 30. 6. 2027 genügt nicht, am 1. 7. 2027 schon. -/
theorem entsendung_mitteilung_grenze :
    abschnittGilt ⟨2027, 3, 1⟩ { musterFall with mitteilung := true } = some .nein ∧
    abschnittGilt ⟨2027, 7, 1⟩ { musterFall with mitteilung := true, ende := ⟨2027, 6, 30⟩ } = some .nein ∧
    abschnittGilt ⟨2027, 7, 1⟩ { musterFall with mitteilung := true, ende := ⟨2027, 7, 1⟩ } = some .ja := by decide

/-- Beginn am 29. 2. 2024: Der 28. 2. 2025 ist offen, der 1. 3. 2025 darüber. -/
theorem schalttag_offen :
    ueber ⟨2024, 2, 29⟩ 12 ⟨2025, 2, 27⟩ = .nein ∧ ueber ⟨2024, 2, 29⟩ 12 ⟨2025, 2, 28⟩ = .offen ∧
    ueber ⟨2024, 2, 29⟩ 12 ⟨2025, 3, 1⟩ = .ja := by decide

/-- Die Ablöse zählt die Dauer des ersetzten Arbeitnehmers mit: Wer selbst erst am 1. 10. 2026 begonnen hat, ist am 1. 1. 2027
    erfasst, wenn die Kette am 1. 1. 2026 begann, ohne sie nicht. -/
theorem abloese_zaehlt :
    abschnittGilt ⟨2027, 1, 1⟩ { musterFall with beginn := ⟨2026, 10, 1⟩ } = some .ja ∧
    abschnittGilt ⟨2027, 1, 1⟩ { musterFall with beginn := ⟨2026, 10, 1⟩, kettenbeginn := ⟨2026, 10, 1⟩ } = some .nein := by decide

/-- Beginnt die Kette erst nach der eigenen Entsendung, ist die Eingabe unmöglich; am selben Tag nicht. -/
example : abschnittGilt ⟨2027, 1, 1⟩ { musterFall with ende := ⟨2027, 6, 1⟩, kettenbeginn := ⟨2027, 1, 1⟩ } = none ∧
    abschnittGilt ⟨2027, 1, 1⟩ { musterFall with kettenbeginn := ⟨2026, 1, 2⟩ } = none ∧
    abschnittGilt ⟨2027, 1, 1⟩ { musterFall with kettenbeginn := ⟨2026, 1, 1⟩ } = some .ja := by decide

/-- § 12a Abs 2 und die übrigen Voraussetzungen, und der Geltungsbeginn. -/
theorem abs2_und_voraussetzungen :
    abschnittGilt ⟨2021, 3, 31⟩ musterFall = none ∧
    abschnittGilt ⟨2021, 4, 1⟩ musterFall = some .nein ∧
    abschnittGilt ⟨2025, 12, 31⟩ musterFall = some .nein ∧
    abschnittGilt ⟨2027, 3, 2⟩ musterFall = some .nein ∧
    abschnittGilt ⟨2026, 6, 1⟩ { musterFall with arbeitsortOesterreich := true } = some .ja ∧
    abschnittGilt ⟨2026, 6, 1⟩ { musterFall with arbeitsortOesterreich := true, sitzAusland := false } = some .nein ∧
    abschnittGilt ⟨2027, 2, 1⟩ { musterFall with entsandt := false } = some .nein ∧
    abschnittGilt ⟨2027, 2, 1⟩ { musterFall with betriebParagraph1 := .offen } = some .offen ∧
    abschnittGilt ⟨2027, 2, 1⟩ { musterFall with betriebParagraph1 := .nein } = some .nein := by decide

/-! ## Höhe (§ 12b) -/

/-- § 12b: Reicht eine Entschädigung von `gezahlt` Cent, wenn ohne Ausfall nach der Normalarbeitszeit `lohn` Cent (Entgelt nach § 3
    LSD-BG) gebührt hätten? `none`, wenn die Entsendung bis zum 31. 3. 2021 begonnen hat (§ 19 Abs 17). -/
def mindestens (beginn : Datum) (lohn gezahlt : Nat) : Option Bool :=
  if beginn.le ⟨2021, 3, 31⟩ then none else some (decide (60 * lohn ≤ 100 * gezahlt))

/-- Genau 60 vH reichen, ein Cent weniger nicht; mehr ist immer in Ordnung. -/
theorem genuegt_grenze :
    mindestens ⟨2026, 1, 1⟩ 10000 6000 = some true ∧ mindestens ⟨2026, 1, 1⟩ 10000 5999 = some false ∧
    mindestens ⟨2026, 1, 1⟩ 10000 9000 = some true ∧ mindestens ⟨2021, 3, 31⟩ 10000 6000 = none ∧
    mindestens ⟨2021, 4, 1⟩ 10000 6000 = some true := by decide

/-- **Satz (Untergrenze):** Reicht ein Betrag, so reicht auch jeder höhere. -/
theorem mehr_reicht (beginn : Datum) (lohn g g' : Nat) (h : g ≤ g') (hg : mindestens beginn lohn g = some true) :
    mindestens beginn lohn g' = some true := by
  unfold mindestens at hg ⊢
  by_cases hb : beginn.le ⟨2021, 3, 31⟩ = true
  · simp [hb] at hg
  · simp [hb] at hg ⊢
    omega

example : mindestens ⟨2026, 1, 1⟩ 10000 9000 = some true := mehr_reicht _ _ 6000 9000 (by decide) (by decide)

end AustrianLawLean.BSchEG.Entsendung
