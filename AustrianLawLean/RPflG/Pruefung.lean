import AustrianLawLean.RPflG.Zulassung

/-!
# Rechtspfleger: Lehrgänge und Prüfungen (§§ 31 bis 43 RPflG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 30. Dezember 2026. Rechtspflegergesetz (Gesetzesnummer `10002703`): § 31 (`NOR12033924`), § 32 (`NOR12033925`),
§ 34 (`NOR12033927`), § 35 (`NOR12033928`), § 36 (`NOR12033929`), § 37 (`NOR12033930`), § 38 (`NOR12033931`), § 39 (`NOR12033932`),
§ 40 (`NOR12033933`), § 41 (`NOR12033934`), § 42 (`NOR12033935`), § 43 (`NOR12035622`), § 46 (`NOR40192665`).

Zitate:
* **§ 32 Abs 3:** „Hat der Rechtspflegeranwärter mehr als ein Viertel der in einem Lehrgang vorgesehenen Vortragsstunden versäumt, kann er die Teilnahme an diesem Lehrgang nicht fortsetzen; eine neuerliche Zulassung zu einem Lehrgang ist jedoch möglich.“
* **§ 37 Abs 1:** „Zwei Prüfungskommissäre, darunter der Vorsitzende, müssen zur Ausübung des Richteramtes befähigt sein, ein Prüfungskommissär muß Rechtspfleger sein.“
* **§ 41 Abs 2:** „Das Prüfungsergebnis ist mit absoluter Stimmenmehrheit zu beschließen. Wird über eine Note keine absolute Stimmenmehrheit erzielt, so ist die für die beste Note abgegebene Stimme der jeweils schlechteren Note zuzuzählen.“
* **§ 42:** „Hat der Rechtspflegeranwärter die Prüfung nicht bestanden, kann er nach neuerlicher Teilnahme am Lehrgang die Prüfung wiederholen; eine zweite Wiederholung ist nicht zulässig.“

## Geltungsbeginn

Das Gesetz tritt am 1. Jänner 1986 in Kraft (§ 45 Abs 1); §§ 31 bis 42 stehen seither unverändert im RIS. § 43 gilt in der hier gelesenen
Fassung seit 1. Jänner 1991. Die Funktionen ohne Datum betreffen Vorgänge ab diesem Tag; frühere Fälle sind nicht geprüft.

Die Unterbrechungen des Frühjahrs 2020 (COVID-19) betreffen Verfahrensfristen; der Monat zwischen Lehrgang und Prüfung (§ 34 Abs 1) ist eine
dienstrechtliche Vorgabe an die Ministerin oder den Minister und wird davon nicht erfasst (**Lesart**).

## Befunde

* **Drei Stimmen, immer eine Note: die mittlere.** Die Regel des § 41 Abs 2 (bei drei verschiedenen Noten wird die beste Stimme der
  schlechteren Note zugezählt, so lange bis eine Note die Mehrheit hat) ergibt für jede Kombination der drei Stimmen denselben Ausgang wie
  die mittlere Note (`ergebnis_ist_mitte`).
  Das Modell zählt zur nächstschlechteren Note der Skala und wiederholt das (**Lesart**).
* **Nicht bestanden heißt mindestens zwei Stimmen ‚nicht genügend‘** (`nicht_bestanden_gdw`): Eine einzelne Stimme genügt nie.
* **Höchstens zwei Antritte** (§ 42; `hoechstens_zwei_antritte`).
* **Entschuldbar versäumt ist nicht durchgefallen**, unentschuldbar versäumt schon (§ 34 Abs 3).

## Rechtsprechung

Keine Entscheidung zu §§ 31 bis 43 gefunden: Die Wortsuche ‚RpflG‘ im VwGH (31. 12. 2026) ergab nur Treffer zu §§ 22 und 23 und zum Gesetz von
1962; in den ordentlichen Gerichten führen die Treffer der Normsuche ‚RpflG 1985‘ (30. 12. 2026) andere Paragraphen.

## Spannungen

Keine bekannt.

## Nicht modelliert

