import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Gemeindesanitätsdienstgesetz: Beisetzungsfrist, Urne außerhalb des Friedhofs, Ruhefrist

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Gemeindesanitätsdienstgesetz (Tirol), Gesetzesnummer 20000193, Fassung vom 25. Dezember 2026, CC BY 4.0:
§ 30 (`LTI40051850`), § 32 (`LTI40051851`), § 33 (`LTI40051852`), § 41a (`LTI40051857`), § 47 (`LTI40051853`). Erfasst ist nur, was die
Übersicht zu Bestattung und Friedhof braucht.

**§ 30 Abs 1:** „Eine Leiche darf nicht bestattet werden, bevor die Beschau vorgenommen und der Befund ausgestellt wurde.“
Abs 3: „Bis zur Durchführung der Totenbeschau ist die Leiche am Sterbe- oder Fundort zu belassen.“ (Ausnahmen dort.)

**§ 32 Abs 1:** „Die Beerdigung von Leichen oder Leichenteilen hat in der Regel innerhalb von sieben Tagen nach dem Tod zu
geschehen, wenn nicht aus gerichtlichen oder sanitätspolizeilichen Rücksichten eine Verzögerung oder Beschleunigung
notwendig ist.“ Und: „Aschenurnen sind in der Regel innerhalb von 14 Tagen beizusetzen.“ Abs 3: „Eine Hinausschiebung
der Beisetzung aus Privatrücksichten kann die Gemeinde des Sterbeortes im Einvernehmen mit dem Totenbeschauer
bewilligen. Eine Hinausschiebung der Beerdigung von Leichen oder Leichenteilen um mehr als drei Monate ist unzulässig.
Die Gemeinde kann die Frist zur Beisetzung einer Aschenurne zwei Mal um je höchstens sechs Monate verlängern.
Aschenurnen sind bis zur Beisetzung im Krematorium oder beim Bestatter zu verwahren.“

**§ 33 Abs 5:** „Die Ruhefrist hat bei Erdgräbern mindestens zehn Jahre zu betragen.“

**§ 41a Abs 1** (Auszug): Die Beisetzung einer Aschenurne außerhalb eines Friedhofes ist von der Bezirksverwaltungsbehörde
„unter Vorschreibung der erforderlichen Auflagen zu bewilligen, sofern“ sie dem Willen der verstorbenen Person
entspricht (lit a), „nicht gegen Pietät und Würde sowie das geordnete Bestattungswesen verstößt“ (lit b), „die Beerdigung in
einer biologisch abbaubaren Urne in einem Erdgrab mit der Mindesttiefe von 0,50 m erfolgt“ oder bei der Verwahrung „eine
dauerhaft plombierte Urne aus beständigem, unzerbrechlichem Material verwendet wird“ (lit c) und keine naturschutz- bzw.
wasserrechtlichen Bedenken zu erwarten sind (lit d). „Ein sonstiges Verstreuen oder Verbringen von Asche in die Erde, in
das Wasser oder in die Luft ist nicht zulässig.“ Abs 2 lit b: schriftliche Zustimmung des Eigentümers bzw.
Wohnungsinhabers. Abs 3: „Dem Antrag auf Bewilligung ist nicht stattzugeben, wenn die Anzahl der Urnenstätten fünf bzw.
in besonders begründeten Ausnahmefällen zehn übersteigt.“ Abs 5: Die Fristen des § 32 gelten auch außerhalb.

**§ 47 Abs 4** (`LTI40051853`): „Hat der Verstorbene nicht eine gegenteilige Anordnung getroffen, so kann auf Verlangen
einer Person mit einem besonderen persönlichen Naheverhältnis zu diesem bei der Aufnahme der Asche in die Urne“ eine kleine
Teilmenge entnommen werden; in kleinen Behältnissen „insgesamt nur eine Menge von 20 Gramm“.

**Befund:** Die Urne muss in der Regel binnen 14 Tagen beigesetzt werden und bleibt bis dahin beim Krematorium oder Bestatter
(`urne_vierzehn_tage`). Verstreuen ist in Tirol nicht erlaubt (`tirol_kein_verstreuen`).

## Rechtsprechung

Zum Tiroler Gesetz selbst wurde keine Entscheidung ausgewertet. Wer ohne Landesregel über Art und Ort entscheidet, steht in
`Bestattung.Uebersicht` (OGH RS0009719).

## Nicht modelliert

* Totenbeschau und Wegbringen der Leiche (§§ 28 bis 31) außer dem Verbot, vor der Beschau zu bestatten.
* Überführung (§§ 42 bis 45), Strafen (§ 50), Teilasche zu Schmuckstücken (§ 47 Abs 4 lit b).
* Wer die Bestattung bestimmt: Das Gesetz sagt dazu nichts (Negativbefund am ganzen Gesetz). Auch eine Mindestzeit in Stunden nennt es nicht (Negativbefund).

## Lesarten

