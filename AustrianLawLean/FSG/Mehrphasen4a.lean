import AustrianLawLean.FSG.Probezeit4
import AustrianLawLean.FSG.Stichtag

/-!
# Zweite Ausbildungsphase (§§ 4a bis 4c FSG): Wer muss, was bis wann, was bei Versäumnis

Nach dem ersten Führerschein der Klassen B, A1, A2 oder A folgen Perfektionsfahrten, Fahrsicherheitstraining und Gespräch. Wer sie versäumt, verlängert die Probezeit und verliert am Ende die
Lenkberechtigung. Alle Fristen laufen ab der Erteilung.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 4a FSG: `NOR40277422`, § 4b FSG: `NOR40277399`, § 4c FSG: `NOR40277400`, Gesetzesnummer `10012723`.

**Stichtage** (davor antwortet das Modell `offen`): § 4a Abs 1, 2, § 4b, § 4c Abs 2 und 3 für Erteilungen ab 19. Jänner 2013 (§ 43 Abs 19 FSG; Stand dieses Tages gelesen; für die Vorstufe A oder A, erteilt
früher, gilt nach § 41a Abs 8 das alte Recht); § 4a Abs 3 ab 1. Juli 2017 (ältester gelesener Stand mit diesem Wortlaut); § 4a Abs 6 zehn Jahre ab 1. September 2026 (§ 43 Abs 36 FSG).

Als Erteilung zählt nach § 13 Abs 1 FSG (`NOR40277339`) grundsätzlich der Tag der erfolgreich bestandenen praktischen Fahrprüfung („Mit der erfolgreichen Absolvierung der praktischen Fahrprüfung gilt die
Lenkberechtigung … als erteilt“, mit den Ausnahmen des Abs 7 und anderen dort genannten), nicht der Tag, an dem der Führerschein im Briefkasten liegt.

**Befund:** Wer zwischen Stichtag und Ende der viermonatigen Nachfrist nachholt, hat keine Folge; danach muss die Behörde die Stufen anordnen (`folgen_zeitleiste`). Eine Stufe außer der Reihe zählt nicht sicher
(`reihenfolge_und_abstand`).

§ 4a Abs 1 FSG (Auszug): „Anlässlich des erstmaligen Erwerbs einer Lenkberechtigung der Klassen A1, A2 oder A sowie anlässlich des erstmaligen Erwerbs einer Lenkberechtigung der Klasse B haben deren
Besitzer unbeschadet der Bestimmungen des § 4c Abs. 3 innerhalb des in § 4b Abs. 1 bis 3 vorgesehenen Zeitraumes eine zweite Ausbildungsphase zu durchlaufen. […]“

§ 4a Abs 3 FSG: „Der Besitzer einer Lenkberechtigung der in Abs. 1 genannten Klassen ist zur Absolvierung der zweiten Ausbildungsphase nicht verpflichtet, wenn er 1. seinen Wohnsitz (§ 5 Abs. 1 Z 1)
ins Ausland verlegt hat oder 2. innerhalb eines Jahres nach Erteilung der Lenkberechtigung sich nachweislich für mindestens sechs Monate zum Zweck des Besuches einer Schule oder Universität im Ausland
aufhält und zum Zeitpunkt einer etwaigen Wiederbegründung des Wohnsitzes (§ 5 Abs. 1 Z 1) oder des Aufenthaltes in Österreich der Erwerb der Lenkberechtigung länger als zwölf Monate zurückliegt.“

§ 4b Abs 1 FSG (Klasse B): „1. eine Perfektionsfahrt im Zeitraum von zwei bis vier Monaten nach dem Erwerb der Lenkberechtigung; 2. ein Fahrsicherheitstraining und ein verkehrspsychologisches
Gruppengespräch, das beides an einem Tag abzuhalten ist, im Zeitraum von drei bis neun Monaten nach dem Erwerb der Lenkberechtigung sowie 3. eine weitere Perfektionsfahrt im Zeitraum von sechs bis
zwölf Monaten nach dem Erwerb der Lenkberechtigung. […] Zwischen der Perfektionsfahrt gemäß Z 1 und der Perfektionsfahrt gemäß Z 3 hat ein Zeitraum von mindestens drei Monaten zu liegen.“

§ 4b Abs 3 FSG (Motorrad): Fahrsicherheitstraining, Gruppengespräch und Gefahrenwahrnehmungstraining an einem Tag „im Zeitraum von zwei bis zwölf Monaten“, eine Perfektionsfahrt „im Zeitraum von vier
bis 14 Monaten“ nach dem Erwerb; „Zwischen der Absolvierung der in Z 1 und 2 genannten Inhalte hat ein Zeitraum von mindestens zwei Monaten zu liegen.“

§ 4c Abs 2 FSG (Auszug): „Werden eine oder mehrere der in § 4b genannten Stufen unbeschadet der Bestimmungen des Abs. 3 nicht innerhalb von zwölf Monaten (14 Monaten im Fall der Klassen A1, A2 oder A)
nach Erteilung der Lenkberechtigung absolviert, ist der Führerscheinbesitzer … darüber zu verständigen. […] Werden die fehlenden Stufe(n) nicht innerhalb von vier Monaten nach Ablauf der im ersten Satz
genannten Fristen absolviert, hat die Behörde dem Betreffenden ausschließlich die Absolvierung dieser Stufe(n) anzuordnen. Mit der Anordnung … verlängert sich die Probezeit unter sinngemäßer Anwendung
der Bestimmungen des § 4 Abs. 3 dritter bis fünfter Satz. Kommt der Besitzer der Lenkberechtigung der Anordnung … nicht innerhalb von weiteren vier Monaten nach, ist gemäß § 24 Abs. 3 achter Satz
vorzugehen. Die Behörde kann auf Antrag für eine angemessene Zeit von der Entziehung der Lenkberechtigung absehen, wenn die betreffende Person besonders berücksichtigungswürdige Gründe nachweist …“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: VwGH (Rechtssätze zur Norm FSG 1997 § 4a: 2 Treffer, § 4b: 3, § 4c: 4), Landesverwaltungsgerichte (Suchwörter ‚Perfektionsfahrt‘: 81 Treffer,
‚Mehrphasenausbildung‘: 42).

