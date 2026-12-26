import AustrianLawLean.Grundlagen.Datum

/-!
# Unentgeltliche Schulbücher (§§ 31, 31a, 31c, 31d, 31e, 31h FLAG 1967)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, Gesetzesnummer 10008220. § 31 (`NOR40124764`), § 31a (`NOR40124765`),
§ 31c (`NOR40217818`), § 31d (`NOR40217819`), § 31e (`NOR40217820`), § 31h (`NOR40019312`).

Zitate:
* **§ 31 Abs 1 (Teil):** „sind Schülern, die eine öffentliche oder mit dem Öffentlichkeitsrecht ausgestattete Pflichtschule,
  mittlere oder höhere Schule im Inland als ordentliche Schüler besuchen oder die die allgemeine Schulpflicht durch
  Teilnahme an einem Unterricht im Inland gemäß § 11 des Schulpflichtgesetzes 1985 erfüllen, die für den Unterricht
  notwendigen Schulbücher im Ausmaß eines Höchstbetrages nach Maßgabe der folgenden Bestimmungen unentgeltlich zur
  Verfügung zu stellen.“
* **§ 31 Abs 2 (Teil):** „jeweils unter der Voraussetzung, daß sie entweder in einem Unterrichtsjahr mindestens acht Monate mit
  mindestens 30 Wochenstunden oder in mehreren Unterrichtsjahren insgesamt mindestens 1200 Unterrichtsstunden, hievon in
  jedem vollen Unterrichtsjahr jedoch mindestens 500 Unterrichtsstunden in den Pflichtgegenständen umfassen.“
* **§ 31 Abs 3 (Teil):** „Privatschulen, für die a) erstmals um das Öffentlichkeitsrecht angesucht wurde oder b) im
  vorangegangenen Schuljahr das Öffentlichkeitsrecht verliehen und nicht gemäß § 16 Abs. 1 des Privatschulgesetzes entzogen
  worden ist sowie für das laufende Schuljahr um die Verleihung des Öffentlichkeitsrechtes angesucht wurde, so zu behandeln,
  als ob das Öffentlichkeitsrecht bereits verliehen wäre.“
* **§ 31a Abs 1 Z 2 (Teil):** „bis zum Ausmaß von 15 vH des Höchstbetrages pro Schüler/Schülerin und Schulform
  (Schulbuchlimit), wenn diese von der Schule als für den Unterricht erforderlich bestimmt wurden.“
* **§ 31a Abs 2 und 3:** „Ein Schulbuch, das für mehrere Schulstufen bestimmt ist, ist dem Schüler nur einmal zur Verfügung zu
  stellen.“ „Der Schüler hat keinen Anspruch auf den Ersatz eines verlorenen oder unbrauchbar gewordenen Schulbuches.“
* **§ 31d Abs 4 (Teil):** „Zu Unrecht erhaltene Schulbücher hat der Schüler zurückzugeben. Für die Rückgabe haftet der
  Erziehungsberechtigte. Insoweit eine Rückgabe nicht mehr möglich ist, ist der seinerzeitige Anschaffungswert des
  Schulbuches zu ersetzen.“
* **§ 31e (Teil):** „Von der Festsetzung eines Ersatzes kann ganz oder teilweise Abstand genommen werden, wenn der Ersatz pro
  Schule und Schuljahr 3 % des maßgeblichen Schulbuchbudgets, höchstens aber 100 Euro, nicht übersteigt.“
* **§ 31h (Teil):** „ist hiefür von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 360 € zu bestrafen. Der Versuch
  ist strafbar.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 31 Abs 1, 31a Abs 1, 31c und 31d Abs 1 und 31e in der Fassung BGBl. I Nr. 111/2010 traten mit 1. August 2009 in Kraft
(§ 31 Abs 1 erst mit dem folgenden Schuljahr), die Änderungen der Zuständigkeit (Finanzamt Österreich) durch BGBl. I
Nr. 104/2019 mit 1. Juli 2020 (§ 55 Abs 41). Die Funktionen `anspruch` und `ersatzAbsehenEroeffnet` geben vor dem 1. Juli 2020
`none`; frühere Fassungen sind nicht gelesen.

