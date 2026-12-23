import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EPG.Nichtigkeit

/-!
# Form der Eheschließung: Standesbeamter, Erklärungen, Formmangel und Heilung (§§ 15, 17, 21 EheG)

Zwei Dinge sind zu unterscheiden: Ohne Standesbeamten entsteht gar keine Ehe (§ 15, „Nichtehe“, dagegen braucht es kein Urteil).
Mit Standesbeamten, aber ohne die Form des § 17, entsteht eine Ehe, die **nichtig** ist (§ 21) und bis zum Urteil wirkt (§ 27); sie
kann durch Zusammenleben **geheilt** werden.

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, EheG (Gesetzesnummer `10001871`): § 15 (`NOR40192559`), § 17
(`NOR12024727`), § 21 (`NOR12024735`); frühere Fassung des § 15 bis 30. Juni 2018: `NOR12024723`.

Zitate:
* **§ 15 Abs 1 EheG:** „Eine Ehe kommt nur zustande, wenn die Eheschließung vor einem Standesbeamten stattgefunden hat.“
* **§ 15 Abs 2 EheG:** „Als Standesbeamter im Sinne des Abs. 1 gilt auch, wer, ohne Standesbeamter zu sein, das Amt eines
  Standesbeamten öffentlich ausgeübt und die Eintragung der Ehe in das Ehebuch oder das Zentrale Personenstandsregister
  durchgeführt oder veranlasst hat.“
* **§ 15 Abs 2 EheG in der Fassung bis 30. Juni 2018** (`NOR12024723`), Schluss: „… und die Ehe in das Ehebuch eingetragen hat“.
* **§ 17 Abs 1 EheG:** „Die Ehe wird dadurch geschlossen, daß die Verlobten vor dem Standesbeamten persönlich und bei
  gleichzeitiger Anwesenheit erklären, die Ehe miteinander eingehen zu wollen.“
* **§ 17 Abs 2 EheG:** „Die Erklärungen können nicht unter einer Bedingung oder einer Zeitbestimmung abgegeben werden.“
* **§ 21 Abs 1 EheG:** „Eine Ehe ist nichtig, wenn die Eheschließung nicht in der durch § 17 vorgeschriebenen Form stattgefunden
  hat.“
* **§ 21 Abs 2 EheG:** „Die Ehe ist jedoch als von Anfang an gültig anzusehen, wenn die Ehegatten nach der Eheschließung fünf Jahre
  oder, falls einer von ihnen vorher verstorben ist, bis zu dessen Tode, jedoch mindestens drei Jahre, als Ehegatten miteinander
  gelebt haben, es sei denn, daß bei Ablauf der fünf Jahre oder zur Zeit des Todes des einen Ehegatten die Nichtigkeitsklage
  erhoben ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (Justiz): § 15: 5, § 17: 5, § 21: 1 Treffer, alle gelesen.
* § 15, OGH **RS0055990** (`ECLI:AT:OGH0002:1956:RS0055990`, 3Ob153/56; 1956-03-28): »Wenn der Standesbeamte - obgleich
  gesetzwidrig - von der Annahme ausging, die zur Eheschließung notwendigen Erklärungen der Brautleute seien abgegeben worden, den
  Fall als standesamtlichen ansah und ihn als solchen beurkundete, kann nicht mehr von einer Nichtehe, sondern höchstens von einer
  nichtigen Ehe die Rede sein, die gemäß § 27 EheG nur durch ein gerichtliches Urteil im Ehenichtigkeitsverfahren beseitigt werden
  kann, welche Vorschrift auch nicht im Wege einer Berichtigung nach § 47 PStG umgangen werden kann.« Einordnung: in `formfolge`
  (mit Standesbeamten ist ein Formfehler Nichtigkeit, nicht Nichtehe).
* § 15, OGH **RS0055986** (`ECLI:AT:OGH0002:1962:RS0055986`), **RS0056025** (`ECLI:AT:OGH0002:1972:RS0056025`), **RS0055994**
  (`ECLI:AT:OGH0002:1952:RS0055994`), **RS0105001** (`ECLI:AT:RG00002:1941:RS0105001`): Kriegsfolgen, Konsulate, altes Recht und die
  Trennung von Bestehen und Nichtigkeit: nicht modelliert.
* § 17, OGH **RS0056001** (`ECLI:AT:OGH0002:1969:RS0056001`, 6Ob232/69; 1969-10-08): »Scheinerklärungen und Mentalreservationen sind
  ohne Bedeutung, es gilt was vor dem Standesbeamten erklärt wurde ohne Rücksicht darauf, ob die Erklärung zum Schein erfolgte oder
  der Wille vom Erklärungsinhalt bewußt abwich.« Einordnung: `erklaert` meint die nach außen abgegebene Erklärung.
