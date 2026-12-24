import AustrianLawLean.KlGG.Begriff
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kleingartengesetz: Übergangsrecht für bei Inkrafttreten bestehende Pachtverträge (§ 20 Abs 1 und 2)

Quelle: RIS, Kleingartengesetz (KlGG), BGBl. Nr. 6/1959, Gesetzesnummer 10011324, CC BY 4.0.
Keine Rechtsauskunft. Siehe README.

**§ 20 Abs 1 und 2 KlGG** (NOR12146565): Abs 1: „Bei Inkrafttreten dieses Bundesgesetzes bereits bestehende Pachtverträge werden
durch die §§ 2 und 3 nicht berührt.“ Abs 2: „Unbeschadet des Abs. 1 findet dieses Bundesgesetz auf bestehende Pachtverträge
über Kleingärten auch dann Anwendung, wenn ihr Ausmaß von den Bestimmungen des § 1 Abs. 1 oder Abs. 2 abweicht.“

## Geltungsbeginn

Das Gesetz ist am 10. Jänner 1959 in Kraft getreten (§§ 1 und 2 in der heutigen Fassung seit diesem Tag).

## Rechtsprechung

Abfrage im RIS (Justiz, Norm ‚KlGG §20‘, 1 Treffer, 24. 12. 2026), Wortlaut gelesen:

* **RS0063672** (1 Ob 224/61 u. a.): »Durch § 1 der V über den Kündigungsschutz von Kleingärten wurden auch Pachtverträge, die
  zwar auf bestimmte Zeit geschlossen wurden, aber nicht durch bloßen Zeitablauf enden (Bestandverträge mit bedingtem
  Endtermin), sondern vor Ablauf der Zeit aufgekündigt werden müssen, in Verträge auf unbestimmte Dauer umgeändert.« Bei
  solchen Altverträgen ist die vereinbarte Dauer also nicht mehr maßgeblich; das Modell führt dafür eine Eingabe.

## Befunde

0. Vor 1959 geschlossene Verträge mit bedingtem Endtermin waren schon durch die Kündigungsschutzverordnung auf unbestimmte
   Zeit umgeändert (RS0063672); nur für die anderen bleibt die vereinbarte Dauer (`altvertrag_dauer`).
1. Die Größengrenzen des § 1 gelten für Altverträge nicht: Ein bei Inkrafttreten bestehender Vertrag über 80 m² fällt unter
   das Gesetz, ein später geschlossener nicht (`altvertrag_groesse`).
2. Die Zehnjahresfiktion des § 2 trifft Altverträge nicht: Ein vor 1959 auf fünf Jahre geschlossener, mit Zeitablauf
   endender Vertrag bleibt ein Vertrag auf fünf Jahre (`altvertrag_dauer`).

## Nicht modelliert

* Ob ein Vertrag, der genau am 10. Jänner 1959 geschlossen oder beendet wurde, „bei Inkrafttreten“ bestand: `offen`.
* Spätere Verlängerungen oder Änderungen eines Altvertrags.
* § 20 Abs 1 auch für § 3: Modelliert ist der Satz nur für § 2; die Funktionen zu § 3 in `KlGG/Begriff.lean` unterscheiden
  Altverträge nicht.
* Die Übergangsbestimmungen der Novellen (Art II BGBl. Nr. 158/1990 für anhängige Verfahren, Art IX BGBl. I Nr. 147/1999).
-/

-- Modultabelle: § 20 Abs 1 und 2 KlGG: Altverträge (Größe, Mindestdauer) | `altvertrag_groesse`, `altvertrag_dauer`

namespace AustrianLawLean.KlGG.Uebergang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open Begriff

/-- Der Tag des Inkrafttretens. -/
def inkrafttreten : Datum := ⟨1959, 1, 10⟩

/-- Bestand der Vertrag bei Inkrafttreten? `beendet = none`: besteht noch oder ist nicht beendet. Vorher geschlossen und nicht
    vorher beendet: `ja`; nachher geschlossen oder vorher beendet: `nein`; genau an diesem Tag geschlossen oder beendet:
    `offen`. -/
def bestehtBeiInkrafttreten (abschluss : Datum) (beendet : Option Datum) : Wertung :=
  if Datum.lt inkrafttreten abschluss then .nein
  else match beendet with
    | some e =>
      if Datum.lt e inkrafttreten then .nein
      else if Datum.lt inkrafttreten e && Datum.lt abschluss inkrafttreten then .ja
      else .offen
    | none => if Datum.lt abschluss inkrafttreten then .ja else .offen

/-- Die geltende Dauer eines Pachtvertrags nach § 2 mit § 20 Abs 1. -/
inductive Dauer where
  | unbestimmt
  | monate (n : Nat)
  | offen
  deriving DecidableEq, Repr

/-- Die vereinbarte Dauer, ohne § 2. -/
def vereinbart : Pachtdauer → Dauer
  | .unbestimmt => .unbestimmt
  | .bestimmt m => .monate m

