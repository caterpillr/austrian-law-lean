import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Rechtspfleger: Zulassung und Ausbildungsdienst (§§ 23 bis 28 RPflG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 30. Dezember 2026. Rechtspflegergesetz (Gesetzesnummer `10002703`): § 23 (`NOR40249230`), § 24 (`NOR40103898`),
§ 25 (`NOR40103899`), § 25a (`NOR40103900`), § 26 (`NOR12033919`), § 27 (`NOR40103901`), § 28 (`NOR40103903`), § 46 (`NOR40192665`).

Zitate:
* **§ 24 Abs 2:** „Der Antrag ist abzulehnen, wenn voraussichtlich kein Bedarf auf dem angestrebten Arbeitsgebiet gegeben ist, wenn die Zulassung aus dienstlichen Gründen nicht möglich ist oder wenn dem Antragsteller die persönliche und fachliche Eignung, einschließlich der erforderlichen sozialen Fähigkeiten (§ 27a Abs. 3 Z 7), für die mit der Ausübung des Amtes eines Rechtspflegers verbundenen Aufgaben offenbar fehlt.“
* **§ 25 Abs 2:** „Die Dauer der Ausbildung beträgt drei Jahre.“
* **§ 26:** „Die Dauer der Ausbildung beträgt in diesem Fall zwei Jahre.“
* **§ 28 Abs 1:** „Erreicht die nicht zu berücksichtigende Zeit der Dienstabwesenheit zweieinhalb Jahre, kann die Ausbildung nicht fortgesetzt werden, es sei denn, daß der Rechtspflegeranwärter die Prüfung über das Arbeitsgebiet bereits bestanden hat.“

## Geltungsbeginn

Das Gesetz tritt am 1. Jänner 1986 in Kraft (§ 45 Abs 1). § 24 Abs 2 und 3, § 25 Abs 1 Z 1, § 25a, § 27 Abs 3 und § 28 gelten in der hier
modellierten Fassung seit 1. Jänner 2009 (§ 45 Abs 5); § 23 seit 1. Jänner 2023 (§ 45 Abs 18). Jede Funktion mit `stichtag` gibt vor
dem jeweiligen Beginn kein Ergebnis aus. Die Übergangsbestimmungen nennen keine Regel für vor dem 1. Jänner 2009 begonnene Ausbildungen;
der Stichtag ist bei § 24 der Tag der Entscheidung, sonst der Beginn der Ausbildung (**Lesart**). Die Funktionen ohne `stichtag`
(Dauer, Grundlehrgang, Nachfrist, Freibetrag) gelten für die heutige Fassung; frühere Fälle prüfen sie nicht.

Frühere Fassungen (gelesen am 31. 12. 2026): § 23 bis 2022 verlangte die Verwendungsgruppe B sowie Gerichtskanzleiprüfung und
Fachdienstprüfung (`NOR12033916`); § 24 Abs 2 bis 2008 nannte die sozialen Fähigkeiten nicht (`NOR40078419`); § 25 Abs 1 Z 1 bis 2008
ließ die Verwendung bei einem Gericht genügen (`NOR12033918`); § 27 Abs 3 bis 2008 verlangte nur eine mindestens halbtägige Vorbereitung
(`NOR12033920`, Abs 2 und 4 wie heute); § 28 nannte bis 1994 eineinhalb statt zweieinhalb Jahre (`NOR12033921`, seit 1995 zweieinhalb,
`NOR12037304`). Die Teilzeitregel des heutigen § 28 Abs 2 steht in diesen Fassungen nicht.

Die Unterbrechungen des Frühjahrs 2020 (COVID-19) betreffen Verfahrensfristen; das Jahr nach Ablauf der Ausbildungsdauer (§ 25 Abs 2) ist eine
dienstrechtliche Frist und wird davon nicht erfasst (**Lesart**).

## Befunde

* **§ 23 gibt einen Anspruch.** Wer die Erfordernisse für die Verwendungsgruppe A 2 erfüllt, ist „nach Maßgabe des § 24 Abs. 2“
  zuzulassen: Liegt kein Ablehnungsgrund vor, ist die Antwort `zuzulassen`, nicht bloß ‚darf zugelassen werden‘ (`zulassung_gdw`).
* **Drei Gründe, ein feststehender genügt.** Ein einzelner feststehender Grund führt zur Ablehnung, auch wenn die anderen offen sind
  (`rpflg_ein_grund_genuegt`).
* **Weiteres Arbeitsgebiet: ein Jahr kürzer und ohne Grundlehrgang** (§ 26; ausgewiesen in `weiteresGebiet_kuerzer`). Für Mahnsachen bei Rechtspflegern,
  die nach den früheren Vorschriften für die Arbeitsgebiete § 2 Z 2 bis 4 bestellt sind, dauert die Ausbildung drei Monate (§ 46 Abs 2).
* **Bis zu 30 Arbeitstage Abwesenheit je Ausbildungsjahr zählen mit.** Nur was darüber liegt, wird nicht berücksichtigt
  (Beispiel `beispiel_freibetrag_je_jahr`).

## Rechtsprechung

Norm-Suche im VwGH zu § 24 ohne Treffer; die Wortsuche ‚RpflG‘ ergab zehn Treffer: Entscheidungen zu § 22, ältere zum Gesetz von 1962
und eine zu § 23 in der bis 2022 geltenden Fassung (Stand 31. 12. 2026). Zu dieser: VwGH 23. 2. 2026, Ro 2023/12/0058, Rechtssatz 2,
ECLI:AT:VWGH:2026:RO2023120058.J03: »Die Gerichtskanzleiprüfung ist gemäß § 23 Rechtspflegergesetz in der bis 31. Dezember 2022 geltenden
Stammfassung BGBl. Nr. 560/1985 Voraussetzung für die Zulassung zur Ausbildung als Rechtspflegerin gewesen.« Für die heutige Fassung
(ohne diese Prüfung) sagt er nichts; er wird nur als Beleg zur früheren Fassung geführt.

## Spannungen

Keine bekannt.

## Nicht modelliert

* § 24 Abs 3 (Methoden der Personalauswahl) und § 25a Abs 1, soweit er nur die Gestaltung des Ausbildungsdienstes beschreibt, außer der Zahl der Rechtspfleger.
* § 27 Abs 1 (Zuweisung an Gerichte durch den Präsidenten des Oberlandesgerichtes) und § 27a (Beurteilung: Verfahren und Notenbeschreibungen).
* § 28 Abs 1: Die nicht zu berücksichtigende Zeit wird in Arbeitstagen gerechnet, die Grenze in Jahren genannt; wie Arbeitstage in Jahre
  umzurechnen sind, sagt der Text nicht. Die Zeit in Monaten ist eine Eingabe. Ebenso, was eine neuerliche Zulassung nach einem Abbruch verlangt.
* Die Ernennungserfordernisse der Verwendungsgruppe A 2 selbst (BDG 1979, VBG): Eingabe `a2Erfordernisse`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 23 bis 28, 46 Abs 2 RPflG (Zulassung zur Rechtspflegerausbildung, Ausbildungsdauer, Verwendung bei Gericht, Dienstabwesenheit) | `zulassung_gdw`, `rpflg_ein_grund_genuegt`, `beispiel_freibetrag_je_jahr`, `beispiel_abwesenheit_hindert`

namespace AustrianLawLean.RPflG.Zulassung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-!
@nicht-modelliert 10002703/p24/abs3: Methoden der Personalauswahl, keine Rechtsfolge.
@nicht-modelliert 10002703/p46/abs1: Gleichhaltung alter Prüfungen mit der Gerichtskanzlei- und Fachdienstprüfung, die § 23 seit 2023 nicht mehr verlangt.
@nicht-modelliert 10002703/p46/abs3: Gleichhaltung alter Bestellungen für Pflegschaftssachen.
@nicht-modelliert 10002703/p46/abs4: Übergang zu §§ 16, 17, 19 und 22 (Novelle 2016), Stichtage vor dem hier modellierten § 17.
@nicht-modelliert 10002703/p46/abs5: Übergang zu § 19 Abs 2 Z 5.
@nicht-modelliert 10002703/p27/abs1: Zuweisung an Gerichte durch die Präsidentin oder den Präsidenten des Oberlandesgerichtes; keine Frist oder Zahl.
-/

/-- Beginn der Fassung nach § 45 Abs 5 (§ 24 Abs 2 und 3, § 25 Abs 1 Z 1, § 25a, § 27 Abs 3, § 28); für die übrigen Stellen der §§ 25 und 27
als **Lesart** verwendet. -/
def beginn2009 : Datum := ⟨2009, 1, 1⟩

/-- Beginn der heutigen Fassung des § 23 (§ 45 Abs 18). -/
def beginn2023 : Datum := ⟨2023, 1, 1⟩

/-! ## §§ 23, 24: Zulassung -/

/-- Die drei Ablehnungsgründe des § 24 Abs 2; jeder ist eine Wertung der Präsidentin oder des Präsidenten des Oberlandesgerichtes. -/
structure Ablehnungsgruende where
  /-- Voraussichtlich kein Bedarf auf dem angestrebten Arbeitsgebiet. -/
  keinBedarf : Wertung := .offen
  /-- Die Zulassung ist aus dienstlichen Gründen nicht möglich. -/
  dienstlichUnmoeglich : Wertung := .offen
  /-- Die persönliche und fachliche Eignung, einschließlich der sozialen Fähigkeiten, fehlt offenbar. -/
  eignungFehltOffenbar : Wertung := .offen
  deriving Repr, DecidableEq

/-- Liegt ein Grund zur Ablehnung vor (§ 24 Abs 2)?

@key 10002703/p24/abs2 -/
def Ablehnungsgruende.grund (g : Ablehnungsgruende) : Wertung :=
  Wertung.oder (Wertung.oder g.keinBedarf g.dienstlichUnmoeglich) g.eignungFehltOffenbar

/-- Ausgang des Antrags auf Zulassung. -/
inductive Antragsausgang where
  /-- Die A-2-Erfordernisse sind erfüllt und kein Ablehnungsgrund liegt vor: Die Zulassung ist auszusprechen (§ 23). -/
  | zuzulassen
  /-- Ein Ablehnungsgrund steht fest oder die A-2-Erfordernisse fehlen. -/
  | abzulehnen
  /-- Nicht geklärt. -/
  | offen
  /-- Der Stichtag liegt vor der modellierten Fassung. -/
  | fassungNichtModelliert
  deriving Repr, DecidableEq

/-- Die Entscheidung über den Antrag (§§ 23, 24 Abs 1 und 2). `a2Erfordernisse` sagt, ob die Erfordernisse für die Ernennung auf eine
Planstelle der Verwendungsgruppe A 2 erfüllt sind. **Annahme:** Die Person ist Gerichtsbedienstete (§ 23). `stichtag` ist der Tag der Entscheidung.

@key 10002703/p23
@key 10002703/p24/abs1 -/
def antragsausgang (stichtag : Datum) (a2Erfordernisse : Wertung) (g : Ablehnungsgruende) : Antragsausgang :=
  if Datum.lt stichtag beginn2023 then .fassungNichtModelliert
  else match Wertung.und a2Erfordernisse g.grund.nicht with
    | .ja => .zuzulassen
    | .nein => .abzulehnen
    | .offen => .offen

/-- Die Zulassung ist genau dann auszusprechen, wenn die Erfordernisse feststehen und alle drei Gründe verneint sind. -/
theorem zulassung_gdw (s : Datum) (hs : Datum.lt s beginn2023 = false) (a : Wertung) (g : Ablehnungsgruende) :
    antragsausgang s a g = .zuzulassen ↔
      a = .ja ∧ g.keinBedarf = .nein ∧ g.dienstlichUnmoeglich = .nein ∧ g.eignungFehltOffenbar = .nein := by
  obtain ⟨b, d, e⟩ := g
  cases a <;> cases b <;> cases d <;> cases e <;>
    simp [antragsausgang, Ablehnungsgruende.grund, hs, Wertung.und, Wertung.oder, Wertung.nicht]

example : antragsausgang ⟨2027, 1, 4⟩ .ja ⟨.nein, .nein, .nein⟩ = .zuzulassen :=
  (zulassung_gdw _ (by decide) _ _).mpr ⟨rfl, rfl, rfl, rfl⟩

/-- Ein feststehender Ablehnungsgrund genügt, gleich was über die anderen bekannt ist. -/
theorem rpflg_ein_grund_genuegt (s : Datum) (hs : Datum.lt s beginn2023 = false) (a : Wertung) (g : Ablehnungsgruende)
    (h : g.keinBedarf = .ja ∨ g.dienstlichUnmoeglich = .ja ∨ g.eignungFehltOffenbar = .ja) :
    antragsausgang s a g = .abzulehnen := by
  obtain ⟨b, d, e⟩ := g
  cases a <;> cases b <;> cases d <;> cases e <;>
    simp_all [antragsausgang, Ablehnungsgruende.grund, Wertung.und, Wertung.oder, Wertung.nicht]

example : antragsausgang ⟨2027, 1, 4⟩ .offen ⟨.offen, .ja, .offen⟩ = .abzulehnen :=
  rpflg_ein_grund_genuegt _ (by decide) _ _ (Or.inr (Or.inl rfl))

/-- Beispiele zu beiden Sätzen und zur Grenze 31. Dezember 2022 / 1. Jänner 2023. -/
theorem beispiel_zulassung :
    antragsausgang ⟨2023, 1, 1⟩ .ja ⟨.nein, .nein, .nein⟩ = .zuzulassen ∧
    antragsausgang ⟨2022, 12, 31⟩ .ja ⟨.nein, .nein, .nein⟩ = .fassungNichtModelliert ∧
    antragsausgang ⟨2027, 1, 4⟩ .offen ⟨.ja, .offen, .offen⟩ = .abzulehnen ∧
    antragsausgang ⟨2027, 1, 4⟩ .ja ⟨.nein, .offen, .nein⟩ = .offen ∧
    antragsausgang ⟨2027, 1, 4⟩ .nein ⟨.nein, .nein, .nein⟩ = .abzulehnen := by
  decide

/-! ## §§ 25, 26, 46 Abs 2: Gegenstand und Dauer -/

/-- Wofür ausgebildet wird. -/
inductive Ausbildungsart where
  /-- Die erste Ausbildung zum Rechtspfleger (§ 25). -/
  | erstausbildung
  /-- Ein weiteres Arbeitsgebiet, wenn schon für eines bestellt ist (§ 26). -/
  | weiteresArbeitsgebiet
  /-- Mahnsachen für Rechtspfleger, die nach den früheren Vorschriften für § 2 Z 2 bis 4 bestellt sind (§ 46 Abs 2). -/
  | mahnsachenAltbestellung
  deriving Repr, DecidableEq

/-- Die Ausbildungsdauer in Monaten (§ 25 Abs 2, § 26 Satz 2, § 46 Abs 2 Z 2).

@key 10002703/p25/abs2/satz1
@key 10002703/p46/abs2/z2
@nicht-modelliert 10002703/p46/abs2/satz1: § 16 Abs 1 Z 1 lit a gilt für die Altbestellten nicht, Erweiterung auf Antrag.
@nicht-modelliert 10002703/p46/abs2/satz2: Verweis auf den III. Abschnitt, mit den Abweichungen der Z 1 bis 4 modelliert.
@nicht-modelliert 10002703/p46/abs2/satz3: Einleitung der Aufzählung.
@key 10002703/p26/t1/satz2 -/
def dauerMonate : Ausbildungsart → Nat
  | .erstausbildung => 36
  | .weiteresArbeitsgebiet => 24
  | .mahnsachenAltbestellung => 3

/-- Braucht die Ausbildung den Grundlehrgang und die Prüfung über dessen Stoffgebiete (§ 26 Satz 1, § 46 Abs 2 Z 1)?

@key 10002703/p26/t1/satz1
@key 10002703/p46/abs2/z1
@nicht-modelliert 10002703/p25/abs1/z2: Teilnahme an den Lehrgängen selbst; nur ob der Grundlehrgang nötig ist.
@nicht-modelliert 10002703/p25/abs1/z3: Die Prüfungen selbst (§§ 38 bis 42); nur ob die Grundlehrgangsprüfung nötig ist. -/
def grundlehrgangNoetig : Ausbildungsart → Bool
  | .erstausbildung => true
  | .weiteresArbeitsgebiet => false
  | .mahnsachenAltbestellung => false

/-- Ausgewiesen (entfaltet nur `dauerMonate`): Die weitere Ausbildung ist um ein Jahr kürzer als die erste. -/
theorem weiteresGebiet_kuerzer :
    dauerMonate .weiteresArbeitsgebiet + 12 = dauerMonate .erstausbildung := rfl

/-- Ausgewiesen (entfaltet nur die Definitionen): die drei Dauern als Zahlen. -/
theorem beispiel_dauer :
    dauerMonate .erstausbildung = 36 ∧ dauerMonate .weiteresArbeitsgebiet = 24 ∧ dauerMonate .mahnsachenAltbestellung = 3 ∧
    grundlehrgangNoetig .erstausbildung = true ∧ grundlehrgangNoetig .weiteresArbeitsgebiet = false := by
  decide

/-- Ist eine Handlung (Arbeitsgebietslehrgang, Prüfung über das Arbeitsgebiet) am Tag `tag` noch innerhalb des Jahres nach Ablauf der
Ausbildungsdauer (§ 25 Abs 2 Satz 2)? `ende` ist der letzte Tag der Ausbildung nach allen Anrechnungen. Fällt der Jahrestag auf einen
freien Tag, sagt der Text nichts zur Verschiebung: beide Enden werden gerechnet, dazwischen `offen`.

@key 10002703/p25/abs2/satz2 -/
def nachfristGewahrt (ende tag : Datum) : Wertung :=
  if decide (ende.jahr < 2000) then .offen
  else Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Datum.plusJahre ende 1) tag

