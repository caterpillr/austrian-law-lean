/-!
# Abfallwirtschaftsgesetz 2002: Abfallhierarchie und zulässige Abweichung (§ 1 Abs 2 und 2a AWG 2002)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Abfallwirtschaftsgesetz 2002 (AWG 2002, Gesetzesnummer 20002086) § 1
(`NOR40239295`). Die Bestimmung lautet in der Fassung vom 1. Jänner 2031 (Abfrage mit `--datum 2031-01-01`) gleich; eine kundgemachte
künftige Fassung gibt es nicht (RIS-Abfrage vom 9. 12. 2026, auch `ris.py aenderungen` ohne Treffer zum AWG).

Zitate:
* **§ 1 Abs 2 AWG:** „Diesem Bundesgesetz liegt folgende Hierarchie zugrunde: 1. Abfallvermeidung; 2. Vorbereitung zur Wiederverwendung; 3. Recycling; 4. sonstige Verwertung, zB energetische Verwertung; 5. Beseitigung.“
* **§ 1 Abs 2a Z 1 AWG:** „Es sind die ökologische Zweckmäßigkeit und technische Möglichkeit zu berücksichtigen sowie, dass die dabei entstehenden Mehrkosten im Vergleich zu anderen Verfahren der Abfallbehandlung nicht unverhältnismäßig sind und ein Markt für die gewonnenen Stoffe oder die gewonnene Energie vorhanden ist oder geschaffen werden kann.“
* **§ 1 Abs 2a Z 2 AWG:** „Eine Abweichung von dieser Hierarchie ist zulässig, wenn eine gesamthafte Betrachtung hinsichtlich der gesamten Auswirkungen bei der Erzeugung und Verwendung eines Produktes sowie der Sammlung und Behandlung der nachfolgend anfallenden Abfälle bei bestimmten Abfallströmen unter Berücksichtigung von Z 1 ergibt, dass eine andere Option das beste Ergebnis unter dem Aspekt des Umweltschutzes erbringt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (9. 12. 2026): `ris.py judikatur "AWG 2002 §1" --gericht Vwgh --text` und `ris.py judikatur "AWG 2002 §2" --gericht Vwgh --text`. Eine Entscheidung zur Abfallhierarchie des § 1 Abs 2 und 2a, die eine
Rechenregel stützen würde, wurde in den gelesenen Rechtssätzen nicht gefunden. Das Modell folgt dem Wortlaut; die Wertungen der Z 1 und der gesamthaften Betrachtung der Z 2 sind Eingaben.

## Befunde

* **Die Hierarchie ist eine Rangfolge von fünf Stufen (`rang_gesamt`)**; jede Stufe hat einen eigenen Rang, kein Rang kommt zweimal vor (`rang_injektiv`).
* **Die gewählte Stufe darf niedriger sein als eine mögliche höhere nur nach der gesamthaften Betrachtung (`abweichung_ohne_gesamtbetrachtung_unzulaessig`, `abweichung_mit_gesamtbetrachtung_zulaessig`)**; ist keine höhere Option
  zumutbar (alle vier Bedingungen der Z 1), bleibt die Hierarchie eingehalten (`ohne_zumutbare_hoehere_befolgt`).
* **Die Vermeidung steht ganz oben:** Wer die Abfallvermeidung wählt, hält die Hierarchie immer ein (`vermeidung_immer_befolgt`).

**Annahmen:** (1) Ob eine höhere Option zumutbar ist (ökologisch zweckmäßig, technisch möglich, Mehrkosten nicht unverhältnismäßig, Markt vorhanden), und ob die gesamthafte Betrachtung die gewählte Option als beste ausweist, sind **Eingaben**; das Gesetz gibt keine Schwellen vor.
(2) Das Modell prüft die Hierarchie für eine einzelne Entscheidung zwischen Behandlungsoptionen. Dass die Hierarchie, wie der Wortlaut sagt, „zugrunde liegt“ und nicht selbst eine Pflicht mit Sanktion ist, wird nicht modelliert; Verstöße
sind Verstöße gegen die Pflichten des AWG (siehe `AWG.Strafen`).

## Nicht modelliert

* Die Ziele des Abs 1, die Beseitigung im Einzelnen (Abs 2a Z 3), die Förderung der Kreislaufwirtschaft und die Zielvorgaben (Abs 2a Z 4, Anhang 1a), Anreize (Abs 2a Z 5), das öffentliche Interesse (Abs 3) und die Entsorgungsautarkie (Abs 4).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.AWG.Hierarchie