* **VwGH 2012/11/0018** (20. März 2012, `ECLI:AT:VWGH:2012:2012110018.X01`): Die Behörde darf die fehlenden Stufen anordnen, sobald die Frist von zwölf Monaten und die Nachfrist von vier Monaten
  verstrichen sind; »Nach dem dritten Satz des § 4c Abs. 2 FSG 1997 kommt es nämlich auf eine ordnungsgemäße Verständigung iSd. ersten Satzes dieser Bestimmung nicht an.«
* **VwGH 2012/11/0018** (`ECLI:AT:VWGH:2012:2012110018.X02`): Das Risiko, das nur informierende Schreiben nicht zu erhalten, trägt der Betreffende.
* **VwGH Ra 2022/11/0021** (11. Februar 2022, `ECLI:AT:VWGH:2022:RA2022110021.L01`): Außer der viermonatigen Nachfrist sieht das Gesetz keine weitere Frist vor.
* **LVwG Niederösterreich AV-314/001-2022** (12. April 2022, `ECLI:AT:LVWGNI:2022:LVwG.AV.314.001.2022`): »Die in § 4b Abs 1 FSG festgelegten Fristen können nicht durch ein wie immer geartetes Ereignis
  erstreckt werden. Auf ein etwaiges Verschulden oder Nichtverschulden ist nicht abzustellen.«

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Zählt eine Stufe, die vor dem Beginn ihres Zeitraums absolviert wurde? Text und geprüfte Entscheidungen sagen es nicht: `offen`.
* Bezieht sich der Schlussteil des § 4a Abs 3 („zum Zeitpunkt einer etwaigen Wiederbegründung …“) auf beide Ziffern oder nur auf Z 2? Unterscheiden sich die Lesarten, ist die Befreiung `offen`.

## Annahmen

1. Monate zählen nach `Datum.plusMonate` (fehlt der Tag, gilt der letzte des Monats); die vier Monate nach zwölf Monaten werden an das Ende der zwölf Monate angehängt.
2. Die Zeiträume sind materielle Zeiträume; ob ihr Ende an einem freien Tag rückt, ist nicht geklärt (bis zur nächsten möglichen Verschiebung `offen`).
3. Die Verlängerung der Probezeit nach § 4c Abs 2 Satz 4 setzt voraus, dass es eine Probezeit gibt oder gab (`Probezeit4.nachAnordnung`).

## Nicht modelliert

* Die Führerscheingesetz-Durchführungsverordnung (§§ 13a ff: Dauer und Inhalt der Stufen) und das Gebührenrecht.
* Die Entziehung selbst (§ 24 Abs 3 achter Satz, siehe `FSG/Massnahmen24`) und die Gründe für das Absehen davon.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4a bis 4c FSG (zweite Ausbildungsphase: Pflicht, Stufen, Zeitfenster, Folgen) | `fenster_klasse_b`, `reihenfolge_und_abstand`, `zu_frueh_offen`, `abstand_perfektionsfahrten`, `befreiung_lesarten`, `folgen_zeitleiste`, `entzug_ueber_18_monate`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Mehrphasen4a

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.Grundlagen.MaterielleFrist (inFristVerschiebungOffen)
open AustrianLawLean.FSG.Probezeit4 (Zeitraum nachAnordnung probezeit)
open AustrianLawLean.FSG.Stichtag (seit)

/-! ## Stichtage -/

/-- § 43 Abs 19 FSG: §§ 4a bis 4c in der Fassung BGBl. I Nr. 61/2011 gelten seit diesem Tag; ihr Stand dieses Tages ist gelesen. -/
def stand2013 : Datum := ⟨2013, 1, 19⟩

/-- Ältester gelesener Stand mit dem heutigen § 4a Abs 3. -/
def standAbs3 : Datum := ⟨2017, 7, 1⟩

/-- § 43 Abs 36 FSG: § 4a Abs 6 in der Fassung BGBl. I Nr. 18/2026. -/
def standEignung : Datum := ⟨2026, 9, 1⟩

/-! ## Wer muss (§ 4a Abs 1 bis 3) -/

/-- Die drei Verläufe der zweiten Ausbildungsphase (§ 4b Abs 1 bis 3). -/
inductive Zweig where
  | b
  /-- Vorgezogene Lenkberechtigung der Klasse B (§ 19). -/
  | bVorgezogen
  /-- Klassen A1, A2 und A. -/
  | motorrad
  deriving DecidableEq, Repr

/-- § 4a Abs 1 und 2: Welche Verläufe sind zu durchlaufen, bei Erteilung am `erteilt`? `erstmalsB` und `erstmalsMotorrad` meinen den erstmaligen Erwerb durch Ausbildung in Österreich (die Motorradphase nur einmal,
    auch bei späterem A2 oder A); eine nur nach § 23 Abs 3 umgeschriebene Berechtigung zählt nicht dazu. Wer mit einer ausländischen Lenkberechtigung nach Österreich zuzieht, ist ausgenommen (auch bei
    Umschreibung). Ob die Ausnahme auch für einen späteren erstmaligen Erwerb einer anderen Klasse in Österreich gilt, sagt Abs 2 nicht (`none`); ebenso bei Erteilungen vor dem 19. Jänner 2013.
    * @key 10012723/p4a/abs1/satz1
    * @key 10012723/p4a/abs1/satz2
    * @key 10012723/p4a/abs1/satz3
    * @key 10012723/p4a/abs2 -/
