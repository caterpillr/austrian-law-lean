import AustrianLawLean.GebAG.Zeuge
import AustrianLawLean.KartG.Kartellgericht

/-!
# Fachkundige Laienrichter und Sachverständige in Kartellsachen (§§ 64 bis 73 KartG)

Fassung: RIS, Kartellgesetz 2005 (Gesetzesnummer `20004174`), geltende Fassung am 25. Dezember 2026, CC BY 4.0. § 64 (`NOR40065849`), § 65 (`NOR40277139`), § 66 (`NOR40065851`), § 67 (`NOR40065852`), § 68 (`NOR40192511`), § 69 (`NOR40065854`), § 70 (`NOR40146418`), § 71 (`NOR40065856`), § 72 (`NOR40065857`), § 73 (`NOR40192512`).

* **Laienrichter sind keine Laien im Fach:** Sie brauchen ein abgeschlossenes Studium in Recht, Handel oder Wirtschaft und längere Berufserfahrung.
* **Die Kammern schlagen vor,** der Justizminister wählt aus, der Bundespräsident ernennt.
* **Im Amt sind sie unabhängig** und haben dieselben Befugnisse wie Richter. Sie dürfen sich Kommerzialrat nennen, nach fünf Jahren auch noch nach dem Ende des Amtes.
* **Schluss ist mit dem Jahr,** in dem sie 65 werden.
* **Sachverständige** für Wettbewerbsökonomie stehen in einer Liste, die das Handelsgericht Wien für ganz Österreich führt.

Zum Vergleich mit früher dienen § 68 (`NOR40065853`) und § 73 (`NOR40146419`), dazu das Übergangsrecht in § 86 (`NOR40277140`).

## Rechtsprechung

Abfrage am 25. Dezember 2026 nach Norm und im Volltext zu §§ 64 bis 73 (Justiz, VwGH, VfGH). 5 Ob 154/07v ist zu dieser Stelle im Volltext gelesen.

* **OGH RS0123013** (5 Ob 154/07v): Außer in § 72 regelt das Kartellgesetz die Ablehnung nicht. Für Richter und Laienrichter gelten »die allgemeinen Regelungen der §§ 19 ff JN«, also vor allem Befangenheit.

**Materialien** (Auslegungshilfe): ErläutRV 1522 BlgNR XXV. GP zu §§ 68 und 73.

## Befunde

* **Ein ausländisches Studium genügt nach dem Wortlaut nicht** (`kartg_laienrichter_eignung`): § 66 verlangt ein inländisches.
* **Fünf Jahre auf den Tag genau reichen für den Titel** (`kartg_kommerzialrat`).
* **Wer am 1. Jänner Geburtstag hat, verliert vielleicht ein Jahr** (`kartg_laienrichter_amtsende`): Es ist nicht geklärt, ob man das Lebensjahr schon am Tag davor vollendet.
* **Schlägt eine Kammer nicht rechtzeitig vor, kann der Minister frei auswählen** (`kartg_laienrichter_vorschlag`).

## Auslegung

