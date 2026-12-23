import AustrianLawLean.FinStrG.Geltung
import AustrianLawLean.FinStrG.Strafrahmen
import AustrianLawLean.StGB.NachtraeglicheVerurteilung

/-!
# Mehrere Taten: einheitliche Strafe, Zusatzstrafe, StGB-Delikte (§§ 21, 22 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 21 `NOR40123210`, § 22 `NOR40264214`.

* **§ 21 Abs 1:** Wird über mehrere Finanzvergehen gleichzeitig erkannt, „so ist auf eine einzige Geldstrafe, Freiheitsstrafe oder Geld- und Freiheitsstrafe zu erkennen. Neben diesen Strafen ist auf Verfall oder Wertersatz zu erkennen, wenn eine solche Strafe auch nur für eines der zusammentreffenden Finanzvergehen angedroht ist.“
* **§ 21 Abs 2:** „Die einheitliche Geld- oder Freiheitsstrafe ist jeweils nach der Strafdrohung zu bestimmen, welche die höchste Strafe androht. Es darf jedoch keine geringere Strafe als die höchste der in den zusammentreffenden Strafdrohungen vorgesehenen Mindeststrafen verhängt werden. Hängen die zusammentreffenden Strafdrohungen von Wertbeträgen ab, so ist für die einheitliche Geldstrafe die Summe dieser Strafdrohungen maßgebend. Ist in einer der zusammentreffenden Strafdrohungen Geldstrafe, in einer anderen Freiheitsstrafe oder sind auch nur in einer von ihnen Geld- und Freiheitsstrafen nebeneinander angedroht, so ist, wenn beide Strafen zwingend vorgeschrieben sind, auf eine Geldstrafe und auf eine Freiheitsstrafe zu erkennen. Ist eine von ihnen nicht zwingend angedroht, so kann sie verhängt werden.“
* **§ 21 Abs 3:** Wird jemand nach einer Bestrafung wegen eines Finanzvergehens wegen eines anderen bestraft, „für das er nach der Zeit der Begehung schon in dem früheren Verfahren hätte bestraft werden können, so ist eine Zusatzstrafe zu verhängen. Diese darf das Höchstmaß der Strafe nicht übersteigen, die für die nun zu bestrafende Tat angedroht ist. Die Summe der Strafen darf jeweils die Strafen nicht übersteigen, die nach den Abs. 1 und 2 zulässig und bei gemeinsamer Bestrafung zu verhängen wären. Wäre bei gemeinsamer Bestrafung keine höhere als die in der früheren Entscheidung ausgesprochene Strafe zu verhängen, so ist von einer Zusatzstrafe abzusehen.“
* **§ 21 Abs 4:** Ob die frühere Strafe von einer anderen Finanzstrafbehörde oder vom Gericht stammt, ist „ohne Einfluß“; auch das Gericht hat eine frühere Strafe der Behörde zu berücksichtigen.
* **§ 22 Abs 1:** Erkennt das Gericht zugleich über Finanzvergehen und strafbare Handlungen anderer Art, sind die Strafen für die Finanzvergehen „gesondert von den Strafen für die anderen strafbaren Handlungen zu verhängen“.
* **§ 22 Abs 2:** „Ist ein Finanzvergehen auf betrügerische Weise oder durch Täuschung begangen worden, so ist die Tat ausschließlich nach diesem Bundesgesetz zu ahnden.“
* **§ 22 Abs 3:** „Sind von einem Täter Finanzvergehen und im Zusammenhang damit strafbare Handlungen nach § 223 StGB, § 225a StGB oder § 293 StGB begangen worden, so sind ausschließlich die Finanzvergehen zu ahnden.“ Seit 5. Juni 2004 (`NOR40051963`), § 225a StGB seit 20. Juli 2024.
* **§ 22 Abs 4:** „Hat jemand strafbare Handlungen nach §§ 163a oder 163b StGB ausschließlich im Zusammenhang mit einer Abgabenhinterziehung (§ 33) begangen, indem er eine wesentliche Information wirtschaftlich nachteilig falsch oder unvollständig darstellt, so ist nur das Finanzvergehen zu bestrafen.“ Seit 1. Jänner 2016 (`NOR40178603`).

