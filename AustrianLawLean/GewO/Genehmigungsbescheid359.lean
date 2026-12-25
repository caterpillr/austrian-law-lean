import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.GewO.Aussage
import AustrianLawLean.GewO.Ausnahmen3

/-!
# Gewerbeordnung: Genehmigungsbescheid, Beschwerde und Entscheidungsfristen (§§ 359, 359a, 359c GewO 1994)

Was im Genehmigungsbescheid für eine Betriebsanlage stehen muss, wem er zugestellt wird, wer ihn mit Beschwerde anfechten kann, wie lange Behörde und Landesverwaltungsgericht Zeit haben, und ob der Betrieb
nach einer Aufhebung durch den Verwaltungsgerichtshof weiterlaufen darf.

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, GewO 1994 (Gesetzesnummer `10007517`): § 359 (`NOR40150294`), seit 1. Jänner 2014, § 359a (`NOR40194335`), seit 18. Juli 2017, § 359c
(`NOR40150297`), seit 1. Jänner 2014. Das Modul gibt vor dem jeweiligen Beginn keine Antwort. Die zwei Monate im vereinfachten Verfahren stehen in § 359b Abs 4 (`NOR40254243`, `Vereinfacht359b`, seit 1. Juli 2024).

Zitate:
* **§ 359 GewO 1994:**
  * § 359 Abs 1 Satz 1: „Im Bescheid, mit dem die Errichtung und der Betrieb der Anlage genehmigt werden, sind die allenfalls erforderlichen Auflagen anzuführen.“
  * § 359 Abs 1 Satz 2: „Wenn es aus Gründen der Überwachung der Einhaltung der Auflagen notwendig ist, hat die Behörde im Genehmigungsbescheid anzuordnen, daß ihr die Fertigstellung der Anlage angezeigt wird; der Inhaber einer dem Abschnitt 8a betreffend die Beherrschung der Gefahren bei schweren Unfällen unterliegenden Betriebsanlage hat deren Fertigstellung der zur Genehmigung dieser Anlage zuständigen Behörde anzuzeigen, ohne daß es einer diesbezüglichen Anordnung im Genehmigungsbescheid bedarf.“
  * § 359 Abs 1 Satz 3: „Die Behörde hat in den Genehmigungsbescheid gegebenenfalls einen Hinweis darauf aufzunehmen, daß ihrer Ansicht nach im Standort das Errichten und Betreiben der Anlage im Zeitpunkt der Bescheiderlassung durch Rechtsvorschriften verboten ist.“
  * § 359 Abs 2: „Der für den Genehmigungswerber, für das Arbeitsinspektorat und für die Gemeinde bestimmten Ausfertigung des Genehmigungsbescheides sind eine Betriebsbeschreibung einschließlich eines Verzeichnisses der Maschinen und sonstigen Betriebseinrichtungen sowie die Pläne und Skizzen, die dem Verfahren zugrunde lagen, und die Beschreibung der beim Betrieb der Anlage zu erwartenden Abfälle und der betrieblichen Vorkehrungen zu deren Lagerung, Vermeidung, Verwertung oder Entsorgung anzuschließen; auf diesen Beilagen ist zu vermerken, daß sie Bestandteile des Genehmigungsbescheides bilden.“
  * § 359 Abs 3: „Der Bescheid ist dem Genehmigungswerber, den sonstigen Parteien des Verfahrens, der Gemeinde und jenen Behörden zuzustellen, an deren Stelle die Gewerbebehörde tätig geworden ist.“
  * § 359 Abs 4 Satz 1: „Das Recht der Beschwerde steht außer dem Genehmigungswerber den Nachbarn zu, die Parteien sind.“
  * § 359 Abs 4 Satz 2: „Das Beschwerderecht der Arbeitsinspektorate wird hiedurch nicht berührt.“
  * § 359 Abs 5: „Für Bescheide, mit denen gemäß § 79c Abs. 2 Abweichungen vom Genehmigungsbescheid einschließlich seiner Bestandteile zugelassen werden, gelten die Abs. 2 bis 4 sinngemäß.“
* **§ 359a GewO 1994:**
  * § 359a Abs 1: „Soweit dieses Bundesgesetz nicht anderes bestimmt, hat die Behörde in Verfahren betreffend Betriebsanlagen längstens binnen vier Monaten nach Einlangen des Anbringens zu entscheiden.“
  * § 359a Abs 2: „Soweit dieses Bundesgesetz nicht anderes bestimmt, haben die Verwaltungsgerichte der Länder in Verfahren betreffend Betriebsanlagen längstens binnen vier Monaten nach Einlangen der Beschwerde zu entscheiden.“