* § 17, OGH **RS0056347** (`ECLI:AT:OGH0002:1956:RS0056347`): Die Einwilligung des gesetzlichen Vertreters darf bedingt sein,
  muss bei der Eheschließung aber erfüllt sein. Einordnung: betrifft die Einwilligung, nicht die Erklärung der Verlobten; nicht
  modelliert. **RS0045759** (`ECLI:AT:OGH0002:1953:RS0045759`), **RS0056004** (`ECLI:AT:OGH0002:1953:RS0056004`): Berichtigungsverfahren
  und Kriegsfolgen; nicht einschlägig.
* § 21, OGH **RS0056015** (`ECLI:AT:OGH0002:1967:RS0056015`): Eine Mentalreservation ändert an der Gültigkeit der Erklärung nichts.
  Einordnung: wie RS0056001.

## Spannungen

### Bei Klageerhebung am Todestag ist die Heilung offen

**Art:** Ergänzung
**Wortlaut:** § 21 Abs 2: „zur Zeit des Todes des einen Ehegatten die Nichtigkeitsklage erhoben ist“.
**Rechtsprechung:** Zur Reihenfolge am selben Tag ist unter „EheG §21“ nichts verzeichnet.
**Modell:** Klage am Todestag: `offen`; Klage am Tag des Ablaufs der fünf Jahre: die Ehe ist nicht geheilt (die Frist endet mit dem
Ablauf dieses Tages, § 902 ABGB, die Klage ist „bei Ablauf“ erhoben).

## Annahmen

* „Fünf Jahre“ enden mit dem Ablauf des Jahrestags (§ 902 ABGB); es genügt das Zusammenleben bis zum Jahrestag, ein Tag früher
  reicht nicht. Die Frist ist eine Dauer, keine Handlungsfrist: Sie rückt an freien Tagen nicht.
* „Als Ehegatten miteinander gelebt“ ist durchgehend ab der Eheschließung; `zusammenBis` ist der letzte Tag dieses Zusammenlebens.
  Unterbrechungen sind nicht modelliert.
* „Die Klage erhoben ist“: eine anhängige Klage; ein Rücknahmetag ist nicht geführt.
* Die frühere Fassung des § 15 gilt nach dem Tag der Eheschließung (bis 30. Juni 2018); vor 1984 ist der Wortlaut nicht gelesen.

## Nicht modelliert

