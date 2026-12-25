import AustrianLawLean.TKBG.Gruppen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Ausnahmen zur Gruppengröße (§ 10 Abs 2 und 4 bis 7)

Wortlaut aus dem RIS, Dokumentnummer LTI40047727 (Gesetzesnummer 20000439), CC BY 4.0.

§ 10 Abs 2: „Die Teilung von Kinderbetreuungsplätzen in Kinderbetreuungsgruppen ist zulässig. In Kindergartengruppen darf diese
während des Kindergartenjahres jedoch nur nach 11.30 Uhr erfolgen. In Hortgruppen darf dadurch die Zahl der angemeldeten
Kinder 40 nicht übersteigen.“

§ 10 Abs 4: „In Kinderbetreuungsgruppen ist vorübergehend eine geringfügige Überschreitung der zulässigen Kinderhöchstzahlen um
höchstens ein Kind in Kinderkrippengruppen und höchstens zwei Kinder in Kindergarten- und Hortgruppen zulässig, wenn die
bestehenden räumlichen Voraussetzungen eine Überschreitung zulassen und a) im Hinblick auf die räumlichen oder personellen
Voraussetzungen der Kinderbetreuungseinrichtung die Führung einer weiteren Kinderbetreuungsgruppe aufgrund eines
nachweislich kurzfristigen Mehrbedarfs nicht in Betracht kommt oder b) der Erhalter dadurch die Möglichkeit hat, die
räumlichen Voraussetzungen zur Deckung des Mehrbedarfs an Kinderbetreuung zu erweitern.“

§ 10 Abs 5: „Der Erhalter hat der Landesregierung eine geplante Überschreitung der Kinderhöchstzahl im Vorhinein für jedes
Kinderbetreuungsjahr gesondert anzuzeigen und gleichzeitig die Gründe sowie die voraussichtliche Dauer der Überschreitung
bekannt zu geben. Die Landesregierung hat die beabsichtigte Überschreitung der Kinderhöchstzahl binnen zweier Monate nach dem
vollständigen Vorliegen der Anzeige zu prüfen. Ergibt sich dabei, dass die Voraussetzungen nach Abs. 4 nicht vorliegen, so ist
die Überschreitung zu untersagen.“

§ 10 Abs 6: „Erfolgt innerhalb der im Abs. 5 genannten Frist keine bescheidmäßige Erledigung der Anzeige oder stimmt die
Landesregierung schriftlich ausdrücklich zu, so gilt die Überschreitung der Kinderhöchstzahl als genehmigt.“

§ 10 Abs 7: „Um eine möglichst wohnortnahe Kinderbetreuung zu ermöglichen, ist mit Genehmigung der Landesregierung die Führung
einer Kleinkinderkrippengruppe mit mindestens fünf und höchstens sieben Kindern sowie einer Kleinkindergarten- oder
Kleinhortgruppe mit mindestens fünf und höchstens neun Kindern zulässig, wenn in einer für die Eltern angemessenen Entfernung
zum Wohnsitz oder Arbeitsplatz keine geeignete Kinderbetreuungseinrichtung erreichbar ist.“

§ 21 Abs 1 letzter Satz (LTI40051529, alterserweiterte Gruppen): „Eine Überschreitung der Gruppengröße nach § 10 Abs. 4 ist
nicht zulässig.“ § 21a Abs 4 letzter Satz (LTI40047755, Waldkindergartengruppen): „Eine Überschreitung der Kinderhöchstzahl nach
§ 10 Abs. 4 und 5 ist nicht zulässig.“

§ 2 Abs 6 (LTI40049360): „Integrationsgruppen sind Kinderkrippen-, Kindergarten- oder Hortgruppen, in denen auch Kinder mit
erhöhtem Förderbedarf […] betreut werden.“

§ 2 (LTI40049360), Kinderbetreuungsjahr: „der Zeitraum vom 1. September bis zum 31. August des nächstfolgenden
Kalenderjahres“.

## Geltungsbeginn

Fassung LTI40047727, seit 1. Jänner 2023 unverändert (Fassungen im RIS zu diesem und zu späteren Stichtagen verglichen). Die
Funktionen mit `stichtag` geben für frühere Tage `offen`, weil die früheren Fassungen nicht gelesen sind.

