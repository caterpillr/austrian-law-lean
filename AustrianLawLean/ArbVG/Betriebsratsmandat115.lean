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

Suche »ArbVG §115 Abs4« (Normsuche, Gericht Justiz): 5 Treffer, davon zwei Rechtssätze gelesen; die übrigen nicht.

* **OGH RS0051257** (ECLI:AT:OGH0002:1978:RS0051257, 4 Ob 91/78): »Die Geheimhaltungspflicht nach § 115 Abs 4 ArbVG wird nicht verletzt, wenn ihre Einhaltung mit der Interessenvertretungsaufgabe des Betriebsrates derart kollidieren würde, daß der Nachteil für die Belegschaft schwerwiegender wäre, als der Nachteil für den von der Nichteinhaltung der Geheimhaltungspflicht Betroffenen.«
* **OGH RS0051253** (ECLI:AT:OGH0002:1978:RS0051253): »Die Geheimhaltungspflicht nach § 115 Abs 4 ArbVG besteht gegenüber jedermann.«

## Spannungen

### Verschwiegenheit endet bei überwiegendem Nachteil für die Belegschaft
**Art:** Höchstgericht

**Wortlaut:** § 115 Abs 4 ArbVG verlangt Verschwiegenheit über Geheimnisse und vertrauliche Verhältnisse ohne Vorbehalt einer Abwägung.

**Rechtsprechung:** RS0051257: »Die Geheimhaltungspflicht nach § 115 Abs 4 ArbVG wird nicht verletzt, wenn ihre Einhaltung mit der Interessenvertretungsaufgabe des Betriebsrates derart kollidieren würde, daß der Nachteil für die Belegschaft schwerwiegender wäre, als der Nachteil für den von der Nichteinhaltung der Geheimhaltungspflicht Betroffenen.«

**Modell:** `ArbVG.Betriebsratsmandat115.verschwiegenheitNach115` führt die Abwägung als Wertung; Satz
`ArbVG.Betriebsratsmandat115.arbvg_verschwiegenheit_beispiele`.

## Befunde

* **Weisungen (`arbvg_mandat_beispiele`):** Bei Ausübung der Tätigkeit bindet keine Weisung, außerhalb schon nach Arbeitsvertrag.
* **Freistellung (`arbvg_freistellung_beispiele`):** Bei getrennten Betriebsräten zählt jede Gruppe für sich. Zentralbetriebsrat und Konzernvertretung kommen erst zum Zug, wenn die Stufe darunter keine Freistellung hergibt.
* **Verschwiegenheit (`arbvg_verschwiegenheit_beispiele`):** Überwiegt der Nachteil für die Belegschaft, besteht die Pflicht nicht.
* **Wahlschutz (`arbvg_wahlschutz_beispiele`):** Wer auf keinem Wahlvorschlag steht, ist nur bis zum Ende der Einreichungsfrist geschützt.

**Annahmen:** Wird die Kandidatur schon vor der Bestellung des Wahlvorstands offenkundig, beginnt der Schutz mit der Bestellung. „Mehr als 400“ in § 117 Abs 3
zählt die Arbeitnehmer der Betriebe, in denen keine Freistellung möglich ist.

## Nicht modelliert