def zweige (erteilt : Datum) (erstmalsB vorgezogeneB erstmalsMotorrad zuzugMitAuslandsberechtigung : Bool) : Option (List Zweig) :=
  if erteilt.lt stand2013 then none
  else if zuzugMitAuslandsberechtigung then (if erstmalsB || erstmalsMotorrad then none else some [])
  else some ((if erstmalsB then [if vorgezogeneB then .bVorgezogen else .b] else []) ++ (if erstmalsMotorrad then [.motorrad] else []))

/-- § 4a Abs 1 und 2 als Fälle: nur B, gleichzeitig A und B (beides), ein zweiter Motorradschein (keine weitere Phase, weil `erstmalsMotorrad` dann `false` ist), Zuzug ohne und mit späterem Ersterwerb. -/
theorem wer_muss :
    let t : Datum := ⟨2027, 1, 15⟩
    zweige t true false false false = some [.b] ∧ zweige t true false true false = some [.b, .motorrad] ∧ zweige t false false false false = some [] ∧
    zweige t true true false false = some [.bVorgezogen] ∧ zweige t false false false true = some [] ∧ zweige t false false true true = none ∧
    zweige t true false true true = none ∧ zweige ⟨2013, 1, 18⟩ true false false false = none ∧ zweige ⟨2013, 1, 19⟩ true false false false = some [.b] := by
  decide

/-- § 4a Abs 3: Ist die Person befreit? `auslandswohnsitz`: Z 1; `auslandsschule`: Die Voraussetzungen der Z 2 (innerhalb eines Jahres, mindestens sechs Monate) liegen vor; `rueckkehr`: Tag der Wiederbegründung von Wohnsitz
    oder Aufenthalt, falls es ihn gibt. Ob der Schlussteil auch für Z 1 gilt, ist nicht geklärt: Unterscheiden sich die beiden Lesarten, ist es `offen`. Bei Erteilung vor dem 1. Juli 2017 `offen`.
    * @key 10012723/p4a/abs3/satz1
    * @key 10012723/p4a/abs3/z1
    * @key 10012723/p4a/abs3/z2
    * @key 10012723/p4a/abs3/s1 -/
def befreitAbs3 (auslandswohnsitz auslandsschule : Bool) (erteilt : Datum) (rueckkehr : Option Datum) : Wertung :=
  let spaet := match rueckkehr with
    | none => true
    | some r => (erteilt.plusMonate 12).lt r
  let nurZ2 := auslandswohnsitz || (auslandsschule && spaet)
  let beide := (auslandswohnsitz || auslandsschule) && spaet
  seit standAbs3 erteilt (if nurZ2 == beide then Wertung.ofBool beide else .offen)

/-- Wegzug und Rückkehr nach mehr als zwölf Monaten: befreit; Rückkehr nach weniger: bei Z 1 `offen` (Lesartenfrage), bei Z 2 nicht befreit; ohne Wegzug und Schule nie; ohne Rückkehr befreit. -/
theorem befreiung_lesarten :
    befreitAbs3 true false ⟨2026, 1, 10⟩ (some ⟨2027, 1, 11⟩) = .ja ∧ befreitAbs3 true false ⟨2026, 1, 10⟩ (some ⟨2027, 1, 10⟩) = .offen ∧
    befreitAbs3 false true ⟨2026, 1, 10⟩ (some ⟨2027, 1, 11⟩) = .ja ∧ befreitAbs3 false true ⟨2026, 1, 10⟩ (some ⟨2027, 1, 10⟩) = .nein ∧
    befreitAbs3 false false ⟨2026, 1, 10⟩ (some ⟨2028, 1, 1⟩) = .nein ∧ befreitAbs3 true false ⟨2026, 1, 10⟩ none = .ja ∧
    befreitAbs3 true false ⟨2017, 6, 30⟩ none = .offen ∧ befreitAbs3 true false ⟨2017, 7, 1⟩ none = .ja := by
  decide

/-! ## Inhalte und Zeiträume (§ 4a Abs 4, § 4b Abs 1 bis 3) -/

/-- Die Bestandteile des Trainingstags (§ 4a Abs 4 Z 2). -/
inductive Inhalt where
  | fahrsicherheitstraining
  | gruppengespraech
  | gefahrenwahrnehmungstraining
  deriving DecidableEq, Repr

/-- § 4a Abs 4 Z 2: Der Trainingstag besteht aus Fahrsicherheitstraining und Gruppengespräch, bei Motorrädern zusätzlich aus dem Gefahrenwahrnehmungstraining.
    * @key 10012723/p4a/abs4/satz1
    * @key 10012723/p4a/abs4/z2/satz1
    * @key 10012723/p4a/abs4/z2/lita
    * @key 10012723/p4a/abs4/z2/litb -/
def trainingstag (z : Zweig) : List Inhalt :=
  [.fahrsicherheitstraining, .gruppengespraech] ++ (if z = .motorrad then [.gefahrenwahrnehmungstraining] else [])

theorem motorrad_mit_gefahrenwahrnehmung :
    .gefahrenwahrnehmungstraining ∈ trainingstag .motorrad ∧ .gefahrenwahrnehmungstraining ∉ trainingstag .b ∧ .gefahrenwahrnehmungstraining ∉ trainingstag .bVorgezogen := by
  decide

/-- Die Stufen der zweiten Ausbildungsphase. -/
inductive Stufe where
  /-- Erste Perfektionsfahrt (nur § 4b Abs 1 Z 1). -/
  | ersteFahrt
  /-- Trainingstag (Fahrsicherheitstraining mit Gespräch, § 4b Abs 1 Z 2, Abs 2 Z 1, Abs 3 Z 1). -/
  | training
  /-- Die letzte Perfektionsfahrt (§ 4b Abs 1 Z 3, Abs 2 Z 2, Abs 3 Z 2). -/
  | letzteFahrt
  deriving DecidableEq, Repr