/-- Der Jahrestag ist der letzte Tag; am Tag danach ist die Frist versäumt. Ein Jahrestag am Wochenende (13. März 2027, Samstag) ist offen. -/
theorem beispiel_nachfrist :
    nachfristGewahrt ⟨2026, 3, 11⟩ ⟨2027, 3, 11⟩ = .ja ∧
    nachfristGewahrt ⟨2026, 3, 11⟩ ⟨2027, 3, 12⟩ = .nein ∧
    nachfristGewahrt ⟨2026, 3, 13⟩ ⟨2027, 3, 13⟩ = .ja ∧
    nachfristGewahrt ⟨2026, 3, 13⟩ ⟨2027, 3, 15⟩ = .offen ∧
    nachfristGewahrt ⟨2026, 3, 13⟩ ⟨2027, 3, 16⟩ = .nein := by
  decide +kernel

/-! ## §§ 25 Abs 1, 25a, 27: Verwendung bei Gericht -/

/-- § 25 Abs 1 Z 1: Verwendung bei zumindest zwei Gerichten. `anzahlGerichte` sind die Gerichte mit Vorbereitung von Erledigungen auf dem
Arbeitsgebiet. Für Ausbildungen vor dem 1. Jänner 2009: `none`.

@key 10002703/p25/abs1/z1
@nicht-modelliert 10002703/p25/abs1/satz1: Einleitung der Aufzählung; was die Ausbildung umfasst, folgt aus Z 1 bis 3. -/
def genugGerichte (beginn : Datum) (anzahlGerichte : Nat) : Option Bool :=
  if Datum.lt beginn beginn2009 then none else some (decide (2 ≤ anzahlGerichte))