§ 21 gilt in dieser Fassung seit 1. Jänner 2011 (davor `NOR12043052`: ohne Mindeststrafen und ohne den Satz über das Absehen). Für frühere Fassungen ist das Ergebnis `none` oder `offen`. Der Parameter `recht` ist der Tag, dessen Fassung gilt.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 21 (Justiz 29, VwGH 24 Treffer; ‚Zusatzstrafe‘ Justiz 7, VwGH 1), § 22 (Justiz 32, VwGH 1). Das Bundesfinanzgericht ist nicht durchsucht.

* **OGH RS0133991:** Bei Schuldsprüchen nach § 39 und nach § 33 ist »neben der Freiheitsstrafe (§ 39 Abs 3 FinStrG) eine Geldstrafe (§ 33 Abs 5 FinStrG) zu verhängen« (`einheitlich_faelle`).
* **OGH RS0085981:** Nur inländische Vorverurteilungen zählen, anders als nach § 31 Abs 2 StGB. **OGH RS0086065, RS0085988:** Nur eine frühere Strafe wegen eines Finanzvergehens zählt. **OGH RS0086048:** Auch auf eine Wertersatzstrafe ist Bedacht zu nehmen. **OGH RS0090610** (zu § 31 StGB): Die frühere Entscheidung muss rechtskräftig sein.
* **OGH RS0118271:** § 22 Abs 2 schließt nur Betrug und Täuschung durch dieselbe Tat aus. **OGH RS0086155:** Wer ohne jede Abgabenpflicht eine Gutschrift herauslockt, begeht Betrug und keine Abgabenhinterziehung.
* **OGH RS0133495:** Legt der Täter nach vollendetem Abgabenbetrug in der Prüfung falsche Beweismittel für einen anderen Sachverhalt vor, ist diese Beweismittelfälschung nicht von § 22 Abs 3 erfasst.
* **OGH RS0142724:** § 22 Abs 1 gilt auch für Verbände: gesonderte Geldbußen. **OGH RS0086122:** Die gesonderten Strafen sind verfassungsrechtlich unbedenklich.

## Befunde

* **Ausländische Vorstrafe: zwei Gesetze, zwei Antworten** (`auslandsstrafe_anders_als_stgb`).
* **Wer beim Hinterziehen eine Rechnung fälscht, wird nur nach dem Finanzstrafgesetz bestraft** (`nebendelikte_faelle`), seit 5. Juni 2004; für andere Delikte wie Amtsmissbrauch kommen beide Strafen zusammen.

## Nicht modelliert

* Wann eine selbständige Tat vorliegt (OGH RS0124712), die Mindeststrafe des § 23 Abs 4 für die summierte Drohung (OGH RS0132216; `Strafrahmen`, `Bemessung`).
* Bis 2010 galt § 21 Abs 3 ohne den Satz über das Absehen; der OGH ließ es trotzdem zu (RS0086048).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21, 22 FinStrG (einheitliche Strafe, Zusatzstrafe, Zusammentreffen mit StGB-Delikten), OGH RS0133991, RS0085981, RS0086065, RS0118271, RS0133495, RS0086155 | `einheitlich_faelle`, `zusatzstrafe_faelle`, `auslandsstrafe_anders_als_stgb`, `nebendelikte_faelle`

namespace AustrianLawLean.FinStrG.Zusammentreffen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)
open StGB.NachtraeglicheVerurteilung (Zusatz Nachtraeglich)

/-! ## Die einheitliche Strafe (§ 21 Abs 1 und 2) -/

/-- Wie eine Strafart angedroht ist. -/
inductive Androhung where
  | keine
  /-- „kann verhängt werden“, oder nur nach Maßgabe des § 15 Abs 2. -/
  | fakultativ
  | zwingend
  deriving DecidableEq, Repr

/-- Eine der zusammentreffenden Strafdrohungen. Geld in Cent, Freiheitsstrafe in Monaten. -/
structure Drohung where
  geld : Androhung
  geldHoechst : Nat
  geldMindest : Nat
  /-- Die Geldstrafdrohung hängt von einem Wertbetrag ab. -/
  wertabhaengig : Bool
  freiheit : Androhung
  freiheitHoechst : Nat
  freiheitMindest : Nat
  verfall : Bool
  deriving DecidableEq, Repr

/-- § 33 Abs 5: Abgabenhinterziehung mit Wertbetrag `w` in Cent. -/
def beispielHinterziehung (w : Nat) : Drohung := ⟨.zwingend, 2 * w, 0, true, .fakultativ, 48, 0, false⟩

