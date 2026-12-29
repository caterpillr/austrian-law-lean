import AustrianLawLean.Grundlagen.Datum

/-!
# Steiermärkisches Kinderbildungs- und -betreuungsgesetz 2019: Vormerkung, Aufnahme, Beitrag, Gratisplatz (§§ 27a, 28, 33, 40)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20001503, abgerufen am 28. 12. 2026, CC BY 4.0. Dokumentnummern: § 27a LST40036579,
§ 28 LST40025105, § 31 LST40036580, § 33 LST40036581, § 36 LST40036585, § 40 LST40025117.

§ 27a Abs 1: „Der erstmaligen Aufnahme eines Kindes bei einer bestimmten institutionellen Kinderbildungs- und
-betreuungseinrichtung sowie jeder neuerlichen Aufnahme nach einer Unterbrechung der Betreuung von mehr als drei Monaten hat die
Vormerkung unter Verwendung des Kinderportals gemäß § 35c voranzugehen; ausgenommen sind die Fälle einer wochenweisen
Einschreibung in Kinderbildungs- und -betreuungseinrichtungen gemäß § 31 Abs. 2.“ Abs 3: nur für Arten von Einrichtungen, „für
die diese Funktionen im Kinderportal technisch im Echtbetrieb angeboten werden.“

§ 28 Abs 2: Die Einrichtungen sind „im Rahmen der gesetzlichen Voraussetzungen allgemein zugänglich.“ „Die Erhalterin/der Erhalter der Kinderbildungs- und -betreuungseinrichtung ist zur Aufnahme eines Kindes
verpflichtet, soweit die Aufnahme im Hinblick auf die festgesetzte Höchstzahl der Kinder in den einzelnen Gruppen möglich ist.“
Können nicht alle aufgenommen werden, „können in erster Linie jene Kinder berücksichtigt werden, die im Gebiet, für das die
Kinderbildungs- und -betreuungseinrichtung betrieben wird, ihren Hauptwohnsitz haben. Von jenen Kindern, die demnach für die
Aufnahme in Betracht kommen, müssen die altersmäßig dem Schuleintritt am nächsten stehenden, nicht schulpflichtigen Kinder
vorrangig einen Betreuungsplatz erhalten.“

§ 33: Der Beitrag ist einzuheben: „in der Regel in zwölf Teilbeträgen“; in Einrichtungen, die während der Hauptferien
„gänzlich stilllegen, in zehn Teilbeträgen“; bei zeitweiser Stilllegung „in zehn Teilbeträgen und zusätzlich für die jeweils
während der gesetzlichen Hauptferien“ eingeschriebene Wochenanzahl; bei reinem Ferienbetrieb „für die jeweils eingeschriebene
Wochenanzahl“; in Heilpädagogischen Kindergärten und Horten „nach den besonderen Bestimmungen“.

§ 36 Abs 3: Die Eltern müssen „bis spätestens 15. März vor Beginn der Besuchspflicht“ die Einrichtung bekanntgeben oder einen
Antrag auf Zuweisung stellen.

§ 40 Abs 1: Die Gemeinden haben dafür zu sorgen, dass für jedes Kind mit Hauptwohnsitz in der Gemeinde, für dessen Eltern die
Verpflichtung nach § 36 besteht, „ein zumindest halbtägig kostenloser Kinderbetreuungsplatz in einer institutionellen
Kinderbildungs- und -betreuungseinrichtung“ zur Verfügung steht. Abs 3: Melden die Eltern nicht fristgerecht, keine Meldung des
Erhalters und kein Ausnahmegrund, fordert die Gemeinde „schriftlich unter Setzung einer Frist“ auf; bleibt das erfolglos, „ist
dem betreffenden Kind ein zumindest halbtägig kostenloser Kinderbetreuungsplatz in einer institutionellen Kinderbildungs- und
-betreuungseinrichtung für den Fall zuzuweisen, dass die Eltern (Erziehungsberechtigten) noch keinen Betreuungsplatz für ihr
Kind gefunden haben.“