* **§ 64 Abs 5:** Für versäumte Zeit gelten die Regeln für Zeugen entsprechend (§ 3 Abs 1 Z 2, § 18 GebAG, `GebAG.Zeuge`). Ohne bescheinigten Vermögensnachteil gibt es also nichts. Um die Hälfte höher ist nur die Pauschale je Stunde, nicht der Ersatz des Verdienstes, der tatsächlich entgangen ist. § 3 Abs 2 GebAG über Zeugen im öffentlichen Dienst passt nicht, weil er eine Aussage über dienstliche Wahrnehmungen voraussetzt.
* **§ 64 Abs 3 und 4:** Für jede Sitzung in einer anderen Sache gibt es die volle Vergütung. Mehrere Sitzungen in derselben Sache am selben Tag nennt Abs 4 nicht, Abs 3 spricht aber von jeder Sitzung. Das Ergebnis ist deshalb eine Spanne.
* **§ 66 Z 3:** Ob ein im Inland nostrifiziertes Studium als inländisch gilt, sagt das Gesetz nicht. Das ist eine Eingabe.
* **§ 69:** Nach VwGH 95/08/0240 ist ein Lebensjahr mit dem Ablauf des Tages vor dem Geburtstag vollendet, nach VwGH 84/03/0354 erst am Geburtstag (`Grundlagen.Lebensalter`). Beide Entscheidungen betreffen andere Gesetze.
* **§ 70 Abs 2:** Abs 1 Z 1 bis 3 folgt dem Verfahren, in dem Richter versetzt oder pensioniert werden, Z 4 dem Disziplinarverfahren für Richter.
* **§ 86 Abs 6 Satz 4:** „Zu diesem Zeitpunkt“ ist als der Tag gelesen, an dem die alte Liste ausläuft.
* **§ 86 Abs 7:** Ob mit weniger als fünf Laienrichtern alle zusammen gemeint sind oder die einer Kammer, ist nicht gesagt.

## Zeitlicher Bereich

* Das Gesetz gilt seit 1. Jänner 2006. Funktionen, die nach einem Tag fragen, geben davor `none`, die übrigen gelten ab diesem Tag. Wer schon nach dem KartG 1988 ernannt war, blieb im Amt (§ 92 Abs 1).
* § 68 Abs 1 gilt seit 1. Mai 2017. Davor hatte das Kartellobergericht zehn Laienrichter je Kammer.
* § 73 gilt seit 1. Mai 2017 (§ 86 Abs 5). Davor gab es eine Liste mit zwölf Sachverständigen beim Oberlandesgericht Wien. Sie lief aus, als die begonnene Frist von fünf Jahren endete (§ 86 Abs 6).

## Nicht modelliert

* @nicht-modelliert p64/abs2: Unabhängigkeit und Befugnisse; keine Bedingung.
* @nicht-modelliert p65/t1: Wer mitwirkt; keine Bedingung.
* @nicht-modelliert p68/abs2/satz1: Die Kammer „soll“ zwei Personen nennen und reihen. An einen anderen Vorschlag knüpft das Gesetz keine Folge.
* @nicht-modelliert p68/abs2/satz2: Nachweise zum Vorschlag.
* @nicht-modelliert p71/t1, p71/z1, p71/z2, p71/z3, p71/z4, p71/z5: Eine Liste von Umständen, die sofort zu melden sind. Eine Folge nennt § 71 nicht; wiederholte Versäumnisse können nach § 70 Abs 1 Z 3 zählen.
* Reise- und Aufenthaltskosten nach § 64 Abs 5; sie richten sich nach den Regeln für Zeugen (`GebAG.Zeuge`).
* Das Gehalt, nach dem sich die Vergütung richtet; es ist eine Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 64 bis 73 KartG, § 86 Abs 6 und 7 KartG, OGH RS0123013 (fachkundige Laienrichter: Titel, Vergütung, Eignung, Unvereinbarkeit, Vorschlag, Amtsende, Enthebung, Ablehnung; Liste der Sachverständigen) | `kartg_kommerzialrat`, `kartg_laienrichter_verguetung`, `kartg_laienrichter_zeitversaeumnis`, `kartg_laienrichter_zeitversaeumnis_grenzen`, `kartg_laienrichter_eignung`, `kartg_laienrichter_unvereinbar`, `kartg_laienrichter_zahl`, `kartg_laienrichter_nachbesetzung`, `kartg_laienrichter_vorschlag`, `kartg_laienrichter_amtsende`, `kartg_laienrichter_enthebung`, `kartg_laienrichter_ablehnung`, `kartg_sachverstaendigenliste`, `kartg_sachverstaendige_altes_verfahren`

namespace AustrianLawLean.KartG.Laienrichter

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)
open AustrianLawLean.KartG.Kartellgericht (Gericht Entsender)
open AustrianLawLean.KartG.Uebergangsrecht (abInkrafttreten mai2017)
open AustrianLawLean.GebAG.Zeuge (Zeitwahl Zeitentschaedigung)

