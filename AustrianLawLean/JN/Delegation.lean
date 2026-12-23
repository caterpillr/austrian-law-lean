import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.JN.Instanzenzug

/-!
# Delegation (§§ 30, 31 und 31a JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 30 (`NOR12020806`), § 31 (`NOR40013437`), § 31a (`NOR12020808`).

§ 30 gilt seit 1898, § 31 in dieser Fassung seit 1. Juli 2001, § 31a seit 1. Mai 1983. Zu früheren Fassungen rechnet das Modul nicht.

Zitate:
* **§ 30 JN:**
  * § 30 Satz 1: „Ist ein Gericht aus einem der im §.“
  * § 30 Satz 2: „19 vorgesehenen Gründe an der Ausübung der Gerichtsbarkeit gehindert, so hat dasselbe diese Behinderung dem im Instanzenzuge übergeordneten Gerichte anzuzeigen.“
  * § 30 Satz 3: „Dieses hat sodann ein anderes Gericht gleicher Gattung zur Verhandlung und Entscheidung der Rechtssache zu bestimmen.“
* **§ 31 JN:**
  * § 31 Abs 1: „Auch kann aus Gründen der Zweckmäßigkeit auf Antrag einer Partei von dem Oberlandesgerichte, in dessen Sprengel das zuständige Gericht gelegen ist, an Stelle desselben ein anderes im Sprengel dieses Oberlandesgerichtes gelegenes Gericht gleicher Gattung zur Verhandlung und Entscheidung bestimmt werden.“
  * § 31 Abs 2: „Delegirungen aus einem Oberlandesgerichtssprengel in einen anderen sind dem Obersten Gerichtshofe vorbehalten.“
  * § 31 Abs 3 Satz 1: „Ein Antrag auf Delegirung hat keine das Verfahren aufschiebende Wirkung.“
  * § 31 Abs 3 Satz 2: „Die Entscheidung über denselben erfolgt ohne vorgängige mündliche Verhandlung.“
  * § 31 Abs 3 Satz 3: „Vor der Entscheidung sind jedoch dem Gerichte, welches zur Verhandlung oder Entscheidung an sich zuständig wäre, sowie den Parteien unter Bestimmung einer Frist die zur Aufklärung nöthigen Äußerungen abzufordern.“
* **§ 31a JN:**
  * § 31a Abs 1 Satz 1: „In Streitsachen hat das Gericht erster Instanz die Sache einem anderen Gericht gleicher Art zu übertragen, wenn die Parteien dies spätestens zu Beginn der mündlichen Streitverhandlung übereinstimmend beantragen.“
  * § 31a Abs 1 Satz 2: „Dies gilt auch, wenn die Delegierung einer nicht ausschließlich einem Gerichtshof erster Instanz zugewiesenen Sache an ein Bezirksgericht beantragt wird.“
  * § 31a Abs 2 Satz 1: „Eine Streitsache kann auch ohne Antrag und nach Beginn der mündlichen Streitverhandlung einem anderen Gericht gleicher Art übertragen werden, wenn ihr Gegenstand der Anspruch auf Ersatz von Schäden aus der Tötung oder Verletzung einer oder mehrerer Personen, aus einer Freiheitsberaubung oder aus der Beschädigung einer körperlichen Sache ist, bei dem anderen Gericht ein Verfahren über einen gleichartigen Anspruch aus dem selben schädigenden Ereignis abhängig ist und wenn diese Delegierung, besonders wegen der Gleichartigkeit der zu lösenden Tat- und Rechtsfragen, geeignet ist, den Verfahrensaufwand zu verringern.“
  * § 31a Abs 2 Satz 2: „Die Sache darf nur demjenigen Gericht übertragen werden, bei dem als erstem eine Klage eingebracht worden ist.“
  * § 31a Abs 2 Satz 3: „Die übertragene ist mit der bereits anhängigen Sache zu verbinden (§ 187 ZPO), auch wenn weder die Kläger noch die Beklagten der beiden Verfahren ident sind.“
  * § 31a Abs 3 Satz 1: „Entscheidungen nach Abs. 2, die bei einer Verhandlung vor dem Senat getroffen werden, obliegen diesem, sonstige Entscheidungen nach Abs. 1 oder 2 dem Vorsitzenden des Senates.“
  * § 31a Abs 3 Satz 2: „Für den weiteren Gang des Verfahrens gilt der § 261 Abs. 6 sechster bis achter Satz ZPO sinngemäß.“
  * § 31a Abs 3 Satz 3: „Im übrigen ist der § 31 Abs. 3 anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen ‚JN §30‘ (24 Treffer, alle gelesen), ‚JN §31‘ (126 Treffer, erste 30 gelesen), ‚JN §31a‘ (14 Treffer, alle gelesen), Justiz mit
