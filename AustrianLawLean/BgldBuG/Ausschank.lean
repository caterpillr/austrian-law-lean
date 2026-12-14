/-!
# Burgenländisches Buschenschankgesetz: Ausschankzeit, Dauer, Anmeldung und Untersagung (§§ 6, 8, 9 BgldBuG)

Quelle: RIS, Landesrecht konsolidiert Burgenland, Fassung vom 14. Dezember 2026, Gesetzesnummer 10000132
(Buschenschankgesetz, Gesetz vom 20. Juni 1979, LGBl. Nr. 57/1979; zuletzt geändert durch LGBl. Nr. 6/2019).

§ 6 Abs 1: „Die Ausübung des Buschenschankes ist zwischen 6 und 24 Uhr gestattet.“
§ 6 Abs 3: „Der Buschenschank darf ohne Unterbrechung höchstens durch sechs Monate ausgeübt werden. Die gesamte
Ausschankzeit pro Kalenderjahr darf jedoch neun Monate nicht überschreiten.“
§ 8 Abs 1: „Der Buschenschenker hat die Ausübung des Buschenschankes spätestens 2 Wochen vor Beginn des
Ausschankes bei der Gemeinde des Ausschankortes anzumelden.“
§ 9 Abs 1: „… so hat die Gemeinde die Ausübung des Buschenschankes binnen einer Woche nach Einlangen der
Anmeldung zu untersagen. Erfolgt innerhalb dieser Frist keine Untersagung, so kann mit dem Buschenschank zum
angemeldeten Termin begonnen werden.“

## Rechtsprechung

Abgefragt am 14. Dezember 2026: VwGH-Suche nach „Buschenschank“ (101 Treffer). Keine Entscheidung legt
Ausschankzeit, Dauer oder Fristen des Burgenländischen Gesetzes aus. Nicht gelesen wurden die Gemeinde-
Ausnahmen nach § 6 Abs 2 (Ausstellungen, Silvester, Fasching, Fremdenverkehrssaison).

## Befunde

* **Zwei Grenzen für die Dauer.** Sechs Monate am Stück und neun im Kalenderjahr: Ein Betrieb, der
  sechs Monate am Stück offen hat, hat im Jahr höchstens drei weitere Monate (`dauer_sechs_monate`).
* **Gleiche Fristen wie in Niederösterreich, andere Zeit.** Zwei Wochen Anmeldung, eine Woche Untersagung,
  aber Ausschank ab 6 Uhr bis 24 Uhr statt ab 6 Uhr bis vor 24 Uhr (`zeit_grenzen`).

## Nicht modelliert

* Die Ausnahmen des § 6 Abs 2 (Gemeinde, Einzelfall): Ob eine Ausnahme vorliegt, ist ein Parameter, kein Befund.
* Änderungen der Ausschankzeiten nach § 8 Abs 2 (fünf Werktage vorher): nicht modelliert.
* Die Verbote des § 7 (warme Speisen, Tanz, Spiele) und der Zukauf nach § 3 Abs 2.
* Die Untersagung „jederzeit“ nach § 9 Abs 2.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BgldBuG

/-- Eine Uhrzeit als Minuten seit Mitternacht; 24 Uhr ist 1440. -/
def uhr (h m : Nat) : Nat := 60 * h + m

/-- § 6 Abs 1: Ausschank zwischen 6 und 24 Uhr, beide Grenzen eingeschlossen (Lesart wie `Grundlagen.Uhrzeit`). -/
def ausschankErlaubt (t : Nat) : Bool :=
  decide (uhr 6 0 ≤ t) && decide (t ≤ uhr 24 0)

/-- § 6 Abs 3: höchstens sechs Monate ohne Unterbrechung und höchstens neun Monate im Kalenderjahr. -/
def dauerOk (ununterbrochen gesamtImJahr : Nat) : Bool :=
  decide (ununterbrochen ≤ 6) && decide (gesamtImJahr ≤ 9)

/-- § 8 Abs 1: Anmeldung spätestens zwei Wochen (14 Tage) vor Beginn. -/
def anmeldefristTage : Nat := 14

/-- § 9 Abs 1: Untersagung binnen einer Woche (7 Tage) nach Einlangen der Anmeldung. -/
def untersagungsfristTage : Nat := 7

/-- § 8 Abs 1: rechtzeitig, wenn mindestens 14 Tage vor Beginn angemeldet. -/
def anmeldungRechtzeitig (tageVorBeginn : Nat) : Bool :=
  decide (anmeldefristTage ≤ tageVorBeginn)

/-- § 9 Abs 1, zweiter Satz: Ist die Untersagungsfrist vor dem Beginn abgelaufen, darf begonnen werden. -/
def beginnFreigegeben (tageVorBeginn : Nat) : Bool :=
  decide (untersagungsfristTage ≤ tageVorBeginn)

/-! ## Beispiele und Sätze -/

/-- § 6 Abs 1: 5:59 ist verboten, 6:00 und 24:00 erlaubt, 24:01 gibt es nicht (Minuten bis 1440). -/
theorem zeit_grenzen : ausschankErlaubt (uhr 5 59) = false ∧ ausschankErlaubt (uhr 6 0) = true ∧
    ausschankErlaubt (uhr 24 0) = true :=
  by decide

/-- § 6 Abs 3: sechs Monate am Stück und neun im Jahr sind zulässig, sieben am Stück nicht. -/
theorem dauer_grenzen : dauerOk 6 9 = true ∧ dauerOk 7 9 = false ∧ dauerOk 6 10 = false :=
  by decide

/-- § 6 Abs 3: Bei sechs Monaten am Stück bleibt für das ganze Jahr genau die Grenze von neun Monaten. -/
theorem dauer_sechs_monate (g : Nat) : dauerOk 6 g = true ↔ g ≤ 9 := by
  unfold dauerOk
  simp

/-- § 8 Abs 1: 14 Tage vor Beginn ist rechtzeitig, 13 Tage vorher nicht. -/
theorem anmeldung_grenze : anmeldungRechtzeitig 14 = true ∧ anmeldungRechtzeitig 13 = false :=
  by decide

/-- § 9 Abs 1: 7 Tage vor Beginn ist die Untersagungsfrist abgelaufen, 6 Tage vorher nicht. -/
theorem beginn_grenze : beginnFreigegeben 7 = true ∧ beginnFreigegeben 6 = false :=
  by decide

/-- Eine rechtzeitige Anmeldung schließt die Untersagungsfrist vor dem Beginn ab. -/
theorem rechtzeitig_schliesst_frist (d : Nat) (h : anmeldungRechtzeitig d = true) :
    beginnFreigegeben d = true := by
  unfold anmeldungRechtzeitig beginnFreigegeben anmeldefristTage untersagungsfristTage at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Nicht-Leerheit: Ausschank um 5:00 früh ist verboten. -/
example : ausschankErlaubt (uhr 5 0) = false := by decide

/-- Nicht-Leerheit: Acht Monate am Stück überschreiten die Grenze, drei nicht. -/
example : dauerOk 8 3 = false ∧ dauerOk 3 3 = true := by decide

end AustrianLawLean.BgldBuG
