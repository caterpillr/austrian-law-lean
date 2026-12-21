import AustrianLawLean.GemeindeOrdnung.Beschluss

/-!
# Tiroler Gemeindeordnung 2001: Einberufung, Beschlussfähigkeit und Abstimmung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gemeindeordnung 2001, Tiroler, Gesetzesnummer 20000101, Fassung vom 21. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LTI…`):

* **§ 34 Abs 1** (`LTI40033543`): „Er hat den Gemeinderat innerhalb einer Woche zu einer Sitzung einzuberufen, wenn dies
  wenigstens ein Drittel der Mitglieder unter Angabe der Tagesordnung verlangt. Der Beginn einer solchen Sitzung ist auf einen
  Tag innerhalb von zwei Wochen nach dem Einlangen des Verlangens beim Gemeindeamt festzulegen.“
* **§ 34 Abs 2** (`LTI40033543`): „Die Einladung ist rechtzeitig, wenn sie spätestens fünf Werktage vor dem Beginn der Sitzung
  beim Mitglied des Gemeinderates eingelangt ist.“
* **§ 44** (`LTI40017009`): „Der Gemeinderat ist beschlussfähig, wenn mehr als die Hälfte seiner Mitglieder anwesend ist.“
* **§ 45 Abs 2** (`LTI40017010`): „Zu einem gültigen Beschluss des Gemeinderates ist, soweit gesetzlich nichts anderes bestimmt
  ist, die Mehrheit der Stimmen der anwesenden Mitglieder des Gemeinderates erforderlich. Stimmenthaltung gilt als Ablehnung.
  Bei Stimmengleichheit gilt ein Antrag als abgelehnt.“

## Rechtsprechung

Abfrage nicht durchgeführt: Das Modul stützt sich auf den Wortlaut.

## Befunde

* **Fünf Werktage, nicht Kalendertage (`rechtzeitig_fuenf_werktage`).** Die Einladung muss fünf Werktage vor der Sitzung
  eingelangt sein. Das Modell nimmt die Zahl der Werktage als Eingabe; wie man Werktage zählt, sagt die Gemeindeordnung nicht.
* **Mehr als die Hälfte reicht zur Beschlussfähigkeit (`beschlussfaehig_mehr_als_haelfte`).** Anders als in Kärnten, der
  Steiermark, dem Burgenland und Niederösterreich verlangt Tirol nicht zwei Drittel.
* **Stimmengleichheit ist abgelehnt (`beschluss_gleichstand_abgelehnt`).** Enthaltung zählt als Nein.

## Nicht modelliert

* § 34 Abs 1 erster Satz (vierteljährliche Mindestsitzung), § 34 Abs 2 Satz 3 und 4 (Form der Zustellung, Telegrafie und
  automationsunterstützte Übermittlung) und § 34 Abs 3 (Befangenheit und Verhinderung).
* Die Zählung der Werktage: die Gemeindeordnung definiert „Werktag“ nicht; ob Samstage oder Feiertage zählen, ist offen.
  Das Modell nimmt die Zahl als Eingabe und entscheidet die Zählweise nicht.
* § 35 Abs 2 (Aufnahme von Verhandlungsgegenständen, die nicht auf der Tagesordnung stehen) und § 35 Abs 3 (Dringlichkeit mit
  zwei Dritteln): nicht modelliert.
* § 45 Abs 3 bis 5 (Gegenprobe, namentliche und geheime Abstimmung).

-/

-- Modultabelle: §§ 34 Abs 1 und 2, 44, 45 Abs 2 TirGO (Tirol) | `rechtzeitig_fuenf_werktage`, `beschlussfaehig_mehr_als_haelfte`, `TirGO.Gemeinderat.beschluss_gleichstand_abgelehnt`

namespace AustrianLawLean.TirGO.Gemeinderat

open AustrianLawLean.GemeindeOrdnung.Beschluss

/-- § 34 Abs 2: die Einladung ist rechtzeitig, wenn sie spätestens fünf Werktage vor der Sitzung eingelangt ist.
Die Zahl der Werktage ist eine Eingabe; die Zählweise ist offen (Dateikopf). -/
def rechtzeitigFestgestellt (werktage : Nat) : Bool := 5 ≤ werktage

/-- § 44: beschlussfähig, wenn mehr als die Hälfte der Mitglieder anwesend ist. -/
def beschlussfaehig (anwesend mitglieder : Nat) : Bool := mehrAlsHaelfteDerMitglieder anwesend mitglieder

/-- § 34 Abs 1 Satz 2: ein Drittel der Mitglieder verlangt die Einberufung. -/
def verlangenReicht (verlangende mitglieder : Nat) : Bool := mindestensEinTeil 3 verlangende mitglieder

/-- § 45 Abs 2: die Mehrheit der Stimmen der anwesenden Mitglieder; Enthaltung gilt als Nein; bei Gleichstand ist der
Antrag abgelehnt. -/
def beschluss (ja anwesend : Nat) : Ergebnis :=
  if mehrAlsHaelfte ja anwesend then .angenommen else .abgelehnt

/-! ## Einberufung -/

/-- Beispiel: fünf Werktage reichen; vier nicht. -/
example : rechtzeitigFestgestellt 5 = true ∧ rechtzeitigFestgestellt 4 = false := by decide

/-- Grenze: der fünfte Werktag ist noch rechtzeitig, der vierte nicht mehr. -/
theorem rechtzeitig_fuenf_werktage : rechtzeitigFestgestellt 5 = true ∧ rechtzeitigFestgestellt 4 = false := by
  decide

/-! ## Beschlussfähigkeit -/

/-- Beispiel: zehn Mitglieder, sechs Anwesende sind beschlussfähig (mehr als die Hälfte); fünf nicht. -/
example : beschlussfaehig 6 10 = true ∧ beschlussfaehig 5 10 = false := by decide

/-- Mehr als die Hälfte heißt bei geradem Mitgliederstand: die Hälfte allein reicht nicht. -/
theorem beschlussfaehig_mehr_als_haelfte (n : Nat) : beschlussfaehig n (2 * n) = false := by
  unfold beschlussfaehig mehrAlsHaelfteDerMitglieder
  simp only [decide_eq_false_iff_not]
  omega

/-! ## Beschluss -/

/-- Beispiel: sechs von zehn Anwesenden stimmen zu, das reicht; fünf von zehn nicht. -/
example : beschluss 6 10 = .angenommen ∧ beschluss 5 10 = .abgelehnt := by decide

/-- Gleichstand ist nie angenommen (§ 45 Abs 2 Satz 3). -/
theorem beschluss_gleichstand_abgelehnt (n : Nat) : beschluss n (2 * n) = .abgelehnt := by
  unfold beschluss
  simp only [mehrAlsHaelfte_gleichstand_abgelehnt, Bool.false_eq_true, ite_false]

end AustrianLawLean.TirGO.Gemeinderat