## Rechtsprechung

Abfragen: `ris.py judikatur "FamLAG 1967 §31" --gericht Vwgh` (1 Treffer), `§31a` (0), `§31d` (1), `§31e` (0).
**VwGH Ro 2016/10/0016, 9. 8. 2016** (`ECLI:AT:VWGH:2016:RO2016100016.J06`): Die Schulbücher gehen in das Eigentum der
Schüler über und gehören deshalb »gerade nicht Teil der Ausstattung einer Schule und somit auch nicht "Lehrmittel"«.

## Befunde

* **Die Umfangsgrenze trifft nur die aufgezählten weiteren Schulen (`regelschule_ohne_umfang`):** „jeweils unter der
  Voraussetzung“ steht beim zweiten Satz des Abs 2; die Schularten des ersten Satzes brauchen keinen Stundenumfang.
* **Bis 3 333 € Schulbuchbudget entscheidet der Prozentsatz, darüber die 100 € (`absehen_grenze`):** Die Grenze für das
  Absehen ist der kleinere der beiden Beträge.

## Nicht modelliert

* § 31 Abs 4 (Anerkennung nach § 12 SchPflG, bewilligte Schulartbezeichnung) nur als Schulart, Abs 5 und 6 (außerordentliche
  Schüler, die als ordentliche gelten) als Eingabe.
* § 31a Abs 1 Z 1 (welche Bücher als notwendig gelten: Eignungserklärung, Lehrplan) und Abs 4 (Höchstbeträge durch
  Verordnung): der Höchstbetrag ist Eingabe.
* § 31b (Verträge, Bestellung), § 31c (Ausgabe, Aufzeichnungen, Entscheidung), § 31d Abs 1 bis 3 (Eigentum, Wiederverwendung),
  § 31e (Haftung dem Grunde nach außer dem Absehen), § 31f, § 31g.

* @nicht-modelliert 10008220/p31/abs4: nur als Schulart `anerkanntNachAbs4`, ohne eigene Prüfung der Anerkennung.
* @nicht-modelliert 10008220/p31/abs5: Außerordentliche Schüler, die als ordentliche gelten: Teil der Eingabe `ordentlich`.
* @nicht-modelliert 10008220/p31/abs6: Berufsschüler ohne Berufsschulpflicht: Teil der Eingabe `ordentlich`.
* @nicht-modelliert 10008220/p31a/abs4: Verordnungsermächtigung; der Höchstbetrag ist Eingabe.
* @nicht-modelliert 10008220/p31d/abs1: Übergang ins Eigentum der Schüler (VwGH Ro 2016/10/0016), ohne Voraussetzung über die Ausfolgung hinaus.
* @nicht-modelliert 10008220/p31d/abs2: Freiwillige Wiederverwendung nach Richtlinien der Schule.
* @nicht-modelliert 10008220/p31d/abs3: Eigentumsverlust mit der Überlassung; Folge der freiwilligen Überlassung nach Abs 2.
* @nicht-modelliert 10008220/p31a/abs1/satz1: Einleitung.
* @nicht-modelliert 10008220/p31a/abs1/z1: Welche Bücher als notwendig gelten (Eignungserklärung, Lehrplan): Entscheidung der Behörde und der Lehrer.
* @nicht-modelliert 10008220/p31d/abs4/satz2: Haftung des Erziehungsberechtigten für die Rückgabe ohne weitere Voraussetzung.
* @nicht-modelliert 10008220/p31d/abs4/satz4-9: Zuständigkeit, Rechtsmittel, BAO und Anmerkung des RIS zur Novelle.
* @nicht-modelliert 10008220/p31h/t1/satz3: Verjährungsfrist von zwei Jahren, nicht als Fristenrechnung geführt.
* @nicht-modelliert 10008220/p31c: Ausgabe, Aufzeichnungen und Zuständigkeit; keine Voraussetzung des Anspruchs.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31, 31a, 31d, 31e, 31h FLAG 1967, VwGH Ro 2016/10/0016 | `absehen_grenze`, `eigeneWahl_hoechstens_15`