* Zuständigkeit des Standesbeamten, Trauzeugen, Ehefähigkeitszeugnis (PStG, IPRG).
* Eheschließung im Ausland.
* Folgen der Nichtigkeit (`Nichtigkeitsklage`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 17, 21 EheG (Standesbeamter, Form, Nichtigkeit, Heilung nach fünf Jahren oder bis zum Tod) | `ehegOhneStandesbeamtenKeineEhe`, `ehegHeilungFuenfJahre`, `ehegHeilungBeiTodDreiJahre`, `ehegKlageHindertHeilung`, `ehegScheinstandesbeamterFassungen`, `ehegHeilungUndKlageBeimTod`

namespace AustrianLawLean.EheG.Eheschliessungsform

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Standesbeamter (§ 15) -/

/-- Vor wem die Erklärungen abgegeben wurden. -/
inductive Amtsperson where
  /-- Ein Standesbeamter. -/
  | standesbeamter
  /-- Kein Standesbeamter; `ausgeuebt`: hat das Amt öffentlich ausgeübt; `eingetragen`: hat die Eintragung durchgeführt
      (bis 2018 nur in das Ehebuch); `veranlasst`: hat sie veranlasst (seit 1. Juli 2018). -/
  | ohneAmt (ausgeuebt eingetragen veranlasst : Bool)
  deriving DecidableEq, Repr

/-- § 15: Gilt die Person als Standesbeamter? Maßgebend ist der Tag der Eheschließung: Vor dem 1. Juli 2018 musste sie die Ehe
    selbst in das Ehebuch eingetragen haben. Für Eheschließungen vor dem 1. Jänner 1984 ist der Wortlaut hier nicht gelesen.
    * @key 10001871/p15/abs1
    * @key 10001871/p15/abs2 -/
def vorStandesbeamtem (geschlossen : Datum) : Amtsperson → Wertung
  | .standesbeamter => .ja
  | .ohneAmt ausgeuebt eingetragen veranlasst =>
    if Datum.lt geschlossen ⟨1984, 1, 1⟩ then .offen
    else if Datum.lt geschlossen ⟨2018, 7, 1⟩ then Wertung.ofBool (ausgeuebt && eingetragen)
    else Wertung.ofBool (ausgeuebt && (eingetragen || veranlasst))

/-! ## Form (§§ 17, 21) -/

/-- Die Umstände der Erklärungen nach § 17. -/
structure Erklaerung where
  /-- Beide erklärten persönlich. -/
  persoenlich : Bool
  /-- Beide waren gleichzeitig anwesend. -/
  gleichzeitig : Bool
  /-- Beide erklärten, die Ehe miteinander eingehen zu wollen (nach außen, RS0056001). -/
  erklaert : Bool
  /-- Eine Erklärung stand unter einer Bedingung oder Zeitbestimmung. -/
  bedingtOderBefristet : Bool
  deriving DecidableEq, Repr

/-- § 17: Ist die Form eingehalten?
    * @key 10001871/p17/abs1
    * @key 10001871/p17/abs2 -/
def formEingehalten (e : Erklaerung) : Bool :=
  e.persoenlich && e.gleichzeitig && e.erklaert && !e.bedingtOderBefristet

/-! ## Heilung (§ 21 Abs 2, ebenso § 23 Abs 2) -/

/-- Heilung durch Zusammenleben. `geschlossen`: Eheschließung; `zusammenBis`: letzter Tag des durchgehenden Zusammenlebens als
    Ehegatten; `tod`: Tod des ersten Ehegatten; `klage`: Tag, an dem die Nichtigkeitsklage erhoben wurde. Stirbt einer vor
    Ablauf von fünf Jahren, genügt das Zusammenleben bis zum Tod, mindestens drei Jahre.
    * @key 10001871/p21/abs2
    * @key 10001871/p23/abs2 -/
def geheilt (geschlossen zusammenBis : Datum) (tod klage : Option Datum) : Wertung :=
  let fuenf := geschlossen.plusJahre 5
  let regel : Wertung :=
    if Datum.le fuenf zusammenBis then
      match klage with
      | some k => Wertung.ofBool (Datum.lt fuenf k)
      | none => .ja
    else .nein
  match tod with
  | none => regel
  | some t =>
    if Datum.lt t fuenf then
      if Datum.le t zusammenBis && Datum.le (geschlossen.plusJahre 3) t then
        match klage with
        | none => .ja
        | some k => if Datum.lt k t then .nein else if k = t then .offen else .ja
      else .nein
    else regel

/-! ## Folge -/

/-- Was aus der Eheschließung wird. -/
inductive Formfolge where
  /-- Keine Ehe (§ 15): ohne Urteil. -/
  | keineEhe
  /-- Gültig (Form eingehalten oder geheilt). -/
  | gueltig
  /-- Nichtigkeitsgrund nach § 21 Abs 1; bis zum Urteil wirkt die Ehe (§ 27). -/
  | nichtigkeitsgrund
  /-- Nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- §§ 15, 17, 21: Zuerst die Frage des Standesbeamten, dann die Form, dann die Heilung.
    * @key 10001871/p21/abs1 -/
def formfolge (geschlossen zusammenBis : Datum) (a : Amtsperson) (e : Erklaerung) (tod klage : Option Datum) : Formfolge :=
  match vorStandesbeamtem geschlossen a with
  | .nein => .keineEhe
  | .offen => .offen
  | .ja =>
    if formEingehalten e then .gueltig
    else match geheilt geschlossen zusammenBis tod klage with
      | .ja => .gueltig
      | .nein => .nichtigkeitsgrund
      | .offen => .offen

/-! ## Sätze -/

/-- Ohne Standesbeamten (auch ein Scheinstandesbeamter ohne Eintragung) gibt es keine Ehe, wie lange die Personen auch
    zusammenleben. -/
theorem ehegOhneStandesbeamtenKeineEhe (zusammenBis : Datum) (e : Erklaerung) (tod klage : Option Datum) :
    formfolge ⟨2020, 5, 2⟩ zusammenBis (.ohneAmt true false false) e tod klage = .keineEhe := by
  rfl

/-- Grenztage der Heilung: Lebten die Ehegatten bis zum fünften Jahrestag zusammen, ist die Ehe geheilt, endet das Zusammenleben
    am Vortag, nicht. -/
theorem ehegHeilungFuenfJahre :
    geheilt ⟨2020, 5, 2⟩ ⟨2025, 5, 2⟩ none none = .ja ∧ geheilt ⟨2020, 5, 2⟩ ⟨2025, 5, 1⟩ none none = .nein := by decide

/-- Grenztage beim Tod: Stirbt einer am dritten Jahrestag, ist die Ehe geheilt, am Vortag nicht. Die eingetragene Partnerschaft
    rechnet ebenso mit drei Jahren (§ 19 EPG). -/
theorem ehegHeilungBeiTodDreiJahre :
    geheilt ⟨2020, 5, 2⟩ ⟨2023, 5, 2⟩ (some ⟨2023, 5, 2⟩) none = .ja ∧
    geheilt ⟨2020, 5, 2⟩ ⟨2023, 5, 1⟩ (some ⟨2023, 5, 1⟩) none = .nein ∧
    EPG.Nichtigkeit.geheilt .formmangel ⟨3, true, false, false⟩ = true ∧
    EPG.Nichtigkeit.geheilt .formmangel ⟨2, true, false, false⟩ = false := by decide

/-- Eine beim Ablauf der fünf Jahre erhobene Klage hindert die Heilung, eine später erhobene nicht; am Todestag ist es offen. -/
theorem ehegKlageHindertHeilung :
    geheilt ⟨2020, 5, 2⟩ ⟨2026, 1, 1⟩ none (some ⟨2025, 5, 2⟩) = .nein ∧
    geheilt ⟨2020, 5, 2⟩ ⟨2026, 1, 1⟩ none (some ⟨2025, 5, 3⟩) = .ja ∧
    geheilt ⟨2020, 5, 2⟩ ⟨2024, 1, 1⟩ (some ⟨2024, 1, 1⟩) (some ⟨2024, 1, 1⟩) = .offen := by decide

/-- Ein Bedingungsvorbehalt ist Nichtigkeitsgrund, solange nicht geheilt. -/
theorem ehegBedingungNichtig :
    formfolge ⟨2020, 5, 2⟩ ⟨2021, 1, 1⟩ .standesbeamter ⟨true, true, true, true⟩ none none = .nichtigkeitsgrund ∧
    formfolge ⟨2020, 5, 2⟩ ⟨2026, 1, 1⟩ .standesbeamter ⟨true, true, true, true⟩ none none = .gueltig := by decide

/-- § 15 Abs 2: Wer nur auftritt wie ein Standesbeamter, braucht seit 1. Juli 2018 die Eintragung oder ihre Veranlassung, davor
    die eigene Eintragung; ohne öffentliche Amtsausübung nie; vor 1984 ist es offen. -/
theorem ehegScheinstandesbeamterFassungen :
    vorStandesbeamtem ⟨1983, 12, 31⟩ (.ohneAmt true true true) = .offen ∧
    vorStandesbeamtem ⟨1984, 1, 1⟩ (.ohneAmt true false false) = .nein ∧
    vorStandesbeamtem ⟨2018, 6, 30⟩ (.ohneAmt true false true) = .nein ∧
    vorStandesbeamtem ⟨2018, 7, 1⟩ (.ohneAmt true false true) = .ja ∧
    vorStandesbeamtem ⟨2018, 6, 30⟩ (.ohneAmt true true false) = .ja ∧
    vorStandesbeamtem ⟨2018, 6, 30⟩ (.ohneAmt false true false) = .nein ∧
    vorStandesbeamtem ⟨2020, 1, 1⟩ (.ohneAmt false true true) = .nein := by decide

/-- § 21 Abs 2: Beim Tod vor dem fünften Jahrestag zählt nur die vorher erhobene Klage; wer nach der Heilung klagt, zu spät. Bis zum
    Tod muss zusammengelebt worden sein; am fünften Jahrestag gilt die Fünfjahresregel. -/
theorem ehegHeilungUndKlageBeimTod :
    geheilt ⟨2020, 5, 2⟩ ⟨2024, 1, 1⟩ (some ⟨2024, 1, 1⟩) (some ⟨2023, 12, 31⟩) = .nein ∧
    geheilt ⟨2020, 5, 2⟩ ⟨2024, 1, 1⟩ (some ⟨2024, 1, 1⟩) (some ⟨2024, 1, 2⟩) = .ja ∧
    geheilt ⟨2020, 5, 2⟩ ⟨2023, 12, 31⟩ (some ⟨2024, 1, 1⟩) none = .nein ∧
    geheilt ⟨2020, 5, 2⟩ ⟨2025, 5, 2⟩ (some ⟨2025, 5, 2⟩) (some ⟨2025, 5, 2⟩) = .nein := by decide

/-- §§ 17, 21: Ist die Form eingehalten, ist die Ehe gültig; nach dem Tod eines Ehegatten ohne Heilung bleibt der Mangel. -/
theorem ehegFormEingehaltenGueltig :
    formfolge ⟨2020, 5, 2⟩ ⟨2021, 1, 1⟩ .standesbeamter ⟨true, true, true, false⟩ none none = .gueltig ∧
    formfolge ⟨2020, 5, 2⟩ ⟨2024, 1, 1⟩ .standesbeamter ⟨false, true, true, false⟩ (some ⟨2024, 1, 1⟩) none = .gueltig ∧
    formfolge ⟨2020, 5, 2⟩ ⟨2024, 1, 1⟩ .standesbeamter ⟨false, true, true, false⟩ none (some ⟨2024, 1, 1⟩) = .nichtigkeitsgrund := by
  decide

end AustrianLawLean.EheG.Eheschliessungsform
