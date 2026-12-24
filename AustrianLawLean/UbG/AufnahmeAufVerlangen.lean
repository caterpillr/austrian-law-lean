import AustrianLawLean.UbG.Geltung
import AustrianLawLean.UbG.Voraussetzungen

/-!
# Aufnahmeuntersuchung bei Unterbringung auf Verlangen (§ 6 UbG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 6 (`NOR40245844`).

Zitate:
* **§ 6 UbG:**
  * § 6 Abs 1 Satz 1: „Der Abteilungsleiter hat den Aufnahmewerber zu untersuchen.“
  * § 6 Abs 1 Satz 2: „Dieser darf nur aufgenommen werden, wenn nach dem ärztlichen Zeugnis des Abteilungsleiters die Voraussetzungen der Unterbringung sowie die Entscheidungsfähigkeit (§ 4 Abs. 1) vorliegen.“
  * § 6 Abs 2 Satz 1: „Das Ergebnis der Untersuchung ist in der Krankengeschichte oder, wenn die Voraussetzungen der Unterbringung nicht vorliegen, auf sonst geeignete Weise zu dokumentieren.“
  * § 6 Abs 2 Satz 2: „Das ärztliche Zeugnis ist der Dokumentation als Bestandteil anzuschließen.“
  * § 6 Abs 3: „Der Abteilungsleiter hat den aufgenommenen Patienten auf die Einrichtung des Patientenanwalts sowie auf die Möglichkeiten einer Vertretung (§ 14 Abs. 3) und Auskunftserteilung (§ 15 Abs. 2) durch diesen hinzuweisen.“
  * § 6 Abs 4 Satz 1: „Der Abteilungsleiter hat von der Unterbringung unverzüglich den Vertreter des Patienten und dessen Vertrauensperson sowie einen Angehörigen, der mit ihm im gemeinsamen Haushalt lebt oder für ihn sorgt, oder die Einrichtung, die ihn umfassend betreut, zu verständigen.“
  * § 6 Abs 4 Satz 2: „Der Verständigung des Vertreters ist eine maschinschriftliche Ausfertigung des ärztlichen Zeugnisses nach Abs. 1 anzuschließen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz (OGH), zu § 6: 0 Treffer. Nicht abgefragt: VwGH, VfGH, LVwG.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Kein Widerspruch bei der Verständigung.** `verstaendigung`: § 6 Abs 4 kennt, anders als § 9 Abs 5 Satz 1 und § 32b Abs 4 Satz 3, keinen
  Widerspruch des Patienten. Ein Widerspruch ist hier keine Eingabe; ob er nach anderen Vorschriften (etwa Datenschutz) zählt, ist nicht geregelt.

## Befunde

* **Ohne bejahendes Zeugnis keine Aufnahme** (`ubgAufnahme_ohne_zeugnis_nicht`): Ein gültiges Verlangen genügt allein nicht.

**Annahmen:**

* **Ob ein Zeugnis ausgestellt ist** und ob der Abteilungsleiter darin die Voraussetzungen bejaht, sind Eingaben; die Voraussetzungen und die
  Entscheidungsfähigkeit selbst prüft `UbG.Voraussetzungen.aufVerlangen` (§ 4).
* **Abs 4 Satz 1:** Gelesen als Verständigung des Vertreters **und** der Vertrauensperson (soweit vorhanden) **sowie** eines Angehörigen im
  gemeinsamen Haushalt oder mit Sorge **oder** der umfassend betreuenden Einrichtung. Sind beide Gruppen vorhanden, genügt eine von beiden.
  Ob der Vertreter vorhanden ist, ist Eingabe.
* **Nur die neue Fassung** (Unterbringung beginnt nach dem 30. Juni 2023, § 42 Abs 5 Z 2).

## Nicht modelliert

* @nicht-modelliert p6/abs1/satz1: Pflicht zur Untersuchung ohne Voraussetzung; das Untersuchungsergebnis ist Eingabe.
* Die alte Fassung des § 6.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 6 UbG (Aufnahme auf Verlangen, Belehrung, Verständigung) | `ubgAufnahme_ohne_zeugnis_nicht`, `ubgAufnahme_voraussetzungen_noetig`, `ubgAufnahme_beispiele`, `ubgAufnahme_verstaendigung_beispiele`

