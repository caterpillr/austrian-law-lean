import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AerzteG.Basisausbildung

/-!
# Ärztegesetz 1998: Ausbildung zum Facharzt (§§ 7, 8, 257 bis 260)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Ärztegesetz 1998 (ÄrzteG 1998, Gesetzesnummer `10011138`):
§ 7 (`NOR40279696`), § 8 (`NOR40260681`),
§ 257 (`NOR40260719`), § 258 (`NOR40260720`), § 259 (`NOR40260721`), § 260 (`NOR40279719`). Ergänzend §§ 254c und 263 in der am 1. Jänner 2027 geltenden Fassung. Geltung: §§ 7 und 8 in
dieser Form seit 1. Juni 2026 (§ 263 Abs 3), § 7 Abs 1 Z 2 rückwirkend in der Fassung BGBl. I Nr. 65/2026 seit 1. Juni
2026 (§ 254c Abs 1). Frühere Fassungen rechnet das Modul nicht.

Zitate:
* **§ 7 Abs 1 Satz 1 ÄrzteG** (Auszug): „umfasst nach erfolgreicher Absolvierung der Basisausbildung gemäß § 6a eine
  Dauer von zumindest 51 Monaten.“
* **§ 7 Abs 2 Satz 5:** „Die Gesamtzahl der auf die einzelne Turnusärztin/den einzelnen Turnusarzt entfallenden Betten
  darf bei Tätigwerden in zwei Abteilungen oder sonstigen Organisationseinheiten 60 nicht überschreiten, bei Tätigwerden
  in drei Abteilungen oder sonstigen Organisationseinheiten 45 nicht überschreiten.“
* **§ 7 Abs 5 Satz 1** (Auszug): „bis zu einer in der Verordnung gemäß § 24 Abs. 1 festzulegenden Dauer von insgesamt
  höchstens sechs Monaten“.
* **§ 8 Abs 1 Satz 1** (Auszug): „eine Dauer von zumindest dreiundsechzig Monaten, sofern die Verordnung gemäß § 24
  Abs. 1 nicht anderes bestimmt.“

## Verordnung nach § 24 Abs 1: Ausbildungsordnung 2015 (ÄAO 2015)

RIS, Gesetzesnummer 20009186, Fassung am 1. Jänner 2027, CC BY 4.0: § 5a (`NOR40267413`), § 6 (`NOR40280333`), § 36
(`NOR40280335`), § 38c (`NOR40280368`) und die Anlagen 1 bis 32, je Abschnitt B (Mindestdauer).

* **Gesamtdauer nach der Basisausbildung** (§ 8 Abs 1 ÄrzteG, Summe der Grund- und Schwerpunktausbildung der Anlagen):
  meist 63 Monate (36 und 27; Chirurgie 15 und 48; Innere Medizin und Klinische Immunologie, Anlagen 12 und 15, 27 und 36);
  Mund-, Kiefer- und Gesichtschirurgie 39 (15 und 24, Anlage 20, `NOR40280355`); Anatomie 72 (45 und 27, Anlage 3,
  `NOR40170873`); Allgemeinmedizin und Familienmedizin 51 (33 und 18, Anlage 1, `NOR40280337`), in der Übergangszeit weniger
  (§ 257 ÄrzteG).
* **Befreiung von der Basisausbildung** (§ 6a Abs 6 ÄrzteG): Nur die Anlage 3 (Anatomie) sieht keine Basisausbildung vor;
  alle anderen Anlagen 1 bis 32 nennen 6 Monate. § 36 der Verordnung nimmt außerdem Personen aus, die schon für
  Allgemeinmedizin oder ein Sonderfach berechtigt sind und eine weitere Ausbildung beginnen.
* § 5a Abs 1 der Verordnung nennt insgesamt 72 Monate (Mund-, Kiefer- und Gesichtschirurgie 48, Allgemeinmedizin 60).
  Diese Zahlen passen zu 9 Monaten Basisausbildung; seit der Fassung ab 1. August 2026 sind es 6 Monate, und diese Fassung
  gilt nach § 38c für die Personen des § 254b Abs 2 ÄrzteG. Die frühere Fassung der Anlagen ist nicht gelesen.

## Rechtsprechung