/-! ## Titel und Vergütung (§ 64) -/

/-- § 64 Abs 1: Darf sich die Person „Kommerzialrat“ nennen? `ende`: letzter Tag im Amt, `none` solange sie im Amt ist. Ergebnis `none`: `heute` liegt vor 2006.
    * @key p64/abs1/satz1, p64/abs1/satz2 -/
def titel (beginn : KalenderTag) (ende : Option KalenderTag) (heute : KalenderTag) : Option Bool :=
  abInkrafttreten heute (beginn.val.le heute.val && match ende with
  | none => true
  | some e => heute.val.le e.val || decide ((beginn.val.plusJahre 5).toTag ≤ e.val.toTag + 1))

/-- Im Amt darf man den Titel ab dem ersten Tag führen. Danach nur, wenn es mindestens fünf Jahre waren, hier vom 1. März 2020 bis zum 28. Februar 2025. -/
theorem kartg_kommerzialrat :
    titel (kt 2024 3 1) none (kt 2024 3 1) = some true ∧ titel (kt 2024 3 1) none (kt 2024 2 29) = some false ∧ titel (kt 2020 3 1) (some (kt 2025 2 28)) (kt 2026 3 2) = some true ∧ titel (kt 2020 3 1) (some (kt 2025 2 27)) (kt 2026 3 2) = some false ∧
    titel (kt 2020 3 1) (some (kt 2025 2 27)) (kt 2025 2 27) = some true ∧ titel (kt 2004 3 1) none (kt 2005 12 31) = none ∧ titel (kt 2004 3 1) none (kt 2006 1 1) = some true := by
  decide

/-- § 64 Abs 3: Vergütung für eine Sitzung in Millionstel Euro, damit nichts zu runden ist. `gehaltCent`: Gehalt in der Dienstklasse V, Gehaltsstufe 2, mit Teuerungszulagen. Wer berichtet, bekommt das Doppelte.
    * @key p64/abs3/satz1, p64/abs3/satz2 -/
def verguetungMillionstel (g : Gericht) (gehaltCent : Nat) (berichterstatter : Bool) : Nat :=
  gehaltCent * (match g with | .kartellgericht => 468 | .kartellobergericht => 668) * if berichterstatter then 2 else 1

/-- § 64 Abs 3 und 4: Für wie viele Sitzungen an einem Tag gibt es die volle Vergütung, mindestens und höchstens? `sitzungenJeSache`: Zahl der Sitzungen in jeder Rechtssache.
    * @key p64/abs4 -/
def bezahlteSitzungen (sitzungenJeSache : List Nat) : Nat × Nat := ((sitzungenJeSache.filter (0 < ·)).length, sitzungenJeSache.sum)

/-- Wären 3.000 Euro das maßgebliche Gehalt, gäbe es beim Kartellgericht 140,40 Euro für eine Sitzung, für die Berichterstatterin 280,80 Euro, beim Obersten Gerichtshof 200,40 Euro. Zwei Sitzungen in verschiedenen Sachen zählen doppelt; bei zwei Sitzungen in derselben Sache ist das nicht geklärt. -/
theorem kartg_laienrichter_verguetung :
    verguetungMillionstel .kartellgericht 300000 false = 140400000 ∧ verguetungMillionstel .kartellgericht 300000 true = 280800000 ∧ verguetungMillionstel .kartellobergericht 300000 false = 200400000 ∧
    bezahlteSitzungen [1, 1] = (2, 2) ∧ bezahlteSitzungen [2] = (1, 2) ∧ bezahlteSitzungen [1, 0] = (1, 1) := by
  decide