## Lesart

* **Alterserweiterte Gruppen und Waldkindergartengruppen** dürfen nicht überschritten werden (§ 21 Abs 1, § 21a Abs 4): Die
  Überschreitung ist `nein`, und eine Anzeige führt nicht zur Genehmigungsfiktion. Dass die Fiktion des Abs 6 auch bei
  alterserweiterten Gruppen nicht greift (§ 21 Abs 1 nennt nur Abs 4), ist eine Lesart: Die Fiktion gilt für eine nach Abs 4
  zulässige Art der Überschreitung.
* **Integrationsgruppen** sind nach § 2 Abs 6 Kinderkrippen-, Kindergarten- oder Hortgruppen; für die Überschreitung gelten ihre
  Zahlen (Lesart). Ob die Teilgrenze von drei Kindern mit erhöhtem Förderbedarf mitwächst, ist nicht modelliert. Die Gruppenart
  `integrationKindergartenHort` fasst Kindergarten und Hort zusammen: `teilungZulaessig` antwortet dort nur, wenn beide Regeln
  übereinstimmen, sonst `offen`.
* **Kleingruppen** (Abs 7): Ob Abs 4 für sie gilt, sagt der Wortlaut nicht; Überschreitung und Anzeige sind `offen`.
* **Kinderbetreuungsjahr** (Abs 5): Jede Anzeige gilt für ein Jahr (§ 10 Abs 5: „für jedes Kinderbetreuungsjahr gesondert“).
  Außerhalb des Jahres der Anzeige und vor dem Tag ihres vollständigen Vorliegens ist das Ergebnis `offen`, nie `genehmigt`.
* **„vorübergehend“** (Abs 4) ist eine Wertung.
* **Zustimmung nach Untersagung:** Ob eine schriftliche Zustimmung einen rechtzeitigen Untersagungsbescheid überholt, ist `offen`
  (§ 68 AVG).
* **Frist des Abs 5.** Zwei Monate ab dem vollständigen Vorliegen der Anzeige (§ 32 Abs 2 AVG, Klemmregel). Die Frist läuft
  gegen die Behörde; ob ein Ende an einem freien Tag nach § 33 Abs 2 AVG verschoben wird, führt das Modell offen (beide Enden,
  dazwischen `offen`).
* **Genehmigungsfiktion.** Ein Untersagungsbescheid, der innerhalb der Frist erlassen (zugestellt) wird, verhindert sie. Ergeht
  innerhalb der Frist keine bescheidmäßige Erledigung, gilt die Überschreitung als genehmigt, auch wenn die Voraussetzungen des
  Abs 4 fehlen (Wortlaut der Fiktion). Die schriftliche Zustimmung wirkt jederzeit.
* **Teilung** (Abs 2): „nach 11.30 Uhr“: ein Beginn ab 11.31 Uhr ist zulässig, vor 11.30 Uhr nicht, genau um 11.30 Uhr `offen`.
  Außerhalb des Kindergartenjahres gilt die Zeitgrenze nicht.

## Rechtsprechung

Abgefragt am 24.12.2026 (LVwG, Suchworte mit ‚Kinderhöchstzahl‘, 2 Treffer): LVwG-2024/32/2621-3 betrifft die Strafbarkeit nach
§ 48 bei überschrittener Höchstzahl, nicht die Auslegung von § 10 Abs 4 bis 7. Keine Rechtssätze zu diesen Absätzen gefunden.

## Nicht modelliert

* Abs 3 (möglichst gleich große Gruppen): kein Maß, keine Rechtsfolge.
* Wann ein Mehrbedarf „nachweislich kurzfristig“ und eine Entfernung „angemessen“ ist: Wertungen, Eingaben.
* Die Berechtigung der Krippen-Ausnahmen des Abs 1 lit a gegenüber einer Kleinkinderkrippengruppe nach Abs 7.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 10 Abs 2 und 4 bis 7 TKBG (Tirol): Teilung von Plätzen, vorübergehende Überschreitung, Anzeige mit Zweimonatsfrist und Genehmigungsfiktion, Kleingruppen | `teilungZulaessig`, `ueberschreitungZulaessig`, `anzeigeStand`, `kleingruppeZulaessig`

