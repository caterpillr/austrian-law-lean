import AustrianLawLean.BAO.Fristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Meldepflicht und Rückforderung der Familienbeihilfe (§§ 25 und 26 FLAG 1967)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. § 25 (`NOR40217811`), § 26 (`NOR40217812`), beide ab 1. Juli 2020;
Gesetzesnummer 10008220.

Zitate:
* **§ 25:** „Die Meldung hat innerhalb eines Monats, gerechnet vom Tag des Bekanntwerdens der zu meldenden Tatsache, beim
  Finanzamt Österreich zu erfolgen.“
* **§ 26 Abs 1:** „Wer Familienbeihilfe zu Unrecht bezogen hat, hat die entsprechenden Beträge zurückzuzahlen.“
* **§ 26 Abs 2:** „Zurückzuzahlende Beträge nach Abs. 1 können auf fällige oder fällig werdende Familienbeihilfen angerechnet
  werden.“
* **§ 26 Abs 3:** „Für die Rückzahlung eines zu Unrecht bezogenen Betrages an Familienbeihilfe haftet auch derjenige Elternteil
  des Kindes, der mit dem Rückzahlungspflichtigen in der Zeit, in der die Familienbeihilfe für das Kind zu Unrecht bezogen
  worden ist, im gemeinsamen Haushalt gelebt hat.“
* **§ 26 Abs 4:** „Die Oberbehörde ist ermächtigt, in Ausübung des Aufsichtsrechtes das zuständige Finanzamt anzuweisen, von der
  Rückforderung des unrechtmäßigen Bezuges abzusehen, wenn die Rückforderung unbillig wäre.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 25 und 26 in der geltenden Fassung ab 1. Juli 2020 (`NOR40217811`, `NOR40217812`); für Bezüge und Tatsachen davor `none`.
Frühere Fassungen nicht gelesen.

## Rechtsprechung

Abgefragt: `ris.py judikatur "FamLAG 1967 §26" --gericht Vwgh` (76 Treffer, 10 gezeigt).
**VwGH Ra 2022/16/0017, 5. 9. 2024** (`ECLI:AT:VWGH:2024:RA2022160017.L03`): Der Rückforderungstatbestand des § 26 Abs 1 stellt
nur auf die objektive Unrechtmäßigkeit des Bezuges ab; er führt auch zur Rückforderung des Kinderabsetzbetrages. Das Modell
kennt deshalb keine Eingabe zum Verschulden.

## Befunde

* **Verschuldensunabhängig:** `rueckzahlungCent` hat keine Eingabe für guten Glauben (VwGH Ra 2022/16/0017).
* **Anrechnung nie mehr als offen (`anrechnung_nie_mehr`):** Die Anrechnung mindert die fällige Beihilfe höchstens um den
  offenen Rückzahlungsbetrag.

## Nicht modelliert

* @nicht-modelliert 10008220/p25/t1/satz1: Wer was zu melden hat; gerechnet wird nur die Frist.
* Die Verjährung des Rückforderungsanspruchs (BAO §§ 207 und 209), Stundung und Raten (BAO § 212), der
  Kinderabsetzbetrag (§ 33 Abs 3 EStG 1988), die Haftung nach § 26 Abs 3 dem Verfahren nach (BAO § 224).
* Der Ermessensmaßstab der Anrechnung nach § 26 Abs 2 („können“): Die Funktion rechnet die Anrechnung, wenn sie vorgenommen
  wird.
* Folgen einer versäumten Meldung (§ 29: Verwaltungsübertretung); siehe `FLAG.Auszahlung.strafbar`.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 25, 26 FLAG 1967: Meldefrist, Rückforderung, Anrechnung, Haftung | `rueckzahlung_hoechstens_bezogen`, `anrechnung_nie_mehr`

namespace AustrianLawLean.FLAG.Rueckforderung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen (Kalender Tag tagNr)

/-- §§ 25 und 26 in dieser Fassung ab 1. Juli 2020. -/
def abFassung : Datum := ⟨2020, 7, 1⟩

/-- § 25 Satz 2: Die Meldefrist: ein Monat ab dem Tag des Bekanntwerdens, nach § 108 Abs 2 und 3 BAO (**Lesart**: die
    Beihilfenverfahren laufen nach der BAO).

    @key 10008220/p25/t1/satz2 -/