Justiz (Rechtssätze, 1. Jänner 2027; auch unter „ÄrzteG §N“ gesucht, dort nur Treffer zu älteren Ärztegesetzen mit anderer
Zählung): zu §§ 7 und 8 je 0 Treffer. VwGH, Rechtssätze gelesen:
* **VwGH 2010/11/0004** (`ECLI:AT:VWGH:2012:2010110004.X02`), zu § 8 Abs 1 in der Fassung BGBl. I Nr. 62/2009: Die Ausbildung
  im Hauptfach auf einer genehmigten Ausbildungsstelle ist »eine entscheidende Voraussetzung für die Facharztausbildung«,
  keine bloße Ordnungsvorschrift. Die Stelle verlangt heute § 8 Abs 2; `ortZulaessig8` gibt ohne sie `.nein`, außer
  bei Pflichtrotation und Lehreinrichtung.

Nicht verwertet: die vier Rechtssätze zu § 7 (2004/10/0100, Hausapotheke nur für Ärzte für Allgemeinmedizin) und die
übrigen zu § 8 (Anrechnung und Zivildienst, alte Fassungen). VfGH nicht abgefragt.

## Spannungen

### Allgemeinmedizin: 51 Monate und die verkürzte Schwerpunktausbildung

**Art:** Wortlaut. **Wortlaut:** § 7 Abs 1 Satz 1 verlangt „zumindest 51 Monaten“; Z 1 und Z 2 ergeben 33 und 18 Monate.
§ 7 Abs 1 Z 2 verweist auf § 257, nach dem die Schwerpunktausbildung für Beginne bis 31. Mai 2030 nur 6, 9, 12 oder 15
Monate dauert; dann sind es 39 bis 48 Monate, und Satz 1 wurde nicht angepasst. **Modell:** Lesart: § 257 geht als
besondere Übergangsregel dem Gesamtmaß vor (`ausbildungAllgemeinmedizin`).

## Annahmen

* Die Dauer wird in Monaten eingegeben; ob eine Ausbildungsstätte oder Lehrpraxis anerkannt ist, ist Eingabe.
* Die Mindestmonate der Anlage für das Sonderfach sind Eingabe (`anlage`); ohne sie ist ein Ergebnis, das das Gesetz
  zulässt, offen. Eine Regel der Verordnung über die Dauer in Lehrpraxen lässt das Ergebnis offen.
* Die Befreiung nach § 36 der Verordnung (schon Berechtigte) wird wie die Befreiung eines Fachs eingegeben.
* Für Mund-, Kiefer- und Gesichtschirurgie nimmt § 8 Abs 1 Z 2 die Ausbildung vom Mindestmaß der Schwerpunktausbildung
  aus; ihre Dauer steht in Anlage 20 der Verordnung (24 Monate).
* Übertritt nach § 260 Z 2: § 257 knüpft die verkürzte Dauer an einen Beginn der Basisausbildung ab 1. Juni 2026. Für einen
  früheren Beginn ist die Dauer offen, 18 Monate genügen jedenfalls.

## Nicht modelliert

* Organisation und Entgelt der fachärztlichen Prüfung (§ 7 Abs 6, § 8 Abs 5) und das Definieren der Ausbildungsfächer
  durch die Verordnung.
* Die Anforderung, die abteilungsübergreifenden Belastungen durch organisatorische Maßnahmen verhältnismäßig zu halten.

Keine Rechtsauskunft. Siehe README.

* `@nicht-modelliert 10011138/p7/abs6: Organisation, Vorschriften und Entgelt der fachärztlichen Prüfung durch die Ärztekammer`
* `@nicht-modelliert 10011138/p8/abs5: Organisation, Vorschriften und Entgelt der fachärztlichen Prüfung durch die Ärztekammer`
* `@nicht-modelliert 10011138/p7/abs2/satz4: Pflicht der Krankenanstalt zu organisatorischen Maßnahmen ohne genanntes Maß`
* `@nicht-modelliert 10011138/p8/abs2/satz4: Pflicht der Krankenanstalt zu organisatorischen Maßnahmen ohne genanntes Maß`
-/

-- Modultabelle: §§ 7, 8, 257 bis 260 ÄrzteG (Dauer, Orte, Übergang, Betten) | `aerzteg_allgemeinmedizin_uebergangsdauer`, `aerzteg_sonderfach_alle_drei_masse`, `aerzteg_betten_grenzen`, `aerzteg_uebertritt_dauer`