namespace AustrianLawLean.TKBG.GruppenAusnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.TKBG.Gruppen

/-- Ab diesem Tag ist der Wortlaut gelesen; die früheren Fassungen sind nicht modelliert. -/
def modellBeginn : Datum := ⟨2023, 1, 1⟩

/-! ## Abs 2: Teilung von Betreuungsplätzen -/

/-- § 10 Abs 2: Ist die Teilung eines Platzes zulässig? `beginnMinute` ist der Beginn der geteilten Zeit in Minuten ab
Mitternacht, `angemeldet` die Zahl der angemeldeten Kinder der Gruppe nach der Teilung. In der Kindergartengruppe gilt während
des Kindergartenjahres die Zeitgrenze 11.30 Uhr, in der Hortgruppe die Höchstzahl 40. Vor dem 1. Jänner 2023 `offen`. -/
def teilungZulaessig (stichtag : Datum) (g : Gruppenart) (imKindergartenjahr : Bool) (beginnMinute angemeldet : Nat) : Wertung :=
  if Datum.lt stichtag modellBeginn then .offen else
  let kindergarten : Wertung :=
    if !imKindergartenjahr then .ja
    else if beginnMinute < 690 then .nein
    else if beginnMinute = 690 then .offen
    else .ja
  let hort : Wertung := Wertung.ofBool (decide (angemeldet ≤ 40))
  match g with
  | .kindergarten => kindergarten
  | .hort => hort
  | .integrationKindergartenHort => if kindergarten = hort then kindergarten else .offen
  | .krippe => .ja
  | .integrationKrippe => .ja

/-! ## Abs 4: vorübergehende Überschreitung -/

/-- Die besonderen Gruppenformen, für die §§ 21 und 21a die Überschreitung ausschließen. -/
structure Gruppenform where
  /-- Die Gruppe wird alterserweitert geführt (§ 21 Abs 1). -/
  alterserweitert : Bool
  /-- Die Gruppe ist eine Waldkindergartengruppe (§ 21a). -/
  waldkindergarten : Bool
  /-- Die Gruppe ist eine Kleingruppe nach Abs 7. -/
  kleingruppe : Bool

/-- § 21 Abs 1 letzter Satz und § 21a Abs 4 letzter Satz: Ist die Überschreitung für die Gruppenform ausgeschlossen? -/
def Gruppenform.ausgeschlossen (f : Gruppenform) : Bool := f.alterserweitert || f.waldkindergarten

/-- Eine Gruppe ohne besondere Form. -/
def regelgruppe : Gruppenform := ⟨false, false, false⟩

/-- § 10 Abs 4 mit § 2 Abs 6: um wie viele Kinder die Höchstzahl vorübergehend überschritten werden darf. -/
def hoechstUeberschreitung : Gruppenart → Nat
  | .krippe => 1
  | .integrationKrippe => 1
  | .kindergarten => 2
  | .hort => 2
  | .integrationKindergartenHort => 2

/-- Tatsachen und Wertungen zu Abs 4. -/
structure Mehrbedarf where
  /-- Die bestehenden räumlichen Voraussetzungen lassen eine Überschreitung zu. -/
  raeumlichMoeglich : Bool
  /-- Lit a: Eine weitere Gruppe kommt wegen eines nachweislich kurzfristigen Mehrbedarfs nicht in Betracht. -/
  keineWeitereGruppeKurzfristig : Wertung := .offen
  /-- Lit b: Der Erhalter kann dadurch die räumlichen Voraussetzungen zur Deckung des Mehrbedarfs erweitern. -/
  erweiterungMoeglich : Wertung := .offen
  /-- Die Überschreitung ist nur vorübergehend. -/
  voruebergehend : Wertung := .offen