/-- § 4b Abs 1 bis 3: die Stufen in der vorgeschriebenen Reihenfolge mit dem ersten und dem letzten Monat ihres Zeitraums nach der Erteilung. Die Monate gelten auch, wenn schon die jeweils andere Klasse (B
    oder Motorrad) vorhanden ist. Die Perfektionsfahrten finden auf öffentlichen Straßen statt (§ 4a Abs 4 Z 1).
    * @key 10012723/p4a/abs4/z1
    * @key 10012723/p4a/abs4/s1
    * @key 10012723/p4b/abs1/satz1
    * @key 10012723/p4b/abs1/z1
    * @key 10012723/p4b/abs1/z2
    * @key 10012723/p4b/abs1/z3
    * @key 10012723/p4b/abs1/s1/satz1
    * @key 10012723/p4b/abs2/satz1
    * @key 10012723/p4b/abs2/z1
    * @key 10012723/p4b/abs2/z2
    * @key 10012723/p4b/abs2/s1
    * @key 10012723/p4b/abs3/satz1
    * @key 10012723/p4b/abs3/z1
    * @key 10012723/p4b/abs3/z2
    * @key 10012723/p4b/abs3/s1/satz1 -/
def stufen : Zweig → List (Stufe × Nat × Nat)
  | .b => [(.ersteFahrt, 2, 4), (.training, 3, 9), (.letzteFahrt, 6, 12)]
  | .bVorgezogen => [(.training, 3, 9), (.letzteFahrt, 6, 12)]
  | .motorrad => [(.training, 2, 12), (.letzteFahrt, 4, 14)]

/-- Erster und letzter Tag des Zeitraums einer Stufe, ab der Erteilung. `none`, wenn der Zweig die Stufe nicht kennt. -/
def fenster (z : Zweig) (s : Stufe) (erteilt : Datum) : Option Zeitraum :=
  ((stufen z).find? (fun e => e.1 == s)).map (fun e => ⟨erteilt.plusMonate e.2.1, erteilt.plusMonate e.2.2⟩)

/-- Wie ein Tag zum Zeitraum der Stufe liegt. -/
inductive Lage where
  | zuFrueh
  | imZeitraum
  /-- Nach dem Zeitraum: Die Stufe ist nicht verfallen; die Folgen knüpfen nur an 12 (14) Monate an (§ 4c Abs 2). -/
  | danach
  deriving DecidableEq, Repr

/-- Lage des Tages `tag` zum Zeitraum der Stufe `s` (`none`, wenn der Zweig die Stufe nicht kennt). -/
def lage (z : Zweig) (s : Stufe) (erteilt tag : Datum) : Option Lage :=
  (fenster z s erteilt).map (fun f => if tag.lt f.von then .zuFrueh else if tag.le f.bis then .imZeitraum else .danach)

/-- Die Zeiträume der Klasse B bei Erteilung am 31. Jänner 2027: die erste Fahrt vom 31. März bis 31. Mai, die zweite vom 31. Juli 2027 bis 31. Jänner 2028 (mit Klemmregel). -/
theorem fenster_klasse_b :
    fenster .b .ersteFahrt ⟨2027, 1, 31⟩ = some ⟨⟨2027, 3, 31⟩, ⟨2027, 5, 31⟩⟩ ∧
    fenster .b .letzteFahrt ⟨2027, 1, 31⟩ = some ⟨⟨2027, 7, 31⟩, ⟨2028, 1, 31⟩⟩ ∧
    fenster .motorrad .training ⟨2026, 12, 31⟩ = some ⟨⟨2027, 2, 28⟩, ⟨2027, 12, 31⟩⟩ ∧
    lage .b .ersteFahrt ⟨2027, 1, 10⟩ ⟨2027, 3, 9⟩ = some .zuFrueh ∧ lage .b .ersteFahrt ⟨2027, 1, 10⟩ ⟨2027, 3, 10⟩ = some .imZeitraum ∧
    lage .b .ersteFahrt ⟨2027, 1, 10⟩ ⟨2027, 5, 11⟩ = some .danach ∧ lage .bVorgezogen .ersteFahrt ⟨2027, 1, 10⟩ ⟨2027, 3, 10⟩ = none := by
  decide

/-- § 4b Abs 1 und 3 Schlussteil: Mindestabstand in Monaten zwischen der früheren Stufe und der letzten Perfektionsfahrt: drei Monate zwischen den beiden Fahrten der Klasse B, zwei beim Motorrad zwischen Training und Fahrt.
    Für die vorgezogene B nennt Abs 2 keinen Abstand.
    * @key 10012723/p4b/abs1/s1/satz2
    * @key 10012723/p4b/abs3/s1/satz2 -/
def mindestabstand : Zweig → Stufe → Option (Stufe × Nat)
  | .b, .letzteFahrt => some (.ersteFahrt, 3)
  | .motorrad, .letzteFahrt => some (.training, 2)
  | _, _ => none

/-- Ist der Abstand zur früheren Stufe (am Tag `frueher`) eingehalten? Ohne vorgeschriebenen Abstand genügt die Reihenfolge (nicht vor dem früheren Tag). -/
def abstandEingehalten (z : Zweig) (s : Stufe) (frueher tag : Datum) : Bool :=
  match mindestabstand z s with
  | some (_, n) => (frueher.plusMonate n).le tag
  | none => frueher.le tag

/-- Drei Monate zwischen den Perfektionsfahrten und zwei beim Motorrad: am Grenztag erfüllt, einen Tag davor nicht. -/
theorem abstand_perfektionsfahrten :
    abstandEingehalten .b .letzteFahrt ⟨2027, 4, 1⟩ ⟨2027, 7, 1⟩ = true ∧ abstandEingehalten .b .letzteFahrt ⟨2027, 4, 1⟩ ⟨2027, 6, 30⟩ = false ∧
    abstandEingehalten .motorrad .letzteFahrt ⟨2027, 4, 1⟩ ⟨2027, 6, 1⟩ = true ∧ abstandEingehalten .motorrad .letzteFahrt ⟨2027, 4, 1⟩ ⟨2027, 5, 31⟩ = false ∧
    abstandEingehalten .bVorgezogen .letzteFahrt ⟨2027, 4, 1⟩ ⟨2027, 4, 1⟩ = true := by
  decide

