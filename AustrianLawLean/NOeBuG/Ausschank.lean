/-!
# NÖ Buschenschankgesetz: Ausschankzeit, Dauer, Anmeldung und Untersagung (§§ 7 bis 10 NÖ BuG)

Quelle: RIS, Landesrecht konsolidiert Niederösterreich, Fassung vom 14. Dezember 2026, Gesetzesnummer
20000917 (NÖ Buschenschankgesetz, LGBl. 7045-0).

§ 7 Abs 1: „Der Buschenschank darf ohne Unterbrechung höchstens durch drei Monate ausgeübt werden.“
§ 7 Abs 2: „Zwischen den Ausschankzeiten muss, wenn der Buschenschank innerhalb der gleichen Gemeinde
ausgeübt wird, ein Zeitraum von mindestens vier Wochen liegen.“
§ 8 Abs 1: „Der Buschenschenker hat die Ausübung des Buschenschankes spätestens zwei Wochen vor Beginn
des Ausschankes bei der Gemeinde des Ausschankortes anzumelden.“
§ 9 Abs 1: „Wenn der Ausübung des Buschenschankes im Sinne der §§ 1 bis 8 Hindernisse entgegenstehen, so hat
die Gemeinde die Ausübung des Buschenschankes binnen einer Woche nach Einlangen der Anmeldung zu untersagen.
Erfolgt innerhalb dieser Frist keine Untersagung, so kann mit dem Buschenschank zum angemeldeten Termin
begonnen werden.“
§ 10 Abs 2: „Die Ausübung des Buschenschankes zwischen 24 Uhr und 6 Uhr und das Verweilen von Gästen in den
Ausschankräumlichkeiten oder auf allfälligen sonstigen Betriebsflächen während dieser Zeit ist nicht gestattet.“

## Rechtsprechung

Abgefragt am 14. Dezember 2026: VwGH-Suche nach „Buschenschank“ (101 Treffer, mehrere davon zu § 35 NÖ BO
und Baubewilligungen). Keine Entscheidung legt Ausschankzeit, Dauer oder Fristen des NÖ Gesetzes aus.

## Befunde

* **Die Gemeinde hat eine Woche, der Anmelder muss zwei Wochen vorher anmelden.** Wer rechtzeitig anmeldet,
  bei dem endet die Untersagungsfrist (nach § 32 Abs 2 AVG gerechnet) vor dem Termin (`rechtzeitig_schliesst_frist`).
* **Eine Pause von vier Wochen ist nur innerhalb derselben Gemeinde Pflicht.** Das Modell rechnet nur die Zahl (28 Tage, `pause_grenzen`); dass sie nur für zwei Ausschankzeiten in derselben
  Gemeinde gilt, steht im Wortlaut von § 7 Abs 2, das Modell hat dafür keinen Parameter.

## Nicht modelliert

* Die Verordnung der Gemeinde nach § 7 Abs 3 (Dauer, Höchstzahl gleichzeitiger Betriebe): nicht gelesen.
* Die Untersagung nach § 9 Abs 2 „jederzeit“, wenn nachträglich ein Hindernis eintritt; das Modell zeigt nur die Frist.
* Die Sperre zwischen 24 und 6 Uhr: Lesart: 6:00 selbst ist noch erlaubt, 24:00 gehört zur Sperre
  (das Modell rechnet mit Minuten seit Mitternacht, 24:00 ist 1440 und gehört nicht mehr zur Ausschankzeit).
* Zukauf (§ 3), Herkunft (§ 4), Standort (§ 5), Speisen (§ 11) und Strafen (§ 13): `NOeBuG.Betrieb`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7 bis 10 NÖ BuG | `zeit_grenzen`, `pause_grenzen`, `beginn_grenze`

namespace AustrianLawLean.NOeBuG

/-- Eine Uhrzeit als Minuten seit Mitternacht; 24 Uhr ist 1440. -/
def uhr (h m : Nat) : Nat := 60 * h + m

/-- § 10 Abs 2 (Lesart, siehe Kopf): Ausschank ist von 6:00 bis vor 24:00 erlaubt. -/
def ausschankErlaubt (t : Nat) : Bool :=
  decide (uhr 6 0 ≤ t) && decide (t < uhr 24 0)

/-- § 7 Abs 1: höchstens drei Monate ohne Unterbrechung. -/
def dauerOk (monate : Nat) : Bool := decide (monate ≤ 3)

/-- § 7 Abs 2: zwischen zwei Ausschankzeiten in derselben Gemeinde mindestens vier Wochen (28 Tage). -/
def pauseOk (tage : Nat) : Bool := decide (28 ≤ tage)

/-- § 8 Abs 1: Anmeldung spätestens zwei Wochen (14 Tage) vor Beginn. -/
def anmeldefristTage : Nat := 14