## Geltungsbeginn

§§ 27a und 33 gelten in der modellierten Fassung seit dem 14. September 2026 (§ 69a Abs 11), §§ 28 und 40 seit dem
14. September 2020 (§ 69 Abs 1). Für frühere Stichtage antworten die Funktionen mit Stichtag `none`; `reihung` hat keinen Stichtag. Die früheren
Fassungen sind nicht verglichen.

## Lesarten

* **„Mehr als drei Monate“.** Ob der Tag, an dem die neue Betreuung genau drei Monate nach der letzten beginnt, schon „mehr“ ist,
  hängt an der Zählung der Monate. Zwischen ‚letzter Betreuungstag plus drei Monate‘ und ‚erster Tag ohne Betreuung plus drei
  Monate‘ antwortet das Modell `offen`.
* **Vorrang vor Schulpflichtigen.** Siehe `reihung`.
* **„Können in erster Linie“.** Der Hauptwohnsitz im Gebiet gibt keinen Anspruch auf Vorrang; die Reihung zwischen einem Kind aus
  dem Gebiet und einem anderen ist daher `nichtGeregelt`. Der Vorrang der dem Schuleintritt nächsten, nicht schulpflichtigen
  Kinder gilt unter jenen mit Hauptwohnsitz im Gebiet. Dass er nur unter diesen gilt, ist eine Lesart von „demnach“.

## Rechtsprechung

Abgefragt am 28. 12. 2026: Norm ‚StKBBG‘ (LVwG Steiermark: nur 41.25-5860/2022 zu § 37; VwGH 0) und Entscheidungstexte (0). Keine
Entscheidung zu §§ 27a, 28, 33, 40.

## Befunde

* Der Erhalter muss aufnehmen, soweit Platz ist und die gesetzlichen Voraussetzungen erfüllt sind; ein Vorrang nach Wohnort ist nur ein „Kann“.
* Die Gemeinde muss für das verpflichtende Jahr einen zumindest halbtägig kostenlosen Platz bereitstellen.

## Nicht modelliert

* § 28 Abs 2 letzter Satz (Bedachtnahme auf Familie, Geschwister, Wohnung, Masernimpfstatus): Ermessen ohne Rang.
* § 28 Abs 2 Satz 3: die bevorzugte Berücksichtigung der Kinder eigener Arbeitskräfte.
* § 28 Abs 3 (Geburtsurkunde, Impfpass, ärztliche Bescheinigung) und Abs 4 (Entscheidung nach Anhörung der Leitung).
* § 31 Abs 1, 3 und 4 (Pflichten der Eltern beim Bringen, Holen, Zahlen und bei Krankheit).
* § 40 Abs 2 (Verzeichnis, Information bis November) und Abs 4 (Meldung an die Bezirksverwaltungsbehörde); die Strafe nach
  § 61 steht in `StmkKBBG.Betrieb`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27a, 28, 33 und 40 StKBBG 2019 (Steiermark): Vormerkung über das Kinderportal, Aufnahmepflicht und Vorrang, Teilbeträge 12 oder 10 mit Ferienwochen, kostenloser Halbtagsplatz | `stmk_vormerkung_grenzen`, `stmk_vorrang`, `stmk_teilbetraege`

namespace AustrianLawLean.StmkKBBG.Aufnahme

open AustrianLawLean.Grundlagen

/-- Ergebnis der Frage, ob vor der Aufnahme eine Vormerkung im Kinderportal nötig ist. -/
inductive Vormerkung where
  | noetig
  | nichtNoetig
  | offen
  deriving DecidableEq, Repr