/-- Liegen alle Tage vor und sind sie nicht später als der nächste (der letzte nicht später als `tag`)? -/
def inReihenfolge : List (Option Datum) → Datum → Bool
  | [], _ => true
  | none :: _, _ => false
  | some d :: rest, tag => d.le (((rest.filterMap id).head?).getD tag) && inReihenfolge rest tag

/-- Zählt die Stufe `s`, absolviert am `tag`, für § 4c? `frueher`: die Tage der früher absolvierten Stufen (§ 4b: „in der genannten Reihenfolge“). Vor dem Zeitraum, ohne oder mit einer später liegenden
    früheren Stufe oder ohne den Mindestabstand ist es nicht geklärt (`offen`), ebenso bei Erteilung vor dem 19. Jänner 2013; ein späterer Tag zählt, weil nur § 4c Folgen an die 12 (14) Monate knüpft.
    Kennt der Zweig die Stufe nicht, `nein`. -/
def zaehlt (z : Zweig) (s : Stufe) (erteilt tag : Datum) (frueher : List (Stufe × Datum)) : Wertung :=
  seit stand2013 erteilt (match lage z s erteilt tag with
    | none => .nein
    | some .zuFrueh => .offen
    | some _ =>
      if !inReihenfolge ((((stufen z).map Prod.fst).takeWhile (· != s)).map (fun e => frueher.lookup e)) tag then .offen
      else match mindestabstand z s with
        | none => .ja
        | some (e, _) =>
          match frueher.lookup e with
          | none => .offen
          | some v => if abstandEingehalten z s v tag then .ja else .offen)

/-- Eine Stufe vor ihrem Zeitraum: nicht geklärt; im Zeitraum in der Reihenfolge und mit Abstand: zählt. -/
theorem zu_frueh_offen :
    zaehlt .b .ersteFahrt ⟨2027, 1, 10⟩ ⟨2027, 2, 1⟩ [] = .offen ∧ zaehlt .b .ersteFahrt ⟨2027, 1, 10⟩ ⟨2027, 4, 1⟩ [] = .ja ∧
    zaehlt .b .ersteFahrt ⟨2013, 1, 18⟩ ⟨2013, 4, 1⟩ [] = .offen ∧ zaehlt .b .ersteFahrt ⟨2013, 1, 19⟩ ⟨2013, 4, 1⟩ [] = .ja := by
  decide

/-- § 4b: Das Training braucht die erste Fahrt davor, die letzte Fahrt beides in der Reihenfolge und mit drei Monaten Abstand zur ersten; bei der vorgezogenen B muss das Training vor der letzten Fahrt liegen.
    Fehlt eine Stufe oder liegt sie später, `offen`. -/
theorem reihenfolge_und_abstand :
    let e : Datum := ⟨2027, 1, 10⟩
    zaehlt .b .training e ⟨2027, 5, 1⟩ [] = .offen ∧ zaehlt .b .training e ⟨2027, 5, 1⟩ [(.ersteFahrt, ⟨2027, 6, 1⟩)] = .offen ∧
    zaehlt .b .training e ⟨2027, 5, 1⟩ [(.ersteFahrt, ⟨2027, 4, 1⟩)] = .ja ∧
    zaehlt .b .letzteFahrt e ⟨2027, 9, 1⟩ [(.ersteFahrt, ⟨2027, 4, 1⟩)] = .offen ∧
    zaehlt .b .letzteFahrt e ⟨2027, 9, 1⟩ [(.ersteFahrt, ⟨2027, 4, 1⟩), (.training, ⟨2027, 5, 1⟩)] = .ja ∧
    zaehlt .b .letzteFahrt e ⟨2027, 9, 1⟩ [(.ersteFahrt, ⟨2027, 5, 1⟩), (.training, ⟨2027, 4, 1⟩)] = .offen ∧
    zaehlt .b .letzteFahrt e ⟨2027, 9, 1⟩ [(.ersteFahrt, ⟨2027, 7, 1⟩), (.training, ⟨2027, 8, 1⟩)] = .offen ∧
    zaehlt .bVorgezogen .letzteFahrt e ⟨2027, 9, 1⟩ [] = .offen ∧ zaehlt .bVorgezogen .letzteFahrt e ⟨2027, 9, 1⟩ [(.training, ⟨2027, 5, 1⟩)] = .ja ∧
    zaehlt .motorrad .letzteFahrt e ⟨2027, 9, 1⟩ [(.training, ⟨2027, 5, 1⟩)] = .ja := by
  decide

/-! ## Folgen (§ 4c Abs 2 und 3) -/

/-- § 4c Abs 2 Satz 1: Bis hierher sind alle Stufen zu absolvieren (12 Monate, bei Motorrädern 14 Monate nach Erteilung).
    * @key 10012723/p4c/abs2/satz1 -/
def stichtag (z : Zweig) (erteilt : Datum) : Datum := erteilt.plusMonate (if z = .motorrad then 14 else 12)

/-- Das Ende der vier Monate Nachfrist nach dem Stichtag (§ 4c Abs 2 Satz 3). -/
def nachfristEnde (z : Zweig) (erteilt : Datum) : Datum := (stichtag z erteilt).plusMonate 4

/-- Wie es nach § 4c steht. -/
inductive Stand where
  /-- Stichtag nicht erreicht. -/
  | laeuft
  /-- Stufen fehlen nach dem Stichtag: Verständigung, Nachfrist läuft. -/
  | nachfrist
  /-- Stufen innerhalb von Stichtag und Nachfrist vollständig: keine Folge. -/
  | erledigt
  /-- Nach der Nachfrist: Die Behörde muss die fehlenden Stufen anordnen; damit verlängert sich die Probezeit. -/
  | anordnung
  /-- Erst nach der Nachfrist vollständig, ohne Anordnung: nicht geklärt. -/
  | offen
  deriving DecidableEq, Repr

