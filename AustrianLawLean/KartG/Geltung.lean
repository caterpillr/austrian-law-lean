import AustrianLawLean.KartG.Marktbeherrschung
import AustrianLawLean.KartG.Anmeldeschwellen
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Wann das Kartellgesetz gilt und wie man Marktanteile rechnet (§§ 3, 18, 20, 21, 23 bis 25 KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 3 (`NOR40277130`), § 18 (`NOR40277137`), § 20 (`NOR40065805`), § 21 (`NOR40065806`), § 23 (`NOR40065808`), § 24 (`NOR40277138`), § 25 (`NOR40065810`).

* **Es zählt die Wirkung in Österreich.** Eine Absprache im Ausland fällt unter das Gesetz, wenn sie sich hier auswirkt. Eine Absprache in Österreich, die nur im Ausland wirkt, fällt nicht darunter.
* **Ausgenommen** ist, was die Finanzmarktaufsicht bei Banken, Bausparkassen und Versicherungen oder das Verkehrsministerium bei Verkehrsunternehmen beaufsichtigt, dazu staatliche Monopole.
* **Ein Marktanteil** wird für eine bestimmte Ware gerechnet. Dazu zählt alles, was denselben Bedarf deckt. Verbundene Unternehmen zählen als eines, ausländische Anbieter zählen mit.

Wer ab welchem Anteil als marktbeherrschend vermutet wird, rechnet `KartG.Marktbeherrschung`.

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm zu §§ 3, 18, 20, 21, 23, 24 und 25 (Justiz, VwGH, VfGH): Treffer gibt es nur zu §§ 21, 23 und 24. Alle sind als Rechtssatz gelesen, 16 Ok 1/06 im Volltext.

* **OGH RS0124671** (zu § 23): »Entscheidend ist die (funktionelle) Austauschbarkeit der Waren bzw Leistungen aus Sicht der Marktgegenseite.«
* **OGH RS0124421:** Wo der Markt endet, ist »Tatfrage«, soweit es um überprüfbare Kriterien geht, und »Rechtsfrage«, soweit es um die Bewertung der Methode geht.
* **OGH RS0120555** (16 Ok 1/06): Die Ausnahme für Verkehrsunternehmen gilt nur, »wenn diese aufgrund gesetzlicher Bestimmungen der Aufsicht des ressortmäßig zuständigen Bundesministers unterliegen«. Bei Buslinien in einem einzigen Bundesland war das nach der Entscheidung der Landeshauptmann. Die Ausnahme galt dort nicht.
* **OGH RS0123878:** Dass die Wirkung im Inland zählt, »ist auch auf Sachverhalte anzuwenden, die dem NahversG unterliegen«, also dem Nahversorgungsgesetz.

**Materialien** (Auslegungshilfe): ErläutRV 926 BlgNR XXII. GP zu §§ 20 bis 25.

## Befunde

* **Der Ort der Absprache ist gleichgültig** (`kartg_wirkung_im_inland`).
* **Bei der Kfz-Haftpflicht ist die Prämie nicht ausgenommen** (`kartg_ausnahmen`): Absprachen über die Prämienbeträge des Unternehmenstarifs fallen unter das Gesetz, obwohl die Finanzmarktaufsicht zuständig ist.
* **Zwei Töchter eines Konzerns werden zusammengezählt** (`kartg_marktanteil`). So kann ein Unternehmen mit 18 % über die Grenze von 30 % kommen, ab der es beweisen muss, dass es nicht marktbeherrschend ist.
* **Eine Verordnung kann Umsätze auf kleinen Märkten vervielfachen** (`kartg_umsatzfaktor`), damit auch kleinere Zusammenschlüsse angemeldet werden müssen.

## Auslegung

* **§ 24 Abs 3:** Die Ausnahme gilt nur für dieses Gesetz. Ob daneben das Kartellrecht der EU (Art. 101 und 102 AEUV) gilt, sagt das Modell nicht.
* **§ 21 Z 3:** Der Anteil wird aus Umsätzen im Inland gerechnet. Das Gesetz sagt nicht, ob Umsatz oder Stückzahl zählt; beides lässt sich eingeben.

## Zeitlicher Bereich

* § 24 Abs 1 galt bis 30. Juni 2012 und erstreckte das Gesetz auf Angelegenheiten der Länder. Er ist aufgehoben und nicht gerechnet.
* §§ 3, 18 und 24 gelten in dieser Fassung seit 24. April 2026. Davor hießen nur die Ministerien anders.

## Nicht modelliert

* @nicht-modelliert p20: Die wirtschaftliche Betrachtungsweise ist eine Regel für die Auslegung. Der wahre Gehalt einer Vereinbarung ist überall Eingabe.
* @nicht-modelliert p24/t1: Abs 1 ist aufgehoben.
* @nicht-modelliert p25: Vorschriften über Preise bleiben unberührt; welche es gibt, steht in anderen Gesetzen.
* @nicht-modelliert p3/abs1/satz2: Eine Verordnung kann auf die jeweils geltende Verordnung der EU verweisen.
* @nicht-modelliert p18/abs2/satz2, p18/abs2/z1-3: Umstände, die vor einer Verordnung zu berücksichtigen sind; die Liste ist nur beispielhaft.
* Ob es Verordnungen nach §§ 3 oder 18 gibt, ist nicht abgefragt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 18, 20, 21, 23, 24, 25 KartG, OGH RS0124671, RS0124421, RS0120555, RS0123878 (Wirkung im Inland, Ausnahmen, Berechnung von Marktanteilen, Verordnungen) | `kartg_wirkung_im_inland`, `kartg_ausnahmen`, `kartg_marktanteil`, `kartg_mindestens_promille`, `kartg_verordnung_wer`, `kartg_umsatzfaktor`

namespace AustrianLawLean.KartG.Geltung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und nicht)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Anwendungsbereich (§ 24) -/