def meldefristEnde (k : Kalender) (stichtag : Datum) : Option Tag :=
  if Datum.lt stichtag abFassung then none
  else some (BAO.Fristen.fristEnde k (.monate 1) stichtag)

/-- § 26 Abs 1: Zurückzuzahlen ist, was ohne Anspruch bezogen wurde (Cent). `stichtag` ist der Monat des Bezugs.

    @key 10008220/p26/abs1 -/
def rueckzahlungCent (stichtag : Datum) (bezogen zustehend : Nat) : Option Nat :=
  if Datum.lt stichtag abFassung then none else some (bezogen - zustehend)

/-- § 26 Abs 2: Anrechnung auf eine fällige Familienbeihilfe: auszuzahlen und weiter offen.

    @key 10008220/p26/abs2 -/
def anrechnung (offen faellig : Nat) : Nat × Nat := (faellig - offen, offen - faellig)

/-- § 26 Abs 3: Der andere Elternteil haftet, wenn er ein Elternteil des Kindes ist und in der Zeit des unrechtmäßigen Bezugs
    mit dem Rückzahlungspflichtigen im gemeinsamen Haushalt gelebt hat.

    @key 10008220/p26/abs3 -/
def anderElternteilHaftet (istElternteil haushaltWaehrendBezug : Bool) : Bool := istElternteil && haushaltWaehrendBezug

/-- § 26 Abs 4: Das Absehen setzt Unbilligkeit voraus und steht im Ermessen der Oberbehörde. Bei Unbilligkeit bleibt offen,
    ob abgesehen wird; ohne Unbilligkeit nein.

    @key 10008220/p26/abs4 -/
def absehen (unbillig : Wertung) : Wertung :=
  match unbillig with
  | .nein => .nein
  | _ => .offen

/-- Die Rückzahlung ist nie höher als das Bezogene. -/
theorem rueckzahlung_hoechstens_bezogen (s : Datum) (bezogen zustehend r : Nat)
    (h : rueckzahlungCent s bezogen zustehend = some r) : r ≤ bezogen := by
  unfold rueckzahlungCent at h
  split at h
  · simp at h
  · simp at h; omega

/-- Die Anrechnung nimmt höchstens den offenen Betrag, und die Summe aus Gemindertem und Restschuld ist der offene Betrag. -/
theorem anrechnung_nie_mehr (offen faellig : Nat) :
    faellig - (anrechnung offen faellig).1 + (anrechnung offen faellig).2 = offen := by
  simp [anrechnung]
  omega

example : rueckzahlungCent ⟨2026, 1, 1⟩ 240480 0 = some 240480 ∧ rueckzahlungCent ⟨2026, 1, 1⟩ 100 250 = some 0 ∧
    rueckzahlungCent ⟨2020, 6, 1⟩ 100 0 = none ∧ rueckzahlungCent ⟨2020, 7, 1⟩ 100 0 = some 100 := by decide
example : (140480 : Nat) ≤ 240480 := rueckzahlung_hoechstens_bezogen ⟨2026, 1, 1⟩ 240480 100000 140480 (by decide)
example : anrechnung 30000 20040 = (0, 9960) ∧ anrechnung 10000 20040 = (10040, 0) := by decide
example : 20040 - (anrechnung 30000 20040).1 + (anrechnung 30000 20040).2 = 30000 := anrechnung_nie_mehr _ _
example : anderElternteilHaftet true true = true ∧ anderElternteilHaftet true false = false ∧
    anderElternteilHaftet false true = false := by decide
example : absehen .ja = .offen ∧ absehen .offen = .offen ∧ absehen .nein = .nein := by decide
/-- Bekannt am Mittwoch, 4. November 2026: ein Monat endet am Freitag, 4. Dezember 2026. -/
example : meldefristEnde AVG.Fristen.kalender2026 ⟨2026, 11, 4⟩ = some (tagNr 2026 12 4) := by decide +kernel
/-- Ende am Feiertag 8. Dezember 2026 (Dienstag): verschoben auf den 9. -/
example : meldefristEnde AVG.Fristen.kalender2026 ⟨2026, 11, 8⟩ = some (tagNr 2026 12 9) := by decide +kernel
example : meldefristEnde AVG.Fristen.kalender2026 ⟨2020, 6, 30⟩ = none := by decide

end AustrianLawLean.FLAG.Rueckforderung
