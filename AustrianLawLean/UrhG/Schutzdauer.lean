/-!
# Schutzdauer: Werke, anonyme Werke und Lichtbilder (§§ 60, 61, 64, 74 Abs 6 UrhG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. UrhG § 60 (`NOR40173325`), § 61
(`NOR40173326`), § 64 (`NOR12024470`), § 74 (`NOR40241416`).

Zitate:
* **§ 60 Abs 1 UrhG:** „Das Urheberrecht an Werken der Literatur, der Tonkunst und der bildenden Künste
  endet siebzig Jahre nach dem Tod des Urhebers (§ 10 Abs. 1). Bei einem von mehreren Urhebern
  gemeinsam geschaffenen Werk (§ 11) endet das Urheberrecht siebzig Jahre nach dem Tod des
  letztlebenden Miturhebers (§ 10 Abs. 1).“
* **§ 61 Abs 1 UrhG:** „Das Urheberrecht an anonymen und pseudonymen Werken endet siebzig Jahre nach
  ihrer Schaffung. Wenn aber das Werk vor dem Ablauf dieser Frist veröffentlicht wird, endet das
  Urheberrecht siebzig Jahre nach der Veröffentlichung.“
* **§ 61 Abs 2 UrhG:** „Wenn die Identität des Urhebers innerhalb der in Abs. 1 bezeichneten Frist
  offenbart wird oder das vom Urheber angenommene Pseudonym keinen Zweifel an seiner Identität
  zulässt, ist die Schutzfrist nach § 60 zu bemessen.“
* **§ 64 UrhG:** „Bei Berechnung der Schutzfristen (§§ 60 bis 63) ist das Kalenderjahr, in dem die für
  den Beginn der Frist maßgebende Tatsache eingetreten ist, nicht mitzuzählen.“
* **§ 74 Abs 6 UrhG:** „Das Schutzrecht an Lichtbildern erlischt fünfzig Jahre nach der Aufnahme, wenn
  aber das Lichtbild vor dem Ablauf dieser Frist veröffentlicht wird, fünfzig Jahre nach der
  Veröffentlichung. Die Fristen sind nach § 64 zu berechnen.“
* **§ 74 Abs 1 Satz 1 UrhG:** „Wer ein Lichtbild aufnimmt (Hersteller), hat mit den vom Gesetz
  bestimmten Beschränkungen das ausschließliche Recht, das Lichtbild zu vervielfältigen, zu
  verbreiten, durch optische Einrichtungen öffentlich vorzuführen, durch Rundfunk zu senden und der
  Öffentlichkeit zur Verfügung zu stellen, es sei denn, das Lichtbild gibt ein Werk der bildenden
  Künste wieder, für das die Schutzfrist abgelaufen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen `ris.py judikatur "UrhG §60"` (2 Treffer, Justiz) und `"UrhG §74"` (54 Treffer, Justiz; die
ersten zehn gesichtet):
* **RS0105338:** „Demjenigen, der von der Zusammenstellung einzelner Bildausschnitte ein Lichtbild
  herstellt, kommt der Leistungsschutz nach § 74 UrhG zu, nicht aber demjenigen, der eine solche
  Zusammenstellung bloß kopiert oder sich eines fotografischen Druckverfahrens bedient.“ Das Modell
  fragt nicht, wer Hersteller ist (nur die Frist).
* Zur Berechnung der Schutzfristen nach § 60 oder § 64 UrhG fand sich kein Rechtssatz (RS0125857 zu
  § 60 betrifft die Verwirkung nach § 58 MSchG, RS0130318 die Verlängerung von Werknutzungsrechten
  nach § 116 Abs 3 UrhG); die Fristen folgen aus dem Wortlaut.

## Befunde

* **Jahresende, nicht Todestag (`geschuetzt_gdw`):** Wegen § 64 zählt das Todesjahr nicht mit. Ein Werk
  eines 1950 verstorbenen Urhebers ist im Modell bis zum Ende des Jahres 2020 geschützt und ab dem
  1. Jänner 2021 frei (`werk_urheber_gestorben_1950`). „Siebzig Jahre nach dem Tod“ endet also zum
  Jahresende, nicht am Todestag; das folgt aus § 64 (das Gesetz sagt, das Kalenderjahr sei nicht mitzuzählen;
  das Fristende zum 31. Dezember ist die Folgerung daraus).