/-- § 25a Abs 1: Der Ausbildungsdienst ist so zu gestalten, dass nacheinander zumindest drei Rechtspfleger ausbilden.

@key 10002703/p25a/abs1 -/
def genugAusbildner (beginn : Datum) (anzahlRechtspfleger : Nat) : Option Bool :=
  if Datum.lt beginn beginn2009 then none else some (decide (3 ≤ anzahlRechtspfleger))

/-- § 25a Abs 2: Nach dem Grundlehrgang ist eine dreimonatige (hier als mindestens drei Monate gelesen, **Lesart**; Gegenlesart: genau drei Monate) Ausbildung bei einem Richter vorzusehen; bei einer Vorsteherin oder einem
Vorsteher der Geschäftsstelle ‚kann‘ höchstens zwei Monate vorgesehen werden. Das Ergebnis sagt, ob beide Grenzen eingehalten sind. Braucht die Ausbildung keinen Grundlehrgang (§ 26, § 46 Abs 2), ist
offen, ob die Richterstation gilt: `none`.

@key 10002703/p25a/abs2 -/
def richterUndVorsteherInOrdnung (beginn : Datum) (art : Ausbildungsart) (monateRichter monateVorsteher : Nat) : Option Bool :=
  if Datum.lt beginn beginn2009 || !grundlehrgangNoetig art then none else some (decide (3 ≤ monateRichter) && decide (monateVorsteher ≤ 2))

