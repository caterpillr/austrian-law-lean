import AustrianLawLean.StVG.PflichtenGefangener

/-!
# Strafvollzug: Aufwandsersatz, Verzicht, Zurückbehaltung und Verfall (§§ 32a, 37 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), Gesetzesnummer `10002135`: § 32a (`NOR40106126`), § 37 (`NOR40106128`).
Als frühere Fassungen gelesen (historisch): § 32a `NOR40059308`, `NOR40023074`.
**Ab wann:** § 32a Abs 2 und 3 ab 1. Jänner 2005 (gelesene Fassung mit 3 000 Euro), Abs 1 (ärztliche Betreuung) und Abs 4 ab 18. Juni 2009, § 37 ab 18. Juni 2009. Vorher keine Antwort. Der Betrag stand davor anders (2 181 Euro im gelesenen Stand von 2003).

Zitate:
* **§ 32a StVG:**
  * § 32a Abs 1: „Führt ein Strafgefangener durch eine Flucht, durch eine vorsätzliche Selbstbeschädigung oder durch wiederholte grundlose Inanspruchnahme ärztlicher Betreuung besondere Aufwendungen herbei, so hat er diese zu ersetzen.“
  * § 32a Abs 2 Satz 1: „Würde durch den Ersatz für besondere Aufwendungen (Abs. 1) oder für Schäden, die ein Strafgefangener am Anstaltsgut herbeigeführt und nach den Bestimmungen des bürgerlichen Rechtes zu ersetzen hat, der Unterhalt des Ersatzpflichtigen oder der ihm gegenüber Unterhaltsberechtigten oder sein Fortkommen gefährdet, so ist auf die Geltendmachung von Ersatzansprüchen bis zu einem Betrag von 3 000 Euro ganz oder teilweise zu verzichten.“
  * § 32a Abs 2 Satz 2: „Der Verzicht steht dem Anstaltsleiter zu.“
  * § 32a Abs 3 Satz 1: „Zur Sicherung des Ersatzanspruches steht dem Bund schon vor der Entscheidung über den Anspruch ein Zurückbehaltungsrecht an den Verwahrnissen des Strafgefangenen zu.“
  * § 32a Abs 3 Satz 2: „Das Zurückbehaltungsrecht unterliegt den gleichen Beschränkungen, die bei der Eintreibung der zu sichernden Beträge zu beachten sind.“
  * § 32a Abs 4 Satz 1: „Der Aufwandsersatz für die wiederholte grundlose Inanspruchnahme ärztlicher Betreuung ist erforderlichenfalls in angemessenen Teilbeträgen vom Hausgeld einzubehalten.“
  * § 32a Abs 4 Satz 2: „Zur Bestreitung des Aufwandsersatzes dürfen die Strafgefangenen auch Gelder verwenden, die ihnen sonst für die Verschaffung von Leistungen im Strafvollzug nicht zur Verfügung stehen.“
* **§ 37 StVG:**
  * § 37 Abs 1 Satz 1: „Werden bei einem Strafgefangenen Geld oder Gegenstände entdeckt, die ihm nicht ordnungsgemäß überlassen worden sind, so sind das Geld und die Gegenstände zugunsten des Bundes für verfallen zu erklären, soweit nicht dritte Personen ein nach § 367 des Allgemeinen bürgerlichen Gesetzbuches geschütztes Eigentum nachweisen und sie an dem Zustandekommen des verbotenen Besitzes kein Verschulden trifft.“
  * § 37 Abs 1 Satz 2: „Ebenso ist vorzugehen, wenn sonst im Bereich einer Anstalt zum Vollzug von Freiheitsstrafen verborgenes Geld oder verborgene Gegenstände (§ 395 des Allgemeinen bürgerlichen Gesetzbuches) oder Sachen entdeckt werden, die offensichtlich dazu bestimmt sind, daß sie einem Strafgefangenen entgegen den Bestimmungen dieses Bundesgesetzes zukommen.“
  * § 37 Abs 2: „Die Entscheidung über den Verfall steht dem Anstaltsleiter zu.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 unter der Norm: Justiz (erste 30 Rechtssätze je Paragraph), VwGH und VfGH (je bis 50 Rechtssätze). Nur Rechtssätze, keine Volltextsuche in Entscheidungstexten. Eingeordnet sind die unten genannten Rechtssätze; die übrigen Treffer sind nicht einzeln eingeordnet. Trefferzahlen: § 32a in allen drei Gerichten 0; § 37 Justiz 3, VwGH 1.

