import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tirol: Grundsteuerbefreiungsgesetz 1987 (§§ 1 bis 5)

Gesetzesnummer `10000100`. Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 1. Jänner 2027 (Gesetzesnummer `10000100`), § 1 (`LTI40051377`), § 2 (`LTI40051378`), § 3
(`LTI12002749`), § 4 (`LTI40035350`), § 5 (`LTI12002751`). §§ 1 und 2 gelten in dieser Form seit 7. September 2024.

Ergänzend gelesen: §§ 1 und 2 in der Fassung vom 1. Jänner 2024 (dort 15 statt 10 Jahre für ständig gewerbliche Bauten) und § 7.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 1969 (§ 7 Abs 1). Bei ständig gewerblichen Bauten mit Bauende vor dem 7. September 2024 hängt die
Dauer davon ab, ob die Befreiung schon gewährt oder das Verfahren anhängig war (§ 7 Abs 5 und 6); bei Bauende vor 1969 ist
alles `offen`.

Die Fristenunterbrechung 2020 (COVID-19) ist nicht berücksichtigt und für diese Frist nicht geprüft.

## Rechtsprechung

Abgefragt am 1. Jänner 2027 (VwGH, Rechtssätze, Suchworte ‚Grundsteuerbefreiung Tirol‘): 2 Treffer, beide gelesen.

* VwGH 28. 2. 2013, 2012/16/0003 (`ECLI:AT:VWGH:2013:2012160003.X01`): »Unter dem Begriff der Wohnung ist nicht ein Parkplatz
  bzw. ein Platz in einer Parkgarage zu verstehen.«
* VwGH 15. 12. 2005, 2003/16/0509 (`ECLI:AT:VWGH:2005:2003160509.X03`): Eine Förderung nach dem Tiroler Wohnbauförderungsgesetz
  1991 fällt nicht unter § 1 Abs 3; »Einer solchen Interpretation steht jedoch der eindeutige Wortlaut des § 1 Abs. 3
  Tir GrStBefrG 1987 entgegen.« Deshalb verlangt die Eingabe eine Förderung nach einem der in Abs 3 genannten Gesetze.

## Befunde

* **Zwanzig Jahre für Wohnungen bis 150 m² (`tirgrstbg_wohnung_zwanzig_jahre`):** In Tirol ist eine neu gebaute Wohnung bis
  150 m², die das ganze Jahr bewohnt werden soll, zwanzig Jahre von der Grundsteuer befreit; ständig gewerbliche Bauten zehn.
* **Antrag binnen drei Monaten (`tirgrstbg_antrag_frist`):** ab der Zustellung der letzten Entscheidung über Einheitswert und
  Grundsteuermessbetrag. Was bei Versäumnis gilt, sagt das Gesetz nicht.
* **Änderungen binnen sechs Monaten melden (`tirgrstbg_anzeige_frist`):** sonst erlischt die Befreiung mit dem Folgejahr.

## Annahmen

* Die Befreiungsdauer sind Kalenderjahre nach dem Bauende (§ 2 Abs 2): das Jahr 20 danach ist noch befreit.
* Die Fristen werden nach Monaten gezählt; ein Ende an einem freien Tag ist `offen` (§ 108 Abs 3 BAO, Lesart).
* Nutzfläche, Ganzjährigkeit, Förderung und gewerbliche Nutzung sind Tatsachen.

## Mutation

`tools/mutiere.py`: 85 Mutanten, 75 gültig, 70 getötet. Vier Überlebende sind durch Beispiele geschlossen; die fünfte
(`bauende` mit `<` statt `≤`) ist gleichwertig, weil bei gleichem Tag beide Zweige denselben Tag liefern.

## Nicht modelliert

* @nicht-modelliert 10000100/p1/abs1: Vorrang des Kriegsschäden-Steuerbefreiungsgesetzes und Verbesserungsmaßnahmen ohne Förderung nach § 1 Abs 3 lit b; Eingabe.
* @nicht-modelliert 10000100/p1/abs2/satz2-5: Begriff der Zweitwohnung und Berechnung der Nutzfläche; Eingabe in m².
* @nicht-modelliert 10000100/p2/abs4/satz2: Wiederaufleben bei erneutem Vorliegen der Voraussetzungen ist nur für die Jahre nach Abs 1 bis 3 gerechnet (`befreitImJahr`).
* @nicht-modelliert 10000100/p4/t1/satz2: Beilagen zum Antrag; ohne Frist.
* @nicht-modelliert 10000100/p5/abs1: Bescheid; Behördenpflicht.
* @nicht-modelliert 10000100/p5/abs2: Neufestsetzung bei Änderung der Berechnungsgrundlage; kein eigenes Ereignis.
-/