Text, 23. Dezember 2026. VwGH und VfGH: nicht abgefragt.
* § 30, OGH **RS0046126**: »Handelt es sich um eine Einzelrichtersache bei einem GH ist § 30 JN erst anwendbar, wenn bei allen Richtern des GH die Voraussetzungen des § 19 JN vorliegen.«
* § 30, OGH **RS0046091**: »Solange nach der Vertretungsregelung gemäß § 77 Abs 2 RDG noch ein zur Vertretung berufener Richter zur Verfügung steht, ist für die Anwendung der Delegierungsvorschrift des § 30 JN kein Raum.«
* § 30, OGH **RS0046428**: »Gegen die Bewilligung einer Delegierung nach § 30 JN ist ein Rekurs zulässig.«; **RS0046094**: der Oberste Gerichtshof entscheidet über den Rekurs gegen den Ausspruch eines Landesgerichts.
* § 31, OGH **RS0046589**: »Die Delegierung eines anderen Gerichtes soll die Ausnahme bilden. Kann die Frage der Zweckmäßigkeit nicht eindeutig zugunsten beider Parteien beantwortet werden und widerspricht eine der Parteien der Delegierung, so ist dieser der Vorzug zu geben.«
* § 31, OGH **RS0046074**: »Ablehnungsgründe rechtfertigen keinen Delegierungsantrag.«
* § 31, OGH **RS0046168**: »Unzulässigkeit einer Delegierung, solange die Rechtssache nicht anhängig gemacht worden ist.«
* § 31, OGH **RS0109369**: »Ist die Zuständigkeit des ursprünglich angerufenen Gerichts nicht gegeben, fehlt eine wesentliche Voraussetzung für eine Delegierung nach § 31 JN.«
* § 31, OGH **RS0112499**: der Äußerung des Erstgerichts bedarf es nicht, wenn die Entscheidung keiner weiteren Aufklärung bedarf.
* § 31a, OGH **RS0107486**: »Die vereinfachte Delegierung (Delegation) nach § 31a Abs 1 JN geht der Delegierung aus Zweckmäßigkeitserwägungen nach § 31 JN vor.«
* § 31a, OGH **RS0046137**: »die Übertragung von einem Bezirksgericht an einem Gerichtshof erster Instanz ist immer unzulässig.«
* § 31a, OGH **RS0130741**: »Die Delegierung nach § 31a JN ist wegen des Prorogationsverbots des § 253 Abs 2 IO im Insolvenzverfahren nicht zulässig.«
* § 31a, OGH **RS0046150**: »Keine analoge Anwendung des § 31 a Abs 2 JN auf Schadenersatzansprüche aus der Beeinträchtigung von Rechten.«

## Spannungen

### § 31a Abs 3 verweist auf Sätze des § 261 Abs 6 ZPO, die es so nicht mehr gibt