namespace AustrianLawLean.FLAG.Schulbuecher

open AustrianLawLean.Grundlagen

/-- Ab diesem Tag sind die Funktionen gerechnet. -/
def abFassung : Datum := ⟨2020, 7, 1⟩

/-- Die Schularten des § 31 Abs 2 und 4. -/
inductive Schulart where
  /-- Pflichtschule, mittlere oder höhere Schule nach Schulorganisationsgesetz oder land- und forstwirtschaftlichem
      Bundesschulgesetz, Forstfachschule, land- und forstwirtschaftliche Berufsschule (Abs 2 Satz 1). -/
  | regelschule
  /-- Sonderform der mittleren Schule, landwirtschaftliche Fachschule, Schule für Leibeserzieher und Sportlehrer, vergleichbare
      Schule mit eigenem Organisationsstatut (Abs 2 Satz 2, mit Mindestumfang). -/
  | weitereSchule
  /-- Vorbereitungslehrgang der Akademien für Sozialarbeit (Abs 2 Satz 3). -/
  | vorbereitungslehrgang
  /-- Nach § 12 SchPflG anerkannt oder mit bewilligter Schulartbezeichnung (Abs 4). -/
  | anerkanntNachAbs4
  | andere
  deriving DecidableEq, Repr

/-- Umfang der Ausbildung (nur für die weiteren Schulen von Bedeutung). -/
structure Umfang where
  /-- Monate eines Unterrichtsjahres. -/
  monate : Nat
  /-- Wochenstunden in diesem Jahr. -/
  wochenstunden : Nat
  /-- Unterrichtsstunden aller Unterrichtsjahre zusammen. -/
  stundenGesamt : Nat
  /-- Die geringste Zahl der Stunden in den Pflichtgegenständen in einem vollen Unterrichtsjahr. -/
  pflichtStundenJeJahr : Nat

/-- § 31 Abs 2: der Mindestumfang.

    @key 10008220/p31/abs2 -/
def umfangErfuellt (u : Umfang) : Bool :=
  (decide (8 ≤ u.monate) && decide (30 ≤ u.wochenstunden)) ||
  (decide (1200 ≤ u.stundenGesamt) && decide (500 ≤ u.pflichtStundenJeJahr))

/-- § 31 Abs 2 und 4: Zählt die Schule? -/
def schuleErfasst (art : Schulart) (u : Umfang) : Bool :=
  match art with
  | .regelschule | .vorbereitungslehrgang | .anerkanntNachAbs4 => true
  | .weitereSchule => umfangErfuellt u
  | .andere => false

/-- § 31 Abs 1 und 3: Hat die Schule das Öffentlichkeitsrecht oder wird sie so behandelt? `oeffentlich` ist eine öffentliche
    Schule.

    @key 10008220/p31/abs3 -/
def oeffentlichkeit (oeffentlich verliehen erstmalsAngesucht vorjahrVerliehen entzogen heuerAngesucht : Bool) : Bool :=
  oeffentlich || verliehen || erstmalsAngesucht || (vorjahrVerliehen && !entzogen && heuerAngesucht)

/-- § 31 Abs 1: Anspruch auf unentgeltliche Schulbücher. `ordentlich` schließt die nach Abs 5 und 6 gleichgestellten Schüler
    ein; `unterrichtNach11` erfüllt die Schulpflicht durch Unterricht im Inland nach § 11 SchPflG (dafür verlangt Abs 1 keine
    Schule). `none` vor dem 1. Juli 2020. `none` auch für eine Schule nach Abs 4 ohne Öffentlichkeitsrecht: Sie gilt nach Abs 4
    als Schule „im Sinne des Abs. 1“; ob Abs 1 daneben das Öffentlichkeitsrecht verlangt, ist eine offene Lesart.

    @key 10008220/p31/abs1 -/
