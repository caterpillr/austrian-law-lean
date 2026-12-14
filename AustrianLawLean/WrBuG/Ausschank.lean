/-!
# Wiener Buschenschankgesetz: Ausschankzeit, Anmeldung und Untersagung (§§ 7, 11 WrBuG)

Quelle: RIS, Landesrecht konsolidiert Wien, Fassung vom 14. Dezember 2026, Gesetzesnummer 20000297
(Wiener Buschenschankgesetz, StF LGBl. Nr. 4/1976, zuletzt geändert LGBl. Nr. 13/2023). Die Verordnung
„Ausschankzeit in Buschenschankbetrieben; Festsetzung“ (Gesetzesnummer 20000298, Fassung vom 14. Dezember
2026) setzt nach § 7 Abs 1 die Ausschankzeit fest. Dokumentnummern der einzelnen Paragraphen stehen auf
den RIS-Seiten „Gesamte Rechtsvorschrift“ nicht; geprüft wurde der Wortlaut der ganzen Gesetze.

§ 7 Abs 1: „Die Ausübung des Buschenschankes darf nur während der täglichen Ausschankzeit erfolgen.“

VO § 1 Abs 1: „In Buschenschankbetrieben beginnt die tägliche Ausschankzeit um 8 Uhr und endet um 24 Uhr.“
VO § 1 Abs 2: „Am 24. Dezember endet die tägliche Ausschankzeit bereits um 14 Uhr.“
VO § 1 Abs 3: „Am 1. Jänner darf der Buschenschank ohne zeitliche Beschränkung ausgeübt werden.“

§ 11 Abs 1: „Buschenschenker haben die Ausübung des Buschenschankes spätestens drei Wochen vor Beginn
des Ausschankes beim Magistrat anzumelden.“
§ 11 Abs 3: „Stehen der Ausübung des Buschenschankes Hindernisse nach den §§ 2, 3, 4 Abs. 1 bis 3 und 4
sowie 5 Abs. 1 und 2 entgegen, hat der Magistrat die Ausübung des Buschenschankes binnen zwei Wochen nach
Einlangen der Anmeldung zu untersagen. Erfolgt innerhalb dieser Frist keine Untersagung, kann mit dem
Buschenschank zum angemeldeten Termin begonnen werden.“

## Rechtsprechung

Abgefragt am 14. Dezember 2026: VwGH und OGH, Suche nach „Buschenschank“ (101 bzw. 35 Treffer). Keine
Entscheidung, die Ausschankzeit, Anmeldefrist oder Untersagungsfrist des Wiener Gesetzes auslegt.
Der OGH-Rechtssatz RS0057537 (Heurigenschank und Buschenschank unterliegen nicht dem nachehelichen
Aufteilungsverfahren) betrifft das Familienrecht und ist hier nicht modelliert.

## Befunde

* **Die Anmeldefrist ist länger als die Untersagungsfrist.** Wer drei Wochen vorher anmeldet, hat die
  zwei Wochen der Behörde schon hinter sich, wenn der Termin näher rückt
  (`rechtzeitig_schliesst_frist`).
* **Der 24. Dezember ist kürzer als ein gewöhnlicher Tag, der 1. Jänner hat keine Grenze.** Das beweisen
  `ausschank_24_dezember_echt_kuerzer` und `neujahr_immer`. Die Verordnung setzt die Zeiten, das Gesetz
  gibt nur die Ermächtigung.

## Nicht modelliert

* Ausschank außerhalb des Betriebsstandortes nach § 4 Abs 3a und 3b (Feste; Anmeldung drei Wochen vorher;
  Untersagung binnen zwei Wochen) und nach § 4 Abs 3e (vier Tage je Kalenderwoche, 1 000 m², 8 bis 23 Uhr): nicht modelliert.
* Erlöschen des Rechts nach § 5 Abs 2 (Zukauf, zwei Jahre) und die Pflichten nach §§ 6, 8, 9, 10.
* Nachbarschaftsschutz nach § 7 Abs 4 bis 4d: Ob eine Belästigung zumutbar ist, ist Wertung und fehlt im Modell.
* Die Lesart der Grenzen: beide Zeitgrenzen gelten als eingeschlossen (wie in `Grundlagen.Uhrzeit`), das Gesetz
  sagt dazu nichts. Der Tag 24:00 ist als Minute 1440 dargestellt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WrBuG