* **§ 359c GewO 1994:**
  * § 359c Satz 1: „Wird ein Genehmigungsbescheid vom Verwaltungsgerichtshof aufgehoben, so darf der Genehmigungswerber die betreffende Anlage bis zur Rechtskraft des Ersatzbescheides, längstens jedoch ein Jahr, weiter betreiben, wenn er die Anlage entsprechend dem aufgehobenen Genehmigungsbescheid betreibt.“
  * § 359c Satz 2: „Das gilt nicht, wenn der Verwaltungsgerichtshof der Revision, die zur Aufhebung des Genehmigungsbescheides führte, die aufschiebende Wirkung zuerkannt hatte.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: VwGH zu § 359 (62 Treffer, gelesen ein Rechtssatz) und zu § 359c (2 Treffer, beide gelesen). Zu § 359a nicht abgefragt.

* **Betriebsbeschreibung** (zu § 359 Abs 2, VwGH Ra 2021/04/0132, ECLI:AT:VWGH:2024:RA2021040132.L03): Sie muss »so klar gefasst sein, dass sie dem Verpflichteten jederzeit die Grenzen seines Verhaltens zweifelsfrei erkennen lässt«.
* **§ 359c und spätere Genehmigungsfähigkeit** (VwGH 2009/04/0292, ECLI:AT:VWGH:2011:2009040292.X02): »Auf den Ablauf der Frist des § 359c GewO 1994 kommt es bei der Beurteilung der Genehmigungsfähigkeit des Vorhabens nicht an«. Ebenso 2001/04/0207 (ECLI:AT:VWGH:2006:2001040207.X03).

## Spannungen

**Wortlautfragen:**
* § 359a Abs 2 lässt das Landesverwaltungsgericht binnen vier Monaten nach Einlangen ‚der Beschwerde‘ entscheiden; nach § 34 Abs 1 VwGVG beginnt die Frist bei Beschwerden mit dem Einlangen der vorgelegten Beschwerde. Das Modell nimmt den Tag, den der Aufrufer als Einlangen der Beschwerde nennt.
* § 359c nennt nur die Aufhebung durch den Verwaltungsgerichtshof; zur Aufhebung durch den Verfassungsgerichtshof sagt er nichts.

## Befunde

* **Wer keine Partei ist, hat aus § 359 Abs 4 kein Beschwerderecht (`beschwerde_der_nachbarn`).**
* **Im vereinfachten Verfahren gelten zwei Monate, sonst vier (`frist_zwei_oder_vier_monate`).**
* **Nach einer Aufhebung durch den Verwaltungsgerichtshof darf längstens ein Jahr weiterbetrieben werden, und nur wie im aufgehobenen Bescheid (`weiterbetrieb_grenzen`).**

## Annahmen

* Das Jahr des § 359c zählt ab dem Tag, an dem die Aufhebung wirkt (Eingabe). Am Jahrestag darf noch betrieben werden; am Tag der Rechtskraft des Ersatzbescheides ist es offen.
* Fällt das Ende einer Entscheidungsfrist der Behörde auf einen freien Tag, ist offen, ob es sich verschiebt (§ 33 Abs 2 AVG gilt für Verfahrenshandlungen der Parteien, der Text sagt für die Behörde nichts).

## Nicht modelliert

* Die Nichteinrechnung von Zeiten (§ 34 Abs 2 VwGVG, `VwGVG/Entscheidungspflicht`) und die Säumnisfolgen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 359, 359a, 359c GewO 1994 | `beschwerde_der_nachbarn`, `frist_zwei_oder_vier_monate`, `weiterbetrieb_grenzen`

namespace AustrianLawLean.GewO.Genehmigungsbescheid359

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.GewO (Aussage)
open AustrianLawLean.GewO.Ausnahmen3 (seit)

/-- Beginn der gelesenen Fassung der §§ 359 und 359c. -/
def fassung359 : Datum := ⟨2014, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 359a. -/
def fassung359a : Datum := ⟨2017, 7, 18⟩

/-! ## § 359 Abs 1: Inhalt -/