* Die Weisungsfreiheit im Einzelfall und was als Benachteiligung gilt (Wertungen als Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 115, 117, 120 ArbVG | `arbvg_mandat_beispiele`, `arbvg_freistellung_beispiele`, `arbvg_verschwiegenheit_beispiele`, `arbvg_wahlschutz_beispiele`

namespace AustrianLawLean.ArbVG.Betriebsratsmandat115

open AustrianLawLean.Grundlagen
open AustrianLawLean.AVG
open AustrianLawLean.AVG.Fristen (kalender2026)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.Betriebsrat (freistellungMindestens freistellungGetrennt)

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

/-- **§ 115 Abs 3:** Verbietet Abs 3 die Maßnahme gegenüber dem Betriebsratsmitglied? Wenn sie in der Ausübung beschränkt oder wegen der Tätigkeit
benachteiligt, auch bei Versetzung. `nein` heißt: nicht nach Abs 3 verboten; andere Verbote bleiben unberührt.
@key p115/abs3/satz1
@key p115/abs3/satz2 -/
def verbotenNach115 (beschraenkt wegenTaetigkeitBenachteiligt : Wertung) : Wertung := oder beschraenkt wegenTaetigkeitBenachteiligt

/-- Kenntnisse, die ein Mitglied im Amt erlangt. -/
structure Kenntnis where
  imAmtBekanntGeworden : Bool
  geschaeftsOderBetriebsgeheimnis : Wertung
  persoenlichVertraulich : Wertung
  beiPersonellerMitwirkung : Bool
  /-- Abwägung nach RS0051257: Der Nachteil für die Belegschaft durch das Schweigen wäre schwerwiegender als der Nachteil des Betroffenen durch das
  Reden. -/
  belegschaftsnachteilUeberwiegt : Wertung

/-- **§ 115 Abs 4 (mit RS0051257):** Besteht Verschwiegenheitspflicht nach Abs 4? Für Mitglieder und Ersatzmitglieder über Geschäfts- und
Betriebsgeheimnisse (Satz 1), für Mitglieder über vertrauliche persönliche Verhältnisse aus der personellen Mitwirkung (Satz 2), nicht, soweit die
Interessenabwägung für die Belegschaft ausgeht. `nein` heißt: nicht nach § 115 Abs 4; andere Verschwiegenheitspflichten bleiben unberührt.
@key p115/abs4/satz1
@key p115/abs4/satz2
@key p55/abs1/satz2 -/
def verschwiegenheitNach115 (wer : Mandatstraeger) (k : Kenntnis) : Wertung :=
  if !k.imAmtBekanntGeworden then nein
  else
    let pflicht := match wer with
      | .ersatzmitglied => k.geschaeftsOderBetriebsgeheimnis
      | _ => oder k.geschaeftsOderBetriebsgeheimnis (und (ofBool k.beiPersonellerMitwirkung) k.persoenlichVertraulich)
    und pflicht (nicht k.belegschaftsnachteilUeberwiegt)

/-! ## § 117 -/

/-- **§ 117 Abs 1:** Wie viele Mitglieder sind von der Arbeit unter Fortzahlung des Entgelts freizustellen? Die Zahl nach
`Betriebsrat.freistellungMindestens`, und nur auf Antrag des Betriebsrats.
@key p117/abs1 -/
def freistellungAufAntrag (arbeitnehmer : Nat) (antrag : Bool) : Nat := if antrag then freistellungMindestens arbeitnehmer else 0

/-- Belegschaft eines Betriebs des Unternehmens: mit gemeinsamem Betriebsrat oder getrennt nach Gruppen. -/
inductive Belegschaft117 where
  | gemeinsam (arbeitnehmer : Nat)
  | getrennt (arbeiter angestellte : Nat)
  deriving DecidableEq, Repr

/-- Arbeitnehmer dieses Betriebs, wenn in ihm nach Abs 1 und 2 keine Freistellung möglich ist; sonst 0. -/
def ohneFreistellung : Belegschaft117 → Nat
  | .gemeinsam n => if freistellungMindestens n = 0 then n else 0
  | .getrennt a b => if freistellungGetrennt a b = 0 then a + b else 0

/-- **§ 117 Abs 3 Satz 1:** Ist ein Mitglied des Zentralbetriebsrats freizustellen? Die Betriebe, in denen nach Abs 1 und 2 keine Freistellung möglich ist
(bei getrennten Betriebsräten zählen die Gruppen je für sich), haben zusammen mehr als 400 Arbeitnehmer, und der Zentralbetriebsrat beantragt es.
@key p117/abs3/satz1
@nicht-modelliert p117/abs3/satz2: Anmerkung der Dokumentation über die Aufhebung des früheren Abs 4, keine Regel. -/
def zentralbetriebsratFreistellung (belegschaften : List Belegschaft117) (antrag : Bool) : Bool :=
  antrag && decide (400 < (belegschaften.map ohneFreistellung).sum)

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

theorem arbvg_mandat_beispiele :
    barauslagenErsatz [(40, true), (100, false), (5, true)] = 45 ∧ barauslagenErsatz [] = 0 ∧
    weisungBindend true ja = nein ∧ weisungBindend false ja = ja ∧ weisungBindend false offen = offen ∧
    verantwortlichGegenueber .betriebsGruppenversammlung = true ∧ verantwortlichGegenueber .betriebsinhaber = false ∧
    verantwortlichGegenueber .gewerkschaft = false ∧ verantwortlichGegenueber .sonstige = false ∧
    verbotenNach115 ja nein = ja ∧ verbotenNach115 nein ja = ja ∧ verbotenNach115 nein nein = nein ∧
    verbotenNach115 offen nein = offen := by
  decide

theorem arbvg_verschwiegenheit_beispiele :
    verschwiegenheitNach115 .betriebsratsmitglied
      { imAmtBekanntGeworden := true, geschaeftsOderBetriebsgeheimnis := ja,
        persoenlichVertraulich := nein, beiPersonellerMitwirkung := false, belegschaftsnachteilUeberwiegt := nein } = ja ∧
    verschwiegenheitNach115 .betriebsratsmitglied
      { imAmtBekanntGeworden := false, geschaeftsOderBetriebsgeheimnis := ja,
        persoenlichVertraulich := ja, beiPersonellerMitwirkung := true, belegschaftsnachteilUeberwiegt := nein } = nein ∧
    verschwiegenheitNach115 .betriebsratsmitglied
      { imAmtBekanntGeworden := true, geschaeftsOderBetriebsgeheimnis := nein,
        persoenlichVertraulich := ja, beiPersonellerMitwirkung := true, belegschaftsnachteilUeberwiegt := nein } = ja ∧
    verschwiegenheitNach115 .ersatzmitglied
      { imAmtBekanntGeworden := true, geschaeftsOderBetriebsgeheimnis := nein,
        persoenlichVertraulich := ja, beiPersonellerMitwirkung := true, belegschaftsnachteilUeberwiegt := nein } = nein ∧
    verschwiegenheitNach115 .wahlvorstand
      { imAmtBekanntGeworden := true, geschaeftsOderBetriebsgeheimnis := nein,
        persoenlichVertraulich := ja, beiPersonellerMitwirkung := false, belegschaftsnachteilUeberwiegt := nein } = nein ∧
    verschwiegenheitNach115 .betriebsratsmitglied
      { imAmtBekanntGeworden := true, geschaeftsOderBetriebsgeheimnis := ja,
        persoenlichVertraulich := nein, beiPersonellerMitwirkung := false, belegschaftsnachteilUeberwiegt := ja } = nein ∧
    verschwiegenheitNach115 .betriebsratsmitglied
      { imAmtBekanntGeworden := true, geschaeftsOderBetriebsgeheimnis := ja,
        persoenlichVertraulich := nein, beiPersonellerMitwirkung := false, belegschaftsnachteilUeberwiegt := offen } = offen := by
  decide

theorem arbvg_freistellung_beispiele :
    freistellungAufAntrag 151 true = 1 ∧ freistellungAufAntrag 151 false = 0 ∧
    zentralbetriebsratFreistellung [.gemeinsam 150, .gemeinsam 150, .gemeinsam 150] true = true ∧
    zentralbetriebsratFreistellung [.gemeinsam 150, .gemeinsam 150, .gemeinsam 100] true = false ∧
    zentralbetriebsratFreistellung [.gemeinsam 150, .gemeinsam 150, .gemeinsam 101] true = true ∧
    zentralbetriebsratFreistellung [.gemeinsam 150, .gemeinsam 150, .gemeinsam 150] false = false ∧
    zentralbetriebsratFreistellung [.gemeinsam 500, .gemeinsam 150, .gemeinsam 150] true = false ∧
    -- getrennt 100 + 100: keine Gruppe erreicht 151, die 200 zählen mit
    zentralbetriebsratFreistellung [.getrennt 100 100, .gemeinsam 150, .gemeinsam 150] true = true ∧
    zentralbetriebsratFreistellung [.getrennt 151 100, .gemeinsam 150, .gemeinsam 150] true = false ∧
    zentralbetriebsratFreistellung [.gemeinsam 200, .gemeinsam 150, .gemeinsam 150] true = false ∧
    -- genau 400 ohne Freistellung: ein Betrieb mit Freistellung zählt nicht mit
    zentralbetriebsratFreistellung [.gemeinsam 200, .gemeinsam 150, .gemeinsam 150, .gemeinsam 100] true = false ∧
    zentralbetriebsratFreistellung [.getrennt 151 100, .gemeinsam 150, .gemeinsam 150, .gemeinsam 100] true = false ∧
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

theorem arbvg_wahlschutz_beispiele :
    wahlschutzBeginn wahlwerber = ⟨2026, 3, 10⟩ ∧ wahlschutzBeginn { wahlwerber with absichtOffenkundig := ⟨2026, 2, 1⟩ } = ⟨2026, 3, 2⟩ ∧
    wahlschutzBeginn { wahlwerber with wahlvorstand := true } = ⟨2026, 3, 2⟩ ∧
    wahlschutzEnde wahlwerber ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ = ⟨2026, 6, 1⟩ ∧
    wahlschutzEnde { wahlwerber with aufWahlvorschlag := false } ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ = ⟨2026, 4, 1⟩ ∧
    wahlschutzEnde { wahlwerber with wahlvorstand := true, aufWahlvorschlag := false } ⟨2026, 4, 1⟩ ⟨2026, 6, 1⟩ = ⟨2026, 6, 1⟩ ∧
    schutzNachWeiterfuehrung kalender2026 ⟨2026, 3, 16⟩ = ⟨2026, 6, 16⟩ := by
  decide +kernel

end AustrianLawLean.ArbVG.Betriebsratsmandat115
