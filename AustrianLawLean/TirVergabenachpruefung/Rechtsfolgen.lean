import AustrianLawLean.LandesVergabe.Vertragskern
import AustrianLawLean.TirVergabenachpruefung.Fristen

/-!
# Tiroler Vergabenachprüfungsgesetz 2018: Vertrag, Geldbuße und Widerruf nach einer Feststellung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Gesamtfassung in Kraft am 30. Dezember 2026 (abgefragt am 30. Dezember 2026, CC BY 4.0).
Gesetzesnummer `20000737`. Dokumentnummern: § 3 `LTI40041105`, § 21 `LTI40041123`, § 22 `LTI40041124`.

**§ 21 Abs 3 zweiter Satz** (Auszug): Im Fall einer Feststellung nach § 3 Abs. 3 Z 3 gilt dies nicht, „wenn der Zuschlag direkt an
einen Unternehmer erteilt wurde, ohne dass andere Unternehmer an diesem Verfahren beteiligt waren.“

**§ 21 Abs 10** (Auszug): „Die Höchstgrenze für eine Geldbuße beträgt 20 v.H., im Unterschwellenbereich 10 v.H, der Auftragssumme bzw.
des Werts der Konzession.“

## Geltungsbeginn

Vor dem 22. August 2018 (Einleitung des Vergabeverfahrens) liefert jede Funktion `none` (`Fristen.inkraft2018`, § 28 Abs 2).

## Lesarten

* **Absehen:** § 21 Abs 2 und 6 nennen die Aufhebung nach Abs 4, nicht die nach Abs 5 (Zeitpunkt). Sind Absehen und Aufhebung für
  die Zukunft beantragt und die Gründe für das Absehen gegeben, ist die Folge `offen`.
* **Direktzuschlag ohne andere Beteiligte** (Abs 3 Satz 2): Die Nichtigerklärung im Unterschwellenbereich entfällt, die teilweise
  Aufhebung nach Abs 4 bleibt nach dem Wortlaut möglich; die Geldbuße ist nach Abs 9 Z 3 zu verhängen.
  Zweifelhaft: Ist die Vorgangsweise nicht offenkundig unzulässig, träte die Nichtigkeit ohnehin nicht ein; ob dann „ein Fall des
  Abs. 3 zweiter Satz“ vorliegt, ist nicht sicher. Das Modell gibt auch dann die Geldbuße.
* **Widerruf ohne Mitteilung bei Konzessionen:** § 3 Abs 4 Z 3 nennt nur Vergabeverfahren; für eine Konzession ist die
  Unwirksamerklärung deshalb `offen`, wenn sie beantragt ist.
* **Freiwillige Bekanntmachung bei verspätetem Antrag:** Abs 8 nimmt die Abs 2 bis 7 aus, Abs 9 Z 2 knüpft an die Fristen des Abs 7
  an. Ob dann doch eine Geldbuße zu verhängen ist, ist offen.

* **Unterschwellenbereich, nicht offenkundig:** Ob das Unterbleiben der Nichtigerklärung ein Absehen ist, an das eine Geldbuße
  anknüpft, bleibt `offen`, obwohl VwGH Ra 2017/04/0005 (siehe unten) dafür spricht.

## Rechtsprechung

* VwGH 23. Oktober 2017, Ra 2017/04/0005, ECLI:AT:VWGH:2017:RA2017040005.L00.1, und 11. November 2015, Ra 2015/04/0073,
  ECLI:AT:VWGH:2015:RA2015040073.L00 (beide § 334 BVergG 2006): (**Analogie** für dieses Gesetz) Für die Geldbuße ist unerheblich, aus welchem Grund der Vertrag nicht
  für nichtig erklärt wurde; das gilt nach dem ersten Erkenntnis auch für entsprechende landesgesetzliche Regelungen.
* VwGH 29. Jänner 2025, Ra 2021/04/0012, ECLI:AT:VWGH:2025:RA2021040012.L00 (§ 356 Abs 10 BVergG 2018, § 22 Abs 8 StVergRG 2018):
  Die Auftragssumme, von der die Höchstgrenze gerechnet wird, enthält die Umsatzsteuer (**Analogie** für dieses Gesetz; `gesamt` in
  `geldbusseImHoechstmass` ist also der Betrag mit Umsatzsteuer).