/-- Was im Bescheid angeordnet oder vermerkt wurde. -/
structure Bescheidinhalt where
  /-- Sind Auflagen erforderlich (Satz 1)? -/
  auflagenErforderlich : Wertung
  auflagenAngefuehrt : Bool
  /-- Ist die Anzeige der Fertigstellung aus Überwachungsgründen notwendig (Satz 2)? -/
  anzeigeNotwendig : Wertung
  anzeigeAngeordnet : Bool
  /-- Hält die Behörde das Errichten und Betreiben im Standort derzeit für verboten (Satz 3)? -/
  verbotNachAnsicht : Bool
  verbotHinweisEnthalten : Bool

/-- Eine Pflicht ‚wenn X, dann Y‘: verletzt, wenn X feststeht und Y fehlt. -/
def wennDann (bedingung : Wertung) (erfuellt : Bool) : Wertung :=
  if erfuellt then .ja else Wertung.nicht bedingung

/-- **§ 359 Abs 1 Sätze 1 bis 3:** Enthält der Genehmigungsbescheid, was diese Sätze verlangen?
    * @key 10007517/p359/abs1/satz1
    * @key 10007517/p359/abs1/satz3 -/
def inhaltVollstaendig (tag : Datum) (i : Bescheidinhalt) : Option Wertung :=
  seit fassung359 tag (Wertung.und (wennDann i.auflagenErforderlich i.auflagenAngefuehrt)
    (Wertung.und (wennDann i.anzeigeNotwendig i.anzeigeAngeordnet) (wennDann (Wertung.ofBool i.verbotNachAnsicht) i.verbotHinweisEnthalten)))

/-- **§ 359 Abs 1 Satz 2:** Die Fertigstellung ist anzuzeigen, wenn es angeordnet ist, und jedenfalls bei einer Anlage, die dem Abschnitt 8a (schwere Unfälle) unterliegt. Sonst sagt der Satz nichts.
    * @key 10007517/p359/abs1/satz2 -/
def fertigstellungAnzuzeigen (tag : Datum) (sevesoAnlage angeordnet : Bool) : Option (Aussage Bool) :=
  seit fassung359 tag (if sevesoAnlage || angeordnet then .gilt true else .nichtGeregelt)

/-! ## § 359 Abs 2 bis 5: Beilagen, Zustellung, Beschwerde -/

/-- Wer den Bescheid bekommt oder bekommen soll. -/
inductive Empfaenger where
  | genehmigungswerber
  | arbeitsinspektorat
  | gemeinde
  /-- Eine sonstige Partei des Verfahrens. -/
  | sonstigePartei
  /-- Eine Behörde, an deren Stelle die Gewerbebehörde tätig geworden ist. -/
  | ersetzteBehoerde
  | anderer
  deriving DecidableEq, Repr

/-- **§ 359 Abs 2:** Die Ausfertigungen für den Genehmigungswerber, das Arbeitsinspektorat und die Gemeinde bekommen die Beilagen (Betriebsbeschreibung mit Verzeichnis der Maschinen, Pläne, Abfallbeschreibung).
    * @key 10007517/p359/abs2 -/
def beilagenAnzuschliessen (tag : Datum) (e : Empfaenger) : Option (Aussage Bool) :=
  seit fassung359 tag (match e with
    | .genehmigungswerber | .arbeitsinspektorat | .gemeinde => .gilt true
    | _ => .nichtGeregelt)

/-- **§ 359 Abs 3:** Zuzustellen ist dem Genehmigungswerber, den sonstigen Parteien, der Gemeinde und den Behörden, an deren Stelle die Gewerbebehörde tätig wurde.
    * @key 10007517/p359/abs3 -/
def zuzustellen (tag : Datum) (e : Empfaenger) : Option (Aussage Bool) :=
  seit fassung359 tag (match e with
    | .genehmigungswerber | .sonstigePartei | .gemeinde | .ersetzteBehoerde => .gilt true
    | _ => .nichtGeregelt)

/-- Wer Beschwerde erheben will. -/
inductive Beschwerdefuehrer where
  | genehmigungswerber
  /-- Ein Nachbar; `partei` sagt, ob er Partei des Verfahrens ist. -/
  | nachbar (partei : Wertung)
  | arbeitsinspektorat
  | anderer
  deriving DecidableEq, Repr