/-- § 2 Satz 2 (`KlGG.Begriff.geltendeDauerMonate`). -/
def nachPar2 (p : Pachtdauer) : Dauer :=
  match geltendeDauerMonate p with
  | none => .unbestimmt
  | some m => .monate m

/-- Die Dauer eines Altvertrags: vereinbart, außer er war als Vertrag mit bedingtem Endtermin schon durch die
    Kündigungsschutzverordnung auf unbestimmte Zeit umgeändert (RS0063672). -/
def dauerAltvertrag (bedingterEndtermin : Wertung) (p : Pachtdauer) : Dauer :=
  match bedingterEndtermin with
  | .ja => .unbestimmt
  | .nein => vereinbart p
  | .offen => if vereinbart p = .unbestimmt then .unbestimmt else .offen

/-- § 2 mit § 20 Abs 1: Altverträge werden durch § 2 nicht berührt. `bedingterEndtermin` wird nur für Altverträge gelesen.
    @key 10011324/p20/abs1 -/
def geltendeDauer (alt bedingterEndtermin : Wertung) (p : Pachtdauer) : Dauer :=
  match alt with
  | .ja => dauerAltvertrag bedingterEndtermin p
  | .nein => nachPar2 p
  | .offen => if dauerAltvertrag bedingterEndtermin p = nachPar2 p then nachPar2 p else .offen

/-- § 1 mit § 20 Abs 2: Auf Altverträge über Kleingärten findet das Gesetz auch bei abweichendem Ausmaß Anwendung; die
    Ausnahmen des § 1 Abs 3 und 4 und der Zweck bleiben. `none` = offen.
    @key 10011324/p20/abs2 -/
def anwendungMitUebergang (g : Grundstueck) (alt : Wertung) : Option Anwendung :=
  let ohneGroesse : Anwendung :=
    if !g.dientNichtErwerbsmaessigOderErholung then .keinKleingarten
    else if ausgenommen g then .ausgenommen
    else if g.eigengrund then .nurSoweitBestimmt
    else .anwendbar
  match alt with
  | .ja => some ohneGroesse
  | .nein => some (anwendung g)
  | .offen => if ohneGroesse = anwendung g then some ohneGroesse else none

/-- Hat der Garten die Größe des § 1, ändert § 20 Abs 2 nichts. -/
theorem passende_groesse_unveraendert (g : Grundstueck) (alt : Wertung)
    (h : istKleingarten g = true) : anwendungMitUebergang g alt = some (anwendung g) := by
  have h' : g.dientNichtErwerbsmaessigOderErholung = true := by
    unfold istKleingarten at h
    simp only [Bool.and_eq_true] at h
    exact h.2
  cases alt <;> simp [anwendungMitUebergang, anwendung, h, h']

/-- Ein Altvertrag über 80 m² fällt unter das Gesetz, ein neuer nicht; ist offen, ob er alt ist, ist die Anwendung offen. -/
theorem altvertrag_groesse :
    anwendungMitUebergang { muster with flaecheM2 := 80 } .ja = some .anwendbar ∧
    anwendungMitUebergang { muster with flaecheM2 := 80 } .nein = some .keinKleingarten ∧
    anwendungMitUebergang { muster with flaecheM2 := 80 } .offen = none ∧
    anwendungMitUebergang { muster with flaecheM2 := 80, dientNichtErwerbsmaessigOderErholung := false } .ja
      = some .keinKleingarten := by
  decide

/-- Vor 1959 auf fünf Jahre: bleibt fünf Jahre; danach auf zehn Jahre. -/
theorem altvertrag_dauer :
    geltendeDauer (bestehtBeiInkrafttreten ⟨1958, 6, 1⟩ none) .nein (.bestimmt 60) = .monate 60 ∧
    geltendeDauer (bestehtBeiInkrafttreten ⟨1958, 6, 1⟩ none) .ja (.bestimmt 60) = .unbestimmt ∧
    geltendeDauer (bestehtBeiInkrafttreten ⟨1958, 6, 1⟩ none) .offen (.bestimmt 60) = .offen ∧
    geltendeDauer (bestehtBeiInkrafttreten ⟨1959, 1, 11⟩ none) .ja (.bestimmt 60) = .monate 120 ∧
    geltendeDauer (bestehtBeiInkrafttreten ⟨1959, 1, 10⟩ none) .nein (.bestimmt 60) = .offen ∧
    geltendeDauer (bestehtBeiInkrafttreten ⟨1959, 1, 10⟩ none) .nein (.bestimmt 180) = .monate 180 ∧
    geltendeDauer (bestehtBeiInkrafttreten ⟨1959, 1, 9⟩ none) .nein (.bestimmt 60) = .monate 60 ∧
    bestehtBeiInkrafttreten ⟨1958, 1, 1⟩ (some ⟨1958, 12, 31⟩) = .nein ∧
    bestehtBeiInkrafttreten ⟨1958, 1, 1⟩ (some ⟨1959, 1, 10⟩) = .offen ∧
    bestehtBeiInkrafttreten ⟨1958, 1, 1⟩ (some ⟨1959, 1, 11⟩) = .ja := by
  decide

end AustrianLawLean.KlGG.Uebergang