/-- § 27 Abs 2 Satz 2 und Abs 4 Satz 2: Die Zeit in der Geschäftsstelle bzw. im Gerichtsvollzieherdienst entfällt, wenn in den letzten
drei Jahren vor der Zulassung sechs Monate hindurch ausschließlich dort gearbeitet wurde. `vorpraxisMonate` ist die Zahl der vollen
zusammenhängenden Monate ausschließlicher Tätigkeit innerhalb dieser drei Jahre. -/
def vorpraxisBefreit (vorpraxisMonate : Nat) : Bool := decide (6 ≤ vorpraxisMonate)

/-- Die Monate, die in der Geschäftsstelle des angestrebten Arbeitsgebietes am Beginn der Ausbildung zu verbringen sind (§ 27 Abs 2).

@key 10002703/p27/abs2 -/
def monateGeschaeftsstelle (beginn : Datum) (vorpraxisMonate : Nat) : Option Nat :=
  if Datum.lt beginn beginn2009 then none else some (if vorpraxisBefreit vorpraxisMonate then 0 else 3)

/-- Die Monate im Gerichtsvollzieherdienst, mindestens während der halben Wochendienstzeit, nur für das Arbeitsgebiet Zivilprozess- und
Exekutionssachen (§ 27 Abs 4).