* **§ 37 Abs 1, OGH RS0088373:** Die Pflicht, den Verfall von nicht ordnungsgemäß überlassenem Geld zu veranlassen, trifft auch den Justizwachebeamten außerhalb seiner Diensteinteilung (Strafrecht, frühere Rechtslage).
* **§ 37 Abs 1 und § 33, OGH RS0088376:** »Der Besitz von Geld und nicht ordnungsgemäß überlassenen Gegenständen ist dem Strafgefangenen grundsätzlich, also auch im Entlassungsvollzug untersagt.«
* **§ 37 Abs 1, VwGH 2010/06/0005:** Der Verfall bewirkt den Verlust des Eigentums, der nicht mit dem Vollzug endet und auch Nichtgefangene treffen kann.

## Spannungen

**Wortlautfragen:**
* § 32a Abs 2: ‚auf die Geltendmachung von Ersatzansprüchen bis zu einem Betrag von 3 000 Euro ganz oder teilweise zu verzichten‘: ‚bis zu einem Betrag‘ kann den Verzicht begrenzen (auch bei einem höheren Anspruch ist bis 3 000 Euro zu verzichten) oder die erfassten Ansprüche (nur Ansprüche bis 3 000 Euro). Die frühere Fassung mit 2 181 Euro ist gleich gebaut. Beide Lesarten sind sprachlich möglich und führen bei höheren Ansprüchen zu verschiedenen Ergebnissen, darum ist es dort offen.
* § 37 Abs 1 Satz 2: ‚die offensichtlich dazu bestimmt sind‘ wird auf die Sachen bezogen, nicht auf das verborgene Geld und die verborgenen Gegenstände.

## Befunde

* **Die Ausnahme vom Verfall braucht beides (`stvgVerfallAusnahmeBraucht`):** nachgewiesenes Eigentum nach § 367 ABGB und kein Verschulden.
* **Aufwandsersatz für ärztliche Betreuung nur bei wiederholter und grundloser Inanspruchnahme (`stvgAufwandsersatzGrenzen`).**

**Annahmen:** ‚soweit‘ in § 37 Abs 1 bezieht sich auf die einzelne Sache; die Funktion entscheidet über eine Sache. Ob ein geschütztes Eigentum nachgewiesen ist und ob Verschulden vorliegt, sind Wertungen.

## Nicht modelliert

* Die Höhe der Ersatzansprüche und der angemessenen Teilbeträge; das bürgerliche Recht über den Schaden am Anstaltsgut.
* Die §§ 367 und 395 ABGB selbst (andere Module).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 32a, 37 StVG (Aufwandsersatz, Verzicht bis 3 000 Euro, Zurückbehaltungsrecht, Verfall), OGH RS0088376 | `stvgAufwandsersatzGrenzen`, `stvgVerzichtGrenzen`, `stvgZurueckbehaltungUndEinbehalt`, `stvgVerfallAusnahmeBraucht`

namespace AustrianLawLean.StVG.AufwandsersatzVerfall

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.Geltung
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)

/-- Älteste gelesene Stände (Tabelle im Modulkopf). -/
def standP32a : Datum := ⟨2005, 1, 1⟩
def standP32aAerztlich : Datum := ⟨2009, 6, 18⟩
def standP37 : Datum := ⟨2009, 6, 18⟩

/-! ## § 32a: Aufwandsersatz -/