namespace AustrianLawLean.AerzteG.Facharztausbildung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- @key 10011138/p257, 10011138/p7/abs1/z2
    § 7 Abs 1 Z 2 mit § 257: Mindestdauer der Schwerpunktausbildung in Monaten nach dem Beginn der Basisausbildung;
    `none`: § 257 nennt den Beginn nicht, und nach § 256 kann die Ausbildung so nicht begonnen werden; nur ein Übertritt
    nach § 260 Z 2 ist möglich. -/
def schwerpunktMonate (beginnBasis : Datum) : Option Nat :=
  if !Basisausbildung.neueAllgemeinmedizinBeginnZulaessig beginnBasis then none
  else if Datum.le beginnBasis ⟨2027, 5, 31⟩ then some 6
  else if Datum.le beginnBasis ⟨2028, 5, 31⟩ then some 9
  else if Datum.le beginnBasis ⟨2029, 5, 31⟩ then some 12
  else if Datum.le beginnBasis ⟨2030, 5, 31⟩ then some 15
  else some 18

/-- Die Monate in der Sonderfach-Grundausbildung (§ 7 Abs 1 Z 1 lit a bis c). -/
structure Grundausbildung7 where
  /-- Lit a: Allgemeinmedizin und Familienmedizin. -/
  allgemeinmedizin : Nat
  /-- Lit b: Innere Medizin. -/
  innereMedizin : Nat
  /-- Lit c: weitere in der Verordnung bestimmte Sonderfächer. -/
  weitere : Nat
  deriving DecidableEq, Repr

/-- @key 10011138/p7/abs1/z1
    § 7 Abs 1 Z 1: zumindest 33 Monate, davon mindestens 6 Allgemeinmedizin, 6 Innere Medizin und 21 weitere Fächer. -/
def grundausbildung7Erfuellt (g : Grundausbildung7) : Bool :=
  decide (6 ≤ g.allgemeinmedizin) && decide (6 ≤ g.innereMedizin) && decide (21 ≤ g.weitere) &&
    decide (33 ≤ g.allgemeinmedizin + g.innereMedizin + g.weitere)

/-- @key 10011138/p7/abs1/satz1, 10011138/p7/abs1/satz2, 10011138/p7/abs1/z3, 10011138/p7/abs1/s1
    § 7 Abs 1: Ist die Ausbildung zum Facharzt für Allgemeinmedizin und Familienmedizin absolviert? Nach der
    Basisausbildung Grundausbildung, Schwerpunktausbildung in der Dauer nach § 257 und fachärztliche Prüfung. Die Monate
    schließen angerechnete Zeiten ein (§ 14). Wer vor dem 1. Juni 2026 begonnen hat, kann nur nach § 260 Z 2 übertreten
    (`uebertritt`); welche verkürzte Dauer dann gilt, sagt § 257 nicht, 18 Monate genügen jedenfalls. -/
def ausbildungAllgemeinmedizin (beginnBasis : Datum) (uebertritt basisAbsolviert : Bool) (g : Grundausbildung7)
    (schwerpunkt : Nat) (pruefungBestanden : Bool) : Wertung :=
  if !(basisAbsolviert && grundausbildung7Erfuellt g && pruefungBestanden) then .nein
  else match schwerpunktMonate beginnBasis with
    | some m => Wertung.ofBool (decide (m ≤ schwerpunkt))
    | none => if !uebertritt then .nein else if 18 ≤ schwerpunkt then .ja else .offen

/-- @key 10011138/p8/abs1
    § 8 Abs 1 mit § 6a Abs 6: Ausbildung in einem anderen Sonderfach: Basisausbildung (außer die Verordnung befreit das
    Fach, etwa Anatomie), Grundausbildung mindestens 27 Monate (chirurgisch 15), Schwerpunktausbildung mindestens 27 Monate
    (nicht für Mund-, Kiefer- und Gesichtschirurgie, `mkg`) und Prüfung. Die Mindestmonate des Fachs stehen in der Anlage der
    Ausbildungsordnung (`anlage`: Grund- und Schwerpunktausbildung). Ohne sie ist ein dem Gesetz genügender Verlauf offen,
    weniger als 63 Monate zusammen außerhalb von `mkg` genügt in keinem Fach. -/
