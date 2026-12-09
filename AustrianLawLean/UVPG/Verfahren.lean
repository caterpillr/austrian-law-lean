import AustrianLawLean.UVPG.Aenderung
import AustrianLawLean.Grundlagen.Datum

/-!
# UVP-G 2000: Fristen im Verfahren (§ 3 Abs 6 und 7, § 7 Abs 2 bis 4, § 9 Abs 1)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Umweltverträglichkeitsprüfungsgesetz 2000 (UVP-G 2000, Gesetzesnummer 10010767) § 3 (`NOR40270611`), § 7 (`NOR40251321`), § 9 (`NOR40251322`). Eine kundgemachte künftige Fassung ab 1. Jänner 2027 gibt es nicht
(Abfrage mit `--datum 2031-01-01`); beide Fassungen sind gleich.

Zitate:
* **§ 3 Abs 6 UVP-G (Satz 1 und 2):** „Vor Abschluss der Umweltverträglichkeitsprüfung oder der Einzelfallprüfung dürfen für Vorhaben, die einer Prüfung gemäß Abs. 1, 2, 4 oder 4a unterliegen, Genehmigungen nicht erteilt werden und kommt nach Verwaltungsvorschriften getroffenen Anzeigen vor Abschluss der Umweltverträglichkeitsprüfung keine rechtliche Wirkung zu. Entgegen dieser Bestimmung erteilte Genehmigungen können von der gemäß § 39 Abs. 3 zuständigen Behörde innerhalb einer Frist von drei Jahren als nichtig erklärt werden.“
* **§ 3 Abs 7 UVP-G (Satz 1, 4 und 8):** „Die Behörde hat auf Antrag des Projektwerbers/der Projektwerberin, einer mitwirkenden Behörde oder des Umweltanwaltes festzustellen, ob für ein Vorhaben eine Umweltverträglichkeitsprüfung nach diesem Bundesgesetz durchzuführen ist und welcher Tatbestand des Anhanges 1 oder des § 3a Abs. 1 bis 3 durch das Vorhaben verwirklicht wird.“ „Die Entscheidung ist innerhalb von sechs Wochen mit Bescheid zu treffen.“ „Parteistellung und das Recht, Beschwerde an das Bundesverwaltungsgericht zu erheben, haben der Projektwerber/die Projektwerberin, der Umweltanwalt und die Standortgemeinde.“
* **§ 7 Abs 2 UVP-G:** „Bei Vorhaben, die in Spalte 1 des Anhanges 1 angeführt sind, hat die Behörde erster Instanz die Entscheidung (§ 73 AVG) über den Antrag gemäß § 5 ohne unnötigen Aufschub, spätestens neun Monate nach Antragstellung zu treffen.“
* **§ 7 Abs 3 UVP-G:** „Bei Vorhaben, die in Spalte 2 oder 3 des Anhanges 1 angeführt sind, hat die Behörde die Entscheidung (§ 73 AVG) über den Antrag gemäß § 5 ohne unnötigen Aufschub, spätestens sechs Monate nach Antragstellung zu treffen.“
* **§ 7 Abs 4 UVP-G:** „Hat die Behörde aus anderen Verfahren wesentliche Kenntnisse über Inhalte eines Vorhabens erlangt, so ist auf solche aktuellen Kenntnisse zurückzugreifen und die Entscheidungsfristen gemäß Abs. 2 und 3 sind um jeweils drei Monate zu verkürzen, sofern der Antrag gemäß § 5 in zeitlich engem Zusammenhang mit diesen steht.“
* **§ 9 Abs 1 UVP-G (Satz 2):** „Diese sind bei der Behörde und bei der Gemeinde mindestens sechs Wochen lang zur öffentlichen Einsicht, soweit technisch möglich, in elektronischer Form bereitzustellen, und auf Verlangen ist Einsicht in einer technisch geeigneten Form zu gewähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH Ra 2024/04/0428, 27. 4. 2026, Rechtssatz `L04`** (UVPG 2000 § 3 Abs 7): „Eine rechtskräftige Feststellung nach § 3 Abs. 7 UVP-G 2000 erzeugt Bindung für alle relevanten Verfahren (vgl. das hg. Erkenntnis vom 17. Mai 2001, Zl. 99/07/0064).“ Das Modell gibt die Bindung nicht wieder (Wirkung der Rechtskraft); es rechnet nur die Frist der Feststellung.
* **VwGH Ra 2026/07/0013, 17. 9. 2026, Rechtssatz `L02`** (UVPG 2000 § 3 Abs 7, Feststellungsverfahren): „Das UVP-Feststellungsverfahren wäre seines Sinnes weitgehend entkleidet, wenn die rechtskräftig getroffene Feststellung in nachfolgenden Verfahren keine Bedeutung hätte (VwGH 15.4.2025, Ra 2025/04/0013 bis 0025).“
* **VwGH Ro 2024/03/0016, 11. 11. 2026, Rechtssatz `J02`** (UVPG 2000 § 3 Abs 3, § 17 Abs 6): „Die Fristen nach
  § 17 Abs. 6 UVP-G 2000 erfüllen demnach insbesondere den Zweck solcher in den Materiengesetzen vorgesehenen
  Befristungen.“ (Fristen für die Fertigstellung des Vorhabens in der UVP-Genehmigung.) Das Modell rechnet nur
  die Verfahrensfristen (§ 3 Abs 6 und 7, § 7, § 9); die Fristen nach § 17 Abs 6 sind nicht modelliert.