/-- Ursache besonderer Aufwendungen. -/
inductive Ursache32a where
  | flucht
  | vorsaetzlicheSelbstbeschaedigung
  /-- Inanspruchnahme ärztlicher Betreuung. -/
  | aerztlicheBetreuung (wiederholt grundlos : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- § 32a Abs 1: Besteht Ersatzpflicht für herbeigeführte besondere Aufwendungen? Flucht und vorsätzliche Selbstbeschädigung seit 1. Jänner 2005 (gelesen), die wiederholte grundlose ärztliche Betreuung seit 18. Juni 2009.
@key p32a/abs1 -/
def aufwandsersatzPflicht (tag : Datum) (u : Ursache32a) (besondereAufwendungen : Bool) : Option Folge :=
  if !seit standP32a tag then none
  else
    let grund : Option Bool := match u with
      | .flucht => some true
      | .vorsaetzlicheSelbstbeschaedigung => some true
      | .aerztlicheBetreuung w g => if seit standP32aAerztlich tag then some (w && g) else none
      | .sonstige => some false
    some (match grund with
      | none => .nichtGeregelt
      | some g => if g && besondereAufwendungen then .besteht else .ausgeschlossen)

/-- § 32a Abs 2 Satz 1: Sind Unterhalt des Ersatzpflichtigen, der ihm gegenüber Unterhaltsberechtigten oder sein Fortkommen gefährdet, ist auf die Geltendmachung ‚bis zu einem Betrag von 3 000 Euro ganz oder teilweise zu verzichten‘.
Seit 1. Jänner 2005. Gilt gleich für Ansprüche wegen besonderer Aufwendungen (Abs 1) und wegen Schäden am Anstaltsgut. Ein Anspruch über 3 000 Euro: offen (ob bis zu diesem Betrag oder nur Ansprüche bis dahin).
@key p32a/abs2/satz1
@nicht-modelliert p32a/abs2/satz2: Zuständigkeit des Anstaltsleiters ohne Voraussetzung -/
def verzichtPflicht (tag : Datum) (unterhaltSelbst unterhaltBerechtigte fortkommen : Wertung) (anspruchCent : Nat) : Option Folge :=
  if !seit standP32a tag then none
  else
    let gefaehrdet := Wertung.oder unterhaltSelbst (Wertung.oder unterhaltBerechtigte fortkommen)
    some (match gefaehrdet with
      | .nein => .ausgeschlossen
      | .offen => .offen
      | .ja => if anspruchCent ≤ 300000 then .besteht else .offen)

/-- Höchstbetrag, auf den verzichtet werden kann, wenn die Voraussetzung vorliegt: bis 3 000 Euro der ganze Anspruch (seit 1. Jänner 2005); darüber offen oder, vor 2005, nicht gelesen (`none`). -/
def verzichtHoechstCent (tag : Datum) (anspruchCent : Nat) : Option Nat :=
  if !seit standP32a tag then none
  else if anspruchCent ≤ 300000 then some anspruchCent else none

/-- § 32a Abs 3: Zurückbehaltungsrecht an den Verwahrnissen, schon vor der Entscheidung über den Anspruch; mit denselben Beschränkungen, die bei der Eintreibung gelten.
@key p32a/abs3/satz1
@key p32a/abs3/satz2 -/
def zurueckbehaltungsrecht (tag : Datum) (ersatzanspruch istVerwahrnis : Bool) (beiEintreibungGeschuetzt : Wertung) : Option Folge :=
  if !seit standP32a tag then none
  else some (Folge.wenn (Wertung.und (Wertung.ofBool (ersatzanspruch && istVerwahrnis)) (Wertung.nicht beiEintreibungGeschuetzt)))

/-- § 32a Abs 4 Satz 1: Aufwandsersatz für die wiederholte grundlose Inanspruchnahme ärztlicher Betreuung ist erforderlichenfalls in angemessenen Teilbeträgen vom Hausgeld einzubehalten; für andere Ersatzansprüche sagt Abs 4 nichts.
Die Verwendung anderer Gelder rechnet `StVG.BesitzUndBezug.darfAusgeben`.
@key p32a/abs4/satz1 -/
def einbehaltVomHausgeld (tag : Datum) (u : Ursache32a) (erforderlich : Wertung) : Option Folge :=
  if !seit standP32aAerztlich tag then none
  else some (match u with
    | .aerztlicheBetreuung true true => Folge.wenn erforderlich
    | _ => .nichtGeregelt)

/-! ## § 37: Verfall -/

/-- § 37 Abs 1 Satz 1: Sind Geld oder Gegenstände beim Strafgefangenen für verfallen zu erklären? Ja, wenn nicht ordnungsgemäß überlassen, außer Dritte weisen ein nach § 367 ABGB geschütztes Eigentum nach UND trifft sie kein Verschulden
an dem verbotenen Besitz. ‚soweit‘: je Sache.
@key p37/abs1/satz1
@nicht-modelliert p37/abs2: Zuständigkeit des Anstaltsleiters ohne Voraussetzung -/
def verfallBeimGefangenen (tag : Datum) (ordnungsgemaessUeberlassen : Bool) (dritteWeisenEigentumNach dritteOhneVerschulden : Wertung) : Option Folge :=
  if !seit standP37 tag then none
  else some <|
    if ordnungsgemaessUeberlassen then .ausgeschlossen
    else Folge.wenn (Wertung.nicht (Wertung.und dritteWeisenEigentumNach dritteOhneVerschulden))

/-- § 37 Abs 1 Satz 2: Ebenso bei verborgenem Geld oder verborgenen Gegenständen (§ 395 ABGB) und bei Sachen, die offensichtlich dem Gefangenen entgegen dem Gesetz zukommen sollen, im Bereich einer Anstalt; mit derselben Ausnahme für Dritte.
@key p37/abs1/satz2 -/
def verfallSonstImAnstaltsbereich (tag : Datum) (imAnstaltsbereich verborgen : Bool) (offensichtlichZumGefangenenBestimmt dritteWeisenEigentumNach dritteOhneVerschulden : Wertung) : Option Folge :=
  if !seit standP37 tag then none
  else some <|
    if !imAnstaltsbereich then .ausgeschlossen
    else Folge.wenn (Wertung.und (Wertung.oder (Wertung.ofBool verborgen) offensichtlichZumGefangenenBestimmt)
      (Wertung.nicht (Wertung.und dritteWeisenEigentumNach dritteOhneVerschulden)))

/-! ## Sätze -/

/-- § 32a Abs 1: Die drei Ursachen; die ärztliche Betreuung nur wiederholt und grundlos und erst seit 18. Juni 2009. -/
theorem stvgAufwandsersatzGrenzen :
    aufwandsersatzPflicht ⟨2026, 11, 1⟩ .flucht true = some .besteht ∧ aufwandsersatzPflicht ⟨2026, 11, 1⟩ .flucht false = some .ausgeschlossen
      ∧ aufwandsersatzPflicht ⟨2026, 11, 1⟩ .vorsaetzlicheSelbstbeschaedigung true = some .besteht
      ∧ aufwandsersatzPflicht ⟨2026, 11, 1⟩ (.aerztlicheBetreuung true true) true = some .besteht
      ∧ aufwandsersatzPflicht ⟨2026, 11, 1⟩ (.aerztlicheBetreuung false true) true = some .ausgeschlossen
      ∧ aufwandsersatzPflicht ⟨2026, 11, 1⟩ (.aerztlicheBetreuung true false) true = some .ausgeschlossen
      ∧ aufwandsersatzPflicht ⟨2009, 6, 17⟩ (.aerztlicheBetreuung true true) true = some .nichtGeregelt
      ∧ aufwandsersatzPflicht ⟨2009, 6, 18⟩ (.aerztlicheBetreuung true true) true = some .besteht
      ∧ aufwandsersatzPflicht ⟨2026, 11, 1⟩ .sonstige true = some .ausgeschlossen ∧ aufwandsersatzPflicht ⟨2004, 12, 31⟩ .flucht true = none
      ∧ aufwandsersatzPflicht ⟨2005, 1, 1⟩ .flucht true = some .besteht := by decide

/-- § 32a Abs 2: Grenzbetrag 3 000 Euro beidseitig. -/
theorem stvgVerzichtGrenzen :
    verzichtPflicht ⟨2026, 11, 1⟩ .ja .nein .nein 300000 = some .besteht
      ∧ verzichtPflicht ⟨2026, 11, 1⟩ .ja .nein .nein 300001 = some .offen
      ∧ verzichtPflicht ⟨2026, 11, 1⟩ .nein .ja .nein 100 = some .besteht
      ∧ verzichtPflicht ⟨2026, 11, 1⟩ .nein .nein .ja 100 = some .besteht
      ∧ verzichtPflicht ⟨2026, 11, 1⟩ .nein .nein .nein 100 = some .ausgeschlossen
      ∧ verzichtPflicht ⟨2026, 11, 1⟩ .offen .nein .nein 100 = some .offen
      ∧ verzichtPflicht ⟨2004, 12, 31⟩ .ja .ja .ja 100 = none
      ∧ verzichtHoechstCent ⟨2026, 11, 1⟩ 300000 = some 300000 ∧ verzichtHoechstCent ⟨2026, 11, 1⟩ 300001 = none
      ∧ verzichtHoechstCent ⟨2005, 1, 1⟩ 100 = some 100 ∧ verzichtHoechstCent ⟨2004, 12, 31⟩ 100 = none := by decide

/-- § 32a Abs 3 und 4: Zurückbehaltung nur ohne Schutz; Einbehalt nur beim ärztlichen Aufwandsersatz. -/
theorem stvgZurueckbehaltungUndEinbehalt :
    zurueckbehaltungsrecht ⟨2026, 11, 1⟩ true true .nein = some .besteht ∧ zurueckbehaltungsrecht ⟨2026, 11, 1⟩ true true .ja = some .ausgeschlossen
      ∧ zurueckbehaltungsrecht ⟨2026, 11, 1⟩ false true .nein = some .ausgeschlossen ∧ zurueckbehaltungsrecht ⟨2026, 11, 1⟩ true false .nein = some .ausgeschlossen
      ∧ einbehaltVomHausgeld ⟨2026, 11, 1⟩ (.aerztlicheBetreuung true true) .ja = some .besteht
      ∧ einbehaltVomHausgeld ⟨2026, 11, 1⟩ .flucht .ja = some .nichtGeregelt ∧ einbehaltVomHausgeld ⟨2009, 6, 17⟩ .flucht .ja = none := by decide

/-- § 37: Die Ausnahme braucht beides, Eigentum nach § 367 ABGB und fehlendes Verschulden. -/
theorem stvgVerfallAusnahmeBraucht :
    verfallBeimGefangenen ⟨2026, 11, 1⟩ false .ja .ja = some .ausgeschlossen ∧ verfallBeimGefangenen ⟨2026, 11, 1⟩ false .ja .nein = some .besteht
      ∧ verfallBeimGefangenen ⟨2026, 11, 1⟩ false .nein .ja = some .besteht ∧ verfallBeimGefangenen ⟨2026, 11, 1⟩ false .ja .offen = some .offen
      ∧ verfallBeimGefangenen ⟨2026, 11, 1⟩ true .nein .nein = some .ausgeschlossen ∧ verfallBeimGefangenen ⟨2009, 6, 17⟩ false .nein .nein = none
      ∧ verfallSonstImAnstaltsbereich ⟨2026, 11, 1⟩ true true .nein .nein .nein = some .besteht
      ∧ verfallSonstImAnstaltsbereich ⟨2026, 11, 1⟩ true false .nein .nein .nein = some .ausgeschlossen
      ∧ verfallSonstImAnstaltsbereich ⟨2026, 11, 1⟩ true false .ja .nein .nein = some .besteht
      ∧ verfallSonstImAnstaltsbereich ⟨2026, 11, 1⟩ false true .ja .nein .nein = some .ausgeschlossen
      ∧ verfallSonstImAnstaltsbereich ⟨2026, 11, 1⟩ true true .nein .ja .ja = some .ausgeschlossen := by decide

/-- Grenztage 1. Jänner 2005 und 18. Juni 2009; beim Verfall braucht die Ausnahme Eigentum und fehlendes Verschulden. -/
theorem stvgAufwandsersatzStichtage :
    verzichtPflicht ⟨2005, 1, 1⟩ .ja .nein .nein 100 = some .besteht ∧ verzichtPflicht ⟨2004, 12, 31⟩ .ja .nein .nein 100 = none
      ∧ zurueckbehaltungsrecht ⟨2005, 1, 1⟩ true true .nein = some .besteht ∧ zurueckbehaltungsrecht ⟨2004, 12, 31⟩ true true .nein = none
      ∧ aufwandsersatzPflicht ⟨2009, 6, 17⟩ (.aerztlicheBetreuung true true) true = some .nichtGeregelt
      ∧ aufwandsersatzPflicht ⟨2009, 6, 18⟩ (.aerztlicheBetreuung true true) true = some .besteht
      ∧ einbehaltVomHausgeld ⟨2009, 6, 18⟩ (.aerztlicheBetreuung true true) .ja = some .besteht
      ∧ einbehaltVomHausgeld ⟨2009, 6, 17⟩ (.aerztlicheBetreuung true true) .ja = none
      ∧ verfallBeimGefangenen ⟨2009, 6, 18⟩ false .nein .nein = some .besteht ∧ verfallBeimGefangenen ⟨2009, 6, 17⟩ false .nein .nein = none
      ∧ verfallSonstImAnstaltsbereich ⟨2009, 6, 18⟩ true true .nein .ja .nein = some .besteht
      ∧ verfallSonstImAnstaltsbereich ⟨2009, 6, 17⟩ true true .nein .ja .nein = none := by
  decide

end AustrianLawLean.StVG.AufwandsersatzVerfall