* ‚In der Regel‘ (§ 32 Abs 1): Bis zum siebenten Tag ist die Beerdigung in der Frist; danach ist ein Grund nötig, nämlich
  Gericht oder Behörde oder die Bewilligung der Gemeinde (hier eine Wertung). Ob über drei Monate hinaus aus gerichtlichen
  oder sanitätspolizeilichen Gründen verzögert werden darf, ist nicht modelliert: Das Verbot des § 32 Abs 3 steht hier für jeden
  Fall.
* ‚Um mehr als drei Monate‘ lässt offen, ab wann gezählt wird; die Seite nimmt die strengere Zählung ab dem Tod.
* Die Höchstzahlen des § 41a Abs 3 sind auf die Zahl der Urnenstätten einschließlich der beantragten bezogen.
-/

-- Modultabelle: §§ 32, 33 Abs 5, 41a Tiroler Gemeindesanitätsdienstgesetz (Beisetzung, Urne außerhalb des Friedhofs) | `beerdigung_in_der_regel`, `sechste_urne_braucht_ausnahme`

namespace AustrianLawLean.TirGSDG.Bestattung

open AustrianLawLean.Grundlagen.Wertung Wertung

/-- § 32 Abs 1: Tage nach dem Tod, innerhalb derer die Beerdigung in der Regel geschieht. -/
def beerdigungRegelTage : Nat := 7

/-- § 32 Abs 1 und 3: Beerdigung am Tag `tage` nach dem Tod. `aufschub` ist die Verzögerung aus gerichtlichen oder
    sanitätspolizeilichen Rücksichten oder die Bewilligung der Gemeinde; `ueberDreiMonate` ist eine Tatsache. -/
def beerdigungW (tage : Nat) (aufschub : Wertung) (ueberDreiMonate : Bool) : Wertung :=
  if tage ≤ beerdigungRegelTage then .ja
  else if ueberDreiMonate then .nein
  else aufschub

/-- § 32 Abs 1 letzter Satz: Tage, innerhalb derer Aschenurnen in der Regel beizusetzen sind. -/
def urnenfristTage : Nat := 14

/-- § 32 Abs 1 und 3: Beisetzung der Urne am Tag `tage` nach dem Tod. `verlaengert`: Deckt eine Verlängerung der Gemeinde
    (zwei Mal um je höchstens sechs Monate) diesen Tag? -/
def urneFristW (tage : Nat) (verlaengert : Wertung) : Wertung :=
  if tage ≤ urnenfristTage then .ja else verlaengert

/-- § 32 Abs 3 letzter Satz: Wo die Urne bis zur Beisetzung sein darf. -/
inductive Verwahrort where
  | krematorium
  | bestatter
  /-- Sonst, etwa daheim. -/
  | sonst
  deriving DecidableEq, Repr

/-- § 32 Abs 3: Steht das Gesetz dem Verwahren der Urne an diesem Ort vor der Beisetzung nicht entgegen? -/
def verwahrungStehtNichtEntgegen : Verwahrort → Bool
  | .sonst => false
  | _ => true

/-- § 30 Abs 1: Bestattet werden darf erst, wenn die Beschau vorgenommen und der Befund ausgestellt ist. -/
def bestattungStehtNichtEntgegen (beschau befund : Bool) : Bool := beschau && befund

/-- § 47 Abs 4: Teilasche in kleinen Behältnissen: ohne gegenteilige Anordnung, für eine nahestehende Person, insgesamt
    höchstens 20 Gramm. `nahe`: besonderes persönliches Naheverhältnis. -/
def teilascheZulaessig (gegenteiligeAnordnung nahe : Bool) (gramm : Nat) : Bool :=
  !gegenteiligeAnordnung && nahe && decide (gramm ≤ 20)

/-- § 33 Abs 5: Ruhefrist eines Erdgrabs; die Friedhofsordnung kann sie verlängern, nicht verkürzen. -/
def ruhejahre (friedhofsordnung : Nat) : Nat := max 10 friedhofsordnung

/-- § 41a: Art der Beisetzung außerhalb des Friedhofs. -/
inductive Form where
  /-- Beerdigung: biologisch abbaubare Urne in einem Erdgrab, Tiefe in Zentimetern. -/
  | erde (abbaubar : Bool) (tiefeCm : Nat)
  /-- Verwahrung: dauerhaft plombierte Urne aus beständigem, unzerbrechlichem Material. -/
  | verwahrung (plombiertBestaendig : Bool)
  deriving DecidableEq, Repr

/-- § 41a Abs 1 lit c: Passt die Urne zur Art der Beisetzung? -/
def Form.passt : Form → Bool
  | .erde abbaubar tiefe => abbaubar && decide (50 ≤ tiefe)
  | .verwahrung p => p

/-- § 41a: Antrag auf Beisetzung einer Aschenurne außerhalb eines Friedhofs. -/
structure Antrag where
  /-- Entspricht Ort und Form dem Willen der verstorbenen Person (glaubhaft gemacht)? -/
  wille : Wertung
  /-- Verstößt die Beisetzung gegen Pietät, Würde oder das geordnete Bestattungswesen (auch: Erscheinungsbild eines
      Friedhofs)? -/
  verstoesst : Wertung
  /-- Naturschutz- oder wasserrechtliche Bedenken. -/
  bedenken : Wertung
  form : Form
  /-- Schriftliche Zustimmung des Eigentümers, Wohnungsinhabers oder Verfügungsberechtigten. -/
  zustimmung : Bool
  /-- Zahl der Urnenstätten einschließlich der beantragten. -/
  urnenstaetten : Nat
  /-- Besonders begründeter Ausnahmefall (§ 41a Abs 3). -/
  ausnahme : Wertung