/-- § 39 Abs 3 lit b: Abgabenbetrug über 500 000 Euro. -/
def beispielAbgabenbetrug : Drohung := ⟨.fakultativ, 250000000, 0, false, .zwingend, 120, 12, false⟩

/-- § 51 Abs 2: Finanzordnungswidrigkeit mit fester Drohung. -/
def beispielOrdnungswidrigkeit : Drohung := ⟨.zwingend, 500000, 0, false, .keine, 0, 0, false⟩

/-- Die stärkste Androhung einer Strafart. -/
def staerkste (as : List Androhung) : Androhung := if as.contains .zwingend then .zwingend else if as.contains .fakultativ then .fakultativ else .keine

/-- Rahmen der einheitlichen Strafe. `geldHoechst` ist `none`, wenn feste und wertabhängige Drohungen zusammentreffen und die Summe der wertabhängigen über jeder einzelnen Drohung liegt: Das Gesetz sagt nicht, ob dann die Summe oder die höchste Einzeldrohung gilt. -/
structure Einheitsstrafe where
  geld : Androhung
  geldHoechst : Option Nat
  geldMindest : Nat
  freiheit : Androhung
  freiheitHoechst : Nat
  freiheitMindest : Nat
  verfall : Bool
  deriving DecidableEq, Repr

/-- § 21 Abs 1 und 2: Rahmen für mehrere Finanzvergehen, über die gleichzeitig erkannt wird. Vor 2011 `none`. -/
def einheitlich (recht : Datum) (ds : List Drohung) : Option Einheitsstrafe :=
  if !seit .novelle2011 recht then none else
  some { geld := staerkste (ds.map (·.geld)), geldHoechst := Strafrahmen.einheitlichHoechst ((ds.filter (·.geld ≠ .keine)).map fun d => (d.wertabhaengig, d.geldHoechst)), geldMindest := (ds.map (·.geldMindest)).foldr max 0,
         freiheit := staerkste (ds.map (·.freiheit)), freiheitHoechst := (ds.map (·.freiheitHoechst)).foldr max 0, freiheitMindest := (ds.map (·.freiheitMindest)).foldr max 0, verfall := ds.any (·.verfall) }

/-- § 21 Abs 1 und 2: zwei Hinterziehungen (Summe); Abgabenbetrug und Hinterziehung (Freiheits- und Geldstrafe zwingend, OGH RS0133991; Höchstmaß der Geldstrafe ist die höhere der beiden Drohungen; offen, wenn erst die Summe zweier Hinterziehungen über dem Abgabenbetrug liegt); Verfall schon wegen einer Tat; die höchste Mindeststrafe. -/
theorem einheitlich_faelle :
    einheitlich ⟨2024, 3, 1⟩ [beispielHinterziehung 100000, beispielHinterziehung 200000] = some ⟨.zwingend, some 600000, 0, .fakultativ, 48, 0, false⟩ ∧
    einheitlich ⟨2024, 3, 1⟩ [beispielAbgabenbetrug, beispielHinterziehung 200000000] = some ⟨.zwingend, some 400000000, 0, .zwingend, 120, 12, false⟩ ∧
    einheitlich ⟨2024, 3, 1⟩ [beispielAbgabenbetrug, beispielHinterziehung 100000] = some ⟨.zwingend, some 250000000, 0, .zwingend, 120, 12, false⟩ ∧
    einheitlich ⟨2024, 3, 1⟩ [beispielAbgabenbetrug, beispielHinterziehung 100000000, beispielHinterziehung 100000000] = some ⟨.zwingend, none, 0, .zwingend, 120, 12, false⟩ ∧
    einheitlich ⟨2024, 3, 1⟩ [beispielOrdnungswidrigkeit, { beispielOrdnungswidrigkeit with geldHoechst := 4000000, geldMindest := 3000, verfall := true }] = some ⟨.zwingend, some 4000000, 3000, .keine, 0, 0, true⟩ ∧
    einheitlich ⟨2011, 1, 1⟩ [beispielOrdnungswidrigkeit] = some ⟨.zwingend, some 500000, 0, .keine, 0, 0, false⟩ ∧ einheitlich ⟨2010, 12, 31⟩ [beispielOrdnungswidrigkeit] = none := by
  decide +kernel

