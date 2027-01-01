import AustrianLawLean.BDG.Dienstzeit
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bundesbeamte: Begriffe der Dienstzeit, Ruhezeiten, Nachtarbeit und Ausnahmen (§§ 47a, 48c bis 48f BDG 1979)

Fassung: Gesetzesnummer `10008470`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979):
§ 47a (`NOR40093367`), § 48c (`NOR12112453`), § 48d (`NOR12112454`), § 48e (`NOR12112455`), § 48f (`NOR40274167`).

Geltung: Text, wie er am 1. Jänner 2027 gilt (§ 48f seit 30. Dezember 2025). Personenkreis: Beamtinnen und Beamte des Bundes; für
die Gruppen des § 48f Abs 1, 2 und 4 gilt Teil davon nicht.

Zitate:
* **§ 48c BDG:** „Nach Beendigung der Tagesdienstzeit ist dem Beamten eine ununterbrochene Ruhezeit von mindestens elf Stunden
  zu gewähren.“
* **§ 48d Abs 1 BDG:** „Dem Beamten ist eine ununterbrochene wöchentliche Ruhezeit (Wochenruhezeit) von mindestens 35 Stunden
  einschließlich der täglichen Ruhezeit zu gewähren.“
* **§ 48e Abs 1 BDG:** „Die Dienstzeit des Beamten, der regelmäßig in der Zeit zwischen 22 Uhr und 6 Uhr mindestens drei Stunden
  seiner dienstlichen Tätigkeit nachzugehen hat (Nachtarbeit), darf je 24-Stunden-Zeitraum im Durchschnitt von 14 Kalendertagen acht
  Stunden nicht überschreiten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Zu §§ 47a und 48c bis 48f wurde nicht abgefragt. Die Höchstgrenzen stehen in `Dienstzeit` (VwGH dort).

## Befunde

* **Elf und fünfunddreißig Stunden:** Eine Ruhezeit von genau elf Stunden nach dem Dienst und eine Wochenruhe von genau 35 Stunden
  genügen (`bdg_ruhezeit_grenzen`).
* **Führung mit Zulage:** Vorgesetzte, deren Mehrleistungen durch Fixgehalt oder Zulage abgegolten gelten, haben die Höchstgrenzen und
  Ruhezeiten der §§ 48a bis 48d nicht (`bdg_vorgesetzte_ausgenommen`).

## Annahmen

* Zeiten in Minuten; „regelmäßig“ mindestens drei Stunden in der Nacht ist eine Feststellung des Aufrufers.
* Wird die Wochenruhe unterschritten, ist die Verlängerung in der folgenden Woche die Differenz zu den 35 Stunden.
* Die Ausnahme für spezifische staatliche Tätigkeiten (Abs 2) greift nur „insoweit“, als die Besonderheiten zwingend entgegenstehen;
  das ist eine Wertung je Bestimmung, und die Liste der sieben Tätigkeiten ist mit „insbesondere“ eingeleitet.

## Nicht modelliert

* Die Verordnung nach § 48e Abs 2 (welche Tätigkeiten Nachtschwerarbeit sind) und das Krankenanstalten-Arbeitszeitgesetz selbst.

@nicht-modelliert p48e/abs4/satz2: die §§ 38 bis 40 gelten für die Zuweisung nach Abs 4 nicht; Verweisungsausschluss ohne eigene Rechnung

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 47a, 48c bis 48f BDG (Begriffe, Ruhezeit, Wochenruhe, Nachtarbeit, Ausnahmen) | `bdg_ruhezeit_grenzen`, `bdg_vorgesetzte_ausgenommen`, `bdg_nachtschwerarbeit_streng`

namespace AustrianLawLean.BDG.Ruhezeit

open AustrianLawLean.Grundlagen.Wertung

/-! ## Begriffe (§ 47a BDG)

@nicht-modelliert p47a/t1/satz1: Einleitung der Begriffsbestimmungen
@nicht-modelliert p47a/z1/satz1: Einleitung „Dienstzeit die Zeit“
@nicht-modelliert p47a/z2/satz1: Einleitung „Mehrdienstleistung“
@nicht-modelliert p47a/z2/litd: aufgehoben
-/