/-- Die fünf Stufen der Abfallhierarchie (§ 1 Abs 2 AWG, in dieser Reihenfolge von der besten zur schwächsten). -/
inductive Stufe where
  /-- Z 1: Abfallvermeidung. -/
  | vermeidung
  /-- Z 2: Vorbereitung zur Wiederverwendung. -/
  | vorbereitungWiederverwendung
  /-- Z 3: Recycling. -/
  | recycling
  /-- Z 4: sonstige Verwertung, zB energetische Verwertung. -/
  | sonstigeVerwertung
  /-- Z 5: Beseitigung. -/
  | beseitigung
  deriving DecidableEq, Repr

/-- Der Rang einer Stufe nach § 1 Abs 2 AWG: 1 für die Vermeidung bis 5 für die Beseitigung (kleiner heißt höher in der Hierarchie). -/
def Stufe.rang : Stufe → Nat
  | .vermeidung => 1
  | .vorbereitungWiederverwendung => 2
  | .recycling => 3
  | .sonstigeVerwertung => 4
  | .beseitigung => 5

/-- Eine Behandlungsoption mit den vier Wertungen des § 1 Abs 2a Z 1 AWG als Eingaben: ökologisch zweckmäßig, technisch möglich, Mehrkosten nicht unverhältnismäßig, Markt vorhanden oder schaffbar. -/
structure Variante where
  /-- Die Stufe der Hierarchie, der die Option angehört (§ 1 Abs 2). -/
  stufe : Stufe
  /-- Ökologisch zweckmäßig (Abs 2a Z 1). -/
  oekologischZweckmaessig : Bool
  /-- Technisch möglich (Abs 2a Z 1). -/
  technischMoeglich : Bool
  /-- Mehrkosten im Vergleich zu anderen Verfahren nicht unverhältnismäßig (Abs 2a Z 1). -/
  mehrkostenVerhaeltnismaessig : Bool
  /-- Ein Markt für die gewonnenen Stoffe oder die gewonnene Energie ist vorhanden oder kann geschaffen werden (Abs 2a Z 1). -/
  marktVorhanden : Bool
  deriving DecidableEq, Repr

/-- Alle vier Bedingungen des § 1 Abs 2a Z 1 AWG sind erfüllt: Die Option ist zumutbar. -/
def Variante.zumutbar (o : Variante) : Bool :=
  o.oekologischZweckmaessig && o.technischMoeglich && o.mehrkostenVerhaeltnismaessig && o.marktVorhanden

/-- Ausgang der Prüfung einer Entscheidung gegen die Hierarchie. -/
inductive Ergebnis where
  /-- Es gibt keine zumutbare Option mit höherem Rang: die Hierarchie ist eingehalten. -/
  | hierarchieBefolgt
  /-- Eine zumutbare höhere Option wäre möglich, die gesamthafte Betrachtung rechtfertigt aber die gewählte (§ 1 Abs 2a Z 2). -/
  | abweichungZulaessig
  /-- Eine zumutbare höhere Option wäre möglich, und die gesamthafte Betrachtung trägt die Abweichung nicht. -/
  | abweichungUnzulaessig
  deriving DecidableEq, Repr

/-- § 1 Abs 2 und 2a AWG: Die gewählte Option wird gegen die möglichen Optionen geprüft. Gibt es eine zumutbare Option mit höherem Rang (kleinere Rangzahl), ist die Wahl nur zulässig, wenn die gesamthafte Betrachtung
    (Abs 2a Z 2) sie als die beste unter dem Aspekt des Umweltschutzes ausweist; sonst ist die Hierarchie eingehalten. -/
def beurteile (gewaehlt : Variante) (moegliche : List Variante) (gesamtbetrachtungGewaehlteBeste : Bool) : Ergebnis :=
  if moegliche.any (fun o => decide (o.stufe.rang < gewaehlt.stufe.rang) && o.zumutbar) then
    if gesamtbetrachtungGewaehlteBeste then .abweichungZulaessig else .abweichungUnzulaessig
  else .hierarchieBefolgt

/-- Der Rang ist nie null und höchstens fünf. -/
theorem rang_beschraenkt (s : Stufe) : 1 ≤ s.rang ∧ s.rang ≤ 5 := by
  cases s <;> decide

/-- Zwei verschiedene Stufen haben verschiedene Ränge: jede Stufe hat ihren eigenen Platz. -/
theorem rang_injektiv (a b : Stufe) (h : a.rang = b.rang) : a = b := by
  cases a <;> cases b <;> simp_all [Stufe.rang]

/-- Je zwei Stufen sind vergleichbar: Die Hierarchie ist eine Rangfolge ohne Lücken. -/
theorem rang_gesamt (a b : Stufe) : a.rang < b.rang ∨ a = b ∨ b.rang < a.rang := by
  cases a <;> cases b <;> decide

