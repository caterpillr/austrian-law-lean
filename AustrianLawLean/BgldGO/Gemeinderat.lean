import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenländische Gemeindeordnung 2003: Einberufung, Beschlussfähigkeit und Abstimmung des Gemeinderates

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Burgenländische Gemeindeordnung 2003, Gesetzesnummer 20000221, Fassung vom 21. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LBG…`):

* **§ 36 Abs 2** (`LBG40028814`): „Die Einberufung des Gemeinderats und die Abhaltung dieser Sitzung hat innerhalb von 16 Tagen
  ab Einlangen des Verlangens zu erfolgen, wobei die Bestimmungen des Abs. 3 einzuhalten sind.“ Verlangen: „wenigstens von einem
  Viertel der Gemeinderatsmitglieder oder von der Aufsichtsbehörde“.
* **§ 36 Abs 3** (`LBG40028814`): die Einberufung hat so zu ergehen, „dass sie spätestens am achten Tag vor der Sitzung jedem
  Mitglied (Ersatzmitglied nach § 15a) zukommt“.
* **§ 41 Abs 1** (`LBG40004145`): „Der Gemeinderat ist beschlussfähig, wenn sämtliche Mitglieder ordnungsgemäß zur Sitzung
  eingeladen wurden und mindestens zwei Drittel bei der Beschlussfassung anwesend sind. Ladungsmängel gelten bei rechtzeitigem
  Erscheinen als behoben.“ Abs 2: „Der Gemeinderat ist in diesem Falle beschlussfähig, wenn mindestens die Hälfte der
  Mitglieder anwesend ist.“
* **§ 42 Abs 1** (`LBG40028815`): „Zu einem gültigen Beschluss ist, soweit dieses Verfassungsgesetz nicht anderes bestimmt, die
  einfache Mehrheit der in beschlussfähiger Anzahl anwesenden Stimmberechtigten erforderlich. Stimmenthaltung gilt als
  Ablehnung.“ Weiter: „Bei Stimmengleichheit gilt der Antrag als abgelehnt. Entsteht bei Entscheidungen, die die Erlassung
  von Bescheiden zum Gegenstand haben, Stimmengleichheit, so gilt als beschlossen, wofür der Vorsitzende gestimmt hat.“

## Rechtsprechung

Abfrage nicht durchgeführt: Das Modul stützt sich auf den Wortlaut.

## Befunde

* **Acht Tage, nicht sieben (`vorlauf_acht_tage`).** Die Einladung muss am achten Tag vor der Sitzung zugekommen sein. Eine
  Woche Vorlauf reicht im Burgenland nicht.
* **Ein Ladungsmangel wird durch rechtzeitiges Erscheinen behoben (`vorlauf_erschienen_heilt`).** Ob das Erscheinen als
  rechtzeitig gilt, ist eine Tatfrage; das Modell nimmt sie als Eingabe.
* **Gleichstand bei Bescheiden entscheidet der Vorsitz (`beschluss_gleichstand_bescheid`).** Ob ein Gegenstand eine
  Bescheid-Angelegenheit ist, ist eine Rechtsfrage: das Modell führt sie als Wertung, und ohne Entscheidung bleibt das
  Ergebnis `offen`.
* **Gleichstand ohne Bescheid ist abgelehnt.**

## Nicht modelliert

* § 36 Abs 1, Abs 3a (elektronische Einberufung), Abs 4 (Hinterlegung bei nicht möglicher Zustellung) und die Zustellung an
  Haushaltsangehörige (Abs 3 Satz 3). Die Heilung bei Abwesenheit ist nicht modelliert.
* Die Frist „16 Tage“ wird nicht als Fristende gerechnet (Kalendertage oder Werktage, § 32 AVG ist nicht geprüft).
* § 41 Abs 1 Satz 3 (unbesetzte Mandate ohne Ersatzmitglied) ist eine Eingabe: die Zahl der Mitglieder ist die der besetzten
  Mandate, das Modell rechnet sie nicht selbst aus.
* § 42 Abs 3 und 4 (Stimmzettel, Vertretung nach § 30, Stimmrecht der Mitglieder nach § 17a).

-/

-- Modultabelle: §§ 36 Abs 2 und 3, 41 Abs 1 und 2, 42 Abs 1 BgldGO (Burgenland) | `vorlauf_acht_tage`, `vorlauf_erschienen_heilt`, `beschluss_gleichstand_bescheid`, `beschluss_gleichstand_ohne_bescheid`

namespace AustrianLawLean.BgldGO.Gemeinderat

open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.Grundlagen.Wertung

/-- § 36 Abs 3: die Einberufung kommt spätestens am achten Tag vor der Sitzung zu. `tage` ist die Zahl der Kalendertage
zwischen Zustellung und Sitzungstag (Kalendertage, nicht Stunden: der Text nennt Tage). Ein Mangel
gilt bei rechtzeitigem Erscheinen als behoben (§ 41 Abs 1 Satz 2); das Erscheinen ist eine Eingabe. -/
def vorlauf (tage : Nat) (erschienenRechtzeitig : Bool) : Wertung :=
  if 8 ≤ tage then .ja else if erschienenRechtzeitig then .ja else .nein

/-- § 41 Abs 1: beschlussfähig, wenn alle ordnungsgemäß eingeladen sind und mindestens zwei Drittel anwesend sind. -/
def beschlussfaehig (anwesend mitglieder : Nat) (alleEingeladen : Bool) : Bool :=
  alleEingeladen && mindestensZweiDrittel anwesend mitglieder

/-- § 41 Abs 2: neue Sitzung nach einem Verlangen, beschlussfähig mit mindestens der Hälfte. -/
def beschlussfaehigZweiteSitzung (anwesend mitglieder : Nat) : Bool := mindestensHaelfte anwesend mitglieder

/-- § 36 Abs 2: ein Viertel der Mitglieder verlangt die Einberufung. -/
def verlangenReicht (verlangende mitglieder : Nat) : Bool := mindestensEinTeil 4 verlangende mitglieder

/-- § 42 Abs 1: einfache Mehrheit der anwesenden Stimmberechtigten. Enthaltung gilt als Nein. Bei Gleichstand ist der Antrag
abgelehnt, außer bei Bescheiden: dort gilt als beschlossen, wofür der Vorsitz gestimmt hat (`vorsitzJa`). Ob die Sache
eine Bescheid-Angelegenheit ist, ist die Wertung `bescheid`; bei `offen` bleibt auch das Ergebnis offen. -/
def beschluss (ja anwesend : Nat) (bescheid : Wertung) (vorsitzJa : Bool) : Ergebnis :=
  if mehrAlsHaelfte ja anwesend then .angenommen
  else if 2 * ja < anwesend then .abgelehnt
  else match bescheid with
    | .ja => if vorsitzJa then .angenommen else .abgelehnt
    | .nein => .abgelehnt
    | .offen => if vorsitzJa then .offen else .abgelehnt

/-! ## Einberufung -/

/-- Beispiel: acht Tage reichen; sieben Tage ohne Erscheinen nicht. -/
example : vorlauf 8 false = .ja ∧ vorlauf 7 false = .nein := by decide

/-- Grenze: sieben Tage reichen nicht, acht reichen. -/
theorem vorlauf_acht_tage : vorlauf 8 false = .ja ∧ vorlauf 7 false = .nein := by decide

/-- Erscheinen heilt den Mangel: wer rechtzeitig erscheint, für den ist die Einberufung ausreichend. -/
theorem vorlauf_erschienen_heilt (tage : Nat) : vorlauf tage true = .ja := by
  unfold vorlauf
  split <;> simp

/-! ## Beschlussfähigkeit -/

/-- Beispiel: zehn Mitglieder, sieben anwesend und alle eingeladen: beschlussfähig; sechs nicht. -/
example : beschlussfaehig 7 10 true = true ∧ beschlussfaehig 6 10 true = false := by decide

/-- Fehlt eine ordnungsgemäße Einladung, ist der Gemeinderat nicht beschlussfähig, auch mit allen Anwesenden. -/
example : beschlussfaehig 10 10 false = false := by decide

/-- Zweite Sitzung: die Hälfte reicht, bei zehn also fünf. -/
example : beschlussfaehigZweiteSitzung 5 10 = true ∧ beschlussfaehigZweiteSitzung 4 10 = false := by decide

/-! ## Beschluss -/

/-- Beispiel: sechs von zehn Anwesenden stimmen zu: angenommen, auch ohne Bescheid. -/
example : beschluss 6 10 .nein false = .angenommen := by decide

/-- Gleichstand ohne Bescheid ist abgelehnt, egal, wie der Vorsitz gestimmt hat. -/
theorem beschluss_gleichstand_ohne_bescheid (n : Nat) (v : Bool) :
    beschluss (n) (2 * n) .nein v = .abgelehnt := by
  unfold beschluss
  simp only [mehrAlsHaelfte_gleichstand_abgelehnt, Bool.false_eq_true, ite_false]
  have : ¬ (2 * n < 2 * n) := by omega
  simp [this]

/-- Gleichstand bei einem Bescheid entscheidet der Vorsitz: fünf von zehn, Vorsitz dafür, ist angenommen; ohne ihn abgelehnt. -/
theorem beschluss_gleichstand_bescheid :
    beschluss 5 10 .ja true = .angenommen ∧ beschluss 5 10 .ja false = .abgelehnt := by decide

/-- Ist die Bescheid-Frage offen, bleibt auch ein Gleichstand offen. -/
example : beschluss 5 10 .offen true = .offen := by decide

end AustrianLawLean.BgldGO.Gemeinderat