/-- Eine Uhrzeit als Minuten seit Mitternacht; 24 Uhr ist 1440. -/
def uhr (h m : Nat) : Nat := 60 * h + m

/-- Liegt `t` im Zeitraum von `von` bis `bis` (beide Grenzen eingeschlossen)? -/
def imZeitraum (von bis t : Nat) : Bool := decide (von ≤ t) && decide (t ≤ bis)

/-- § 7 Abs 1 mit VO § 1: Am 1. Jänner keine Grenze; am 24. Dezember 8 bis 14 Uhr;
    sonst 8 bis 24 Uhr. Das Datum ist Monat und Tag. -/
def ausschankErlaubt (monat tag t : Nat) : Bool :=
  if (monat == 1) && (tag == 1) then true
  else if (monat == 12) && (tag == 24) then imZeitraum (uhr 8 0) (uhr 14 0) t
  else imZeitraum (uhr 8 0) (uhr 24 0) t

/-- § 11 Abs 1: Anmeldung spätestens drei Wochen (21 Tage) vor Beginn. -/
def anmeldefristTage : Nat := 21

/-- § 11 Abs 3: Die Untersagung muss binnen zwei Wochen (14 Tage) nach Einlangen der Anmeldung erfolgen. -/
def untersagungsfristTage : Nat := 14

/-- § 11 Abs 1: Die Anmeldung ist rechtzeitig, wenn sie mindestens 21 Tage vor Beginn eingeht.
    `tageVorBeginn` ist die Zahl der Tage zwischen Anmeldung und Beginn. -/
def anmeldungRechtzeitig (tageVorBeginn : Nat) : Bool :=
  decide (anmeldefristTage ≤ tageVorBeginn)

/-- § 11 Abs 3, dritter Satz: Ist die Untersagungsfrist abgelaufen, bevor der Termin beginnt,
    darf zum angemeldeten Termin begonnen werden (Lesart: Die Frist endet am Tag des Beginns noch
    vor dem Ausschank). -/
def untersagungsfristAbgelaufen (tageVorBeginn : Nat) : Bool :=
  decide (untersagungsfristTage ≤ tageVorBeginn)

/-! ## Beispiele und Sätze -/

/-- § 7 Abs 1 mit VO § 1 Abs 1: 7:59 ist vor, 8:00 und 24:00 sind in der Ausschankzeit. -/
theorem zeit_grenzen : ausschankErlaubt 5 5 (uhr 7 59) = false ∧
    ausschankErlaubt 5 5 (uhr 8 0) = true ∧ ausschankErlaubt 5 5 (uhr 24 0) = true :=
  by decide

/-- VO § 1 Abs 2: Am 24. Dezember endet der Ausschank um 14 Uhr; 14:01 ist schon zu spät. -/
theorem ausschank_24_dezember_grenze : ausschankErlaubt 12 24 (uhr 14 0) = true ∧
    ausschankErlaubt 12 24 (uhr 14 1) = false :=
  by decide

/-- VO § 1 Abs 3: Am 1. Jänner gibt es keine zeitliche Beschränkung, auch um 3 Uhr früh nicht. -/
theorem neujahr_ohne_grenze : ausschankErlaubt 1 1 (uhr 3 0) = true :=
  by decide

/-- Nicht-Leerheit: an einem gewöhnlichen Tag um 3 Uhr früh ist der Ausschank verboten. -/
theorem frueh_verboten : ausschankErlaubt 5 5 (uhr 3 0) = false :=
  by decide

/-- VO § 1 Abs 3: Am 1. Jänner gilt für jede Uhrzeit, dass der Ausschank erlaubt ist. -/
theorem neujahr_immer (t : Nat) : ausschankErlaubt 1 1 t = true := by
  simp [ausschankErlaubt]