/-- § 10 Abs 4: Ist die vorübergehende Überschreitung um `ueber` Kinder materiell zulässig? Ohne Anzeige und Frist; siehe
`anzeigeStand`. -/
def ueberschreitungZulaessig (stichtag : Datum) (g : Gruppenart) (f : Gruppenform) (ueber : Nat) (m : Mehrbedarf) :
    Wertung :=
  if Datum.lt stichtag modellBeginn then .offen
  else if f.ausgeschlossen || hoechstUeberschreitung g < ueber || !m.raeumlichMoeglich then .nein
  else if f.kleingruppe then .offen
  else m.voruebergehend.und (m.keineWeitereGruppeKurzfristig.oder m.erweiterungMoeglich)

/-! ## Abs 5 und 6: Anzeige und Genehmigungsfiktion -/

/-- Der Stand einer angezeigten Überschreitung. -/
inductive AnzeigeStand where
  /-- Als genehmigt gilt die Überschreitung. -/
  | genehmigt
  /-- Sie ist untersagt. -/
  | untersagt
  /-- Für die Gruppenform gibt es keine Überschreitung (§§ 21, 21a). -/
  | unzulaessig
  /-- Die Frist läuft noch. -/
  | schwebend
  /-- Das Ergebnis hängt an einer offenen Frage (Fristende an einem freien Tag). -/
  | offen
  deriving DecidableEq, Repr

/-- Die Tatsachen zur Anzeige. `vollstaendig` ist der Tag, an dem die Anzeige vollständig vorliegt. -/
structure Anzeige where
  /-- Die Form der Gruppe. -/
  form : Gruppenform
  /-- Tag des vollständigen Vorliegens. -/
  vollstaendig : Datum
  /-- Tag, an dem der Untersagungsbescheid erlassen (zugestellt) wurde; `none`, wenn keiner erging. -/
  untersagungErlassen : Option Datum
  /-- Die Landesregierung hat schriftlich ausdrücklich zugestimmt. -/
  schriftlichZugestimmt : Bool
  /-- Die Gruppenart. -/
  art : Gruppenart
  /-- Um wie viele Kinder überschritten werden soll. -/
  ueber : Nat
  /-- Das Kinderbetreuungsjahr der Anzeige beginnt am 1. September dieses Jahres. -/
  betreuungsjahr : Nat

/-- § 2: Liegt der Tag im Kinderbetreuungsjahr, das am 1. September `jahr` beginnt (bis 31. August des nächsten Jahres)? -/
def imBetreuungsjahr (jahr : Nat) (tag : Datum) : Bool :=
  Datum.le ⟨jahr, 9, 1⟩ tag && Datum.le tag ⟨jahr + 1, 8, 31⟩

/-- Ab dem ersten Tag des Modells wird gerechnet. -/
def zaehlbar (d : Datum) : Bool := !Datum.lt d modellBeginn

/-- § 10 Abs 5 und 6: der Stand der Anzeige am Tag `heute`. Die zwei Monate ab dem vollständigen Vorliegen enden als Spanne zwischen
dem rechnerischen und dem nach § 33 Abs 2 AVG verschobenen Tag (offene Lesart). Mehr Kinder, als Abs 4 erlaubt: `offen` (das
Gesetz sagt nicht, was das Schweigen dann bewirkt; materiell unzulässig nach `ueberschreitungZulaessig`). Anzeigen vor dem 1. Jänner 2023: `offen`.
Für Tage außerhalb des Betreuungsjahres der Anzeige und vor ihrem vollständigen Vorliegen: `offen`. -/
def anzeigeStand (a : Anzeige) (heute : Datum) : AnzeigeStand :=
  if !zaehlbar a.vollstaendig then .offen
  else if a.form.ausgeschlossen then .unzulaessig
  else if a.form.kleingruppe then .offen
  else if hoechstUeberschreitung a.art < a.ueber then .offen
  else if !imBetreuungsjahr a.betreuungsjahr heute || Datum.lt heute a.vollstaendig then .offen
  else
    let r := a.vollstaendig.plusMonate 2
    let e := Ende.aus r.toTag (fristendeAvg33 r).toTag
    match a.untersagungErlassen with
    | some u =>
      match e.rechtzeitig u.toTag with
      | .ja => if a.schriftlichZugestimmt then .offen else .untersagt
      | .nein => .genehmigt
      | .offen => .offen
    | none =>
      if a.schriftlichZugestimmt || e.spaet < heute.toTag then .genehmigt
      else if heute.toTag ≤ e.frueh then .schwebend
      else .offen