/-- § 64 Abs 5: Entschädigung für versäumte Zeit, wie bei Zeugen (`GebAG.Zeuge.zeit`), aber mit einer um die Hälfte höheren Pauschale (§ 18 Abs 1 Z 1 GebAG). `none`: Tätigkeit vor 2006.
    * `minuten`: versäumte Zeit außerhalb der Sitzungen und Verhandlungen, etwa für die Anreise. Für die Sitzung selbst gibt es keine Entschädigung.
    * `nachteilBescheinigt`: Durch die versäumte Zeit entsteht ein Vermögensnachteil, und das ist bescheinigt.
    * `entgangenCent`: bescheinigter Verdienst, der in dieser Zeit tatsächlich entgangen ist, oder Kosten einer Vertretung.
    * @key p64/abs5 -/
def zeitversaeumnis (beginn : KalenderTag) (minuten : Nat) (nachteilBescheinigt : Bool) (entgangenCent : Option Nat) (wahl : Zeitwahl) : Option Zeitentschaedigung :=
  (abInkrafttreten beginn ()).bind fun _ => (GebAG.Zeuge.stufeAm beginn.val.toTag).map fun s =>
    match GebAG.Zeuge.zeit s ⟨minuten, nachteilBescheinigt, false, none, .pauschale⟩ with
    | .keine grund => .keine grund
    | _ =>
      let pauschale := GebAG.Zeuge.runde10 (GebAG.Zeuge.begonneneStunden minuten * GebAG.Zeuge.betrag s .zeit * 3 / 2)
      match wahl, entgangenCent with
      | .konkret, some c => if minuten = 0 then .pauschale 0 else if c < pauschale then .offen (GebAG.Zeuge.runde10 c) pauschale else .konkret (GebAG.Zeuge.runde10 c)
      | _, _ => .pauschale pauschale

/-- Eine Laienrichterin reist 2026 zwei Stunden an und bescheinigt, dass sie dadurch einen Nachteil hat: Sie bekommt pauschal 61,80 Euro, eine Zeugin 41,20 Euro. Ohne Nachteil bekommt sie nichts. Sind ihr nachweislich 200 Euro entgangen, kann sie stattdessen diese verlangen; dieser Betrag wird nicht erhöht. -/
theorem kartg_laienrichter_zeitversaeumnis :
    zeitversaeumnis (kt 2026 3 2) 120 true none .pauschale = some (.pauschale 6180) ∧ GebAG.Zeuge.zeit .ab2024 ⟨120, true, false, none, .pauschale⟩ = .pauschale 4120 ∧
    zeitversaeumnis (kt 2026 3 2) 120 false none .pauschale = some (.keine .nachteilNichtBescheinigt) ∧ zeitversaeumnis (kt 2026 3 2) 120 true (some 20000) .konkret = some (.konkret 20000) ∧
    zeitversaeumnis (kt 2026 3 2) 120 true (some 20000) .pauschale = some (.pauschale 6180) ∧ zeitversaeumnis (kt 2026 3 2) 120 true none .konkret = some (.pauschale 6180) := by
  decide

/-- Jede begonnene Stunde zählt. Ist weniger entgangen als die höhere Pauschale, ist wie bei Zeugen nicht geklärt, ob der kleinere Betrag verlangt werden kann. Für die Sitzung allein gibt es nichts. -/
theorem kartg_laienrichter_zeitversaeumnis_grenzen :
    zeitversaeumnis (kt 2026 3 2) 121 true none .pauschale = some (.pauschale 9270) ∧ zeitversaeumnis (kt 2026 3 2) 120 true (some 6179) .konkret = some (.offen 6180 6180) ∧ zeitversaeumnis (kt 2026 3 2) 120 true (some 5000) .konkret = some (.offen 5000 6180) ∧ zeitversaeumnis (kt 2026 3 2) 120 true (some 6180) .konkret = some (.konkret 6180) ∧
    zeitversaeumnis (kt 2026 3 2) 120 true (some 6184) .konkret = some (.konkret 6180) ∧ zeitversaeumnis (kt 2026 3 2) 0 true (some 20000) .konkret = some (.pauschale 0) ∧ zeitversaeumnis (kt 2006 1 1) 60 true none .pauschale = some (.pauschale 1820) ∧ zeitversaeumnis (kt 2005 12 31) 60 true none .pauschale = none := by
  decide