@key 10002703/p27/abs4 -/
def monateGerichtsvollzieher (beginn : Datum) (zivilExekution : Bool) (vorpraxisMonate : Nat) : Option Nat :=
  if Datum.lt beginn beginn2009 then none
  else some (if zivilExekution && !vorpraxisBefreit vorpraxisMonate then 3 else 0)

/-- Die Verteilung in der übrigen Ausbildungszeit (§ 27 Abs 3): mindestens 70 Prozent Vorbereitung von Erledigungen, höchstens 30
Prozent Geschäftsstelle. Anteile in Prozent **der übrigen Ausbildungszeit**, also ohne die ersten drei Monate (Abs 2). Ob auch die
Monate im Gerichtsvollzieherdienst (Abs 4, halbe Wochendienstzeit) aus der Basis fallen, lässt der Text offen; die Basis ist Sache
der Eingabe. Zusammen mehr als 100 ist keine mögliche Eingabe (`none`).

@key 10002703/p27/abs3 -/
def verteilungInOrdnung (beginn : Datum) (vorbereitung geschaeftsstelle : Nat) : Option Bool :=
  if Datum.lt beginn beginn2009 || decide (100 < vorbereitung + geschaeftsstelle) then none
  else some (decide (70 ≤ vorbereitung) && decide (geschaeftsstelle ≤ 30))