/-- § 4c Abs 2: Stand am `heute`; `vollstaendig` ist der Tag, an dem die letzte Stufe absolviert wurde. Ein Wochenende am Ende der Zeiträume führt zu `offen`, ebenso eine Erteilung vor dem 19. Jänner 2013.
    * @key 10012723/p4c/abs2/satz3 -/
def stand (k : Fristkalender) (z : Zweig) (erteilt : Datum) (vollstaendig : Option Datum) (heute : Datum) : Stand :=
  let ende := nachfristEnde z erteilt
  if erteilt.lt stand2013 then .offen
  else match vollstaendig with
  | some d =>
    match inFristVerschiebungOffen k ende d with
    | .ja => .erledigt
    | _ => .offen
  | none =>
    if heute.le (stichtag z erteilt) then .laeuft
    else match inFristVerschiebungOffen k ende heute with
      | .ja => .nachfrist
      | .offen => .offen
      | .nein => .anordnung

/-- Zeitleiste für Klasse B, erteilt am 15. Jänner 2027: Stichtag 15. Jänner 2028, Nachfrist bis 15. Mai 2028 (ein Montag), danach Anordnung. Motorrad: Stichtag 15. März 2028. -/
theorem folgen_zeitleiste :
    stichtag .b ⟨2027, 1, 15⟩ = ⟨2028, 1, 15⟩ ∧ nachfristEnde .b ⟨2027, 1, 15⟩ = ⟨2028, 5, 15⟩ ∧ stichtag .motorrad ⟨2027, 1, 15⟩ = ⟨2028, 3, 15⟩ ∧
    stand argKalender .b ⟨2027, 1, 15⟩ none ⟨2028, 1, 15⟩ = .laeuft ∧ stand argKalender .b ⟨2027, 1, 15⟩ none ⟨2028, 1, 16⟩ = .nachfrist ∧
    stand argKalender .b ⟨2027, 1, 15⟩ none ⟨2028, 5, 15⟩ = .nachfrist ∧ stand argKalender .b ⟨2027, 1, 15⟩ none ⟨2028, 5, 16⟩ = .anordnung ∧
    stand argKalender .b ⟨2027, 1, 15⟩ (some ⟨2028, 4, 1⟩) ⟨2028, 7, 1⟩ = .erledigt ∧ stand argKalender .b ⟨2027, 1, 15⟩ (some ⟨2028, 7, 1⟩) ⟨2028, 7, 2⟩ = .offen ∧
    stand argKalender .b ⟨2013, 1, 18⟩ none ⟨2014, 1, 1⟩ = .offen ∧ stand argKalender .b ⟨2013, 1, 19⟩ none ⟨2014, 1, 1⟩ = .laeuft := by
  decide

/-- § 4c Abs 2 Satz 4: Mit der Anordnung verlängert sich die Probezeit sinngemäß nach § 4 Abs 3 (`Probezeit4.nachAnordnung`).
    * @key 10012723/p4c/abs2/satz4 -/
theorem anordnung_verlaengert_probezeit :
    nachAnordnung (probezeit ⟨2027, 1, 15⟩) ⟨2028, 6, 1⟩ = ⟨⟨2027, 1, 15⟩, ⟨2031, 1, 15⟩⟩ := by
  decide

/-- Das Ende der vier Monate nach der Anordnung (§ 4c Abs 2 Satz 5). -/
def anordnungsFristEnde (anordnung : Datum) : Datum := anordnung.plusMonate 4

/-- § 4c Abs 2 Satz 5: Ist der Anordnung nicht innerhalb weiterer vier Monate nachgekommen, ist nach § 24 Abs 3 achter Satz vorzugehen. `ja`: Die Voraussetzung dafür ist eingetreten. Bei Anordnung vor
    dem 19. Jänner 2013 `offen`.
    * @key 10012723/p4c/abs2/satz5 -/
def entziehungFaellig (k : Fristkalender) (anordnung : Datum) (absolviert : Option Datum) (heute : Datum) : Wertung :=
  seit stand2013 anordnung (match inFristVerschiebungOffen k (anordnungsFristEnde anordnung) (absolviert.getD heute) with
    | .ja => .nein
    | .offen => .offen
    | .nein => .ja)

/-- § 4c Abs 2 Satz 6: Die Behörde kann auf Antrag für eine angemessene Zeit von der Entziehung absehen, wenn besonders berücksichtigungswürdige Gründe nachgewiesen sind. Ermessen: `offen`, ohne Antrag oder
    Gründe `nein`.
    * @key 10012723/p4c/abs2/satz6 -/
def absehenMoeglich (antrag gruendeNachgewiesen : Bool) : Wertung :=
  if antrag && gruendeNachgewiesen then .offen else .nein

/-- Die Entziehung: angeordnet am 1. Juni 2028, vier Monate später (1. Oktober, ein Sonntag) offen bis zum nächsten Werktag, danach fällig; wer in der Zeit absolviert, ist nicht betroffen. Absehen nur mit Antrag
    und Gründen und nur nach Ermessen. -/
theorem entziehung_nach_anordnung :
    entziehungFaellig argKalender ⟨2028, 6, 1⟩ none ⟨2028, 9, 30⟩ = .nein ∧ entziehungFaellig argKalender ⟨2028, 6, 1⟩ none ⟨2028, 10, 2⟩ = .offen ∧
    entziehungFaellig argKalender ⟨2028, 6, 1⟩ none ⟨2028, 11, 1⟩ = .ja ∧ entziehungFaellig argKalender ⟨2028, 6, 1⟩ (some ⟨2028, 8, 1⟩) ⟨2028, 11, 1⟩ = .nein ∧
    entziehungFaellig argKalender ⟨2013, 1, 18⟩ none ⟨2014, 1, 1⟩ = .offen ∧ entziehungFaellig argKalender ⟨2013, 1, 19⟩ none ⟨2014, 1, 1⟩ = .ja ∧
    absehenMoeglich true true = .offen ∧ absehenMoeglich false true = .nein ∧ absehenMoeglich true false = .nein := by
  decide