Gesucht am 31. Dezember 2026 im RIS (LVwG-Volltextsuche zum Land und eine VwGH-Suche zur Geldbuße im Vergaberecht; nicht alle
Treffer gelesen, keine VfGH-Suche): in den gelesenen Treffern keine Entscheidung eines Höchstgerichts zu diesem Gesetz.

## Befunde

* **Direktzuschlag (`ti_direkt_nie_nichtig`):** Im Unterschwellenbereich wird ein Direktzuschlag ohne andere Beteiligte nach einem
  Verfahren ohne Bekanntmachung nie für nichtig erklärt, auch wenn die Vorgangsweise offenkundig unzulässig war.

## Nicht modelliert

* Eine vom Gericht mit dem Zeitpunkt der Entscheidung ausgesprochene Aufhebung ist keine Eingabe (nur die beantragte,
  `zeitpunktBeantragt`); die Geldbuße bleibt in diesem Fall oft `offen`.
* § 21 Abs 10 Satz 3 (Bemessung) und Abs 11 (Verwendung der Geldbußen).

@nicht-modelliert p21/abs10/satz3: Bemessung der Geldbuße
@nicht-modelliert p21/abs11: Verwendung der Geldbußen

-/

-- Modultabelle: §§ 21 Abs 1 bis 6, 8 bis 10 und 22 Tiroler Vergabenachprüfungsgesetz 2018: Nichtigerklärung, Aufhebung, Geldbuße und Höchstgrenze, Unwirksamerklärung des Widerrufs | `ti_direkt_nie_nichtig`

namespace AustrianLawLean.TirVergabenachpruefung.Rechtsfolgen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.LandesVergabe.Vertragskern
open AustrianLawLean.TirVergabenachpruefung.Fristen (inkraft2018)

/-- Die Werte des Tiroler Gesetzes: teilweise Aufhebung (Abs 4), Absehen erfasst die Aufhebung für die Zukunft nicht (Abs 2 und 6),
Ausnahme für den Direktzuschlag (Abs 3), Geldbuße auch bei teilweiser Aufhebung und nach verspätetem Antrag (Abs 9), Grenze 20 bzw.
10 Prozent vom nicht aufgehobenen Teil (Abs 10). -/
def regeln : Regeln :=
  { teilaufhebung := true, absehenOberDecktZeitpunkt := false, absehenUnterDecktZeitpunkt := false, direktAusnahme := true,
    geldbusseNurOberschwelle := false, geldbusseBeiVerspaetung := true, geldbusseBeiZeitpunkt := true,
    halbeGrenzeUnterschwelle := true, grenzeVomRest := true }

/-- § 21 Abs 2 bis 6 und 8: Was geschieht mit dem Vertrag? `rechtzeitig` richtet sich nach Abs 7 (`Fristen.abs7Rechtzeitig`), die Ausnahme des Abs 8 steht in `freiwilligBekanntgemacht`.

@key p21/abs2
@key p21/abs3
@key p21/abs4
@key p21/abs5
@key p21/abs6

-/
def vertragsfolge (einleitung : Datum) (f : Fall) : Option Folge :=
  if !inkraft2018 einleitung then none else some (folge regeln f)

/-- § 21 Abs 1: Die Feststellungen nach § 3 Abs 3 Z 1 und 5 und Abs 4 Z 1 und 3, bei Konzessionsvergaben nur nach Abs 3 Z 1 und
Abs 4 Z 1, nur bei wesentlichem Einfluss.

@key p21/abs1
-/
def feststellungZuTreffen (einleitung : Datum) (art : Feststellung) (konzession : Bool) (wesentlicherEinfluss : Wertung) :
    Option Wertung :=
  if !inkraft2018 einleitung then none
  else some (match art, konzession with
    | .ohneBekanntmachung, _ | .ohneMitteilung, _ => .ja
    | .rahmen, true | .widerrufOhneMitteilung, true => .ja
    | _, _ => wesentlicherEinfluss)

/-- § 21 Abs 9: Ist eine Geldbuße zu verhängen? Die zentrale Beschaffungsstelle (letzter Satz) ändert nur, wer sie zahlt.

@key p21/abs9