* § 29 (Abhaltung und Leitung der Lehrgänge), § 30 (Aufgaben und Inhalte; die Stundenausmaße regelt eine Verordnung), § 33 (Mitarbeit).
* § 34 Abs 2 (Bekanntgabe der Termine), § 37 Abs 2 im Einzelnen (die Angehörigkeitsverhältnisse nach § 34 Richterdienstgesetz sind Eingabe),
  § 39 Abs 1 Satz 2 bis 4 und Abs 2 (Aufsicht, Aufgaben, Behelfe), § 41 Abs 4 bis 6 (Niederschrift, Verkündung, Zeugnis, Diplom).
* § 41 Abs 1: die Mitarbeit beim Lehrgang ist bei der Bewertung zu berücksichtigen; in die Stimmen ist sie eingerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 31, 32, 34 bis 43, 46 Abs 2 RPflG (Lehrgang, Prüfungsurlaub, Prüfungssenat, schriftliche Prüfung, Abstimmung über die Note, Wiederholung) | `ergebnis_ist_mitte`, `nicht_bestanden_gdw`, `hoechstens_zwei_antritte`, `beispiel_versaeumnis`

namespace AustrianLawLean.RPflG.Pruefung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.RPflG.Zulassung (Ausbildungsart grundlehrgangNoetig)

/-!
@nicht-modelliert 10002703/p31/abs1: Weg und Beilagen des Antrags auf Zulassung zu einem Lehrgang; keine Frist oder Zahl.
@nicht-modelliert 10002703/p31/abs4: Auswahl der Anträge nach dienstlichen Interessen (Ermessen).
@nicht-modelliert 10002703/p32/abs1: Zeitpunkt der Teilnahme ‚tunlichst‘, keine Voraussetzung.
@nicht-modelliert 10002703/p32/abs2: Die Teilnahme gilt als Dienst; dienstrechtliche Folgen sind nicht modelliert.
@nicht-modelliert 10002703/p34/abs2: Bekanntgabe der Termine; keine Rechtsfolge.
@nicht-modelliert 10002703/p39/abs2: Behelfe durch Verordnung.
@nicht-modelliert 10002703/p40/abs2: Verteilung der Fragen; keine Zahl.
@nicht-modelliert 10002703/p41/abs1: die vier Noten sind im Typ `Note`; die Beschreibungen und die Berücksichtigung der Mitarbeit sind Wertungen.
@nicht-modelliert 10002703/p41/abs4: Niederschrift.
@nicht-modelliert 10002703/p41/abs5: Verkündung und Zeugnis.
@nicht-modelliert 10002703/p41/abs6: Diplom.
@nicht-modelliert 10002703/p43/abs2: Aufgaben bei übertragenen Lehrgängen.
-/

/-- Die beiden Lehrgänge und ihre Prüfungen. -/
inductive Lehrgang where
  /-- Grundlehrgang. -/
  | grund
  /-- Lehrgang für ein Arbeitsgebiet. -/
  | arbeitsgebiet
  deriving Repr, DecidableEq

/-! ## §§ 31, 32: Zulassung zum Lehrgang und Teilnahme -/

/-- Darf zum Lehrgang zugelassen werden, soweit es die Prüfung über den Grundlehrgang betrifft (§ 31 Abs 2)? Für den Arbeitsgebietslehrgang
ist die bestandene Grundlehrgangsprüfung Voraussetzung, außer die Ausbildung braucht keinen Grundlehrgang (§ 26, § 46 Abs 2 Z 1). Eine
notwendige Bedingung: `true` heißt, § 31 Abs 2 steht nicht entgegen.

@key 10002703/p31/abs2 -/
def abs2NichtEntgegen (art : Ausbildungsart) (lehrgang : Lehrgang) (grundpruefungBestanden : Bool) : Bool :=
  match lehrgang with
  | .grund => true
  | .arbeitsgebiet => !grundlehrgangNoetig art || grundpruefungBestanden

/-- Wer noch die erste Ausbildung macht, braucht vor dem Arbeitsgebietslehrgang die Grundlehrgangsprüfung. -/
theorem beispiel_zulassung_lehrgang :
    abs2NichtEntgegen .erstausbildung .arbeitsgebiet false = false ∧
    abs2NichtEntgegen .erstausbildung .arbeitsgebiet true = true ∧
    abs2NichtEntgegen .weiteresArbeitsgebiet .arbeitsgebiet false = true ∧
    abs2NichtEntgegen .erstausbildung .grund false = true := by
  decide

