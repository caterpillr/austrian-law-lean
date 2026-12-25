import AustrianLawLean.AVG.Fristen
import AustrianLawLean.EuWO.Mandatsverteilung

/-!
# Nationalratswahl: Vorzugsstimmen (§§ 79, 98, 102 und 108 NRWO 1992)

Fassung: RIS, geltende Fassungen am 25. Dezember 2026 (Gesetzesnummer `10001199`): § 79 (`NOR40191139`), § 98
(`NOR40177086`), § 102 (`NOR40177089`), § 108 (`NOR40177092`). Quelle aller Zitate: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0.

§ 79 Abs 5 NRWO 1992: „(5) Die Bezeichnung eines Bewerbers durch den Wähler gilt als nicht beigesetzt, wenn mehrere
Bewerber bezeichnet wurden oder der Bewerber einer Parteiliste, der nicht Bewerber der vom Wähler gewählten Partei
ist.“

§ 98 Abs 3 NRWO 1992: „(3) Die zu vergebenden Mandate werden zunächst der Reihe nach jenen Regionalbewerbern
zugewiesen, die Vorzugsstimmen im Ausmaß von mindestens 14 % der auf ihre Partei im Regionalwahlkreis entfallenden
gültigen Stimmen erzielt haben.“

§ 102 Abs 3 NRWO 1992: „(3) Die zu vergebenden Mandate werden zunächst der Reihe nach jenen Bewerbern zugewiesen, die
mindestens so viele Vorzugsstimmen, wie die Wahlzahl beträgt, oder Vorzugsstimmen im Ausmaß von mindestens 10 % der
auf ihre Partei im Landeswahlkreis entfallenden gültigen Stimmen erzielt haben.“

§ 108 Abs 2 NRWO 1992: „(2) Die im dritten Ermittlungsverfahren zugeteilten Mandate (§ 107) werden zunächst der Reihe
nach jenen Bewerbern zugewiesen, die im Bundesgebiet Vorzugsstimmen im Ausmaß von mindestens 7 % der auf ihre Partei
entfallenden gültigen Stimmen erzielt haben.“

## Geltungsbeginn

Die Schwellen von 14, 10 und 7 Prozent stehen in den Fassungen ab 18. April 2013 (§ 98 `NOR40148883`, § 102
`NOR40148885`, § 108 `NOR40148888`), seit 2016 in den geltenden Dokumenten mit denselben Zahlen. Davor galt anderes
(§ 98 `NOR40129367`: die halbe Wahlzahl oder ein Sechstel der Parteistimmen). Die Funktionen mit Wahltag geben für
Wahltage vor dem 18. April 2013 `none`; das Übergangsrecht des § 129 Abs 5 nennt für BGBl. I Nr. 66/2013 im RIS kein
Datum, die Grenze ist deshalb die erste im RIS geführte Fassung (Lesart).

## Rechtsprechung

* **VfGH 12. 12. 2006, WI-5/06** (`ECLI:AT:VFGH:2006:WI5.2006`, VfSlg 18.036): keine Bedenken gegen die 4-%-Hürde; die
  Regelungen über die Regionalwahlkreise, ausdrücklich §§ 97 und 98, haben ihre verfassungsgesetzliche Grundlage in
  Art 26 Abs 2 B-VG. Zur alten Vorzugsstimmenschwelle ergangen, hier nur für den Bestand des Regionalverfahrens.
* Abfragen im VfGH zu „NRWO §79“ (0 Rechtssätze), „NRWO §98“ (1, oben), 25. 12. 2026.

## Befunde

* **Die Schwellen:** 14 % im Regionalwahlkreis, 10 % im Landeswahlkreis (oder die Wahlzahl), 7 % im Bundesgebiet,
  jeweils der Parteistimmen dieser Ebene.
* **Im Landeswahlkreis genügt die Wahlzahl auch unter 10 %.**
* **Wer die Schwelle erreicht, steht vor jedem, der sie nicht erreicht**, und die Reihung enthält jeden Listenplatz
  genau einmal (`schwelle_vor_liste`, `reihung_perm`).

## Nicht modelliert