* **Miturheber (`miturheber_dazu_nie_kuerzer`):** Kommt ein weiterer Miturheber hinzu, wird das
  Fristende nie früher (maßgebend ist der letztlebende).
* **Veröffentlichung verkürzt nie (`veroeffentlichung_nie_kuerzer`):** Bei anonymen Werken und
  Lichtbildern ist das Fristende mit Veröffentlichung (nicht vor Schaffung) nie früher als ohne; eine Veröffentlichung
  nach Ablauf der Frist belebt den Schutz aber nicht (`spaete_veroeffentlichung_wirkungslos`).
* **Lichtbild 50, Lichtbildwerk 70 (`lichtbild_kuerzer_als_werk`):** Stirbt der Fotograf nicht vor der
  Aufnahme, endet der Schutz des einfachen Lichtbildes (§ 74 Abs 6, ohne Veröffentlichung) nie
  später als der Schutz eines Lichtbildwerks (§ 3 Abs 1, § 60) derselben Aufnahme.

## Annahmen

(1) Zeitpunkte sind Kalenderjahre (Natürliche Zahlen). (2) Das Fristende ist das letzte Jahr, in dem
das Recht noch besteht; es erlischt mit Ablauf dieses Jahres. (3) „Vor dem Ablauf dieser Frist
veröffentlicht“ (§ 61 Abs 1 Satz 2, § 74 Abs 6) heißt im Modell: im Jahr der Veröffentlichung läuft
die Frist noch, also Veröffentlichungsjahr ≤ Jahr des Fristendes. Das Gesetz sagt das nicht
ausdrücklich; die Jahresgenauigkeit ist eine Modellannahme. (4) Die Offenbarung der Identität
(§ 61 Abs 2) liegt „innerhalb der in Abs. 1 bezeichneten Frist“, wenn ihr Jahr ≤ dem nach Abs 1
errechneten Fristende ist.

## Nicht modelliert

* Werke der Tonkunst mit Text (§ 60 Abs 2), Filmwerke (§ 62), Lieferungswerke und andere Fristen
  (§ 63), Werke aus der Zeit vor den Fristverlängerungen und Übergangsrecht (§ 66), Schutz der
  Herausgeber nachgelassener Werke (§ 76b), verwandte Schutzrechte außer § 74.
* Wann ein Pseudonym keinen Zweifel an der Identität lässt (§ 61 Abs 2, Parameter
  `pseudonymLaesstKeinenZweifel`), Berechtigung zur Offenbarung (§ 61 Abs 3).
* Tagesgenaue Fristen: Schutzfristen enden nach dem Gesetz zum Jahresende; Tag und Monat kennt das
  Modell nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.UrhG.Schutzdauer

/-- Dauer nach § 60 Abs 1 und § 61 Abs 1: siebzig Jahre. -/
def dauerWerk : Nat := 70

/-- Dauer nach § 74 Abs 6: fünfzig Jahre. -/
def dauerLichtbild : Nat := 50

/-- § 64 UrhG: Das Kalenderjahr der maßgebenden Tatsache wird nicht mitgezählt. Das letzte Jahr, in
    dem das Recht besteht, ist daher Jahr der Tatsache + Dauer; das Recht erlischt mit dessen
    Ablauf. -/
def letztesJahr (tatsachenjahr dauer : Nat) : Nat := tatsachenjahr + dauer

/-- Besteht das Recht im Jahr `jahr`? -/
def geschuetzt (jahr tatsachenjahr dauer : Nat) : Bool := decide (jahr ≤ letztesJahr tatsachenjahr dauer)

/-- Das Recht besteht im Jahr nach dem Fristende nicht mehr (§ 64). -/
theorem geschuetzt_gdw (jahr t d : Nat) :
    geschuetzt jahr t d = true ↔ jahr ≤ t + d := by
  unfold geschuetzt letztesJahr
  exact decide_eq_true_iff

/-- § 60 Abs 1 UrhG: siebzig Jahre nach dem Tod des Urhebers. -/
def endeNachTod (todesjahr : Nat) : Nat := letztesJahr todesjahr dauerWerk

/-- Hilfsfunktion: das späteste Todesjahr einer Liste (0 für die leere Liste). -/
def spaetestes : List Nat → Nat
  | [] => 0
  | x :: xs => max x (spaetestes xs)