/-- § 4c Abs 3: Ist die zweite Phase nach der Wiedererteilung am `wiedererteilung` zu durchlaufen? `ja` nach einer Entziehung von mehr als 18 Monaten, wenn sie nicht bei der Ersterteilung absolviert wurde;
    `nein`, wenn sie dort absolviert wurde; bei höchstens 18 Monaten begründet Abs 3 die Pflicht nicht und sagt dazu nichts (`offen`). Vor dem 19. Jänner 2013 `offen`.
    * @key 10012723/p4c/abs3 -/
def nachholenNachWiedererteilung (wiedererteilung : Datum) (entziehungMonate : Nat) (schonAbsolviert : Bool) : Wertung :=
  seit stand2013 wiedererteilung (if schonAbsolviert then .nein else if 18 < entziehungMonate then .ja else .offen)

/-- Bei 18 Monaten `offen`, bei 19 ja; wer schon absolviert hat, nein. -/
theorem entzug_ueber_18_monate :
    let t : Datum := ⟨2027, 1, 15⟩
    nachholenNachWiedererteilung t 18 false = .offen ∧ nachholenNachWiedererteilung t 19 false = .ja ∧ nachholenNachWiedererteilung t 30 true = .nein ∧
    nachholenNachWiedererteilung ⟨2013, 1, 18⟩ 30 false = .offen ∧ nachholenNachWiedererteilung ⟨2013, 1, 19⟩ 30 false = .ja := by
  decide

/-! ## Durchführende Stellen (§ 4a Abs 5 und 6) -/