* Die Zählung der Vorzugsstimmen in Protokollen (§ 98 Abs 2, § 102 Abs 2, § 108 Abs 1, § 91) und die Niederschriften
  (§§ 99, 108 Abs 4 bis 7): Verfahren der Behörden.
* Die Gültigkeit des Stimmzettels selbst und die Vorzugsstimme auf einem Stimmzettel ohne Parteibezeichnung
  (§§ 80 bis 83, 91).
* Wann eine Eintragung eindeutig ist (§ 79 Abs 2 und 4): Wertung, hier Eingabe.
* Die Wahlzahl und die Zahl der Mandate sind Eingaben (zur Berechnung siehe `NRWO.Mandatsverteilung`).
* @nicht-modelliert 10001199/p79/abs2: Wann eine Eintragung auf der Bundes- oder Landesliste eindeutig ist: Wertung, hier in der Eingabe `bezeichnet`.
* @nicht-modelliert 10001199/p79/abs3: Zeichen für eine Regionalvorzugsstimme: Wertung, Eingabe.
* @nicht-modelliert 10001199/p79/abs4: Andere eindeutige Kennzeichnung: Wertung, Eingabe.
* @nicht-modelliert 10001199/p98/abs2: Ermittlung der Vorzugsstimmensummen durch die Landeswahlbehörde.
* @nicht-modelliert 10001199/p102/abs2: Ermittlung der Vorzugsstimmensummen durch die Landeswahlbehörde.
* @nicht-modelliert 10001199/p108/abs1: Ermittlung der Vorzugsstimmensummen durch die Bundeswahlbehörde.
* @nicht-modelliert 10001199/p108/abs4: Zusammenfassung des Ergebnisses.
* @nicht-modelliert 10001199/p108/abs5: Niederschrift.
* @nicht-modelliert 10001199/p108/abs6: Verlautbarung.
* @nicht-modelliert 10001199/p108/abs7: Zusammenstellung für Wahlbeobachter.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 79, 98, 102, 108 NRWO 1992: Vorzugsstimmen | `regional_grenze`, `schwelle_vor_liste`

namespace AustrianLawLean.NRWO.Vorzugsstimmen

open AustrianLawLean.EuWO.Mandatsverteilung (einfuegen)

/-- Erste im RIS geführte Fassung mit den heutigen Schwellen: 18. April 2013, als Tageszahl. -/
def geltungsbeginn : Nat := AVG.Fristen.tagNr 2013 4 18

/-- Die drei Ermittlungsverfahren. -/
inductive Ebene where
  /-- § 98: Regionalparteiliste. -/
  | region
  /-- § 102: Landesparteiliste; `wahlzahl` ist die des Landeswahlkreises (§ 96 Abs 7). -/
  | land (wahlzahl : Nat)
  /-- § 108: Bundesparteiliste. -/
  | bund
  deriving DecidableEq, Repr

/-- Die Schwelle: `partei` sind die gültigen Stimmen der Partei auf dieser Ebene, `vorzug` die Vorzugsstimmen des
    Bewerbers. `none` für einen Wahltag vor `geltungsbeginn`.
    @key 10001199/p98/abs3/satz1
    @key 10001199/p102/abs3/satz1
    @key 10001199/p108/abs2/satz1 -/
def schwelle (wahltag : Nat) (e : Ebene) (partei vorzug : Nat) : Option Bool :=
  if wahltag < geltungsbeginn then none else some <|
    match e with
    | .region => decide (14 * partei ≤ 100 * vorzug)
    | .land w => decide (w ≤ vorzug) || decide (10 * partei ≤ 100 * vorzug)
    | .bund => decide (7 * partei ≤ 100 * vorzug)

/-- Die Schwelle als `Bool` für Wahltage ab `geltungsbeginn`. -/
def erreicht (e : Ebene) (partei vorzug : Nat) : Bool := schwelle geltungsbeginn e partei vorzug == some true