/-- Arten von Zeiten im Zusammenhang mit dem Dienst. -/
inductive Zeitart where
  /-- Im Dienstplan vorgeschriebene Dienststunden. -/
  | dienstplan
  /-- Dienststellenbereitschaft. -/
  | dienststellenbereitschaft
  /-- Journaldienst. -/
  | journaldienst
  /-- Mehrdienstleistung. -/
  | mehrdienstleistung
  /-- Rufbereitschaft (§ 50 Abs 3). -/
  | rufbereitschaft
  /-- Wohnungsbereitschaft (§ 50 Abs 2). -/
  | wohnungsbereitschaft
  deriving DecidableEq, Repr

/-- § 47a Z 1: Zählt die Zeit zur Dienstzeit? § 50 Abs 3 schließt die Rufbereitschaft aus; die Wohnungsbereitschaft nennt Z 1 nicht.
    @key p47a/z1/lita @key p47a/z1/litb @key p47a/z1/litc @key p47a/z1/litd -/
def istDienstzeit : Zeitart → Option Bool
  | .dienstplan | .dienststellenbereitschaft | .journaldienst | .mehrdienstleistung => some true
  | .rufbereitschaft => some false
  | .wohnungsbereitschaft => none

/-- Bestandteile der Mehrdienstleistung (§ 47a Z 2). -/
inductive Mehrdienstteil where
  /-- Überstunden (lit a). -/
  | ueberstunden
  /-- Teile des Journaldienstes, in denen dienstliche Tätigkeit zu erbringen ist (lit b). -/
  | journaldienstTaetigkeit
  /-- Über die dienstplanmäßige Zeit hinaus Geleistetes, das im Vierteljahr 1 : 1 in Freizeit ausgeglichen wird (lit c). -/
  | ausgeglichenEinsZuEins
  /-- Journaldienstbereitschaft ohne Tätigkeit. -/
  | journaldienstBereitschaft
  deriving DecidableEq, Repr

/-- § 47a Z 2: Ist der Teil Mehrdienstleistung? @key p47a/z2/lita @key p47a/z2/litb @key p47a/z2/litc -/
def istMehrdienstleistung : Mehrdienstteil → Bool
  | .ueberstunden | .journaldienstTaetigkeit | .ausgeglichenEinsZuEins => true
  | .journaldienstBereitschaft => false

/-- § 47a Z 3 und 4: Tagesdienstzeit und Wochendienstzeit sind die Dienstzeit in 24 Stunden bzw. von Montag bis Sonntag.
    @key p47a/z3 @key p47a/z4 -/
def zeitraumStunden (woche : Bool) : Nat := if woche then 7 * 24 else 24

example : istDienstzeit .dienstplan = some true ∧ istDienstzeit .dienststellenbereitschaft = some true ∧
    istDienstzeit .journaldienst = some true ∧ istDienstzeit .mehrdienstleistung = some true ∧ istDienstzeit .rufbereitschaft = some false ∧
    istDienstzeit .wohnungsbereitschaft = none ∧ istMehrdienstleistung .ueberstunden = true ∧
    istMehrdienstleistung .journaldienstTaetigkeit = true ∧ istMehrdienstleistung .ausgeglichenEinsZuEins = true ∧
    istMehrdienstleistung .journaldienstBereitschaft = false ∧ zeitraumStunden true = 168 ∧ zeitraumStunden false = 24 := by
  decide

/-! ## Geltung der Schutzbestimmungen (§ 48f BDG)

@nicht-modelliert p48f/abs3: Fürsorgeauftrag für die ausgenommenen Fälle (größtmöglicher Schutz); keine Zahl
@nicht-modelliert p48f/abs2/s1: Schlusswort mit der Beschränkung („insoweit“); als Wertung in `schutzgeltung` abgebildet, Schlüssel dort
@nicht-modelliert p48f/abs4/s1/satz1: Anwendung des Krankenanstalten-Arbeitszeitgesetzes (das selbst nicht modelliert ist); das Ergebnis heißt `kaAzg`
-/

/-- Ausgangsgruppe für § 48f. -/
inductive Personengruppe where
  /-- Keine Besonderheit. -/
  | allgemein
  /-- Vorgesetzte mit Fixgehalt oder Zulage, die Mehrleistungen abgelten (Abs 1). -/
  | vorgesetzteMitAbgeltung
  /-- Spezifische staatliche Tätigkeit, die keinen Aufschub duldet (Abs 2 Z 1 bis 7 und andere). -/
  | spezifischeTaetigkeit
  /-- Universitätslehrer und Ärzte der Medizinischen Universität (Abs 4 Z 1) oder Gesundheitsberufe in Heeresspitälern,
      forensisch-therapeutischen Zentren und Justizanstalten (Abs 4 Z 2). -/
  | gesundheitsberufe
  deriving DecidableEq, Repr

