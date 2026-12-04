import AustrianLawLean.BVG.Bundesrat

/-!
# Der Weg der Bundesgesetzgebung (Art 31, 41 bis 49 B-VG)

Fassung: RIS, 4. Dezember 2026, CC BY 4.0. Bundes-Verfassungsgesetz: Art 31 `NOR40045758`, Art 41
`NOR40188242`, Art 42 `NOR40094600`, Art 43 `NOR40139665`, Art 44 `NOR40045767`, Art 45 `NOR12002719`,
Art 47 `NOR40045880`, Art 48 `NOR40045768`, Art 49 `NOR40152501`.

* **Art 31 B-VG:** „Zu einem Beschluss des Nationalrates ist, soweit in diesem Gesetz nicht anderes
  bestimmt oder im Bundesgesetz über die Geschäftsordnung des Nationalrates für einzelne
  Angelegenheiten nicht anderes festgelegt ist, die Anwesenheit von mindestens einem Drittel der
  Mitglieder und die unbedingte Mehrheit der abgegebenen Stimmen erforderlich.“
* **Art 41 Abs 1 B-VG:** „Gesetzesvorschläge gelangen an den Nationalrat als Anträge seiner Mitglieder,
  des Bundesrates oder eines Drittels der Mitglieder des Bundesrates sowie als Vorlagen der
  Bundesregierung.“
* **Art 41 Abs 2 Satz 1 B-VG:** „Jedes von 100 000 Stimmberechtigten oder von je einem Sechstel der
  Stimmberechtigten dreier Länder unterstützte Volksbegehren ist von der Bundeswahlbehörde dem
  Nationalrat zur Behandlung vorzulegen.“
* **Art 43 B-VG:** „Einer Volksabstimmung ist jeder Gesetzesbeschluss des Nationalrates nach
  Beendigung des Verfahrens gemäß Art. 42 beziehungsweise gemäß Art. 42a, jedoch vor seiner
  Beurkundung durch den Bundespräsidenten, zu unterziehen, wenn der Nationalrat es beschließt oder die
  Mehrheit der Mitglieder des Nationalrates es verlangt.“
* **Art 44 Abs 1 B-VG:** „Verfassungsgesetze oder in einfachen Gesetzen enthaltene
  Verfassungsbestimmungen können vom Nationalrat nur in Anwesenheit von mindestens der Hälfte der
  Mitglieder und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen beschlossen werden; sie
  sind als solche („Verfassungsgesetz“, „Verfassungsbestimmung“) ausdrücklich zu bezeichnen.“
* **Art 44 Abs 3 B-VG:** „Jede Gesamtänderung der Bundesverfassung, eine Teiländerung aber nur, wenn
  dies von einem Drittel der Mitglieder des Nationalrates oder des Bundesrates verlangt wird, ist nach
  Beendigung des Verfahrens gemäß Art. 42, jedoch vor der Beurkundung durch den Bundespräsidenten,
  einer Abstimmung des gesamten Bundesvolkes zu unterziehen.“
* **Art 45 Abs 1 B-VG:** „In der Volksabstimmung entscheidet die unbedingte Mehrheit der gültig
  abgegebenen Stimmen.“
* **Art 47 B-VG:** „(1) Das verfassungsmäßige Zustandekommen der Bundesgesetze wird durch den
  Bundespräsidenten beurkundet. (2) Die Vorlage zur Beurkundung erfolgt durch den Bundeskanzler. (3) Die
  Beurkundung ist vom Bundeskanzler gegenzuzeichnen.“
* **Art 48 B-VG:** „Bundesgesetze und gemäß Art. 50 Abs. 1 genehmigte Staatsverträge werden mit
  Berufung auf den Beschluss des Nationalrates, Bundesgesetze, die auf einer Volksabstimmung beruhen,
  mit Berufung auf das Ergebnis der Volksabstimmung kundgemacht.“
* **Art 49 Abs 1 B-VG:** „Die Bundesgesetze sind vom Bundeskanzler im Bundesgesetzblatt kundzumachen.
  Soweit nicht ausdrücklich anderes bestimmt ist, treten sie mit Ablauf des Tages ihrer Kundmachung in
  Kraft und gelten für das gesamte Bundesgebiet.“

