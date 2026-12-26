import AustrianLawLean.ArbVG.Betriebsrat
import AustrianLawLean.ArbVG.Betriebsratsschutz

/-!
# Mandat, Freistellung und Schutz bei Wahl und Geschäftsweiterführung (§§ 115, 117, 120 ArbVG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG), Gesetzesnummer `10008329`: § 115 (`NOR40123101`),
§ 117 (`NOR40123102`), § 120 (`NOR12097095`); dazu §§ 32, 33 AVG.

Ergänzt `ArbVG.Betriebsrat` (Freistellungszahlen) und `ArbVG.Betriebsratsschutz` (Mandatsschutz).

Zitate:
* **§ 115 Abs 2 Satz 1 ArbVG:** „Die Mitglieder des Betriebsrates sind bei Ausübung ihrer Tätigkeit an keinerlei Weisungen gebunden.“
* **§ 120 Abs 4 Z 2 ArbVG** (Auszug): „Mitglieder von Wahlvorständen und Wahlwerber vom Zeitpunkt ihrer Bestellung bzw. Bewerbung bis zum Ablauf der Frist zur Anfechtung der Wahl.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Die Suchen »ArbVG §115 Abs4« (Normsuche, Gericht Justiz, 5 Treffer) wurden nicht gelesen; dieses Modul stützt keinen Satz auf eine Entscheidung.

## Befunde

* **Weisungen (`mandat_beispiele`):** Bei Ausübung der Tätigkeit bindet keine Weisung, außerhalb schon nach Arbeitsvertrag.
* **Freistellung (`freistellung_beispiele`):** Zentralbetriebsrat und Konzernvertretung kommen erst zum Zug, wenn die Stufe darunter keine Freistellung hergibt.
* **Wahlschutz (`wahlschutz_beispiele`):** Wer auf keinem Wahlvorschlag steht, ist nur bis zum Ende der Einreichungsfrist geschützt.

**Annahmen:** Wird die Kandidatur schon vor der Bestellung des Wahlvorstands offenkundig, beginnt der Schutz mit der Bestellung. „Mehr als 400“ in § 117 Abs 3
zählt die Arbeitnehmer der Betriebe, in denen keine Freistellung möglich ist.

## Nicht modelliert