Art: Verweis
**Wortlaut:** § 31a Abs 3 Satz 2 erklärt den sechsten bis achten Satz des § 261 Abs 6 ZPO für sinngemäß anwendbar. Der Absatz hat
heute sieben Sätze. In der Fassung von 1990 und 1998 hatte er neun; der vierte und der siebte sind seither weggefallen (ZVN 2002, BGBl. I Nr. 76/2002, Klagen ab 2003). Der sechste bis
achte Satz hießen damals: Streitanhängigkeit bleibt, keine neuerliche erste Tagsatzung, neue Verhandlung mit dem Protokoll.

**Rechtsprechung:** Die gelesenen Rechtssätze zu § 31a äußern sich dazu nicht.

**Modell:** Nur die neue Verhandlung (heute Satz 6) gehört nach beiden Zählungen dazu. Die Streitanhängigkeit (heute Satz 5) und die
Einrede (heute Satz 7) sind offen.

**Wortlautfrage.** Ob § 31 Abs 3 die Äußerung der Gerichte immer verlangt: Der Text verlangt die zur Aufklärung nötigen Äußerungen.

## Annahmen

‚Gattung‘ und ‚Art‘ eines Gerichts werden gleich behandelt. Ein Bezirksgericht und ein Bezirksgericht für Handelssachen sowie ein
Landesgericht und ein Handelsgericht sind als offen geführt. Ein Oberlandesgericht ist dem Obersten Gerichtshof untergeordnet. Die
Materialien sind nicht gelesen.

## Nicht modelliert

Die Auswahl des Ersatzgerichts, die Frist für die Äußerungen und § 92a JN.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 30, 31, 31a JN, OGH RS0046589, RS0046137, RS0130741 | `jn31a_bezirksgericht_an_gerichtshof_nie`, `jn31_widerspruch_ohne_eindeutigkeit`, `jn31a_verweis_auf_261_zweifelhaft`

namespace AustrianLawLean.JN.Delegation

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.JN.Instanzenzug (Gericht rechtsmittelgericht ersteInstanz)

/-! ## Notwendige Delegation (§ 30) -/

/-- § 30 Satz 1 und 2: Anzuzeigen ist, wenn ein Grund des § 19 das Gericht hindert und auch kein Vertreter mehr zur Verfügung steht
    (RS0046091).
    @key p30/t1/satz1
    @key p30/t1/satz2 -/
def anzeigePflicht (gehindertNach19 vertreterVerfuegbar : Wertung) : Wertung :=
  Wertung.und gehindertNach19 vertreterVerfuegbar.nicht

/-- Das im Instanzenzug übergeordnete Gericht, dem die Behinderung anzuzeigen ist. Der Oberste Gerichtshof hat keines. -/
def uebergeordnetes (am : Datum) (g : Gericht) (imSprengelHandelsgericht : Bool) : Option Gericht :=
  match g with
  | .oberlandesgericht => some .obersterGerichtshof
  | .obersterGerichtshof => none
  | _ => rechtsmittelgericht am g .zweite imSprengelHandelsgericht .beschluss false

/-- Ist `neu` von gleicher Gattung wie `ursprung`? Die zwei Paare, bei denen der Text nichts sagt, sind offen. -/
def gleicheGattung (ursprung neu : Gericht) : Wertung :=
  if ursprung = neu then .ja
  else match ursprung, neu with
    | .bezirksgericht, .bezirksgerichtHandelssachen => .offen
    | .bezirksgerichtHandelssachen, .bezirksgericht => .offen
    | .landesgericht, .handelsgericht => .offen
    | .handelsgericht, .landesgericht => .offen
    | _, _ => .nein

/-- § 30 Satz 3: Als Ersatzgericht kommt ein anderes Gericht gleicher Gattung in Betracht.
    @key p30/t1/satz3 -/
def ersatzgericht30 (ursprung neu : Gericht) (andererSitz : Bool) : Wertung :=
  Wertung.und (Wertung.ofBool andererSitz) (gleicheGattung ursprung neu)

/-! ## Delegation aus Zweckmäßigkeit (§ 31) -/