/-- Wer den Sachverhalt beaufsichtigt (§ 24 Abs 3). -/
inductive Aufsicht where
  /-- Keine der genannten Behörden, zum Beispiel nur der Landeshauptmann. -/
  | keine
  /-- Die Finanzmarktaufsicht über Kreditinstitute, Bausparkassen oder private Versicherungen. `kfzPraemie`: Es geht um Prämienbeträge des Unternehmenstarifs in der Kfz-Haftpflicht. -/
  | finanzmarkt (kfzPraemie : Bool)
  /-- Der für Verkehr zuständige Bundesminister über Verkehrsunternehmen. -/
  | verkehrsminister
  /-- Staatliches Monopol. `inAusuebung`: Das Unternehmen übt gerade die Befugnisse aus, die ihm das Gesetz überträgt. -/
  | monopol (inAusuebung : Wertung)
  deriving DecidableEq, Repr

/-- § 24 Abs 3: Ist der Sachverhalt ausgenommen?
    * @key p24/abs3 -/
def Aufsicht.ausgenommen : Aufsicht → Wertung
  | .keine => .nein
  | .finanzmarkt kfzPraemie => if kfzPraemie then .nein else .ja
  | .verkehrsminister => .ja
  | .monopol inAusuebung => inAusuebung

/-- § 24 Abs 2 und 3: Ist das Kartellgesetz anzuwenden? `auswirkung`: auf den inländischen Markt. Der Ort, an dem etwas verwirklicht wird, ist keine Eingabe, weil er nicht zählt.
    * @key p24/abs2, p24/abs3 -/
def anwendbar (auswirkung : Wertung) (a : Aufsicht) : Ausgang :=
  match und auswirkung (nicht a.ausgenommen) with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- Zwei Hersteller im Ausland sprechen Preise für Österreich ab: Das Gesetz gilt. Zwei österreichische Hersteller teilen sich nur einen fremden Markt: Es gilt nicht. -/
theorem kartg_wirkung_im_inland :
    anwendbar .ja .keine = .besteht ∧ anwendbar .nein .keine = .ausgeschlossen ∧ anwendbar .offen .keine = .offen ∧ anwendbar .nein (.monopol .offen) = .ausgeschlossen := by
  decide

/-- Beaufsichtigt die Finanzmarktaufsicht einen Sachverhalt bei einer Bank, gilt das Gesetz nicht. Sprechen Versicherer die Prämien der Kfz-Haftpflicht ab, gilt es. Ein Monopolbetrieb ist nur ausgenommen, soweit er seine Befugnisse ausübt. -/
theorem kartg_ausnahmen :
    anwendbar .ja (.finanzmarkt false) = .ausgeschlossen ∧ anwendbar .ja (.finanzmarkt true) = .besteht ∧ anwendbar .ja .verkehrsminister = .ausgeschlossen ∧
    anwendbar .ja (.monopol .ja) = .ausgeschlossen ∧ anwendbar .ja (.monopol .nein) = .besteht ∧ anwendbar .ja (.monopol .offen) = .offen := by
  decide