def anspruch (stichtag : Datum) (art : Schulart) (u : Umfang) (oeffentlich inland ordentlich unterrichtNach11 : Bool) :
    Option Bool :=
  if Datum.lt stichtag abFassung then none
  else if !inland then some false
  else if unterrichtNach11 then some true
  else if !(schuleErfasst art u && ordentlich) then some false
  else if oeffentlich then some true
  else if art = .anerkanntNachAbs4 then none
  else some false

/-- § 31a Abs 1 Z 2: Unterrichtsmittel eigener Wahl bis 15 % des Höchstbetrages je Schüler, wenn die Schule sie bestimmt hat.

    @key 10008220/p31a/abs1/z2
    @key 10008220/p31a/abs1/s1 -/
def eigeneWahlZulaessig (hoechstbetragCent summeCent : Nat) (vonSchuleBestimmt : Bool) : Bool :=
  vonSchuleBestimmt && decide (100 * summeCent ≤ 15 * hoechstbetragCent)

/-- § 31a Abs 2 und 3: Wird ein Buch (nochmals) zur Verfügung gestellt? `false` bedeutet nicht, dass es niemand ersetzt: es
    besteht kein Anspruch des Schülers.

    @key 10008220/p31a/abs2
    @key 10008220/p31a/abs3 -/
def buchNochmals (fuerMehrereStufen verlorenOderUnbrauchbar : Bool) : Bool :=
  !fuerMehrereStufen && !verlorenOderUnbrauchbar

/-- Was bei zu Unrecht erhaltenen Büchern zu tun ist. -/
inductive Folge where
  | nichts
  | rueckgabe
  | anschaffungswertErsetzen
  deriving DecidableEq, Repr

/-- § 31d Abs 4: Rückgabe, sonst Ersatz des seinerzeitigen Anschaffungswerts.

    @key 10008220/p31d/abs4/satz1
    @key 10008220/p31d/abs4/satz3 -/
def unrechtFolge (zuUnrecht rueckgabeMoeglich : Bool) : Folge :=
  if !zuUnrecht then .nichts else if rueckgabeMoeglich then .rueckgabe else .anschaffungswertErsetzen

/-- § 31e: Höchstgrenze in Cent, bis zu der vom Ersatz des Schulerhalters abgesehen werden kann: 3 % des Schulbuchbudgets,
    höchstens 100 €. Die Rechnung in Cent: `ersatz ≤ 3 % budget` heißt `100 · ersatz ≤ 3 · budget`. `none` vor dem
    1. Juli 2020.

    @key 10008220/p31e -/
def ersatzAbsehenEroeffnet (stichtag : Datum) (ersatzCent budgetCent : Nat) : Option Bool :=
  if Datum.lt stichtag abFassung then none
  else some (decide (100 * ersatzCent ≤ 3 * budgetCent) && decide (ersatzCent ≤ 10000))

/-- § 31h: Höchststrafe in Cent für missbräuchliche Verwendung, Verfälschung oder Nachmachen von Schulbuchbelegen. `none`,
    wenn § 31h nicht greift (das heißt nicht „straflos“). Auch der Versuch ist strafbar (Satz 2); er zählt bei
    `belegMissbrauch` mit.

    @key 10008220/p31h/t1/satz1-2 -/
def hoechststrafeCent (belegMissbrauch vorsatzOderGrobFahrlaessig strengerBedroht : Bool) : Option Nat :=
  if belegMissbrauch && vorsatzOderGrobFahrlaessig && !strengerBedroht then some 36000 else none

/-! ## Sätze -/

/-- Eine Regelschule braucht keinen Mindestumfang. Ausgewiesen: Entfaltung der Definition. -/
theorem regelschule_ohne_umfang (u : Umfang) : schuleErfasst .regelschule u = true := rfl

/-- Bei der Ersatzfrage gilt der kleinere der beiden Beträge: Bis zum Budget von 333 333 Cent (3 333,33 €) ist die
    Grenze der Prozentsatz, ab 333 334 Cent sind es die 100 €. -/
