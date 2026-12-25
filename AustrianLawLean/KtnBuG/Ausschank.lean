/-!
# Kärntner Buschenschankgesetz (K-BuG): Ausschankzeit, Tage, Anmeldung und Untersagung (§§ 2, 3, 5 K-BuG)

Quelle: RIS, Landesrecht konsolidiert Kärnten, Fassung vom 14. Dezember 2026, Gesetzesnummer 10000101
(Kärntner Buschenschankgesetz - K-BuG, LGBl. Nr. 46/1984; zuletzt geändert durch LGBl. Nr. 63/2021, dessen
Fassung §§ 3 und 5 seit 10. August 2021 gelten).

§ 2 Abs 1: „Die beabsichtigte Ausübung des Buschenschankrechtes ist bei der Bezirksverwaltungsbehörde
schriftlich anzumelden.“ Eine Anmeldefrist enthält das Gesetz nicht.
§ 3 Abs 1: „Die Bezirksverwaltungsbehörde hat die beabsichtigte Ausübung des Buschenschankrechtes binnen vier
Wochen nach dem Einlangen der Anmeldung mit schriftlichem Bescheid zur Kenntnis zu nehmen, wenn
Ausschließungsgründe im Sinne des § 13 GewO 1994 nicht gegeben sind und eine Bestätigung der Gemeinde […]
vorliegt.“ (Kürzungen gekennzeichnet; die Untersagungsfrist ist die Frist des Satzes.)
§ 3 Abs 2: „Erläßt die Bezirksverwaltungsbehörde innerhalb der vierwöchigen Untersagungsfrist keinen Bescheid,
so ist der Anmeldende nach Ablauf dieser Frist berechtigt, das Buschenschankrecht im Rahmen der in der
Anmeldung enthaltenen Angaben auszuüben.“
§ 3 Abs 4: „Das Buschenschankrecht darf in einem Jahr an höchstens 200 Tagen ausgeübt werden.“
§ 5 Abs 1: „Die Ausübung des Buschenschankrechtes ist nur in der Zeit zwischen 9.00 und 23.00 Uhr gestattet;
eine Verlängerung dieser Offenhaltezeit ist unzulässig.“

## Rechtsprechung

Abgefragt am 14. Dezember 2026: VwGH-Suche nach „Buschenschank“ (101 Treffer). Keine Entscheidung legt
Offenhaltezeit, Tageszahl oder Untersagungsfrist des K-BuG aus.

## Befunde

* **Die Tageszahl ist auf 200 im Jahr gedeckelt.** Die Offenhaltezeit von 9 bis 23 Uhr (`tage_grenzen`, `zeit_grenzen`)
  ist im Wortlaut nicht nach Wochentagen oder Feiertagen gestaffelt; das Modell kennt keine Tage und beweist das nicht.
* **Ohne Kenntnisnahmebescheid wie in Steiermark: keine Anmeldefrist, vier Wochen Frist.** Wer zwei Wochen
  vor dem Termin anmeldet und keinen Bescheid bekommt, darf am Termin noch nicht ausschenken
  (`ohne_bescheid_beginn_braucht_vier_wochen`). Ein positiver Kenntnisnahmebescheid nach § 3 Abs 1 kann früher
  wirken (Lesart: ab wann er zur Ausübung berechtigt, sagt § 3 nicht ausdrücklich); das Modell hat dafür keinen Parameter und beweist nur den Fall ohne Bescheid.

## Nicht modelliert

* Die Wertung „Ausschließungsgründe nach § 13 GewO 1994“ und die Bestätigung der Gemeinde (§ 3 Abs 1):
  Parameter, nicht gelesen.
* Der positive Kenntnisnahmebescheid nach § 3 Abs 1 (Behörde, vier Wochen): Parameter fehlt, siehe Befunde.
* Änderungen der Ausschankzeit (§ 3 Abs 5), Zukauf, Speisen (§ 4), Verbote des § 5 und Strafen: `KtnBuG.Betrieb`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 5 K-BuG | `tage_grenzen`, `ohne_bescheid_beginn_braucht_vier_wochen`

namespace AustrianLawLean.KtnBuG