def ausbildungSonderfach (chirurgisch mkg : Bool) (fachVonBasisBefreit basisAbsolviert : Bool) (grund schwerpunkt : Nat)
    (anlage : Option (Nat × Nat)) (pruefungBestanden : Bool) : Wertung :=
  let grundMin := if chirurgisch then 15 else 27
  let schwerpunktMin := if mkg then 0 else 27
  let basis := !Basisausbildung.basisausbildungVerlangt false fachVonBasisBefreit || basisAbsolviert
  if !(basis && decide (grundMin ≤ grund) && decide (schwerpunktMin ≤ schwerpunkt) && pruefungBestanden) then .nein
  else match anlage with
    | some (g, s) => Wertung.ofBool (decide (g ≤ grund) && decide (s ≤ schwerpunkt))
    | none => if !mkg && decide (grund + schwerpunkt < 63) then .nein else .offen

/-- Die Teile der Facharztausbildung Allgemeinmedizin, nach denen sich der Ort richtet. -/
inductive Teil7 where
  /-- Grundausbildung lit a. -/
  | grundLitA
  /-- Grundausbildung lit b (Innere Medizin). -/
  | grundLitB
  /-- Grundausbildung lit c (weitere Sonderfächer). -/
  | grundLitC
  /-- Schwerpunktausbildung. -/
  | schwerpunkt
  deriving DecidableEq, Repr

/-- Der Ausbildungsort. -/
inductive Ort7 where
  /-- Ausbildungsstätte nach § 9 auf einer Ausbildungsstelle für die Grundausbildung lit b und c. -/
  | ausbildungsstaette
  /-- Lehrpraxis, Lehrgruppenpraxis oder Lehrambulatorium. -/
  | lehreinrichtung
  /-- Zentrale Ambulante Erstversorgung nach § 6 Abs 7 Z 6 KAKuG. -/
  | zae
  deriving DecidableEq, Repr

/-- @key 10011138/p7/abs2/satz1, 10011138/p7/abs2/satz2, 10011138/p7/abs3, 10011138/p7/abs4
    § 7 Abs 2 bis 5: Darf der Teil dort absolviert werden? Die Fächer der lit c auch in Lehrpraxen und Lehrambulatorien,
    aber nur im Rahmen des Abs 5 (`litCAusserhalbZulaessig`), daher offen. -/
def ortZulaessig7 : Teil7 → Ort7 → Wertung
  | .grundLitB, .ausbildungsstaette => .ja
  | .grundLitC, .ausbildungsstaette => .ja
  | .grundLitC, .lehreinrichtung => .offen
  | .grundLitA, .lehreinrichtung => .ja
  | .grundLitA, .zae => .ja
  | .schwerpunkt, .lehreinrichtung => .ja
  | _, _ => .nein

/-- @key 10011138/p7/abs5/satz1
    § 7 Abs 5 Satz 1: Fächer der Grundausbildung lit c außerhalb der Ausbildungsstätte: höchstens sechs Monate
    insgesamt, in der von der Verordnung festgelegten Dauer, soweit mit dem Ausbildungsziel vereinbar. -/
def litCAusserhalbZulaessig (monate : Nat) (zielVereinbar : Wertung) : Wertung :=
  if 6 < monate then .nein
  else if zielVereinbar == .nein then .nein
  else .offen

/-- @key 10011138/p7/abs5/satz2, 10011138/p8/abs4/satz2
    § 7 Abs 5 Satz 2 und § 8 Abs 4 Satz 2: Neben der Lehrpraxis ist auch unselbständiges Tätigwerden in einer
    Ausbildungsstätte einer Krankenanstalt zulässig, entsprechend den erworbenen Kompetenzen und im Arbeitsverhältnis. -/
def nebentaetigkeitZulaessig (entsprechendKompetenzen imArbeitsverhaeltnis inAusbildungsstaette : Bool) : Wertung :=
  if entsprechendKompetenzen && imArbeitsverhaeltnis && inAusbildungsstaette then .ja else .offen