/-- § 9 Abs 1: Untersagung binnen einer Woche (7 Tage) nach Einlangen der Anmeldung. -/
def untersagungsfristTage : Nat := 7

/-- § 8 Abs 1: Die Anmeldung ist rechtzeitig, wenn sie mindestens 14 Tage vor Beginn eingeht. -/
def anmeldungRechtzeitig (tageVorBeginn : Nat) : Bool :=
  decide (anmeldefristTage ≤ tageVorBeginn)

/-- § 9 Abs 1, dritter Satz: Erfolgt innerhalb der Frist keine Untersagung, darf begonnen werden
    (die Untersagung „jederzeit“ nach § 9 Abs 2 bleibt außer Betracht). Nach § 32 Abs 2 AVG endet die Frist mit dem Ablauf des Tages, der nach seiner Benennung dem Tag des
    Einlangens entspricht (7 Tage später); abgelaufen ist sie vor dem Beginn also erst, wenn mehr als 7 Tage
    zwischen Einlangen und Beginn liegen (frühestens am Tag nach dem Fristende, wie in `VerG/Gruendung.lean`).
    Annahme: Das Fristende fällt auf einen Werktag; eine Verschiebung nach § 33 Abs 2 AVG ist nicht modelliert. -/
def untersagungsfristAbgelaufen (tageVorBeginn : Nat) : Bool :=
  decide (untersagungsfristTage < tageVorBeginn)

/-! ## Beispiele und Sätze -/

/-- § 10 Abs 2: 5:59 ist verboten, 6:00 erlaubt, 23:59 erlaubt, 24:00 nicht mehr. -/
theorem zeit_grenzen : ausschankErlaubt (uhr 5 59) = false ∧ ausschankErlaubt (uhr 6 0) = true ∧
    ausschankErlaubt (uhr 23 59) = true ∧ ausschankErlaubt (uhr 24 0) = false :=
  by decide

/-- § 7 Abs 1: drei Monate sind zulässig, vier nicht. -/
theorem dauer_grenzen : dauerOk 3 = true ∧ dauerOk 4 = false :=
  by decide

/-- § 7 Abs 2: Eine Pause von 28 Tagen genügt, 27 nicht. -/
theorem pause_grenzen : pauseOk 28 = true ∧ pauseOk 27 = false :=
  by decide

/-- § 8 Abs 1: 14 Tage vor Beginn ist rechtzeitig, 13 Tage vorher nicht. -/
theorem anmeldung_grenze : anmeldungRechtzeitig 14 = true ∧ anmeldungRechtzeitig 13 = false :=
  by decide

/-- § 9 Abs 1 mit § 32 Abs 2 AVG: Liegen 8 Tage zwischen Einlangen und Beginn, ist die Untersagungsfrist vor dem
    Beginn abgelaufen; bei 7 Tagen endet sie erst mit dem Ablauf des Tages, an dem der Ausschank beginnen soll. -/
theorem beginn_grenze : untersagungsfristAbgelaufen 8 = true ∧ untersagungsfristAbgelaufen 7 = false :=
  by decide

/-- Eine rechtzeitige Anmeldung lässt der Gemeinde immer genug Zeit zur Untersagung:
    die Untersagungsfrist endet vor dem Beginn. -/
theorem rechtzeitig_schliesst_frist (d : Nat) (h : anmeldungRechtzeitig d = true) :
    untersagungsfristAbgelaufen d = true := by
  unfold anmeldungRechtzeitig untersagungsfristAbgelaufen anmeldefristTage untersagungsfristTage at *
  simp only [decide_eq_true_eq] at *
  omega

/-- § 8 Abs 1 und § 9 Abs 1: Zum Termin beginnen darf nur, wer rechtzeitig angemeldet hat und dessen
    Untersagungsfrist abgelaufen ist (Lesart: dass die verspätete Anmeldung den Beginn hindert, sagt das Gesetz nicht
    ausdrücklich; Hindernisse und eine Untersagung sind nicht modelliert). -/
def beginnZulaessig (tageVorBeginn : Nat) : Bool :=
  anmeldungRechtzeitig tageVorBeginn && untersagungsfristAbgelaufen tageVorBeginn

/-- § 8 Abs 1 und § 9 Abs 1: 14 Tage Vorlauf genügen, 13 nicht; mit 7 Tagen Untersagungsfrist ist das der Fall. -/
theorem beginn_zulaessig_grenzen : beginnZulaessig 14 = true ∧ beginnZulaessig 13 = false :=
  by decide

/-- Nicht-Leerheit: Ein Buschenschank um 3 Uhr früh ist verboten, nicht nur „nicht geregelt“. -/
example : ausschankErlaubt (uhr 3 0) = false := by decide

/-- Nicht-Leerheit: Vier Monate am Stück sind verboten, drei erlaubt. -/
example : dauerOk 4 = false ∧ dauerOk 3 = true := by decide

end AustrianLawLean.NOeBuG