/-- § 98 Abs 3 und 4, § 102 Abs 3 und 4, § 108 Abs 2 und 3: zuerst die Bewerber mit Schwelle, nach Vorzugsstimmen
    fallend, bei Gleichstand nach dem Platz auf der Liste; dann die übrigen in der Reihenfolge der Liste.
    `vorzuege`: Vorzugsstimmen je Listenplatz (Index 0 ist Platz 1).
    @key 10001199/p98/abs3/satz2-3
    @key 10001199/p98/abs4
    @key 10001199/p102/abs3/satz2-3
    @key 10001199/p102/abs4
    @key 10001199/p108/abs2/satz2-3
    @key 10001199/p108/abs3/satz1-2 -/
def reihung (e : Ebene) (partei : Nat) (vorzuege : List Nat) : List Nat :=
  ((List.range vorzuege.length).filter fun i => erreicht e partei (vorzuege.getD i 0)).foldr (einfuegen vorzuege) [] ++
    (List.range vorzuege.length).filter fun i => !erreicht e partei (vorzuege.getD i 0)

/-- Die Mandate einer Partei an ihre Bewerber: die ersten `mandate` der Reihung, nachdem jene ausgeschieden sind,
    die schon ein Mandat haben (§ 102 Abs 1 Satz 2; im ersten Verfahren ist `vergeben` leer).
    @key 10001199/p98/abs1
    @key 10001199/p102/abs1/satz1-2 -/
def gewaehlt (wahltag : Nat) (e : Ebene) (partei mandate : Nat) (vorzuege vergeben : List Nat) : Option (List Nat) :=
  if wahltag < geltungsbeginn then none
  else some (((reihung e partei vorzuege).filter fun i => !vergeben.contains i).take mandate)

/-- § 79 Abs 1 und 5: Aus den Bezeichnungen auf einem Stimmzettel für eine Parteiliste wird eine Vorzugsstimme nur,
    wenn genau ein Bewerber bezeichnet ist und er der gewählten Partei angehört. `bezeichnet`: je bezeichnetem
    Bewerber (nicht je Eintragung), ob er auf der Liste der gewählten Partei steht.
    @key 10001199/p79/abs1
    @key 10001199/p79/abs5 -/
def vorzugsstimmeZaehlt (bezeichnet : List Bool) : Bool := bezeichnet == [true]

/-- § 79 Abs 1: je eine Vorzugsstimme auf der Bundes-, der Landes- und der Regionalparteiliste. -/
def stimmenJeZettel (bund land region : List Bool) : Nat :=
  [bund, land, region].countP vorzugsstimmeZaehlt

/-- § 98 Abs 3 beidseitig: Bei 1 000 Stimmen der Partei im Regionalwahlkreis reichen 140, 139 reichen nicht. -/
theorem regional_grenze :
    schwelle geltungsbeginn .region 1000 140 = some true ∧ schwelle geltungsbeginn .region 1000 139 = some false := by
  decide

/-- § 102 Abs 3 beidseitig: 10 % oder die Wahlzahl. -/
theorem land_grenze :
    schwelle geltungsbeginn (.land 20000) 1000 100 = some true ∧
    schwelle geltungsbeginn (.land 20000) 1000 99 = some false := by decide

/-- § 108 Abs 2 beidseitig: 7 % der Parteistimmen im Bundesgebiet. -/
theorem bund_grenze :
    schwelle geltungsbeginn .bund 1000 70 = some true ∧ schwelle geltungsbeginn .bund 1000 69 = some false := by decide

/-- § 102 Abs 3, für jede Zahl von Parteistimmen: Wer mindestens die Wahlzahl an Vorzugsstimmen hat, erreicht die
    Schwelle, auch wenn das weniger als 10 % sind. (Ausgewiesen: folgt aus der Definition.) -/
theorem wahlzahl_genuegt (w partei vorzug : Nat) (h : w ≤ vorzug) :
    schwelle geltungsbeginn (.land w) partei vorzug = some true := by
  unfold schwelle
  simp [h]

example : schwelle geltungsbeginn (.land 20000) 500000 20000 = some true ∧ 100 * 20000 < 10 * 500000 := by decide

/-- Der Tag vor `geltungsbeginn` ist offen, der Tag selbst nicht. -/
theorem nrwo_vor_geltungsbeginn_vorzugsstimmen :
    schwelle (geltungsbeginn - 1) .region 1000 500 = none ∧ schwelle geltungsbeginn .region 1000 500 ≠ none := by decide