/-- Wer über die Delegation entscheidet. -/
inductive Entscheider31 where
  | oberlandesgericht
  | obersterGerichtshof
  deriving DecidableEq, Repr

/-- § 31 Abs 1 und 2: Innerhalb eines Oberlandesgerichtssprengels entscheidet das Oberlandesgericht, sonst der Oberste Gerichtshof.
    @key p31/abs2 -/
def delegationsgericht (zielImSelbenSprengel : Bool) : Entscheider31 :=
  if zielImSelbenSprengel then .oberlandesgericht else .obersterGerichtshof

/-- Ergebnis eines Delegierungsantrags. -/
inductive Delegation31 where
  /-- Die Delegation ist zulässig; das Gericht darf sie aussprechen (§ 31: ‚kann‘). -/
  | zulaessig (wer : Entscheider31)
  | unzulaessig
  | offen
  deriving DecidableEq, Repr

/-- Ein Antrag nach § 31. -/
structure Antrag31 where
  antragEinerPartei : Bool
  anhaengig : Bool
  zustaendigesGerichtAngerufen : Wertung
  zweckmaessig : Wertung
  nurAblehnungsgruende : Bool
  widerspruch : Bool
  zweckmaessigEindeutig : Wertung
  ursprung : Gericht
  neu : Gericht
  /-- Ist `neu` ein anderes Gericht als das bisher zuständige? -/
  andererSitz : Bool
  zielImSelbenSprengel : Bool

/-- § 31 Abs 1 und 2 mit RS0046074, RS0046168, RS0109369 und RS0046589: zulässig, unzulässig oder offen.
    @key p31/abs1
    @key p31/abs2 -/
def delegation31 (a : Antrag31) : Delegation31 :=
  if !a.antragEinerPartei || !a.anhaengig || a.nurAblehnungsgruende then .unzulaessig
  else
    let widerspruchsfall : Wertung := if a.widerspruch then a.zweckmaessigEindeutig else .ja
    match Wertung.und (Wertung.und a.zustaendigesGerichtAngerufen a.zweckmaessig)
        (Wertung.und widerspruchsfall (ersatzgericht30 a.ursprung a.neu a.andererSitz)) with
    | .ja => .zulaessig (delegationsgericht a.zielImSelbenSprengel)
    | .nein => .unzulaessig
    | .offen => .offen

/-- § 31 Abs 3 Satz 1: Der Antrag schiebt das Verfahren nicht auf; aufgeschoben ist es nur aus anderen Gründen.
    @key p31/abs3/satz1
    @nicht-modelliert p31/abs3/satz2: Verfahrensablauf ohne Voraussetzung; die Entscheidung ergeht stets ohne mündliche Verhandlung. -/
def aufschubWirkung (_antragAufDelegierung andererUnterbrechungsgrund : Bool) : Bool :=
  andererUnterbrechungsgrund

/-- Wessen Äußerung in Betracht kommt. -/
inductive Empfaenger where
  | zustaendigesGericht
  | partei
  | dritter
  deriving DecidableEq, Repr

/-- § 31 Abs 3 Satz 3: Vor der Entscheidung sind die zur Aufklärung nötigen Äußerungen des an sich zuständigen Gerichts und der
    Parteien mit Frist einzuholen (RS0112499).
    @key p31/abs3/satz3 -/
def aeusserungEinholen (e : Empfaenger) (aufklaerungNoetig : Wertung) : Wertung :=
  match e with
  | .dritter => .nein
  | _ => aufklaerungNoetig

/-! ## Delegation auf Antrag oder wegen Zusammenhangs (§ 31a) -/

/-- Wann die Parteien die Übertragung beantragen. -/
inductive Antragszeit where
  | vorStreitverhandlung
  | zuBeginnDerStreitverhandlung
  | nachBeginn
  deriving DecidableEq, Repr

