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
  einer Gruppe gilt: Die volljährigen Kinder sind „dem Alter nach“ gereiht (`aeltestesKind`); für die
  Eltern und die Haushaltsperson sagt der Wortlaut nichts zur Reihung innerhalb der Gruppe.
* **Eltern und Haushaltsperson als eigene Stufen (Lesart):** Der Wortlaut verbindet beide mit „bzw.“ („den Eltern der/des
  Verstorbenen bzw. einer sonstigen … Person“). Das Modell liest „in dieser Reihenfolge“ so, dass die Haushaltsperson nach den
  Eltern kommt; denkbar ist auch, beide als gleichrangig zu lesen. Das Modell entscheidet das nicht aus einer Quelle.
* **Erdbestattung als Auffangregel:** Ist keine Gruppe vorhanden oder gibt es über die Bestattungsart keine Einigung, ist die Leiche
  der Erdbestattung zuzuführen (`Bestimmung.erdbestattungKraftGesetzes`). Das ist eine gesetzlich festgelegte Art, keine
  Bestimmung durch eine Person.
* **Tatsachen als Eingabe:** Welche Gruppen vorhanden sind und ob eine Einigung besteht, sind Pflichtangaben (keine Vorgabe).
* **Wer sich einigen muss (Lesart):** Der Wortlaut sagt „können sich diese über die Bestattungsart nicht einigen“, ohne
  festzulegen, ob „diese“ alle genannten Personen oder nur die Berechtigten der ersten vorhandenen Gruppe meint. Das Modell
  nimmt die Einigung als eine Eingabe (`einig`) und entscheidet diese Frage nicht. Die Einigung betrifft nach dem Wortlaut
  nur die Bestattungsart; die Auffangregel legt nur die Art fest (Erdbestattung), nicht den Ort. Deshalb heißt `einig = true`
  ‚kein Streit über die Art‘: Wer sich nur über den Ort streitet, ist in diesem Sinn einig. `einig = false` setzt mindestens
  zwei Personen voraus, die sich über die Art nicht einigen; das Modell zählt keine Personen.

## Rechtsprechung

Keine Entscheidung gefunden: Abfrage am 13. 12. 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach dem Gesetzesnamen, jeweils ohne Treffer.

## Befunde

* **Der Ehegatte geht den Kindern vor (`ehegatte_vor_kindern`):** Ist eine Ehegattin bzw. ein Ehegatte oder eine eingetragene
  Partnerin bzw. ein eingetragener Partner vorhanden und gibt es keinen Streit über die Bestattungsart, bestimmt diese Person,
  gleichgültig, wer sonst da ist (bei Uneinigkeit über die Art gilt die Erdbestattung, `uneinig_erdbestattung`).
* **Eltern nur ohne Vorrang (`eltern_nur_ohne_vorrang`, Notwendigkeit):** Bestimmen die Eltern, sind weder Ehegatte noch
  volljährige Kinder da. Umgekehrt gilt: Sind weder Ehegatte noch Kinder da, sind Eltern da und die Berechtigten einig, bestimmen die Eltern
  (`eltern_ohne_vorrang_bestimmen`, hinreichend).
* **Ohne Berechtigten oder ohne Einigung über die Art ist die Erdbestattung die Regel (`keiner_da_erdbestattung`, `uneinig_erdbestattung`).**
* **Die Reihenfolge gilt nur ohne erkennbaren Willen (Wortlaut):** Der erste Satz des Abs 1 (Wille der oder des Verstorbenen)
  geht vor. Das Modell beantwortet deshalb nur die Frage, wer nach dem Abs 1 zweiter Satz zu bestimmen hat.

* **Ausgewiesen:** Die Sätze dieser Datei (`ehegatte_vor_kindern`, `eltern_ohne_vorrang_bestimmen`, `keiner_da_erdbestattung`,
  `uneinig_erdbestattung`) entfalten die Definition `bestimmung`; sie halten die Reihenfolge des Gesetzes an allen Eingaben fest.

## Nicht modelliert