/-- Was § 359 Abs 4 zum Beschwerderecht sagt. -/
inductive Beschwerderecht where
  /-- Nach Satz 1. -/
  | steht
  /-- Satz 2: das Beschwerderecht des Arbeitsinspektorats wird nicht berührt (es folgt aus anderen Vorschriften). -/
  | unberuehrt
  /-- Aus Abs 4 folgt kein Beschwerderecht. -/
  | nichtNachAbs4
  | offen
  deriving DecidableEq, Repr

/-- **§ 359 Abs 4:** Beschwerde erheben können der Genehmigungswerber und die Nachbarn, die Parteien sind.
    * @key 10007517/p359/abs4/satz1
    * @key 10007517/p359/abs4/satz2 -/
def beschwerderecht (tag : Datum) (w : Beschwerdefuehrer) : Option Beschwerderecht :=
  seit fassung359 tag (match w with
    | .genehmigungswerber => .steht
    | .nachbar .ja => .steht
    | .nachbar .nein => .nichtNachAbs4
    | .nachbar .offen => .offen
    | .arbeitsinspektorat => .unberuehrt
    | .anderer => .nichtNachAbs4)

/-- Die Art des Bescheides. -/
inductive Bescheidart where
  /-- Genehmigung der Anlage. -/
  | genehmigung
  /-- Abweichung vom Genehmigungsbescheid nach § 79c Abs 2. -/
  | abweichung79cAbs2
  | anderer
  deriving DecidableEq, Repr

/-- **§ 359 Abs 5:** Welche Absätze 2 bis 4 gelten? Für Abweichungsbescheide nach § 79c Abs 2 sinngemäß dieselben.
    * @key 10007517/p359/abs5 -/
def anwendbareAbsaetze (tag : Datum) (b : Bescheidart) : Option (Aussage (List Nat)) :=
  seit fassung359 tag (match b with
    | .genehmigung | .abweichung79cAbs2 => .gilt [2, 3, 4]
    | .anderer => .nichtGeregelt)

/-! ## §§ 359a, 359b Abs 4: die Entscheidungsfristen -/

/-- Das Verfahren. -/
inductive Verfahren where
  /-- Ein Verfahren betreffend Betriebsanlagen. -/
  | betriebsanlage
  /-- Ein vereinfachtes Genehmigungsverfahren nach § 359b. -/
  | vereinfacht
  /-- Kein Verfahren betreffend Betriebsanlagen: die §§ 359a und 359b sagen nichts (es gelten § 73 AVG und § 34 VwGVG). -/
  | keinAnlagenverfahren
  deriving DecidableEq, Repr

/-- **§§ 359a Abs 1 und 2, 359b Abs 4 Sätze 2 und 3:** Die Monate der Entscheidungsfrist, für die Behörde und für das Landesverwaltungsgericht gleich (sie unterscheiden sich nur im Beginn: Einlangen des Anbringens bzw. der Beschwerde; im vereinfachten Verfahren läuft die Frist der Behörde erst ab dem „Einlangen des Genehmigungsansuchens und dessen Beilagen (§ 353)“, die Unterlagen müssen also vollständig sein). ‚Soweit dieses Bundesgesetz nicht anderes bestimmt‘: § 359b Abs 4 bestimmt zwei Monate für das vereinfachte Verfahren; ob eine
    weitere Bestimmung etwas anderes sagt, ist Eingabe.
    * @key 10007517/p359a/abs1
    * @key 10007517/p359a/abs2
    * @key 10007517/p359b/abs4/satz2
    * @key 10007517/p359b/abs4/satz3 -/
def entscheidungsfristMonate (tag : Datum) (v : Verfahren) (andereBestimmung : Wertung) : Option (Aussage (Option Nat)) :=
  seit fassung359a tag (match v, andereBestimmung with
    | .keinAnlagenverfahren, _ => .nichtGeregelt
    | .vereinfacht, _ => .gilt (some 2)
    | .betriebsanlage, .nein => .gilt (some 4)
    | .betriebsanlage, _ => .gilt none)

/-- Das rechnerische Ende: die Monate ab dem Einlangen (des Anbringens bei der Behörde bzw. der Beschwerde beim Gericht; im vereinfachten Verfahren des vollständigen Ansuchens samt den Beilagen nach § 353). -/
def fristEndeRechnerisch (einlangen : Datum) (monate : Nat) : Datum := Datum.plusMonate einlangen monate

