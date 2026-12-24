import AustrianLawLean.AktG.Inhaberaktien

/-!
# Aktiengesellschaft: Aktiengattungen, Stimmrecht und Vorzugsaktien (§§ 11, 12, 12a AktG)

Eine **Gattung** fasst Aktien mit gleichen Rechten zusammen. Eine **Vorzugsaktie ohne Stimmrecht** bekommt ihren Gewinnanteil vorrangig; was nicht
gezahlt wird, muss später nachgezahlt werden (nachzuzahlender Vorzug). Dafür hat sie normalerweise kein Stimmrecht.

Das Modul erfasst, wie das Stimmrecht gezählt wird und wann es beschränkt werden darf (§ 12), die Grenzen für Vorzugsaktien ohne Stimmrecht und wann
das Stimmrecht wieder auflebt (§ 12a). § 11 ist eine bloße Erlaubnis. Jede Funktion bekommt den Tag, für den sie antworten soll; vor dem 1. August 2009
ist die Antwort `none`.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 11 (`NOR40109143`), § 12 (`NOR40109144`), § 12a (`NOR40109222`).

Zitate:
* **§ 11 AktG:**
  * § 11: „Einzelne Gattungen von Aktien können verschiedene Rechte haben, namentlich bei der Verteilung des Gewinns und des Gesellschaftsvermögens.“
* **§ 12 AktG:**
  * § 12 Abs 1 Satz 1: „Jede Aktie gewährt das Stimmrecht.“
  * § 12 Abs 1 Satz 2: „Das Stimmrecht wird nach dem Verhältnis der Aktiennennbeträge, bei Stückaktien nach deren Zahl ausgeübt.“
  * § 12 Abs 1 Satz 3: „Ein Aktionär kann für verschiedene Aktien unterschiedlich abstimmen.“
  * § 12 Abs 2: „Für den Fall, dass ein Aktionär mehrere Aktien besitzt, kann die Satzung das Stimmrecht durch Festsetzung eines Höchstbetrags oder von Abstufungen beschränken.“
  * § 12 Abs 3: „Mehrstimmrechtsaktien sind unzulässig.“