/-- § 60 Abs 1 Satz 2 UrhG: bei gemeinsam geschaffenen Werken siebzig Jahre nach dem Tod des
    letztlebenden Miturhebers. -/
def endeMiturheber (todesjahre : List Nat) : Nat := endeNachTod (spaetestes todesjahre)

/-- Ein weiterer Miturheber verkürzt das Fristende nie. -/
theorem miturheber_dazu_nie_kuerzer (x : Nat) (l : List Nat) :
    endeMiturheber l ≤ endeMiturheber (x :: l) := by
  simp only [endeMiturheber, endeNachTod, letztesJahr, spaetestes]
  omega

/-- § 61 Abs 1 und § 74 Abs 6 UrhG: Frist ab Schaffung beziehungsweise Aufnahme; wird vor deren
    Ablauf veröffentlicht, ab Veröffentlichung. -/
def endeAbSchaffung (dauer schaffung : Nat) (veroeffentlicht : Option Nat) : Nat :=
  match veroeffentlicht with
  | some v => if v ≤ letztesJahr schaffung dauer then letztesJahr v dauer
              else letztesJahr schaffung dauer
  | none => letztesJahr schaffung dauer

/-- Veröffentlichung verkürzt die Frist nie (die Veröffentlichung liegt nicht vor der Schaffung). -/
theorem veroeffentlichung_nie_kuerzer (dauer s v : Nat) (h : s ≤ v) :
    endeAbSchaffung dauer s none ≤ endeAbSchaffung dauer s (some v) := by
  simp only [endeAbSchaffung, letztesJahr]
  by_cases hv : v ≤ s + dauer <;> simp [hv] <;> omega

/-- Eine Veröffentlichung erst nach Ablauf der Frist belebt den Schutz nicht (§ 61 Abs 1 Satz 2:
    „vor dem Ablauf dieser Frist“). -/
theorem spaete_veroeffentlichung_wirkungslos (dauer s v : Nat) (h : s + dauer < v) :
    endeAbSchaffung dauer s (some v) = endeAbSchaffung dauer s none := by
  have hv : ¬ v ≤ s + dauer := by omega
  simp [endeAbSchaffung, letztesJahr, hv]

/-- Ein anonymes oder pseudonymes Werk. -/
structure AnonymesWerk where
  schaffung : Nat
  veroeffentlicht : Option Nat := none
  /-- Jahr, in dem die Identität offenbart wurde (§ 61 Abs 2, Abs 3). -/
  offenbart : Option Nat := none
  /-- § 61 Abs 2: Das Pseudonym lässt keinen Zweifel an der Identität (unbestimmter Begriff,
      Parameter). -/
  pseudonymLaesstKeinenZweifel : Bool := false
  /-- Todesjahr des Urhebers, wenn bekannt (sonst ist § 60 nicht berechenbar). -/
  todesjahr : Option Nat := none
  deriving DecidableEq, Repr

/-- Ergebnis der Fristberechnung. „Unbekannt“ ist nicht „abgelaufen“. -/
inductive Fristende where
  /-- Letztes Jahr, in dem das Recht besteht. -/
  | jahr (j : Nat)
  /-- Nach § 61 Abs 2 gälte § 60, das Todesjahr ist aber nicht bekannt. -/
  | todesjahrFehlt
  deriving DecidableEq, Repr

/-- § 61 UrhG: Fristende eines anonymen oder pseudonymen Werkes. Wird die Identität innerhalb der
    Frist des Abs 1 offenbart oder lässt das Pseudonym keinen Zweifel, gilt § 60 (siebzig Jahre nach
    dem Tod). -/
def fristende61 (w : AnonymesWerk) : Fristende :=
  let abs1 := endeAbSchaffung dauerWerk w.schaffung w.veroeffentlicht
  let identitaet := w.pseudonymLaesstKeinenZweifel ||
    (match w.offenbart with
     | some o => decide (o ≤ abs1)
     | none => false)
  if identitaet then
    (match w.todesjahr with
     | some t => .jahr (endeNachTod t)
     | none => .todesjahrFehlt)
  else .jahr abs1