/-- Einfügen ändert nur die Reihenfolge. -/
theorem nrwo_einfuegen_perm (l : List Nat) (x : Nat) (ys : List Nat) : (einfuegen l x ys).Perm (x :: ys) := by
  induction ys with
  | nil => exact List.Perm.refl _
  | cons y ys ih =>
    unfold einfuegen
    split
    · exact List.Perm.refl _
    · exact (ih.cons y).trans (List.Perm.swap x y ys)

theorem sortiert_perm (l xs : List Nat) : (xs.foldr (einfuegen l) []).Perm xs := by
  induction xs with
  | nil => exact List.Perm.refl _
  | cons x xs ih => exact (nrwo_einfuegen_perm l x _).trans (ih.cons x)

/-- Für jede Liste enthält die Reihung jeden Listenplatz genau einmal. -/
theorem reihung_perm (e : Ebene) (partei : Nat) (vorzuege : List Nat) :
    (reihung e partei vorzuege).Perm (List.range vorzuege.length) := by
  unfold reihung
  exact ((sortiert_perm _ _).append_right _).trans (List.filter_append_perm _ _)

/-- Für jede Liste: Die Reihung zerfällt in Bewerber mit Schwelle und danach Bewerber ohne. -/
theorem schwelle_vor_liste (e : Ebene) (partei : Nat) (vorzuege : List Nat) :
    ∃ mit ohne, reihung e partei vorzuege = mit ++ ohne ∧
      (∀ i ∈ mit, erreicht e partei (vorzuege.getD i 0) = true) ∧
      ∀ i ∈ ohne, erreicht e partei (vorzuege.getD i 0) = false := by
  refine ⟨_, _, rfl, ?_, ?_⟩
  · intro i hi
    exact (List.mem_filter.mp ((sortiert_perm _ _).mem_iff.mp hi)).2
  · intro i hi
    simpa using (List.mem_filter.mp hi).2

example : (reihung .region 1000 [10, 139, 200, 0]).Perm (List.range 4) := reihung_perm _ _ _

/-- Beispiel (§ 98): Platz 3 (Index 2) hat 200 von 1 000 Stimmen als Vorzugsstimmen und rückt nach vorne; Platz 2 mit
    139 bleibt an seiner Stelle. -/
theorem reihung_beispiel :
    reihung .region 1000 [10, 139, 200, 0] = [2, 0, 1, 3] ∧ reihung .region 1000 [150, 0, 150] = [0, 2, 1] := by decide

/-- § 98 und § 102 Abs 1: Bei zwei Mandaten im Land scheidet, wer schon im Regionalwahlkreis gewählt ist, aus. -/
theorem gewaehlt_beispiel :
    gewaehlt geltungsbeginn (.land 20000) 1000 2 [10, 0, 200, 0] [2] = some [0, 1] ∧
    gewaehlt geltungsbeginn (.land 20000) 1000 2 [10, 0, 200, 0] [] = some [2, 0] ∧
    gewaehlt (geltungsbeginn - 1) (.land 20000) 1000 2 [10, 0, 200, 0] [] = none := by decide

/-- § 79 Abs 5: zwei Namen oder ein fremder Name ergeben keine Vorzugsstimme; höchstens drei je Zettel. -/
theorem vorzugsstimme_faelle :
    vorzugsstimmeZaehlt [true] = true ∧ vorzugsstimmeZaehlt [] = false ∧ vorzugsstimmeZaehlt [false] = false ∧
    vorzugsstimmeZaehlt [true, true] = false ∧ stimmenJeZettel [true] [true] [true] = 3 ∧
    stimmenJeZettel [true] [false] [true, true] = 1 := by decide

theorem stimmen_hoechstens_drei (b l r : List Bool) : stimmenJeZettel b l r ≤ 3 :=
  List.countP_le_length

example : stimmenJeZettel [true] [true] [true] ≤ 3 := stimmen_hoechstens_drei _ _ _

end AustrianLawLean.NRWO.Vorzugsstimmen