/-- Die Richtzahl des § 31 Abs 3: Zu einem Lehrgang ‚sollen‘ nicht mehr als 20 zugelassen werden. Die Überschreitung ist keine
gesetzliche Unzulässigkeit; `nachRichtzahl` sagt nur, ob die Zahl eingehalten ist.

@key 10002703/p31/abs3 -/
def nachRichtzahl (zugelassene : Nat) : Bool := decide (zugelassene ≤ 20)

/-- Hindern die Fehlstunden die Fortsetzung (§ 32 Abs 3)? Mehr als ein Viertel der vorgesehenen Vortragsstunden versäumt: ja
(`true`); `false` heißt nur, dass dieser Grund nicht entgegensteht.
Versäumte Stunden über den vorgesehenen sind keine mögliche Eingabe (`none`), ebenso ein Lehrgang ohne Stunden.

@key 10002703/p32/abs3 -/
def versaeumnisHindert (vorgeseheneStunden versaeumteStunden : Nat) : Option Bool :=
  if vorgeseheneStunden = 0 || decide (vorgeseheneStunden < versaeumteStunden) then none
  else some (decide (vorgeseheneStunden < 4 * versaeumteStunden))

/-- Die Viertelgrenze: genau ein Viertel schadet nicht, eine Stunde mehr schon. -/
theorem beispiel_versaeumnis :
    versaeumnisHindert 200 50 = some false ∧ versaeumnisHindert 200 51 = some true ∧
    versaeumnisHindert 201 50 = some false ∧ versaeumnisHindert 201 51 = some true ∧
    versaeumnisHindert 10 11 = none := by
  decide

/-! ## §§ 34 bis 37, 40: Termine, Urlaub, Senat -/

/-- Liegt der Prüfungstag höchstens einen Monat nach dem Lehrgangsende (§ 34 Abs 1)? **Lesarten:** Der Zeitraum liegt „zwischen“ Ende und
Prüfung; ob der Tag nach dem Monatstag noch passt, ist `offen`. Ein Tag vor oder am Lehrgangsende ist keine mögliche
Eingabe (`none`, **Lesart**: zwischen Ende und Prüfung liegt ein Zeitraum); ebenso ein Lehrgangsende vor 2000 (dafür rechnet der Kalender nicht). Fällt der Monatstag auf einen freien Tag, sagt der Text nichts
zur Verschiebung: dazwischen `offen`. Die Frist bindet die Ministerin oder den Minister.

@key 10002703/p34/abs1 -/
def terminImMonat (lehrgangsende pruefungstag : Datum) : Option Wertung :=
  if Datum.le pruefungstag lehrgangsende || decide (lehrgangsende.jahr < 2000) then none
  else
    let e := Datum.plusMonate lehrgangsende 1
    some ((Grundlagen.Fristende.Ende.aus e.toTag
      (max (Grundlagen.Fristende.fristendeAvg33 e).toTag (e.toTag + 1))).rechtzeitig pruefungstag.toTag)

/-- Ein Monat vom 8. März: 8. April ist sicher rechtzeitig, 9. April offen, 10. April zu spät; endet der Monat am Samstag (10. April 2027), ist der Montag offen. -/
theorem beispiel_pruefungstermin :
    terminImMonat ⟨2027, 3, 8⟩ ⟨2027, 4, 8⟩ = some .ja ∧
    terminImMonat ⟨2027, 3, 8⟩ ⟨2027, 4, 9⟩ = some .offen ∧
    terminImMonat ⟨2027, 3, 8⟩ ⟨2027, 4, 10⟩ = some .nein ∧
    terminImMonat ⟨2027, 3, 10⟩ ⟨2027, 4, 12⟩ = some .offen ∧
    terminImMonat ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ = some .ja ∧
    terminImMonat ⟨2027, 3, 8⟩ ⟨2027, 3, 8⟩ = none := by
  decide +kernel

