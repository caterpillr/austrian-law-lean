/-!
# Steiermärkisches Leichenbestattungsgesetz 2010 (StLBG): Bestimmungsrecht über Art und Ort

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Leichenbestattungsgesetz 2010, LGBl. Nr. 78/2010, Gesetzesnummer 20000024, Fassung vom 13. Dezember 2026,
CC BY 4.0. **§ 17 Abs 1 StLBG** (`LST40000218`): „Bestattungsart und -ort richten sich nach dem Willen der/des Verstorbenen.
Liegt eine ausdrückliche Willenserklärung der/des Verstorbenen nicht vor und ist ihr/sein Wille auch sonst nicht eindeutig
erkennbar, steht der Ehegattin/dem Ehegatten, der eingetragenen Partnerin/dem eingetragenen Partner, den volljährigen Kindern dem
Alter nach und den Eltern der/des Verstorbenen bzw. einer sonstigen der/dem Verstorbenen nahestehenden Person, die mit ihr/ihm bis
zu ihrem/seinem Tode in Haushaltsgemeinschaft gelebt hat, in dieser Reihenfolge das Recht zu, Bestattungsart und -ort zu bestimmen.
Ist keine dieser Personen vorhanden oder können sich diese über die Bestattungsart nicht einigen, ist die Leiche der Erdbestattung
zuzuführen.“

## Rechnung (Lesart)

* **Vier Gruppen in fester Reihenfolge:** Ehegattin bzw. Ehegatte und eingetragene Partnerin bzw. eingetragener Partner (eine
  Gruppe), volljährige Kinder, Eltern, sonstige nahestehende Person im Haushalt. Jede Gruppe geht der folgenden vor; innerhalb
  einer Gruppe gilt: Die volljährigen Kinder sind „dem Alter nach“ gereiht, das Modell bildet diese Reihung nicht ab; für die
  Eltern und die Haushaltsperson sagt der Wortlaut nichts zur Reihung innerhalb der Gruppe.
* **Erdbestattung als Auffangregel:** Ist keine Gruppe vorhanden oder können sich die Berechtigten nicht einigen, ist die Leiche
  der Erdbestattung zuzuführen (`Bestimmung.erdbestattungKraftGesetzes`). Das ist eine gesetzlich festgelegte Art, keine
  Bestimmung durch eine Person.
* **Tatsachen als Eingabe:** Welche Gruppen vorhanden sind und ob eine Einigung besteht, sind Pflichtangaben (keine Vorgabe).

## Rechtsprechung

Keine Entscheidung gefunden: Abfrage am 13. 12. 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach dem Gesetzesnamen, jeweils ohne Treffer.

## Befunde

* **Der Ehegatte geht den Kindern vor (`ehegatte_vor_kindern`):** Ist eine Ehegattin bzw. ein Ehegatte oder eine eingetragene
  Partnerin bzw. ein eingetragener Partner vorhanden, bestimmt diese Person Art und Ort, gleichgültig, wer sonst da ist.
* **Eltern nur ohne Vorrang (`eltern_nur_ohne_vorrang`, Notwendigkeit):** Bestimmen die Eltern, sind weder Ehegatte noch
  volljährige Kinder da. Umgekehrt gilt: Sind weder Ehegatte noch Kinder da und die Berechtigten einig, bestimmen die Eltern
  (`eltern_ohne_vorrang_bestimmen`, hinreichend).
* **Ohne Berechtigten und ohne Einigung ist die Erdbestattung die Regel (`keiner_da_erdbestattung`, `uneinig_erdbestattung`).**
* **Die Reihenfolge gilt nur ohne ausdrücklichen Willen (Lesart):** Der erste Satz des Abs 1 (Wille der oder des Verstorbenen)
  geht vor. Das Modell beantwortet deshalb nur die Frage, wer nach dem Abs 1 zweiter Satz zu bestimmen hat.

## Nicht modelliert

* Der ausdrückliche Wille der oder des Verstorbenen (Abs 1 Satz 1) und die Anatomie (Abs 2, 72 Stunden).
* Die Reihenfolge innerhalb der volljährigen Kinder und der Eltern (nach dem Alter bzw. der Nähe).
* Die Haushaltsgemeinschaft „bis zu ihrem Tode“ als Tatsache (als vorhanden angegeben).
-/

namespace AustrianLawLean.StmkLBG.Angehoerige