/-! ## Eignung, Unvereinbarkeit und Ernennung (§§ 65 bis 68) -/

/-- Eine Person, die vorgeschlagen wird oder schon im Amt ist. -/
structure Person where
  /-- Sie will das Amt übernehmen (§ 66 Z 1). -/
  bereit : Bool
  /-- Sie könnte Geschworene oder Schöffe sein (§ 66 Z 2). -/
  schoeffenfaehig : Wertung
  /-- Sie hat ein inländisches Studium in Recht, Handel oder Wirtschaft abgeschlossen (§ 66 Z 3). -/
  inlaendischesStudium : Wertung
  /-- Sie hat längere Berufserfahrung in Recht oder Wirtschaft (§ 66 Z 4). -/
  berufserfahrung : Wertung
  /-- Mehrere Kammern schlagen sie gleichzeitig vor, oder sie wäre bei beiden Gerichten (§ 67 Z 1). -/
  mehrfach : Bool
  /-- Sie gehört einer Regierung, dem Nationalrat oder dem Bundesrat an (§ 67 Z 2). -/
  politischesAmt : Bool
  deriving DecidableEq, Repr

/-- § 66: Erfüllt die Person die Voraussetzungen? Alle vier sind nötig.
    * @key p66/t1, p66/z1, p66/z2, p66/z3, p66/z4 -/
def Person.geeignet (p : Person) : Wertung := und (ofBool p.bereit) (und p.schoeffenfaehig (und p.inlaendischesStudium p.berufserfahrung))

/-- § 67: Ist das Amt mit einer anderen Stellung unvereinbar?
    * @key p67/t1, p67/z1, p67/z2 -/
def Person.unvereinbar (p : Person) : Bool := p.mehrfach || p.politischesAmt

/-- §§ 66, 67: Darf sie ernannt werden? -/
def Person.ernennbar (p : Person) : Wertung := und p.geeignet (ofBool (!p.unvereinbar))

/-- Eine Betriebswirtin mit Wiener Studium und langer Berufserfahrung. -/
def betriebswirtin : Person := ⟨true, .ja, .ja, .ja, false, false⟩

/-- Alle Voraussetzungen müssen erfüllt sein. Mit einem ausländischen Studium geht es nach dem Wortlaut nicht. -/
theorem kartg_laienrichter_eignung :
    betriebswirtin.geeignet = .ja ∧ { betriebswirtin with inlaendischesStudium := .nein }.geeignet = .nein ∧ { betriebswirtin with inlaendischesStudium := .offen }.geeignet = .offen ∧ { betriebswirtin with bereit := false }.geeignet = .nein ∧ { betriebswirtin with schoeffenfaehig := .nein }.geeignet = .nein ∧ { betriebswirtin with berufserfahrung := .nein }.geeignet = .nein := by
  decide

/-- Wer im Nationalrat sitzt, kann nicht Laienrichter sein. Auch bei beiden Gerichten zugleich geht es nicht. -/
theorem kartg_laienrichter_unvereinbar :
    betriebswirtin.ernennbar = .ja ∧ { betriebswirtin with politischesAmt := true }.ernennbar = .nein ∧ { betriebswirtin with mehrfach := true }.ernennbar = .nein ∧ { betriebswirtin with berufserfahrung := .offen }.ernennbar = .offen := by
  decide

/-- § 68 Abs 1: Wie viele Laienrichter schlägt der Justizminister auf Vorschlag dieser Kammer vor? `tag`: Tag des Vorschlags. `none`: vor 2006.
    * @key p68/abs1/satz1, p68/abs1/satz2 -/