/-! ## Abs 7: Kleingruppen -/

/-- Die Kleingruppen des Abs 7. -/
inductive Kleingruppe where
  | kleinkinderkrippe
  | kleinkindergartenOderKleinhort
  deriving DecidableEq, Repr

/-- § 10 Abs 7: die Spanne der Kinderzahl. -/
def spanne : Kleingruppe → Nat × Nat
  | .kleinkinderkrippe => (5, 7)
  | .kleinkindergartenOderKleinhort => (5, 9)

/-- § 10 Abs 7: Ist die Kleingruppe mit `n` Kindern zulässig? Genehmigung der Landesregierung und fehlende geeignete
Einrichtung in angemessener Entfernung sind Voraussetzungen. Vor dem 1. Jänner 2023 `offen`. -/
def kleingruppeZulaessig (stichtag : Datum) (k : Kleingruppe) (n : Nat) (genehmigt : Bool) (keineErreichbar : Wertung) : Wertung :=
  if Datum.lt stichtag modellBeginn then .offen else
  if !genehmigt || decide (n < (spanne k).1) || decide ((spanne k).2 < n) then .nein else keineErreichbar

/-! ## Sätze -/

/-- § 10 Abs 2: In der Kindergartengruppe während des Kindergartenjahres ist die Teilung ab 11.31 Uhr zulässig, um 11.30 Uhr
offen, davor nicht; außerhalb des Kindergartenjahres ist auch ein früher Beginn zulässig. -/
theorem teilung_kindergarten_grenzen :
    teilungZulaessig modellBeginn .kindergarten true 691 20 = .ja ∧ teilungZulaessig modellBeginn .kindergarten true 690 20 = .offen ∧
    teilungZulaessig modellBeginn .kindergarten true 689 20 = .nein ∧ teilungZulaessig modellBeginn .kindergarten false 480 20 = .ja ∧
    teilungZulaessig ⟨2022, 12, 31⟩ .kindergarten true 691 20 = .offen := by
  decide

/-- § 10 Abs 2: In der Hortgruppe sind durch die Teilung höchstens 40 angemeldete Kinder zulässig, gleich zu welcher Zeit. -/
theorem teilung_hort_grenze (s : Datum) (hs : Datum.lt s modellBeginn = false) (im : Bool) (t : Nat) :
    teilungZulaessig s .hort im t 40 = .ja ∧ teilungZulaessig s .hort im t 41 = .nein := by
  simp [teilungZulaessig, Wertung.ofBool, hs]

/-- § 10 Abs 4: eine Krippengruppe höchstens um ein Kind, Kindergarten- und Hortgruppen höchstens um zwei, Integrationsgruppen
entsprechend; bei Kleingruppen offen. -/
theorem ueberschreitung_grenzen :
    let m : Mehrbedarf := ⟨true, .ja, .nein, .ja⟩
    ueberschreitungZulaessig modellBeginn .krippe regelgruppe 1 m = .ja ∧
    ueberschreitungZulaessig modellBeginn .krippe regelgruppe 2 m = .nein ∧
    ueberschreitungZulaessig modellBeginn .kindergarten regelgruppe 2 m = .ja ∧
    ueberschreitungZulaessig modellBeginn .hort regelgruppe 3 m = .nein ∧
    ueberschreitungZulaessig modellBeginn .integrationKrippe regelgruppe 2 m = .nein ∧
    ueberschreitungZulaessig modellBeginn .integrationKindergartenHort regelgruppe 2 m = .ja ∧
    ueberschreitungZulaessig modellBeginn .kindergarten ⟨false, false, true⟩ 1 m = .offen ∧
    ueberschreitungZulaessig ⟨2022, 12, 31⟩ .krippe regelgruppe 1 m = .offen := by
  decide