/-- Wer die Ausbildung durchführen will. -/
inductive Stelle where
  | fahrschule
  /-- Verein von Kraftfahrzeugbesitzern. -/
  | verein (imKraftfahrbeirat : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- § 4a Abs 5 Satz 1 und 2: Perfektionsfahrten halten Fahrschulen ab; für die Motorradklassen auch Vereine, die im Kraftfahrbeirat vertreten sind.
    * @key 10012723/p4a/abs5/satz1
    * @key 10012723/p4a/abs5/satz2 -/
def darfPerfektionsfahrten (s : Stelle) (motorradklassen : Bool) : Bool :=
  match s with
  | .fahrschule => true
  | .verein b => b && motorradklassen
  | .sonstige => false

/-- § 4a Abs 6 Satz 2: Zum Fahrsicherheitstraining befugt sind Vereine im Kraftfahrbeirat und Fahrschulen; beide müssen über die erforderlichen Voraussetzungen verfügen (Eignung durch die Kommission).
    * @key 10012723/p4a/abs6/satz2
    * @key 10012723/p4a/abs6/z1
    * @key 10012723/p4a/abs6/z2
    * @key 10012723/p4a/abs6/s1/satz1 -/
def darfSicherheitstraining (s : Stelle) (voraussetzungen : Bool) : Bool :=
  voraussetzungen && match s with
    | .fahrschule => true
    | .verein b => b
    | .sonstige => false

theorem durchfuehrende :
    darfPerfektionsfahrten (.verein true) true = true ∧ darfPerfektionsfahrten (.verein true) false = false ∧ darfPerfektionsfahrten (.verein false) true = false ∧
    darfPerfektionsfahrten .fahrschule false = true ∧ darfSicherheitstraining .fahrschule true = true ∧ darfSicherheitstraining .fahrschule false = false ∧
    darfSicherheitstraining (.verein false) true = false := by
  decide

/-- § 4a Abs 6 Schlussteil Satz 3 und 5: Die Eignung wird für zehn Jahre festgestellt; danach entscheidet die Kommission neu. `none` für Feststellungen vor dem 1. September 2026 (die Zehnjahresfrist gab es im
    gelesenen früheren Stand nicht).
    * @key 10012723/p4a/abs6/s1/satz3
    * @key 10012723/p4a/abs6/s1/satz5 -/
def eignungBis (festgestellt : Datum) : Option Datum := if festgestellt.lt standEignung then none else some (festgestellt.plusJahre 10)

theorem eignung_zehn_jahre : eignungBis ⟨2027, 2, 1⟩ = some ⟨2037, 2, 1⟩ ∧ eignungBis ⟨2026, 8, 31⟩ = none ∧ eignungBis ⟨2026, 9, 1⟩ = some ⟨2036, 9, 1⟩ := by decide

/-- § 4a Abs 6 Schlussteil Satz 7: Entscheidet die Kommission nicht innerhalb von sechs Monaten nach dem Ansuchen (oder verneint sie die Voraussetzungen), kann der Betreffende eine Entscheidung der Behörde
    verlangen. `verneint`: Die Kommission hat die Voraussetzungen verneint.
    * @key 10012723/p4a/abs6/s1/satz7 -/
def behoerdeAnrufbar (k : Fristkalender) (verneint : Bool) (ansuchen heute : Datum) (entschieden : Bool) : Wertung :=
  if verneint then .ja
  else if entschieden then .nein
  else match inFristVerschiebungOffen k (ansuchen.plusMonate 6) heute with
    | .ja => .nein
    | .offen => .offen
    | .nein => .ja

theorem kommission_sechs_monate :
    behoerdeAnrufbar argKalender false ⟨2027, 1, 11⟩ ⟨2027, 7, 11⟩ false = .nein ∧ behoerdeAnrufbar argKalender false ⟨2027, 1, 11⟩ ⟨2027, 7, 12⟩ false = .offen ∧ behoerdeAnrufbar argKalender false ⟨2027, 1, 11⟩ ⟨2027, 9, 1⟩ false = .ja ∧
    behoerdeAnrufbar argKalender true ⟨2027, 1, 11⟩ ⟨2027, 1, 12⟩ false = .ja := by
  decide

/-- § 4a Abs 4 Z 2 und § 4b Abs 1 bis 3: der Trainingstag, die Stufen mit ihren Monaten und die Mindestabstände im Ganzen. -/
theorem stufen_im_ganzen :
    trainingstag .b = [.fahrsicherheitstraining, .gruppengespraech] ∧
    trainingstag .motorrad = [.fahrsicherheitstraining, .gruppengespraech, .gefahrenwahrnehmungstraining] ∧
    stufen .b = [(.ersteFahrt, 2, 4), (.training, 3, 9), (.letzteFahrt, 6, 12)] ∧
    stufen .bVorgezogen = [(.training, 3, 9), (.letzteFahrt, 6, 12)] ∧
    stufen .motorrad = [(.training, 2, 12), (.letzteFahrt, 4, 14)] ∧
    mindestabstand .b .letzteFahrt = some (.ersteFahrt, 3) ∧ mindestabstand .motorrad .letzteFahrt = some (.training, 2) := by
  decide

/-- Ränder: eine Stufe, die der Zweig nicht kennt, zählt nicht; wer keine Fahrschule und kein Verein ist, darf nichts davon; nach einer Entscheidung der Kommission ohne Verneinung gibt es keine Anrufung. -/
theorem raender_stufen_und_stellen :
    zaehlt .bVorgezogen .ersteFahrt ⟨2027, 1, 10⟩ ⟨2027, 4, 1⟩ [] = .nein ∧
    darfPerfektionsfahrten .sonstige true = false ∧ darfSicherheitstraining .sonstige true = false ∧
    behoerdeAnrufbar argKalender false ⟨2027, 1, 11⟩ ⟨2027, 9, 1⟩ true = .nein := by
  decide

/-! ## Nicht gerechnet

@nicht-modelliert 10012723/p4a/abs5/satz3: Persönliche Befugnis der Fahrlehrer und Instruktoren (Berufsberechtigung, nicht gerechnet)
@nicht-modelliert 10012723/p4a/abs5/satz4: Aufzeichnungspflicht der Stelle
@nicht-modelliert 10012723/p4a/abs5/satz5: Die Perfektionsfahrt umfasst Fahrt und Gespräch (Inhalt, keine Rechnung)
@nicht-modelliert 10012723/p4a/abs5/z1: Inhalt der Perfektionsfahrt
@nicht-modelliert 10012723/p4a/abs5/z2: Inhalt der Perfektionsfahrt
@nicht-modelliert 10012723/p4a/abs5/s1/satz1: Die Perfektionsfahrt gilt als Ausbildungsfahrt
@nicht-modelliert 10012723/p4a/abs5/s1/satz2: Durchführung auch ohne gültige Lenkberechtigung zulässig
@nicht-modelliert 10012723/p4a/abs6/satz1: Leitung durch einen besonders geeigneten Instruktor (Eignung Wertung der Kommission)
@nicht-modelliert 10012723/p4a/abs6/s1/satz2: Geeignetes Übungsgelände
@nicht-modelliert 10012723/p4a/abs6/s1/satz4: Bestellung der Kommission durch den Bundesminister für fünf Jahre
@nicht-modelliert 10012723/p4a/abs6/s1/satz6: Dokumentationspflicht der Kommission
@nicht-modelliert 10012723/p4a/abs6/s1/satz8: Verfahren der Behörde
@nicht-modelliert 10012723/p4a/abs6/s1/satz9: Verfahren der Kommission
@nicht-modelliert 10012723/p4a/abs6/s1/satz10: Bescheid der Behörde bei Ablehnung
@nicht-modelliert 10012723/p4a/abs6/s1/satz11: Aufwandersatz (Höhe durch Verordnung)
@nicht-modelliert 10012723/p4a/abs6a/satz1: Kontrollen der Kommission (Verfahren)
@nicht-modelliert 10012723/p4a/abs6a/satz2: Mitwirkungspflicht der Stelle
@nicht-modelliert 10012723/p4a/abs6a/satz3: Widerruf der Berechtigung (Verfahren)
@nicht-modelliert 10012723/p4a/abs6b/satz1: Frist zur Mängelbehebung (Ermessen über die Länge)
@nicht-modelliert 10012723/p4a/abs6b/satz2: Meldung an die Behörde
@nicht-modelliert 10012723/p4a/abs6b/satz3: Untersagung mit Bescheid (gegebenenfalls)
@nicht-modelliert 10012723/p4a/abs6b/satz4: gleiche Vorgangsweise bei gravierenden Missständen
@nicht-modelliert 10012723/p4a/abs6c: Weisungsbindung der Kommission
@nicht-modelliert 10012723/p4a/abs7: Leitung durch besonders ausgebildete Psychologen (Eignung)
@nicht-modelliert 10012723/p4b/abs4/satz1: Verordnungsermächtigung, Liste in den Z 1 bis 6
@nicht-modelliert 10012723/p4b/abs4/z1: Verordnungsermächtigung
@nicht-modelliert 10012723/p4b/abs4/z2: Verordnungsermächtigung
@nicht-modelliert 10012723/p4b/abs4/z3: Verordnungsermächtigung
@nicht-modelliert 10012723/p4b/abs4/z4: Verordnungsermächtigung
@nicht-modelliert 10012723/p4b/abs4/z5: Verordnungsermächtigung
@nicht-modelliert 10012723/p4b/abs4/z6: Verordnungsermächtigung
@nicht-modelliert 10012723/p4c/abs1/satz1: Eintragung und Bestätigung durch die durchführende Stelle (Verfahren; im RIS fehlt hier ein Wort, siehe `site/ris-abweichungen/`)
@nicht-modelliert 10012723/p4c/abs1/satz2: Anbindung der Stellen an das Führerscheinregister
@nicht-modelliert 10012723/p4c/abs2/satz2: Inhalt des Verständigungsschreibens (Information, VwGH 2012/11/0018)
@nicht-modelliert 10012723/p4c/abs2/satz7: Abtretung des Verfahrens bei Wohnsitzverlegung
-/

end AustrianLawLean.FSG.Mehrphasen4a