def stellen (g : Gericht) (e : Entsender) (tag : KalenderTag) : Option Nat :=
  abInkrafttreten tag (match g, e with
  | .kartellgericht, _ => 5
  | .kartellobergericht, .landwirtschaftskammern => 0
  | .kartellobergericht, _ => if tag.val.lt mai2017.val then 10 else 5)

/-- Beim Kartellgericht gibt es fünf je Kammer, zusammen 15. Beim Kartellobergericht sind es zehn, früher 20; die Landwirtschaftskammern schlagen dort niemanden vor. -/
theorem kartg_laienrichter_zahl :
    [Entsender.arbeiterkammer, .wirtschaftskammer, .landwirtschaftskammern].map (stellen .kartellgericht · (kt 2026 3 2)) = [some 5, some 5, some 5] ∧ [Entsender.arbeiterkammer, .wirtschaftskammer, .landwirtschaftskammern].map (stellen .kartellobergericht · (kt 2017 5 1)) = [some 5, some 5, some 0] ∧
    [Entsender.arbeiterkammer, .wirtschaftskammer, .landwirtschaftskammern].map (stellen .kartellobergericht · (kt 2017 4 30)) = [some 10, some 10, some 0] ∧ stellen .kartellobergericht .arbeiterkammer (kt 2005 12 31) = none := by
  decide

/-- § 86 Abs 7: Darf der Minister seit 1. Mai 2017 neue Laienrichter für das Kartellobergericht vorschlagen? Erst, wenn es weniger als fünf sind. `ak`, `wko`: noch vorhandene je Kammer. `offen`: Zusammen sind es noch fünf, aber eine Kammer hat weniger.
    * @key p86/abs7 -/
def nachbesetzung (ak wko : Nat) : Wertung := if ak + wko < 5 then .ja else if ak < 5 || wko < 5 then .offen else .nein

/-- Bleiben von jeder Kammer mindestens fünf, wird nicht nachbesetzt. -/
theorem kartg_laienrichter_nachbesetzung :
    nachbesetzung 5 5 = .nein ∧ nachbesetzung 4 9 = .offen ∧ nachbesetzung 9 4 = .offen ∧ nachbesetzung 2 3 = .offen ∧ nachbesetzung 2 2 = .ja := by
  decide

/-- § 68 Abs 3: Darf der Justizminister diese Person vorschlagen? `vonDerKammer`: Die Kammer hat sie vorgeschlagen. `fristVersaeumt`: Die Kammer hat ihr Recht nicht in der angemessenen Frist ausgeübt, die der Minister bestimmt hat.
    * @key p68/abs3 -/
def ministerDarfVorschlagen (vonDerKammer fristVersaeumt : Bool) : Ausgang := if vonDerKammer || fristVersaeumt then .besteht else .ausgeschlossen

/-- An die Vorschläge der Kammer ist der Minister gebunden, solange sie rechtzeitig kommen. -/
theorem kartg_laienrichter_vorschlag :
    ministerDarfVorschlagen true false = .besteht ∧ ministerDarfVorschlagen false false = .ausgeschlossen ∧ ministerDarfVorschlagen false true = .besteht := by
  decide

/-! ## Ende des Amtes (§§ 69, 70) -/

/-- § 69: Das frühestmögliche und das späteste Jahr, mit dessen Ablauf das Amt endet. Sie unterscheiden sich nur bei einem Geburtstag am 1. Jänner.
    * @key p69/t1 -/
def jahrDesAmtsendes (geburt : KalenderTag) : Nat × Nat :=
  let j := geburt.val.jahr + 65
  (if geburt.val.monat = 1 ∧ geburt.val.tag = 1 then j - 1 else j, j)

/-- Wer am 2. Jänner oder am 31. Dezember 1965 geboren ist, bleibt bis Ende 2030. Beim 1. Jänner 1965 ist es Ende 2029 oder Ende 2030. -/
theorem kartg_laienrichter_amtsende :
    jahrDesAmtsendes (kt 1965 1 2) = (2030, 2030) ∧ jahrDesAmtsendes (kt 1965 12 31) = (2030, 2030) ∧ jahrDesAmtsendes (kt 1965 1 1) = (2029, 2030) ∧ jahrDesAmtsendes (kt 1965 2 1) = (2030, 2030) := by
  decide