/-- Eine Uhrzeit als Minuten seit Mitternacht; 23 Uhr ist 1380. -/
def uhr (h m : Nat) : Nat := 60 * h + m

/-- § 5 Abs 1: Ausschank zwischen 9.00 und 23.00 Uhr, beide Grenzen eingeschlossen (Lesart wie
    `Grundlagen.Uhrzeit`; das Gesetz sagt zu den Endpunkten nichts). -/
def ausschankErlaubt (t : Nat) : Bool :=
  decide (uhr 9 0 ≤ t) && decide (t ≤ uhr 23 0)

/-- § 3 Abs 4: höchstens 200 Tage im Jahr. -/
def tageOk (tageImJahr : Nat) : Bool := decide (tageImJahr ≤ 200)

/-- § 3 Abs 1 und 2: Die Untersagungsfrist beträgt vier Wochen (28 Tage) nach Einlangen der Anmeldung. -/
def untersagungsfristTage : Nat := 28

/-- § 3 Abs 2: Ist die Frist ohne Bescheid vor dem Beginn abgelaufen, darf der Anmeldende beginnen.
    `tageVorBeginn` ist die Zahl der Tage zwischen Anmeldung und Beginn. Berechtigt ist der Anmeldende „nach Ablauf
    dieser Frist“; nach § 32 Abs 2 AVG endet die Frist mit dem Ablauf des Tages, der nach seiner Benennung dem Tag des
    Einlangens entspricht (28 Tage später); abgelaufen ist sie vor dem Beginn also erst, wenn mehr als 28 Tage
    zwischen Einlangen und Beginn liegen (frühestens am Tag nach dem Fristende, wie in `VerG/Gruendung.lean`).
    Annahme: Das Fristende fällt auf einen Werktag; eine Verschiebung nach § 33 Abs 2 AVG ist nicht modelliert. -/
def untersagungsfristAbgelaufen (tageVorBeginn : Nat) : Bool :=
  decide (untersagungsfristTage < tageVorBeginn)

/-! ## Beispiele und Sätze -/

/-- § 5 Abs 1: 8:59 ist vor, 9:00 und 23:00 in der Offenhaltezeit, 23:01 nicht mehr. -/
theorem zeit_grenzen : ausschankErlaubt (uhr 8 59) = false ∧ ausschankErlaubt (uhr 9 0) = true ∧
    ausschankErlaubt (uhr 23 0) = true ∧ ausschankErlaubt (uhr 23 1) = false :=
  by decide

/-- § 3 Abs 4: 200 Tage im Jahr sind erlaubt, 201 nicht. -/
theorem tage_grenzen : tageOk 200 = true ∧ tageOk 201 = false :=
  by decide

/-- § 3 Abs 2 mit § 32 Abs 2 AVG: Liegen 29 Tage zwischen Anmeldung und Beginn, ist die Frist vor dem Beginn
    abgelaufen; bei 28 Tagen endet sie erst mit dem Ablauf des Tages, an dem der Ausschank beginnen soll. -/
theorem beginn_grenze : untersagungsfristAbgelaufen 29 = true ∧ untersagungsfristAbgelaufen 28 = false :=
  by decide

/-- § 3 Abs 2 (ausgewiesen: Entfaltung der Definition): Ohne Bescheid innerhalb der Frist beginnt man frühestens am Tag nach dem Ende der vier Wochen (mehr als 28 Tage nach der Anmeldung). -/
theorem ohne_bescheid_beginn_braucht_vier_wochen (d : Nat) (h : untersagungsfristAbgelaufen d = true) : 28 < d := by
  unfold untersagungsfristAbgelaufen untersagungsfristTage at h
  simpa using h

/-- Nicht-Leerheit: Ausschank um 22 Uhr ist erlaubt, um 7 Uhr früh nicht. -/
example : ausschankErlaubt (uhr 22 0) = true ∧ ausschankErlaubt (uhr 7 0) = false := by decide

/-- Nicht-Leerheit: 201 Tage überschreiten die Grenze. -/
example : tageOk 201 = false := by decide

end AustrianLawLean.KtnBuG
