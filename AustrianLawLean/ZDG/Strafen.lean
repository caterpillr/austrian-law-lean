import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Strafbestimmungen des Zivildienstgesetzes (§§ 58 bis 70 ZDG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, Gesetzesnummer `10005603`. ZDG § 22 (`NOR40263253`), § 70 (`NOR40154840`), § 58 (`NOR40122103`), § 59 (`NOR12061683`),
§ 60 (`NOR40154839`), § 61 (`NOR40122105`), § 62 (`NOR40021223`), § 63 (`NOR40021224`), § 64 (`NOR40021229`), § 65 (`NOR40021231`),
§ 66 (`NOR40122106`), § 67 (`NOR40021233`), § 68 (`NOR40021234`).

Zitate:
* **§ 58 Abs 1 ZDG:** „Wer der Zuweisung zu einer Einrichtung (§ 8 Abs. 1 und § 21 Abs. 1 letzter Satz) nicht Folge leistet und durch sein
  Verhalten eindeutig erkennen läßt, daß er sich dem Zivildienst für immer zu entziehen sucht, ist mit Freiheitsstrafe bis zu einem Jahr zu
  bestrafen.“ **Abs 1a:** „Ebenso ist zu bestrafen, wer als Zivildienstpflichtiger zumindest dreimal rechtskräftig wegen einer
  Verwaltungsübertretung nach den §§ 60 bis 63 bestraft wurde und einer neuerlichen Zuweisung nicht Folge leistet.“ **Abs 3:** „Wer sich jedoch
  ohne Beziehung auf einen Einsatz bei einem außerordentlichen Notstand das erste Mal gemäß Abs. 1 und 2 dem Zivildienst für immer zu entziehen
  gesucht hat, sich binnen sechs Wochen aus freien Stücken stellt und bereit ist, seine Zivildienstpflicht zu erfüllen, wird im Falle des Abs. 1
  nach § 60, im Falle des Abs. 2 nach § 61 bestraft.“
* **§ 59 Abs 1 ZDG:** „Wer sich durch Herbeiführung seiner gänzlichen oder teilweisen Dienstuntauglichkeit dem Zivildienst für immer oder dem
  Einsatz bei einem außerordentlichen Notstand zu entziehen sucht, ist mit Freiheitsstrafe bis zu sechs Monaten zu bestrafen.“
* **§ 60 ZDG:** „Wer der Zuweisung zu einer Einrichtung im Rahmen des ordentlichen Zivildienstes länger als 30 Tage oder der Zuweisung im Rahmen
  des außerordentlichen Zivildienstes länger als acht Tage nicht Folge leistet, begeht, sofern das Verhalten nicht den Tatbestand einer in die
  Zuständigkeit der ordentlichen Gerichte fallenden strafbaren Handlung bildet, eine Verwaltungsübertretung und ist hiefür von der
  Bezirksverwaltungsbehörde mit Geldstrafe bis zu 2 180 Euro, im Falle der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu sechs Wochen,
  oder mit Freiheitsstrafe bis zu sechs Wochen zu bestrafen.“
* **§ 61 ZDG:** „Wer vorsätzlich den ihm zugewiesenen Dienst verläßt oder ihm fernbleibt und sich dadurch wenigstens fahrlässig dem Dienst für
  länger als 30 Tage entzieht“ … „Überwiegen erschwerende Umstände beträchtlich, so kann auch neben einer Freiheitsstrafe eine Geldstrafe
  verhängt werden.“
* **§ 63 ZDG:** „Wer vorsätzlich der Zuweisung zu einer Einrichtung nicht Folge leistet, den ihm zugewiesenen Dienst verläßt oder ihm
  fernbleibt oder sich auf die in den §§ 61 oder 62 angeführte Weise dem Zivildienst zu entziehen sucht, begeht, sofern nicht die Tatbestände der
  §§ 58 bis 62 vorliegen, eine Verwaltungsübertretung und ist hiefür von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 1 450 Euro, im
  Falle der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu vier Wochen zu bestrafen.“
* **§ 64 Abs 2 ZDG:** „Eine Handlung nach Abs. 1 bleibt straflos, wenn die Weisung 1. die Menschenwürde verletzt, 2. von einer unzuständigen
  Person oder Stelle ausgegangen ist, 3. durch eine andere Weisung unwirksam geworden ist, 4. durch eine Änderung der Verhältnisse überholt ist
  und deshalb ihre Befolgung die Gefahr eines erheblichen Nachteiles für den Zweck des Einsatzes herbeiführen würde, 5. in keiner Beziehung zum
  Zivildienst steht oder 6. die Begehung einer gerichtlich strafbaren Handlung anordnet.“
* **§§ 64 Abs 1, 65 bis 68 ZDG:** Geldstrafen bis 1 450 Euro (§ 64 Abs 1, § 68 Abs 1), 360 Euro (§ 65, § 68 Abs 2), 700 Euro (§ 66),
  1 090 Euro (§ 67), Ersatzfreiheitsstrafe bis vier bzw. zwei Wochen; § 68 Abs 3: „Abs. 1 und 2 sind nicht anzuwenden, wenn die
  Zuwiderhandlung von einem Organ des Bundes, eines Landes, einer Gemeinde oder eines Gemeindeverbandes begangen wurde.“

* **§ 59 Abs 2 ZDG:** „Ebenso ist zu bestrafen, wer sich durch grobe Täuschung über Tatsachen, insbesondere durch Vortäuschen gänzlicher
  oder teilweiser Dienstuntauglichkeit, dem Zivildienst für immer oder dem Einsatz bei einem außerordentlichen Notstand zu entziehen sucht.“
* **§ 62 Abs 1 Satz 1 ZDG:** „Wer in der Absicht, sich dem Zivildienst zu entziehen, vorsätzlich seine gänzliche oder teilweise
  Dienstuntauglichkeit herbeiführt, begeht, wenn er sich dadurch wenigstens fahrlässig seinem Dienst für länger als 30 Tage entzieht und
  sofern nicht der Tatbestand des § 59 Abs. 1 vorliegt, eine Verwaltungsübertretung und ist hiefür von der Bezirksverwaltungsbehörde mit
  Geldstrafe bis zu 2 180 Euro, im Falle der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu sechs Wochen, oder mit Freiheitsstrafe bis
  zu sechs Wochen zu bestrafen.“
* **§ 62 Abs 2 Satz 1 ZDG:** „Wer sich durch grobe Täuschung über Tatsachen, insbesondere durch Vortäuschen gänzlicher oder teilweiser
  Dienstuntauglichkeit, wenigstens fahrlässig seinem Zivildienst für länger als 30 Tage entzieht, begeht, sofern nicht der Tatbestand des §
  59 Abs. 2 vorliegt, eine Verwaltungsübertretung und ist hiefür von der Bezirksverwaltungsbehörde mit Geldstrafe bis zu 2 180 Euro, im
  Falle der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu sechs Wochen, oder mit Freiheitsstrafe bis zu sechs Wochen zu bestrafen.“
* **§ 22 Abs 2 Satz 3 ZDG:** „Er darf die Befolgung einer Weisung nur dann ablehnen, wenn die Weisung von einem unzuständigen Organ erteilt
  wurde oder die Befolgung gegen strafgesetzliche Vorschriften verstoßen würde.“
* **§ 70 ZDG:** „Eine Verwaltungsübertretung nach den §§ 60 bis 68 liegt nicht vor, wenn die Tat den Tatbestand einer in die Zuständigkeit der
  ordentlichen Gerichte fallenden strafbaren Handlung bildet oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Verwaltungsstrafrahmen gelten in Euro seit 1. Jänner 2002 (§ 76c Abs 19). Bis 31. Oktober 2010 war § 60 gerichtlich strafbar (bis sechs
Monate oder 360 Tagsätze, `NOR12064630`), § 58 hatte keinen Abs 1a (`NOR12061682`) und § 66 drohte nur 360 Euro an (`NOR40021232`); die
Funktionen geben dort `none` bzw. den alten Rahmen. § 61 stand in `NOR40021222` gleich. Für eine Tat gilt nach § 1 VStG grundsätzlich das
Recht der Tatzeit.

## Rechtsprechung

* VwGH 23. 4. 1991, 90/11/0185 (ECLI:AT:VWGH:1991:1990110185.X01): Eine Weisung im Sinn des § 22 Abs 2 ZDG ist ein Befehl, der eine dem
  Zivildienst entsprechende Dienstleistung erwirken soll.

Abgefragt beim VwGH (nur Rechtssätze): „ZDG 1986 §60“ (0 Treffer), „§64“ (1); beim OGH (Rechtssätze): „ZDG 1986 §58“ (0 Treffer). Nicht
abgefragt: Entscheidungstexte der Verwaltungsgerichte.

## Befunde

* **Die Grenze liegt beim 31. Tag (`nichtfolge_grenze`).** Erst „länger als 30 Tage“ (außerordentlich: länger als acht) erfüllt § 60; bis dahin
  bleibt bei Vorsatz der Auffangtatbestand des § 63.
* **Gerichtlich geht vor Verwaltung (`gericht_verdraengt_verwaltung`).** Wer sich für immer entziehen will, fällt nicht unter § 60, außer bei tätiger Reue.
* **Nach dem Wortlaut braucht § 62 Abs 2 keine Absicht (`untauglichkeit_grenze`).** Abs 1 verlangt Absicht und Vorsatz, Abs 2 nur, dass er
  sich durch grobe Täuschung wenigstens fahrlässig länger als 30 Tage entzieht.
* **Tätige Reue (`reue_fuehrt_zu_60`).** Wer sich beim ersten Mal ohne Notstandsbezug freiwillig binnen sechs Wochen stellt und bereit ist, den Dienst zu
  leisten, wird nach § 60 (im Fall des § 58 Abs 2 nach § 61) bestraft, nicht vom Gericht.

* **Ablehnen ist enger als Straflosigkeit (`straflos_weiter_als_ablehnen`).** § 22 Abs 2 Satz 3 erlaubt das Ablehnen einer Weisung nur
  bei Unzuständigkeit oder Strafgesetzwidrigkeit (ob dazu auch Verwaltungsstrafrecht zählt, ist offen); § 64 Abs 2 nennt weitere Gründe (etwa die Verletzung der
  Menschenwürde), aus denen das Nichtbefolgen straflos bleibt. Ob eine Weisung ohne jeden Bezug zum Zivildienst abgelehnt werden darf, ist offen. Was
  das für die übrigen Folgen (etwa nach Abschnitt X) heißt, sagt das Modell nicht.

## Nicht modelliert

* Verjährung, Strafbemessung und das allgemeine Verwaltungsstrafrecht (§ 5 VStG: Verschulden, § 19, §§ 31, 32); für §§ 60 und 65 bis 68 nimmt
  das Modell das Verschulden als gegeben an (Lesart).
* Die Strafsätze der §§ 58, 59 bei jugendlichen Tätern (JGG), § 69a und folgende.
* § 70 für die §§ 64 bis 68 (dort keine Ergebnisfunktion zum Kürzen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 58 bis 68, 70 und § 22 Abs 2 ZDG | `nichtfolge_grenze`, `gericht_verdraengt_verwaltung`, `reue_fuehrt_zu_60`, `weisung_straflos_gdw`

namespace AustrianLawLean.ZDG.Strafen

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Fristende
open Grundlagen.Wertung (Wertung)

/-! ## Nichtbefolgen der Zuweisung (§§ 58, 60, 63) -/

/-- Ordentlicher oder außerordentlicher Zivildienst. -/
inductive Art where
  /-- Ordentlicher Zivildienst: Schwelle 30 Tage. -/
  | ordentlich
  /-- Außerordentlicher Zivildienst: Schwelle acht Tage. -/
  | ausserordentlich
  deriving DecidableEq, Repr

/-- § 60: die Schwelle der Tage, die überschritten sein muss. -/
def schwelle : Art → Nat
  | .ordentlich => 30
  | .ausserordentlich => 8

/-- Welche Bestimmung greift. -/
inductive Tatbestand where
  /-- § 58 (gerichtlich strafbar). -/
  | gericht58
  /-- § 60 (Verwaltungsübertretung). -/
  | verwaltung60
  /-- § 63 (Auffangtatbestand). -/
  | verwaltung63
  /-- Keiner der genannten Tatbestände. -/
  | keiner
  /-- Hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- Sachverhalt der Nichtbefolgung einer Zuweisung. -/
structure Nichtfolge where
  /-- Ordentlich oder außerordentlich. -/
  art : Art
  /-- Dauer der Nichtbefolgung in Tagen. -/
  tage : Nat
  /-- § 58 Abs 1: Das Verhalten lässt eindeutig erkennen, dass er sich dem Zivildienst für immer zu entziehen sucht (Wertung). -/
  fuerImmer : Wertung
  /-- § 58 Abs 1a: Zahl der rechtskräftigen Bestrafungen nach §§ 60 bis 63, nach denen er einer neuen Zuweisung nicht folgt. -/
  vorstrafen : Nat
  /-- § 63: Vorsatz. -/
  vorsaetzlich : Wertung

/-- §§ 58 Abs 1a, 60 und 63 in der heutigen Gestalt gelten seit dem 1. November 2010: davor war § 60 gerichtlich strafbar (bis sechs Monate,
    `NOR12064630`) und § 58 kannte keinen Abs 1a (`NOR12061682`). -/
def abNovelle2010 : Datum := ⟨2010, 11, 1⟩

/-- §§ 58 Abs 1 und 1a, 60 und 63: Welche Bestimmung greift? Alle setzen voraus, dass der Zuweisung nicht Folge geleistet wird (`tage`
    größer null). Zuerst das Gericht (§ 60 ist nachrangig; § 58 Abs 1a verlangt Vorsatz, § 7 Abs 1 StGB), dann § 60 bei Überschreiten der
    Schwelle, sonst § 63 bei Vorsatz. Ist offen, ob er sich für immer entziehen will, bleibt das Ergebnis offen.
    @key 10005603/p58/abs1a
    @key 10005603/p58/abs1
    @key 10005603/p63 -/
def einordnen (n : Nichtfolge) : Tatbestand :=
  if n.tage = 0 then .keiner
  else if n.fuerImmer = .ja ∨ (3 ≤ n.vorstrafen ∧ n.vorsaetzlich = .ja) then .gericht58
  else if n.fuerImmer = .offen ∨ (3 ≤ n.vorstrafen ∧ n.vorsaetzlich = .offen) then .offen
  else if schwelle n.art < n.tage then .verwaltung60
  else match n.vorsaetzlich with
    | .ja => .verwaltung63
    | .nein => .keiner
    | .offen => .offen

/-- Die Einordnung für eine Tat am Tag `tat`; vor dem 1. November 2010 `none`.
    @key 10005603/p60 -/
def nichtfolge (tat : Datum) (n : Nichtfolge) : Option Tatbestand :=
  if Datum.lt tat abNovelle2010 then none else some (einordnen n)

/-- Muster: ordentlicher Dienst, keine Absicht, vorsätzlich. -/
def musterNichtfolge (tage : Nat) : Nichtfolge :=
  { art := .ordentlich, tage := tage, fuerImmer := .nein, vorstrafen := 0, vorsaetzlich := .ja }

/-- Befund: Bis 30 Tage der Auffangtatbestand, ab 31 Tagen § 60; außerordentlich entsprechend bei acht und neun Tagen. -/
theorem nichtfolge_grenze :
    einordnen (musterNichtfolge 30) = .verwaltung63 ∧ einordnen (musterNichtfolge 31) = .verwaltung60 ∧
    einordnen { musterNichtfolge 8 with art := .ausserordentlich } = .verwaltung63 ∧
    einordnen { musterNichtfolge 9 with art := .ausserordentlich } = .verwaltung60 := by
  decide

/-- Befund: Wer nicht Folge leistet und sich für immer entziehen will, fällt unter das Gericht, gleich wie lange er ausbleibt. -/
theorem gericht_verdraengt_verwaltung (n : Nichtfolge) (h : n.fuerImmer = .ja) (ht : n.tage ≠ 0) : einordnen n = .gericht58 := by
  simp [einordnen, h, ht]

/-- Beispiele: drei Vorstrafen und eine neue Nichtbefolgung: Gericht, auch ohne Absicht; zwei nicht; ohne Vorsatz bei kurzer Dauer keiner;
    offene Absicht bleibt offen; am 31. Oktober 2010 nicht entschieden. -/
example :
    einordnen { musterNichtfolge 5 with vorstrafen := 3 } = .gericht58 ∧
    einordnen { musterNichtfolge 5 with vorstrafen := 2 } = .verwaltung63 ∧
    einordnen { musterNichtfolge 5 with vorsaetzlich := .nein } = .keiner ∧
    einordnen { musterNichtfolge 5 with vorsaetzlich := .offen } = .offen ∧
    einordnen { musterNichtfolge 45 with fuerImmer := .offen } = .offen ∧
    einordnen (musterNichtfolge 0) = .keiner ∧ einordnen { musterNichtfolge 0 with vorstrafen := 3 } = .keiner ∧
    einordnen { musterNichtfolge 0 with fuerImmer := .ja } = .keiner ∧
    einordnen { musterNichtfolge 5 with vorstrafen := 3, vorsaetzlich := .nein } = .keiner ∧
    einordnen { musterNichtfolge 5 with vorstrafen := 3, vorsaetzlich := .offen } = .offen ∧
    nichtfolge ⟨2010, 10, 31⟩ (musterNichtfolge 31) = none ∧ nichtfolge ⟨2010, 11, 1⟩ (musterNichtfolge 31) = some .verwaltung60 := by
  decide

/-! ## Subsidiarität (§ 70) -/

/-- § 70: Keine Verwaltungsübertretung nach den §§ 60 bis 68, wenn die Tat (`andereStrafe`) den Tatbestand einer gerichtlich strafbaren
    Handlung bildet oder nach anderen Verwaltungsstrafbestimmungen mit strengerer Strafe bedroht ist. Die gerichtliche Einordnung bleibt.
    @key 10005603/p70 -/
def nachSubsidiaritaet (andereStrafe : Bool) (t : Tatbestand) : Tatbestand :=
  match t with
  | .verwaltung60 | .verwaltung63 => if andereStrafe then .keiner else t
  | t => t

/-- Befund: Die Zuordnung zum Gericht und eine offene Antwort berührt § 70 nicht; die Übertretungen entfallen. -/
theorem subsidiaritaet_nur_verwaltung :
    nachSubsidiaritaet true .gericht58 = .gericht58 ∧ nachSubsidiaritaet true .offen = .offen ∧
    nachSubsidiaritaet true .verwaltung60 = .keiner ∧ nachSubsidiaritaet true .verwaltung63 = .keiner ∧
    nachSubsidiaritaet false .verwaltung60 = .verwaltung60 ∧ nachSubsidiaritaet false .verwaltung63 = .verwaltung63 := by
  decide

/-! ## Verlassen und Fernbleiben (§§ 58 Abs 2, 61, 63) -/

/-- §§ 61 und 63: Wer vorsätzlich den Dienst verlässt und sich dadurch wenigstens fahrlässig länger als 30 Tage entzieht, fällt unter § 61,
    sonst unter § 63; § 58 Abs 2 (Entziehung für immer oder beim außerordentlichen Notstand) geht vor. -/
inductive Fernbleiben where
  /-- § 58 Abs 2. -/
  | gericht58
  /-- § 61. -/
  | verwaltung61
  /-- § 63. -/
  | verwaltung63
  /-- Nicht vorsätzlich: keiner der genannten Tatbestände. -/
  | keiner
  /-- Hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 58 Abs 2, 61, 63: Einordnung des Verlassens. `entziehen` steht für die Absicht des § 58 Abs 2, sich dem Zivildienst für immer oder dem
    Einsatz beim außerordentlichen Notstand zu entziehen; `fahrlaessig` für die wenigstens fahrlässige Entziehung.
    @key 10005603/p58/abs2
    @key 10005603/p61 -/
def verlassen (vorsaetzlich entziehen fahrlaessig : Wertung) (tage : Nat) : Fernbleiben :=
  match vorsaetzlich with
  | .nein => .keiner
  | .offen => .offen
  | .ja => match entziehen with
    | .ja => .gericht58
    | .offen => .offen
    | .nein => match (Wertung.ofBool (decide (30 < tage))).und fahrlaessig with
      | .ja => .verwaltung61
      | .nein => .verwaltung63
      | .offen => .offen

/-- Beispiele: 30 Tage § 63, 31 Tage § 61; ohne Vorsatz keiner; die Absicht geht vor; Offenes bleibt offen. -/
example :
    verlassen .ja .nein .ja 30 = .verwaltung63 ∧ verlassen .ja .nein .ja 31 = .verwaltung61 ∧
    verlassen .ja .nein .nein 31 = .verwaltung63 ∧ verlassen .nein .nein .ja 31 = .keiner ∧ verlassen .ja .ja .ja 31 = .gericht58 ∧
    verlassen .ja .offen .ja 31 = .offen ∧ verlassen .ja .nein .offen 31 = .offen ∧ verlassen .offen .nein .ja 31 = .offen := by
  decide

/-! ## Tätige Reue (§ 58 Abs 3) -/

/-- § 58 Abs 3: Liegt tätige Reue vor? Ohne Beziehung auf einen Einsatz beim außerordentlichen Notstand, das erste Mal, binnen sechs Wochen
    (bis zum 42. Tag nach `tat`) freiwillig gestellt und zur Erfüllung bereit. **Lesart:** Der Text sagt nicht, ab wann die sechs Wochen
    laufen; das Modell zählt ab `tat`, dem Beginn der Entziehung. Nach der Gegenlesart (ab einem späteren Zeitpunkt, etwa ab dem Ende der
    Tat) wäre eine spätere Stellung noch rechtzeitig: Mit Beginn am 1. März führt eine Stellung am 20. April nicht mehr zur Reue, zählte man
    ab dem 1. April, noch (Beispiel). Fällt das Ende auf einen freien Tag, sagt der Text nichts über eine Verschiebung (`offen` dazwischen).
    @key 10005603/p58/abs3 -/
def taetigeReue (notstandBezug erstmals freiwillig bereit : Bool) (tat stellung : Datum) : Wertung :=
  (Wertung.ofBool (!notstandBezug && erstmals && freiwillig && bereit)).und
    (rechtzeitigMitOderOhneVerschiebung (plusTage tat 42) stellung)

/-- § 58 Abs 3: Wonach wird im Fall des Abs 1 bestraft? Mit Reue nach § 60 statt nach § 58. -/
def nachReueNichtfolge (reue : Wertung) : Tatbestand :=
  match reue with
  | .ja => .verwaltung60
  | .nein => .gericht58
  | .offen => .offen

/-- § 58 Abs 3: im Fall des Abs 2 nach § 61 statt nach § 58. -/
def nachReueFernbleiben (reue : Wertung) : Fernbleiben :=
  match reue with
  | .ja => .verwaltung61
  | .nein => .gericht58
  | .offen => .offen

/-- Beispiel zur Lesart des Beginns: Ab dem 1. März gezählt ist die Stellung am 20. April zu spät, ab dem 1. April gezählt nicht. -/
example :
    taetigeReue false true true true ⟨2027, 3, 1⟩ ⟨2027, 4, 20⟩ = .nein ∧ taetigeReue false true true true ⟨2027, 4, 1⟩ ⟨2027, 4, 20⟩ = .ja := by
  decide +kernel

/-- Befund: Am 42. Tag nach dem 1. März 2027 führt die Reue noch zu § 60 bzw. § 61, am 43. Tag bleibt es beim Gericht. -/
theorem reue_fuehrt_zu_60 :
    nachReueNichtfolge (taetigeReue false true true true ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩) = .verwaltung60 ∧
    nachReueFernbleiben (taetigeReue false true true true ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩) = .verwaltung61 ∧
    nachReueNichtfolge (taetigeReue false true true true ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩) = .gericht58 := by
  decide +kernel

/-- Beispiele: jede Voraussetzung ist nötig; ab dem Sonntag, 28. Februar 2027, ist der 42. Tag der Sonntag, 11. April: Am Montag offen. -/
example :
    taetigeReue true true true true ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧ taetigeReue false false true true ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧
    taetigeReue false true false true ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧ taetigeReue false true true false ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧
    taetigeReue false true true true ⟨2027, 2, 28⟩ ⟨2027, 4, 12⟩ = .offen ∧ taetigeReue false true true true ⟨2027, 2, 28⟩ ⟨2027, 4, 13⟩ = .nein := by
  decide +kernel

/-! ## Untauglichkeit herbeiführen oder vortäuschen (§§ 59, 62, 63) -/

/-- Entziehung durch herbeigeführte Dienstuntauglichkeit oder grobe Täuschung. -/
structure Entziehung where
  /-- `true`: grobe Täuschung über Tatsachen (Abs 2); `false`: Herbeiführen der Dienstuntauglichkeit (Abs 1). -/
  taeuschung : Bool
  /-- § 59: sucht sich für immer oder dem Einsatz beim außerordentlichen Notstand zu entziehen (Wertung). -/
  fuerImmerOderNotstand : Wertung
  /-- Absicht, sich dem Zivildienst zu entziehen (§ 62 Abs 1, § 63). -/
  absicht : Wertung
  /-- Vorsatz (§ 62 Abs 1, § 63). -/
  vorsaetzlich : Wertung
  /-- wenigstens fahrlässige Entziehung vom Dienst (§ 62). -/
  fahrlaessig : Wertung
  /-- Tage der Entziehung. -/
  tage : Nat

/-- Welche Bestimmung bei einer solchen Entziehung greift. -/
inductive Untauglich where
  /-- § 59: gerichtlich strafbar (bis sechs Monate Freiheitsstrafe). -/
  | gericht59
  /-- § 62. -/
  | verwaltung62
  /-- § 63. -/
  | verwaltung63
  /-- Keiner der genannten Tatbestände. -/
  | keiner
  /-- Hängt von einer offenen Wertung ab. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 59, 62 und 63: Zuerst das Gericht; dann § 62 bei mehr als 30 Tagen (Abs 1 verlangt Absicht und Vorsatz, Abs 2 nach dem Wortlaut
    nur die wenigstens fahrlässige Entziehung durch die grobe Täuschung); sonst § 63, wenn er sich auf diese Weise vorsätzlich zu entziehen
    sucht.
    @key 10005603/p59
    @key 10005603/p62/abs1/satz1
    @key 10005603/p62/abs2/satz1
    @nicht-modelliert 10005603/p62/abs1/satz2: Geldstrafe neben Freiheitsstrafe, Strafbemessung.
    @nicht-modelliert 10005603/p62/abs2/satz2: Geldstrafe neben Freiheitsstrafe, Strafbemessung. -/
def untauglichkeit (e : Entziehung) : Untauglich :=
  match e.fuerImmerOderNotstand with
  | .ja => .gericht59
  | .offen => .offen
  | .nein =>
    let versuch := e.absicht.und e.vorsaetzlich
    match (Wertung.ofBool (decide (30 < e.tage))).und ((if e.taeuschung then .ja else versuch).und e.fahrlaessig) with
    | .ja => .verwaltung62
    | .offen => .offen
    | .nein => match versuch with
      | .ja => .verwaltung63
      | .nein => .keiner
      | .offen => .offen

/-- Befund: Die Schwelle von 30 Tagen trennt § 62 von § 63; die grobe Täuschung fällt auch ohne festgestellte Absicht unter § 62. -/
theorem untauglichkeit_grenze :
    untauglichkeit ⟨false, .nein, .ja, .ja, .ja, 30⟩ = .verwaltung63 ∧
    untauglichkeit ⟨false, .nein, .ja, .ja, .ja, 31⟩ = .verwaltung62 ∧
    untauglichkeit ⟨true, .nein, .nein, .nein, .ja, 31⟩ = .verwaltung62 ∧
    untauglichkeit ⟨false, .nein, .nein, .nein, .ja, 31⟩ = .keiner ∧
    untauglichkeit ⟨true, .nein, .nein, .nein, .ja, 30⟩ = .keiner := by
  decide

/-- Beispiele: Entziehung für immer geht an das Gericht; offene Wertungen bleiben offen. -/
example :
    untauglichkeit ⟨true, .ja, .nein, .nein, .nein, 0⟩ = .gericht59 ∧
    untauglichkeit ⟨true, .offen, .nein, .nein, .ja, 31⟩ = .offen ∧
    untauglichkeit ⟨true, .nein, .nein, .nein, .offen, 31⟩ = .offen ∧
    untauglichkeit ⟨false, .nein, .offen, .ja, .nein, 5⟩ = .offen := by
  decide

/-! ## Weisungen (§ 64) -/

/-- § 64 Abs 2 Z 1 bis 6. -/
structure Weisung where
  /-- Z 1: verletzt die Menschenwürde (Wertung). -/
  menschenwuerde : Wertung
  /-- Z 2: von einer unzuständigen Person oder Stelle. -/
  unzustaendig : Bool
  /-- Z 3: durch eine andere Weisung unwirksam geworden. -/
  unwirksam : Bool
  /-- Z 4: durch Änderung der Verhältnisse überholt und Befolgung gefährdete den Zweck (Wertung). -/
  ueberholt : Wertung
  /-- Z 5: in keiner Beziehung zum Zivildienst. -/
  ohneBezug : Bool
  /-- Z 6: ordnet eine gerichtlich strafbare Handlung an. -/
  strafbar : Bool
  /-- § 22 Abs 2 Satz 3: Die Befolgung verstieße gegen Verwaltungsstrafrecht (nur für das Ablehnen; § 64 Abs 2 nennt das nicht). -/
  verwaltungsstrafbar : Bool

/-- § 64 Abs 2: Bleibt das Nichtbefolgen straflos?
    @key 10005603/p64/abs2 -/
def straflos (w : Weisung) : Wertung :=
  w.menschenwuerde.oder ((Wertung.ofBool (w.unzustaendig || w.unwirksam || w.ohneBezug || w.strafbar)).oder w.ueberholt)

/-- § 64 Abs 1: Ist das Nichtbefolgen eine Verwaltungsübertretung? Vorsatz und kein Grund nach Abs 2.
    @key 10005603/p64/abs1 -/
def weisungsVerstoss (vorsaetzlich : Bool) (w : Weisung) : Wertung := (Wertung.ofBool vorsaetzlich).und (straflos w).nicht

/-- Muster: eine ordnungsgemäße Weisung. -/
def musterWeisung : Weisung :=
  { menschenwuerde := .nein, unzustaendig := false, unwirksam := false, ueberholt := .nein, ohneBezug := false, strafbar := false,
    verwaltungsstrafbar := false }

/-- Ausgewiesen (folgt aus der Definition): Ohne offene Wertung ist die Weisung genau dann straflos zu missachten, wenn einer der Gründe der Z 1 bis 6 vorliegt. -/
theorem weisung_straflos_gdw (w : Weisung) (h1 : w.menschenwuerde = .nein) (h4 : w.ueberholt = .nein) :
    straflos w = .ja ↔ (w.unzustaendig || w.unwirksam || w.ohneBezug || w.strafbar) = true := by
  unfold straflos
  rw [h1, h4]
  cases w.unzustaendig <;> cases w.unwirksam <;> cases w.ohneBezug <;> cases w.strafbar <;> decide

/-- Beispiele: die ordnungsgemäße Weisung vorsätzlich zu missachten ist strafbar, ohne Vorsatz nicht; jeder Grund der Z 1 bis 6 einzeln
    befreit; eine offene Menschenwürdefrage bleibt offen. -/
example :
    weisungsVerstoss true musterWeisung = .ja ∧ weisungsVerstoss false musterWeisung = .nein ∧
    weisungsVerstoss true { musterWeisung with menschenwuerde := .ja } = .nein ∧
    weisungsVerstoss true { musterWeisung with unzustaendig := true } = .nein ∧
    weisungsVerstoss true { musterWeisung with unwirksam := true } = .nein ∧
    weisungsVerstoss true { musterWeisung with ueberholt := .ja } = .nein ∧
    weisungsVerstoss true { musterWeisung with ohneBezug := true } = .nein ∧
    weisungsVerstoss true { musterWeisung with strafbar := true } = .nein ∧
    weisungsVerstoss true { musterWeisung with menschenwuerde := .offen } = .offen := by
  decide

/-! ## Subsidiarität beim Verlassen und bei der Untauglichkeit (§ 70) -/

/-- § 70 beim Verlassen: §§ 61 und 63 entfallen, wenn die Tat anders (strenger) strafbar ist. -/
def nachSubsidiaritaetFern (andereStrafe : Bool) (t : Fernbleiben) : Fernbleiben :=
  match t with
  | .verwaltung61 | .verwaltung63 => if andereStrafe then .keiner else t
  | t => t

/-- § 70 bei der Untauglichkeit: §§ 62 und 63 entfallen entsprechend. -/
def nachSubsidiaritaetUntauglich (andereStrafe : Bool) (t : Untauglich) : Untauglich :=
  match t with
  | .verwaltung62 | .verwaltung63 => if andereStrafe then .keiner else t
  | t => t

/-- Beispiele zu § 70 für diese Ergebnisse. -/
example :
    nachSubsidiaritaetFern true .verwaltung61 = .keiner ∧ nachSubsidiaritaetFern true .verwaltung63 = .keiner ∧
    nachSubsidiaritaetFern true .gericht58 = .gericht58 ∧ nachSubsidiaritaetFern false .verwaltung61 = .verwaltung61 ∧
    nachSubsidiaritaetUntauglich true .verwaltung62 = .keiner ∧ nachSubsidiaritaetUntauglich true .verwaltung63 = .keiner ∧
    nachSubsidiaritaetUntauglich true .gericht59 = .gericht59 ∧ nachSubsidiaritaetUntauglich false .verwaltung62 = .verwaltung62 := by
  decide

/-! ## Ablehnen und Straflosigkeit (§ 22 Abs 2 Satz 3 gegen § 64 Abs 2) -/

/-- § 22 Abs 2 Satz 3: Darf er die Befolgung ablehnen? Ja bei unzuständigem Organ oder wenn die Befolgung gerichtlich strafbar wäre. Verstieße
    sie nur gegen Verwaltungsstrafrecht, ist `offen`: Ob „strafgesetzliche Vorschriften“ auch dieses meint, sagt der Text nicht. Hat die
    Weisung keine Beziehung zum Zivildienst, ist ebenso `offen`: Befolgen muss er nur „dienstliche Weisungen“ (Satz 1; VwGH 90/11/0185), Satz 3
    erlaubt das Ablehnen aber „nur dann“. Sonst nein. Lesart: „unzuständiges Organ“ und „gerichtlich strafbare Handlung“ (§ 64 Abs 2) sind
    dieselben Eingaben wie dort, obwohl die Wortlaute nicht gleich sind.
    @key 10005603/p22/abs2/satz3 -/
def ablehnenDarf (w : Weisung) : Wertung :=
  if w.unzustaendig || w.strafbar then .ja else if w.ohneBezug || w.verwaltungsstrafbar then .offen else .nein

/-- Befund: Wer ablehnen darf, bleibt auch straflos (unter der Lesart zu den Feldern). -/
theorem ablehnbar_ist_straflos (w : Weisung) (h : ablehnenDarf w = .ja) : straflos w = .ja := by
  unfold ablehnenDarf at h
  unfold straflos
  cases hz : w.unzustaendig <;> cases hs : w.strafbar <;> cases ho : w.ohneBezug <;> cases hv : w.verwaltungsstrafbar <;>
    simp [hz, hs, ho, hv] at h <;> cases w.menschenwuerde <;> cases w.ueberholt <;> cases w.unwirksam <;> rfl

/-- Befund: Umgekehrt nicht: Eine Weisung, die die Menschenwürde verletzt, nicht zu befolgen ist straflos, obwohl § 22 Abs 2 Satz 3 das
    Ablehnen dafür nicht vorsieht. -/
theorem straflos_weiter_als_ablehnen :
    straflos { musterWeisung with menschenwuerde := .ja } = .ja ∧ ablehnenDarf { musterWeisung with menschenwuerde := .ja } = .nein := by
  decide

/-- Beispiele: ohne Bezug oder nur verwaltungsstrafrechtlich verboten offen, unzuständig oder strafbar ja. Das Nichtbefolgen einer Weisung,
    deren Befolgung nur eine Verwaltungsübertretung wäre, ist nach § 64 Abs 2 nicht straflos. -/
example :
    ablehnenDarf { musterWeisung with ohneBezug := true } = .offen ∧ ablehnenDarf { musterWeisung with unzustaendig := true } = .ja ∧
    ablehnenDarf { musterWeisung with strafbar := true } = .ja ∧ ablehnenDarf musterWeisung = .nein ∧
    ablehnenDarf { musterWeisung with verwaltungsstrafbar := true } = .offen ∧
    weisungsVerstoss true { musterWeisung with verwaltungsstrafbar := true } = .ja := by
  decide

/-! ## Strafrahmen (§§ 58 bis 68) -/

/-- Die Bestimmungen mit Verwaltungsstrafe. -/
inductive Bestimmung where
  | p60 | p61 | p62 | p63 | p64 | p65 | p66 | p67 | p68abs1 | p68abs2
  deriving DecidableEq, Repr

/-- Verwaltungsstrafrahmen: Geldstrafe in Cent, Ersatzfreiheitsstrafe in Wochen, primäre Freiheitsstrafe in Wochen (0: keine). -/
structure Rahmen where
  /-- Höchste Geldstrafe in Cent. -/
  geldCent : Nat
  /-- Höchste Ersatzfreiheitsstrafe in Wochen. -/
  ersatzWochen : Nat
  /-- Höchste Freiheitsstrafe in Wochen. -/
  freiheitWochen : Nat
  deriving DecidableEq, Repr

/-- §§ 60 bis 68: die Strafrahmen in Euro (gültig seit der Umstellung ab 1. 1. 2002, § 76c Abs 19).
    @key 10005603/p65
    @key 10005603/p66
    @key 10005603/p67
    @key 10005603/p68/abs1
    @key 10005603/p68/abs2 -/
def rahmen : Bestimmung → Rahmen
  | .p60 => ⟨218000, 6, 6⟩
  | .p61 => ⟨218000, 6, 6⟩
  | .p62 => ⟨218000, 6, 6⟩
  | .p63 => ⟨145000, 4, 0⟩
  | .p64 => ⟨145000, 4, 0⟩
  | .p65 => ⟨36000, 2, 0⟩
  | .p66 => ⟨70000, 2, 0⟩
  | .p67 => ⟨109000, 4, 0⟩
  | .p68abs1 => ⟨145000, 4, 0⟩
  | .p68abs2 => ⟨36000, 2, 0⟩

/-- Seit wann die Euro-Beträge gelten: 1. Jänner 2002 (§ 76c Abs 19). -/
def abEuro : Datum := ⟨2002, 1, 1⟩

/-- Der Verwaltungsstrafrahmen für eine Tat am Tag `stichtag` (Tattag). Vor 2002 `none` (Schillingbeträge); § 60 ist vor dem 1. November 2010 keine
    Verwaltungsübertretung (`none`); § 66 drohte bis 31. Oktober 2010 nur 360 Euro an (`NOR40021232`). -/
def rahmenAm (stichtag : Datum) (b : Bestimmung) : Option Rahmen :=
  if Datum.lt stichtag abEuro then none
  else match b with
    | .p60 => if Datum.lt stichtag abNovelle2010 then none else some (rahmen .p60)
    | .p66 => if Datum.lt stichtag abNovelle2010 then some ⟨36000, 2, 0⟩ else some (rahmen .p66)
    | b => some (rahmen b)

/-- § 68 Abs 3: § 68 Abs 1 und 2 gelten nicht für Organe von Bund, Ländern, Gemeinden und Gemeindeverbänden.
    @key 10005603/p68/abs3 -/
def vorgesetzteStrafbar (organGebietskoerperschaft pflichtverletzung : Bool) : Bool := pflichtverletzung && !organGebietskoerperschaft

/-- Ausgewiesen (folgt aus der Definition): Eine primäre Freiheitsstrafe haben unter den Verwaltungsübertretungen nur die §§ 60, 61 und 62. -/
theorem nur_60_bis_62_freiheit (b : Bestimmung) : 0 < (rahmen b).freiheitWochen ↔ b = .p60 ∨ b = .p61 ∨ b = .p62 := by
  cases b <;> decide

/-- Ausgewiesen (folgt aus der Definition): Keine Geldstrafe der §§ 60 bis 68 übersteigt 2 180 Euro. -/
theorem geld_hoechstens (b : Bestimmung) : (rahmen b).geldCent ≤ 218000 := by
  cases b <;> decide

/-- Beispiele zu den Beträgen, zum Stichtag und zu § 68 Abs 3. -/
example :
    rahmenAm ⟨2002, 1, 1⟩ .p67 = some ⟨109000, 4, 0⟩ ∧ rahmenAm ⟨2001, 12, 31⟩ .p60 = none ∧
    rahmenAm ⟨2026, 3, 1⟩ .p66 = some ⟨70000, 2, 0⟩ ∧ rahmenAm ⟨2010, 10, 31⟩ .p66 = some ⟨36000, 2, 0⟩ ∧
    rahmenAm ⟨2010, 10, 31⟩ .p60 = none ∧ rahmenAm ⟨2010, 11, 1⟩ .p60 = some ⟨218000, 6, 6⟩ ∧ (rahmen .p65).geldCent = 36000 ∧ (rahmen .p68abs2).geldCent = 36000 ∧
    vorgesetzteStrafbar false true = true ∧ vorgesetzteStrafbar true true = false ∧ vorgesetzteStrafbar false false = false := by
  decide

end AustrianLawLean.ZDG.Strafen