/-- § 10 Abs 2 bei Integrationsgruppen: Verletzt die Teilung beide Regeln, ist sie unzulässig; verletzt sie nur eine, offen. -/
theorem teilung_integration :
    teilungZulaessig modellBeginn .integrationKindergartenHort true 480 100 = .nein ∧
    teilungZulaessig modellBeginn .integrationKindergartenHort true 480 20 = .offen ∧
    teilungZulaessig modellBeginn .integrationKindergartenHort true 700 20 = .ja := by
  decide

/-- Ohne räumliche Möglichkeit ist jede Überschreitung nach Abs 4 unzulässig, gleich wie die Wertungen ausfallen. -/
theorem ohne_raum_nein (s : Datum) (g : Gruppenart) (f : Gruppenform) (n : Nat) (a b v : Wertung)
    (hs : Datum.lt s modellBeginn = false) : ueberschreitungZulaessig s g f n ⟨false, a, b, v⟩ = .nein := by
  simp [ueberschreitungZulaessig, hs]

example : ueberschreitungZulaessig modellBeginn .krippe regelgruppe 1 ⟨false, .ja, .ja, .ja⟩ = .nein := by decide

/-- § 10 Abs 4 („vorübergehend“): Eine Überschreitung, die nicht vorübergehend ist, ist nicht zulässig; ist das offen, so auch
das Ergebnis. -/
theorem nur_voruebergehend :
    ueberschreitungZulaessig modellBeginn .kindergarten regelgruppe 2 ⟨true, .ja, .ja, .nein⟩ = .nein ∧
    ueberschreitungZulaessig modellBeginn .kindergarten regelgruppe 2 ⟨true, .ja, .ja, .offen⟩ = .offen ∧
    ueberschreitungZulaessig modellBeginn .kindergarten regelgruppe 2 ⟨true, .ja, .ja, .ja⟩ = .ja := by
  decide

/-- § 10 Abs 6: Mit schriftlicher Zustimmung und ohne Untersagung gilt die Überschreitung an jedem Tag des Betreuungsjahres ab der
vollständigen Anzeige als genehmigt; nach einer rechtzeitigen Untersagung ist es offen. -/
theorem zustimmung_genehmigt (v heute : Datum) (g : Gruppenart) (n j : Nat) (hv : zaehlbar v = true)
    (hn : ¬hoechstUeberschreitung g < n) (hj : imBetreuungsjahr j heute = true) (hh : Datum.lt heute v = false) :
    anzeigeStand ⟨regelgruppe, v, none, true, g, n, j⟩ heute = .genehmigt := by
  simp [anzeigeStand, hv, hn, hj, hh, regelgruppe, Gruppenform.ausgeschlossen]

example : anzeigeStand ⟨regelgruppe, ⟨2027, 3, 2⟩, some ⟨2027, 4, 1⟩, true, .krippe, 1, 2026⟩ ⟨2027, 6, 1⟩ = .offen := by decide +kernel

/-- § 10 Abs 5: Die Anzeige wirkt nur in ihrem Betreuungsjahr und erst ab der vollständigen Anzeige. Anzeige für 2026/27,
vollständig am 2. März 2027: am 1. März `offen`, am 31. August 2027 genehmigt, am 1. September 2027 `offen`, auch drei Jahre
später. -/
theorem nur_im_betreuungsjahr :
    let a : Anzeige := ⟨regelgruppe, ⟨2027, 3, 2⟩, none, true, .krippe, 1, 2026⟩
    anzeigeStand a ⟨2027, 3, 1⟩ = .offen ∧ anzeigeStand a ⟨2027, 3, 2⟩ = .genehmigt ∧
    anzeigeStand a ⟨2027, 8, 31⟩ = .genehmigt ∧ anzeigeStand a ⟨2027, 9, 1⟩ = .offen ∧
    anzeigeStand a ⟨2030, 6, 1⟩ = .offen ∧ anzeigeStand { a with betreuungsjahr := 2027 } ⟨2027, 9, 1⟩ = .genehmigt ∧
    anzeigeStand { a with betreuungsjahr := 2027 } ⟨2027, 8, 31⟩ = .offen := by
  decide +kernel