-/
def geldbusseFolge (einleitung : Datum) (f : Fall) : Option Busse :=
  if !inkraft2018 einleitung then none else some (geldbusse regeln f)

/-- § 21 Abs 10: 20 %, im Unterschwellenbereich 10 % der Auftragssumme bzw. des Werts der Konzession, bei nur teilweiser Aufhebung vom nicht aufgehobenen Teil. `gesamt`: Auftragssumme in Cent; `nichtAufgehoben`: ihr nicht aufgehobener Teil; `teilweiseAufgehoben`: Der
Vertrag wurde nur teilweise, mit dem Zeitpunkt der Entscheidung oder später aufgehoben; `betrag`: die Geldbuße in Cent.

@key p21/abs10/satz1
@key p21/abs10/satz2

-/
def geldbusseImHoechstmass (einleitung : Datum) (oberschwelle : Bool) (gesamt nichtAufgehoben : Nat) (teilweiseAufgehoben : Bool)
    (betrag : Nat) : Option Bool :=
  if !inkraft2018 einleitung then none else imHoechstmass regeln oberschwelle gesamt nichtAufgehoben teilweiseAufgehoben betrag

/-- § 22: Ist der Widerruf für unwirksam zu erklären? Nach dem Widerruf ohne Mitteilung; nach dem rechtswidrigen Widerruf im Unterschwellenbereich, bei Konzessionsvergaben ohne Wertgrenze; auf Antrag und bei überwiegendem Interesse der Bieter.

@key p22

-/
def widerrufUnwirksam (einleitung : Datum) (art : Feststellung) (oberschwelle konzession beantragt : Bool)
    (interesseBieterUeberwiegt : Wertung) : Option Wertung :=
  if !inkraft2018 einleitung then none
  else if art = .widerrufOhneMitteilung && konzession && beantragt && interesseBieterUeberwiegt != .nein then some .offen
  else some (widerruf false true art oberschwelle konzession beantragt interesseBieterUeberwiegt)

/-- § 22 Z 2: Überwiegt das Interesse der Bieter nicht, steht „nein“ auch bei Konzessionen fest. -/
example : widerrufUnwirksam ⟨2026, 1, 5⟩ .widerrufOhneMitteilung false true true .nein ≠ some .offen ∧
    widerrufUnwirksam ⟨2026, 1, 5⟩ .widerrufOhneMitteilung false true true .ja = some .offen := by decide +kernel

set_option linter.unusedSimpArgs false in
/-- § 21 Abs 3 Satz 2: Ein Direktzuschlag ohne andere Beteiligte wird im Unterschwellenbereich nach einem Verfahren ohne
Bekanntmachung nie für nichtig erklärt. -/
theorem ti_direkt_nie_nichtig (f : Fall) (h1 : f.art = .ohneBekanntmachung) (h2 : f.oberschwelle = false)
    (h3 : f.direktOhneAndere = true) : folge regeln f ≠ .nichtig := by
  unfold folge folgeImRahmen absehenWert regeln
  cases hr : f.rechtzeitig <;> cases hz : f.zeitpunktBeantragt <;> cases ha : f.absehenBeantragt <;>
    cases hi : f.interesseAuftraggeber <;> cases hn : f.nichtRueckstellbar <;> cases ho : f.offenkundig <;>
    cases hb : bekanntmachungsAusnahme f <;>
    simp [h1, h2, h3, hr, hz, ha, hi, hn, ho, hb, Feststellung.fuehrtZumVertrag]

/-- § 21 Abs 3 und 9: Direktzuschlag ohne andere Beteiligte: kein nichtiger Vertrag, aber eine Geldbuße. -/
example :
    vertragsfolge ⟨2026, 1, 5⟩ { musterfall with oberschwelle := false, offenkundig := .ja, direktOhneAndere := true } =
      some .direktErteilt ∧
    geldbusseFolge ⟨2026, 1, 5⟩ { musterfall with oberschwelle := false, offenkundig := .ja, direktOhneAndere := true } =
      some .zuVerhaengen ∧
    vertragsfolge ⟨2026, 1, 5⟩ { musterfall with oberschwelle := false, offenkundig := .ja } = some .nichtig ∧
    vertragsfolge ⟨2026, 1, 5⟩ { musterfall with direktOhneAndere := true } = some .nichtig := by decide +kernel