theorem absehen_grenze (e b : Nat) (h : Datum.lt ⟨2026, 9, 1⟩ abFassung = false) :
    ersatzAbsehenEroeffnet ⟨2026, 9, 1⟩ e b = some (decide (e ≤ min (3 * b / 100) 10000)) := by
  simp only [ersatzAbsehenEroeffnet, h, Bool.false_eq_true, ite_false, Option.some.injEq]
  rw [Bool.eq_iff_iff]
  simp only [Bool.and_eq_true, decide_eq_true_eq, Nat.le_min]
  omega

/-- § 31a Abs 1 Z 2: Mehr als 15 % sind nie zulässig. -/
theorem eigeneWahl_hoechstens_15 (h s : Nat) (b : Bool) (hz : eigeneWahlZulaessig h s b = true) :
    100 * s ≤ 15 * h := by
  simp only [eigeneWahlZulaessig, Bool.and_eq_true, decide_eq_true_eq] at hz
  exact hz.2

/-! ## Beispiele -/

example : umfangErfuellt ⟨8, 30, 0, 0⟩ = true ∧ umfangErfuellt ⟨7, 40, 0, 0⟩ = false ∧ umfangErfuellt ⟨8, 29, 0, 0⟩ = false ∧
    umfangErfuellt ⟨5, 20, 1200, 500⟩ = true ∧ umfangErfuellt ⟨5, 20, 1199, 500⟩ = false ∧
    umfangErfuellt ⟨5, 20, 1200, 499⟩ = false := by decide
example : schuleErfasst .weitereSchule ⟨8, 30, 0, 0⟩ = true ∧ schuleErfasst .weitereSchule ⟨7, 30, 0, 0⟩ = false ∧
    schuleErfasst .andere ⟨12, 40, 2000, 900⟩ = false := by decide
example : oeffentlichkeit false false true false false false = true ∧ oeffentlichkeit false false false true false true = true ∧
    oeffentlichkeit false false false true true true = false ∧ oeffentlichkeit false false false true false false = false := by
  decide
example : anspruch ⟨2026, 9, 1⟩ .regelschule ⟨0, 0, 0, 0⟩ true true true false = some true ∧
    anspruch ⟨2026, 9, 1⟩ .andere ⟨0, 0, 0, 0⟩ false true false true = some true ∧
    anspruch ⟨2026, 9, 1⟩ .regelschule ⟨0, 0, 0, 0⟩ true false true true = some false ∧
    anspruch ⟨2026, 9, 1⟩ .regelschule ⟨0, 0, 0, 0⟩ false true true false = some false ∧
    anspruch ⟨2026, 9, 1⟩ .anerkanntNachAbs4 ⟨0, 0, 0, 0⟩ false true true false = none ∧
    anspruch ⟨2026, 9, 1⟩ .weitereSchule ⟨7, 30, 0, 0⟩ true true true false = some false ∧
    anspruch ⟨2020, 6, 30⟩ .regelschule ⟨0, 0, 0, 0⟩ true true true false = none := by decide
example : eigeneWahlZulaessig 10000 1500 true = true ∧ eigeneWahlZulaessig 10000 1501 true = false ∧
    eigeneWahlZulaessig 10000 100 false = false := by decide
example : buchNochmals false false = true ∧ buchNochmals true false = false ∧ buchNochmals false true = false := by decide
example : unrechtFolge true true = .rueckgabe ∧ unrechtFolge true false = .anschaffungswertErsetzen ∧
    unrechtFolge false false = .nichts := by decide
example : ersatzAbsehenEroeffnet ⟨2026, 9, 1⟩ 3000 100000 = some true ∧
    ersatzAbsehenEroeffnet ⟨2026, 9, 1⟩ 3001 100000 = some false ∧
    ersatzAbsehenEroeffnet ⟨2026, 9, 1⟩ 10000 500000 = some true ∧
    ersatzAbsehenEroeffnet ⟨2026, 9, 1⟩ 10001 500000 = some false := by decide
example : hoechststrafeCent true true false = some 36000 ∧ hoechststrafeCent true false false = none ∧
    hoechststrafeCent true true true = none := by decide

end AustrianLawLean.FLAG.Schulbuecher