/-- Die Beispieldrohungen stimmen mit den Rahmen in `Strafrahmen` überein. -/
theorem beispiele_wie_strafrahmen (w : Nat) :
    (beispielHinterziehung w).geldHoechst = Strafrahmen.geldstrafeHoechstCent .hinterziehung w ∧ some (beispielHinterziehung w).freiheitHoechst = Strafrahmen.freiheitsstrafeHoechstMonate .hinterziehung .gericht ∧
    beispielAbgabenbetrug.geldHoechst = Strafrahmen.geldstrafeHoechstCent (.abgabenbetrug true) w ∧ some beispielAbgabenbetrug.freiheitHoechst = Strafrahmen.freiheitsstrafeHoechstMonate (.abgabenbetrug true) .gericht ∧
    beispielAbgabenbetrug.freiheitMindest = Strafrahmen.freiheitsstrafeMindestMonate (.abgabenbetrug true) ∧ beispielOrdnungswidrigkeit.geldHoechst = Strafrahmen.geldstrafeHoechstCent .finanzordnungswidrigkeit51 w :=
  ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

/-! ## Zusatzstrafe (§ 21 Abs 3 und 4) -/

/-- Die frühere Bestrafung. Von welcher Stelle sie stammt, ist gleichgültig (Abs 4) und deshalb keine Eingabe. -/
structure Vorstrafe where
  /-- Wegen eines Finanzvergehens. -/
  finanzvergehen : Bool
  inlaendisch : Bool
  rechtskraeftig : Wertung
  /-- Die neue Tat hätte nach ihrer Begehungszeit schon damals mitbestraft werden können. -/
  gemeinsamMoeglich : Wertung
  deriving DecidableEq, Repr

/-- Musterfall: rechtskräftige inländische Strafe wegen eines Finanzvergehens; die neue Tat lag davor. -/
def musterVorstrafe : Vorstrafe := ⟨true, true, .ja, .ja⟩

/-- § 21 Abs 3 Satz 1: Ist eine Zusatzstrafe zu verhängen? -/
def zusatzVoraussetzung (v : Vorstrafe) : Wertung := if v.finanzvergehen && v.inlaendisch then Wertung.und v.rechtskraeftig v.gemeinsamMoeglich else .nein

/-- § 21 Abs 3: Höhe der Zusatzstrafe (gerechnet wie zu §§ 31, 40 StGB, Beträge in Cent oder Monaten). Vor 2011 `offen`. -/
def zusatzstrafe (recht : Datum) (v : Vorstrafe) (z : Nachtraeglich) : Zusatz :=
  if seit .novelle2011 recht then StGB.NachtraeglicheVerurteilung.zusatzstrafe (zusatzVoraussetzung v) z else .offen

/-- Zusatzstrafe: Differenz zur gemeinsamen Strafe, Deckel durch die neue Tat und durch die zulässige Summe, Absehen; ohne Voraussetzung keine. -/
theorem zusatzstrafe_faelle :
    zusatzstrafe ⟨2024, 3, 1⟩ musterVorstrafe ⟨10000, 15000, 20000, 60000⟩ = .zusatzstrafe 5000 ∧ zusatzstrafe ⟨2024, 3, 1⟩ musterVorstrafe ⟨10000, 15000, 3000, 60000⟩ = .zusatzstrafe 3000 ∧
    zusatzstrafe ⟨2024, 3, 1⟩ musterVorstrafe ⟨10000, 15000, 20000, 12000⟩ = .zusatzstrafe 2000 ∧ zusatzstrafe ⟨2024, 3, 1⟩ musterVorstrafe ⟨10000, 10000, 20000, 60000⟩ = .absehen ∧
    zusatzstrafe ⟨2024, 3, 1⟩ { musterVorstrafe with gemeinsamMoeglich := .nein } ⟨10000, 15000, 20000, 60000⟩ = .keinFall31 ∧ zusatzstrafe ⟨2024, 3, 1⟩ { musterVorstrafe with finanzvergehen := false } ⟨10000, 15000, 20000, 60000⟩ = .keinFall31 ∧
    zusatzstrafe ⟨2024, 3, 1⟩ { musterVorstrafe with rechtskraeftig := .nein } ⟨10000, 15000, 20000, 60000⟩ = .keinFall31 ∧
    zusatzstrafe ⟨2011, 1, 1⟩ musterVorstrafe ⟨10000, 10000, 20000, 60000⟩ = .absehen ∧ zusatzstrafe ⟨2010, 12, 31⟩ musterVorstrafe ⟨10000, 10000, 20000, 60000⟩ = .offen := by
  decide +kernel