/-- §§ 21, 21a: In alterserweiterten Gruppen und Waldkindergartengruppen ist keine Überschreitung zulässig, auch nicht um ein
Kind und auch nicht durch Zustimmung oder Schweigen. -/
theorem besondere_form_keine_ueberschreitung (s heute v : Datum) (g : Gruppenart) (n : Nat) (m : Mehrbedarf)
    (u : Option Datum) (z : Bool) (f : Gruppenform) (hf : f.ausgeschlossen = true) (hs : Datum.lt s modellBeginn = false)
    (hv : zaehlbar v = true) (j : Nat) :
    ueberschreitungZulaessig s g f n m = .nein ∧ anzeigeStand ⟨f, v, u, z, g, n, j⟩ heute = .unzulaessig :=
  ⟨by simp [ueberschreitungZulaessig, hs, hf], by simp [anzeigeStand, hv, hf]⟩

example : ueberschreitungZulaessig modellBeginn .kindergarten ⟨false, true, false⟩ 1 ⟨true, .ja, .ja, .ja⟩ = .nein ∧
    anzeigeStand ⟨⟨true, false, false⟩, ⟨2027, 3, 2⟩, none, true, .kindergarten, 1, 2026⟩ ⟨2027, 6, 1⟩ = .unzulaessig := by decide

/-- § 10 Abs 5 und 6: Anzeige vollständig am 2. März 2027 (Frist bis 2. Mai 2027, einem Sonntag, verschoben bis Montag,
3. Mai): Am 2. Mai läuft die Frist noch, am 3. Mai ist offen, ob sie abgelaufen ist, am 4. Mai gilt die Überschreitung als
genehmigt. Ein Untersagungsbescheid am 2. Mai wirkt, am 3. Mai ist es offen, am 4. Mai gilt die Fiktion. -/
theorem zweimonatsfrist_grenzen :
    let a : Anzeige := ⟨regelgruppe, ⟨2027, 3, 2⟩, none, false, .krippe, 1, 2026⟩
    anzeigeStand a ⟨2027, 5, 2⟩ = .schwebend ∧ anzeigeStand a ⟨2027, 5, 3⟩ = .offen ∧
    anzeigeStand a ⟨2027, 5, 4⟩ = .genehmigt ∧
    anzeigeStand { a with untersagungErlassen := some ⟨2027, 5, 2⟩ } ⟨2027, 6, 1⟩ = .untersagt ∧
    anzeigeStand { a with untersagungErlassen := some ⟨2027, 5, 3⟩ } ⟨2027, 6, 1⟩ = .offen ∧
    anzeigeStand { a with untersagungErlassen := some ⟨2027, 5, 4⟩ } ⟨2027, 6, 1⟩ = .genehmigt := by
  decide +kernel

/-- § 10 Abs 7: die Spannen beidseitig; ohne Genehmigung nie. -/
theorem kleingruppe_grenzen :
    kleingruppeZulaessig modellBeginn .kleinkinderkrippe 4 true .ja = .nein ∧
    kleingruppeZulaessig modellBeginn .kleinkinderkrippe 5 true .ja = .ja ∧
    kleingruppeZulaessig modellBeginn .kleinkinderkrippe 7 true .ja = .ja ∧
    kleingruppeZulaessig modellBeginn .kleinkinderkrippe 8 true .ja = .nein ∧
    kleingruppeZulaessig modellBeginn .kleinkindergartenOderKleinhort 9 true .ja = .ja ∧
    kleingruppeZulaessig modellBeginn .kleinkindergartenOderKleinhort 10 true .ja = .nein ∧
    kleingruppeZulaessig modellBeginn .kleinkindergartenOderKleinhort 6 false .ja = .nein ∧
    kleingruppeZulaessig modellBeginn .kleinkindergartenOderKleinhort 6 true .offen = .offen ∧
    kleingruppeZulaessig ⟨2022, 12, 31⟩ .kleinkinderkrippe 6 true .ja = .offen := by
  decide

example : teilungZulaessig modellBeginn .krippe true 480 20 = .ja ∧
    teilungZulaessig modellBeginn .integrationKrippe true 480 20 = .ja := by decide

end AustrianLawLean.TKBG.GruppenAusnahmen