/-- Die Grenzen 70 und 30 Prozent sind eingeschlossen. -/
theorem rpflg_beispiel_verteilung :
    verteilungInOrdnung ⟨2027, 1, 4⟩ 70 30 = some true ∧
    verteilungInOrdnung ⟨2027, 1, 4⟩ 69 30 = some false ∧
    verteilungInOrdnung ⟨2027, 1, 4⟩ 70 31 = none ∧
    verteilungInOrdnung ⟨2027, 1, 4⟩ 69 31 = some false ∧
    verteilungInOrdnung ⟨2027, 1, 4⟩ 90 0 = some true ∧
    verteilungInOrdnung ⟨2008, 12, 31⟩ 90 0 = none := by
  decide

/-- Zwei getrennte Befreiungen: Sechs Monate Vorpraxis in der Geschäftsstelle erlassen die ersten drei Monate dort (Abs 2), sechs Monate
im Gerichtsvollzieherdienst die drei Monate dort (Abs 4). Bei fünf Monaten entfällt nichts. -/
theorem beispiel_vorpraxis :
    monateGeschaeftsstelle ⟨2027, 1, 4⟩ 6 = some 0 ∧ monateGeschaeftsstelle ⟨2027, 1, 4⟩ 5 = some 3 ∧
    monateGerichtsvollzieher ⟨2027, 1, 4⟩ true 5 = some 3 ∧ monateGerichtsvollzieher ⟨2027, 1, 4⟩ true 6 = some 0 ∧
    monateGerichtsvollzieher ⟨2027, 1, 4⟩ false 0 = some 0 ∧ monateGeschaeftsstelle ⟨2008, 1, 1⟩ 0 = none := by
  decide