## Befunde

* **Die Monatsfrist klemmt am Monatsende (`entscheidungsfrist_beispiele`):** Ein Antrag vom 31. 5. 2027 hat eine Neun-Monats-Frist bis 29. 2. 2028 (Schaltjahr), nicht bis 31. 2. 2028. Dies folgt aus `Datum.plusMonate`; das UVP-G ordnet für die Berechnung der Monatsfrist nichts an, das Modell zählt die Monate kalendermäßig.
* **Verkürzung um drei Monate (`verkuerzung_drei_monate`):** Spalte 1: neun auf sechs Monate; Spalte 2 oder 3: sechs auf drei Monate. Die Verkürzung ist an einen zeitlich engen Zusammenhang gebunden; das ist Eingabe (Parameter kenntnisseAusAnderenVerfahren von `entscheidungsfristMonate`).
* **Die Frist des Feststellungsbescheids (`feststellung_frist_beispiel`):** sechs Wochen sind 42 Tage; der Beginn der Frist steht im Satz 4 nicht; das Modell nimmt den Antragseingang als Beginn (Annahme 3).
* **Nichtigerklärung binnen drei Jahren (`nichtigerklaerung_beispiele`):** Die Frist von drei Jahren läuft nach der gewählten Lesart ab Erteilung der Genehmigung.

**Annahmen:** (1) Die Spalte des Anhangs 1 ist Eingabe (`UVPG.Aenderung.Spalte`). (2) Die Fristen der § 7 Abs 2 und 3 sind Entscheidungsfristen (Höchstdauer) und zählen ab Antragstellung; eine Verschiebung eines Fristendes auf einen Werktag ordnet das UVP-G nicht an, deshalb wird nicht verschoben. (3) Für den Beginn der Sechs-Wochen-Frist des § 3 Abs 7 und den der Drei-Jahres-Frist des § 3 Abs 6 steht im Wortlaut kein Ausgangspunkt; als Lesart gelten der Antragseingang und der Tag der Erteilung der Genehmigung. (4) Ob vor Abschluss der Prüfung genehmigt wurde und das Vorhaben prüfpflichtig war, ist Eingabe. (5) Die Rechtsfolge einer Fristüberschreitung (Säumnis nach § 73 AVG, Zeitplanbegründung nach § 7 Abs 1) wird nicht modelliert.

## Nicht modelliert

* Das Zeitplanverfahren (§ 7 Abs 1), die Großverfahren-Verfahrensregeln (§ 9 Abs 3), der Ablauf der Auflagefrist nach § 9 Abs 1 (Beginn nicht angeordnet; nur Mindestdauer sechs Wochen), die Anzeige- und Veröffentlichungspflichten im Internet, die Beschwerde an das Bundesverwaltungsgericht, die Kosten (§ 3b).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UVPG.Verfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.UVPG.Aenderung

/-- Die Entscheidungsfrist in Monaten: Spalte 1 neun, Spalte 2 oder 3 sechs (§ 7 Abs 2 und 3), jeweils drei Monate weniger bei wesentlichen Kenntnissen aus anderen Verfahren im zeitlich engen Zusammenhang (§ 7 Abs 4). -/
def entscheidungsfristMonate (s : Spalte) (kenntnisseAusAnderenVerfahren : Bool) : Nat :=
  (match s with
   | .eins => 9
   | .zwei => 6
   | .drei => 6) - (if kenntnisseAusAnderenVerfahren then 3 else 0)

/-- Das Ende der Entscheidungsfrist: Antragstellung plus die Monate nach § 7 Abs 2 bis 4 (kalendermäßig, ohne Verschiebung). -/
def entscheidungsfrist (s : Spalte) (kenntnisse : Bool) (antrag : Datum) : Datum :=
  Datum.plusMonate antrag (entscheidungsfristMonate s kenntnisse)

/-- Eine Entscheidung am Tag `entscheidung` ist rechtzeitig, wenn sie nicht nach dem Fristende liegt. -/
def rechtzeitig (s : Spalte) (kenntnisse : Bool) (antrag entscheidung : Datum) : Bool :=
  Datum.le entscheidung (entscheidungsfrist s kenntnisse antrag)

/-- § 3 Abs 7: Das Ende der Sechs-Wochen-Frist für den Feststellungsbescheid (Lesart: ab Antragseingang, 42 Tage). -/
def feststellungFrist (antragseingang : Datum) : Datum := Datum.plusTage antragseingang 42