/-- Wer die Abfallvermeidung wählt, hält die Hierarchie ein, was immer sonst möglich wäre: Keine Stufe hat einen kleineren Rang als 1. -/
theorem vermeidung_immer_befolgt (o : Variante) (h : o.stufe = .vermeidung) (moegliche : List Variante) (g : Bool) :
    beurteile o moegliche g = .hierarchieBefolgt := by
  have hr : ∀ x : Variante, ¬ (decide (x.stufe.rang < o.stufe.rang) = true) := by
    intro x hx
    have h1 := of_decide_eq_true hx
    have h2 := (rang_beschraenkt x.stufe).1
    have h3 : o.stufe.rang = 1 := by rw [h]; rfl
    omega
  have hany : moegliche.any (fun x => decide (x.stufe.rang < o.stufe.rang) && x.zumutbar) = false := by
    rw [List.any_eq_false]
    intro x _ hx
    simp only [Bool.and_eq_true] at hx
    exact hr x hx.1
  simp [beurteile, hany]

/-- (Definitionssatz, ausgewiesen: entfaltet `beurteile`.) Ohne zumutbare höhere Option ist die Hierarchie eingehalten: Auch wenn eine höhere Option vorhanden ist, genügt es, dass eine der vier Bedingungen der Z 1 fehlt. -/
theorem ohne_zumutbare_hoehere_befolgt (gewaehlt : Variante) (moegliche : List Variante) (g : Bool)
    (h : ∀ o ∈ moegliche, o.zumutbar = false ∨ ¬ (o.stufe.rang < gewaehlt.stufe.rang)) :
    beurteile gewaehlt moegliche g = .hierarchieBefolgt := by
  have hany : moegliche.any (fun x => decide (x.stufe.rang < gewaehlt.stufe.rang) && x.zumutbar) = false := by
    rw [List.any_eq_false]
    intro x hx hxx
    simp only [Bool.and_eq_true, decide_eq_true_eq] at hxx
    rcases h x hx with h1 | h1
    · rw [hxx.2] at h1; exact Bool.noConfusion h1
    · exact h1 hxx.1
  simp [beurteile, hany]

/-- (Definitionssatz, ausgewiesen: entfaltet `beurteile`.) Eine Abweichung von einer zumutbaren höheren Option ohne tragende gesamthafte Betrachtung ist unzulässig. -/
theorem abweichung_ohne_gesamtbetrachtung_unzulaessig (gewaehlt hoeher : Variante) (rest : List Variante)
    (hr : hoeher.stufe.rang < gewaehlt.stufe.rang) (hz : hoeher.zumutbar = true) :
    beurteile gewaehlt (hoeher :: rest) false = .abweichungUnzulaessig := by
  simp [beurteile, hr, hz]

/-- (Definitionssatz, ausgewiesen: entfaltet `beurteile`.) Mit tragender gesamthafter Betrachtung ist dieselbe Abweichung zulässig (§ 1 Abs 2a Z 2). -/
theorem abweichung_mit_gesamtbetrachtung_zulaessig (gewaehlt hoeher : Variante) (rest : List Variante)
    (hr : hoeher.stufe.rang < gewaehlt.stufe.rang) (hz : hoeher.zumutbar = true) :
    beurteile gewaehlt (hoeher :: rest) true = .abweichungZulaessig := by
  simp [beurteile, hr, hz]

/-- Eine Option mit allen vier erfüllten Bedingungen (Beispiel). -/
def zumutbareOption (s : Stufe) : Variante := ⟨s, true, true, true, true⟩

/-- Eine Option, deren Mehrkosten unverhältnismäßig sind (Beispiel). -/
def teureOption (s : Stufe) : Variante := ⟨s, true, true, false, true⟩

/-- Nicht-Leerheit: Alle drei Ausgänge werden erreicht. Wer beseitigt, obwohl Recycling zumutbar wäre, weicht ab: unzulässig ohne, zulässig mit gesamthafter Betrachtung. Ist das Recycling wegen unverhältnismäßiger Mehrkosten nicht zumutbar,
    ist die Beseitigung hierarchiekonform. -/
theorem alle_ausgaenge :
    beurteile (zumutbareOption .beseitigung) [zumutbareOption .recycling] false = .abweichungUnzulaessig ∧
    beurteile (zumutbareOption .beseitigung) [zumutbareOption .recycling] true = .abweichungZulaessig ∧
    beurteile (zumutbareOption .beseitigung) [teureOption .recycling] false = .hierarchieBefolgt := by
  decide

end AustrianLawLean.AWG.Hierarchie
