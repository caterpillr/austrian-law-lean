import AustrianLawLean.NOeBuG.Ausschank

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

* **Zwei Grenzen für die Dauer.** Sechs Monate am Stück und insgesamt neun im Kalenderjahr: Wer sechs
  Monate am Stück offen hat, darf im Jahr höchstens drei weitere Monate dazu nehmen (`dauer_sechs_monate`,
  `dauer_drei_weitere`).
* **Gleiche Fristen und gleicher Zeitrahmen wie in Niederösterreich.** Zwei Wochen Anmeldung und eine Woche
  Untersagung sind wie in Niederösterreich (`fristen_wie_noe`); beide Gesetze sagen 6 bis 24 Uhr. Der Unterschied
  im Modell bei 24:00 (`zeit_unterschied_noe`) kommt nur von der Lesart der Endpunkte (hier eingeschlossen, in
  Niederösterreich ausgeschlossen), nicht vom Gesetzestext.

## Nicht modelliert

* Die Ausnahmen des § 6 Abs 2 (Gemeinde, Einzelfall) gelten nach dem Wortlaut nur für die Ausschankzeit des
  Abs 1, nicht für die Höchstdauer des Abs 3; sie sind nicht modelliert.
* Änderungsanzeige (§ 8 Abs 3), Verbote des § 7, Zukauf (§ 3 Abs 2), Herkunft und Strafen: `BgldBuG.Betrieb`.
* Die Untersagung „jederzeit“ nach § 9 Abs 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 8, 9 Bgld BuG | `dauer_grenzen`, `dauer_sechs_monate`, `rechtzeitig_schliesst_frist`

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

/-- § 9 Abs 1, dritter Satz: Erfolgt innerhalb der Untersagungsfrist keine Untersagung, darf begonnen werden.
    Nach § 32 Abs 2 AVG endet die Frist mit dem Ablauf des Tages, der nach seiner Benennung dem Tag des
    Einlangens entspricht (7 Tage später); abgelaufen ist sie vor dem Beginn also erst, wenn mehr als 7 Tage
    zwischen Einlangen und Beginn liegen (frühestens am Tag nach dem Fristende, wie in `VerG/Gruendung.lean`).
    Annahme: Das Fristende fällt auf einen Werktag; eine Verschiebung nach § 33 Abs 2 AVG ist nicht modelliert. -/
def untersagungsfristAbgelaufen (tageVorBeginn : Nat) : Bool :=
  decide (untersagungsfristTage < tageVorBeginn)

/-! ## Beispiele und Sätze -/

/-- § 6 Abs 1: 5:59 ist verboten, 6:00 und 24:00 erlaubt, 24:01 nicht mehr. -/
theorem zeit_grenzen : ausschankErlaubt (uhr 5 59) = false ∧ ausschankErlaubt (uhr 6 0) = true ∧
    ausschankErlaubt (uhr 24 0) = true ∧ ausschankErlaubt (uhr 24 1) = false :=
  by decide

/-- § 6 Abs 3: sechs Monate am Stück und neun im Jahr sind zulässig, sieben am Stück nicht. -/
theorem dauer_grenzen : dauerOk 6 9 = true ∧ dauerOk 7 9 = false ∧ dauerOk 6 10 = false :=
  by decide

/-- § 6 Abs 3: Bei sechs Monaten am Stück ist die Gesamtzahl im Jahr genau dann zulässig, wenn sie neun nicht übersteigt. -/
theorem dauer_sechs_monate (g : Nat) : dauerOk 6 g = true ↔ g ≤ 9 := by
  unfold dauerOk
  simp

/-- § 6 Abs 3: Nach sechs Monaten am Stück bleiben höchstens drei weitere Monate im Jahr, also genau w ≤ 3. -/
theorem dauer_drei_weitere (w : Nat) : dauerOk 6 (6 + w) = true ↔ w ≤ 3 := by
  unfold dauerOk
  simp
  omega

/-- Gleiche Anmeldefrist und Untersagungsfrist wie in Niederösterreich (ausgewiesen: gleiche Zahlen). -/
theorem fristen_wie_noe : anmeldefristTage = NOeBuG.anmeldefristTage ∧
    untersagungsfristTage = NOeBuG.untersagungsfristTage :=
  ⟨rfl, rfl⟩

/-- Nur Lesart der Endpunkte, kein Unterschied der Gesetze: Das Modell lässt im Burgenland um 24:00 noch Ausschank zu,
    in Niederösterreich nicht mehr (beide Gesetze sagen 6 bis 24 Uhr; siehe beide Dateiköpfe). -/
theorem zeit_unterschied_noe : ausschankErlaubt (uhr 24 0) = true ∧
    NOeBuG.ausschankErlaubt (uhr 24 0) = false :=
  by decide

/-- § 8 Abs 1: 14 Tage vor Beginn ist rechtzeitig, 13 Tage vorher nicht. -/
theorem anmeldung_grenze : anmeldungRechtzeitig 14 = true ∧ anmeldungRechtzeitig 13 = false :=
  by decide

/-- § 9 Abs 1 mit § 32 Abs 2 AVG: Liegen 8 Tage zwischen Einlangen und Beginn, ist die Untersagungsfrist vor dem
    Beginn abgelaufen; bei 7 Tagen endet sie erst mit dem Ablauf des Tages, an dem der Ausschank beginnen soll. -/
theorem beginn_grenze : untersagungsfristAbgelaufen 8 = true ∧ untersagungsfristAbgelaufen 7 = false :=
  by decide

/-- Eine rechtzeitige Anmeldung schließt die Untersagungsfrist vor dem Beginn ab. -/
theorem rechtzeitig_schliesst_frist (d : Nat) (h : anmeldungRechtzeitig d = true) :
    untersagungsfristAbgelaufen d = true := by
  unfold anmeldungRechtzeitig untersagungsfristAbgelaufen anmeldefristTage untersagungsfristTage at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Nicht-Leerheit: Ausschank um 5:00 früh ist verboten. -/
example : ausschankErlaubt (uhr 5 0) = false := by decide

/-- Nicht-Leerheit: Acht Monate am Stück überschreiten die Grenze, drei nicht. -/
example : dauerOk 8 3 = false ∧ dauerOk 3 3 = true := by decide

end AustrianLawLean.BgldBuG