/-- VO § 1 Abs 1 und 2: Am 24. Dezember endet der Ausschank um 14 Uhr, also früher als an einem
    gewöhnlichen Tag um 24 Uhr; um 20 Uhr ist es am 24. Dezember verboten, am 5. Mai erlaubt. -/
theorem ausschank_24_dezember_echt_kuerzer : ausschankErlaubt 12 24 (uhr 20 0) = false ∧
    ausschankErlaubt 5 5 (uhr 20 0) = true :=
  by decide

/-- VO § 1 Abs 1 und 2: Untergrenze und Obergrenze am 24. Dezember sind beidseitig abgesichert:
    7:59 ist vor, 8:00 in der Ausschankzeit, 14:00 noch in ihr, 14:01 nicht mehr. -/
theorem ausschank_24_dezember_grenzen : ausschankErlaubt 12 24 (uhr 7 59) = false ∧
    ausschankErlaubt 12 24 (uhr 8 0) = true ∧ ausschankErlaubt 12 24 (uhr 14 0) = true ∧
    ausschankErlaubt 12 24 (uhr 14 1) = false :=
  by decide

/-- § 7 Abs 1 mit VO § 1 Abs 1: Nach Mitternacht (24:01) ist der Ausschank nie erlaubt. -/
theorem nach_24_uhr_verboten : ausschankErlaubt 5 5 (uhr 24 1) = false :=
  by decide

/-- Der 24. Dezember ist nie länger offen als ein gewöhnlicher Tag. -/
theorem ausschank_24_dezember_kuerzer (t : Nat) (h : ausschankErlaubt 12 24 t = true) :
    ausschankErlaubt 5 5 t = true := by
  unfold ausschankErlaubt imZeitraum uhr at h ⊢
  simp only [Bool.and_eq_true] at h ⊢
  simp at h ⊢
  omega

/-- § 11 Abs 1 Grenze: 21 Tage vorher ist rechtzeitig, 20 Tage vorher nicht mehr. -/
theorem anmeldung_grenze : anmeldungRechtzeitig 21 = true ∧ anmeldungRechtzeitig 20 = false :=
  by decide

/-- § 11 Abs 3 Grenze: 14 Tage vor Beginn ist die Frist abgelaufen, 13 Tage vorher nicht. -/
theorem beginn_grenze : untersagungsfristAbgelaufen 14 = true ∧ untersagungsfristAbgelaufen 13 = false :=
  by decide

/-- Eine rechtzeitige Anmeldung schließt die Untersagungsfrist immer vor dem Beginn ab.
    Dazu nimmt der Satz an, dass die Anmeldung rechtzeitig ist. -/
theorem rechtzeitig_schliesst_frist (d : Nat) (h : anmeldungRechtzeitig d = true) :
    untersagungsfristAbgelaufen d = true := by
  unfold anmeldungRechtzeitig untersagungsfristAbgelaufen anmeldefristTage untersagungsfristTage at *
  simp only [decide_eq_true_eq] at *
  omega

/-- Zulässig zum Termin ist der Ausschank nur mit rechtzeitiger Anmeldung und abgelaufener Untersagungsfrist. -/
def beginnZulaessig (tageVorBeginn : Nat) : Bool :=
  anmeldungRechtzeitig tageVorBeginn && untersagungsfristAbgelaufen tageVorBeginn

/-- § 11 Abs 1 und 3: Mit 21 Tagen Vorlauf ist der Beginn zulässig, mit 14 Tagen nicht, weil die Anmeldung verspätet wäre. -/
theorem beginn_zulaessig_grenzen : beginnZulaessig 21 = true ∧ beginnZulaessig 14 = false :=
  by decide

/-- Beispiel: Anmeldung 21 Tage vorher, Untersagungsfrist 14 Tage: der Ausschank darf am Termin beginnen. -/
example : untersagungsfristAbgelaufen 21 = true := by decide

/-- Beispiel: Anmeldung nur 15 Tage vorher ist verspätet; die Frist allein würde noch reichen,
    das Gesetz verlangt aber 21 Tage. -/
example : anmeldungRechtzeitig 15 = false ∧ untersagungsfristAbgelaufen 15 = true := by decide

end AustrianLawLean.WrBuG
