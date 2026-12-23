import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.JN.Geltung
import AustrianLawLean.JN.Zustaendigkeit

/-!
# Ordentliche Gerichte und Instanzenzug (§§ 1 bis 4 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 1 (`NOR12020776`), § 2 (`NOR12020777`), § 3 (`NOR12020778`), § 4 (`NOR12020779`).

Zitate:
* **§ 1 JN:**
  * § 1: „Die Gerichtsbarkeit in bürgerlichen Rechtssachen wird, soweit dieselben nicht durch besondere Gesetze vor andere Behörden oder Organe verwiesen sind, durch Bezirksgerichte, Bezirksgerichte für Handelssachen, Landesgerichte, Handelsgerichte, durch Oberlandesgerichte und durch den Obersten Gerichtshof (ordentliche Gerichte) ausgeübt.“
* **§ 2 JN:**
  * § 2 Abs 1: „In erster Instanz sind zur Ausübung dieser Gerichtsbarkeit die Bezirksgerichte, die Landesgerichte und die Handelsgerichte berufen.“
  * § 2 Abs 2 Satz 1: „Besondere Bezirksgerichte für Handelssachen werden zur Ausübung der Gerichtsbarkeit in Handelssachen an allen Orten errichtet, in welchen ein selbständiges Handelsgericht besteht.“
  * § 2 Abs 2 Satz 2: „Durch Verordnung können auch an anderen Orten solche Bezirksgerichte für Handelssachen errichtet werden.“
* **§ 3 JN:**
  * § 3 Abs 1 Satz 1: „Der Rechtszug gegen Urteile und Beschlüsse der Bezirksgerichte (Berufung, Rekurs) geht in zweiter Instanz an die Landesgerichte.“
  * § 3 Abs 1 Satz 2: „Im Sprengel eines selbständigen Handelsgerichtes geht aber der Rechtszug gegen Urteile und Beschlüsse eines besonderen Bezirksgerichtes für Handelssachen und gegen die in Ausübung der Gerichtsbarkeit in Handelssachen gefällten, entsprechend bezeichneten (§ 446 ZPO.) Urteile eines anderen Bezirksgerichtes an das Handelsgericht.“
  * § 3 Abs 2: „In dritter Instanz hat über Rechtsmittel gegen Urtheile und Beschlüsse der Bezirksgerichte (Revision, Recurs) der Oberste Gerichtshof zu entscheiden.“
* **§ 4 JN:**
  * § 4: „Gegen die in erster Instanz von den Landesgerichten, sowie von den Handelsgerichten gefällten Urtheile und Beschlüsse geht der Rechtsgang in zweiter Instanz (Berufung, Recurs) an die Oberlandesgerichte, und in dritter Instanz (Revision, Recurs) an den Obersten Gerichtshof.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text: § 1 (1015 Treffer, die ersten 30 gesichtet; überwiegend Fragen der Zulässigkeit des Rechtswegs, die das
Modell nicht entscheidet), § 2 (1 Treffer), § 3 (17 Treffer), § 4 (5 Treffer). Nicht abgefragt: VwGH und VfGH.
* OGH **RS0045474**: eine Ausnahme von der Zuständigkeit der Gerichte muss das besondere Gesetz klar zum Ausdruck bringen. Deshalb ist ‚verwiesen‘ eine
  Wertung des Aufrufers und wird nie aus einem Gebiet erschlossen.
* OGH **RS0045927**: eine unmittelbar beim OGH eingebrachte Klage ist zurückzuweisen (erste Instanz ist er nach § 2 Abs 1 nicht).
* OGH **RS0041525**: Beschlüsse erhalten keinen Beisatz nach § 446 ZPO; ein Rekurs gegen Beschlüsse eines allgemeinen Bezirksgerichts in Wien geht daher
  nicht an das Handelsgericht.