* **§ 12a AktG:**
  * § 12a Abs 1 Satz 1: „Für Aktien, die mit einem nachzuzahlenden Vorzug bei der Verteilung des Gewinns ausgestattet sind, kann das Stimmrecht ausgeschlossen werden (Vorzugsaktien ohne Stimmrecht).“
  * § 12a Abs 1 Satz 2: „Mit Ausnahme des Stimmrechts gewähren solche Vorzugsaktien die jedem Aktionär aus der Aktie zustehenden Rechte.“
  * § 12a Abs 2 Satz 1: „Vorzugsaktien ohne Stimmrecht dürfen nur bis zu einem Drittel des Grundkapitals ausgegeben werden.“
  * § 12a Abs 2 Satz 2: „Wird der Vorzugsbetrag bei der Verteilung des Gewinns in einem Jahr nicht oder nicht vollständig gezahlt und der Rückstand im darauffolgenden Jahr nicht neben dem vollen Vorzug dieses Jahres nachgezahlt, so haben die Vorzugsaktionäre das Stimmrecht so lange, bis die Rückstände nachgezahlt sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`: ‚AktG §11‘ drei Treffer, ‚AktG §12‘ zwei, ‚AktG §12a‘ keine Rechtssätze (zwei Entscheidungstexte); Suche
‚Vorzugsaktien‘ ein Rechtssatz (deutsche Entscheidung 1952), 44 Entscheidungstexte; VwGH zu § 12a ein Treffer (Ro 2022/02/0013), nicht gelesen.

* **OGH RS0080296** (1Ob586/94, `ECLI:AT:OGH0002:1995:RS0080296`), zu § 11: »Der zulässige Inhalt der Rechte, die einer Aktiengattung eingeräumt werden, ist im Gesetz nicht näher bestimmt und kann deshalb von der Satzung frei gestaltet werden.«
  Deshalb ist der Inhalt der Gattungsrechte nicht gerechnet.
* **OGH RS0114149** (6Ob167/00b, `ECLI:AT:OGH0002:2000:RS0114149`), zu § 12 Abs 1: »§ 114 Abs 7 AktG ermöglicht es der Satzung nicht, im Aktiengesetz nicht vorgesehene Erweiterungen oder Einschränkungen der Stimmrechtsausübung zu normieren«.
  Das Modell rechnet nur die Beschränkungen, die § 12 nennt.
* **OGH 6Ob180/25a** (Entscheidungstext, zur FlexCo): »Den Vorzugsaktionären stehen alle übrigen Aktionärsrechte zwingend zu (§ 12a AktG), so auch Minderheitsrechte.«
  Entspricht `andereRechte12a`.

## Befunde

* **Gestimmt wird nach Beträgen oder Stückzahl (`stimmgewicht_beispiele`):** Ein Aktionär darf mit verschiedenen Aktien verschieden stimmen (`gespaltene_stimmen`).
* **Höchststimmrecht nur bei mehreren Aktien (`hoechststimmrecht_grenze`):** Die Satzung darf die Stimmen begrenzen, wenn jemand mehrere Aktien hat. Mehrstimmrechtsaktien gibt es nicht (`kein_mehrstimmrecht`).
* **Höchstens ein Drittel Vorzugsaktien ohne Stimmrecht (`vorzugsdrittel12a_grenze`):** genau ein Drittel ist noch zulässig.
* **Das Stimmrecht kommt erst nach dem zweiten Jahr wieder (`stimmrecht_lebt_auf`):** Ein Jahr Ausfall allein genügt nicht. Erst wenn auch im Folgejahr der Rückstand nicht zusätzlich zum vollen Vorzug nachgezahlt wird, lebt das Stimmrecht auf.
* **Es endet erst, wenn alles nachgezahlt ist (`stimmrecht_endet_mit_nachzahlung`):** Auch ein später entstandener Rückstand zählt mit; wer nur den alten begleicht, lässt das Stimmrecht bestehen.

**Annahmen:** (1) Jahre folgen lückenlos aufeinander; `Zahlung` ist, was in diesem Jahr auf Vorzug und Rückstände gezahlt wurde. (2) Der Wortlaut „bis die Rückstände nachgezahlt sind“ ist auf alle offenen Rückstände gelesen, auch auf solche, die nach dem Aufleben entstanden sind.

## Nicht modelliert

* Abstufungen des Stimmrechts (§ 12 Abs 2), die Gattungsabstimmungen und die Ausübung des Stimmrechts in der Hauptversammlung (§§ 114 ff).
* Frühere Fassungen der §§ 11 bis 12a (vor 1. August 2009).
* @nicht-modelliert p11/t1: Bloße Erlaubnis („können verschiedene Rechte haben“); der Inhalt der Gattungsrechte ist von der Satzung frei gestaltbar (OGH RS0080296).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 11, 12, 12a AktG, OGH RS0080296, RS0114149 | `vorzugsdrittel12a_grenze`, `stimmrecht_lebt_auf`, `kein_mehrstimmrecht`

namespace AustrianLawLean.AktG.Stimmrecht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.AktG.GruenderFirma (seit fassung2009)
open AustrianLawLean.AktG.Grundzuege (Aktienart)

/-! ## Stimmrecht (§ 12) -/

/-- **§ 12 Abs 1 Satz 1 und 2:** Jede Aktie gewährt das Stimmrecht, ausgeübt nach dem Verhältnis der Nennbeträge (`nennbetrag`, Cent) oder bei
    Stückaktien nach der Zahl (`stueck`). `aktien` sind die Beträge der Aktien eines Aktionärs.
    * @key p12/abs1/satz1
    * @key p12/abs1/satz2 -/
def stimmgewicht12 (tag : Datum) (art : Aktienart) (aktien : List Nat) : Option Nat :=
  seit fassung2009 tag (match art with
    | .nennbetrag => aktien.sum
    | .stueck => aktien.length)

/-- **§ 12 Abs 1 Satz 3:** Ein Aktionär kann mit verschiedenen Aktien unterschiedlich abstimmen. Ergebnis `(ja, nein)` nach Stimmgewicht; `aktien`
    sind `(Betrag, Ja)`.
    * @key p12/abs1/satz3 -/
def abstimmung12 (tag : Datum) (art : Aktienart) (aktien : List (Nat × Bool)) : Option (Nat × Nat) :=
  seit fassung2009 tag (
    let gewicht : Nat × Bool → Nat := fun a => match art with | .nennbetrag => a.1 | .stueck => 1
    (((aktien.filter (fun a => a.2)).map gewicht).sum, ((aktien.filter (fun a => !a.2)).map gewicht).sum))

/-- **§ 12 Abs 2:** Besitzt ein Aktionär mehrere Aktien, kann die Satzung das Stimmrecht durch einen Höchstbetrag beschränken. `grenze` ist der
    Höchstbetrag der Satzung (`none`: keiner). Bei einer einzigen Aktie wirkt er nicht. Abstufungen sind nicht gerechnet.
    * @key p12/abs2 -/
def stimmenMitHoechstbetrag12 (tag : Datum) (anzahlAktien gewicht : Nat) (grenze : Option Nat) : Option Nat :=
  seit fassung2009 tag (match grenze with
    | some g => if 2 ≤ anzahlAktien then min gewicht g else gewicht
    | none => gewicht)

/-- **§ 12 Abs 3:** Mehrstimmrechtsaktien sind unzulässig: Stimmberechtigte Aktien, die je Betrag verschieden viele Stimmen geben, sind
    ausgeschlossen. `aktien` sind `(Betrag, Stimmen)` (bei Stückaktien Betrag 1); Aktien ohne Stimmen bleiben außer Betracht. Ein Betrag null: `none`.
    * @key p12/abs3 -/
def mehrstimmrecht12 (tag : Datum) (aktien : List (Nat × Nat)) : Option Ausgang :=
  if aktien.any (fun a => a.1 = 0) then none
  else
    let stimmberechtigt := aktien.filter (fun a => a.2 ≠ 0)
    seit fassung2009 tag (notwendigeBedingung (Wertung.ofBool
      (stimmberechtigt.all (fun a => stimmberechtigt.all (fun b => a.2 * b.1 == b.2 * a.1)))))

/-! ## Vorzugsaktien ohne Stimmrecht (§ 12a) -/

/-- **§ 12a Abs 1 Satz 1:** Nur für Aktien mit nachzuzahlendem Vorzug beim Gewinn kann das Stimmrecht ausgeschlossen werden.
    * @key p12a/abs1/satz1 -/
def stimmrechtAusschliessbar12a (tag : Datum) (nachzuzahlenderVorzug : Bool) : Option Ausgang :=
  seit fassung2009 tag (notwendigeBedingung (Wertung.ofBool nachzuzahlenderVorzug))

/-- **§ 12a Abs 1 Satz 2:** Abgesehen vom Stimmrecht gewähren solche Vorzugsaktien die Rechte, die jedem Aktionär aus der Aktie zustehen.
    * @key p12a/abs1/satz2 -/
def andereRechte12a (tag : Datum) (jedemAktionaerZustehendesRecht istStimmrecht : Bool) : Option Ausgang :=
  seit fassung2009 tag (folgeWenn (Wertung.ofBool (jedemAktionaerZustehendesRecht && !istStimmrecht)))

/-- **§ 12a Abs 2 Satz 1:** Vorzugsaktien ohne Stimmrecht dürfen nur bis zu einem Drittel des Grundkapitals ausgegeben werden (genau ein Drittel
    zulässig, keine Rundung). Beträge in Cent; mehr Vorzugs- als Grundkapital oder Grundkapital null: `none`.
    * @key p12a/abs2/satz1 -/
def vorzugsanteil12a (tag : Datum) (vorzugsaktienOhneStimmrecht grundkapital : Nat) : Option Ausgang :=
  if grundkapital = 0 ∨ grundkapital < vorzugsaktienOhneStimmrecht then none
  else seit fassung2009 tag (notwendigeBedingung (Wertung.ofBool (decide (3 * vorzugsaktienOhneStimmrecht ≤ grundkapital))))

/-- Stand nach einem Jahr: offene Rückstände und ob die Vorzugsaktionäre das Stimmrecht haben. -/
structure Stand12a where
  /-- Offener Rückstand (Cent). -/
  rueckstand : Nat
  /-- Stimmrecht aufgelebt? -/
  stimmrecht : Wertung
  deriving DecidableEq, Repr

/-- Ein Jahr: `vorzug` ist der volle Vorzugsbetrag des Jahres, `zahlung`, was gezahlt wurde (auf Vorzug und Rückstände). -/
def jahr12a (vor : Stand12a) (vorzug zahlung : Nat) : Stand12a :=
  let faellig := vor.rueckstand + vorzug
  let rest := faellig - min zahlung faellig
  ⟨rest,
    if vor.rueckstand = 0 then .nein
    else if faellig ≤ zahlung then .nein
    else .ja⟩

/-- Alle Jahre nacheinander; das Ergebnis enthält den Stand nach jedem Jahr. -/
def jahre12a : Stand12a → List (Nat × Nat) → List Stand12a
  | _, [] => []
  | s, (v, z) :: rest => jahr12a s v z :: jahre12a (jahr12a s v z) rest

/-- **§ 12a Abs 2 Satz 2:** Wird der Vorzug in einem Jahr nicht voll gezahlt und der Rückstand im Folgejahr nicht neben dem vollen Vorzug dieses
    Jahres nachgezahlt, haben die Vorzugsaktionäre das Stimmrecht, bis die Rückstände nachgezahlt sind. `jahre`: `(Vorzug, Zahlung)` je Jahr, am
    Anfang ohne Rückstand.
    * @key p12a/abs2/satz2 -/
def vorzugsStimmrecht12a (tag : Datum) (jahre : List (Nat × Nat)) : Option (List Stand12a) :=
  seit fassung2009 tag (jahre12a ⟨0, .nein⟩ jahre)

/-! ## Sätze -/

/-- § 12 Abs 1: Gewicht nach Beträgen oder nach Stück. -/
theorem stimmgewicht_beispiele :
    stimmgewicht12 ⟨2026, 12, 24⟩ .nennbetrag [100, 100, 500] = some 700 ∧ stimmgewicht12 ⟨2026, 12, 24⟩ .stueck [100, 100, 500] = some 3 := by
  decide

/-- § 12 Abs 1 Satz 3: Verschiedene Aktien, verschiedene Stimmen. -/
theorem gespaltene_stimmen :
    abstimmung12 ⟨2026, 12, 24⟩ .stueck [(100, true), (100, false), (100, true)] = some (2, 1) := by decide

/-- § 12 Abs 2: Die Grenze wirkt nur bei mehreren Aktien. -/
theorem hoechststimmrecht_grenze :
    stimmenMitHoechstbetrag12 ⟨2026, 12, 24⟩ 1 500 (some 100) = some 500 ∧ stimmenMitHoechstbetrag12 ⟨2026, 12, 24⟩ 2 500 (some 100) = some 100 ∧
    stimmenMitHoechstbetrag12 ⟨2026, 12, 24⟩ 2 50 (some 100) = some 50 := by decide

/-- § 12 Abs 3: Zwei Stimmen für denselben Betrag neben einer Stimme sind ausgeschlossen; Vorzugsaktien ohne Stimme zählen nicht. -/
theorem kein_mehrstimmrecht :
    mehrstimmrecht12 ⟨2026, 12, 24⟩ [(100, 1), (100, 2)] = some .ausgeschlossen ∧
    mehrstimmrecht12 ⟨2026, 12, 24⟩ [(100, 1), (500, 5), (100, 0)] = some .nichtGeregelt ∧
    mehrstimmrecht12 ⟨2026, 12, 24⟩ [(0, 1)] = none := by decide

/-- § 12a Abs 1: Ohne nachzuzahlenden Vorzug kein Ausschluss; die übrigen Rechte bleiben, das Stimmrecht regelt Satz 2 nicht. -/
theorem vorzug_ohne_stimmrecht :
    stimmrechtAusschliessbar12a ⟨2026, 12, 24⟩ false = some .ausgeschlossen ∧
    stimmrechtAusschliessbar12a ⟨2026, 12, 24⟩ true = some .nichtGeregelt ∧
    andereRechte12a ⟨2026, 12, 24⟩ true false = some .besteht ∧ andereRechte12a ⟨2026, 12, 24⟩ true true = some .nichtGeregelt := by decide

/-- § 12a Abs 2 Satz 1: 100 000 von 300 000 gehen, ein Cent mehr nicht. -/
theorem vorzugsdrittel12a_grenze :
    vorzugsanteil12a ⟨2026, 12, 24⟩ 10000000 30000000 = some .nichtGeregelt ∧
    vorzugsanteil12a ⟨2026, 12, 24⟩ 10000001 30000000 = some .ausgeschlossen ∧
    vorzugsanteil12a ⟨2026, 12, 24⟩ 1 0 = none := by decide

/-- § 12a Abs 2 Satz 2: Ein Ausfallsjahr allein gibt kein Stimmrecht; zahlt das Folgejahr nur den laufenden Vorzug, lebt es auf; wird alles
    nachgezahlt, lebt es nicht auf. -/
theorem stimmrecht_lebt_auf :
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 0), (100, 100)] = some [⟨100, .nein⟩, ⟨100, .ja⟩] ∧
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 0), (100, 200)] = some [⟨100, .nein⟩, ⟨0, .nein⟩] ∧
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 0), (100, 150)] = some [⟨100, .nein⟩, ⟨50, .ja⟩] := by decide

/-- § 12a Abs 2: Das Stimmrecht endet erst, wenn alle Rückstände nachgezahlt sind; solange etwas offen ist, bleibt es. -/
theorem stimmrecht_endet_mit_nachzahlung :
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 0), (100, 100), (100, 200)] = some [⟨100, .nein⟩, ⟨100, .ja⟩, ⟨0, .nein⟩] ∧
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 60), (100, 140)] = some [⟨40, .nein⟩, ⟨0, .nein⟩] ∧
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 60), (100, 120)] = some [⟨40, .nein⟩, ⟨20, .ja⟩] ∧
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 0), (100, 150), (100, 100)] = some [⟨100, .nein⟩, ⟨50, .ja⟩, ⟨50, .ja⟩] ∧
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 0), (100, 150), (100, 50), (100, 150)]
      = some [⟨100, .nein⟩, ⟨50, .ja⟩, ⟨100, .ja⟩, ⟨50, .ja⟩] ∧
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 0), (100, 0), (100, 300)] = some [⟨100, .nein⟩, ⟨200, .ja⟩, ⟨0, .nein⟩] ∧
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(0, 0), (100, 0), (0, 0)] = some [⟨0, .nein⟩, ⟨100, .nein⟩, ⟨100, .ja⟩] ∧
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 0), (100, 150), (100, 40)] = some [⟨100, .nein⟩, ⟨50, .ja⟩, ⟨110, .ja⟩] ∧
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 0), (100, 150), (100, 50), (100, 60)]
      = some [⟨100, .nein⟩, ⟨50, .ja⟩, ⟨100, .ja⟩, ⟨140, .ja⟩] ∧
    vorzugsStimmrecht12a ⟨2009, 7, 31⟩ [] = none := by decide

/-- § 12a Abs 2: Auch das gesamte Grundkapital als Vorzug ist eine zulässige Eingabe und überschreitet das Drittel. -/
theorem vorzugsanteil_randfaelle :
    vorzugsanteil12a ⟨2026, 12, 24⟩ 1 1 = some .ausgeschlossen ∧
    vorzugsanteil12a ⟨2026, 12, 24⟩ 0 1 = some .nichtGeregelt := by decide +kernel

end AustrianLawLean.AktG.Stimmrecht