/-- Wie eine Prüfung ausgeht, wenn die Anwärterin oder der Anwärter nicht antritt oder zurücktritt (§ 34 Abs 3). -/
inductive Antritt where
  /-- Nicht bestanden (unentschuldbar). -/
  | giltAlsNichtBestanden
  /-- Ein neuer Termin ist festzulegen. -/
  | neuerTermin
  /-- Die Entschuldbarkeit ist nicht geklärt. -/
  | offen
  deriving Repr, DecidableEq

/-- Die Folge eines Nichtantritts oder Rücktritts (§ 34 Abs 3); `entschuldbar` ist eine Wertung.

@key 10002703/p34/abs3 -/
def nichtantritt : Wertung → Antritt
  | .ja => .neuerTermin
  | .nein => .giltAlsNichtBestanden
  | .offen => .offen

/-- Der Prüfungsurlaub in Arbeitstagen (§ 35; für Mahnsachen nach § 46 Abs 2 Z 3 ein Tag).

@key 10002703/p35
@key 10002703/p46/abs2/z3 -/
def pruefungsurlaubTage (art : Ausbildungsart) (l : Lehrgang) : Option Nat :=
  match art, l with
  | .mahnsachenAltbestellung, .arbeitsgebiet => some 1
  | .mahnsachenAltbestellung, .grund => none
  | .weiteresArbeitsgebiet, .grund => none
  | .erstausbildung, .grund => some 5
  | _, .arbeitsgebiet => some 10

/-- Die Zahlen: fünf Tage nach dem Grundlehrgang, zehn nach dem Arbeitsgebietslehrgang. -/
theorem beispiel_urlaub :
    pruefungsurlaubTage .erstausbildung .grund = some 5 ∧ pruefungsurlaubTage .erstausbildung .arbeitsgebiet = some 10 ∧
    pruefungsurlaubTage .mahnsachenAltbestellung .arbeitsgebiet = some 1 ∧
    pruefungsurlaubTage .mahnsachenAltbestellung .grund = none ∧ pruefungsurlaubTage .weiteresArbeitsgebiet .grund = none := by
  decide

/-- Die Bestellung als Prüfungskommissär gilt fünf Jahre (§ 36).

@key 10002703/p36 -/
def bestellungsdauerJahre : Nat := 5

/-- Eine Prüfungskommissärin oder ein Prüfungskommissär im Senat. -/
structure Kommissaer where
  /-- Zur Ausübung des Richteramtes befähigt. -/
  richteramtsbefaehigt : Bool
  /-- Rechtspfleger. -/
  rechtspfleger : Bool
  /-- Steht zur Anwärterin oder zum Anwärter in einem Angehörigkeitsverhältnis nach § 34 Richterdienstgesetz (§ 37 Abs 2). -/
  angehoerig : Bool
  deriving Repr, DecidableEq

/-- Ist der Senat nach § 37 richtig besetzt (die Bestellung nach § 36 wird vorausgesetzt)? Drei Mitglieder; zwei richteramtsbefähigt, darunter die oder der Vorsitzende; ein Rechtspfleger,
der nicht zu den beiden gehört (**Lesart**: jede Person füllt nur einen der drei Plätze); niemand angehörig.

@key 10002703/p37/abs1
@key 10002703/p37/abs2 -/
def senatRichtig (vorsitz zweiter dritter : Kommissaer) : Bool :=
  !vorsitz.angehoerig && !zweiter.angehoerig && !dritter.angehoerig &&
    vorsitz.richteramtsbefaehigt &&
    ((zweiter.richteramtsbefaehigt && dritter.rechtspfleger) || (dritter.richteramtsbefaehigt && zweiter.rechtspfleger))

/-- Muster: richterlich befähigte Person. -/
def musterRichter : Kommissaer := ⟨true, false, false⟩
/-- Muster: Rechtspfleger. -/
def musterRechtspfleger : Kommissaer := ⟨false, true, false⟩