/-- Ausgang der Prüfung der Nichtigerklärung nach § 3 Abs 6 Satz 2. -/
inductive Nichtigkeit where
  /-- Die Genehmigung wurde nicht entgegen § 3 Abs 6 erteilt (nach Abschluss der Prüfung oder ohne Prüfpflicht): Die Nichtigerklärung nach dieser Bestimmung scheidet aus. -/
  | keinFall
  /-- Die Nichtigerklärung ist möglich bis zu diesem Tag (einschließlich). -/
  | moeglichBis (d : Datum)
  /-- Die Frist von drei Jahren ist abgelaufen. -/
  | abgelaufen
  deriving DecidableEq, Repr

/-- § 3 Abs 6: Der Parameter vorAbschluss ist wahr, wenn die Genehmigung vor Abschluss der Prüfung erteilt wurde und das Vorhaben einer Prüfung unterlag; `genehmigt` der Tag der Erteilung, `heute` der Tag der Entscheidung der Behörde. -/
def nichtigerklaerung (vorAbschluss : Bool) (genehmigt heute : Datum) : Nichtigkeit :=
  if vorAbschluss then
    (if Datum.le heute (Datum.plusJahre genehmigt 3) then .moeglichBis (Datum.plusJahre genehmigt 3) else .abgelaufen)
  else .keinFall

/-- Spalte 1: neun Monate, Spalte 2 oder 3: sechs; die Verkürzung nimmt drei Monate weg. -/
theorem verkuerzung_drei_monate :
    entscheidungsfristMonate .eins false = 9 ∧ entscheidungsfristMonate .eins true = 6 ∧
    entscheidungsfristMonate .zwei false = 6 ∧ entscheidungsfristMonate .zwei true = 3 ∧
    entscheidungsfristMonate .drei false = 6 ∧ entscheidungsfristMonate .drei true = 3 := by
  decide

/-- Die Verkürzung macht die Frist nie länger; Spalte 1 hat nie eine kürzere Frist als Spalte 2 oder 3. -/
theorem fristen_geordnet (k : Bool) :
    entscheidungsfristMonate .eins k ≥ entscheidungsfristMonate .zwei k ∧
    entscheidungsfristMonate .eins true ≤ entscheidungsfristMonate .eins false ∧
    entscheidungsfristMonate .zwei true ≤ entscheidungsfristMonate .zwei false := by
  cases k <;> decide

/-- Beispiele zur Monatsfrist: Antrag 31. 1. 2027, Spalte 1: 31. 10. 2027; Antrag 31. 5. 2027, Spalte 1: 29. 2. 2028 (Schaltjahr, Monatsende); Antrag 31. 8. 2027, Spalte 2, sechs Monate: 29. 2. 2028. Am Fristende ist eine Entscheidung rechtzeitig, einen Tag später nicht. -/
theorem entscheidungsfrist_beispiele :
    entscheidungsfrist .eins false ⟨2027, 1, 31⟩ = ⟨2027, 10, 31⟩ ∧
    entscheidungsfrist .eins false ⟨2027, 5, 31⟩ = ⟨2028, 2, 29⟩ ∧
    entscheidungsfrist .zwei false ⟨2027, 8, 31⟩ = ⟨2028, 2, 29⟩ ∧
    rechtzeitig .eins false ⟨2027, 1, 31⟩ ⟨2027, 10, 31⟩ = true ∧
    rechtzeitig .eins false ⟨2027, 1, 31⟩ ⟨2027, 11, 1⟩ = false := by
  decide +kernel

/-- Die sechs Wochen des Feststellungsbescheids: Antrag am 5. 1. 2027, Fristende 16. 2. 2027. -/
theorem feststellung_frist_beispiel : feststellungFrist ⟨2027, 1, 5⟩ = ⟨2027, 2, 16⟩ := by
  decide +kernel

/-- Beispiele zu § 3 Abs 6: Genehmigt am 15. 3. 2027 vor Abschluss der Prüfung: Nichtigerklärung bis 15. 3. 2030 möglich, danach nicht; wurde nach Abschluss genehmigt, ist die Bestimmung nicht einschlägig. -/
theorem nichtigerklaerung_beispiele :
    nichtigerklaerung true ⟨2027, 3, 15⟩ ⟨2029, 1, 1⟩ = .moeglichBis ⟨2030, 3, 15⟩ ∧
    nichtigerklaerung true ⟨2027, 3, 15⟩ ⟨2030, 3, 15⟩ = .moeglichBis ⟨2030, 3, 15⟩ ∧
    nichtigerklaerung true ⟨2027, 3, 15⟩ ⟨2030, 3, 16⟩ = .abgelaufen ∧
    nichtigerklaerung false ⟨2027, 3, 15⟩ ⟨2028, 1, 1⟩ = .keinFall := by
  decide +kernel

end AustrianLawLean.UVPG.Verfahren