* Der Wille der oder des Verstorbenen (Abs 1 Satz 1; die Reihenfolge gilt nach Satz 2 nur, wenn keine ausdrückliche Willenserklärung vorliegt und der Wille auch sonst nicht eindeutig erkennbar ist) und die Anatomie (Abs 2, 72 Stunden).
* Die Reihenfolge innerhalb der volljährigen Kinder („dem Alter nach“). Für die Eltern und die Haushaltsperson nennt der Wortlaut keine Reihung.
* Ein Streit nur über den Bestattungsort: Die Auffangregel des letzten Satzes nennt ihn nicht.
* Die Haushaltsgemeinschaft „bis zu ihrem Tode“ als Tatsache (als vorhanden angegeben).
-/

-- Modultabelle: § 17 Abs 1 StLBG (Steiermark) | `ehegatte_vor_kindern`, `eltern_nur_ohne_vorrang`, `keiner_da_erdbestattung`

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

/-- § 17 Abs 1: Die volljährigen Kinder kommen „dem Alter nach“; das älteste geht vor. `alterTage`: Alter in Tagen. -/
def aeltestesKind (alterTage : List Nat) : Option Nat := alterTage.max?

/-- § 17 Abs 1: Unter mehreren Kindern geht das an Jahren älteste vor. -/
theorem stmk_das_aelteste_kind :
    aeltestesKind [9000, 12000, 11000] = some 12000 ∧ aeltestesKind [] = none := by decide

/-- Die erste vorhandene Gruppe in der Reihenfolge (`none`, wenn keine vorhanden ist). -/
def ersteVorhandene (vorhanden : Gruppe → Bool) : Option Gruppe :=
  rangfolge.find? vorhanden

/-- § 17 Abs 1 StLBG: Die erste vorhandene Gruppe bestimmt Art und Ort, sofern es über die Bestattungsart keine Uneinigkeit
gibt; sonst (keine Gruppe oder Uneinigkeit) die Erdbestattung. `einig` ist eine Tatsache (Pflichtangabe) und betrifft nur die
Art; wessen Einigung nötig ist („diese“), bleibt der Eingabe überlassen (Lesart, siehe Kopf). -/
def bestimmung (vorhanden : Gruppe → Bool) (einig : Bool) : Bestimmung :=
  match ersteVorhandene vorhanden with
  | some g => if einig then .gruppe g else .erdbestattungKraftGesetzes
  | none => .erdbestattungKraftGesetzes

/-- Ist eine Ehegattin bzw. ein Ehegatte oder eine eingetragene Partnerin bzw. ein eingetragener Partner vorhanden und
kein Streit über die Art, bestimmt sie oder er (§ 17 Abs 1 Satz 2, die erste Gruppe). -/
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

/-- Ohne Einigung über die Art greift die Erdbestattung, auch wenn eine Gruppe vorhanden ist. -/
theorem uneinig_erdbestattung (vorhanden : Gruppe → Bool) (g : Gruppe)
    (hg : ersteVorhandene vorhanden = some g) :
    bestimmung vorhanden false = .erdbestattungKraftGesetzes := by
  simp [bestimmung, hg]

/-- Beispiel: Keine Ehegattin, zwei volljährige Kinder und die Eltern sind da; die Kinder bestimmen (einig). -/
example : bestimmung (fun g => g == .volljaehrigeKinder || g == .eltern) true =
    .gruppe .volljaehrigeKinder := by decide

/-- Beispiel: Nur die Ehegattin ist da: sie bestimmt. -/
example : bestimmung (fun g => g == .ehegatteOderPartner) true = .gruppe .ehegatteOderPartner := by decide

/-- Beispiel: Volljährige Kinder sind sich über die Art nicht einig: Erdbestattung. -/
example : bestimmung (fun g => g == .volljaehrigeKinder) false = .erdbestattungKraftGesetzes := by decide

/-- Beispiel: Nur die Eltern sind da und einig: die Eltern bestimmen. -/
example : bestimmung (fun g => g == .eltern) true = .gruppe .eltern := by decide

/-- Beispiel: Nur eine nahestehende Person aus dem Haushalt ist da und einig: sie bestimmt. -/
example : bestimmung (fun g => g == .haushaltsgemeinschaft) true = .gruppe .haushaltsgemeinschaft := by decide

/-- Beispiel: Niemand ist da: Erdbestattung. -/
example : bestimmung (fun _ => false) true = .erdbestattungKraftGesetzes := by decide

end AustrianLawLean.StmkLBG.Angehoerige