/-- Bestimmungen, um deren Geltung es geht. -/
inductive Regelung where
  /-- §§ 48a bis 48d. -/
  | hoechstgrenzenUndRuhe
  /-- § 48e Abs 1 und 2 (Nachtarbeit). -/
  | nachtarbeit
  /-- § 48e Abs 3 und 4 (Untersuchung und Arbeitsplatzwechsel). -/
  | nachtarbeiterschutz
  /-- § 47a (Begriffe). -/
  | begriffe
  deriving DecidableEq, Repr

/-- Welches Recht gilt. -/
inductive Schutzgeltung where
  /-- Die Bestimmung des BDG gilt. -/
  | gilt
  /-- Die Bestimmung gilt nicht. -/
  | giltNicht
  /-- Es gilt das Krankenanstalten-Arbeitszeitgesetz. -/
  | kaAzg
  /-- Vom Gericht oder der Behörde zu beurteilen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 48f Abs 1, 2 und 4. `zwingendEntgegen` ist die Wertung nach Abs 2, `betriebSonstUnentbehrlich` heißt, die Tätigkeit ist in diesen
    Bereichen sonst zur Aufrechterhaltung des Betriebes ununterbrochen erforderlich (Abs 4 Schlussteil Satz 2).
    @key p48f/abs1 @key p48f/abs2/satz1 @key p48f/abs2/z1 @key p48f/abs2/z2 @key p48f/abs2/z3 @key p48f/abs2/z4
    @key p48f/abs2/z5 @key p48f/abs2/z6 @key p48f/abs2/z7 @key p48f/abs4/satz1 @key p48f/abs4/z1 @key p48f/abs4/z2
    @key p48f/abs4/s1/satz2 -/
def schutzgeltung (g : Personengruppe) (r : Regelung) (zwingendEntgegen : Wertung) (betriebSonstUnentbehrlich : Bool) : Schutzgeltung :=
  match g with
  | .allgemein => .gilt
  | .vorgesetzteMitAbgeltung =>
    if r = .hoechstgrenzenUndRuhe || r = .nachtarbeit then .giltNicht else .gilt
  | .spezifischeTaetigkeit =>
    if r = .begriffe then .gilt
    else match zwingendEntgegen with
      | .ja => .giltNicht
      | .nein => .gilt
      | .offen => .offen
  | .gesundheitsberufe =>
    if r = .nachtarbeiterschutz then .gilt else if betriebSonstUnentbehrlich then .gilt else .kaAzg

/-- Befund: Vorgesetzte mit Abgeltung haben die Höchstgrenzen und Ruhezeiten nicht, die Untersuchung für Nachtarbeiter aber schon. -/
theorem bdg_vorgesetzte_ausgenommen : schutzgeltung .vorgesetzteMitAbgeltung .hoechstgrenzenUndRuhe .offen false = .giltNicht ∧
    schutzgeltung .vorgesetzteMitAbgeltung .nachtarbeiterschutz .offen false = .gilt := by
  decide

example : schutzgeltung .allgemein .nachtarbeit .ja true = .gilt ∧ schutzgeltung .vorgesetzteMitAbgeltung .nachtarbeit .nein false = .giltNicht ∧
    schutzgeltung .vorgesetzteMitAbgeltung .begriffe .nein false = .gilt ∧
    schutzgeltung .spezifischeTaetigkeit .hoechstgrenzenUndRuhe .ja false = .giltNicht ∧
    schutzgeltung .spezifischeTaetigkeit .hoechstgrenzenUndRuhe .nein false = .gilt ∧
    schutzgeltung .spezifischeTaetigkeit .nachtarbeit .offen false = .offen ∧
    schutzgeltung .spezifischeTaetigkeit .begriffe .ja false = .gilt ∧
    schutzgeltung .gesundheitsberufe .hoechstgrenzenUndRuhe .nein false = .kaAzg ∧
    schutzgeltung .gesundheitsberufe .begriffe .nein false = .kaAzg ∧
    schutzgeltung .gesundheitsberufe .nachtarbeit .nein true = .gilt ∧
    schutzgeltung .gesundheitsberufe .nachtarbeiterschutz .nein false = .gilt := by
  decide

/-- Ergebnis einer Prüfung einer Schutzbestimmung. -/
inductive Befund where
  /-- Die Vorgabe ist eingehalten. -/
  | eingehalten
  /-- Die Vorgabe ist nicht eingehalten. -/
  | verletzt
  /-- Die Bestimmung gilt für diese Person nicht. -/
  | nichtAnwendbar
  /-- Offen, ob sie gilt, oder es gilt ein anderes Gesetz. -/
  | offen
  deriving DecidableEq, Repr