/-! ## Marktanteile (§§ 21, 23) -/

/-- Ein Anbieter im Inland. -/
structure Anbieter where
  /-- Nummer der Gruppe: Unternehmen, die nach § 7 verbunden sind, haben dieselbe Nummer. -/
  gruppe : Nat
  /-- Menge oder Umsatz im Inland. -/
  inland : Nat
  /-- § 23: Die Ware deckt unter den gegebenen Marktverhältnissen denselben Bedarf. -/
  selberBedarf : Bool
  /-- Das Unternehmen hat seinen Sitz im Ausland. Das ändert nichts (§ 21 Z 3). -/
  auslaendisch : Bool
  deriving DecidableEq, Repr

/-- § 23, § 21 Z 1 und 3: Alles, was auf dem Markt für diese Ware im Inland abgesetzt wird. Ausländische Anbieter zählen mit.
    * @key p21/t1, p21/z1, p21/z3
    * @key p23 -/
def gesamtmarkt (bs : List Anbieter) : Nat := ((bs.filter (·.selberBedarf)).map (·.inland)).sum

/-- § 21: Der Marktanteil einer Gruppe in Promille, abgerundet. Verbundene Unternehmen gelten als eines (Z 2). `none`: Es gibt keinen Absatz auf diesem Markt.
    * @key p21/z2 -/
def anteilPromille (bs : List Anbieter) (gruppe : Nat) : Option Nat :=
  if gesamtmarkt bs = 0 then none else some (1000 * gesamtmarkt (bs.filter (·.gruppe = gruppe)) / gesamtmarkt bs)

/-- Der Markt für Mineralwasser: Zwei Töchter desselben Konzerns (Gruppe 1) haben 18 und 13, ein ausländischer Anbieter 40, ein weiterer 29. Dazu kommt ein Limonadenhersteller, dessen Ware einen anderen Bedarf deckt. -/
def mineralwasser : List Anbieter := [⟨1, 18, true, false⟩, ⟨1, 13, true, false⟩, ⟨2, 40, true, true⟩, ⟨3, 29, true, false⟩, ⟨4, 500, false, false⟩]

/-- Die zwei Töchter haben zusammen 31 %. Damit gilt die Vermutung des § 4 Abs 2 Z 1. Jede für sich läge darunter. Ohne den ausländischen Anbieter wäre der Anteil viel höher. -/
theorem kartg_marktanteil :
    gesamtmarkt mineralwasser = 100 ∧ anteilPromille mineralwasser 1 = some 310 ∧ anteilPromille mineralwasser 2 = some 400 ∧ anteilPromille mineralwasser 4 = some 0 ∧ anteilPromille [] 1 = none ∧
    (anteilPromille mineralwasser 1).map (fun a => Marktbeherrschung.vermutung ⟨a, 10, false, 0⟩) = some [.z1] ∧
    (anteilPromille [⟨1, 18, true, false⟩, ⟨5, 13, true, false⟩, ⟨2, 40, true, true⟩, ⟨3, 29, true, false⟩] 1).map (fun a => Marktbeherrschung.vermutung ⟨a, 10, false, 0⟩) = some [] ∧
    anteilPromille (mineralwasser.filter fun b => !b.auslaendisch) 1 = some 516 := by
  decide

/-- Das Abrunden schadet bei Grenzen mit „mindestens“ nicht: Der gerundete Anteil erreicht `p` Promille genau dann, wenn es der genaue Anteil tut. Bei „mehr als 5 %“ kann es abweichen, etwa bei 5,05 %. -/
theorem kartg_mindestens_promille (bs : List Anbieter) (g p : Nat) (h : gesamtmarkt bs ≠ 0) :
    ∃ a, anteilPromille bs g = some a ∧ (p ≤ a ↔ p * gesamtmarkt bs ≤ 1000 * gesamtmarkt (bs.filter (·.gruppe = g))) := by
  refine ⟨_, ite_eq_right h, ?_⟩
  exact Nat.le_div_iff_mul_le (Nat.pos_of_ne_zero h)