namespace AustrianLawLean.UbG.AufnahmeAufVerlangen

open AustrianLawLean.UbG.Geltung (Lage Zeitlich anwenden)
open AustrianLawLean.UbG.Voraussetzungen (Sachverhalt Verlangen AufVerlangen aufVerlangen pruefe)

/-- Das ärztliche Zeugnis des Abteilungsleiters (§ 6 Abs 1). -/
structure Zeugnis where
  /-- Es liegt vor. -/
  ausgestellt : Bool
  /-- Nach dem Zeugnis liegen die Voraussetzungen der Unterbringung und die Entscheidungsfähigkeit vor. -/
  bejaht : Bool
  deriving DecidableEq, Repr

/-- Ob aufgenommen werden darf. -/
inductive Aufnahme where
  /-- Ohne ärztliches Zeugnis, das Voraussetzungen und Entscheidungsfähigkeit bejaht, nicht. -/
  | keinZeugnis
  /-- Mit Zeugnis: maßgeblich ist zusätzlich § 4. -/
  | nachVerlangen (e : AufVerlangen)
  deriving DecidableEq, Repr

/-- § 6 Abs 1 Satz 2 UbG: Aufnahme nur mit Zeugnis; § 4 gilt daneben (`UbG.Voraussetzungen.aufVerlangen`).

    @key 10002936/p6/abs1/satz2 -/
def aufnahme (l : Lage) (z : Zeugnis) (s : Sachverhalt) (v : Verlangen) : Zeitlich Aufnahme :=
  anwenden .ereignis l (if z.ausgestellt = true ∧ z.bejaht = true then .nachVerlangen (aufVerlangen s v) else .keinZeugnis)

/-- Wo das Ergebnis der Untersuchung zu dokumentieren ist. -/
inductive Dokumentationsort where
  /-- In der Krankengeschichte. -/
  | krankengeschichte
  /-- In der Krankengeschichte oder auf sonst geeignete Weise. -/
  | krankengeschichteOderSonstGeeignet
  deriving DecidableEq, Repr

/-- § 6 Abs 2 Satz 1: Liegen die Voraussetzungen nicht vor, genügt auch eine sonst geeignete Weise. Satz 2: Das Zeugnis ist Bestandteil der
    Dokumentation.

    @key 10002936/p6/abs2/satz1
    @key 10002936/p6/abs2/satz2 -/
def dokumentation (l : Lage) (s : Sachverhalt) : Zeitlich (Dokumentationsort × Bool) :=
  anwenden .ereignis l (if pruefe s = .erfuellt then (.krankengeschichte, true) else (.krankengeschichteOderSonstGeeignet, true))

/-- § 6 Abs 3: Worauf der Abteilungsleiter den aufgenommenen Patienten hinweisen muss. -/
inductive Hinweis where
  /-- Die Einrichtung des Patientenanwalts. -/
  | patientenanwalt
  /-- Die Möglichkeit der Vertretung nach § 14 Abs 3. -/
  | vertretungNach14
  /-- Die Auskunftserteilung nach § 15 Abs 2. -/
  | auskunftNach15
  deriving DecidableEq, Repr

/-- § 6 Abs 3 UbG: Nur für eine aufgenommene Patientin oder einen aufgenommenen Patienten.

    @key 10002936/p6/abs3 -/
def hinweise (l : Lage) (aufgenommen : Bool) : Zeitlich (List Hinweis) :=
  anwenden .ereignis l (if aufgenommen = true then [.patientenanwalt, .vertretungNach14, .auskunftNach15] else [])

/-- Wen es gibt. -/
structure Umfeld where
  /-- Es gibt einen Vertreter. -/
  vertreter : Bool
  /-- Es gibt eine Vertrauensperson. -/
  vertrauensperson : Bool
  /-- Es gibt einen Angehörigen im gemeinsamen Haushalt oder mit Sorge. -/
  angehoeriger : Bool
  /-- Es gibt eine umfassend betreuende Einrichtung. -/
  einrichtung : Bool
  deriving DecidableEq, Repr