/-- Der Gegenstand einer Klage für § 31a Abs 2. -/
inductive Gegenstand where
  | personenschaden
  | freiheitsberaubung
  | sachbeschaedigung
  | rechtsverletzung
  | anderes
  deriving DecidableEq, Repr

/-- Die Lage für § 31a. -/
structure Lage31a where
  streitsache : Bool
  beideBeantragen : Bool
  zeit : Antragszeit
  ursprung : Gericht
  neu : Gericht
  /-- Ist `neu` ein anderes Gericht als das bisherige? -/
  andererSitz : Bool
  ausschliesslichGerichtshof : Bool
  insolvenzverfahren : Bool
  gegenstand : Gegenstand
  gleichartigesVerfahrenBeimNeuen : Bool
  alsErstesBeimNeuen : Bool
  aufwandVerringernd : Wertung

/-- Ergebnis des § 31a. -/
inductive Uebertragung where
  /-- Das Gericht hat zu übertragen (Abs 1). -/
  | muss
  /-- Das Gericht kann übertragen (Abs 2). -/
  | kann
  | nicht
  | offen
  deriving DecidableEq, Repr

/-- Ein Übergang von einem Gerichtshof an ein Bezirksgericht in einer nicht ausschließlich einem Gerichtshof zugewiesenen Sache
    (§ 31a Abs 1 Satz 2). -/
def anDasBezirksgericht (l : Lage31a) : Bool :=
  decide (ersteInstanz l.ursprung = some .gerichtshofErsterInstanz) && decide (ersteInstanz l.neu = some .bezirksgericht)
    && !l.ausschliesslichGerichtshof

/-- § 31a Abs 1: Übereinstimmender Antrag spätestens zu Beginn der Streitverhandlung, an ein anderes Gericht.
    @key p31a/abs1/satz1
    @key p31a/abs1/satz2 -/
def abs1 (l : Lage31a) : Uebertragung :=
  if !l.streitsache || !l.beideBeantragen || l.insolvenzverfahren || decide (l.zeit = .nachBeginn) then .nicht
  else match Wertung.oder (ersatzgericht30 l.ursprung l.neu l.andererSitz) (Wertung.ofBool (anDasBezirksgericht l)) with
    | .ja => .muss
    | .nein => .nicht
    | .offen => .offen

/-- Ist der Gegenstand einer, für den § 31a Abs 2 gilt? -/
def erfasst : Gegenstand → Bool
  | .personenschaden => true
  | .freiheitsberaubung => true
  | .sachbeschaedigung => true
  | .rechtsverletzung => false
  | .anderes => false

/-- § 31a Abs 2: Übertragung an das Gericht, bei dem zuerst geklagt wurde, auch ohne Antrag und nach Beginn der Verhandlung.
    @key p31a/abs2/satz1
    @key p31a/abs2/satz2 -/
def abs2 (l : Lage31a) : Uebertragung :=
  if !l.streitsache || !erfasst l.gegenstand || !l.gleichartigesVerfahrenBeimNeuen || !l.alsErstesBeimNeuen
      || l.insolvenzverfahren then .nicht
  else match Wertung.und (ersatzgericht30 l.ursprung l.neu l.andererSitz) l.aufwandVerringernd with
    | .ja => .kann
    | .nein => .nicht
    | .offen => .offen

/-- § 31a: Abs 1 geht vor; sonst Abs 2. Ist einer der beiden offen und keiner stärker, bleibt es offen. -/
def uebertragung (l : Lage31a) : Uebertragung :=
  match abs1 l, abs2 l with
  | .muss, _ => .muss
  | .offen, _ => .offen
  | _, x => x

/-- § 31a Abs 2 Satz 3: Die übertragene Sache ist mit der anhängigen zu verbinden, auch bei verschiedenen Parteien.
    @key p31a/abs2/satz3 -/
def verbindungsPflicht (uebertragenNachAbs2 _parteienIdentisch : Bool) : Bool :=
  uebertragenNachAbs2