/-- Zwei Richter und ein Rechtspfleger, der Vorsitz bei einem Richter. -/
theorem beispiel_senat :
    senatRichtig musterRichter musterRichter musterRechtspfleger = true ∧
    senatRichtig musterRichter musterRechtspfleger musterRichter = true ∧
    senatRichtig musterRechtspfleger musterRichter musterRichter = false ∧
    senatRichtig musterRichter musterRichter musterRichter = false ∧
    senatRichtig musterRichter musterRichter ⟨false, true, true⟩ = false := by
  decide

/-- Höchstens vier Anwärterinnen und Anwärter können gemeinsam mündlich geprüft werden (§ 40 Abs 1).

@key 10002703/p40/abs1 -/
def muendlicheGruppeZulaessig (anzahl : Nat) : Bool := decide (1 ≤ anzahl) && decide (anzahl ≤ 4)

/-! ## §§ 38, 39, 46 Abs 2: Form der Prüfung -/

/-- Die Teile einer Prüfung (§ 38). -/
structure Form where
  schriftlich : Bool
  muendlich : Bool
  deriving Repr, DecidableEq

/-- Grundlehrgang: nur mündlich; Arbeitsgebiet: schriftlich, dann mündlich (§ 38).

@key 10002703/p38 -/
def pruefungsform : Lehrgang → Form
  | .grund => ⟨false, true⟩
  | .arbeitsgebiet => ⟨true, true⟩

/-- Die Höchstdauer der schriftlichen Arbeit in Stunden an einem Tag (§ 39 Abs 1: neun; § 46 Abs 2 Z 4 für Mahnsachen: vier, dort als
festzusetzende Dauer).

@key 10002703/p39/abs1/satz1
@key 10002703/p46/abs2/z4
@nicht-modelliert 10002703/p39/abs1/satz2: wer die Arbeiten bestimmt; Zuständigkeit ohne Folge für die Note.
@nicht-modelliert 10002703/p39/abs1/satz3: Gegenstand der Arbeiten (Aufgaben aus dem Wirkungsbereich); eine Vorgabe an den Vorsitzenden ohne Rechtsfolge für den Antritt.
@nicht-modelliert 10002703/p39/abs1/satz4: Vermerk der Uhrzeiten auf der Arbeit; Beweis, ob die Höchstdauer eingehalten wurde, kein eigener Ausschlussgrund. -/
def schriftlichHoechstStunden : Ausbildungsart → Nat
  | .mahnsachenAltbestellung => 4
  | _ => 9

/-- Die Grundlehrgangsprüfung hat keinen schriftlichen Teil; bei der Mahnsachenausbildung sind es vier statt neun Stunden. -/
theorem rpflg_beispiel_form :
    pruefungsform .grund = ⟨false, true⟩ ∧ pruefungsform .arbeitsgebiet = ⟨true, true⟩ ∧
    schriftlichHoechstStunden .erstausbildung = 9 ∧ schriftlichHoechstStunden .mahnsachenAltbestellung = 4 ∧
    muendlicheGruppeZulaessig 4 = true ∧ muendlicheGruppeZulaessig 5 = false ∧ muendlicheGruppeZulaessig 0 = false ∧
    nachRichtzahl 20 = true ∧ nachRichtzahl 21 = false := by
  decide

/-! ## § 41: Note und Abstimmung -/

/-- Die vier Noten des § 41 Abs 1, von der besten zur schlechtesten. -/
inductive Note where
  /-- Ausgezeichnet. -/
  | ausgezeichnet
  /-- Sehr gut. -/
  | sehrGut
  /-- Gut. -/
  | gut
  /-- Nicht genügend. -/
  | nichtGenuegend
  deriving Repr, DecidableEq

/-- Rang: 0 ist die beste Note. -/
def Note.rang : Note → Nat
  | .ausgezeichnet => 0
  | .sehrGut => 1
  | .gut => 2
  | .nichtGenuegend => 3

/-- Die Note mit dem Rang (ab 3 `nichtGenuegend`). -/
def Note.vonRang : Nat → Note
  | 0 => .ausgezeichnet
  | 1 => .sehrGut
  | 2 => .gut
  | _ => .nichtGenuegend

/-- Die Zahl der Stimmen für eine Note. -/
def stimmenFuer (stimmen : List Note) (n : Note) : Nat := stimmen.count n

