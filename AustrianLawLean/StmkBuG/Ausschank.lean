/-!
# Steiermärkisches Buschenschankgesetz 1979: Ausschankzeit, Anmeldung und Untersagung (§§ 2, 3, 4 StBuG)

Quelle: RIS, Landesrecht konsolidiert Steiermark, Fassung vom 14. Dezember 2026, Gesetzesnummer 20000396
(Steiermärkisches Buschenschankgesetz 1979, Stammfassung LGBl. Nr. 42/1979; zuletzt geändert durch
LGBl. Nr. 68/2025, betrifft § 7a). Die modellierten §§ 2 bis 4 gelten seit 1. August 1979, 25. Juli 2001 bzw. 19. März 2013.

§ 2 Abs 1: „Die beabsichtigte Ausübung des Buschenschankrechtes ist bei der Bezirksverwaltungsbehörde
schriftlich anzumelden.“ Eine Frist für die Anmeldung enthält das Gesetz nicht.
§ 3 Abs 1: „Die Bezirksverwaltungsbehörde hat binnen vier Wochen nach erfolgter Anmeldung mit schriftlichem
Bescheid die Ausübung des Buschenschankrechtes zu untersagen, wenn die gesetzlichen Voraussetzungen hiefür
nicht vorliegen.“
§ 3 Abs 2: „Erläßt die Bezirksverwaltungsbehörde innerhalb der vierwöchigen Frist keinen Untersagungsbescheid,
so ist der Anmeldende nach Ablauf dieser Frist berechtigt, das Buschenschankrecht im Rahmen der in der
Anmeldung enthaltenen Angaben auszuüben.“
§ 4 Abs 1: „Die Ausübung des Buschenschankrechtes ist täglich nur zwischen 8 Uhr und 24 Uhr gestattet; eine
Verlängerung dieser Offenhaltezeit ist unzulässig.“

## Rechtsprechung

Abgefragt am 14. Dezember 2026: VwGH-Suche nach „Buschenschank“ (101 Treffer). Keine Entscheidung legt Ausschankzeit oder Untersagungsfrist des Gesetzes aus.

## Befunde

* **Ohne Anmeldefrist wartet der Ausschank vier Wochen.** Das Gesetz setzt keine Frist für die Anmeldung,
  wohl aber eine Untersagungsfrist von vier Wochen. Wer erst zwei Wochen vor dem Termin anmeldet, darf
  am Termin noch nicht ausschenken (`beginn_braucht_vier_wochen`, `zu_spaet_angemeldet`).
  Das gilt nach dem Wortlaut („nach Ablauf dieser Frist“).
* **Die Offenhaltezeit ist starr.** Eine Verlängerung der Zeit von 8 bis 24 Uhr ist „unzulässig“; das Modell
  kennt keine Ausnahme (`zeit_grenzen` zeigt nur die Randpunkte; der Wortlaut „unzulässig“ ist die Quelle).

## Nicht modelliert

* Ob die „gesetzlichen Voraussetzungen“ vorliegen (§ 3 Abs 1, § 6: persönliche Voraussetzungen,
  Verurteilungen, Betriebsräume): Wertung, daher nicht im Modell.
* Verlängerung der Dauer (§ 3 Abs 3), Speisen (§ 5), Verbote des § 4 Abs 2 und 3, Person und Strafen: `StmkBuG.Betrieb`.
* Die Untersagung „auch nach Ablauf der Untersagungsfrist“ (§ 3 Abs 4) und § 6 Abs 1, 3 und 4 (§ 6 Abs 2: `StmkBuG.Betrieb`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4 StBuG 1979 | `beginn_braucht_vier_wochen`, `zeit_grenzen`

namespace AustrianLawLean.StmkBuG

/-- Eine Uhrzeit als Minuten seit Mitternacht; 24 Uhr ist 1440. -/
def uhr (h m : Nat) : Nat := 60 * h + m

/-- § 4 Abs 1: Ausschank täglich zwischen 8 und 24 Uhr, beide Grenzen eingeschlossen (Lesart). -/
def ausschankErlaubt (t : Nat) : Bool :=
  decide (uhr 8 0 ≤ t) && decide (t ≤ uhr 24 0)

/-- § 3 Abs 1 und 2: Die Untersagungsfrist beträgt vier Wochen (28 Tage) nach Einlangen der Anmeldung. -/
def untersagungsfristTage : Nat := 28

/-- § 2 Abs 1 setzt keine Anmeldefrist. Das Modell führt sie daher als `none` („nicht geregelt“). -/
def anmeldefristTage? : Option Nat := none

/-- § 3 Abs 2: Ist die Frist ohne Untersagungsbescheid vor dem Beginn abgelaufen, darf der Anmeldende am Termin beginnen.
    `tageVorBeginn` ist die Zahl der Tage zwischen Anmeldung und Beginn. Berechtigt ist der Anmeldende „nach Ablauf
    dieser Frist“; nach § 32 Abs 2 AVG endet die Frist mit dem Ablauf des Tages, der nach seiner Benennung dem Tag des
    Einlangens entspricht (28 Tage später); abgelaufen ist sie vor dem Beginn also erst, wenn mehr als 28 Tage
    zwischen Einlangen und Beginn liegen (frühestens am Tag nach dem Fristende, wie in `VerG/Gruendung.lean`).
    Annahme: Das Fristende fällt auf einen Werktag; eine Verschiebung nach § 33 Abs 2 AVG ist nicht modelliert. -/
def untersagungsfristAbgelaufen (tageVorBeginn : Nat) : Bool :=
  decide (untersagungsfristTage < tageVorBeginn)

/-! ## Beispiele und Sätze -/

/-- § 4 Abs 1: 7:59 ist vor, 8:00 und 24:00 in der Offenhaltezeit, 24:01 nicht mehr. -/
theorem zeit_grenzen : ausschankErlaubt (uhr 7 59) = false ∧ ausschankErlaubt (uhr 8 0) = true ∧
    ausschankErlaubt (uhr 24 0) = true ∧ ausschankErlaubt (uhr 24 1) = false :=
  by decide

/-- § 3 Abs 2 mit § 32 Abs 2 AVG: Liegen 29 Tage zwischen Anmeldung und Beginn, ist die Frist vor dem Beginn
    abgelaufen; bei 28 Tagen endet sie erst mit dem Ablauf des Tages, an dem der Ausschank beginnen soll. -/
theorem beginn_grenze : untersagungsfristAbgelaufen 29 = true ∧ untersagungsfristAbgelaufen 28 = false :=
  by decide

/-- § 3 Abs 2 (ausgewiesen: Entfaltung der Definition): Ohne Untersagungsbescheid beginnt man frühestens am Tag nach dem Ende der vier Wochen (mehr als 28 Tage nach der Anmeldung). -/
theorem beginn_braucht_vier_wochen (d : Nat) (h : untersagungsfristAbgelaufen d = true) : 28 < d := by
  unfold untersagungsfristAbgelaufen untersagungsfristTage at h
  simpa using h

/-- Beispiel: Anmeldung zwei Wochen vor dem Termin (14 Tage) reicht nicht, der Ausschank am Termin ist
    nicht freigegeben. -/
theorem zu_spaet_angemeldet : untersagungsfristAbgelaufen 14 = false := by decide

/-- Nicht-Leerheit: Ein Ausschank um 22 Uhr ist erlaubt, um 6 Uhr früh nicht. -/
example : ausschankErlaubt (uhr 22 0) = true ∧ ausschankErlaubt (uhr 6 0) = false := by decide

end AustrianLawLean.StmkBuG