-- Modultabelle: §§ 1 bis 5 Tiroler Grundsteuerbefreiungsgesetz 1987 | `tirgrstbg_wohnung_zwanzig_jahre`, `tirgrstbg_antrag_frist`, `tirgrstbg_anzeige_frist`

set_option autoImplicit false

namespace AustrianLawLean.TirGrStBG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 7 Abs 1: Das Gesetz gilt seit 1. Jänner 1969. -/
def inkraft : Datum := ⟨1969, 1, 1⟩

/-- Fassung der §§ 1 und 2 (LGBl. Nr. 59/2024). -/
def novelle2024 : Datum := ⟨2024, 9, 7⟩

/-- Die Tatsachen zum Bauwerk. -/
structure Bau where
  /-- § 1 Abs 3: Förderung nach einem der dort genannten Gesetze (nicht das Tiroler Wohnbauförderungsgesetz 1991). -/
  gefoerdertNachAbs3 : Bool
  /-- § 1 Abs 2: Wohnungen werden geschaffen und keine ist größer als diese Fläche in m²; `0`: keine Wohnung. -/
  groessteWohnung : Nat
  /-- § 1 Abs 2: zur Deckung eines ganzjährig gegebenen Wohnungsbedarfes bestimmt. -/
  ganzjaehrig : Bool
  /-- § 1 Abs 4: ständig gewerblichen Zwecken dienend. -/
  gewerblich : Bool
  deriving DecidableEq, Repr

/-- § 2 Abs 3: Die Bauführung endet mit der ersten Benützung oder Vermietung, spätestens mit dem Tag, an dem die Baubehörde die
    Benützung für zulässig erklärt.
    @key 10000100/p2/abs3 -/
def bauende (ersteBenuetzung baubehoerdeZulaessig : Datum) : Datum :=
  if Datum.le ersteBenuetzung baubehoerdeZulaessig then ersteBenuetzung else baubehoerdeZulaessig

/-- § 1 Abs 2 bis 4 mit § 7 Abs 5 und 6: Dauer der Befreiung in Kalenderjahren. `some 0`: keine Befreiung nach Abs 2 bis 4;
    `none`: nach dem Stand der Fassung nicht zu entscheiden (gewerblich vor dem 7. September 2024). `bereitsGewaehrt`: die
    Befreiung war beim Inkrafttreten schon gewährt.
    @key 10000100/p1/abs2/satz1
    @key 10000100/p1/abs3
    @key 10000100/p1/abs4 -/
def dauerJahre (b : Bau) (ende : Datum) (bereitsGewaehrt : Bool) : Option Nat :=
  if Datum.lt ende inkraft then none
  else if b.gefoerdertNachAbs3 || (decide (0 < b.groessteWohnung) && decide (b.groessteWohnung ≤ 150) && b.ganzjaehrig) then some 20
  else if b.gewerblich then
    if Datum.lt ende novelle2024 then (if bereitsGewaehrt then some 15 else none) else some 10
  else some 0

/-- § 2 Abs 1 und 2: Ist das Kalenderjahr `j` befreit? Ab dem Jahr nach dem Bauende bis zum `n`. Jahr danach.
    @key 10000100/p2/abs1
    @key 10000100/p2/abs2 -/
def jahrBefreit (ende : Datum) (n j : Nat) : Bool := decide (ende.jahr + 1 ≤ j) && decide (j ≤ ende.jahr + n)

/-- § 2 Abs 4: Fallen die Voraussetzungen weg, endet die Befreiung mit Ablauf des Jahres des Wegfalls (`wegfall`: dieses
    Jahr).
    @key 10000100/p2/abs4/satz1 -/
def befreitImJahr (b : Bau) (ende : Datum) (bereitsGewaehrt : Bool) (wegfall : Option Nat) (j : Nat) : Option Bool :=
  (dauerJahre b ende bereitsGewaehrt).map (fun n =>
    jahrBefreit ende n j && (match wegfall with | none => true | some w => decide (j ≤ w)))

/-- § 3: Kürzung des Messbetrags (Cent) um den Anteil des Einheitswerts, der auf die begünstigte Bauführung entfällt; `(ab-,
    aufgerundet)`, weil das Gesetz keine Rundung nennt. `none` bei unmöglichen Eingaben.
    @key 10000100/p3/t1 -/
def kuerzungCent (messbetrag ewBeguenstigt ewGesamt : Nat) : Option (Nat × Nat) :=
  if ewGesamt = 0 ∨ ewGesamt < ewBeguenstigt then none
  else some (messbetrag * ewBeguenstigt / ewGesamt, (messbetrag * ewBeguenstigt + ewGesamt - 1) / ewGesamt)