/-- Welches Organ entscheidet. -/
inductive Organ where
  | senat
  | vorsitzender
  deriving DecidableEq, Repr

/-- Welcher Absatz die Entscheidung trägt. -/
inductive Absatz where
  | eins
  | zwei
  deriving DecidableEq, Repr

/-- § 31a Abs 3 Satz 1: Nach Abs 2 in einer Verhandlung vor dem Senat der Senat, sonst der Vorsitzende.
    @key p31a/abs3/satz1 -/
def entscheidungsorgan (a : Absatz) (beiSenatsverhandlung : Bool) : Organ :=
  match a with
  | .zwei => if beiSenatsverhandlung then .senat else .vorsitzender
  | .eins => .vorsitzender

/-- § 31a Abs 3 Satz 2 und § 261 Abs 6 ZPO: Gilt der Satz mit dieser Nummer (heutige Zählung) sinngemäß? Nach der heutigen Zählung wären
    es die Sätze 6 und 7, nach der alten die Sätze 5 und 6.
    @key p31a/abs3/satz2 -/
def weitererGang (satz : Nat) : Wertung :=
  let alt := decide (satz = 5 ∨ satz = 6)
  let neu := decide (satz = 6 ∨ satz = 7)
  if alt && neu then .ja else if alt || neu then .offen else .nein

/-! ## Sätze -/

/-- Die Zählungen stimmen nur beim sechsten Satz überein. -/
theorem jn31a_verweis_auf_261_zweifelhaft :
    weitererGang 6 = .ja ∧ weitererGang 5 = .offen ∧ weitererGang 7 = .offen ∧ weitererGang 4 = .nein ∧ weitererGang 8 = .nein := by
  decide

/-- § 31a Abs 3 Satz 3: Auch für die Übertragung nach § 31a gilt § 31 Abs 3: kein Aufschub, Äußerungen zur Aufklärung.
    @key p31a/abs3/satz3 -/
theorem jn31a_abs3_wie_31 (x : Bool) :
    aufschubWirkung true x = aufschubWirkung false x ∧ aeusserungEinholen .partei .ja = .ja ∧
      aeusserungEinholen .zustaendigesGericht .nein = .nein ∧ aeusserungEinholen .dritter .ja = .nein := by
  cases x <;> decide

/-- Die Behinderung ist anzuzeigen, wenn die Gründe vorliegen und niemand vertreten kann. -/
theorem jn30_anzeige :
    anzeigePflicht .ja .nein = .ja ∧ anzeigePflicht .ja .ja = .nein ∧ anzeigePflicht .nein .nein = .nein ∧
      anzeigePflicht .offen .nein = .offen := by decide

/-- Die Anzeige geht an das nächsthöhere Gericht. -/
theorem jn30_uebergeordnet :
    uebergeordnetes ⟨2026, 1, 1⟩ .bezirksgericht false = some .landesgericht ∧
      uebergeordnetes ⟨2026, 1, 1⟩ .bezirksgericht true = some .landesgericht ∧
      uebergeordnetes ⟨2026, 1, 1⟩ .landesgericht false = some .oberlandesgericht ∧
      uebergeordnetes ⟨2026, 1, 1⟩ .oberlandesgericht false = some .obersterGerichtshof ∧
      uebergeordnetes ⟨2026, 1, 1⟩ .obersterGerichtshof false = none ∧
      uebergeordnetes ⟨2026, 1, 1⟩ .bezirksgerichtHandelssachen true = some .handelsgericht ∧
      uebergeordnetes ⟨2026, 1, 1⟩ .bezirksgerichtHandelssachen false = some .landesgericht := by decide

/-- Aufgeschoben ist das Verfahren genau dann, wenn ein anderer Grund es unterbricht. -/
theorem jn31_kein_aufschub_durch_antrag :
    aufschubWirkung true false = false ∧ aufschubWirkung true true = true := by decide