/-- @key 10011138/p8/abs2/satz1, 10011138/p8/abs2/satz2
    § 8 Abs 2: Ausbildung grundsätzlich in Ausbildungsstätten nach § 10 auf einer Stelle für das Sonderfach; für die
    Pflichtrotation und die Lehrpraxen gilt Abs 3 und 4. -/
def ortZulaessig8 (inStaetteMitStelle : Bool) (rotationOderLehreinrichtung : Bool) : Wertung :=
  if inStaetteMitStelle then .ja else if rotationOderLehreinrichtung then .offen else .nein

/-- @key 10011138/p8/abs3
    § 8 Abs 3: Eine von der Verordnung vorgesehene Pflichtrotation dauert mindestens sechs und höchstens zwölf Monate. -/
def rotationsdauerZulaessig (monate : Nat) : Bool :=
  decide (6 ≤ monate) && decide (monate ≤ 12)

/-- @key 10011138/p8/abs4/satz1
    § 8 Abs 4 Satz 1: Teile in Lehrpraxen, Lehrgruppenpraxen oder Lehrambulatorien: höchstens 24 Monate insgesamt, in
    der von der Verordnung festgelegten Dauer. -/
def lehreinrichtungMonateZulaessig (monate : Nat) (zielVereinbar : Wertung) : Wertung :=
  if 24 < monate then .nein
  else if zielVereinbar == .nein then .nein
  else .offen

/-- Die Lage bei abteilungs- oder organisationseinheitenübergreifender Tätigkeit (§ 7 Abs 2, § 8 Abs 2). -/
structure Uebergreifend where
  /-- Die Basisausbildung ist abgeschlossen. -/
  basisAbgeschlossen : Bool
  /-- Alle Einheiten liegen am selben Standort. -/
  selberStandort : Bool
  /-- Es werden nur in der Basisausbildung erworbene Kompetenzen ausgeübt. -/
  nurBasiskompetenzen : Bool
  /-- Die Tätigkeit liegt außerhalb der Kernausbildungszeit. -/
  ausserhalbKernzeit : Bool
  /-- Jederzeit ist eine fachlich verantwortliche Ärztin am Standort verfügbar. -/
  verantwortlicheJederzeit : Bool
  /-- Die Tätigkeit ist in Ambulanzen. -/
  ambulanz : Bool
  /-- Anzahl der Abteilungen oder Einheiten. -/
  einheiten : Nat
  /-- Gesamtzahl der auf die Turnusärztin entfallenden Betten. -/
  betten : Nat
  deriving DecidableEq, Repr

/-- @key 10011138/p7/abs2/satz3, 10011138/p7/abs2/satz5, 10011138/p7/abs2/satz6, 10011138/p8/abs2/satz3, 10011138/p8/abs2/satz5, 10011138/p8/abs2/satz6
    § 7 Abs 2 und § 8 Abs 2: Ist die übergreifende Tätigkeit nicht ausgeschlossen? Nur mit allen Voraussetzungen, ohne
    Ambulanz, höchstens 60 Betten bei zwei und 45 bei drei Einheiten. Mit weniger als zwei Einheiten ist die Tätigkeit
    nicht übergreifend, für mehr als drei nennt die Stelle keine Zahl; beides ist offen. § 3 Abs 3 bleibt unberührt. -/
def uebergreifendZulaessig (u : Uebergreifend) : Wertung :=
  if u.einheiten < 2 then .offen
  else if !u.basisAbgeschlossen || !u.selberStandort || !u.nurBasiskompetenzen || !u.ausserhalbKernzeit ||
      !u.verantwortlicheJederzeit || u.ambulanz then .nein
  else if u.einheiten == 2 then Wertung.ofBool (decide (u.betten ≤ 60))
  else if u.einheiten == 3 then Wertung.ofBool (decide (u.betten ≤ 45))
  else .offen

/-- @key 10011138/p258/abs1
    § 258 Abs 1: Ab dem 1. Juni 2027 muss die Ärztekammer spätestens einen Antritt zur fachärztlichen Prüfung
    ermöglichen. -/
def pruefungsantrittGeschuldet (tag : Datum) : Wertung :=
  if Datum.le ⟨2027, 6, 1⟩ tag then .ja else .offen