/-- Die Gruppen des § 17 Abs 1 StLBG in der Reihenfolge des Gesetzes. -/
inductive Gruppe where
  | ehegatteOderPartner
  | volljaehrigeKinder
  | eltern
  | haushaltsgemeinschaft
  deriving DecidableEq, Repr

/-- Ergebnis: eine Gruppe bestimmt, oder die Erdbestattung greift kraft Gesetzes. -/
inductive Bestimmung where
  | gruppe (g : Gruppe)
  | erdbestattungKraftGesetzes
  deriving DecidableEq, Repr

/-- Die Reihenfolge des § 17 Abs 1 („in dieser Reihenfolge“). -/
def rangfolge : List Gruppe :=
  [.ehegatteOderPartner, .volljaehrigeKinder, .eltern, .haushaltsgemeinschaft]

/-- Die erste vorhandene Gruppe in der Reihenfolge (`none`, wenn keine vorhanden ist). -/
def ersteVorhandene (vorhanden : Gruppe → Bool) : Option Gruppe :=
  rangfolge.find? vorhanden

/-- § 17 Abs 1 StLBG: Die erste vorhandene Gruppe bestimmt Art und Ort, sofern sie sich einigt; sonst
(keine Gruppe oder keine Einigung) die Erdbestattung. `einig` ist eine Tatsache (Pflichtangabe). -/
def bestimmung (vorhanden : Gruppe → Bool) (einig : Bool) : Bestimmung :=
  match ersteVorhandene vorhanden with
  | some g => if einig then .gruppe g else .erdbestattungKraftGesetzes
  | none => .erdbestattungKraftGesetzes

/-- Ist eine Ehegattin bzw. ein Ehegatte oder eine eingetragene Partnerin bzw. ein eingetragener Partner vorhanden und
einig, bestimmt sie oder er (§ 17 Abs 1 Satz 2, die erste Gruppe). -/
theorem ehegatte_vor_kindern (vorhanden : Gruppe → Bool) (h : vorhanden .ehegatteOderPartner = true) :
    bestimmung vorhanden true = .gruppe .ehegatteOderPartner := by
  simp [bestimmung, ersteVorhandene, rangfolge, h]

/-- Sind weder Ehegatte noch Kinder da, aber Eltern, und einig, bestimmen die Eltern (hinreichend). -/
theorem eltern_ohne_vorrang_bestimmen (vorhanden : Gruppe → Bool)
    (h1 : vorhanden .ehegatteOderPartner = false) (h2 : vorhanden .volljaehrigeKinder = false)
    (h3 : vorhanden .eltern = true) :
    bestimmung vorhanden true = .gruppe .eltern := by
  simp [bestimmung, ersteVorhandene, rangfolge, h1, h2, h3]

/-- Bestimmen die Eltern, so waren weder Ehegatte noch volljährige Kinder da (notwendig). -/
theorem eltern_nur_ohne_vorrang (vorhanden : Gruppe → Bool)
    (h : bestimmung vorhanden true = .gruppe .eltern) :
    vorhanden .ehegatteOderPartner = false ∧ vorhanden .volljaehrigeKinder = false := by
  cases h1 : vorhanden .ehegatteOderPartner <;> cases h2 : vorhanden .volljaehrigeKinder <;>
    simp_all [bestimmung, ersteVorhandene, rangfolge]

/-- Ohne vorhandene Gruppe greift die Erdbestattung. -/
theorem keiner_da_erdbestattung (vorhanden : Gruppe → Bool)
    (h : ∀ g, vorhanden g = false) (einig : Bool) :
    bestimmung vorhanden einig = .erdbestattungKraftGesetzes := by
  simp [bestimmung, ersteVorhandene, rangfolge, h]

/-- Ohne Einigung greift die Erdbestattung, auch wenn eine Gruppe vorhanden ist. -/
theorem uneinig_erdbestattung (vorhanden : Gruppe → Bool) (g : Gruppe)
    (hg : ersteVorhandene vorhanden = some g) :
    bestimmung vorhanden false = .erdbestattungKraftGesetzes := by
  simp [bestimmung, hg]

/-- Beispiel: Keine Ehegattin, zwei volljährige Kinder und die Eltern sind da; die Kinder bestimmen (einig). -/
example : bestimmung (fun g => g == .volljaehrigeKinder || g == .eltern) true =
    .gruppe .volljaehrigeKinder := by decide

/-- Beispiel: Niemand ist da: Erdbestattung. -/
example : bestimmung (fun _ => false) true = .erdbestattungKraftGesetzes := by decide

end AustrianLawLean.StmkLBG.Angehoerige