/-- § 4: Antrag binnen drei Monaten nach Zustellung der jeweils letzten Entscheidung über Einheitswert und Messbetrag. Ein
    späterer Antrag ist nicht geregelt (`offen`); `ja` am letzten Tag oder davor.
    @key 10000100/p4/t1/satz1 -/
def antragRechtzeitig (zustellung antrag : Datum) : Wertung :=
  match rechtzeitigMitOderOhneVerschiebung (zustellung.plusMonate 3) antrag with
  | .ja => .ja
  | _ => .offen

/-- § 5 Abs 3: Eine Änderung, die zum Wegfall führen kann, ist binnen sechs Monaten dem Gemeindeamt anzuzeigen.
    @key 10000100/p5/abs3/satz1 -/
def anzeigeRechtzeitig (aenderung anzeige : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (aenderung.plusMonate 6) anzeige

/-- § 5 Abs 3 Satz 2: Bei versäumter Anzeige erlischt die Befreiung oder der Anspruch mit Beginn des Kalenderjahres nach der
    Änderung: erstes nicht befreites Jahr.
    @key 10000100/p5/abs3/satz2 -/
def erstesJahrNachVersaeumnis (aenderung : Datum) : Nat := aenderung.jahr + 1

def wohnung : Bau := ⟨false, 150, true, false⟩

theorem tirgrstbg_wohnung_zwanzig_jahre :
    wohnung.groessteWohnung = 150 ∧
    dauerJahre wohnung ⟨2025, 5, 1⟩ false = some 20 ∧
    dauerJahre { wohnung with groessteWohnung := 151 } ⟨2025, 5, 1⟩ false = some 0 ∧
    dauerJahre { wohnung with ganzjaehrig := false } ⟨2025, 5, 1⟩ false = some 0 ∧
    dauerJahre { wohnung with groessteWohnung := 0 } ⟨2025, 5, 1⟩ false = some 0 ∧
    dauerJahre { wohnung with groessteWohnung := 300, gefoerdertNachAbs3 := true } ⟨2025, 5, 1⟩ false = some 20 ∧
    dauerJahre ⟨false, 0, false, true⟩ ⟨2024, 9, 7⟩ false = some 10 ∧
    dauerJahre ⟨false, 0, false, true⟩ ⟨2024, 9, 6⟩ true = some 15 ∧
    dauerJahre ⟨false, 0, false, true⟩ ⟨2024, 9, 6⟩ false = none ∧
    dauerJahre wohnung ⟨1968, 12, 31⟩ false = none ∧ dauerJahre wohnung ⟨1969, 1, 1⟩ false = some 20 ∧
    befreitImJahr wohnung ⟨2025, 5, 1⟩ false none 2025 = some false ∧
    befreitImJahr wohnung ⟨2025, 5, 1⟩ false none 2026 = some true ∧
    befreitImJahr wohnung ⟨2025, 5, 1⟩ false none 2045 = some true ∧
    befreitImJahr wohnung ⟨2025, 5, 1⟩ false none 2046 = some false ∧
    befreitImJahr wohnung ⟨2025, 5, 1⟩ false (some 2030) 2030 = some true ∧
    befreitImJahr wohnung ⟨2025, 5, 1⟩ false (some 2030) 2031 = some false ∧
    bauende ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = ⟨2027, 3, 1⟩ ∧ bauende ⟨2027, 5, 1⟩ ⟨2027, 4, 1⟩ = ⟨2027, 4, 1⟩ ∧
    kuerzungCent 1000 1 3 = some (333, 334) ∧ kuerzungCent 1000 50 100 = some (500, 500) ∧
    kuerzungCent 1000 101 100 = none ∧ kuerzungCent 1000 0 0 = none ∧ kuerzungCent 1000 100 100 = some (1000, 1000) ∧
    dauerJahre ⟨false, 150, true, false⟩ ⟨2025, 5, 1⟩ false = some 20 ∧ dauerJahre ⟨false, 1, true, false⟩ ⟨2025, 5, 1⟩ false = some 20 ∧
    befreitImJahr ⟨false, 0, false, true⟩ ⟨2020, 5, 1⟩ true none 2030 = some true ∧
    befreitImJahr ⟨false, 0, false, true⟩ ⟨2020, 5, 1⟩ false none 2030 = none := by decide +kernel

theorem tirgrstbg_antrag_frist :
    antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = ja ∧ antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = offen ∧
    antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = offen := by decide +kernel

theorem tirgrstbg_anzeige_frist :
    anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = ja ∧ anzeigeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = nein ∧
    anzeigeRechtzeitig ⟨2027, 3, 4⟩ ⟨2027, 9, 6⟩ = offen ∧ erstesJahrNachVersaeumnis ⟨2027, 3, 1⟩ = 2028 := by decide +kernel

end AustrianLawLean.TirGrStBG