/-- § 21 Abs 2 und 5: Absehen mit zwingenden Gründen hält den Vertrag; kommt ein Antrag auf Aufhebung für die Zukunft dazu, ist es
offen. Verspätet: Geldbuße. -/
example :
    vertragsfolge ⟨2026, 1, 5⟩ { musterfall with absehenBeantragt := true, zwingendeGruende := .ja } = some .aufrecht ∧
    vertragsfolge ⟨2026, 1, 5⟩
      { musterfall with absehenBeantragt := true, zwingendeGruende := .ja, zeitpunktBeantragt := true } = some .offen ∧
    geldbusseFolge ⟨2026, 1, 5⟩ { musterfall with rechtzeitig := .nein } = some .zuVerhaengen ∧
    geldbusseFolge ⟨2026, 1, 5⟩ { musterfall with nichtRueckstellbar := .ja } = some .zuVerhaengen ∧
    vertragsfolge ⟨2018, 8, 21⟩ musterfall = none ∧ vertragsfolge ⟨2018, 8, 22⟩ musterfall = some .nichtig := by
  decide +kernel

/-- § 21 Abs 10: 20 % bzw. 10 %, bei nur teilweiser Aufhebung vom Rest. -/
example :
    geldbusseImHoechstmass ⟨2026, 1, 5⟩ true 100000000 40000000 true 8000000 = some true ∧
    geldbusseImHoechstmass ⟨2026, 1, 5⟩ true 100000000 40000000 true 8000001 = some false ∧
    geldbusseImHoechstmass ⟨2026, 1, 5⟩ false 100000000 100000000 false 10000000 = some true ∧
    geldbusseImHoechstmass ⟨2026, 1, 5⟩ false 100000000 100000000 false 10000001 = some false := by decide +kernel

/-- § 22: Bei Konzessionsvergaben auch im Oberschwellenbereich nach dem rechtswidrigen Widerruf. -/
example : widerrufUnwirksam ⟨2026, 1, 5⟩ .widerrufRechtswidrig true true true .ja = some .ja ∧
    widerrufUnwirksam ⟨2026, 1, 5⟩ .widerrufRechtswidrig true false true .ja = some .nein ∧
    widerrufUnwirksam ⟨2026, 1, 5⟩ .widerrufOhneMitteilung true false true .ja = some .ja ∧
    widerrufUnwirksam ⟨2026, 1, 5⟩ .widerrufOhneMitteilung true false true .nein = some .nein ∧
    widerrufUnwirksam ⟨2026, 1, 5⟩ .widerrufOhneMitteilung false true true .ja = some .offen ∧
    widerrufUnwirksam ⟨2018, 8, 21⟩ .widerrufOhneMitteilung true false true .ja = none := by decide +kernel

/-- § 21 Abs 9 Z 3 und Z 1: Die Geldbuße steht fest, auch wenn der Vertrag offen bleibt oder der Zeitpunkt beantragt ist. -/
example :
    geldbusseFolge ⟨2026, 1, 5⟩ { musterfall with oberschwelle := false, direktOhneAndere := true, zeitpunktBeantragt := true } =
      some .zuVerhaengen ∧
    geldbusseFolge ⟨2026, 1, 5⟩ { musterfall with oberschwelle := false, direktOhneAndere := true, rechtzeitig := .offen } =
      some .zuVerhaengen ∧
    geldbusseFolge ⟨2026, 1, 5⟩
      { musterfall with absehenBeantragt := true, zwingendeGruende := .ja, zeitpunktBeantragt := true } = some .zuVerhaengen ∧
    geldbusseFolge ⟨2026, 1, 5⟩ { musterfall with rechtzeitig := .nein, freiwilligBekanntgemacht := .offen } = some .offen ∧
    geldbusseFolge ⟨2026, 1, 5⟩
      { musterfall with oberschwelle := false, absehenBeantragt := true, interesseAuftraggeber := .ja } = some .offen ∧
    geldbusseImHoechstmass ⟨2018, 8, 21⟩ true 100 100 false 1 = none := by decide +kernel

end AustrianLawLean.TirVergabenachpruefung.Rechtsfolgen