/-- Wendet die Geltung auf eine Prüfung an: Gilt die Bestimmung nicht, wird nichts geprüft. -/
def pruefen (g : Schutzgeltung) (eingehalten : Bool) : Befund :=
  match g with
  | .gilt => if eingehalten then .eingehalten else .verletzt
  | .giltNicht => .nichtAnwendbar
  | .kaAzg | .offen => .offen

/-! ## Ruhezeit und Wochenruhe (§§ 48c, 48d BDG) -/

/-- § 48c: Nach der Tagesdienstzeit mindestens elf Stunden ununterbrochene Ruhe.
    @key p48c/t1 -/
def ruhezeitGewaehrt (g : Schutzgeltung) (ruheMinuten : Nat) : Befund := pruefen g (decide (11 * 60 ≤ ruheMinuten))

/-- § 48d Abs 1 Satz 1: Wochenruhezeit mindestens 35 Stunden einschließlich der täglichen Ruhe.
    @key p48d/abs1/satz1 -/
def wochenruheGewaehrt (g : Schutzgeltung) (ruheMinuten : Nat) : Befund := pruefen g (decide (35 * 60 ≤ ruheMinuten))

/-- § 48d Abs 1 Satz 2: Die Wochenruhe schließt grundsätzlich den Sonntag ein, ausnahmsweise (wichtige dienstliche Gründe) einen anderen Tag.
    @key p48d/abs1/satz2 -/
def wochenruheTagZulaessig (schliesstSonntagEin anderenTagAlsErsatz wichtigeDienstlicheGruende : Bool) : Bool :=
  schliesstSonntagEin || (wichtigeDienstlicheGruende && anderenTagAlsErsatz)

/-- § 48d Abs 2: Bei Unterschreitung verlängert sich die Wochenruhe der nächsten Kalenderwoche um das Fehlende (Minuten). -/
def wochenruheNachholMinuten (ruheMinuten : Nat) : Nat := 35 * 60 - ruheMinuten

/-- Die Nachholzeit nach Abs 2 samt Geltung. @key p48d/abs2 -/
def wochenruheNaechsteWoche (ruheMinuten : Nat) : Nat := 35 * 60 + wochenruheNachholMinuten ruheMinuten

/-- Befund: Genau elf und genau 35 Stunden genügen, eine Minute weniger nicht. -/
theorem bdg_ruhezeit_grenzen :
    ruhezeitGewaehrt .gilt 660 = .eingehalten ∧ ruhezeitGewaehrt .gilt 659 = .verletzt ∧
    wochenruheGewaehrt .gilt 2100 = .eingehalten ∧ wochenruheGewaehrt .gilt 2099 = .verletzt := by
  decide

example : ruhezeitGewaehrt .giltNicht 0 = .nichtAnwendbar ∧ ruhezeitGewaehrt .kaAzg 900 = .offen ∧
    ruhezeitGewaehrt .offen 900 = .offen ∧ wochenruheTagZulaessig true false false = true ∧
    wochenruheTagZulaessig false true true = true ∧ wochenruheTagZulaessig false true false = false ∧
    wochenruheTagZulaessig false false true = false ∧ wochenruheNachholMinuten 2000 = 100 ∧ wochenruheNachholMinuten 2100 = 0 ∧
    wochenruheNaechsteWoche 2000 = 2200 ∧ wochenruheNaechsteWoche 2400 = 2100 := by
  decide

/-! ## Nachtarbeit (§ 48e BDG)

@nicht-modelliert p48e/abs2/satz2: Verordnungsermächtigung (welche Tätigkeiten Nachtschwerarbeit sind)
-/

/-- § 48e Abs 1: Nachtarbeiter ist, wer regelmäßig mindestens drei Stunden zwischen 22 und 6 Uhr dienstlich tätig ist.
    @key p48e/abs1 -/
def istNachtarbeiter (regelmaessig : Bool) (minutenZwischen22und6 : Nat) : Bool := regelmaessig && decide (180 ≤ minutenZwischen22und6)

/-- § 48e Abs 1: Bei Nachtarbeitern darf die Dienstzeit im Schnitt von 14 Kalendertagen 8 Stunden je 24 Stunden nicht überschreiten
    (Summe über 14 Tage höchstens 14 · 8 Stunden). -/