/-- Wird die Identität innerhalb der Frist offenbart (ohne Veröffentlichung) und starb der Urheber
    nicht vor der Schaffung, ist das Fristende nach § 60 nie früher als das Fristende ohne Offenbarung
    (Schaffung + 70). -/
theorem offenbarung_nie_kuerzer_als_ab_schaffung (w : AnonymesWerk) (t o : Nat)
    (hw : w.todesjahr = some t) (ho : w.offenbart = some o) (ht : w.schaffung ≤ t)
    (hv : w.veroeffentlicht = none) (hp : w.pseudonymLaesstKeinenZweifel = false)
    (hin : o ≤ w.schaffung + dauerWerk) :
    ∃ j, fristende61 w = .jahr j ∧ w.schaffung + dauerWerk ≤ j := by
  refine ⟨endeNachTod t, ?_, ?_⟩
  · simp [fristende61, hw, ho, hv, hp, endeAbSchaffung, letztesJahr, hin]
  · simp only [endeNachTod, letztesJahr]; omega

/-- Ohne Veröffentlichung, ohne Offenbarung: siebzig Jahre nach Schaffung. -/
example : fristende61 { schaffung := 1990 } = .jahr 2060 := by decide

/-- Veröffentlichung 2000 eines 1990 geschaffenen anonymen Werkes: bis 2070. -/
example : fristende61 { schaffung := 1990, veroeffentlicht := some 2000 } = .jahr 2070 := by decide

/-- Offenbarung 2010, Urheber starb 2005: § 60, bis 2075 (statt 2060). -/
example :
    fristende61 { schaffung := 1990, offenbart := some 2010, todesjahr := some 2005 } = .jahr 2075 := by
  decide

/-- Offenbarung nach Fristablauf (2070 > 2060) ändert nichts. -/
example :
    fristende61 { schaffung := 1990, offenbart := some 2070, todesjahr := some 2005 } = .jahr 2060 := by
  decide

/-- Offenbarung, aber das Todesjahr ist nicht bekannt: das Modell weiß es nicht. -/
example : fristende61 { schaffung := 1990, offenbart := some 2010 } = .todesjahrFehlt := by decide

/-- § 74 Abs 6 UrhG: Fristende eines Lichtbildes (fünfzig Jahre). -/
def endeLichtbild (aufnahme : Nat) (veroeffentlicht : Option Nat) : Nat :=
  endeAbSchaffung dauerLichtbild aufnahme veroeffentlicht

/-- Das Lichtbild einer Aufnahme von 1970 ohne Veröffentlichung ist bis Ende 2020 geschützt, im
    Jahr 2021 nicht mehr. -/
theorem lichtbild_1970 :
    geschuetzt 2020 1970 dauerLichtbild = true ∧ geschuetzt 2021 1970 dauerLichtbild = false := by
  decide

/-- Ein Lichtbild einer Aufnahme von 1970, veröffentlicht 1980, ist bis Ende 2030 geschützt. -/
theorem lichtbild_1970_veroeffentlicht_1980 : endeLichtbild 1970 (some 1980) = 2030 := by decide

/-- Werk eines 1950 verstorbenen Urhebers: bis Ende 2020, ab 2021 frei. -/
theorem werk_urheber_gestorben_1950 :
    endeNachTod 1950 = 2020 ∧ geschuetzt 2020 1950 dauerWerk = true ∧
    geschuetzt 2021 1950 dauerWerk = false := by
  decide

/-- Ein Lichtbildwerk (§ 3 Abs 1, Schutz nach § 60) ist nie kürzer geschützt als das einfache
    Lichtbild derselben Aufnahme (ohne Veröffentlichung), wenn der Fotograf nicht vor der
    Aufnahme gestorben ist. -/
theorem lichtbild_kuerzer_als_werk (aufnahme tod : Nat) (h : aufnahme ≤ tod) :
    endeLichtbild aufnahme none ≤ endeNachTod tod := by
  simp only [endeLichtbild, endeAbSchaffung, endeNachTod, letztesJahr, dauerLichtbild, dauerWerk]
  omega

/-- Dieselbe Aufnahme (1970), Fotograf gestorben 1990: Lichtbild bis 2020, Lichtbildwerk bis 2060. -/
example : endeLichtbild 1970 none = 2020 ∧ endeNachTod 1990 = 2060 := by decide

end AustrianLawLean.UrhG.Schutzdauer