Die Rolle des Bundesrates (Art 42, Art 44 Abs 2) steht in `BVG/Bundesrat.lean`, das Beschlussquorum für
Verfassungsgesetze in `BVG/Verfassungsgesetz.lean`. Quelle: Rechtsinformationssystem des Bundes (RIS),
CC BY 4.0.

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "B-VG Art42" --gericht Vfgh`): keine Entscheidung, die den Ablauf des
Verfahrens über den Wortlaut hinaus regelt. VfGH G212/03 (ECLI:AT:VFGH:2004:G212.2003) betrifft nur die
Geschäftsordnung des Bundesrates; VfGH B1348/02 (ECLI:AT:VFGH:2002:B1348.2002) im Leitsatz: „kein
Einfluss der Nichteinhaltung des europarechtlichen Informations- und Genehmigungsverfahrens für
Beihilfen auf das verfassungsmäßige Zustandekommen eines Bundesgesetzes“. Das Modell beantwortet
damit nur, ob der Weg des B-VG eingehalten ist (`Stand.beurkundbar`), nicht die Prüfung des
verfassungsmäßigen Zustandekommens durch den VfGH (Art 140).

## Befunde

* **Der Weg als Folge von Hürden (`Stand`):** Nationalratsbeschluss (Art 31 oder 44 Abs 1), Bundesrat
  (Art 42), Zustimmung des Bundesrates bei Länderzuständigkeiten (Art 44 Abs 2), Volksabstimmung (Art 43,
  44 Abs 3), dann Beurkundung und Kundmachung (Art 47 bis 49). `stand` prüft sie in dieser Reihenfolge,
  die erste offene Hürde bestimmt den Stand.
* **Verfassungsgesetze brauchen mehr Anwesende als einfache (`verfassung_strenger`,
  `mindestanwesenheit`):** Einfache Gesetze: ein Drittel der Mitglieder (61 von 183); Verfassungsgesetze:
  die Hälfte (92) und zwei Drittel der abgegebenen Stimmen. Das Modell verlangt für beide mindestens
  eine Ja-Stimme.
* **Der Bundesrat kann ein einfaches Gesetz nicht endgültig verhindern
  (`bundesrat_kann_einfaches_gesetz_nicht_verhindern`):** Hat der Nationalrat den Beschluss gefasst und
  wiederholt er ihn nach einem Einspruch bei Anwesenheit von mindestens 92 Mitgliedern, ist der Beschluss
  beurkundbar. Voraussetzung: keine Volksabstimmung.
* **Bei Länderzuständigkeiten kann er es (`bundesrat_kann_laenderverfassung_verhindern`):** Fehlt bei
  einer Verfassungsbestimmung, die die Zuständigkeit der Länder einschränkt, die Zustimmung des
  Bundesrates nach Art 44 Abs 2, ist der Beschluss nie beurkundbar, auch nicht nach Wiederholung.
* **Eine Gesamtänderung braucht immer die Volksabstimmung (`gesamtaenderung_braucht_volksabstimmung`),
  eine Teiländerung nur auf Verlangen eines Drittels der Mitglieder des Nationalrates oder des
  Bundesrates (`teilaenderung_nur_auf_verlangen`), sonst nur, wenn der Nationalrat die Abstimmung nach
  Art 43 selbst beschließt oder die Mehrheit seiner Mitglieder sie verlangt.**
* **Das Gesetz gilt ab dem Tag nach der Kundmachung (`inkrafttreten_nach_kundmachung`):** „mit Ablauf
  des Tages ihrer Kundmachung“ heißt: erster Geltungstag ist der folgende Tag, es sei denn, das Gesetz
  bestimmt anderes.

**Annahmen:** (1) „Abgegebene Stimmen“ sind Ja plus Nein; Enthaltungen zählen nicht. Mindestens eine
Ja-Stimme ist Modellannahme, damit ein Beschluss ohne jede Stimme nicht gilt. (2) Die Zahl der
Mitglieder des Nationalrates (183) steht in § 1 Abs 1 NRWO 1992, nicht im B-VG; die Zahl der Mitglieder
des Bundesrates ist Parameter (Art 34 B-VG). (3) Ob eine Änderung eine Gesamt- oder Teiländerung ist
und ob eine Verfassungsbestimmung Länderzuständigkeiten einschränkt, ist Rechtsfrage und Parameter.

## Nicht modelliert

* Die Geschäftsordnung des Nationalrates (Art 31: „soweit … im Bundesgesetz über die Geschäftsordnung
  … nicht anderes festgelegt ist“), die Lesungen und Ausschüsse, Art 42a (Zustimmung der Länder), die
  Prüfung durch den Bundespräsidenten, Staatsverträge (Art 50) und Landesgesetzgebung.
* Das Volksbegehren nach Art 41 Abs 2 nur als Schwelle (Unterstützer); Eintragungsverfahren,
  Behandlung im Nationalrat, elektronische Unterstützung, Art 41 Abs 3.
* Art 49 Abs 2 bis 4 (Staatsverträge, Zugänglichkeit des Bundesgesetzblatts, nähere Bestimmungen).
* Fristen für die Volksabstimmung und das Ergebnis im Einzelnen (Art 45 Abs 2, Art 46): Modell kennt
  nur das Ergebnis (angenommen oder nicht). Die Folge einer abgelehnten Volksabstimmung (keine
  Beurkundung) ist im Wortlaut von Art 45 nicht ausgeschrieben und hier **Lehre**.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVG.Gesetzgebung

open Verfassungsgesetz (mitglieder)
open Bundesrat

/-! ## Initiative (Art 41) -/

/-- Wer einen Gesetzesvorschlag einbringt (Art 41 Abs 1 und 2). -/
inductive Initiative where
  /-- Antrag von Mitgliedern des Nationalrates. -/
  | nationalratsmitglieder
  /-- Antrag des Bundesrates. -/
  | bundesrat
  /-- Antrag eines Drittels der Mitglieder des Bundesrates. -/
  | drittelDesBundesrates
  /-- Vorlage der Bundesregierung. -/
  | bundesregierung
  /-- Volksbegehren: `unterstuetzer` Stimmberechtigte insgesamt; `laender` je Land (Unterstützer,
      Stimmberechtigte). -/
  | volksbegehren (unterstuetzer : Nat) (laender : List (Nat × Nat))

/-- Art 41 Abs 2: Zahl der Länder, in denen mindestens ein Sechstel der Stimmberechtigten das
    Volksbegehren unterstützt. -/
def laenderMitSechstel (laender : List (Nat × Nat)) : Nat :=
  (laender.filter (fun p => decide (0 < p.2 ∧ p.2 ≤ 6 * p.1))).length

/-- Art 41 Abs 1 und 2: Die Initiative gelangt an den Nationalrat. Ein Volksbegehren braucht 100 000
    Stimmberechtigte oder je ein Sechstel der Stimmberechtigten dreier Länder. -/
def gelangtAnNationalrat : Initiative → Bool
  | .volksbegehren u laender => decide (100000 ≤ u ∨ 3 ≤ laenderMitSechstel laender)
  | _ => true

/-- Ein Volksbegehren mit 99 999 Unterstützern, aber einem Sechstel in drei Ländern; eines ohne
    beides; eines mit genau 100 000; Anträge und Vorlagen gelangen immer an den Nationalrat. -/
example :
    gelangtAnNationalrat (.volksbegehren 99999 [(2, 10), (3, 18), (5, 30)]) = true ∧
    gelangtAnNationalrat (.volksbegehren 99999 [(2, 10), (3, 18), (4, 30)]) = false ∧
    gelangtAnNationalrat (.volksbegehren 100000 []) = true ∧
    gelangtAnNationalrat (.volksbegehren 99999 []) = false ∧
    gelangtAnNationalrat .bundesregierung = true ∧
    gelangtAnNationalrat .drittelDesBundesrates = true := by
  decide

/-! ## Beschluss im Nationalrat (Art 31, Art 44 Abs 1) -/

/-- Art 31: Anwesenheit von mindestens einem Drittel der Mitglieder und unbedingte Mehrheit der
    abgegebenen Stimmen (mehr Ja als Nein). Modellannahme: mindestens eine Ja-Stimme (folgt aus der
    Mehrheit). -/
def beschlussEinfach (anwesend ja nein : Nat) : Bool :=
  decide (3 * anwesend ≥ mitglieder ∧ nein < ja ∧ ja + nein ≤ anwesend)

/-- Art 44 Abs 1 Satz 1: Anwesenheit von mindestens der Hälfte der Mitglieder und Zweidrittelmehrheit
    der abgegebenen Stimmen (`Verfassungsgesetz.beschlossen`), Modellannahme: mindestens eine
    Ja-Stimme. Satz 2 (ausdrückliche Bezeichnung) steht im Parameter `bezeichnet` von `stand`. -/
def beschlussVerfassung (anwesend ja nein : Nat) : Bool :=
  decide (Verfassungsgesetz.beschlossen anwesend ja nein ∧ 0 < ja)

/-- Was für ein Verfassungsgesetz reicht, reicht auch für ein einfaches Gesetz: Der Beschluss mit
    Verfassungsmehrheit erfüllt auch Art 31. -/
theorem verfassung_strenger (a j n : Nat) (h : beschlussVerfassung a j n = true) :
    beschlussEinfach a j n = true := by
  have hm : mitglieder = 183 := rfl
  unfold beschlussVerfassung at h
  have h' := of_decide_eq_true h
  unfold Verfassungsgesetz.beschlossen at h'
  unfold beschlussEinfach
  apply decide_eq_true
  omega

/-- Mindestanwesenheit im Modell (183 Mitglieder): 61 genügen für ein einfaches Gesetz, 60 nicht;
    92 genügen für ein Verfassungsgesetz, 91 nicht. -/
theorem mindestanwesenheit :
    beschlussEinfach 61 40 21 = true ∧ beschlussEinfach 60 40 20 = false ∧
    beschlussVerfassung 92 62 30 = true ∧ beschlussVerfassung 91 91 0 = false := by
  decide

/-- Nichtleerheit: 50 zu 50 Stimmen ist keine Mehrheit; 92 Anwesende mit 61 zu 31 sind keine
    Zweidrittelmehrheit; ohne jede Stimme gibt es keinen Beschluss. -/
example : beschlussEinfach 100 50 50 = false ∧ beschlussVerfassung 92 61 31 = false ∧
    beschlussVerfassung 92 0 0 = false ∧ beschlussEinfach 100 0 0 = false := by
  decide

/-! ## Volksabstimmung (Art 43, 44 Abs 3, 45) -/

/-- Art der Änderung der Bundesverfassung (Art 44 Abs 3); ob eine Änderung eine Gesamt- oder
    Teiländerung ist, ist Rechtsfrage und Parameter. -/
inductive Aenderung where
  /-- Keine Änderung der Bundesverfassung. -/
  | keine
  /-- Teiländerung der Bundesverfassung. -/
  | teil
  /-- Gesamtänderung der Bundesverfassung. -/
  | gesamt
  deriving DecidableEq, Repr

/-- Alles zur Volksabstimmung. -/
structure Volk where
  /-- Art der Änderung der Bundesverfassung. -/
  aenderung : Aenderung := .keine
  /-- Mitglieder des Nationalrates, die eine Volksabstimmung verlangen. -/
  verlangtNationalrat : Nat := 0
  /-- Mitglieder des Bundesrates, die eine Volksabstimmung verlangen. -/
  verlangtBundesrat : Nat := 0
  /-- Der Nationalrat beschließt die Volksabstimmung (Art 43). -/
  nationalratBeschliesst : Bool := false
  /-- Ergebnis der Volksabstimmung: `none` noch nicht durchgeführt; `some (ja, nein)` gültige
      Stimmen (Art 45 Abs 1). -/
  ergebnis : Option (Nat × Nat) := none

/-- Art 43 und Art 44 Abs 3: Muss der Gesetzesbeschluss einer Volksabstimmung unterzogen werden?
    `mitgliederBR`: Zahl der Mitglieder des Bundesrates (Parameter). Art 43: der Nationalrat
    beschließt es oder die Mehrheit seiner Mitglieder verlangt es. Art 44 Abs 3: Gesamtänderung
    immer, Teiländerung bei Verlangen eines Drittels der Mitglieder des Nationalrates oder des
    Bundesrates. -/
def volksabstimmungErforderlich (mitgliederBR : Nat) (v : Volk) : Bool :=
  v.nationalratBeschliesst ||
  decide (mitglieder < 2 * v.verlangtNationalrat) ||
  decide (v.aenderung = .gesamt) ||
  (decide (v.aenderung = .teil) &&
    (decide (mitglieder ≤ 3 * v.verlangtNationalrat) ||
     decide (0 < mitgliederBR ∧ mitgliederBR ≤ 3 * v.verlangtBundesrat)))

/-- Art 45 Abs 1: angenommen, wenn die unbedingte Mehrheit der gültig abgegebenen Stimmen Ja ist. -/
def angenommen (v : Volk) : Option Bool :=
  v.ergebnis.map (fun r => decide (r.2 < r.1))

/-- Art 44 Abs 3: Eine Gesamtänderung braucht stets die Volksabstimmung. -/
theorem gesamtaenderung_braucht_volksabstimmung (m : Nat) (v : Volk) (h : v.aenderung = .gesamt) :
    volksabstimmungErforderlich m v = true := by
  simp [volksabstimmungErforderlich, h]

/-- Art 44 Abs 3: Eine Teiländerung braucht die Volksabstimmung nur auf Verlangen eines Drittels:
    verlangt weniger als ein Drittel der Mitglieder des Nationalrates (`3 * verlangt < 183`) und
    weniger als ein Drittel der Mitglieder des Bundesrates (oder hat der Bundesrat keine Mitglieder
    im Modell) und beschließt der Nationalrat sie nicht nach Art 43, ist keine erforderlich. Das
    gilt für jede Zahl unter der Schwelle, nicht nur für null. -/
theorem teilaenderung_nur_auf_verlangen (m : Nat) (v : Volk) (h : v.aenderung = .teil)
    (h1 : 3 * v.verlangtNationalrat < mitglieder)
    (h2 : m = 0 ∨ 3 * v.verlangtBundesrat < m)
    (h3 : v.nationalratBeschliesst = false) : volksabstimmungErforderlich m v = false := by
  have hm : mitglieder = 183 := rfl
  simp only [volksabstimmungErforderlich, h, h3, Bool.false_or, Bool.or_eq_false_iff,
    Bool.and_eq_false_imp, decide_eq_false_iff_not, decide_eq_true_eq]
  have hg : ¬ Aenderung.teil = Aenderung.gesamt := by decide
  simp only [hg, not_false_eq_true, true_imp_iff, and_true]
  omega

/-- Gegenstück: Hat der Nationalrat die Volksabstimmung nach Art 43 beschlossen, ist sie auch bei
    einer Teiländerung ohne jedes Verlangen erforderlich. -/
theorem teilaenderung_nach_art43 (m : Nat) :
    volksabstimmungErforderlich m { aenderung := .teil, nationalratBeschliesst := true } = true := by
  simp [volksabstimmungErforderlich]

/-- Nichtleerheit: Gesamtänderung, Teiländerung mit 61 verlangenden Nationalratsmitgliedern (ein
    Drittel von 183), mit 60 nicht, Mehrheit der Mitglieder (92), Beschluss, keine Änderung ohne
    Verlangen; Bundesrat mit 20 von 60. -/
example :
    volksabstimmungErforderlich 60 { aenderung := .gesamt } = true ∧
    volksabstimmungErforderlich 60 { aenderung := .teil, verlangtNationalrat := 61 } = true ∧
    volksabstimmungErforderlich 60 { aenderung := .teil, verlangtNationalrat := 60 } = false ∧
    volksabstimmungErforderlich 60 { aenderung := .teil, verlangtBundesrat := 20 } = true ∧
    volksabstimmungErforderlich 60 { aenderung := .teil, verlangtBundesrat := 19 } = false ∧
    volksabstimmungErforderlich 60 { verlangtNationalrat := 92 } = true ∧
    volksabstimmungErforderlich 60 { verlangtNationalrat := 91 } = false ∧
    volksabstimmungErforderlich 60 { nationalratBeschliesst := true } = true ∧
    volksabstimmungErforderlich 60 { verlangtNationalrat := 61 } = false := by
  decide

/-- Art 45 Abs 1: 51 zu 49 ist angenommen, 50 zu 50 nicht (keine unbedingte Mehrheit). -/
example : angenommen { ergebnis := some (51, 49) } = some true ∧
    angenommen { ergebnis := some (50, 50) } = some false ∧ angenommen {} = none := by
  decide

/-! ## Der Weg im Ganzen -/

/-- Der Beschluss des Nationalrates. -/
structure Beschluss where
  /-- Anwesende Mitglieder. -/
  anwesend : Nat
  /-- Ja-Stimmen. -/
  ja : Nat
  /-- Nein-Stimmen. -/
  nein : Nat
  /-- Der Beschluss enthält Verfassungsrecht (Verfassungsgesetz oder Verfassungsbestimmung). -/
  verfassungsrang : Bool := false
  /-- Art 44 Abs 1 Satz 2: ausdrücklich als „Verfassungsgesetz“ oder „Verfassungsbestimmung“
      bezeichnet. -/
  bezeichnet : Bool := true

/-- Alles zum Bundesrat. -/
structure BundesratsTeil where
  /-- Art 42 Abs 5: Ausnahmegegenstand (`none`: keiner). -/
  ausnahme : Option Ausnahme := none
  /-- Verhalten des Bundesrates (Art 42 Abs 4). -/
  haltung : Haltung := .keinEinspruchBeschlossen
  /-- Der Nationalrat wiederholt seinen Beschluss bei so vielen Anwesenden (Art 42 Abs 4 Satz 1). -/
  beharrung : Option Nat := none
  /-- Die Verfassungsbestimmung schränkt die Zuständigkeit der Länder in Gesetzgebung oder Vollziehung
      ein (Art 44 Abs 2). -/
  laenderzustaendigkeitEingeschraenkt : Bool := false
  /-- Zustimmung des Bundesrates: `some (anwesend, ja, nein)` (Art 44 Abs 2). -/
  zustimmung : Option (Nat × Nat × Nat) := none
  /-- Zahl der Mitglieder des Bundesrates (Parameter, Art 34). -/
  mitgliederBR : Nat := 60

/-- Wo der Gesetzesbeschluss im Verfahren steht. -/
inductive Stand where
  /-- Der Nationalrat hat nicht gültig beschlossen (Anwesenheit oder Mehrheit fehlen). -/
  | keinGueltigerBeschluss
  /-- Verfassungsrecht ohne ausdrückliche Bezeichnung (Art 44 Abs 1 Satz 2). -/
  | verfassungNichtBezeichnet
  /-- Ein wirksamer Einspruch des Bundesrates steht (Art 42 Abs 2). -/
  | einspruchHindert
  /-- Die Zustimmung des Bundesrates nach Art 44 Abs 2 fehlt. -/
  | zustimmungBundesratFehlt
  /-- Eine Volksabstimmung ist erforderlich und noch nicht durchgeführt (Art 43, 44 Abs 3). -/
  | volksabstimmungAusstehend
  /-- Die Volksabstimmung ergab keine Mehrheit. -/
  | volksabstimmungAbgelehnt
  /-- Alle Hürden des Verfahrens genommen: der Gesetzesbeschluss ist zu beurkunden (Art 47). -/
  | beurkundbar
  deriving DecidableEq, Repr

/-- Der Weg bis zur Beurkundung: Art 31 oder 44 Abs 1, Art 42, Art 44 Abs 2, Art 43 und 44 Abs 3 (in
    dieser Reihenfolge, wie im Wortlaut „nach Beendigung des Verfahrens gemäß Art. 42, jedoch vor der
    Beurkundung“). -/
def stand (b : Beschluss) (br : BundesratsTeil) (v : Volk) : Stand :=
  if (if b.verfassungsrang then beschlussVerfassung b.anwesend b.ja b.nein
      else beschlussEinfach b.anwesend b.ja b.nein) = false then .keinGueltigerBeschluss
  else if b.verfassungsrang = true ∧ b.bezeichnet = false then .verfassungNichtBezeichnet
  else if ausgang br.ausnahme br.haltung br.beharrung = .einspruchHindert then .einspruchHindert
  else if b.verfassungsrang = true ∧ br.laenderzustaendigkeitEingeschraenkt = true ∧
      zustimmungErteilt br.mitgliederBR br.zustimmung = false then .zustimmungBundesratFehlt
  else if volksabstimmungErforderlich br.mitgliederBR v = true then
    (match angenommen v with
     | none => .volksabstimmungAusstehend
     | some true => .beurkundbar
     | some false => .volksabstimmungAbgelehnt)
  else .beurkundbar

/-- Der Bundesrat kann ein einfaches Gesetz nicht endgültig verhindern: Hat der Nationalrat gültig
    beschlossen, und wiederholt er ihn bei Anwesenheit von mindestens der Hälfte der Mitglieder (92
    von 183), ist der Beschluss beurkundbar, gleich welchen Einspruch der Bundesrat erhoben hat.
    Voraussetzung: kein Verfassungsrang und keine Volksabstimmung. -/
theorem bundesrat_kann_einfaches_gesetz_nicht_verhindern (b : Beschluss) (br : BundesratsTeil)
    (v : Volk) (a : Nat) (hb : b.verfassungsrang = false)
    (hg : beschlussEinfach b.anwesend b.ja b.nein = true) (hbr : br.beharrung = some a)
    (ha : 2 * a ≥ mitglieder) (hv : volksabstimmungErforderlich br.mitgliederBR v = false) :
    stand b br v = .beurkundbar := by
  have h1 := einspruch_ist_nur_aufschiebend br.ausnahme br.haltung a ha
  rw [← hbr] at h1
  simp [stand, hb, hg, h1, hv]

/-- Bei einer Verfassungsbestimmung, die die Zuständigkeit der Länder einschränkt, kann der
    Bundesrat die Zustimmung versagen (Art 44 Abs 2) und damit das Zustandekommen verhindern: Fehlt
    die Zustimmung, ist der Beschluss nicht beurkundbar, auch wenn der Nationalrat nach einem Einspruch
    wiederholt. -/
theorem bundesrat_kann_laenderverfassung_verhindern (b : Beschluss) (br : BundesratsTeil) (v : Volk)
    (hb : b.verfassungsrang = true) (hl : br.laenderzustaendigkeitEingeschraenkt = true)
    (hz : zustimmungErteilt br.mitgliederBR br.zustimmung = false) :
    stand b br v ≠ .beurkundbar := by
  intro h
  unfold stand at h
  split at h <;> (try split at h) <;> (try split at h) <;> (try split at h) <;> (try split at h) <;>
    simp_all

/-- Art 44 Abs 3: Eine Gesamtänderung ist nicht beurkundbar, solange das Ergebnis der
    Volksabstimmung nicht vorliegt (gleich wie der Nationalrat und der Bundesrat entschieden haben). -/
theorem gesamtaenderung_erst_nach_volksabstimmung (b : Beschluss) (br : BundesratsTeil) (v : Volk)
    (h : v.aenderung = .gesamt) (hn : v.ergebnis = none) : stand b br v ≠ .beurkundbar := by
  have hv := gesamtaenderung_braucht_volksabstimmung br.mitgliederBR v h
  have ha : angenommen v = none := by simp [angenommen, hn]
  intro h
  unfold stand at h
  split at h <;> (try split at h) <;> (try split at h) <;> (try split at h) <;> (try split at h) <;>
    simp_all

/-! ## Beurkundung und Kundmachung (Art 47 bis 49) -/

/-- Art 47: Der Bundespräsident beurkundet, der Bundeskanzler legt vor und zeichnet gegen. Der
    Gesetzesbeschluss kann kundgemacht werden, wenn der Weg bis zur Beurkundung durchlaufen ist
    (`Stand.beurkundbar`) und beurkundet und gegengezeichnet wurde. -/
def kundmachbar (s : Stand) (beurkundetVomBundespraesidenten gegengezeichnetVomKanzler : Bool) : Bool :=
  decide (s = .beurkundbar) && beurkundetVomBundespraesidenten && gegengezeichnetVomKanzler

/-- Art 48: Worauf sich die Kundmachung beruft. -/
inductive Berufung where
  /-- Auf den Beschluss des Nationalrates. -/
  | beschlussNationalrat
  /-- Auf das Ergebnis der Volksabstimmung (Gesetze, die auf einer Volksabstimmung beruhen). -/
  | ergebnisVolksabstimmung
  deriving DecidableEq, Repr

/-- Art 48: Beruht das Gesetz auf einer durchgeführten Volksabstimmung, beruft sich die
    Kundmachung auf deren Ergebnis, sonst auf den Beschluss des Nationalrates. -/
def berufung (v : Volk) : Berufung :=
  if v.ergebnis.isSome then .ergebnisVolksabstimmung else .beschlussNationalrat

/-- Art 49 Abs 1: erster Tag der Geltung. `tag` ist der Tag der Kundmachung (Tageszähler);
    `abweichend` ein im Gesetz ausdrücklich bestimmter erster Geltungstag. Ohne Bestimmung tritt das
    Gesetz „mit Ablauf des Tages ihrer Kundmachung“ in Kraft: erster Geltungstag ist der Folgetag. -/
def ersterGeltungstag (tag : Nat) (abweichend : Option Nat) : Nat :=
  match abweichend with
  | some t => t
  | none => tag + 1

/-- Ohne ausdrückliche Bestimmung gilt ein Gesetz nie am Tag seiner Kundmachung selbst. -/
theorem inkrafttreten_nach_kundmachung (tag : Nat) : ersterGeltungstag tag none > tag := by
  simp [ersterGeltungstag]

/-- Kundmachung nur nach Beurkundung und Gegenzeichnung (Art 47); Berufung (Art 48); Inkrafttreten
    (Art 49): jeder Ausgang erreichbar. -/
example :
    kundmachbar .beurkundbar true true = true ∧ kundmachbar .beurkundbar true false = false ∧
    kundmachbar .beurkundbar false true = false ∧ kundmachbar .einspruchHindert true true = false ∧
    berufung { ergebnis := some (51, 49) } = .ergebnisVolksabstimmung ∧
    berufung {} = .beschlussNationalrat ∧
    ersterGeltungstag 100 none = 101 ∧ ersterGeltungstag 100 (some 150) = 150 := by
  decide

/-! ## Beispiele für den ganzen Weg -/

/-- Einfaches Gesetz: 100 Anwesende, 60 zu 40; Bundesrat ohne Einspruch: beurkundbar. -/
example : stand { anwesend := 100, ja := 60, nein := 40 } {} {} = .beurkundbar := by decide

/-- Einfaches Gesetz mit Einspruch, ohne Wiederholung: der Einspruch hindert; mit Wiederholung bei 92
    Anwesenden beurkundbar; bei 91 nicht. -/
example :
    stand { anwesend := 100, ja := 60, nein := 40 }
      { haltung := .einspruch ⟨30, true⟩ } {} = .einspruchHindert ∧
    stand { anwesend := 100, ja := 60, nein := 40 }
      { haltung := .einspruch ⟨30, true⟩, beharrung := some 92 } {} = .beurkundbar ∧
    stand { anwesend := 100, ja := 60, nein := 40 }
      { haltung := .einspruch ⟨30, true⟩, beharrung := some 91 } {} = .einspruchHindert := by
  decide

/-- Kein gültiger Beschluss: nur 60 Anwesende. -/
example : stand { anwesend := 60, ja := 40, nein := 20 } {} {} = .keinGueltigerBeschluss := by decide

/-- Verfassungsbestimmung, die Länderzuständigkeiten einschränkt: ohne Zustimmung des Bundesrates
    nicht beurkundbar, mit Zustimmung (40 Anwesende, 30 zu 10) beurkundbar; nicht bezeichnet: nicht
    gültig als Verfassungsrecht. -/
example :
    stand { anwesend := 150, ja := 110, nein := 40, verfassungsrang := true }
      { laenderzustaendigkeitEingeschraenkt := true } {} = .zustimmungBundesratFehlt ∧
    stand { anwesend := 150, ja := 110, nein := 40, verfassungsrang := true }
      { laenderzustaendigkeitEingeschraenkt := true, zustimmung := some (40, 30, 10) } {}
        = .beurkundbar ∧
    stand { anwesend := 150, ja := 110, nein := 40, verfassungsrang := true, bezeichnet := false }
      { laenderzustaendigkeitEingeschraenkt := true } {} = .verfassungNichtBezeichnet := by
  decide

/-- Gesamtänderung: vor der Volksabstimmung ausstehend, mit Ja beurkundbar, mit Nein abgelehnt. -/
example :
    stand { anwesend := 150, ja := 110, nein := 40, verfassungsrang := true } {}
      { aenderung := .gesamt } = .volksabstimmungAusstehend ∧
    stand { anwesend := 150, ja := 110, nein := 40, verfassungsrang := true } {}
      { aenderung := .gesamt, ergebnis := some (60, 40) } = .beurkundbar ∧
    stand { anwesend := 150, ja := 110, nein := 40, verfassungsrang := true } {}
      { aenderung := .gesamt, ergebnis := some (40, 60) } = .volksabstimmungAbgelehnt := by
  decide

end AustrianLawLean.BVG.Gesetzgebung