/-- Die Verständigungen nach § 6 Abs 4. -/
structure Verstaendigung where
  /-- Vertreter. -/
  vertreterVerstaendigen : Bool
  /-- Vertrauensperson. -/
  vertrauenspersonVerstaendigen : Bool
  /-- Ein Angehöriger oder die Einrichtung ist zu verständigen. -/
  angehoerigenOderEinrichtungVerstaendigen : Bool
  /-- Dem Vertreter ist eine maschinschriftliche Ausfertigung des Zeugnisses anzuschließen. -/
  zeugnisAnVertreter : Bool
  deriving DecidableEq, Repr

/-- § 6 Abs 4 UbG: unverzüglich nach der Unterbringung.

    @key 10002936/p6/abs4/satz1
    @key 10002936/p6/abs4/satz2 -/
def verstaendigung (l : Lage) (untergebracht : Bool) (u : Umfeld) : Zeitlich Verstaendigung :=
  anwenden .ereignis l
    (if untergebracht = true then
      ⟨u.vertreter, u.vertrauensperson, u.angehoeriger || u.einrichtung, u.vertreter⟩
    else ⟨false, false, false, false⟩)

/-- § 6 Abs 1 Satz 2: Ohne ausgestelltes, bejahendes Zeugnis gibt es keine Aufnahme, gleichgültig, wie das Verlangen gestellt ist. -/
theorem ubgAufnahme_ohne_zeugnis_nicht (l : Lage) (z : Zeugnis) (s : Sachverhalt) (v : Verlangen) (a : AufVerlangen)
    (h : z.ausgestellt = false ∨ z.bejaht = false) : aufnahme l z s v ≠ .geprueft (.nachVerlangen a) := by
  have hn : ¬ (z.ausgestellt = true ∧ z.bejaht = true) := by cases h <;> simp_all
  unfold aufnahme anwenden
  rw [ite_eq_right hn]
  split <;> simp

/-- § 6 Abs 1 Satz 2: Auch mit Zeugnis führt fehlende Voraussetzung des § 3 nicht zur Zulässigkeit nach § 4. -/
theorem ubgAufnahme_voraussetzungen_noetig (z : Zeugnis) (s : Sachverhalt) (v : Verlangen) (h : pruefe s ≠ .erfuellt) :
    aufnahme Geltung.neu z s v ≠ .geprueft (.nachVerlangen .zulaessig) := by
  have hv : aufVerlangen s v = .voraussetzungenFehlen := by simp [aufVerlangen, h]
  unfold aufnahme anwenden
  rw [hv]
  split <;> (try split) <;> simp

/-- § 6: vollständig mit Zeugnis, ohne Zeugnis, vor der Novelle. -/
theorem ubgAufnahme_beispiele :
    aufnahme Geltung.neu ⟨true, true⟩ Voraussetzungen.voll Voraussetzungen.wirksam = .geprueft (.nachVerlangen .zulaessig) ∧
    aufnahme Geltung.neu ⟨false, false⟩ Voraussetzungen.voll Voraussetzungen.wirksam = .geprueft .keinZeugnis ∧
    aufnahme ⟨some ⟨2023, 6, 30⟩, none⟩ ⟨true, true⟩ Voraussetzungen.voll Voraussetzungen.wirksam = .nichtNeueFassung ∧
    dokumentation Geltung.neu Voraussetzungen.voll = .geprueft (.krankengeschichte, true) ∧
    dokumentation Geltung.neu ⟨false, true, false⟩ = .geprueft (.krankengeschichteOderSonstGeeignet, true) ∧
    hinweise Geltung.neu true = .geprueft [.patientenanwalt, .vertretungNach14, .auskunftNach15] := by
  decide

/-- § 6 Abs 4: Vertreter und Vertrauensperson; Angehöriger oder Einrichtung; das Zeugnis geht nur an einen Vertreter. -/
theorem ubgAufnahme_verstaendigung_beispiele :
    verstaendigung Geltung.neu true ⟨true, false, false, true⟩ = .geprueft ⟨true, false, true, true⟩ ∧
    verstaendigung Geltung.neu true ⟨false, true, false, false⟩ = .geprueft ⟨false, true, false, false⟩ ∧
    verstaendigung Geltung.neu false ⟨true, true, true, true⟩ = .geprueft ⟨false, false, false, false⟩ := by
  decide

end AustrianLawLean.UbG.AufnahmeAufVerlangen