/-! ## Verordnungen (§§ 3, 18) -/

/-- Welche Verordnung erlassen werden soll. -/
inductive Verordnung where
  /-- § 3: Gruppen von Kartellen sind vom Verbot ausgenommen. `finanzbranche`: mit besonderen Bestimmungen für Kreditinstitute, Vertragsversicherung oder Pensionskassen. -/
  | freistellung (finanzbranche : Bool)
  /-- § 18: Umsätze auf einem bestimmten Markt werden vervielfacht. -/
  | umsatzfaktor
  deriving DecidableEq, Repr

/-- Wer mitwirken muss. -/
inductive Stelle where
  /-- Das Justizministerium erlässt die Verordnung. -/
  | justiz
  /-- Das Wirtschaftsministerium muss einverstanden sein. -/
  | wirtschaft
  /-- Das Finanzministerium muss einverstanden sein. -/
  | finanzen
  /-- Die Wettbewerbskommission ist vorher anzuhören. -/
  | wettbewerbskommission
  deriving DecidableEq, Repr

/-- § 3 Abs 1 und 2, § 18 Abs 1: Wer an der Verordnung mitwirken muss.
    * @key p3/abs1/satz1, p3/abs2
    * @key p18/abs1 -/
def Verordnung.mitwirkung : Verordnung → List Stelle
  | .freistellung finanzbranche => [.justiz, .wirtschaft] ++ if finanzbranche then [.finanzen] else []
  | .umsatzfaktor => [.wettbewerbskommission, .justiz, .wirtschaft]

/-- Bei Ausnahmen für Banken muss auch das Finanzministerium einverstanden sein. Die Wettbewerbskommission ist nur beim Faktor für Umsätze zu hören. -/
theorem kartg_verordnung_wer :
    (Verordnung.freistellung false).mitwirkung = [.justiz, .wirtschaft] ∧ (Verordnung.freistellung true).mitwirkung = [.justiz, .wirtschaft, .finanzen] ∧ Verordnung.umsatzfaktor.mitwirkung = [.wettbewerbskommission, .justiz, .wirtschaft] := by
  decide

/-- § 18 Abs 2 Satz 1: Kann eine Verordnung über den Faktor erlassen werden? `gefahr`: Auch Zusammenschlüsse kleinerer Unternehmen können den Wettbewerb auf dem Markt schwer beeinträchtigen. `andereMassnahmen`: Andere Maßnahmen der Wettbewerbs- oder Handelspolitik können das verhindern.
    * @key p18/abs2/satz1 -/
def faktorMoeglich (gefahr andereMassnahmen : Wertung) : Ausgang := folgeWenn (und gefahr (nicht andereMassnahmen))

/-- § 18 Abs 1: Der Umsatz, der für die Schwellen des § 9 Abs 1 und 2 zählt. Nur der Umsatz auf dem bestimmten Markt wird vervielfacht.
    * @key p18/abs1 -/
def umsatzMitFaktor (faktor aufMarktCent sonstCent : Nat) : Nat := faktor * aufMarktCent + sonstCent

/-- Zwei Unternehmen setzen im Inland je 4 Millionen Euro um, 3 davon auf einem kleinen Markt. Ohne Verordnung erreichen sie die Schwelle von 30 Millionen im Inland nicht, mit einem Faktor von 10 schon: Dann zählen je 31 Millionen. -/
theorem kartg_umsatzfaktor :
    let je (f : Nat) : Anmeldeschwellen.Beteiligter := ⟨Anmeldeschwellen.millionen 200, umsatzMitFaktor f (Anmeldeschwellen.millionen 3) (Anmeldeschwellen.millionen 1), .keine⟩
    Anmeldeschwellen.abs1Schwellen .keiner [je 1, je 1] = false ∧ Anmeldeschwellen.abs1Schwellen .keiner [je 10, je 10] = true ∧
    umsatzMitFaktor 10 300000000 100000000 = 3100000000 ∧ faktorMoeglich .ja .nein = .besteht ∧ faktorMoeglich .ja .ja = .nichtGeregelt ∧ faktorMoeglich .nein .nein = .nichtGeregelt ∧ faktorMoeglich .ja .offen = .offen := by
  decide

end AustrianLawLean.KartG.Geltung