/-- § 41a Abs 3: höchstens fünf, in besonders begründeten Ausnahmefällen zehn. -/
def anzahlW (n : Nat) (ausnahme : Wertung) : Wertung :=
  if n ≤ 5 then .ja else if n ≤ 10 then ausnahme else .nein

/-- § 41a Abs 1 bis 3: Ist die Bewilligung zu erteilen? -/
def urneAussenW (a : Antrag) : Wertung :=
  und a.wille (und (nicht a.verstoesst) (und (nicht a.bedenken)
    (und (ofBool a.form.passt) (und (ofBool a.zustimmung) (anzahlW a.urnenstaetten a.ausnahme)))))

/-- § 41a Abs 1 letzter Satz: Verstreuen ist nicht zulässig. -/
def verstreuenZulaessig : Bool := false

/-- Ein Antrag, bei dem alles passt. -/
def musterAntrag : Antrag :=
  { wille := .ja, verstoesst := .nein, bedenken := .nein, form := .verwahrung true, zustimmung := true,
    urnenstaetten := 1, ausnahme := .nein }

/-- **§ 32 Abs 1:** Bis zum siebenten Tag ist die Beerdigung in der Frist, danach entscheidet der Aufschubgrund. -/
theorem beerdigung_in_der_regel (w : Wertung) :
    beerdigungW 7 w false = .ja ∧ beerdigungW 8 w false = w ∧ beerdigungW 100 w true = .nein := by
  simp [beerdigungW, beerdigungRegelTage]

/-- **§ 41a Abs 3:** Die sechste Urnenstätte nur im Ausnahmefall, die elfte nie. -/
theorem sechste_urne_braucht_ausnahme (w : Wertung) :
    anzahlW 5 w = .ja ∧ anzahlW 6 w = w ∧ anzahlW 10 w = w ∧ anzahlW 11 w = .nein := by
  simp [anzahlW]

/-- Ohne Zustimmung des Eigentümers oder Wohnungsinhabers keine Bewilligung. -/
theorem tirol_ohne_zustimmung : urneAussenW { musterAntrag with zustimmung := false } = .nein ∧
    urneAussenW musterAntrag = .ja := by decide

/-- **§ 41a Abs 3:** Auch der Antrag für die sechste Urnenstätte braucht den Ausnahmefall. -/
theorem tirol_sechster_antrag :
    urneAussenW { musterAntrag with urnenstaetten := 6 } = .nein ∧
    urneAussenW { musterAntrag with urnenstaetten := 6, ausnahme := .ja } = .ja := by decide

/-- Erdgrab unter einem halben Meter: keine Bewilligung. -/
theorem tiefe_grenze : (Form.erde true 49).passt = false ∧ (Form.erde true 50).passt = true := by decide

/-- § 32 Abs 1 und § 33 Abs 5: Urnen in der Regel binnen 14 Tagen; Ruhefrist mindestens zehn Jahre, länger laut
    Friedhofsordnung möglich. -/
theorem tirol_urnenfrist_und_ruhefrist :
    urnenfristTage = 14 ∧ ruhejahre 0 = 10 ∧ ruhejahre 9 = 10 ∧ ruhejahre 15 = 15 := by decide

/-- § 41a Abs 1: Verstreuen ist nicht zulässig. -/
theorem tirol_kein_verstreuen : verstreuenZulaessig = false := rfl

/-- **§ 32 Abs 1 und 3:** Bis zum vierzehnten Tag in der Frist, danach nur mit Verlängerung; bis dahin beim Krematorium oder
    Bestatter. -/
theorem urne_vierzehn_tage (w : Wertung) :
    urneFristW 14 w = .ja ∧ urneFristW 15 w = w ∧ verwahrungStehtNichtEntgegen .sonst = false ∧
    verwahrungStehtNichtEntgegen .krematorium = true ∧ verwahrungStehtNichtEntgegen .bestatter = true := by
  simp [urneFristW, urnenfristTage, verwahrungStehtNichtEntgegen]

/-- **§ 30 Abs 1:** Ohne Beschau und Befund keine Bestattung. -/
theorem keine_bestattung_vor_beschau :
    bestattungStehtNichtEntgegen true true = true ∧ bestattungStehtNichtEntgegen false true = false ∧
    bestattungStehtNichtEntgegen true false = false := by decide

/-- **§ 47 Abs 4:** Höchstens 20 Gramm, nur ohne gegenteilige Anordnung und für eine nahestehende Person. -/
theorem tirol_teilasche :
    teilascheZulaessig false true 20 = true ∧ teilascheZulaessig false true 21 = false ∧
    teilascheZulaessig true true 1 = false ∧ teilascheZulaessig false false 1 = false := by decide

end AustrianLawLean.TirGSDG.Bestattung
