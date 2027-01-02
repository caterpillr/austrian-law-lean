/-!
# Arzneimittel: Verwaltungsstrafen und Verfall (§§ 83, 84 AMG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Arzneimittelgesetz (AMG, Gesetzesnummer `10010441`): § 83 (`NOR40256854`), § 84 (`NOR40259699`). Eine Abfrage der
Paragraphenliste mit Fassungsdatum 1. Juni 2028 liefert dieselben Dokumentnummern; eine kundgemachte künftige Fassung gibt es nicht. Die Strafe des Rezeptpflichtgesetzes (bis 3 600 Euro) steht in
`AMG.Rezeptpflicht`, die des Apothekengesetzes in `ApothekenG.Betrieb`.

Zitate:
* **§ 83 Abs 1 AMG** (Auswahl der Tatbestände): „Wer […] 1a. als Antragsteller auf Genehmigung für den Vertrieb im Parallelimport entgegen § 10c Abs. 5 die unverzügliche Anzeige an den
  Zulassungsinhaber bzw. Inhaber der Registrierung unterlässt, […] 3. Arzneispezialitäten entgegen § 17 oder § 17a oder einer Verordnung gemäß § 17 Abs. 5 oder 9 in Verkehr bringt, […] 5. Arzneimittel
  entgegen den §§ 57, 58 und 59 oder entgegen einer durch Verordnung gemäß § 59 Abs. 3 festgelegten Abgabebefugnis oder entgegen § 59a Abs. 5 oder 6 oder den Anforderungen einer Verordnung gemäß § 59a
  Abs. 5 abgibt, 5a. Arzneispezialitäten entgegen § 59a Abs. 1 bis 3 im Fernabsatz anbietet, […] macht sich, wenn die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren
  Handlung bildet, einer Verwaltungsübertretung schuldig und ist mit Geldstrafe bis zu 7 500 Euro, im Wiederholungsfalle bis zu 14 000 Euro zu bestrafen.“ **Abs 2:** „Der Versuch ist strafbar.“
* **§ 84 Abs 1 AMG** (Auswahl der Tatbestände): „Wer 1. Arzneimittel in Verkehr bringt, die im Sinne des § 3 schädliche Wirkungen haben, […] 5. Arzneimittel, die gemäß §§ 7 der Zulassung oder 7a der
  Bewilligung unterliegen, ohne Zulassung bzw. Bewilligung oder nicht entsprechend der Zulassung bzw. Bewilligung im Inland abgibt oder für die Abgabe im Inland bereithält […] 9. Arzneispezialitäten, die
  gemäß § 10c der Genehmigung für den Vertrieb im Parallelimport unterliegen, ohne Genehmigung oder nicht entsprechend der Genehmigung abgibt oder für die Abgabe im Inland bereithält […] 19. Werbung betreibt,
  die nicht den §§ 50 bis 55b entspricht, 20. entgegen § 55a oder einer auf seiner Grundlage erlassenen Verordnung eine Prämie, finanzielle oder materielle Vorteile fordert, sich versprechen lässt oder annimmt,
  […] macht sich, wenn die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet, einer Verwaltungsübertretung schuldig und ist mit Geldstrafe bis zu 25 000 Euro,
  im Wiederholungsfalle bis zu 50 000 Euro zu bestrafen.“ **Abs 2:** „Der Versuch ist strafbar.“