/-- Warum jemand das Amt verliert (§ 70 Abs 1 und 3). -/
inductive Enthebungsgrund where
  /-- Eine Voraussetzung der Ernennung fehlte oder ist weggefallen (Z 1). -/
  | voraussetzungFehlt
  /-- Unvereinbarkeit (Z 2). -/
  | unvereinbarkeit
  /-- Pflichten wiederholt vernachlässigt. `entschuldigt`: mit genügender Entschuldigung (Z 3). -/
  | pflichtenVernachlaessigt (wiederholt entschuldigt : Wertung)
  /-- Verhalten, das mit dem Ansehen des Amtes unvereinbar ist (Z 4). -/
  | ansehen
  /-- Auf eigenen Wunsch (Abs 3). -/
  | eigenerWunsch
  deriving DecidableEq, Repr

/-- Wer enthebt und in welchem Verfahren. -/
inductive Enthebung where
  /-- Oberster Gerichtshof nach § 93 Abs 1 RStDG. -/
  | obersterGerichtshof
  /-- Oberster Gerichtshof wie in einem Disziplinarverfahren gegen Richter; eine andere Strafe ist nicht möglich. -/
  | obersterGerichtshofDisziplinar
  | justizminister
  deriving DecidableEq, Repr

/-- § 70 Abs 1: Ist die Person zu entheben?
    * @key p70/abs1/satz1, p70/abs1/z1, p70/abs1/z2, p70/abs1/z3, p70/abs1/z4, p70/abs3 -/
def Enthebungsgrund.zuEntheben : Enthebungsgrund → Ausgang
  | .pflichtenVernachlaessigt wiederholt entschuldigt => folgeWenn (und wiederholt (nicht entschuldigt))
  | _ => .besteht

/-- § 70 Abs 2 und 3: Wer entscheidet darüber?
    * @key p70/abs2 -/
def Enthebungsgrund.durch : Enthebungsgrund → Enthebung
  | .voraussetzungFehlt | .unvereinbarkeit | .pflichtenVernachlaessigt _ _ => .obersterGerichtshof
  | .ansehen => .obersterGerichtshofDisziplinar
  | .eigenerWunsch => .justizminister

/-- Einmal zu fehlen kostet das Amt nicht. Wer gehen will, wendet sich an den Justizminister; sonst entscheidet der Oberste Gerichtshof. -/
theorem kartg_laienrichter_enthebung :
    (Enthebungsgrund.pflichtenVernachlaessigt .ja .nein).zuEntheben = .besteht ∧ (Enthebungsgrund.pflichtenVernachlaessigt .nein .nein).zuEntheben = .nichtGeregelt ∧ (Enthebungsgrund.pflichtenVernachlaessigt .ja .ja).zuEntheben = .nichtGeregelt ∧ [Enthebungsgrund.voraussetzungFehlt, .unvereinbarkeit, .ansehen, .eigenerWunsch].map (·.zuEntheben) = [.besteht, .besteht, .besteht, .besteht] ∧
    [Enthebungsgrund.voraussetzungFehlt, .unvereinbarkeit, .pflichtenVernachlaessigt .ja .nein, .ansehen, .eigenerWunsch].map (·.durch) = [.obersterGerichtshof, .obersterGerichtshof, .obersterGerichtshof, .obersterGerichtshofDisziplinar, .justizminister] := by
  decide

/-! ## Ablehnung (§ 72) -/

/-- § 72: Kann eine Partei die Laienrichterin ablehnen? `befangen`: Es gibt einen Grund nach §§ 19 ff JN, wie bei jedem Richter.
    * @key p72/t1 -/
def Person.ablehnbar (p : Person) (befangen : Wertung) : Wertung := oder befangen (nicht p.ernennbar)

