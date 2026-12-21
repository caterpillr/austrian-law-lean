import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Gemeindeordnung 1973: Einberufung, Beschlussfähigkeit und Abstimmung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Gemeindeordnung 1973, Gesetzesnummer 20000105, Fassung vom 21. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LNO…`):

* **§ 45 Abs 2** (`LNO40074404`): „Der Bürgermeister hat den Gemeinderat innerhalb von acht Tagen einzuberufen, wenn es von
  mindestens einem Drittel der Mitglieder des Gemeinderates oder von der Aufsichtsbehörde verlangt wird. Diese Sitzung ist
  spätestens innerhalb von drei Wochen ab dem Einlangen des Verlangens abzuhalten.“
* **§ 45 Abs 3** (`LNO40074404`): die Einberufung ist „spätestens am fünften Tag vor dem Tag der Gemeinderatssitzung“ mit
  nachweislicher Zustellung zu verschicken. „Fällt dieser Tag auf einen Samstag, Sonn- oder Feiertag, so verlängert sich diese
  Frist auf den vorhergehenden Werktag.“ Heilung: „Eine Verletzung der Form und Frist gilt als geheilt, wenn dieses Mitglied zur
  Sitzung erscheint oder dem Bürgermeister schriftlich oder in jeder anderen technisch möglichen Weise bekannt gibt, dass es von
  der Einberufung der Gemeinderatssitzung in Kenntnis war.“
* **§ 48 Abs 1 und 2** (`LNO40001718`): „Der Gemeinderat ist beschlußfähig, wenn mindestens zwei Drittel seiner Mitglieder zur
  Zeit der Beschlußfassung anwesend sind.“ Abs 2: „… genügt zur Beschlußfähigkeit die Anwesenheit von mehr als der Hälfte der
  Mitglieder des Gemeinderates.“
* **§ 51 Abs 1, 2 und 4** (`LNO40085223`): „Zu einem gültigen Beschluß ist, soweit gesetzlich nichts anderes bestimmt ist, die
  Zustimmung von mehr als der Hälfte der in beschlußfähiger Anzahl anwesenden Mitglieder des Gemeinderates erforderlich.“ Abs 2:
  „Eine Stimmenthaltung ist nicht zulässig.“ Abs 4: „Bei Stimmengleichheit gilt der Antrag als abgelehnt.“

## Rechtsprechung

Abfrage nicht durchgeführt: Das Modul stützt sich auf den Wortlaut.

## Befunde

* **Fünf Tage, mit einer Verschiebung am Wochenende und an Feiertagen (`vorlauf`).** Weniger als fünf Tage ist nicht
  rechtzeitig, außer das Mitglied erscheint oder gibt Kenntnis bekannt. Fünf oder mehr Tage sind nicht immer genug: fällt
  der Stichtag auf einen Samstag, Sonntag oder Feiertag, verschiebt der Text die Frist auf den Werktag davor. Diese Verschiebung
  ist nicht modelliert; deshalb ist der Vorlauf ab fünf Tagen `offen` und nicht `ja`; wie weit die Verschiebung reicht, ist eine offene Lesart.
* **Zwei Drittel zur Zeit der Beschlussfassung, in der zweiten Sitzung mehr als die Hälfte (`beschlussfaehig_zweidrittel`).**
* **Enthaltung ist unzulässig (`beschluss_gleichstand_abgelehnt`).** Wer nicht zustimmt, stimmt gegen den Antrag; ein Gleichstand
  ist abgelehnt.

## Nicht modelliert

* § 45 Abs 2 Satz 2 (Frist „drei Wochen“) und die Verschiebung nach § 45 Abs 3 Satz 2 (Samstag, Sonntag, Feiertag): die
  Kalender sind nicht gerechnet; siehe Befunde.
* § 45 Abs 3 Satz 3 bis 6 (elektronische Übermittlung, Zustellgesetz, telefonische Bekanntgabe).
* § 45 Abs 4 (Abwesenheit von der Abgabestelle) und § 47 (Befreiung von der Anwesenheitspflicht).
* § 50 (Befangenheit) und § 51 Abs 3 (Form der Abstimmung).

-/

-- Modultabelle: §§ 45 Abs 2 und 3, 48 Abs 1 und 2, 51 Abs 1, 2 und 4 NÖ GO (Niederösterreich) | `vorlauf_fuenf_tage`, `beschlussfaehig_zweidrittel`, `NOeGO.Gemeinderat.beschluss_gleichstand_abgelehnt`

namespace AustrianLawLean.NOeGO.Gemeinderat

open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.Grundlagen.Wertung

/-- § 45 Abs 3: spätestens am fünften Tag vor der Sitzung (`tage` sind Kalendertage). Ohne Erscheinen oder Kenntnisbekanntgabe
(§ 45 Abs 3 Heilung) ist der Vorlauf unter 120 Stunden `nein`; ab 120 Stunden `offen`, weil die Verschiebung bei
Samstag, Sonntag und Feiertag nicht gerechnet ist. `geheilt` ist die Tatsache, dass das Mitglied erschienen ist oder
Kenntnis bekannt gegeben hat. -/
def vorlauf (tage : Nat) (geheilt : Bool) : Wertung :=
  if geheilt then .ja else if 5 ≤ tage then .offen else .nein

/-- § 48 Abs 1: beschlussfähig, wenn mindestens zwei Drittel der Mitglieder zur Zeit der Beschlussfassung anwesend sind. -/
def beschlussfaehig (anwesend mitglieder : Nat) : Bool := mindestensZweiDrittel anwesend mitglieder

/-- § 48 Abs 2: zweite Sitzung, beschlussfähig mit mehr als der Hälfte der Mitglieder. -/
def beschlussfaehigZweiteSitzung (anwesend mitglieder : Nat) : Bool := mehrAlsHaelfteDerMitglieder anwesend mitglieder

/-- § 45 Abs 2: ein Drittel der Mitglieder verlangt die Einberufung. -/
def verlangenReicht (verlangende mitglieder : Nat) : Bool := mindestensEinTeil 3 verlangende mitglieder

/-- § 51 Abs 1, 2 und 4: mehr als die Hälfte der anwesenden Mitglieder stimmt zu. Enthaltung gibt es nicht; `ja` und
`anwesend` zählen alle Stimmen, `anwesend - ja` sind die Gegenstimmen. Bei Gleichstand ist der Antrag abgelehnt. -/
def beschluss (ja anwesend : Nat) : Ergebnis :=
  if mehrAlsHaelfte ja anwesend then .angenommen else .abgelehnt

/-! ## Einberufung -/

/-- Beispiel: fünf Tage sind die Regel, aber nur „offen“, solange die Verschiebung nicht geprüft ist;
vier Tage ohne Erscheinen sind nicht rechtzeitig. -/
example : vorlauf 5 false = .offen ∧ vorlauf 4 false = .nein := by decide

/-- Erscheinen oder Kenntnisbekanntgabe heilt die Frist. -/
example : vorlauf 0 true = .ja := by decide

/-- Grenze: vier Tage sind ohne Heilung nicht rechtzeitig, fünf Tage sind es noch nicht sicher. -/
theorem vorlauf_fuenf_tage (tage : Nat) :
    vorlauf tage false = .nein ↔ tage < 5 := by
  unfold vorlauf
  by_cases h : 5 ≤ tage
  · have hn : ¬ tage < 5 := by omega
    simp [h, hn]
  · have hl : tage < 5 := by omega
    simp [h, hl]

/-! ## Beschlussfähigkeit -/

/-- Beispiel: zehn Mitglieder, sieben anwesend, beschlussfähig; sechs nicht. -/
example : beschlussfaehig 7 10 = true ∧ beschlussfaehig 6 10 = false := by decide

/-- Zweite Sitzung: sechs von zehn reichen (mehr als die Hälfte), fünf nicht. -/
example : beschlussfaehigZweiteSitzung 6 10 = true ∧ beschlussfaehigZweiteSitzung 5 10 = false := by decide

/-- Wer in der ersten Sitzung mit zwei Dritteln beschlussfähig ist, ist in der zweiten Sitzung mit mehr als der Hälfte
beschlussfähig, sofern es Mitglieder gibt (bei null Mitgliedern hilft „mehr als die Hälfte“ nicht; der Satz verlangt
daher `0 < mitglieder`). -/
theorem beschlussfaehig_zweidrittel (a m : Nat) (hm : 0 < m) (h : beschlussfaehig a m = true) :
    beschlussfaehigZweiteSitzung a m = true := by
  unfold beschlussfaehig at h
  unfold beschlussfaehigZweiteSitzung
  simp only [mindestensZweiDrittel, mehrAlsHaelfteDerMitglieder, decide_eq_true_eq] at h ⊢
  omega

/-! ## Beschluss -/

/-- Beispiel: sechs von zehn stimmen zu, das reicht; fünf von zehn nicht. -/
example : beschluss 6 10 = .angenommen ∧ beschluss 5 10 = .abgelehnt := by decide

/-- Gleichstand ist nie angenommen (§ 51 Abs 4). -/
theorem beschluss_gleichstand_abgelehnt (n : Nat) : beschluss n (2 * n) = .abgelehnt := by
  unfold beschluss
  simp only [mehrAlsHaelfte_gleichstand_abgelehnt, Bool.false_eq_true, ite_false]

end AustrianLawLean.NOeGO.Gemeinderat