/-- @key 10011138/p259
    § 259: Ärztinnen und Ärzte für Allgemeinmedizin dürfen die Ausbildungstätigkeit als Fachärzte für Allgemeinmedizin
    und Familienmedizin bis längstens 31. Mai 2030 ausüben. Die Regel gilt seit 1. Juni 2026 (§ 263 Abs 3); davor offen. -/
def uebergangsAusbildungstaetigkeit (aerztinAllgemeinmedizin : Bool) (tag : Datum) : Wertung :=
  if !aerztinAllgemeinmedizin || Datum.lt tag ⟨2026, 6, 1⟩ then .offen
  else if Datum.le tag ⟨2030, 5, 31⟩ then .ja else .nein

/-- Die Wege nach § 260 für eine begonnene Ausbildung zum Arzt für Allgemeinmedizin. -/
inductive Weg260 where
  /-- Z 1: nach den bisherigen Bestimmungen bis 31. Mai 2032 abschließen. -/
  | bisherigesRecht
  /-- Z 2: Übertritt ab 1. Juni 2026 in die Ausbildung nach BGBl. I Nr. 21/2024. -/
  | uebertritt
  deriving DecidableEq, Repr

/-- @key 10011138/p260
    § 260: Wer bis längstens 31. Mai 2026 die Ausbildung mit der Basisausbildung begonnen hat und in die Ärzteliste
    eingetragen wurde, darf sie auf dem Weg abschließen. `abschluss` ist der Tag des Abschlusses (Z 1) oder des
    Übertritts (Z 2). -/
def darfAbschliessen (beginn : Datum) (eingetragen : Bool) (weg : Weg260) (abschluss : Datum) : Bool :=
  Datum.le beginn ⟨2026, 5, 31⟩ && eingetragen &&
  match weg with
  | .bisherigesRecht => Datum.le abschluss ⟨2032, 5, 31⟩
  | .uebertritt => Datum.le ⟨2026, 6, 1⟩ abschluss

/-- Die Dauer der Schwerpunktausbildung steigt mit dem Beginn; die Grenzen sind die Tage des § 257. -/
theorem aerzteg_allgemeinmedizin_uebergangsdauer :
    schwerpunktMonate ⟨2026, 5, 31⟩ = none ∧ schwerpunktMonate ⟨2026, 6, 1⟩ = some 6 ∧
    schwerpunktMonate ⟨2027, 5, 31⟩ = some 6 ∧ schwerpunktMonate ⟨2027, 6, 1⟩ = some 9 ∧
    schwerpunktMonate ⟨2028, 5, 31⟩ = some 9 ∧ schwerpunktMonate ⟨2028, 6, 1⟩ = some 12 ∧
    schwerpunktMonate ⟨2029, 5, 31⟩ = some 12 ∧ schwerpunktMonate ⟨2029, 6, 1⟩ = some 15 ∧
    schwerpunktMonate ⟨2030, 5, 31⟩ = some 15 ∧ schwerpunktMonate ⟨2030, 6, 1⟩ = some 18 := by
  decide

/-- Im Sonderfach genügen die Mindestteile allein nicht: 27 und 27 Monate sind weniger als 63. -/
theorem aerzteg_sonderfach_alle_drei_masse :
    ausbildungSonderfach false false false true 27 27 none true = .nein ∧
    ausbildungSonderfach false false false true 27 36 none true = .offen ∧
    ausbildungSonderfach false false false true 27 36 (some (27, 36)) true = .ja ∧
    ausbildungSonderfach false false false true 27 36 (some (36, 27)) true = .nein ∧
    ausbildungSonderfach false false false true 36 27 (some (36, 27)) true = .ja ∧
    ausbildungSonderfach false false false true 26 40 none true = .nein ∧
    ausbildungSonderfach false false false true 40 26 none true = .nein ∧
    ausbildungSonderfach true false false true 15 48 (some (15, 48)) true = .ja ∧
    ausbildungSonderfach true false false true 14 60 none true = .nein ∧
    ausbildungSonderfach true true false true 40 26 none true = .offen ∧
    ausbildungSonderfach true true false true 15 0 none true = .offen ∧
    ausbildungSonderfach true true false true 15 24 (some (15, 24)) true = .ja ∧
    ausbildungSonderfach true true false true 15 23 (some (15, 24)) true = .nein ∧
    ausbildungSonderfach false false false false 36 36 (some (36, 27)) true = .nein ∧
    ausbildungSonderfach false false true false 45 27 (some (45, 27)) true = .ja ∧
    ausbildungSonderfach false false false true 36 36 (some (36, 27)) false = .nein := by
  decide