/-- Eine Laienrichterin kann man ablehnen, wenn sie befangen ist, und auch, wenn sie gar nicht hätte ernannt werden dürfen. -/
theorem kartg_laienrichter_ablehnung :
    betriebswirtin.ablehnbar .nein = .nein ∧ betriebswirtin.ablehnbar .ja = .ja ∧ { betriebswirtin with berufserfahrung := .nein }.ablehnbar .nein = .ja ∧ { betriebswirtin with politischesAmt := true }.ablehnbar .nein = .ja ∧ betriebswirtin.ablehnbar .offen = .offen := by
  decide

/-! ## Sachverständige (§ 73) -/

/-- Wo Sachverständige für Kartellsachen eingetragen sind. -/
inductive Liste where
  /-- Besondere Liste mit zwölf Sachverständigen beim Oberlandesgericht Wien. -/
  | oberlandesgerichtWien
  /-- Allgemeine Liste, Fachgebiet Wettbewerbsökonomie, geführt vom Handelsgericht Wien für ganz Österreich. -/
  | handelsgerichtWien
  deriving DecidableEq, Repr

/-- § 73, § 86 Abs 5 und 6: Welche Listen gab es an diesem Tag? `fristEnde`: letzter Tag der Frist von fünf Jahren, die am 1. Mai 2017 für die alte Liste lief. `none`: vor 2006.
    * @key p73/t1, p86/abs6/satz3 -/
def listen (fristEnde tag : KalenderTag) : Option (List Liste) :=
  abInkrafttreten tag (if tag.val.lt mai2017.val then [.oberlandesgerichtWien] else if tag.val.le fristEnde.val then [.oberlandesgerichtWien, .handelsgerichtWien] else [.handelsgerichtWien])

/-- Lief die alte Frist bis Ende 2020, gab es bis dahin beide Listen nebeneinander, danach nur mehr die beim Handelsgericht Wien. -/
theorem kartg_sachverstaendigenliste :
    listen (kt 2020 12 31) (kt 2017 4 30) = some [.oberlandesgerichtWien] ∧ listen (kt 2020 12 31) (kt 2017 5 1) = some [.oberlandesgerichtWien, .handelsgerichtWien] ∧ listen (kt 2020 12 31) (kt 2020 12 31) = some [.oberlandesgerichtWien, .handelsgerichtWien] ∧ listen (kt 2020 12 31) (kt 2021 1 1) = some [.handelsgerichtWien] ∧ listen (kt 2020 12 31) (kt 2005 12 31) = none := by
  decide

/-- § 86 Abs 6 Satz 4: Gilt jemand von der alten Liste nach ihrem Ende in einem Verfahren weiter als allgemein beeidet? `fristEnde` wie bei `listen`. `bestellt`: Tag der Bestellung in diesem Verfahren. `abgeschlossen`: Tag, an dem es endete, `none`: Es läuft noch.
    * @key p86/abs6/satz4 -/
def weiterBeeidet (fristEnde bestellt : KalenderTag) (abgeschlossen : Option KalenderTag) : Bool :=
  bestellt.val.le fristEnde.val && abgeschlossen.all (fun e => fristEnde.val.lt e.val)

/-- Wer schon bestellt war, als die alte Liste Ende 2020 auslief, bleibt in diesem Verfahren beeidet, solange es damals noch lief. Für ein neues Verfahren gilt das nicht. -/
theorem kartg_sachverstaendige_altes_verfahren :
    weiterBeeidet (kt 2020 12 31) (kt 2020 12 31) none = true ∧ weiterBeeidet (kt 2020 12 31) (kt 2021 1 1) none = false ∧ weiterBeeidet (kt 2020 12 31) (kt 2019 5 6) (some (kt 2021 1 1)) = true ∧ weiterBeeidet (kt 2020 12 31) (kt 2019 5 6) (some (kt 2020 12 31)) = false := by
  decide

end AustrianLawLean.KartG.Laienrichter