* Die Weisungsfreiheit im Einzelfall und was als Benachteiligung gilt (Wertungen als Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 115, 117, 120 ArbVG | `mandat_beispiele`, `freistellung_beispiele`, `wahlschutz_beispiele`

namespace AustrianLawLean.ArbVG.Betriebsratsmandat115

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG
open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Betriebsrat (freistellungMindestens)

/-! ## § 115 -/

/-- Wer trägt das Mandat oder die Funktion. -/
inductive Mandatstraeger where
  | betriebsratsmitglied
  | ersatzmitglied
  | wahlvorstand
  deriving DecidableEq, Repr

/-- **§ 115 Abs 1 Satz 2:** Wieviel Ersatz gebührt aus dem Betriebsratsfonds? Die als Barauslagen erwachsenen Posten; andere Posten nicht.
@key p115/abs1/satz2
@nicht-modelliert p115/abs1/satz1: Einordnung des Mandats als Ehrenamt neben den Berufspflichten ohne eigene Rechtsfolge. -/
def barauslagenErsatz (posten : List (Nat × Bool)) : Nat := ((posten.filter (fun p => p.2)).map (·.1)).sum

/-- **§ 115 Abs 2 Satz 1:** Bindet eine Weisung? Nicht bei Ausübung der Betriebsratstätigkeit; außerhalb richtet es sich nach dem Arbeitsverhältnis
(`sonstVerbindlich`).
@key p115/abs2/satz1 -/
def weisungBindend (beiAusuebung : Bool) (sonstVerbindlich : Wertung) : Wertung := if beiAusuebung then nein else sonstVerbindlich

/-- Stellen, gegenüber denen eine Verantwortung in Betracht kommt. -/
inductive Verantwortungsstelle where
  | betriebsGruppenversammlung
  | betriebsinhaber
  | gewerkschaft
  | sonstige
  deriving DecidableEq, Repr

/-- **§ 115 Abs 2 Satz 2:** Sind die Mitglieder dieser Stelle verantwortlich? Nur der Betriebs(Gruppen)versammlung.
@key p115/abs2/satz2 -/
def verantwortlichGegenueber : Verantwortungsstelle → Bool
  | .betriebsGruppenversammlung => true
  | _ => false

/-- **§ 115 Abs 3:** Ist die Maßnahme gegenüber dem Betriebsratsmitglied unzulässig? Wenn sie in der Ausübung beschränkt oder wegen der Tätigkeit
benachteiligt, auch bei Versetzung.
@key p115/abs3/satz1
@key p115/abs3/satz2 -/
def massnahmeUnzulaessig (beschraenkt wegenTaetigkeitBenachteiligt : Wertung) : Wertung := oder beschraenkt wegenTaetigkeitBenachteiligt

/-- Kenntnisse, die ein Mitglied im Amt erlangt. -/
structure Kenntnis where
  imAmtBekanntGeworden : Bool
  geschaeftsOderBetriebsgeheimnis : Wertung
  persoenlichVertraulich : Wertung
  beiPersonellerMitwirkung : Bool

/-- **§ 115 Abs 4:** Besteht Verschwiegenheitspflicht? Für Mitglieder und Ersatzmitglieder über Geschäfts- und Betriebsgeheimnisse (Satz 1), für Mitglieder
über vertrauliche persönliche Verhältnisse aus der personellen Mitwirkung (Satz 2).
@key p115/abs4/satz1
@key p115/abs4/satz2
@key p55/abs1/satz2 -/
def verschwiegenheit (wer : Mandatstraeger) (k : Kenntnis) : Wertung :=
  if !k.imAmtBekanntGeworden then nein
  else match wer with
    | .ersatzmitglied => k.geschaeftsOderBetriebsgeheimnis
    | _ => oder k.geschaeftsOderBetriebsgeheimnis (und (ofBool k.beiPersonellerMitwirkung) k.persoenlichVertraulich)

/-! ## § 117 -/

/-- **§ 117 Abs 3 Satz 1:** Ist ein Mitglied des Zentralbetriebsrats freizustellen? Die Betriebe, in denen nach Abs 1 und 2 keine Freistellung möglich ist
(höchstens 150 Arbeitnehmer), haben zusammen mehr als 400 Arbeitnehmer, und der Zentralbetriebsrat beantragt es.
@key p117/abs3/satz1
@nicht-modelliert p117/abs3/satz2: Anmerkung der Dokumentation über die Aufhebung des früheren Abs 4, keine Regel. -/
def zentralbetriebsratFreistellung (belegschaften : List Nat) (antrag : Bool) : Bool :=
  antrag && decide (400 < (belegschaften.filter (fun n => freistellungMindestens n == 0)).sum)

/-- **§ 117 Abs 5 Satz 1:** Kann die Konzernvertretung eine Freistellung beschließen? Im Konzern ohne Freistellung nach Abs 1 bis 3 mit mehr als 400
Arbeitnehmern, wenn die Konzernvertretung errichtet ist und beschließt.
@key p117/abs5/satz1 -/
def konzernFreistellung (konzern andereFreistellungMoeglich : Bool) (arbeitnehmer : Nat) (vertretungErrichtet beschlossen : Bool) : Bool :=
  konzern && !andereFreistellungMoeglich && decide (400 < arbeitnehmer) && vertretungErrichtet && beschlossen

/-- **§ 117 Abs 5 Satz 2:** Wem fehlen Beschluss und Antrag noch? Konzernleitung und Betriebsinhaber des Betriebs des Freizustellenden.
@key p117/abs5/satz2 -/
def uebermittlungOffen (anKonzernleitung anBetriebsinhaber : Bool) : Bool := !anKonzernleitung || !anBetriebsinhaber

/-- **§ 117 Abs 6:** Bleibt die Freistellung am Tag `heute` aufrecht, obwohl die Zahl nach der Verselbständigung zu niedrig ist? Bis zum Ablauf der
Tätigkeitsdauer, außer ein Mitglied wird nach Abs 5 freigestellt.
@key p117/abs6/satz1
@key p117/abs6/satz2 -/
def freistellungBleibtNachVerselbstaendigung (ablaufTaetigkeitsdauer : Datum) (nachAbs5Freigestellt : Bool) (heute : Datum) : Bool :=
  !nachAbs5Freigestellt && heute.le ablaufTaetigkeitsdauer

/-! ## § 120 -/

/-- Wer steht in Zusammenhang mit der Wahl unter Schutz. -/
structure Wahlperson where
  /-- Mitglied eines Wahlvorstands (sonst Wahlwerber). -/
  wahlvorstand : Bool
  aufWahlvorschlag : Bool
  /-- Bestellung des Wahlvorstands. -/
  bestellung : Datum
  /-- Zeitpunkt, in dem die Kandidatur offenkundig wird. -/
  absichtOffenkundig : Datum

/-- **§ 120 Abs 4 Z 2 Satz 1 und 2:** Beginn des Schutzes: beim Wahlvorstand mit der Bestellung, beim Wahlwerber, sobald nach der Bestellung des
Wahlvorstands die Absicht offenkundig wird.
@key p120/abs4/satz1
@key p120/abs4/z2/satz1
@key p120/abs4/z2/satz2
@nicht-modelliert p120/abs2: Stellung des Mitglieds als Partei im Verfahren; das Verfahren ist nicht modelliert. -/
def wahlschutzBeginn (p : Wahlperson) : Datum :=
  if p.wahlvorstand then p.bestellung
  else if p.absichtOffenkundig.lt p.bestellung then p.bestellung else p.absichtOffenkundig

/-- **§ 120 Abs 4 Z 2 Satz 1 und 3:** Letzter Tag des Schutzes: Ende der Anfechtungsfrist der Wahl; wer auf keinem Wahlvorschlag steht, nur bis zum Ende der
Einreichungsfrist.
@key p120/abs4/z2/satz3 -/
def wahlschutzEnde (p : Wahlperson) (einreichungsfristEnde anfechtungsfristEnde : Datum) : Datum :=
  if !p.wahlvorstand && !p.aufWahlvorschlag then einreichungsfristEnde else anfechtungsfristEnde

/-- **§ 120 Abs 4 Z 3:** Letzter Tag des Schutzes eines Mitglieds, das die Geschäfte nach § 61 Abs 2 weiterführt: drei Monate nach Ende dieser Tätigkeit.
@key p120/abs4/z3 -/
def schutzNachWeiterfuehrung (k : AVG.Fristen.Kalender) (endeDerGeschaeftsfuehrung : Datum) : Datum :=
  Datum.ofTag (AVG.Fristen.fristEndeMonate k endeDerGeschaeftsfuehrung 3)

/-! ## Beispiele -/

theorem mandat_beispiele :
    barauslagenErsatz [(40, true), (100, false), (5, true)] = 45 ∧ barauslagenErsatz [] = 0 ∧
    weisungBindend true ja = nein ∧ weisungBindend false ja = ja ∧ weisungBindend false offen = offen ∧
    verantwortlichGegenueber .betriebsGruppenversammlung = true ∧ verantwortlichGegenueber .betriebsinhaber = false ∧
    verantwortlichGegenueber .gewerkschaft = false ∧ verantwortlichGegenueber .sonstige = false ∧
    massnahmeUnzulaessig ja nein = ja ∧ massnahmeUnzulaessig nein ja = ja ∧ massnahmeUnzulaessig nein nein = nein ∧
    massnahmeUnzulaessig offen nein = offen := by
  decide

theorem verschwiegenheit_beispiele :
    verschwiegenheit .betriebsratsmitglied
      { imAmtBekanntGeworden := true, geschaeftsOderBetriebsgeheimnis := ja,
        persoenlichVertraulich := nein, beiPersonellerMitwirkung := false } = ja ∧
    verschwiegenheit .betriebsratsmitglied
      { imAmtBekanntGeworden := false, geschaeftsOderBetriebsgeheimnis := ja,
        persoenlichVertraulich := ja, beiPersonellerMitwirkung := true } = nein ∧
    verschwiegenheit .betriebsratsmitglied
      { imAmtBekanntGeworden := true, geschaeftsOderBetriebsgeheimnis := nein,
        persoenlichVertraulich := ja, beiPersonellerMitwirkung := true } = ja ∧
    verschwiegenheit .ersatzmitglied
      { imAmtBekanntGeworden := true, geschaeftsOderBetriebsgeheimnis := nein,
        persoenlichVertraulich := ja, beiPersonellerMitwirkung := true } = nein ∧
    verschwiegenheit .wahlvorstand
      { imAmtBekanntGeworden := true, geschaeftsOderBetriebsgeheimnis := nein,
        persoenlichVertraulich := ja, beiPersonellerMitwirkung := false } = nein := by
  decide

theorem freistellung_beispiele :
    zentralbetriebsratFreistellung [150, 150, 150] true = true ∧ zentralbetriebsratFreistellung [150, 150, 100] true = false ∧ zentralbetriebsratFreistellung [150, 150, 101] true = true ∧
    zentralbetriebsratFreistellung [150, 150, 150] false = false ∧ zentralbetriebsratFreistellung [500, 150, 150] true = false ∧
    konzernFreistellung true false 401 true true = true ∧ konzernFreistellung true false 400 true true = false ∧
    konzernFreistellung true true 401 true true = false ∧ konzernFreistellung false false 401 true true = false ∧
    konzernFreistellung true false 401 false true = false ∧ konzernFreistellung true false 401 true false = false ∧
    uebermittlungOffen true true = false ∧ uebermittlungOffen true false = true ∧ uebermittlungOffen false true = true ∧
    freistellungBleibtNachVerselbstaendigung ⟨2027, 3, 1⟩ false ⟨2027, 3, 1⟩ = true ∧
    freistellungBleibtNachVerselbstaendigung ⟨2027, 3, 1⟩ false ⟨2027, 3, 2⟩ = false ∧
    freistellungBleibtNachVerselbstaendigung ⟨2027, 3, 1⟩ true ⟨2026, 3, 2⟩ = false := by
  decide

/-- Wahlwerberin, deren Kandidatur nach der Bestellung offenkundig wird. -/
def wahlwerber : Wahlperson := { wahlvorstand := false, aufWahlvorschlag := true, bestellung := ⟨2026, 3, 2⟩, absichtOffenkundig := ⟨2026, 3, 10⟩ }

theorem wahlschutz_beispiele :
    wahlschutzBeginn wahlwerber = ⟨2026, 3, 10⟩ ∧ wahlschutzBeginn { wahlwerber with absichtOffenkundig := ⟨2026, 2, 1⟩ } = ⟨2026, 3, 2⟩ ∧
    wahlschutzBeginn { wahlwerber with wahlvorstand := true } = ⟨2026, 3, 2⟩ ∧
    wahlschutzEnde wahlwerber ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ = ⟨2026, 6, 1⟩ ∧
    wahlschutzEnde { wahlwerber with aufWahlvorschlag := false } ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ = ⟨2026, 4, 1⟩ ∧
    wahlschutzEnde { wahlwerber with wahlvorstand := true, aufWahlvorschlag := false } ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ = ⟨2026, 6, 1⟩ ∧
    schutzNachWeiterfuehrung kalender2026 ⟨2026, 3, 16⟩ = ⟨2026, 6, 16⟩ := by
  decide +kernel

end AustrianLawLean.ArbVG.Betriebsratsmandat115