/-- **§§ 359a, 359b Abs 4:** Wurde am Tag `entschieden` noch innerhalb der Frist entschieden? Fällt das Ende auf einen freien Tag, ist der Tag danach bis zum nächsten Werktag offen. Gibt es keine Frist aus diesen
    Bestimmungen (kein Anlagenverfahren, oder eine andere Bestimmung bestimmt anderes), sagen sie nichts; ist offen, ob eine andere Bestimmung etwas anderes sagt, ist auch die Rechtzeitigkeit offen.
    `none` nur vor dem Beginn der gelesenen Fassung. -/
def rechtzeitigEntschieden (tag : Datum) (v : Verfahren) (andereBestimmung : Wertung) (einlangen entschieden : Datum) : Option (Aussage Wertung) :=
  (entscheidungsfristMonate tag v andereBestimmung).map fun
    | .nichtGeregelt => .nichtGeregelt
    | .gilt (some m) => .gilt (rechtzeitigMitOderOhneVerschiebung (fristEndeRechnerisch einlangen m) entschieden)
    | .gilt none => if andereBestimmung == .ja then .nichtGeregelt else .gilt .offen

/-! ## § 359c: Weiterbetrieb nach Aufhebung durch den Verwaltungsgerichtshof -/

/-- Die Umstände des Weiterbetriebs. -/
structure Aufhebung where
  /-- Der Verwaltungsgerichtshof hat den Genehmigungsbescheid aufgehoben. -/
  durchVwGH : Bool
  /-- Er hatte der Revision die aufschiebende Wirkung zuerkannt (Satz 2). -/
  aufschiebendeWirkung : Bool
  /-- Die Anlage wird entsprechend dem aufgehobenen Bescheid betrieben. -/
  wieImBescheid : Wertung

/-- **§ 359c:** Darf der Genehmigungswerber am Tag `betrieb` weiter betreiben? Bis zur Rechtskraft des Ersatzbescheides, längstens ein Jahr ab der Aufhebung; nicht, wenn die Revision aufschiebende Wirkung hatte. Bei
    anderer Aufhebung sagt § 359c nichts.
    * @key 10007517/p359c/t1/satz1
    * @key 10007517/p359c/t1/satz2 -/
def weiterbetrieb (tag : Datum) (a : Aufhebung) (aufhebung : Datum) (ersatzRechtskraft : Option Datum) (betrieb : Datum) : Option (Aussage Wertung) :=
  seit fassung359 tag (
    if !a.durchVwGH then .nichtGeregelt
    else if a.aufschiebendeWirkung then .gilt .nein
    else
      let zeitraum : Wertung :=
        if Datum.lt betrieb aufhebung then .offen
        else if !Datum.le betrieb (Datum.plusJahre aufhebung 1) then .nein
        else match ersatzRechtskraft with
          | none => .ja
          | some r => if Datum.lt betrieb r then .ja else if betrieb == r then .offen else .nein
      .gilt (Wertung.und zeitraum a.wieImBescheid))

/-! ## Sätze -/

/-- Ein vollständiger Bescheid. -/
def musterInhalt : Bescheidinhalt :=
  { auflagenErforderlich := .ja, auflagenAngefuehrt := true, anzeigeNotwendig := .ja, anzeigeAngeordnet := true, verbotNachAnsicht := true, verbotHinweisEnthalten := true }

/-- Fehlt Verlangtes, ist der Bescheid unvollständig; nicht Erforderliches schadet nicht. -/
theorem inhalt_des_bescheides :
    let t := fassung359
    inhaltVollstaendig t musterInhalt = some .ja ∧
    inhaltVollstaendig t { musterInhalt with auflagenAngefuehrt := false } = some .nein ∧
    inhaltVollstaendig t { musterInhalt with auflagenErforderlich := .nein, auflagenAngefuehrt := false } = some .ja ∧
    inhaltVollstaendig t { musterInhalt with anzeigeAngeordnet := false } = some .nein ∧
    inhaltVollstaendig t { musterInhalt with anzeigeNotwendig := .nein, anzeigeAngeordnet := false } = some .ja ∧
    inhaltVollstaendig t { musterInhalt with verbotHinweisEnthalten := false } = some .nein ∧
    inhaltVollstaendig t { musterInhalt with verbotNachAnsicht := false, verbotHinweisEnthalten := false } = some .ja ∧
    inhaltVollstaendig t { musterInhalt with anzeigeNotwendig := .offen, anzeigeAngeordnet := false } = some .offen ∧
    inhaltVollstaendig ⟨2013, 12, 31⟩ musterInhalt = none := by decide