/-- § 27a Abs 1 und 3: `erstmals` ist die erste Aufnahme in diese Einrichtung, sonst ist `letzterTag` der letzte Betreuungstag
vor der Unterbrechung und `beginn` der neue Beginn. `echtbetrieb` ist die Kundmachung nach Abs 3; `wochenweise` die
Einschreibung nach § 31 Abs 2. `none` vor dem 14. September 2026.
@key 20001503/p27a/abs1
@key 20001503/p27a/abs3 -/
def vormerkung (stichtag : Datum) (institutionell echtbetrieb wochenweise erstmals : Bool) (letzterTag beginn : Datum) :
    Option Vormerkung :=
  if Datum.lt stichtag ⟨2026, 9, 14⟩ then none
  else if !institutionell || !echtbetrieb || wochenweise then some .nichtNoetig
  else if erstmals then some .noetig
  else if Datum.lt (Datum.plusMonate (Datum.folgetag letzterTag) 3) beginn then some .noetig
  else if Datum.le beginn (Datum.plusMonate letzterTag 3) then some .nichtNoetig
  else some .offen

/-- § 28 Abs 2 Satz 1 und 2: Besteht die Aufnahmepflicht? Nur soweit die Höchstzahl der Gruppe es zulässt (`platzFrei`) und
die gesetzlichen Voraussetzungen erfüllt sind (`voraussetzungenErfuellt`, etwa die Vormerkung nach § 27a und die Unterlagen nach
§ 28 Abs 3; vom Aufrufer beurteilt). `none` vor dem 14. September 2020.
@key 20001503/p28/abs2 -/
def aufnahmePflicht (stichtag : Datum) (platzFrei voraussetzungenErfuellt : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2020, 9, 14⟩ then none else some (platzFrei && voraussetzungenErfuellt)

/-- Ein angemeldetes Kind für die Reihung nach § 28 Abs 2. -/
structure Anmeldung where
  /-- Hauptwohnsitz im Gebiet, für das die Einrichtung betrieben wird. -/
  hauptwohnsitzImGebiet : Bool
  /-- Schon schulpflichtig. -/
  schulpflichtig : Bool
  /-- Geburtstag; wer früher geboren ist, steht dem Schuleintritt näher. -/
  geburt : Datum
  deriving DecidableEq, Repr

/-- Ergebnis der Reihung zweier Kinder. -/
inductive Rang where
  /-- Das erste Kind muss vorgehen. -/
  | ersteVor
  /-- Das zweite Kind muss vorgehen. -/
  | zweiteVor
  /-- Der Text ordnet keine Reihung an. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 28 Abs 2: Reihung, wenn nicht alle aufgenommen werden können. Unter Kindern mit Hauptwohnsitz im Gebiet geht das nicht
schulpflichtige Kind, das dem Schuleintritt näher steht (früher geboren ist), vor, auch gegenüber einem schulpflichtigen Kind
(Lesart von „vorrangig“; die Gegenlesart reiht nur die nicht schulpflichtigen untereinander). Sonst ist nichts angeordnet.
Angenommen ist, dass die Einrichtung nicht vorwiegend für die Kinder eigener Arbeitskräfte errichtet ist.
@key 20001503/p28/abs2 -/
def reihung (a b : Anmeldung) : Rang :=
  if !(a.hauptwohnsitzImGebiet && b.hauptwohnsitzImGebiet) then .nichtGeregelt
  else if !a.schulpflichtig && b.schulpflichtig then .ersteVor
  else if a.schulpflichtig && !b.schulpflichtig then .zweiteVor
  else if a.schulpflichtig then .nichtGeregelt
  else if Datum.lt a.geburt b.geburt then .ersteVor
  else if Datum.lt b.geburt a.geburt then .zweiteVor
  else .nichtGeregelt

/-- Wie die Einrichtung in den Hauptferien betrieben wird (§ 33). -/
inductive Ferienbetrieb where
  /-- Keine Stilllegung: die Regel der Z 1. -/
  | ganzjaehrig
  /-- In den Hauptferien gänzlich stillgelegt (Z 2). -/
  | stillgelegt
  /-- Nur zeitweise stillgelegt, mit den in den Ferien eingeschriebenen Wochen (Z 3). -/
  | zeitweise (wochen : Nat)
  /-- Nur während der Hauptferien betrieben, mit den eingeschriebenen Wochen (Z 4). -/
  | nurFerien (wochen : Nat)
  /-- Heilpädagogischer Kindergarten oder Hort (Z 5). -/
  | heilpaedagogisch
  deriving DecidableEq, Repr

/-- § 33: Teilbeträge und zusätzliche Wochenbeiträge. `none` vor dem 14. September 2026 und für die Z 5, die auf besondere
Bestimmungen verweist. Ohne Beitrag (der Erhalter „kann“ ihn einheben) sind es null Teilbeträge und null Wochen. Z 1 gilt
„in der Regel“.
@key 20001503/p33 -/
def teilbetraege (stichtag : Datum) (eingehoben : Bool) (b : Ferienbetrieb) : Option (Nat × Nat) :=
  if Datum.lt stichtag ⟨2026, 9, 14⟩ then none
  else if !eingehoben then some (0, 0)
  else match b with
    | .ganzjaehrig => some (12, 0)
    | .stillgelegt => some (10, 0)
    | .zeitweise w => some (10, w)
    | .nurFerien w => some (0, w)
    | .heilpaedagogisch => none

/-- § 40 Abs 1: Muss die Gemeinde für das Kind einen zumindest halbtägig kostenlosen Platz bereithalten? `none` vor dem
14. September 2020.
@key 20001503/p40/abs1 -/
def gratisplatzGeschuldet (stichtag : Datum) (hauptwohnsitzInGemeinde besuchspflicht : Bool) : Option Bool :=
  if Datum.lt stichtag ⟨2020, 9, 14⟩ then none else some (hauptwohnsitzInGemeinde && besuchspflicht)

/-- Die Schritte der Gemeinde nach § 40 Abs 3. -/
inductive Schritt where
  | keiner
  /-- Schriftliche Aufforderung unter Setzung einer Frist. -/
  | aufforderung
  /-- Zuweisung eines zumindest halbtägig kostenlosen Platzes. -/
  | zuweisung
  deriving DecidableEq, Repr

/-- Die Lage nach § 40 Abs 3. -/
structure Meldelage where
  /-- Es besteht die Besuchspflicht nach § 36 (keine Ausnahme vom Alter oder Hauptwohnsitz). -/
  besuchspflicht : Bool
  /-- Die Frist des § 36 Abs 3 (15. März vor Beginn der Besuchspflicht) ist abgelaufen. -/
  meldefristAbgelaufen : Bool
  /-- Die Eltern haben nach § 36 Abs 3 fristgerecht gemeldet. -/
  elternGemeldet : Bool
  /-- Der Erhalter hat nach § 39 gemeldet. -/
  erhalterGemeldet : Bool
  /-- Ein Ausnahmegrund nach § 37 liegt vor. -/
  ausnahmegrund : Bool
  /-- Die Frist der Aufforderung ist erfolglos verstrichen. -/
  nachfristErfolglos : Bool
  /-- Die Eltern haben schon einen Platz gefunden. -/
  platzGefunden : Bool
  /-- Antrag nach § 36 Abs 3. -/
  antragGestellt : Bool
  deriving DecidableEq, Repr

/-- § 40 Abs 3: der nächste Schritt. Ohne Besuchspflicht und vor Ablauf der Meldefrist ist nach Abs 3 nichts zu tun. Ein Antrag
nach § 36 Abs 3 führt jedenfalls zur Zuweisung. `none` vor dem 14. September
2020.
@key 20001503/p40/abs3 -/
def schritt (stichtag : Datum) (m : Meldelage) : Option Schritt :=
  if Datum.lt stichtag ⟨2020, 9, 14⟩ then none
  else if !m.besuchspflicht then some .keiner
  else if m.antragGestellt then some .zuweisung
  else if !m.meldefristAbgelaufen then some .keiner
  else if m.elternGemeldet || m.erhalterGemeldet || m.ausnahmegrund then some .keiner
  else if !m.nachfristErfolglos then some .aufforderung
  else if m.platzGefunden then some .keiner
  else some .zuweisung

/-! ## Beispiele -/

/-- Ein Stichtag nach Inkrafttreten.
@nicht-modelliert 20001503/p27a/abs2: Verbot, Vormerkungen anders als über das Kinderportal anzunehmen: Pflicht des Erhalters ohne eigene Rechenregel.
@nicht-modelliert 20001503/p27a/abs4: Freiwillige Vormerkung bei nicht institutionellen Einrichtungen nach technischer Möglichkeit.
@nicht-modelliert 20001503/p28/abs1: Freiwilligkeit des Besuchs; die Besuchspflicht steht in `StmkKBBG.Besuchspflicht`.
@nicht-modelliert 20001503/p28/abs3: Vorzulegende Unterlagen; die Aufnahme kann von einer ärztlichen Bescheinigung abhängig gemacht werden.
@nicht-modelliert 20001503/p28/abs4: Zuständigkeit der Entscheidung nach Anhörung der Leitung.
@nicht-modelliert 20001503/p40/abs2: Verzeichnis der Gemeinde und Information der Eltern bis November.
@nicht-modelliert 20001503/p40/abs4: Meldung der Daten an die Bezirksverwaltungsbehörde. -/
def beispielStichtag : Datum := ⟨2027, 3, 1⟩

/-- Nichts gemeldet. -/
def musterMeldelage : Meldelage :=
  { besuchspflicht := true, meldefristAbgelaufen := true, elternGemeldet := false, erhalterGemeldet := false, ausnahmegrund := false, nachfristErfolglos := false,
    platzGefunden := false, antragGestellt := false }

/-! ## Sätze -/

/-- Vormerkung: erstmals immer; nach einer Unterbrechung ab dem 1. 3. erst wenn der neue Beginn nach dem 2. 6. liegt, bis zum
1. 6. nicht, dazwischen offen; bei wochenweiser Einschreibung oder ohne Echtbetrieb nicht. -/
theorem stmk_vormerkung_grenzen :
    vormerkung beispielStichtag true true false true ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some .noetig ∧
    vormerkung beispielStichtag true true false false ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = some .nichtNoetig ∧
    vormerkung beispielStichtag true true false false ⟨2027, 3, 1⟩ ⟨2027, 6, 2⟩ = some .offen ∧
    vormerkung beispielStichtag true true false false ⟨2027, 3, 1⟩ ⟨2027, 6, 3⟩ = some .noetig ∧
    vormerkung beispielStichtag true true true true ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some .nichtNoetig ∧
    vormerkung beispielStichtag true false false true ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some .nichtNoetig ∧
    vormerkung beispielStichtag false true false true ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some .nichtNoetig ∧
    vormerkung ⟨2026, 9, 13⟩ true true false true ⟨2026, 3, 1⟩ ⟨2026, 9, 14⟩ = none := by
  decide

/-- Vorrang unter Kindern aus dem Gebiet: das früher geborene, noch nicht schulpflichtige Kind, auch vor einem
schulpflichtigen; gegenüber auswärtigen Kindern und unter schulpflichtigen ist nichts angeordnet. -/
theorem stmk_vorrang :
    reihung ⟨true, false, ⟨2022, 3, 1⟩⟩ ⟨true, false, ⟨2023, 3, 1⟩⟩ = .ersteVor ∧
    reihung ⟨true, false, ⟨2023, 3, 1⟩⟩ ⟨true, false, ⟨2022, 3, 1⟩⟩ = .zweiteVor ∧
    reihung ⟨true, false, ⟨2022, 3, 2⟩⟩ ⟨true, false, ⟨2022, 3, 1⟩⟩ = .zweiteVor ∧
    reihung ⟨true, false, ⟨2022, 3, 1⟩⟩ ⟨true, false, ⟨2022, 3, 1⟩⟩ = .nichtGeregelt ∧
    reihung ⟨false, false, ⟨2022, 3, 1⟩⟩ ⟨true, false, ⟨2023, 3, 1⟩⟩ = .nichtGeregelt ∧
    reihung ⟨true, false, ⟨2022, 3, 1⟩⟩ ⟨false, false, ⟨2023, 3, 1⟩⟩ = .nichtGeregelt ∧
    reihung ⟨false, false, ⟨2022, 3, 1⟩⟩ ⟨false, false, ⟨2023, 3, 1⟩⟩ = .nichtGeregelt ∧
    reihung ⟨true, false, ⟨2023, 3, 1⟩⟩ ⟨true, true, ⟨2019, 3, 1⟩⟩ = .ersteVor ∧
    reihung ⟨true, true, ⟨2019, 3, 1⟩⟩ ⟨true, false, ⟨2023, 3, 1⟩⟩ = .zweiteVor ∧
    reihung ⟨true, true, ⟨2019, 3, 1⟩⟩ ⟨true, true, ⟨2018, 3, 1⟩⟩ = .nichtGeregelt ∧
    aufnahmePflicht beispielStichtag true true = some true ∧
    aufnahmePflicht beispielStichtag false true = some false ∧
    aufnahmePflicht beispielStichtag true false = some false ∧
    aufnahmePflicht ⟨2020, 9, 13⟩ true true = none := by
  decide

/-- Teilbeträge: zwölf, zehn, zehn und die Ferienwochen, nur die Wochen; ohne Einhebung nichts, heilpädagogisch nicht
gerechnet. -/
theorem stmk_teilbetraege :
    teilbetraege beispielStichtag true .ganzjaehrig = some (12, 0) ∧
    teilbetraege beispielStichtag true .stillgelegt = some (10, 0) ∧
    teilbetraege beispielStichtag true (.zeitweise 3) = some (10, 3) ∧
    teilbetraege beispielStichtag true (.nurFerien 5) = some (0, 5) ∧
    teilbetraege beispielStichtag false .ganzjaehrig = some (0, 0) ∧
    teilbetraege beispielStichtag true .heilpaedagogisch = none ∧
    teilbetraege ⟨2026, 9, 13⟩ true .ganzjaehrig = none ∧
    teilbetraege ⟨2026, 9, 14⟩ true .ganzjaehrig = some (12, 0) := by
  decide

/-- Der Gratisplatz setzt Hauptwohnsitz und Besuchspflicht voraus; die Gemeinde fordert zuerst auf und weist dann zu, außer die
Eltern haben schon einen Platz. -/
theorem stmk_gratisplatz :
    gratisplatzGeschuldet beispielStichtag true true = some true ∧
    gratisplatzGeschuldet beispielStichtag true false = some false ∧
    gratisplatzGeschuldet beispielStichtag false true = some false ∧
    schritt beispielStichtag musterMeldelage = some .aufforderung ∧
    schritt beispielStichtag { musterMeldelage with besuchspflicht := false, antragGestellt := true } = some .keiner ∧
    schritt beispielStichtag { musterMeldelage with meldefristAbgelaufen := false } = some .keiner ∧
    schritt beispielStichtag { musterMeldelage with nachfristErfolglos := true } = some .zuweisung ∧
    schritt beispielStichtag { musterMeldelage with nachfristErfolglos := true, platzGefunden := true } = some .keiner ∧
    schritt beispielStichtag { musterMeldelage with elternGemeldet := true } = some .keiner ∧
    schritt beispielStichtag { musterMeldelage with erhalterGemeldet := true } = some .keiner ∧
    schritt beispielStichtag { musterMeldelage with ausnahmegrund := true } = some .keiner ∧
    schritt beispielStichtag { musterMeldelage with antragGestellt := true, elternGemeldet := true } = some .zuweisung := by
  decide

end AustrianLawLean.StmkKBBG.Aufnahme