/-- Gleiche Gattung: ja, nein oder offen. -/
theorem jn30_gattung :
    ersatzgericht30 .bezirksgericht .bezirksgericht true = .ja ∧ ersatzgericht30 .bezirksgericht .bezirksgericht false = .nein ∧
      ersatzgericht30 .bezirksgericht .landesgericht true = .nein ∧
      ersatzgericht30 .landesgericht .handelsgericht true = .offen ∧
      ersatzgericht30 .bezirksgerichtHandelssachen .bezirksgericht true = .offen ∧
      gleicheGattung .handelsgericht .landesgericht = .offen ∧
      gleicheGattung .bezirksgericht .bezirksgerichtHandelssachen = .offen := by decide

/-- Beispielantrag: Zeugen am anderen Ort, beide Parteien einverstanden. -/
def musterAntrag31 : Antrag31 :=
  { antragEinerPartei := true, anhaengig := true, zustaendigesGerichtAngerufen := .ja, zweckmaessig := .ja,
    nurAblehnungsgruende := false, widerspruch := false, zweckmaessigEindeutig := .offen, ursprung := .landesgericht,
    neu := .landesgericht, andererSitz := true, zielImSelbenSprengel := true }

/-- Innerhalb eines Sprengels entscheidet das Oberlandesgericht, über die Grenze hinweg der Oberste Gerichtshof. -/
theorem jn31_entscheider :
    delegation31 musterAntrag31 = .zulaessig .oberlandesgericht ∧
      delegation31 { musterAntrag31 with zielImSelbenSprengel := false } = .zulaessig .obersterGerichtshof := by decide

/-- Ohne Antrag, vor Anhängigkeit, aus Ablehnungsgründen oder beim unzuständigen Gericht gibt es keine Delegation. -/
theorem jn31_voraussetzungen :
    delegation31 { musterAntrag31 with antragEinerPartei := false } = .unzulaessig ∧
      delegation31 { musterAntrag31 with anhaengig := false } = .unzulaessig ∧
      delegation31 { musterAntrag31 with nurAblehnungsgruende := true } = .unzulaessig ∧
      delegation31 { musterAntrag31 with zustaendigesGerichtAngerufen := .nein } = .unzulaessig ∧
      delegation31 { musterAntrag31 with zweckmaessig := .nein } = .unzulaessig ∧
      delegation31 { musterAntrag31 with zweckmaessig := .offen } = .offen ∧
      delegation31 { musterAntrag31 with neu := .bezirksgericht } = .unzulaessig ∧
      delegation31 { musterAntrag31 with andererSitz := false } = .unzulaessig := by decide

/-- Widerspricht eine Partei, hängt die Delegation an der Eindeutigkeit der Zweckmäßigkeit (RS0046589). -/
theorem jn31_widerspruch_ohne_eindeutigkeit :
    delegation31 { musterAntrag31 with widerspruch := true, zweckmaessigEindeutig := .nein } = .unzulaessig ∧
      delegation31 { musterAntrag31 with widerspruch := true, zweckmaessigEindeutig := .ja } = .zulaessig .oberlandesgericht ∧
      delegation31 { musterAntrag31 with widerspruch := true } = .offen := by decide

/-- Beispiel zu § 31a: Schadenersatz nach einem Verkehrsunfall, das andere Verfahren läuft bereits. -/
def musterLage31a : Lage31a :=
  { streitsache := true, beideBeantragen := true, zeit := .vorStreitverhandlung, ursprung := .landesgericht,
    neu := .landesgericht, andererSitz := true, ausschliesslichGerichtshof := false, insolvenzverfahren := false, gegenstand := .sachbeschaedigung,
    gleichartigesVerfahrenBeimNeuen := true, alsErstesBeimNeuen := true, aufwandVerringernd := .ja }