* OGH **RS0041722**: entscheidet das Landesgericht als Rekursgericht im bezirksgerichtlichen Verfahren, geht der Rechtszug an den OGH.
* OGH **RS0007024**: der Rekurs gegen die Entscheidung des Erstgerichts ist vom vorgesetzten Landesgericht zu erledigen.
* OGH **RS0119847**: der Rechtszug gegen die Zurückweisung der Ablehnung von Richtern eines Rechtsmittelsenats eines Gerichtshofs erster Instanz geht an
  das Oberlandesgericht (§ 24 Abs 2).
* OGH **RS0045900**: über Rechtsmittel gegen Ablehnungsentscheidungen betreffend den Vorsitzenden eines Pachtamts, der zugleich Gerichtsvorsteher ist,
  entscheidet das übergeordnete Oberlandesgericht.

## Spannungen

Keine gefunden.

## Befunde

§ 3 Abs 1 Satz 2 erfasst zwei verschiedene Gruppen: von einem besonderen Bezirksgericht für Handelssachen Urteile und Beschlüsse, von einem anderen
Bezirksgericht nur die entsprechend bezeichneten Urteile. Ein Beschluss eines anderen Bezirksgerichts in einer Handelssache geht an das Landesgericht.
§ 3 Abs 2 regelt die dritte Instanz nur für die Bezirksgerichte, § 4 für die Landes- und Handelsgerichte.

## Annahmen

Ob eine Rechtssache durch ein besonderes Gesetz an eine andere Behörde verwiesen ist, wird als Wertung übergeben. Ob ein Ort im Sprengel eines
selbständigen Handelsgerichts liegt und ob ein Urteil nach § 446 ZPO bezeichnet ist, sind Eingaben.

## Nicht modelliert

