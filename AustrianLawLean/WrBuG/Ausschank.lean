/-!
# Wiener Buschenschankgesetz: Ausschankzeit, Anmeldung und Untersagung (§§ 7, 11 WrBuG)

Quelle: RIS, Landesrecht konsolidiert Wien, Fassung vom 14. Dezember 2026, Gesetzesnummer 20000297
(Wiener Buschenschankgesetz, StF LGBl. Nr. 4/1976, zuletzt geändert LGBl. Nr. 13/2023). Die Verordnung
„Ausschankzeit in Buschenschankbetrieben; Festsetzung“ (Gesetzesnummer 20000298, Fassung vom 14. Dezember
2026) setzt nach § 7 Abs 1 die Ausschankzeit fest. Die Dokumentnummern der einzelnen Paragraphen stehen in `stand.json`.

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
  zwei Wochen der Behörde (nach § 32 Abs 2 AVG gerechnet) vor dem Termin hinter sich
  (`rechtzeitig_schliesst_frist`).
* **Der 24. Dezember ist kürzer als ein gewöhnlicher Tag, der 1. Jänner hat keine Grenze.** Das beweisen
  `ausschank_24_dezember_echt_kuerzer` und `neujahr_immer`. Die Verordnung setzt die Zeiten, das Gesetz
  gibt nur die Ermächtigung.

## Nicht modelliert

* Feste und zusätzlicher Standort (§ 4 Abs 3a, 3e), Heurigengebiete und Nachbarschutz (§ 7 Abs 4): `WrBuG.Standort`.
* Zukauf, Erlöschen (§ 5 Abs 2), Preisregel (§ 10) und Strafen (§ 12): `WrBuG.Betrieb`; §§ 6 und 9 sind nicht modelliert.
* Die Lesart der Grenzen: beide Zeitgrenzen gelten als eingeschlossen (wie in `Grundlagen.Uhrzeit`), das Gesetz
  sagt dazu nichts. Der Tag 24:00 ist als Minute 1440 dargestellt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2 bis 5, 7, 11 WrBuG, VO Ausschankzeit § 1 | `zeit_grenzen`, `anmeldung_grenze`, `rechtzeitig_schliesst_frist`, `beginn_zulaessig_grenzen`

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
    darf zum angemeldeten Termin begonnen werden. Nach § 32 Abs 2 AVG endet die Frist mit dem Ablauf des Tages, der nach seiner Benennung dem Tag des
    Einlangens entspricht (14 Tage später); abgelaufen ist sie vor dem Beginn also erst, wenn mehr als 14 Tage
    zwischen Einlangen und Beginn liegen (frühestens am Tag nach dem Fristende, wie in `VerG/Gruendung.lean`).
    Annahme: Das Fristende fällt auf einen Werktag; eine Verschiebung nach § 33 Abs 2 AVG ist nicht modelliert. -/
def untersagungsfristAbgelaufen (tageVorBeginn : Nat) : Bool :=
  decide (untersagungsfristTage < tageVorBeginn)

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

/-- § 7 Abs 1 mit VO § 1 Abs 1: An einem gewöhnlichen Tag (hier 5. Mai) ist der Ausschank um 24:01 nicht erlaubt;
    der 1. Jänner (VO § 1 Abs 3) ist ausgenommen. -/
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

/-- § 11 Abs 3 mit § 32 Abs 2 AVG, Grenze: Liegen 15 Tage zwischen Einlangen und Beginn, ist die Frist vor dem
    Beginn abgelaufen; bei 14 Tagen endet sie erst mit dem Ablauf des Tages, an dem der Ausschank beginnen soll. -/
theorem beginn_grenze : untersagungsfristAbgelaufen 15 = true ∧ untersagungsfristAbgelaufen 14 = false :=
  by decide

/-- Eine rechtzeitige Anmeldung schließt die Untersagungsfrist immer vor dem Beginn ab.
    Dazu nimmt der Satz an, dass die Anmeldung rechtzeitig ist. -/
theorem rechtzeitig_schliesst_frist (d : Nat) (h : anmeldungRechtzeitig d = true) :
    untersagungsfristAbgelaufen d = true := by
  unfold anmeldungRechtzeitig untersagungsfristAbgelaufen anmeldefristTage untersagungsfristTage at *
  simp only [decide_eq_true_eq] at *
  omega

/-- § 11 Abs 1 und 3: Zum Termin beginnen darf nur, wer rechtzeitig angemeldet hat und dessen Untersagungsfrist
    abgelaufen ist (Lesart: dass die verspätete Anmeldung den Beginn hindert, stützt sich auf § 11 Abs 4, der die
    Ausübung ohne Anmeldung im Sinne des Abs 1 verbietet; Hindernisse und eine Untersagung sind nicht modelliert). -/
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