/-- Beide Parteien beantragen rechtzeitig: Das Gericht muss übertragen. Nach Beginn der Verhandlung nicht mehr nach Abs 1. -/
theorem jn31a_antrag_zeit :
    abs1 musterLage31a = .muss ∧ abs1 { musterLage31a with zeit := .zuBeginnDerStreitverhandlung } = .muss ∧
      abs1 { musterLage31a with zeit := .nachBeginn } = .nicht ∧ abs1 { musterLage31a with beideBeantragen := false } = .nicht ∧
      abs1 { musterLage31a with streitsache := false } = .nicht ∧ abs1 { musterLage31a with insolvenzverfahren := true } = .nicht ∧
      abs1 { musterLage31a with andererSitz := false } = .nicht ∧ abs2 { musterLage31a with andererSitz := false } = .nicht := by
  decide

/-- Vom Gerichtshof an das Bezirksgericht geht es nur bei nicht ausschließlich zugewiesenen Sachen, umgekehrt nie (RS0046137). -/
theorem jn31a_bezirksgericht_an_gerichtshof_nie :
    abs1 { musterLage31a with neu := .bezirksgericht } = .muss ∧
      abs1 { musterLage31a with neu := .bezirksgericht, ausschliesslichGerichtshof := true } = .nicht ∧
      abs1 { musterLage31a with ursprung := .bezirksgericht } = .nicht ∧
      abs1 { musterLage31a with ursprung := .handelsgericht } = .offen ∧
      abs1 { musterLage31a with ursprung := .handelsgericht, neu := .bezirksgericht } = .muss ∧
      abs2 { musterLage31a with ursprung := .bezirksgericht } = .nicht := by decide

/-- Abs 2 braucht weder Antrag noch Zeitpunkt, aber Schadensgegenstand, anhängiges Verfahren, die erste Klage und Verringerung des
    Aufwands. -/
theorem jn31a_abs2 :
    uebertragung { musterLage31a with beideBeantragen := false, zeit := .nachBeginn } = .kann ∧
      uebertragung { musterLage31a with beideBeantragen := false, gegenstand := .rechtsverletzung } = .nicht ∧
      uebertragung { musterLage31a with beideBeantragen := false, gegenstand := .anderes } = .nicht ∧
      uebertragung { musterLage31a with beideBeantragen := false, gegenstand := .personenschaden } = .kann ∧
      uebertragung { musterLage31a with beideBeantragen := false, gegenstand := .freiheitsberaubung } = .kann ∧
      uebertragung { musterLage31a with beideBeantragen := false, gleichartigesVerfahrenBeimNeuen := false } = .nicht ∧
      uebertragung { musterLage31a with beideBeantragen := false, alsErstesBeimNeuen := false } = .nicht ∧
      uebertragung { musterLage31a with beideBeantragen := false, aufwandVerringernd := .offen } = .offen ∧
      uebertragung { musterLage31a with beideBeantragen := false, aufwandVerringernd := .nein } = .nicht ∧
      uebertragung { musterLage31a with beideBeantragen := false, neu := .bezirksgericht } = .nicht ∧
      uebertragung { musterLage31a with beideBeantragen := false, streitsache := false } = .nicht ∧
      uebertragung musterLage31a = .muss := by decide

/-- Ein übertragenes Verfahren ist zu verbinden, ob die Parteien dieselben sind oder nicht. -/
theorem jn31a_verbindung (u : Bool) : verbindungsPflicht u true = verbindungsPflicht u false ∧ verbindungsPflicht true false = true := by
  cases u <;> decide

/-- Nur eine Entscheidung nach Abs 2 in der Senatsverhandlung trifft der Senat. -/
theorem jn31a_organ :
    entscheidungsorgan .zwei true = .senat ∧ entscheidungsorgan .zwei false = .vorsitzender ∧
      entscheidungsorgan .eins true = .vorsitzender ∧ entscheidungsorgan .eins false = .vorsitzender := by decide

end AustrianLawLean.JN.Delegation