/-- **Befund (OGH RS0085981, § 31 Abs 2 StGB):** Eine ausländische Vorstrafe führt nach dem StGB zur Zusatzstrafe, nach dem FinStrG nicht. -/
theorem auslandsstrafe_anders_als_stgb :
    zusatzVoraussetzung { musterVorstrafe with inlaendisch := false } = .nein ∧ StGB.NachtraeglicheVerurteilung.voraussetzung31 ⟨.ja, .ja⟩ false false = .ja := by
  decide

/-! ## Finanzvergehen und Straftaten nach dem StGB (§ 22) -/

/-- Die andere strafbare Handlung. -/
inductive AndereTat where
  /-- Betrug oder Täuschung durch dieselbe Tat, mit der das Finanzvergehen begangen wurde. -/
  | betrugDurchDieselbeTat
  /-- Urkundenfälschung (§ 223 StGB). -/
  | p223
  /-- § 225a StGB. -/
  | p225a
  /-- Fälschung eines Beweismittels (§ 293 StGB). -/
  | p293
  /-- §§ 163a, 163b StGB. `falscheDarstellung`: begangen, indem der Täter „eine wesentliche Information wirtschaftlich nachteilig falsch oder unvollständig darstellt“. -/
  | p163aOder163b (falscheDarstellung : Wertung)
  /-- Jede andere strafbare Handlung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 22: Wird nur das Finanzvergehen bestraft (`ja`), oder kommen gesonderte Strafen nach Abs 1 zusammen (`nein`)? `zusammenhang`: bei Abs 3 im Zusammenhang mit dem Finanzvergehen, bei Abs 4 ausschließlich im Zusammenhang; `hinterziehung`: Das Finanzvergehen ist eine Abgabenhinterziehung (§ 33). -/
def nurFinanzvergehen (recht : Datum) (a : AndereTat) (zusammenhang : Wertung) (hinterziehung : Bool) : Wertung :=
  match a with
  | .betrugDurchDieselbeTat => .ja
  | .p223 | .p293 => if seit .novelle2004 recht then zusammenhang else .nein
  | .p225a => if seit .novelle2024 recht then zusammenhang else .nein
  | .p163aOder163b falsch => if seit .grobeFahrlaessigkeit2016 recht && hinterziehung then Wertung.und zusammenhang falsch else .nein
  | .andere => .nein

/-- Jedes genannte Delikt mit Grenztag; ohne Zusammenhang und bei anderen Delikten gesonderte Strafen. -/
theorem nebendelikte_faelle :
    nurFinanzvergehen ⟨2024, 3, 1⟩ .betrugDurchDieselbeTat .nein false = .ja ∧ nurFinanzvergehen ⟨2004, 6, 5⟩ .p223 .ja true = .ja ∧ nurFinanzvergehen ⟨2004, 6, 4⟩ .p223 .ja true = .nein ∧
    nurFinanzvergehen ⟨2004, 6, 5⟩ .p293 .ja true = .ja ∧ nurFinanzvergehen ⟨2004, 6, 4⟩ .p293 .ja true = .nein ∧ nurFinanzvergehen ⟨2024, 3, 1⟩ .p293 .nein true = .nein ∧ nurFinanzvergehen ⟨2024, 3, 1⟩ .p223 .offen true = .offen ∧
    nurFinanzvergehen ⟨2024, 7, 20⟩ .p225a .ja false = .ja ∧ nurFinanzvergehen ⟨2024, 7, 19⟩ .p225a .ja false = .nein ∧
    nurFinanzvergehen ⟨2016, 1, 1⟩ (.p163aOder163b .ja) .ja true = .ja ∧ nurFinanzvergehen ⟨2015, 12, 31⟩ (.p163aOder163b .ja) .ja true = .nein ∧ nurFinanzvergehen ⟨2024, 3, 1⟩ (.p163aOder163b .ja) .ja false = .nein ∧
    nurFinanzvergehen ⟨2024, 3, 1⟩ (.p163aOder163b .nein) .ja true = .nein ∧ nurFinanzvergehen ⟨2024, 3, 1⟩ (.p163aOder163b .offen) .ja true = .offen ∧
    nurFinanzvergehen ⟨2024, 3, 1⟩ .andere .ja true = .nein := by
  decide +kernel

end AustrianLawLean.FinStrG.Zusammentreffen