Sprengelgrenzen der Gerichte; die Zulässigkeit des Rechtsmittels (ZPO, AußStrG); die sachliche Zuständigkeit (§§ 49 ff, siehe `JN.Zustaendigkeit`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 4 JN, OGH RS0045474, RS0041525 | `ersteInstanz_beschraenkt`, `handelsRechtsmittel_nurBezeichneteUrteile`

namespace AustrianLawLean.JN.Instanzenzug

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.JN.Zustaendigkeit (Gerichtsart)

/-- Die ordentlichen Gerichte des § 1.
@key 10001697/p1/t1 -/
inductive Gericht where
  | bezirksgericht
  | bezirksgerichtHandelssachen
  | landesgericht
  | handelsgericht
  | oberlandesgericht
  | obersterGerichtshof
  deriving DecidableEq, Repr

/-- Die Instanzen. -/
inductive Instanz where
  | erste
  | zweite
  | dritte
  deriving DecidableEq, Repr

/-- § 1: Ist die Rechtssache nicht durch besondere Gesetze an andere Behörden oder Organe verwiesen, wird die Gerichtsbarkeit durch die ordentlichen
Gerichte ausgeübt. Ob ein besonderes Gesetz verweist, ist eine Wertung (RS0045474).
@key 10001697/p1/t1 -/
def ordentlicheGerichtsbarkeit (verwiesen : Wertung) : Wertung := verwiesen.nicht

/-- § 2 Abs 1: die Gerichte erster Instanz als Gerichtsart der sachlichen Zuständigkeit (§§ 49 ff). Oberlandesgerichte und OGH sind nicht zur Ausübung
der Gerichtsbarkeit in erster Instanz berufen.
@key 10001697/p2/abs1 -/
def ersteInstanz : Gericht → Option Gerichtsart
  | .bezirksgericht => some .bezirksgericht
  | .bezirksgerichtHandelssachen => some .bezirksgericht
  | .landesgericht => some .gerichtshofErsterInstanz
  | .handelsgericht => some .gerichtshofErsterInstanz
  | .oberlandesgericht => none
  | .obersterGerichtshof => none

theorem ersteInstanz_beschraenkt :
    ersteInstanz .oberlandesgericht = none ∧ ersteInstanz .obersterGerichtshof = none ∧
      ersteInstanz .bezirksgerichtHandelssachen = some .bezirksgericht ∧
      ersteInstanz .handelsgericht = some .gerichtshofErsterInstanz := by decide

/-- Wie ein besonderes Bezirksgericht für Handelssachen an einem Ort zustande kommt (§ 2 Abs 2). -/
inductive Errichtung where
  | kraftGesetzes
  | durchVerordnung
  | nichtErrichtet
  deriving DecidableEq, Repr

/-- § 2 Abs 2: an allen Orten mit selbständigem Handelsgericht kraft Gesetzes, sonst nur durch Verordnung.
@key 10001697/p2/abs2/satz1
@key 10001697/p2/abs2/satz2 -/
def handelsBezirksgericht (selbststaendigesHandelsgericht : Bool) (verordnung : Bool) : Errichtung :=
  if selbststaendigesHandelsgericht then .kraftGesetzes
  else if verordnung then .durchVerordnung
  else .nichtErrichtet

theorem errichtung_ohne_handelsgericht_braucht_verordnung :
    handelsBezirksgericht false false = .nichtErrichtet ∧ handelsBezirksgericht false true = .durchVerordnung ∧
      handelsBezirksgericht true false = .kraftGesetzes := by decide

/-- Die Entscheidungsart: Urteil oder Beschluss. -/
inductive Entscheidung where
  | urteil
  | beschluss
  deriving DecidableEq, Repr

/-- § 3 Abs 1: das Gericht zweiter Instanz für Entscheidungen eines Bezirksgerichts. Im Sprengel eines selbständigen Handelsgerichts gehen Urteile und
Beschlüsse eines besonderen Bezirksgerichts für Handelssachen und bezeichnete Urteile eines anderen Bezirksgerichts an das Handelsgericht.
@key 10001697/p3/abs1/satz1
@key 10001697/p3/abs1/satz2 -/
def zweiteInstanzBezirk (imSprengelHandelsgericht besonderesHandelsBG : Bool) (art : Entscheidung) (bezeichnetNach446 : Bool) : Gericht :=
  if imSprengelHandelsgericht && (besonderesHandelsBG || (art == .urteil && bezeichnetNach446)) then .handelsgericht
  else .landesgericht

/-- Ein Beschluss eines anderen Bezirksgerichts geht auch mit Bezeichnung nicht an das Handelsgericht (RS0041525); ein bezeichnetes Urteil schon.
@key 10001697/p3/abs1/satz2 -/
theorem handelsRechtsmittel_nurBezeichneteUrteile :
    zweiteInstanzBezirk true false .beschluss true = .landesgericht ∧ zweiteInstanzBezirk true false .urteil true = .handelsgericht ∧
      zweiteInstanzBezirk true false .urteil false = .landesgericht ∧ zweiteInstanzBezirk true true .beschluss false = .handelsgericht ∧
      zweiteInstanzBezirk false true .urteil true = .landesgericht := by decide

/-- §§ 3 und 4: das Gericht, das in zweiter oder dritter Instanz über Entscheidungen der ersten Instanz entscheidet. `none`: die Bestimmungen nennen
keines (erste Instanz bei Oberlandesgericht oder OGH; keine Instanz nach `erste`), oder der Zeitpunkt liegt vor dem ältesten gelesenen Stand.
@key 10001697/p3/abs2
@key 10001697/p4/t1 -/
def rechtsmittelgericht (am : Datum) (ersteInstanzGericht : Gericht) (instanz : Instanz) (imSprengelHandelsgericht : Bool) (art : Entscheidung)
    (bezeichnetNach446 : Bool) : Option Gericht :=
  if Datum.lt am Geltung.standParagraphEinsBisVier then none
  else match instanz, ersteInstanzGericht with
  | .erste, _ => none
  | .zweite, .bezirksgericht => some (zweiteInstanzBezirk imSprengelHandelsgericht false art bezeichnetNach446)
  | .zweite, .bezirksgerichtHandelssachen => some (zweiteInstanzBezirk imSprengelHandelsgericht true art bezeichnetNach446)
  | .zweite, .landesgericht => some .oberlandesgericht
  | .zweite, .handelsgericht => some .oberlandesgericht
  | .dritte, .bezirksgericht => some .obersterGerichtshof
  | .dritte, .bezirksgerichtHandelssachen => some .obersterGerichtshof
  | .dritte, .landesgericht => some .obersterGerichtshof
  | .dritte, .handelsgericht => some .obersterGerichtshof
  | _, .oberlandesgericht => none
  | _, .obersterGerichtshof => none

theorem rechtszug_bezirksgericht :
    rechtsmittelgericht ⟨2026, 1, 1⟩ .bezirksgericht .zweite false .urteil true = some .landesgericht ∧
      rechtsmittelgericht ⟨2026, 1, 1⟩ .bezirksgericht .dritte false .urteil true = some .obersterGerichtshof ∧
      rechtsmittelgericht ⟨2026, 1, 1⟩ .bezirksgerichtHandelssachen .zweite true .beschluss false = some .handelsgericht := by decide

theorem rechtszug_gerichtshof :
    rechtsmittelgericht ⟨2026, 1, 1⟩ .landesgericht .zweite false .urteil false = some .oberlandesgericht ∧
      rechtsmittelgericht ⟨2026, 1, 1⟩ .handelsgericht .zweite true .urteil true = some .oberlandesgericht ∧
      rechtsmittelgericht ⟨2026, 1, 1⟩ .handelsgericht .dritte true .beschluss false = some .obersterGerichtshof := by decide

theorem rechtszug_vor_stand_offen :
    rechtsmittelgericht ⟨1993, 2, 28⟩ .bezirksgericht .zweite false .urteil false = none ∧
      rechtsmittelgericht ⟨1993, 3, 1⟩ .bezirksgericht .zweite false .urteil false = some .landesgericht := by decide

theorem rechtszug_ohne_bestimmung :
    rechtsmittelgericht ⟨2026, 1, 1⟩ .obersterGerichtshof .zweite false .urteil false = none ∧
      rechtsmittelgericht ⟨2026, 1, 1⟩ .oberlandesgericht .dritte false .urteil false = none ∧
      rechtsmittelgericht ⟨2026, 1, 1⟩ .landesgericht .erste false .urteil false = none := by decide

/-- @key 10001697/p1/t1 -/
theorem verweisung_schliesst_aus :
    ordentlicheGerichtsbarkeit .ja = .nein ∧ ordentlicheGerichtsbarkeit .nein = .ja ∧ ordentlicheGerichtsbarkeit .offen = .offen := by decide

theorem erste_instanz_alle :
    ersteInstanz .bezirksgericht = some .bezirksgericht ∧ ersteInstanz .landesgericht = some .gerichtshofErsterInstanz := by decide

theorem rechtszug_alle_faelle :
    rechtsmittelgericht ⟨2026, 1, 1⟩ .bezirksgericht .zweite true .urteil true = some .handelsgericht ∧
      rechtsmittelgericht ⟨2026, 1, 1⟩ .bezirksgericht .zweite true .beschluss true = some .landesgericht ∧
      rechtsmittelgericht ⟨2026, 1, 1⟩ .bezirksgerichtHandelssachen .zweite false .beschluss false = some .landesgericht ∧
      rechtsmittelgericht ⟨2026, 1, 1⟩ .bezirksgerichtHandelssachen .dritte true .urteil true = some .obersterGerichtshof ∧
      rechtsmittelgericht ⟨2026, 1, 1⟩ .landesgericht .dritte false .urteil false = some .obersterGerichtshof := by decide

end AustrianLawLean.JN.Instanzenzug