def nachtarbeitDurchschnitt (g : Schutzgeltung) (summeMinuten14Tage : Nat) : Befund :=
  pruefen g (decide (summeMinuten14Tage ≤ 14 * 8 * 60))

/-- § 48e Abs 2 Satz 1: Nachtschwerarbeit: in jedem 24-Stunden-Zeitraum mit Nachtarbeit höchstens 8 Stunden (kein Durchschnitt).
    @key p48e/abs2/satz1 -/
def nachtschwerarbeitTag (g : Schutzgeltung) (dienstMinuten : Nat) : Befund := pruefen g (decide (dienstMinuten ≤ 8 * 60))

/-- Befund: Bei Nachtschwerarbeit hilft kein Durchschnitt: ein Tag mit 481 Minuten verletzt, auch wenn die 14-Tage-Summe passt. -/
theorem bdg_nachtschwerarbeit_streng : nachtschwerarbeitTag .gilt 481 = .verletzt ∧ nachtarbeitDurchschnitt .gilt (13 * 480 + 400 + 80) = .eingehalten := by
  decide

/-- § 48e Abs 3: Auf Wunsch Untersuchung vor Übernahme und danach in Abständen von nicht mehr als drei Jahren; die Kosten trägt der Bund.
    `monateSeitLetzter` ist `none`, wenn noch keine stattgefunden hat.
    @key p48e/abs3/satz1 @key p48e/abs3/satz2 -/
def untersuchungZuGewaehren (nachtarbeiter wunsch : Bool) (monateSeitLetzter : Option Nat) : Bool :=
  nachtarbeiter && wunsch && (match monateSeitLetzter with | none => true | some m => decide (36 ≤ m))

/-- § 48e Abs 4: Arbeitsplatz ohne Nachtarbeit bei nachweislich mit der Nachtarbeit verbundenen Beschwerden, im Rahmen der dienstlichen
    Möglichkeiten und bei Eignung. Nicht erfüllt heißt ‚nicht nach Abs 4‘.
    @key p48e/abs4/satz1 -/
def tagesarbeitsplatzZuweisen (nachtarbeiter schwierigkeitenNachweislich imRahmenDerMoeglichkeiten zumutbar geeignet : Bool) : Bool :=
  nachtarbeiter && schwierigkeitenNachweislich && imRahmenDerMoeglichkeiten && zumutbar && geeignet

example : istNachtarbeiter true 180 = true ∧ istNachtarbeiter true 179 = false ∧ istNachtarbeiter false 400 = false ∧
    nachtarbeitDurchschnitt .gilt (14 * 480) = .eingehalten ∧ nachtarbeitDurchschnitt .gilt (14 * 480 + 1) = .verletzt ∧
    nachtschwerarbeitTag .gilt 480 = .eingehalten ∧ nachtschwerarbeitTag .giltNicht 900 = .nichtAnwendbar ∧
    untersuchungZuGewaehren true true none = true ∧ untersuchungZuGewaehren true true (some 36) = true ∧
    untersuchungZuGewaehren true true (some 35) = false ∧ untersuchungZuGewaehren true false none = false ∧
    untersuchungZuGewaehren false true none = false ∧ tagesarbeitsplatzZuweisen true true true true true = true ∧
    tagesarbeitsplatzZuweisen false true true true true = false ∧ tagesarbeitsplatzZuweisen true false true true true = false ∧
    tagesarbeitsplatzZuweisen true true false true true = false ∧ tagesarbeitsplatzZuweisen true true true false true = false ∧
    tagesarbeitsplatzZuweisen true true true true false = false := by
  decide

/-- § 48a Abs 1 bis 5 samt § 48f: Tagesdienstzeit mit Geltung (Anwendung von `Dienstzeit.pruefeTagesdienstzeit`). -/
def tagesdienstzeit (g : Schutzgeltung) (minuten : Nat) (taetigkeitAbs2 ruhezeitVerlaengert ausnahmeAbs5 : Bool) : Befund :=
  pruefen g (Dienstzeit.pruefeTagesdienstzeit minuten taetigkeitAbs2 ruhezeitVerlaengert ausnahmeAbs5 != .unzulaessig)

example : tagesdienstzeit .gilt 780 false false false = .eingehalten ∧ tagesdienstzeit .gilt 781 false false false = .verletzt ∧
    tagesdienstzeit .giltNicht 900 false false false = .nichtAnwendbar ∧ tagesdienstzeit .gilt 781 true true false = .eingehalten := by
  decide

end AustrianLawLean.BDG.Ruhezeit
