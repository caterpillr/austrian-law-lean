/-!
# Grundrechts-Eingriffsprüfung (Art 8, 10, 11 EMRK)

Fassung: RIS, 4. Dezember 2026, CC BY 4.0. Die Europäische Menschenrechtskonvention steht im RIS als
Bundesrecht (Gesetzesnummer 10000308; Art 8 `NOR12016939`, Art 10 `NOR12016941`, Art 11
`NOR12016942`) und hat in Österreich Verfassungsrang.

* **Art 8 Abs 1 EMRK:** „Jedermann hat Anspruch auf Achtung seines Privat- und Familienlebens, seiner
  Wohnung und seines Briefverkehrs.“
* **Art 8 Abs 2 EMRK:** „Der Eingriff einer öffentlichen Behörde in die Ausübung dieses Rechts ist nur
  statthaft, insoweit dieser Eingriff gesetzlich vorgesehen ist und eine Maßnahme darstellt, die in
  einer demokratischen Gesellschaft für die nationale Sicherheit, die öffentliche Ruhe und Ordnung,
  das wirtschaftliche Wohl des Landes, die Verteidigung der Ordnung und zur Verhinderung von
  strafbaren Handlungen, zum Schutz der Gesundheit und der Moral oder zum Schutz der Rechte und
  Freiheiten anderer notwendig ist.“
* **Art 10 Abs 1 EMRK:** „Jedermann hat Anspruch auf freie Meinungsäußerung.“
* **Art 10 Abs 2 EMRK:** „Da die Ausübung dieser Freiheiten Pflichten und Verantwortung mit sich
  bringt, kann sie bestimmten, vom Gesetz vorgesehenen Formvorschriften, Bedingungen,
  Einschränkungen oder Strafdrohungen unterworfen werden, wie sie in einer demokratischen Gesellschaft
  im Interesse der nationalen Sicherheit, der territorialen Unversehrtheit oder der öffentlichen
  Sicherheit, der Aufrechterhaltung der Ordnung und der Verbrechensverhütung, des Schutzes der
  Gesundheit und der Moral, des Schutzes des guten Rufes oder der Rechte anderer unentbehrlich sind,
  um die Verbreitung von vertraulichen Nachrichten zu verhindern oder das Ansehen und die
  Unparteilichkeit der Rechtsprechung zu gewährleisten.“
* **Art 11 Abs 1 EMRK:** „Alle Menschen haben das Recht, sich friedlich zu versammeln und sich frei mit
  anderen zusammenzuschließen, einschließlich des Rechts, zum Schutze ihrer Interessen Gewerkschaften
  zu bilden und diesen beizutreten.“