/-- Die Zuzählung des § 41 Abs 2 Satz 3: Jede Stimme, die nicht die Mehrheit hat, wird, solange keine Note zwei Stimmen hat, von der besten
abgegebenen Note zur nächstschlechteren Note der Skala gezählt. `zaehlung` sind die Stimmen je Note; `fuel` beschränkt die Schritte. -/
def zuzaehlen : Nat → Nat → Nat → Nat → Nat → Note
  | 0, _, _, _, _ => .nichtGenuegend
  | fuel + 1, a, s, g, n =>
    if 2 ≤ a then .ausgezeichnet
    else if 2 ≤ s then .sehrGut
    else if 2 ≤ g then .gut
    else if 2 ≤ n then .nichtGenuegend
    else if a = 1 then zuzaehlen fuel 0 (s + 1) g n
    else if s = 1 then zuzaehlen fuel a 0 (g + 1) n
    else zuzaehlen fuel a s 0 (n + g)

/-- Das Prüfungsergebnis bei drei Stimmen (§ 41 Abs 2): absolute Mehrheit, sonst Zuzählung.

@key 10002703/p41/abs2/satz2
@key 10002703/p41/abs2/satz3
@nicht-modelliert 10002703/p41/abs2/satz1: Reihenfolge der Abstimmung; das Ergebnis hängt davon nicht ab (`reihenfolge_unerheblich`). -/
def ergebnis (x y z : Note) : Note :=
  let st := [x, y, z]
  zuzaehlen 4 (stimmenFuer st .ausgezeichnet) (stimmenFuer st .sehrGut) (stimmenFuer st .gut)
    (stimmenFuer st .nichtGenuegend)

/-- Bestanden ist, wer eine andere Note als ‚nicht genügend‘ erhält (§ 41 Abs 3).

@key 10002703/p41/abs3 -/
def bestanden (x y z : Note) : Bool := ergebnis x y z != .nichtGenuegend

/-- Der Rang der mittleren von drei Stimmen. -/
def mittlererRang (x y z : Note) : Nat :=
  max (min x.rang y.rang) (min (max x.rang y.rang) z.rang)

/-- Das Ergebnis ist in jedem Fall die mittlere der drei Stimmen. -/
theorem ergebnis_ist_mitte (x y z : Note) : ergebnis x y z = Note.vonRang (mittlererRang x y z) := by
  cases x <;> cases y <;> cases z <;> rfl

example : ergebnis .gut .nichtGenuegend .ausgezeichnet = Note.vonRang (mittlererRang .gut .nichtGenuegend .ausgezeichnet) :=
  ergebnis_ist_mitte _ _ _

/-- Nicht bestanden ist genau dann, wenn mindestens zwei Stimmen auf ‚nicht genügend‘ lauten. -/
theorem nicht_bestanden_gdw (x y z : Note) :
    bestanden x y z = false ↔ 2 ≤ stimmenFuer [x, y, z] .nichtGenuegend := by
  cases x <;> cases y <;> cases z <;> decide

example : bestanden .nichtGenuegend .gut .nichtGenuegend = false :=
  (nicht_bestanden_gdw _ _ _).mpr (by decide)

/-- Haben zwei dieselbe Note, ist sie das Ergebnis, gleich was die dritte Stimme sagt. -/
theorem mehrheit_entscheidet (x y : Note) : ergebnis x x y = x ∧ ergebnis x y x = x ∧ ergebnis y x x = x := by
  cases x <;> cases y <;> exact ⟨rfl, rfl, rfl⟩

example : ergebnis .gut .sehrGut .gut = .gut := (mehrheit_entscheidet .gut .sehrGut).2.1

/-- Die Reihenfolge der Abstimmung (§ 41 Abs 2 Satz 1) ändert das Ergebnis nicht. -/
theorem reihenfolge_unerheblich (x y z : Note) :
    ergebnis x y z = ergebnis y x z ∧ ergebnis x y z = ergebnis z y x := by
  cases x <;> cases y <;> cases z <;> exact ⟨rfl, rfl⟩

example : ergebnis .gut .sehrGut .nichtGenuegend = ergebnis .sehrGut .gut .nichtGenuegend :=
  (reihenfolge_unerheblich _ _ _).1