/-- Beispiele zu den Zahlen der §§ 25 Abs 1 Z 1 und 25a. -/
theorem beispiel_stationen :
    genugGerichte ⟨2027, 1, 4⟩ 2 = some true ∧ genugGerichte ⟨2027, 1, 4⟩ 1 = some false ∧
    genugAusbildner ⟨2027, 1, 4⟩ 3 = some true ∧ genugAusbildner ⟨2027, 1, 4⟩ 2 = some false ∧
    richterUndVorsteherInOrdnung ⟨2027, 1, 4⟩ .erstausbildung 3 2 = some true ∧
    richterUndVorsteherInOrdnung ⟨2027, 1, 4⟩ .erstausbildung 4 0 = some true ∧ richterUndVorsteherInOrdnung ⟨2027, 1, 4⟩ .erstausbildung 2 0 = some false ∧
    richterUndVorsteherInOrdnung ⟨2027, 1, 4⟩ .erstausbildung 3 3 = some false ∧
    richterUndVorsteherInOrdnung ⟨2027, 1, 4⟩ .weiteresArbeitsgebiet 3 0 = none := by
  decide

/-! ## § 28: Dienstabwesenheit und Teilzeit -/

/-- Die Arbeitstage eines Ausbildungsjahres, die bei der Dauer nicht berücksichtigt werden: alles über 30 Arbeitstage Abwesenheit aus
anderen Gründen als Erholungs- oder Prüfungsurlaub (§ 28 Abs 1 Satz 1). `abwesendArbeitstage` zählt nur diese anderen Gründe.

@key 10002703/p28/abs1/satz1 -/
def nichtBeruecksichtigteTage (abwesendArbeitstage : Nat) : Nat := abwesendArbeitstage - 30

/-- Die Summe über die Ausbildungsjahre; jedes Jahr hat seinen eigenen Freibetrag von 30 Arbeitstagen. -/
def nichtBeruecksichtigtSumme (jahre : List Nat) : Nat := (jahre.map nichtBeruecksichtigteTage).sum