* **Art 11 Abs 2 Satz 1 EMRK:** „Die Ausübung dieser Rechte darf keinen anderen Einschränkungen
  unterworfen werden als den vom Gesetz vorgesehenen, die in einer demokratischen Gesellschaft im
  Interesse der nationalen und öffentlichen Sicherheit, der Aufrechterhaltung der Ordnung und der
  Verbrechensverhütung, des Schutzes der Gesundheit und der Moral oder des Schutzes der Rechte und
  Freiheiten anderer notwendig sind.“

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "EMRK Art11" --gericht Vfgh`):

* **VfGH E1446/2025 ua** (ECLI:AT:VFGH:2025:E1446.2025, 27. 11. 2025): „Die Untersagung einer
  Versammlung ist nur zulässig, wenn sie zur Erreichung der in Art11 Abs2 EMRK genannten Ziele
  zwingend notwendig ist. Sie kann stets nur ultima ratio sein.“ Dort auch: „In der Abwägung zwischen
  dem Interesse des Veranstalters an der Abhaltung der Versammlung und dem öffentlichen Interesse an
  der Aufrechterhaltung der öffentlichen Sicherheit kommt letzterem in diesem Fall der Vorrang zu.“
  Das ist die Abwägung im Einzelfall; sie bleibt im Modell ein Parameter.
* **VfGH E1396/2026** (ECLI:AT:VFGH:2026:E1396.2026): „Nach dem Wortlaut der – auf das Nö
  Veranstaltungsgesetz gestützten – Anmeldung war auch offenkundig keine Versammlung iSd Art11 EMRK
  geplant.“ Der Schutzbereich ist also eine eigene Vorfrage (im Modell `schutzbereich`).
* **VfGH E3165/2025** (ECLI:AT:VFGH:2026:E3165.2025): „Ein Eingriff in die verfassungsgesetzlich
  gewährleistete Versammlungsfreiheit liegt nicht nur dann vor, wenn die Versammlungsbehörde eine
  Versammlung förmlich untersagt, sondern auch dann, wenn sie die Teilnahme an einer gesetzmäßig
  veranstalteten Versammlung intentional verunmöglicht“. Der Eingriff ist im Modell ein Parameter.
* **VfGH E1498/2026** (ECLI:AT:VFGH:2026:E1498.2026, 22. 9. 2026, Ablehnung der Behandlung einer Beschwerde zur
  Kollektivvertragsfähigkeit nach § 4 Abs 2 Z 2 ArbVG): „Nach der Rsp des EGMR kommt den Mitgliedstaaten bei Eingriffen
  in die – von Art11 EMRK mitumfasste – Koalitionsfreiheit angesichts dessen, dass in diesem Bereich ‚heikle soziale und
  politische Fragestellungen berührt werden und ein angemessener Ausgleich zwischen den Interessen von Arbeitnehmern und
  Arbeitgebern gefunden werden muss‘, grundsätzlich ein weiter Beurteilungsspielraum zu.“ Das betrifft die Koalitionsfreiheit
  (Art 11 Abs 1, Gewerkschaften), nicht die Versammlungsfreiheit; das Modell prüft Art 11 nur im Schema (Schutzbereich,
  Eingriff, gesetzliche Grundlage, Ziel, Verhältnismäßigkeit). Den Beurteilungsspielraum der Staaten rechnet es nicht
  (siehe „Nicht modelliert“); die Verhältnismäßigkeit bleibt Parameter. Der Beschluss lehnt die Behandlung ab und
  entscheidet die Sache nicht; der Rechtssatz gibt nur die Begründung wieder.

Was eine „Versammlung“ im Sinn des VersG ist und ob eine einzelne Person sie bildet, steht in
`VersG/Begriff.lean`; der Schutzbereich des Art 11 EMRK (ein „weiter“ Versammlungsbegriff) ist damit nicht
gleichgesetzt. Anwendungen dieses Schemas: `Faelle/Versammlung.lean` (Fall 7.2, Untersagung) und
`Faelle/Einzelkundgebung.lean` (Fall 7.13, Bestrafung nach § 99 StVO, Art 10 EMRK).

Die Prüfungsstufen selbst (Schutzbereich, Eingriff, gesetzliche Grundlage, legitimes Ziel,
Verhältnismäßigkeit) sind das übliche Schema der Lehre und der Rechtsprechung; sie folgen für Art 8
bis 11 EMRK aus dem Aufbau von Abs 1 und Abs 2. Ein einzelner Rechtssatz, der das Schema als Ganzes
formuliert, wurde nicht herangezogen (**Lehre**).

## Befunde

* **Fünf Stufen, ein Ergebnis (`gerechtfertigt_iff`):** Ein Eingriff ist nur gerechtfertigt, wenn
  Schutzbereich, Eingriff, gesetzliche Grundlage, ein zulässiges Ziel nach Abs 2 und
  Verhältnismäßigkeit zusammentreffen.
* **Ohne Gesetz nie gerechtfertigt (`ohne_grundlage_nie_gerechtfertigt`):** Fehlt die gesetzliche
  Grundlage, kann auch die beste Abwägung den Eingriff nicht retten.
* **Die Abwägung entscheidet erst am Ende (`entscheidet_verhaeltnismaessig`):** Sind die
  vier anderen Stufen erfüllt, ist das Ergebnis genau dann „gerechtfertigt“, wenn die
  Verhältnismäßigkeit bejaht wird. Das Modell gibt sie nicht vor.
* **Die Zielkataloge sind verschieden (`art8_kennt_keine_territoriale_unversehrtheit`,
  `art11_kennt_keinen_guten_ruf`):** Art 10 Abs 2 kennt den guten Ruf und die territoriale
  Unversehrtheit, Art 8 Abs 2 und Art 11 Abs 2 nicht. Ein im Katalog fehlendes Ziel macht den Eingriff
  nicht rechtfertigungsfähig, auch wenn Gesetz und Verhältnismäßigkeit vorliegen.
* **„Nicht betroffen“ ist kein „erlaubt“:** Das Ergebnis `nichtBetroffen` sagt nur, dass dieses
  Grundrecht nicht einschlägig ist; `ist_nie_verletzung_und_gerechtfertigt` hält fest, dass kein
  Ergebnis beides zugleich ist.

## Nicht modelliert

* Die Abwägung selbst (Parameter `verhaeltnismaessig`), die Prüfung, ob das Gesetz bestimmt und
  zugänglich genug ist („gesetzlich vorgesehen“ im Sinn der Rechtsprechung des EGMR), der
  Beurteilungsspielraum der Staaten, positive Schutzpflichten, Drittwirkung.
* Art 8 Abs 1: was zum Privat- und Familienleben, zur Wohnung und zum Briefverkehr zählt; Art 10
  Abs 1 Satz 3 (Genehmigungsverfahren für Rundfunk); Art 11 Abs 2 Satz 2 (Einschränkungen für
  Mitglieder der Streitkräfte, der Polizei oder der Staatsverwaltung); Art 17 und Art 18 EMRK.
* Art 10 Abs 2 verbindet die Ziele „im Interesse“ mit „unentbehrlich“, Art 8 Abs 2 und Art 11 Abs 2
  mit „notwendig“. Das Modell fasst beides in der Verhältnismäßigkeit zusammen.
* Die Ziele „Verhinderung von strafbaren Handlungen“ (Art 8) und „Verbrechensverhütung“ (Art 10, 11)
  sind ein gemeinsamer Konstruktor `verbrechensverhuetung`; „Rechte und Freiheiten anderer“ und
  „Rechte anderer“ ebenso (`rechteAnderer`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Eingriff

/-- Die Ziele, die Art 8 Abs 2, Art 10 Abs 2 und Art 11 Abs 2 EMRK nennen (Vereinigung der Kataloge).
    Welche davon bei welchem Artikel zulässig sind, steht in `art8`, `art10`, `art11`. -/
inductive Ziel where
  | nationaleSicherheit
  | oeffentlicheSicherheit
  | territorialeUnversehrtheit
  | oeffentlicheRuheUndOrdnung
  | aufrechterhaltungDerOrdnung
  | verteidigungDerOrdnung
  | wirtschaftlichesWohl
  | verbrechensverhuetung
  | gesundheit
  | moral
  | rechteAnderer
  | gutenRufSchuetzen
  | vertraulicheNachrichten
  | ansehenDerRechtsprechung
  deriving DecidableEq, Repr

/-- Ein Grundrecht mit Gesetzesvorbehalt: die Ziele, die der zweite Absatz zulässt. -/
structure Schema (Z : Type) where
  /-- Die Ziele des jeweiligen Abs 2. -/
  ziele : List Z

/-- Art 8 Abs 2 EMRK: nationale Sicherheit, öffentliche Ruhe und Ordnung, wirtschaftliches Wohl des
    Landes, Verteidigung der Ordnung, Verhinderung von strafbaren Handlungen, Gesundheit, Moral,
    Rechte und Freiheiten anderer. -/
def art8 : Schema Ziel :=
  ⟨[.nationaleSicherheit, .oeffentlicheRuheUndOrdnung, .wirtschaftlichesWohl, .verteidigungDerOrdnung,
    .verbrechensverhuetung, .gesundheit, .moral, .rechteAnderer]⟩

/-- Art 10 Abs 2 EMRK: nationale Sicherheit, territoriale Unversehrtheit, öffentliche Sicherheit,
    Aufrechterhaltung der Ordnung, Verbrechensverhütung, Gesundheit, Moral, guter Ruf, Rechte anderer,
    Verbreitung vertraulicher Nachrichten, Ansehen und Unparteilichkeit der Rechtsprechung. -/
def art10 : Schema Ziel :=
  ⟨[.nationaleSicherheit, .territorialeUnversehrtheit, .oeffentlicheSicherheit,
    .aufrechterhaltungDerOrdnung, .verbrechensverhuetung, .gesundheit, .moral, .gutenRufSchuetzen,
    .rechteAnderer, .vertraulicheNachrichten, .ansehenDerRechtsprechung]⟩

/-- Art 11 Abs 2 Satz 1 EMRK: nationale und öffentliche Sicherheit, Aufrechterhaltung der Ordnung,
    Verbrechensverhütung, Gesundheit, Moral, Rechte und Freiheiten anderer. -/
def art11 : Schema Ziel :=
  ⟨[.nationaleSicherheit, .oeffentlicheSicherheit, .aufrechterhaltungDerOrdnung,
    .verbrechensverhuetung, .gesundheit, .moral, .rechteAnderer]⟩

/-- Der Sachverhalt einer Eingriffsprüfung; jede Stufe ist ein Parameter, den der Aufrufer aus dem
    Fall beantwortet. -/
structure Sachverhalt (Z : Type) where
  /-- Stufe 1: Ist der Schutzbereich des Grundrechts eröffnet (Abs 1)? -/
  schutzbereich : Bool
  /-- Stufe 2: Liegt ein Eingriff in die Ausübung vor? -/
  eingriff : Bool
  /-- Stufe 3: Ist der Eingriff „gesetzlich vorgesehen“ (Abs 2)? -/
  gesetzlicheGrundlage : Bool
  /-- Stufe 4: Das Ziel, auf das der Eingriff gestützt wird (`none`: keines genannt). -/
  ziel : Option Z
  /-- Stufe 5: Die Abwägung (notwendig in einer demokratischen Gesellschaft): Parameter. -/
  verhaeltnismaessig : Bool

/-- Woran ein Eingriff scheitert. -/
inductive Mangel where
  | keineGesetzlicheGrundlage
  | keinLegitimesZiel
  | unverhaeltnismaessig
  deriving DecidableEq, Repr

/-- Ergebnis der Prüfung. `nichtBetroffen` und `keinEingriff` heißen nur: dieses Grundrecht ist nicht
    verletzt, weil es nicht berührt wird. Das ist keine Aussage, dass die Maßnahme sonst erlaubt wäre. -/
inductive Ergebnis where
  | nichtBetroffen
  | keinEingriff
  | verletzt (grund : Mangel)
  | gerechtfertigt
  deriving DecidableEq, Repr

/-- Das Schema: Schutzbereich, Eingriff, gesetzliche Grundlage, legitimes Ziel, Verhältnismäßigkeit
    (Art 8 bis 11 EMRK, jeweils Abs 1 und Abs 2). Die Stufen werden in dieser Reihenfolge geprüft;
    das erste Scheitern bestimmt das Ergebnis. -/
def pruefe {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) : Ergebnis :=
  if s.schutzbereich = false then .nichtBetroffen
  else if s.eingriff = false then .keinEingriff
  else if s.gesetzlicheGrundlage = false then .verletzt .keineGesetzlicheGrundlage
  else match s.ziel with
    | none => .verletzt .keinLegitimesZiel
    | some z =>
      if z ∈ g.ziele then
        (if s.verhaeltnismaessig then .gerechtfertigt else .verletzt .unverhaeltnismaessig)
      else .verletzt .keinLegitimesZiel

/-- Gerechtfertigt genau dann, wenn alle fünf Stufen bestanden sind. -/
theorem gerechtfertigt_iff {Z : Type} [DecidableEq Z] (g : Schema Z) (s : Sachverhalt Z) :
    pruefe g s = .gerechtfertigt ↔
      (s.schutzbereich = true ∧ s.eingriff = true ∧ s.gesetzlicheGrundlage = true ∧
        (∃ z, s.ziel = some z ∧ z ∈ g.ziele) ∧ s.verhaeltnismaessig = true) := by
  obtain ⟨a, b, c, d, e⟩ := s
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp [pruefe] <;>
    (split <;> simp_all)

/-- Ohne gesetzliche Grundlage ist ein Eingriff nie gerechtfertigt (Gesetzesvorbehalt). -/
theorem ohne_grundlage_nie_gerechtfertigt {Z : Type} [DecidableEq Z] (g : Schema Z)
    (s : Sachverhalt Z) (h : s.gesetzlicheGrundlage = false) : pruefe g s ≠ .gerechtfertigt := by
  intro hg
  have := (gerechtfertigt_iff g s).1 hg
  simp_all

/-- Sind Schutzbereich, Eingriff, Grundlage und ein zulässiges Ziel gegeben, entscheidet allein die
    Verhältnismäßigkeit: gerechtfertigt genau dann, wenn sie bejaht wird. -/
theorem entscheidet_verhaeltnismaessig {Z : Type} [DecidableEq Z] (g : Schema Z)
    (s : Sachverhalt Z) (z : Z) (h1 : s.schutzbereich = true) (h2 : s.eingriff = true)
    (h3 : s.gesetzlicheGrundlage = true) (h4 : s.ziel = some z) (h5 : z ∈ g.ziele) :
    pruefe g s = .gerechtfertigt ↔ s.verhaeltnismaessig = true := by
  rw [gerechtfertigt_iff]
  constructor
  · intro h; exact h.2.2.2.2
  · intro h; exact ⟨h1, h2, h3, ⟨z, h4, h5⟩, h⟩

/-- Kein Ergebnis ist zugleich Verletzung und gerechtfertigt: die Konstruktoren sind verschieden. -/
theorem ist_nie_verletzung_und_gerechtfertigt (m : Mangel) :
    Ergebnis.verletzt m ≠ Ergebnis.gerechtfertigt := by
  intro h; cases h

/-- Beispielsachverhalt: alle Stufen bestanden. -/
def vollstaendig (z : Ziel) : Sachverhalt Ziel :=
  { schutzbereich := true, eingriff := true, gesetzlicheGrundlage := true, ziel := some z,
    verhaeltnismaessig := true }

/-- Art 8: Eingriff zum Schutz der Gesundheit, mit Gesetz, verhältnismäßig: gerechtfertigt. -/
example : pruefe art8 (vollstaendig .gesundheit) = .gerechtfertigt := by decide

/-- Art 8: dasselbe, aber unverhältnismäßig: verletzt (die Abwägung ist der Parameter). -/
example : pruefe art8 { vollstaendig .gesundheit with verhaeltnismaessig := false }
    = .verletzt .unverhaeltnismaessig := by decide

/-- Art 8: ohne Gesetz verletzt. -/
example : pruefe art8 { vollstaendig .gesundheit with gesetzlicheGrundlage := false }
    = .verletzt .keineGesetzlicheGrundlage := by decide

/-- Art 8: Schutzbereich nicht eröffnet. -/
example : pruefe art8 { vollstaendig .gesundheit with schutzbereich := false } = .nichtBetroffen := by
  decide

/-- Art 8: kein Eingriff. -/
example : pruefe art8 { vollstaendig .gesundheit with eingriff := false } = .keinEingriff := by
  decide

/-- Art 8: kein Ziel genannt: verletzt. -/
example : pruefe art8 { vollstaendig .gesundheit with ziel := none }
    = .verletzt .keinLegitimesZiel := by decide

/-- Art 10 kennt den Schutz des guten Rufes. -/
example : pruefe art10 (vollstaendig .gutenRufSchuetzen) = .gerechtfertigt := by decide

/-- Art 8 kennt die territoriale Unversehrtheit nicht. -/
theorem art8_kennt_keine_territoriale_unversehrtheit :
    pruefe art8 (vollstaendig .territorialeUnversehrtheit) = .verletzt .keinLegitimesZiel := by
  decide

/-- Art 11 kennt den Schutz des guten Rufes nicht, Art 10 schon. -/
theorem art11_kennt_keinen_guten_ruf :
    pruefe art11 (vollstaendig .gutenRufSchuetzen) = .verletzt .keinLegitimesZiel ∧
    pruefe art10 (vollstaendig .gutenRufSchuetzen) = .gerechtfertigt := by
  decide

/-- Art 11: Untersagung zur Wahrung der öffentlichen Sicherheit, gesetzlich vorgesehen,
    verhältnismäßig: gerechtfertigt; sonst nicht. -/
example : pruefe art11 (vollstaendig .oeffentlicheSicherheit) = .gerechtfertigt ∧
    pruefe art11 { vollstaendig .oeffentlicheSicherheit with verhaeltnismaessig := false }
      = .verletzt .unverhaeltnismaessig := by decide

end AustrianLawLean.EMRK.Eingriff