/-- Beispiel: alle Voraussetzungen erfüllt, zwei Abteilungen, 60 Betten. -/
def uebergreifendErfuellt : Uebergreifend :=
  { basisAbgeschlossen := true, selberStandort := true, nurBasiskompetenzen := true, ausserhalbKernzeit := true,
    verantwortlicheJederzeit := true, ambulanz := false, einheiten := 2, betten := 60 }

/-- Bettengrenzen und Voraussetzungen der übergreifenden Tätigkeit. -/
theorem aerzteg_betten_grenzen :
    uebergreifendZulaessig uebergreifendErfuellt = .ja ∧
    uebergreifendZulaessig { uebergreifendErfuellt with betten := 61 } = .nein ∧
    uebergreifendZulaessig { uebergreifendErfuellt with einheiten := 3, betten := 45 } = .ja ∧
    uebergreifendZulaessig { uebergreifendErfuellt with einheiten := 3, betten := 46 } = .nein ∧
    uebergreifendZulaessig { uebergreifendErfuellt with einheiten := 4 } = .offen ∧
    uebergreifendZulaessig { uebergreifendErfuellt with einheiten := 1 } = .offen ∧
    uebergreifendZulaessig { uebergreifendErfuellt with einheiten := 1, ambulanz := true } = .offen ∧
    uebergreifendZulaessig { uebergreifendErfuellt with einheiten := 4, ambulanz := true } = .nein ∧
    uebergreifendZulaessig { uebergreifendErfuellt with basisAbgeschlossen := false } = .nein ∧
    uebergreifendZulaessig { uebergreifendErfuellt with selberStandort := false } = .nein ∧
    uebergreifendZulaessig { uebergreifendErfuellt with nurBasiskompetenzen := false } = .nein ∧
    uebergreifendZulaessig { uebergreifendErfuellt with ausserhalbKernzeit := false } = .nein ∧
    uebergreifendZulaessig { uebergreifendErfuellt with verantwortlicheJederzeit := false } = .nein ∧
    uebergreifendZulaessig { uebergreifendErfuellt with ambulanz := true } = .nein := by
  decide

/-- Beispiel: Grundausbildung mit genau den Mindestmonaten. -/
def grundMinimum : Grundausbildung7 := { allgemeinmedizin := 6, innereMedizin := 6, weitere := 21 }

example :
    grundausbildung7Erfuellt grundMinimum = true ∧
    grundausbildung7Erfuellt { grundMinimum with allgemeinmedizin := 5, weitere := 22 } = false ∧
    grundausbildung7Erfuellt { grundMinimum with innereMedizin := 5, weitere := 22 } = false ∧
    grundausbildung7Erfuellt { grundMinimum with weitere := 20, allgemeinmedizin := 7 } = false ∧
    ausbildungAllgemeinmedizin ⟨2026, 7, 1⟩ false true grundMinimum 6 true = .ja ∧
    ausbildungAllgemeinmedizin ⟨2026, 7, 1⟩ false true grundMinimum 5 true = .nein ∧
    ausbildungAllgemeinmedizin ⟨2026, 7, 1⟩ false false grundMinimum 6 true = .nein ∧
    ausbildungAllgemeinmedizin ⟨2026, 7, 1⟩ false true grundMinimum 6 false = .nein ∧
    ausbildungAllgemeinmedizin ⟨2026, 7, 1⟩ false true { grundMinimum with weitere := 20 } 6 true = .nein := by
  decide

/-- Wer vor dem 1. Juni 2026 begonnen hat, kommt nur durch einen Übertritt nach § 260 Z 2 in die neue Ausbildung; mit
    18 Monaten Schwerpunktausbildung reicht es dann jedenfalls. -/
theorem aerzteg_uebertritt_dauer :
    ausbildungAllgemeinmedizin ⟨2026, 5, 31⟩ false true grundMinimum 18 true = .nein ∧
    ausbildungAllgemeinmedizin ⟨2026, 5, 31⟩ true true grundMinimum 18 true = .ja ∧
    ausbildungAllgemeinmedizin ⟨2026, 5, 31⟩ true true grundMinimum 17 true = .offen ∧
    ausbildungAllgemeinmedizin ⟨2026, 5, 31⟩ true false grundMinimum 18 true = .nein := by
  decide