/-- Die Seveso-Anlage muss die Fertigstellung auch ohne Anordnung anzeigen. -/
theorem fertigstellung_bei_seveso :
    fertigstellungAnzuzeigen fassung359 true false = some (.gilt true) ∧ fertigstellungAnzuzeigen fassung359 false true = some (.gilt true) ∧
    fertigstellungAnzuzeigen fassung359 false false = some .nichtGeregelt ∧ fertigstellungAnzuzeigen ⟨2013, 12, 31⟩ true true = none := by decide

/-- Beilagen, Zustellung und die Absätze für Abweichungsbescheide. -/
theorem beilagen_und_zustellung :
    let t := fassung359
    beilagenAnzuschliessen t .genehmigungswerber = some (.gilt true) ∧ beilagenAnzuschliessen t .arbeitsinspektorat = some (.gilt true) ∧
    beilagenAnzuschliessen t .gemeinde = some (.gilt true) ∧ beilagenAnzuschliessen t .sonstigePartei = some .nichtGeregelt ∧
    zuzustellen t .genehmigungswerber = some (.gilt true) ∧ zuzustellen t .sonstigePartei = some (.gilt true) ∧
    zuzustellen t .gemeinde = some (.gilt true) ∧ zuzustellen t .ersetzteBehoerde = some (.gilt true) ∧
    zuzustellen t .arbeitsinspektorat = some .nichtGeregelt ∧
    anwendbareAbsaetze t .genehmigung = some (.gilt [2, 3, 4]) ∧ anwendbareAbsaetze t .abweichung79cAbs2 = some (.gilt [2, 3, 4]) ∧
    anwendbareAbsaetze t .anderer = some .nichtGeregelt ∧
    zuzustellen ⟨2013, 12, 31⟩ .gemeinde = none ∧ beilagenAnzuschliessen ⟨2013, 12, 31⟩ .gemeinde = none ∧
    anwendbareAbsaetze ⟨2013, 12, 31⟩ .genehmigung = none := by decide

/-- Nachbarn nur als Partei; das Arbeitsinspektorat bleibt unberührt. -/
theorem beschwerde_der_nachbarn :
    let t := fassung359
    beschwerderecht t .genehmigungswerber = some .steht ∧ beschwerderecht t (.nachbar .ja) = some .steht ∧
    beschwerderecht t (.nachbar .nein) = some .nichtNachAbs4 ∧ beschwerderecht t (.nachbar .offen) = some .offen ∧
    beschwerderecht t .arbeitsinspektorat = some .unberuehrt ∧ beschwerderecht t .anderer = some .nichtNachAbs4 ∧
    beschwerderecht ⟨2013, 12, 31⟩ .genehmigungswerber = none := by decide

/-- Zwei Monate im vereinfachten Verfahren, sonst vier; offen, wenn eine andere Bestimmung etwas anderes sagen könnte. -/
theorem frist_zwei_oder_vier_monate :
    let t := fassung359a
    entscheidungsfristMonate t .betriebsanlage .nein = some (.gilt (some 4)) ∧
    entscheidungsfristMonate t .vereinfacht .nein = some (.gilt (some 2)) ∧
    entscheidungsfristMonate t .vereinfacht .offen = some (.gilt (some 2)) ∧
    entscheidungsfristMonate t .betriebsanlage .offen = some (.gilt none) ∧
    entscheidungsfristMonate t .keinAnlagenverfahren .nein = some .nichtGeregelt ∧
    entscheidungsfristMonate ⟨2017, 7, 17⟩ .vereinfacht .nein = none := by decide