* **§ 84 Abs 3 AMG:** „Im Straferkenntnis nach Abs. 1 Z 1, 2, 3, 5, 6, 7, 7a, 8, 9, 16, 17 und 32 kann auf den Verfall der den Gegenstand der strafbaren Handlung bildenden Arzneimittel erkannt werden. Auf den
  Verfall kann auch selbständig erkannt werden, wenn keine bestimmte Person verfolgt oder bestraft werden kann.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "AMG §84" --gericht Vwgh` (28 Treffer, die ersten zehn gelesen, 9. Dezember 2026). Die Rechtssätze betreffen überwiegend die Fassung vor 2002 und das Zusammenspiel mit der Abgrenzungsverordnung und dem
Verwaltungsstrafrecht (§ 44a VStG), nicht die Strafhöhe; zur Höhe der Strafrahmen wurde keine Entscheidung gefunden. Das Modell gibt nur den gesetzlichen Rahmen, nie eine zu verhängende Strafe.

## Annahmen (Lesart)

* **Rahmen:** Das Modell nennt je Tatbestand den Höchstbetrag, nicht die Strafe im Einzelfall (Ermessen, Verschulden, Strafzumessung nach dem VStG). „Im Wiederholungsfalle“ nimmt es als Parameter `wiederholung`; wann eine Wiederholung vorliegt,
  sagt das Gesetz nicht.
* **Auswahl der Tatbestände:** § 83 hat 16 und § 84 hat über 30 Ziffern; das Modell bildet neun ab, die zu den Regeln der übrigen Module passen. Ob ein Verhalten unter eine Ziffer fällt, hängt von den Merkmalen der Ziffer ab, die das Modell nicht prüft
  (`Tatbestand` ist die Einstufung des Aufrufers).
* **Subsidiarität:** Die Verwaltungsübertretung gilt nur, „wenn die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung bildet“ (etwa § 82b AMG, `gerichtlichStrafbar`).

## Befunde

Sätze, die nur die Definition entfalten, sind in den Docstrings als „ausgewiesen“ gekennzeichnet (`wiederholung_nie_weniger`, `schwere_tatbestaende`, `verfall_nur_nach_84`); die übrigen Sätze und die Beispiele zeigen mehr.

* **Der Wiederholungsfall hat stets den höheren Rahmen (`wiederholung_nie_weniger`):** Im Wiederholungsfall ist der Höchstbetrag höher als beim ersten Mal (um 6 500 Euro in § 83, um 25 000 Euro in § 84).
* **Zulassung, Parallelimport und Werbung stehen im höheren Rahmen als Abgabe und Fernabsatz (`schwere_tatbestaende`):** Selbst der Wiederholungsrahmen des § 83 liegt unter dem Rahmen des § 84 beim ersten Mal. Abgabe ohne Zulassung (§ 84 Abs 1 Z 5), ohne Parallelimport-Genehmigung (Z 9) und unzulässige Werbung (Z 19) kosten bis 25 000 Euro (50 000 Euro bei
  Wiederholung); die Abgabe entgegen § 59 (§ 83 Abs 1 Z 5) und das Anbieten im Fernabsatz ohne Anzeige (Z 5a) nur bis 7 500 Euro (14 000 Euro).
* **Verfall nur im Rahmen des § 84 (`verfall_nur_nach_84`):** Der Verfall der Arzneimittel kann nur bei den Ziffern des § 84 Abs 3 ausgesprochen werden; § 83 kennt keinen Verfall. Bei unzulässiger Werbung (Z 19) und bei Vorteilen (Z 20) gibt es ihn nicht.

## Nicht modelliert

* Die übrigen Tatbestände stehen in `AMG.Verwaltungsstraftaten`, die Fälschung und Einziehung (§§ 82b, 82c) in `AMG.Faelschung`, Aufhebung und Unterlassungsklage (§§ 85, 85a) in `AMG.Aufhebung`. Strafzumessung und Verjährung sind
  nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 83, 84 AMG (Verwaltungsstrafrahmen 7 500 und 25 000 Euro, Wiederholung, Verfall, Subsidiarität) | `wiederholung_nie_weniger`, `schwere_tatbestaende`, `verfall_nur_nach_84`

namespace AustrianLawLean.AMG.Strafen

/-- Einige Tatbestände des § 83 und des § 84 Abs 1 AMG (Auswahl, siehe Dateikopf). -/
inductive Tatbestand where
  /-- § 83 Abs 1 Z 1a: Antragsteller auf Genehmigung des Parallelimports unterlässt die Anzeige an den Zulassungsinhaber (§ 10c Abs 5). -/
  | parallelimportAnzeigeUnterlassen
  /-- § 83 Abs 1 Z 3: Inverkehrbringen entgegen den Kennzeichnungsregeln (§ 17, § 17a). -/
  | kennzeichnungMangelhaft
  /-- § 83 Abs 1 Z 5: Abgabe entgegen §§ 57, 58 und 59. -/
  | abgabeEntgegenParagraph59
  /-- § 83 Abs 1 Z 5a: Anbieten im Fernabsatz entgegen § 59a Abs 1 bis 3. -/
  | fernabsatzOhneAnzeige
  /-- § 84 Abs 1 Z 1: Inverkehrbringen von Arzneimitteln mit schädlichen Wirkungen (§ 3). -/
  | schaedlichesArzneimittel
  /-- § 84 Abs 1 Z 5: Abgabe oder Bereithalten ohne Zulassung (§ 7). -/
  | ohneZulassungAbgeben
  /-- § 84 Abs 1 Z 9: Parallelimport ohne Genehmigung (§ 10c). -/
  | parallelimportOhneGenehmigung
  /-- § 84 Abs 1 Z 19: Werbung entgegen §§ 50 bis 55b. -/
  | werbungUnzulaessig
  /-- § 84 Abs 1 Z 20: Fordern oder Annehmen von Prämien und Vorteilen entgegen § 55a. -/
  | vorteilFordernOderAnnehmen
  deriving DecidableEq, Repr

/-- Der Strafrahmen einer Verwaltungsübertretung in Cent: Höchstbetrag beim ersten Mal und im Wiederholungsfall, und ob Verfall möglich ist. -/
structure Rahmen where
  /-- Höchste Geldstrafe in Cent. -/
  hoechstens : Nat
  /-- Höchste Geldstrafe im Wiederholungsfall in Cent. -/
  wiederholung : Nat
  /-- Der Verfall der Arzneimittel kann ausgesprochen werden. -/
  verfallMoeglich : Bool
  deriving DecidableEq, Repr

/-- Rahmen des § 83 Abs 1: bis 7 500 Euro, im Wiederholungsfall bis 14 000 Euro; kein Verfall.
    * @key 10010441/p83/abs1/s1 -/
def rahmen83 : Rahmen := ⟨750000, 1400000, false⟩

/-- Rahmen des § 84 Abs 1: bis 25 000 Euro, im Wiederholungsfall bis 50 000 Euro. Verfall nach Abs 3 nur bei den dort genannten Ziffern (hier: Z 1, 5 und 9 unter den modellierten).
    * @key p84/abs1/s1 -/
def rahmen84 (verfall : Bool) : Rahmen := ⟨2500000, 5000000, verfall⟩

/-- Der Rahmen je Tatbestand (§ 83 Abs 1, § 84 Abs 1 und 3). -/
def rahmen : Tatbestand → Rahmen
  | .parallelimportAnzeigeUnterlassen => rahmen83
  | .kennzeichnungMangelhaft => rahmen83
  | .abgabeEntgegenParagraph59 => rahmen83
  | .fernabsatzOhneAnzeige => rahmen83
  | .schaedlichesArzneimittel => rahmen84 true
  | .ohneZulassungAbgeben => rahmen84 true
  | .parallelimportOhneGenehmigung => rahmen84 true
  | .werbungUnzulaessig => rahmen84 false
  | .vorteilFordernOderAnnehmen => rahmen84 false

/-- Ergebnis der Strafbarkeit nach dem AMG: Verwaltungsübertretung mit Rahmen oder gerichtlich strafbar (dann gilt die Verwaltungsstrafe nicht). -/
inductive Strafbarkeit where
  /-- Verwaltungsübertretung mit Geldstrafe bis zum Höchstbetrag in Cent. -/
  | verwaltungsstrafe (hoechstens : Nat) (verfallMoeglich : Bool)
  /-- Die Tat bildet den Tatbestand einer gerichtlich strafbaren Handlung: keine Verwaltungsübertretung (Subsidiarität). -/
  | gerichtlichStrafbar
  deriving DecidableEq, Repr

/-- § 83 und § 84: Die Strafbarkeit einer Tat. `gerichtlichStrafbar`: Die Tat bildet den Tatbestand einer in die Zuständigkeit der Gerichte fallenden strafbaren Handlung. `wiederholung`: Wiederholungsfall. -/
def strafbarkeit (t : Tatbestand) (gerichtlichStrafbar wiederholung : Bool) : Strafbarkeit :=
  if gerichtlichStrafbar then .gerichtlichStrafbar
  else .verwaltungsstrafe (if wiederholung then (rahmen t).wiederholung else (rahmen t).hoechstens) (rahmen t).verfallMoeglich

/-- Befund: Im Wiederholungsfall ist der Höchstbetrag stets höher als beim ersten Mal. (ausgewiesen: entfaltet die Definition) -/
theorem wiederholung_nie_weniger (t : Tatbestand) : (rahmen t).hoechstens < (rahmen t).wiederholung := by
  cases t <;> decide

/-- Befund: Die Tatbestände des § 84 haben einen höheren Rahmen als die des § 83. (ausgewiesen: entfaltet die Definition) -/
theorem schwere_tatbestaende (t : Tatbestand) (h : t ∈ [.schaedlichesArzneimittel, .ohneZulassungAbgeben, .parallelimportOhneGenehmigung, .werbungUnzulaessig, .vorteilFordernOderAnnehmen])
    (u : Tatbestand) (hu : u ∈ [.parallelimportAnzeigeUnterlassen, .kennzeichnungMangelhaft, .abgabeEntgegenParagraph59, .fernabsatzOhneAnzeige]) :
    (rahmen u).wiederholung < (rahmen t).hoechstens := by
  simp only [List.mem_cons, List.not_mem_nil, or_false] at h hu
  rcases h with h | h | h | h | h <;> rcases hu with hu | hu | hu | hu <;> subst h hu <;> decide

/-- Befund: Verfall der Arzneimittel ist nur bei Tatbeständen des § 84 möglich, und dort nicht bei unzulässiger Werbung und bei Vorteilen. (ausgewiesen: entfaltet die Definition) -/
theorem verfall_nur_nach_84 (t : Tatbestand) (h : (rahmen t).verfallMoeglich = true) :
    t = .schaedlichesArzneimittel ∨ t = .ohneZulassungAbgeben ∨ t = .parallelimportOhneGenehmigung := by
  cases t <;> simp_all [rahmen, rahmen83, rahmen84]

/-- Beispiele: Abgabe ohne Zulassung: bis 25 000 Euro, im Wiederholungsfall bis 50 000 Euro, mit Verfall; unzulässige Werbung: derselbe Rahmen, aber ohne Verfall; Abgabe durch einen Nichtberechtigten (§ 59): bis 7 500 Euro; gerichtlich strafbar: keine Verwaltungsstrafe. -/
theorem strafe_beispiele :
    strafbarkeit .ohneZulassungAbgeben false false = .verwaltungsstrafe 2500000 true ∧
    strafbarkeit .ohneZulassungAbgeben false true = .verwaltungsstrafe 5000000 true ∧
    strafbarkeit .werbungUnzulaessig false false = .verwaltungsstrafe 2500000 false ∧
    strafbarkeit .abgabeEntgegenParagraph59 false false = .verwaltungsstrafe 750000 false ∧
    strafbarkeit .abgabeEntgegenParagraph59 false true = .verwaltungsstrafe 1400000 false ∧
    strafbarkeit .ohneZulassungAbgeben true false = .gerichtlichStrafbar := by
  decide

end AustrianLawLean.AMG.Strafen
