import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.MaterielleFrist
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Unhöflicher Polizist: Was bringt die Aufsichtsbeschwerde? (§ 89 SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 89 (`NOR40261134`) in Kraft ab 1. September 2025.

* **Worum es geht:** Für das Einschreiten gelten Richtlinien, etwa dass Polizisten höflich sind und auf Verlangen ihre Dienstnummer nennen (siehe `SPG.RechteBetroffener`).
* **Beschwerde:** Wer betroffen war, kann sich binnen sechs Wochen bei der Dienstaufsicht beschweren, auch über das Landesverwaltungsgericht.
* **Antwort:** Die Behörde muss mitteilen, was sie als erwiesen annimmt und ob eine Richtlinie verletzt wurde.
* **Aussprache:** Sie kann ein Gespräch mit dem Polizisten ermöglichen. Die Antwort schuldet sie trotzdem, außer soweit der Betroffene schriftlich oder zu Protokoll erklärt, dass die Sache für ihn erledigt ist.
* **Gericht:** Früher konnte man danach das Landesverwaltungsgericht entscheiden lassen. Seit 1. September 2025 steht das nicht mehr im Gesetz.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach § 89 SPG, bei den Landesverwaltungsgerichten nach Entscheidungsverlangen und Richtlinienbeschwerde.

* **VfGH G533/2023 ua** (`ECLI:AT:VFGH:2024:G533.2023`): § 89 Abs 4 ist als verfassungswidrig aufgehoben; die Aufhebung wirkt mit Ablauf des 31. August 2025 (BGBl. I Nr. 10/2024). Eine Ersatzregelung gibt es nicht.
* **LVwG Niederösterreich, LVwG-M-31/001-2025, 24. September 2025** (`ECLI:AT:LVWGNI:2025:LVwG.M.31.001.2025`): Betroffene hatten noch im August 2025 eine Entscheidung verlangt. Das Gericht wies das zurück, weil im Zeitpunkt der Entscheidung »keine zuständigkeitsbegründende Norm« mehr bestand; »Eine Neuregelung folgte seitens des Gesetzgebers nicht«.
* **LVwG Kärnten, KLVwG-1533/68/2025, 30. November 2026** (`ECLI:AT:LVWGKA:2026:KLVwG.1533.68.2025`): ebenso für eine Beschwerde vom 4. September 2025 wegen der nicht genannten Dienstnummer.
* **VwGH Ra 2021/01/0116** (`ECLI:AT:VWGH:2023:RA2021010116.L03`): Das Recht des Beschwerdeführers »besteht alleine darin, dass festgestellt wird, dass eine Richtlinie« »verletzt wurde«.
* **VwGH Ra 2022/01/0002** (Dokumentnummer `JWR_2022010002_20230329L02`): Es war »eine besondere Rechtsschutzmöglichkeit« »in einem zweistufigen Verfahren«: zuerst die Dienstaufsicht, dann das Gericht.
* **OGH 17 Os 51/14z** (Dokumentnummer `JJR_20150409_OGH0002_0170OS00051_14Z0000_002`): § 89 »gewährt kein subjektives Recht auf Einhaltung« der Richtlinien.

## Befunde

* **Nach der Antwort der Behörde endet der geregelte Weg** (`spg_richtlinie_gericht`): Stellt sie keine Verletzung fest oder antwortet sie gar nicht, sagt das Gesetz seit 1. September 2025 nicht, wie man ein Gericht damit befassen kann. Das Modell antwortet `offen`.
* **Verletzt der Polizist zugleich ein Recht, bleibt das Gericht** (`spg_richtlinie_gericht`): Eine Beschimpfung kann man nach § 88 Abs 2 beim Landesverwaltungsgericht bekämpfen (siehe `SPG.Beschwerde`).
* **Falsch beim Gericht eingebracht schadet nicht** (`spg_richtlinie_weiterleiten`): Das Landesverwaltungsgericht muss die Beschwerde an die Dienstaufsicht weitergeben.
* **Ein Gespräch ersetzt die Antwort nicht von selbst** (`spg_richtlinie_aussprache`).

## Auslegung

* **Beginn der sechs Wochen:** § 89 Abs 2 nennt ihn nicht. Das Modell rechnet ab dem Einschreiten. Wer erst später von der Verletzung erfährt und danach binnen sechs Wochen kommt, erhält `offen`.
* **Letzter Tag am Wochenende:** Ob sich die Frist verlängert, sagt § 89 nicht; das Modell antwortet `offen`.
* **Nach dem 31. August 2025:** Ob ein Gericht ohne den aufgehobenen Abs 4 noch entscheiden darf, hat nach der Suche noch kein Höchstgericht gesagt. Zwei Landesverwaltungsgerichte verneinen es. Für Fälle von vorher könnte Art 140 Abs 7 B-VG sprechen, wonach ein aufgehobenes Gesetz auf früher verwirklichte Tatbestände weiter anzuwenden ist.
* **Wer beschwert ist:** Nur wer vom Einschreiten selbst betroffen war, hat Anspruch auf die Mitteilung.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder, ab 1. September 2025. Für Entscheidungen des Gerichts bis 31. August 2025 nennt es zusätzlich den alten Abs 4; es zählt der Tag der Entscheidung, nicht der des Verlangens. Im Übrigen sind die Antworten für frühere Tage nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p89/abs3/satz3: Anmerkung des RIS zu den aufgehobenen Abs 4 und 5.
* Dienstrechtliche Folgen für den Polizisten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 89 SPG, VfGH G533/2023, LVwG NÖ LVwG-M-31/001-2025, LVwG Kärnten KLVwG-1533/68/2025, VwGH Ra 2021/01/0116, Ra 2022/01/0002, OGH 17 Os 51/14z | `spg_richtlinie_mitteilung`, `spg_richtlinie_weiterleiten`, `spg_richtlinie_aussprache`, `spg_richtlinie_gericht`

namespace AustrianLawLean.SPG.Richtlinienbeschwerde

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle
open Grundlagen.MaterielleFrist (inFristVerschiebungOffen)

/-- Eine Aufsichtsbeschwerde wegen einer Richtlinie. -/
structure Aufsichtsbeschwerde where
  einschreiten : Datum
  /-- Tag, an dem der Betroffene von der Verletzung erfahren hat. -/
  kenntnis : Datum
  /-- Eingebracht bei der Behörde oder beim Landesverwaltungsgericht. -/
  eingebracht : Datum
  /-- Er war vom Einschreiten selbst betroffen. -/
  betroffen : Wertung
  /-- Er behauptet, dass eine Richtlinie nach § 31 verletzt wurde. -/
  behauptetRichtlinie : Bool
  deriving DecidableEq, Repr

/-- Letzter Tag von sechs Wochen ab `d`. -/
def sechsWochen (d : Datum) : Datum := plusTage d 42

/-- Rechtzeitig eingebracht? Zählt nur die spätere Kenntnis, ist es `offen`. Eine Beschwerde oder Kenntnis vor dem Einschreiten kann es nicht geben: `nein`. -/
def Aufsichtsbeschwerde.rechtzeitig (a : Aufsichtsbeschwerde) : Wertung := if lt a.eingebracht a.einschreiten || lt a.kenntnis a.einschreiten then nein else match inFristVerschiebungOffen {} (sechsWochen a.einschreiten) a.eingebracht with
  | .nein => und offen (inFristVerschiebungOffen {} (sechsWochen a.kenntnis) a.eingebracht)
  | w => w

/-- § 89 Abs 2: Hat er Anspruch darauf, dass die Behörde ihm den Sachverhalt und ihre Meinung zur Verletzung mitteilt?
    * @key p89/abs2 -/
def Aufsichtsbeschwerde.anspruchAufMitteilung (a : Aufsichtsbeschwerde) : Wertung := und (ofBool a.behauptetRichtlinie) (und a.betroffen a.rechtzeitig)

/-- § 89 Abs 1: Muss das Landesverwaltungsgericht die Beschwerde (soweit es um die Richtlinie geht) an die Dienstaufsicht weiterleiten?
    * @key p89/abs1 -/
def gerichtLeitetWeiter (beimGerichtEingebracht behauptetRichtlinie : Bool) : Bool := beimGerichtEingebracht && behauptetRichtlinie

/-- § 89 Abs 3 Satz 1: Darf die Behörde statt der Dienstaufsicht ein Gespräch ermöglichen? `nurRichtlinie`: Die Beschwerde behauptet nur eine Richtlinienverletzung. Es ist freiwillig.
    * @key p89/abs3/satz1 -/
def darfAusspracheErmoeglichen (dientDemBetroffenen : Wertung) (nurRichtlinie : Bool) : Wertung := und dientDemBetroffenen (ofBool nurRichtlinie)

/-- § 89 Abs 3 Satz 2: Darf sie die Mitteilung zu einem Punkt weglassen? Nur insoweit, als der Betroffene erklärt, klaglos gestellt zu sein. `schriftlichOderNiederschriftlich`: Die Erklärung ist geschrieben oder zu Protokoll genommen. Eine Aussprache verlangt der Satz nicht.
    * @key p89/abs3/satz2 -/
def mitteilungDarfEntfallen (erklaertKlaglos schriftlichOderNiederschriftlich : Bool) : Bool := erklaertKlaglos && schriftlichOderNiederschriftlich

/-- Was die Behörde geantwortet hat. -/
inductive Antwort where
  | richtlinieVerletzt
  | nichtVerletzt
  /-- Drei Monate nach dem Einbringen gibt es noch keine Mitteilung. -/
  | dreiMonateKeine
  deriving DecidableEq, Repr

/-- § 89 Abs 4 bis 31. August 2025, § 88 Abs 2: Kann er ein Gericht entscheiden lassen? `entschiedenAm`: Tag, an dem das Gericht entscheidet. Ab 1. September 2025 ist es `offen`, auch wenn die Entscheidung vorher verlangt wurde. `binnen14Tagen`: verlangt binnen 14 Tagen nach der Mitteilung, wie es das alte Recht vorsah. `eigenesRechtVerletzt`: Das Verhalten verletzt zugleich ein eigenes Recht; dann gibt es die Beschwerde nach § 88. -/
def Antwort.gericht (a : Antwort) (entschiedenAm : Datum) (binnen14Tagen : Bool) (eigenesRechtVerletzt : Wertung) : Wertung :=
  oder eigenesRechtVerletzt (match a with
    | .richtlinieVerletzt => nein
    | .nichtVerletzt => if lt entschiedenAm ⟨2025, 9, 1⟩ then ofBool binnen14Tagen else offen
    | .dreiMonateKeine => if lt entschiedenAm ⟨2025, 9, 1⟩ then ja else offen)

/-- Sechs Wochen: Nach einem Vorfall am 5. Oktober 2026 muss die Beschwerde bis 16. November eingebracht sein. Wer zu spät kommt, aber erst später davon erfuhr, bekommt `offen`. -/
theorem spg_richtlinie_mitteilung :
    let a : Aufsichtsbeschwerde := ⟨⟨2026, 10, 5⟩, ⟨2026, 10, 5⟩, ⟨2026, 11, 16⟩, ja, true⟩
    a.anspruchAufMitteilung = ja ∧ { a with eingebracht := ⟨2026, 11, 17⟩ }.anspruchAufMitteilung = nein ∧ { a with eingebracht := ⟨2026, 11, 17⟩, kenntnis := ⟨2026, 10, 20⟩ }.anspruchAufMitteilung = offen ∧
    { a with eingebracht := ⟨2026, 12, 15⟩, kenntnis := ⟨2026, 10, 20⟩ }.anspruchAufMitteilung = nein ∧
    { a with einschreiten := ⟨2026, 10, 3⟩, kenntnis := ⟨2026, 10, 3⟩ }.anspruchAufMitteilung = offen ∧ { a with betroffen := nein }.anspruchAufMitteilung = nein ∧ { a with eingebracht := ⟨2026, 10, 4⟩ }.anspruchAufMitteilung = nein ∧ { a with eingebracht := ⟨2026, 10, 5⟩ }.anspruchAufMitteilung = ja ∧ { a with kenntnis := ⟨2026, 10, 4⟩ }.anspruchAufMitteilung = nein ∧ { a with behauptetRichtlinie := false }.anspruchAufMitteilung = nein := by
  decide +kernel

/-- Befund: Das Gericht leitet weiter, was die Richtlinie betrifft. -/
theorem spg_richtlinie_weiterleiten :
    gerichtLeitetWeiter true true = true ∧ gerichtLeitetWeiter true false = false ∧ gerichtLeitetWeiter false true = false := by
  decide

/-- Befund: Ein Gespräch ist möglich, wenn es dem Betroffenen dient. Die Mitteilung entfällt erst mit seiner Erklärung, und nur wenn sie schriftlich oder niederschriftlich ist. -/
theorem spg_richtlinie_aussprache :
    darfAusspracheErmoeglichen ja true = ja ∧ darfAusspracheErmoeglichen nein true = nein ∧ darfAusspracheErmoeglichen ja false = nein ∧
    mitteilungDarfEntfallen true true = true ∧ mitteilungDarfEntfallen true false = false ∧ mitteilungDarfEntfallen false true = false := by
  decide

/-- Befund: Bis 31. August 2025 entschied auf Verlangen das Gericht, seither ist es `offen`. Ist ein eigenes Recht verletzt, bleibt die Beschwerde nach § 88. -/
theorem spg_richtlinie_gericht :
    Antwort.nichtVerletzt.gericht ⟨2025, 8, 31⟩ true nein = ja ∧ Antwort.nichtVerletzt.gericht ⟨2025, 8, 31⟩ false nein = nein ∧ Antwort.nichtVerletzt.gericht ⟨2025, 9, 1⟩ true nein = offen ∧
    Antwort.dreiMonateKeine.gericht ⟨2025, 8, 31⟩ false nein = ja ∧ Antwort.dreiMonateKeine.gericht ⟨2025, 9, 1⟩ true nein = offen ∧ Antwort.richtlinieVerletzt.gericht ⟨2026, 9, 1⟩ true nein = nein ∧
    Antwort.nichtVerletzt.gericht ⟨2026, 9, 1⟩ true ja = ja := by
  decide

end AustrianLawLean.SPG.Richtlinienbeschwerde