/-- Drei verschiedene Noten: ausgezeichnet, gut und nicht genügend ergeben gut; die Stimme ‚ausgezeichnet‘ wandert über ‚sehr gut‘. -/
theorem beispiel_abstimmung :
    ergebnis .ausgezeichnet .gut .nichtGenuegend = .gut ∧
    ergebnis .ausgezeichnet .sehrGut .gut = .sehrGut ∧
    ergebnis .sehrGut .gut .nichtGenuegend = .gut ∧
    ergebnis .nichtGenuegend .nichtGenuegend .ausgezeichnet = .nichtGenuegend ∧
    bestanden .nichtGenuegend .gut .gut = true ∧ bestanden .nichtGenuegend .gut .nichtGenuegend = false := by
  decide

/-! ## § 42: Wiederholung -/

/-- Steht § 42 einem (neuerlichen) Antritt nicht entgegen? Weitere Voraussetzungen des Antritts prüft die Funktion nicht. `nichtBestanden` zählt die bisher nicht bestandenen Antritte dieser Prüfung;
`teilnahmeWiederholt` sagt, ob seit dem letzten Fehlschlag neuerlich am Lehrgang teilgenommen wurde. **Lesart:** Gezählt wird je Prüfung (Grundlehrgang und
Arbeitsgebiet getrennt).

@key 10002703/p42 -/
def paragraph42StehtNichtEntgegen (nichtBestanden : Nat) (teilnahmeWiederholt : Bool) : Bool :=
  match nichtBestanden with
  | 0 => true
  | 1 => teilnahmeWiederholt
  | _ => false

/-- Nach zwei nicht bestandenen Antritten ist Schluss, ohne neuerlichen Lehrgang schon nach einem. -/
theorem hoechstens_zwei_antritte (n : Nat) (t : Bool) (h : 2 ≤ n) : paragraph42StehtNichtEntgegen n t = false := by
  match n, h with
  | n + 2, _ => rfl

example : paragraph42StehtNichtEntgegen 2 true = false := hoechstens_zwei_antritte 2 true (by decide)

/-- Beispiele zu § 42 und § 34 Abs 3. -/
theorem beispiel_wiederholung :
    paragraph42StehtNichtEntgegen 0 false = true ∧ paragraph42StehtNichtEntgegen 1 true = true ∧ paragraph42StehtNichtEntgegen 1 false = false ∧
    paragraph42StehtNichtEntgegen 2 true = false ∧ nichtantritt .nein = .giltAlsNichtBestanden ∧ nichtantritt .ja = .neuerTermin ∧
    nichtantritt .offen = .offen ∧ bestellungsdauerJahre = 5 := by
  decide

/-! ## § 43: Firmenbuchlehrgang beim Oberlandesgericht -/

/-- Kann die Ministerin oder der Minister die Abhaltung eines Firmenbuch-Arbeitsgebietslehrganges der Präsidentin oder dem Präsidenten
eines Oberlandesgerichtes übertragen (§ 43 Abs 1)? Nur wenn als Teilnehmer nur Anwärter des Sprengels in Betracht kommen oder andere
dienstliche Gründe die Übertragung notwendig machen. Die Übertragung bleibt ein ‚kann‘.

@key 10002703/p43/abs1 -/
def uebertragungMoeglich (nurSprengelTeilnehmer : Bool) (andereGruendeNotwendig : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool nurSprengelTeilnehmer) andereGruendeNotwendig

/-- Ohne Sprengelfall entscheidet die Wertung über andere Gründe. -/
theorem rpflg_beispiel_uebertragung :
    uebertragungMoeglich true .nein = .ja ∧ uebertragungMoeglich false .nein = .nein ∧
    uebertragungMoeglich false .offen = .offen := by
  decide

/-- Auch bei nur einer vorgesehenen Stunde wird gerechnet; alle Stunden versäumt ist mehr als ein Viertel. -/
example : versaeumnisHindert 1 0 = some false ∧ versaeumnisHindert 1 1 = some true ∧ versaeumnisHindert 0 0 = none := by decide

end AustrianLawLean.RPflG.Pruefung