set_option maxRecDepth 10000 in
/-- Mit Daten: Antrag am Montag, 1. März 2027 (Ende Donnerstag, 1. Juli, vereinfacht Montag, 3. Mai, ein freier Tag nach dem Ende); beim Antrag am 3. Mai 2027 endet die Frist vereinfacht am Samstag, 3. Juli. -/
theorem fristen_mit_daten :
    let t : Datum := ⟨2027, 3, 1⟩
    rechtzeitigEntschieden t .betriebsanlage .nein t ⟨2027, 7, 1⟩ = some (.gilt .ja) ∧
    rechtzeitigEntschieden t .betriebsanlage .nein t ⟨2027, 7, 2⟩ = some (.gilt .nein) ∧
    rechtzeitigEntschieden t .vereinfacht .nein t ⟨2027, 5, 3⟩ = some (.gilt .offen) ∧
    rechtzeitigEntschieden t .vereinfacht .nein t ⟨2027, 5, 4⟩ = some (.gilt .nein) ∧
    rechtzeitigEntschieden t .vereinfacht .nein ⟨2027, 5, 3⟩ ⟨2027, 7, 3⟩ = some (.gilt .ja) ∧
    rechtzeitigEntschieden t .vereinfacht .nein ⟨2027, 5, 3⟩ ⟨2027, 7, 5⟩ = some (.gilt .offen) ∧
    rechtzeitigEntschieden t .vereinfacht .nein ⟨2027, 5, 3⟩ ⟨2027, 7, 6⟩ = some (.gilt .nein) ∧
    rechtzeitigEntschieden t .keinAnlagenverfahren .nein t t = some .nichtGeregelt ∧
    rechtzeitigEntschieden t .betriebsanlage .offen t t = some (.gilt .offen) ∧
    rechtzeitigEntschieden t .betriebsanlage .ja t t = some .nichtGeregelt ∧
    rechtzeitigEntschieden ⟨2017, 7, 17⟩ .vereinfacht .nein t t = none := by decide

/-- Die Umstände eines zulässigen Weiterbetriebs. -/
def musterAufhebung : Aufhebung := { durchVwGH := true, aufschiebendeWirkung := false, wieImBescheid := .ja }

/-- Höchstens ein Jahr, nicht nach der Rechtskraft des Ersatzbescheides, nur wie im Bescheid, nicht bei aufschiebender Wirkung. -/
theorem weiterbetrieb_grenzen :
    let t : Datum := ⟨2027, 1, 1⟩
    let a : Datum := ⟨2027, 2, 1⟩
    weiterbetrieb t musterAufhebung a none a = some (.gilt .ja) ∧
    weiterbetrieb t musterAufhebung a none ⟨2028, 2, 1⟩ = some (.gilt .ja) ∧
    weiterbetrieb t musterAufhebung a none ⟨2028, 2, 2⟩ = some (.gilt .nein) ∧
    weiterbetrieb t musterAufhebung a none ⟨2027, 1, 31⟩ = some (.gilt .offen) ∧
    weiterbetrieb t musterAufhebung a (some ⟨2027, 6, 1⟩) ⟨2027, 5, 31⟩ = some (.gilt .ja) ∧
    weiterbetrieb t musterAufhebung a (some ⟨2027, 6, 1⟩) ⟨2027, 6, 1⟩ = some (.gilt .offen) ∧
    weiterbetrieb t musterAufhebung a (some ⟨2027, 6, 1⟩) ⟨2027, 6, 2⟩ = some (.gilt .nein) ∧
    weiterbetrieb t { musterAufhebung with wieImBescheid := .nein } a none a = some (.gilt .nein) ∧
    weiterbetrieb t { musterAufhebung with aufschiebendeWirkung := true } a none a = some (.gilt .nein) ∧
    weiterbetrieb t { musterAufhebung with durchVwGH := false } a none a = some .nichtGeregelt ∧
    weiterbetrieb ⟨2013, 12, 31⟩ musterAufhebung a none a = none := by decide

set_option maxRecDepth 20000 in
/-- Beginn der Fassungen der §§ 359, 359a und 359c. -/
theorem beginn_359 :
    (fertigstellungAnzuzeigen ⟨2014, 1, 1⟩ true false).isSome = true ∧ (fertigstellungAnzuzeigen ⟨2013, 12, 31⟩ true false).isSome = false ∧
    (entscheidungsfristMonate ⟨2017, 7, 18⟩ .betriebsanlage .nein).isSome = true ∧ (entscheidungsfristMonate ⟨2017, 7, 17⟩ .betriebsanlage .nein).isSome = false ∧
    (weiterbetrieb ⟨2014, 1, 1⟩ musterAufhebung ⟨2027, 1, 1⟩ none ⟨2027, 2, 1⟩).isSome = true ∧ (weiterbetrieb ⟨2013, 12, 31⟩ musterAufhebung ⟨2027, 1, 1⟩ none ⟨2027, 2, 1⟩).isSome = false := by decide +kernel

end AustrianLawLean.GewO.Genehmigungsbescheid359