/-- Ausgewiesen (Umformung der Definition): In jedem Jahr ist nur der Teil über 30 Tagen weg, also nie mehr als die Abwesenheit selbst. -/
theorem nichtBeruecksichtigt_hoechstens (n : Nat) : nichtBeruecksichtigteTage n ≤ n - min n 30 := by
  unfold nichtBeruecksichtigteTage; omega

/-- Der Freibetrag gilt je Ausbildungsjahr: 30 Tage in jedem von drei Jahren zählen voll, 90 Tage in einem Jahr nicht. -/
theorem beispiel_freibetrag_je_jahr :
    nichtBeruecksichtigtSumme [30, 30, 30] = 0 ∧ nichtBeruecksichtigtSumme [90, 0, 0] = 60 ∧
    nichtBeruecksichtigteTage 30 = 0 ∧ nichtBeruecksichtigteTage 31 = 1 := by
  decide

/-- Hindert die Dienstabwesenheit die Fortsetzung der Ausbildung (§ 28 Abs 1 Satz 2)? `false` heißt nur, dass dieser Grund nicht
entgegensteht. `nichtBeruecksichtigtMonate` ist die nicht zu berücksichtigende Zeit in
Monaten (zweieinhalb Jahre sind 30 Monate). Der Text rechnet in Arbeitstagen und nennt die Grenze in Jahren; die Umrechnung ist Eingabe.

@key 10002703/p28/abs1/satz2
@nicht-modelliert 10002703/p28/abs1/satz3: Ein Abbruch steht einer neuerlichen Zulassung nicht entgegen; deshalb fragt `antragsausgang` nicht nach ihm. -/
def abwesenheitHindert (beginn : Datum) (nichtBeruecksichtigtMonate : Nat) (arbeitsgebietspruefungBestanden : Bool) : Option Bool :=
  if Datum.lt beginn beginn2009 then none
  else some (decide (30 ≤ nichtBeruecksichtigtMonate) && !arbeitsgebietspruefungBestanden)

/-- Grenze: ab 30 Monaten hindert die Abwesenheit, außer die Arbeitsgebietsprüfung ist bestanden. -/
theorem beispiel_abwesenheit_hindert :
    abwesenheitHindert ⟨2027, 1, 4⟩ 29 false = some false ∧ abwesenheitHindert ⟨2027, 1, 4⟩ 30 false = some true ∧
    abwesenheitHindert ⟨2027, 1, 4⟩ 30 true = some false ∧ abwesenheitHindert ⟨2008, 6, 1⟩ 30 false = none := by
  decide

/-- Die Zeit einer herabgesetzten Wochendienstzeit oder Teilzeit zählt bei der Ausbildungsdauer und den Stationen nur anteilig (§ 28 Abs 2).
`anteil` ist die Wochendienstzeit in Prozent der vollen, 0 bis 100; ein Ergebnis mit Bruchteilen bleibt als Bruch.

@key 10002703/p28/abs2 -/
def anrechenbareMonate (beginn : Datum) (kalendermonate anteil : Nat) : Option Rat :=
  if Datum.lt beginn beginn2009 || decide (100 < anteil) then none
  else some ((kalendermonate : Rat) * (anteil : Rat) / 100)

/-- Halbe Wochendienstzeit: sechs Kalendermonate zählen drei. -/
theorem beispiel_teilzeit :
    anrechenbareMonate ⟨2027, 1, 4⟩ 6 50 = some 3 ∧ anrechenbareMonate ⟨2027, 1, 4⟩ 3 100 = some 3 ∧
    anrechenbareMonate ⟨2027, 1, 4⟩ 3 101 = none := by
  decide +kernel

/-- § 28: gerechnet ab dem Ausbildungsbeginn 1. Jänner 2009. -/
example : abwesenheitHindert ⟨2009, 1, 1⟩ 30 false = some true ∧ abwesenheitHindert ⟨2008, 12, 31⟩ 30 false = none := by
  decide +kernel

end AustrianLawLean.RPflG.Zulassung