example :
    ortZulaessig7 .grundLitB .ausbildungsstaette = .ja ∧ ortZulaessig7 .grundLitB .lehreinrichtung = .nein ∧
    ortZulaessig7 .grundLitC .ausbildungsstaette = .ja ∧ ortZulaessig7 .grundLitC .lehreinrichtung = .offen ∧
    ortZulaessig7 .grundLitC .zae = .nein ∧
    ortZulaessig7 .grundLitA .lehreinrichtung = .ja ∧ ortZulaessig7 .grundLitA .zae = .ja ∧
    ortZulaessig7 .grundLitA .ausbildungsstaette = .nein ∧ ortZulaessig7 .schwerpunkt .lehreinrichtung = .ja ∧
    ortZulaessig7 .schwerpunkt .zae = .nein ∧
    litCAusserhalbZulaessig 6 .ja = .offen ∧ litCAusserhalbZulaessig 7 .ja = .nein ∧
    litCAusserhalbZulaessig 6 .nein = .nein ∧
    nebentaetigkeitZulaessig true true true = .ja ∧ nebentaetigkeitZulaessig false true true = .offen ∧
    nebentaetigkeitZulaessig true false true = .offen ∧ nebentaetigkeitZulaessig true true false = .offen ∧
    ortZulaessig8 true false = .ja ∧ ortZulaessig8 false true = .offen ∧ ortZulaessig8 false false = .nein ∧
    rotationsdauerZulaessig 5 = false ∧ rotationsdauerZulaessig 6 = true ∧ rotationsdauerZulaessig 12 = true ∧
    rotationsdauerZulaessig 13 = false ∧
    lehreinrichtungMonateZulaessig 24 .ja = .offen ∧ lehreinrichtungMonateZulaessig 25 .ja = .nein ∧
    lehreinrichtungMonateZulaessig 24 .nein = .nein ∧
    pruefungsantrittGeschuldet ⟨2027, 6, 1⟩ = .ja ∧ pruefungsantrittGeschuldet ⟨2027, 5, 31⟩ = .offen ∧
    uebergangsAusbildungstaetigkeit true ⟨2030, 5, 31⟩ = .ja ∧ uebergangsAusbildungstaetigkeit true ⟨2030, 6, 1⟩ = .nein ∧
    uebergangsAusbildungstaetigkeit false ⟨2027, 1, 1⟩ = .offen ∧
    uebergangsAusbildungstaetigkeit true ⟨2026, 5, 31⟩ = .offen ∧ uebergangsAusbildungstaetigkeit true ⟨2026, 6, 1⟩ = .ja ∧
    darfAbschliessen ⟨2026, 5, 31⟩ true .bisherigesRecht ⟨2032, 5, 31⟩ = true ∧
    darfAbschliessen ⟨2026, 5, 31⟩ true .bisherigesRecht ⟨2032, 6, 1⟩ = false ∧
    darfAbschliessen ⟨2026, 6, 1⟩ true .bisherigesRecht ⟨2027, 1, 1⟩ = false ∧
    darfAbschliessen ⟨2025, 1, 1⟩ false .bisherigesRecht ⟨2027, 1, 1⟩ = false ∧
    darfAbschliessen ⟨2025, 1, 1⟩ true .uebertritt ⟨2026, 6, 1⟩ = true ∧
    darfAbschliessen ⟨2025, 1, 1⟩ true .uebertritt ⟨2026, 5, 31⟩ = false := by
  decide

/-- Grenzfälle: 32 Monate Grundausbildung und 62 Monate insgesamt genügen nicht. -/
example :
    grundausbildung7Erfuellt { allgemeinmedizin := 6, innereMedizin := 6, weitere := 20 } = false ∧
    grundausbildung7Erfuellt { allgemeinmedizin := 6, innereMedizin := 6, weitere := 21 } = true ∧
    ausbildungSonderfach false false false true 27 35 none true = .nein := by
  decide

end AustrianLawLean.AerzteG.Facharztausbildung
