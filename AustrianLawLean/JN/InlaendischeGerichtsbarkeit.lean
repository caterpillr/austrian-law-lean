import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.JN.Geltung

/-!
# Inländische Gerichtsbarkeit und Ordination (§§ 27a und 28 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 27a (`NOR12039773`), § 28 (`NOR12039774`). Davor § 28 (`NOR12020804`, 1. Mai 1983 bis
31. Dezember 1997); § 27a gibt es seit 1. Jänner 1998 (WGN 1997, für Einbringungen nach dem 31. Dezember 1997).

Zitate:
* **§ 27a JN:**
  * § 27a Abs 1: „Sind für eine bürgerliche Rechtssache die Voraussetzungen für die örtliche Zuständigkeit eines Gerichts gegeben, so besteht die inländische Gerichtsbarkeit, ohne daß eine sonstige Voraussetzung erfüllt sein muß.“
  * § 27a Abs 2: „Der Abs. 1 gilt nicht, soweit nach Völkerrecht zur Gänze oder zum Teil ausdrücklich anderes bestimmt ist.“
* **§ 28 JN:**
  * § 28 Abs 1 Satz 1: „Sind für eine bürgerliche Rechtssache die Voraussetzungen für die örtliche Zuständigkeit eines inländischen Gerichts im Sinne dieses Gesetzes oder einer anderen Rechtsvorschrift nicht gegeben oder nicht zu ermitteln, so hat der Oberste Gerichtshof aus den sachlich zuständigen Gerichten eines zu bestimmen, welches für die fragliche Rechtssache als örtlich zuständig zu gelten hat, wenn“
  * § 28 Abs 1 Z 1: „Österreich auf Grund eines völkerrechtlichen Vertrages zur Ausübung von Gerichtsbarkeit verpflichtet ist;“
  * § 28 Abs 1 Z 2: „der Kläger österreichischer Staatsbürger ist oder seinen Wohnsitz, gewöhnlichen Aufenthalt oder Sitz im Inland hat und im Einzelfall die Rechtsverfolgung im Ausland nicht möglich oder unzumutbar wäre;“
  * § 28 Abs 1 Z 3: „die inländische Gerichtsbarkeit, nicht aber ein örtlich zuständiges Gericht vereinbart worden ist.“
  * § 28 Abs 2: „Die Bestimmung eines zuständigen Gerichts hat nach Abs. 1 ohne Bedachtnahme darauf zu erfolgen, ob außer den Voraussetzungen des Abs. 1 Z 2 oder 3 eine weitere erfüllt ist.“
  * § 28 Abs 3: „Der Abs. 1 Z 2 und 3 sowie der Abs. 2 sind nicht anzuwenden, soweit nach Völkerrecht oder besonderen gesetzlichen Anordnungen die inländische Gerichtsbarkeit nicht gegeben ist.“
  * § 28 Abs 4 Satz 1: „Die Bestimmung eines zuständigen Gerichts hat in streitigen bürgerlichen Rechtssachen auf Antrag einer Partei, sonst aber von Amts wegen zu geschehen.“
  * § 28 Abs 4 Satz 2: „In streitigen bürgerlichen Rechtssachen hat der Kläger das Vorliegen der Voraussetzungen nach Abs. 1 Z 2 oder 3 zu behaupten und zu bescheinigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz, mit Text, erste 30 Treffer: § 27a (17 Treffer), § 28 (217 Treffer). Zusätzlich ‚§ 28‘ mit ‚EuGVVO‘
(16 Treffer). Nicht gelesen: die übrigen Treffer. VwGH und VfGH: nicht abgefragt.
* OGH **RS0112696**, **RS0117035**: seit § 27a ist die Indikationentheorie überholt.
* OGH **RS0118239**: die Ordination setzt voraus, dass die inländische Gerichtsbarkeit gegeben ist und ein örtlich zuständiges Gericht fehlt.
* OGH **RS0106679**, **RS0106680**: das Übereinkommen von Lugano (und entsprechend das Unionsrecht) verdrängt die JN.
* OGH **RS0046443**: keine Ordination, solange die Zuständigkeit eines angerufenen Gerichts nicht rechtskräftig verneint ist.
* OGH **RS0112108**: keine Ordination nach Z 2, wenn das europäische Übereinkommen Gerichte im Ausland zuständig macht.
* OGH **RS0124087**: die Voraussetzungen nach § 28 Abs 4 sind zu behaupten und zu bescheinigen.
* OGH **RS0117751**: ein für den Kläger ungünstigeres materielles Recht macht die Verfolgung im Ausland nicht unzumutbar.

## Spannungen

### Vorrang des Unionsrechts

Art: Unionsrecht
**Wortlaut:** §§ 27a und 28 regeln die inländische Gerichtsbarkeit und die Ordination ohne Vorbehalt für Unionsrecht und völkerrechtliche Verträge
(außer § 27a Abs 2 und § 28 Abs 3).

**Rechtsprechung:** **RS0106679** (Übereinkommen), **RS0112108**.

**Modell:** der Vorrang ist eine Eingabe; besteht er, liefert das Modell nur ‚nach vorrangigem Recht‘.

## Befunde

§ 28 Abs 3 schließt nur die Z 2 und 3 und den Abs 2 aus, nicht die Z 1 (völkerrechtliche Verpflichtung). Die Ordination nach Z 2 verlangt Inlandsbezug
und die Unmöglichkeit oder Unzumutbarkeit der Verfolgung im Ausland; vor 1998 gab es den Inlandsbezug nicht.

## Annahmen

Unmöglichkeit, Unzumutbarkeit und völkerrechtliche Verpflichtung sind Wertungen; ob eine örtliche Zuständigkeit gegeben oder ermittelbar ist, ist eine
Eingabe.

## Nicht modelliert

Die Vereinbarung nach § 104, die Zuständigkeit nach Unionsrecht im Einzelnen und die Auswahl des Gerichts durch den OGH.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27a und 28 JN, OGH RS0118239, RS0106679 | `z1_bleibt_trotz_abs3`, `oertliche_zustaendigkeit_sperrt`

namespace AustrianLawLean.JN.InlaendischeGerichtsbarkeit

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- Ergebnis des § 27a. `nichtNachDiesemAbsatz`: § 27a begründet sie nicht; das heißt nicht, dass keine besteht. -/
inductive Gerichtsbarkeit where
  | besteht
  | nichtNachDiesemAbsatz
  | nachVorrangigemRecht
  | offen
  deriving DecidableEq, Repr

/-- Ob nach Völkerrecht ausdrücklich anderes bestimmt ist. -/
inductive Voelkerrecht where
  | nichts
  | ganz
  | zumTeil
  deriving DecidableEq, Repr

/-- § 27a: örtliche Zuständigkeit begründet die inländische Gerichtsbarkeit ohne weitere Voraussetzung (Abs 1), soweit nicht das Völkerrecht
ausdrücklich anderes bestimmt (Abs 2). `vorrang`: Unionsrecht oder ein Übereinkommen regelt die Frage (RS0106679). Für Einbringungen vor 1998 `offen`.
@key 10001697/p27a/abs1
@key 10001697/p27a/abs2 -/
def gerichtsbarkeit (einbringung : Datum) (oertlichZustaendig : Bool) (vr : Voelkerrecht) (vorrang : Bool) : Gerichtsbarkeit :=
  if vorrang then .nachVorrangigemRecht
  else if Datum.lt einbringung Geltung.wgn1997 then .offen
  else match vr with
    | .ganz => .nichtNachDiesemAbsatz
    | .zumTeil => .offen
    | .nichts => if oertlichZustaendig then .besteht else .nichtNachDiesemAbsatz

def heute : Datum := ⟨2026, 12, 23⟩

/-- @key 10001697/p27a/abs1 -/
theorem oertlich_genuegt :
    gerichtsbarkeit heute true .nichts false = .besteht ∧ gerichtsbarkeit heute false .nichts false = .nichtNachDiesemAbsatz ∧
      gerichtsbarkeit heute true .ganz false = .nichtNachDiesemAbsatz ∧ gerichtsbarkeit heute true .zumTeil false = .offen ∧
      gerichtsbarkeit heute true .nichts true = .nachVorrangigemRecht ∧ gerichtsbarkeit ⟨1997, 12, 31⟩ true .nichts false = .offen ∧
      gerichtsbarkeit ⟨1998, 1, 1⟩ true .nichts false = .besteht := by decide

/-- Stand der örtlichen Zuständigkeit. `nochNichtBeurteilt`: ein angerufenes Gericht hat sie noch nicht rechtskräftig verneint (RS0046443). -/
inductive Oertlich where
  | gegeben
  | nichtGegeben
  | nichtZuErmitteln
  | nochNichtBeurteilt
  deriving DecidableEq, Repr

/-- Was für die Ordination vorliegt. -/
structure Lage where
  einbringung : Datum
  oertlich : Oertlich
  inlaendischeGerichtsbarkeitGegeben : Wertung
  vertraglicheVerpflichtung : Wertung
  oesterreicher : Bool
  wohnsitzAufenthaltOderSitzImInland : Bool
  auslandUnmoeglich : Wertung
  auslandUnzumutbar : Wertung
  gerichtsbarkeitVereinbartOhneGericht : Bool
  /-- Nach Völkerrecht oder besonderem Gesetz keine inländische Gerichtsbarkeit (Abs 3). -/
  verneintNachAbs3 : Wertung
  /-- Unionsrecht oder ein Übereinkommen gibt ausländischen Gerichten die Zuständigkeit (RS0112108). -/
  vorrangigZustaendigImAusland : Bool
  deriving DecidableEq, Repr

/-- § 28 Abs 1 Z 1. -/
def z1 (l : Lage) : Wertung := l.vertraglicheVerpflichtung

/-- § 28 Abs 1 Z 2: Inlandsbezug und Unmöglichkeit oder Unzumutbarkeit im Ausland; seit 1998 mit dem Inlandsbezug. -/
def z2 (l : Lage) : Wertung :=
  if Datum.lt l.einbringung Geltung.wgn1997 then l.auslandUnmoeglich.oder l.auslandUnzumutbar
  else (Wertung.ofBool (l.oesterreicher || l.wohnsitzAufenthaltOderSitzImInland)).und (l.auslandUnmoeglich.oder l.auslandUnzumutbar)

/-- § 28 Abs 1 Z 3 (seit 1998). -/
def z3 (l : Lage) : Wertung := Wertung.ofBool (l.gerichtsbarkeitVereinbartOhneGericht && !Datum.lt l.einbringung Geltung.wgn1997)

/-- Ob eine örtliche Zuständigkeit fehlt (Voraussetzung des Abs 1). -/
def fehltOertlicheZustaendigkeit : Oertlich → Wertung
  | .gegeben => .nein
  | .nichtGegeben => .ja
  | .nichtZuErmitteln => .ja
  | .nochNichtBeurteilt => .offen

/-- § 28 Abs 1 bis 3: Ob der OGH ein Gericht zu bestimmen hat. Vor 1. Mai 1983 `offen`. Abs 3 nimmt nur die Z 2 und 3 (und den Abs 2) aus. Weitere
Voraussetzungen als die der Ziffern werden nicht geprüft (Abs 2).
@key 10001697/p28/abs1/satz1
@key 10001697/p28/abs1/z1
@key 10001697/p28/abs1/z2
@key 10001697/p28/abs1/z3
@key 10001697/p28/abs2
@key 10001697/p28/abs3 -/
def ordination (l : Lage) : Wertung :=
  if Datum.lt l.einbringung ⟨1983, 5, 1⟩ then .offen
  else
    let gesperrt := l.verneintNachAbs3
    let auslandsGerichte := Wertung.ofBool l.vorrangigZustaendigImAusland
    let zweiDrei := ((z2 l).und auslandsGerichte.nicht).oder (z3 l)
    let ziffern := (z1 l).oder (zweiDrei.und gesperrt.nicht)
    ((fehltOertlicheZustaendigkeit l.oertlich).und l.inlaendischeGerichtsbarkeitGegeben).und ziffern

def musterLage : Lage :=
  { einbringung := heute, oertlich := .nichtGegeben, inlaendischeGerichtsbarkeitGegeben := .ja, vertraglicheVerpflichtung := .nein,
    oesterreicher := true, wohnsitzAufenthaltOderSitzImInland := false, auslandUnmoeglich := .nein, auslandUnzumutbar := .ja,
    gerichtsbarkeitVereinbartOhneGericht := false, verneintNachAbs3 := .nein, vorrangigZustaendigImAusland := false }

/-- @key 10001697/p28/abs1/z2 -/
theorem z2_braucht_inlandsbezug_und_unzumutbarkeit :
    ordination musterLage = .ja ∧ ordination { musterLage with oesterreicher := false } = .nein ∧
      ordination { musterLage with oesterreicher := false, wohnsitzAufenthaltOderSitzImInland := true } = .ja ∧
      ordination { musterLage with auslandUnzumutbar := .nein } = .nein ∧
      ordination { musterLage with auslandUnzumutbar := .nein, auslandUnmoeglich := .ja } = .ja ∧
      ordination { musterLage with auslandUnzumutbar := .offen } = .offen ∧
      ordination { musterLage with vorrangigZustaendigImAusland := true } = .nein := by decide

/-- @key 10001697/p28/abs1/satz1 -/
theorem oertliche_zustaendigkeit_sperrt :
    ordination { musterLage with oertlich := .gegeben } = .nein ∧ ordination { musterLage with oertlich := .nichtZuErmitteln } = .ja ∧
      ordination { musterLage with oertlich := .nochNichtBeurteilt } = .offen ∧
      ordination { musterLage with inlaendischeGerichtsbarkeitGegeben := .nein } = .nein := by decide

/-- @key 10001697/p28/abs3 -/
theorem z1_bleibt_trotz_abs3 :
    ordination { musterLage with verneintNachAbs3 := .ja } = .nein ∧
      ordination { musterLage with verneintNachAbs3 := .ja, gerichtsbarkeitVereinbartOhneGericht := true } = .nein ∧
      ordination { musterLage with verneintNachAbs3 := .ja, vertraglicheVerpflichtung := .ja } = .ja := by decide

/-- @key 10001697/p28/abs1/z1
@key 10001697/p28/abs1/z3 -/
theorem z1_und_z3 :
    ordination { musterLage with auslandUnzumutbar := .nein, vertraglicheVerpflichtung := .ja } = .ja ∧
      ordination { musterLage with auslandUnzumutbar := .nein, gerichtsbarkeitVereinbartOhneGericht := true } = .ja := by decide

/-- Vor 1998 verlangt Z 2 keinen Inlandsbezug, Z 3 gibt es nicht. -/
theorem alte_fassung :
    ordination { musterLage with einbringung := ⟨1997, 12, 31⟩, oesterreicher := false } = .ja ∧
      ordination { musterLage with einbringung := ⟨1997, 12, 31⟩, auslandUnzumutbar := .nein, gerichtsbarkeitVereinbartOhneGericht := true } = .nein ∧
      ordination { musterLage with einbringung := ⟨1983, 4, 30⟩ } = .offen := by decide

/-- Wie das Verfahren zur Bestimmung des Gerichts in Gang kommt. -/
inductive Anstoss where
  | antragEinerPartei
  | vonAmtsWegen
  deriving DecidableEq, Repr

/-- § 28 Abs 4 Satz 1.
@key 10001697/p28/abs4/satz1 -/
def anstossAusreichend (streitig : Bool) : Anstoss → Bool
  | .antragEinerPartei => true
  | .vonAmtsWegen => !streitig

theorem antrag_im_streitigen :
    anstossAusreichend true .vonAmtsWegen = false ∧ anstossAusreichend true .antragEinerPartei = true ∧
      anstossAusreichend false .vonAmtsWegen = true := by decide

/-- § 28 Abs 4 Satz 2: in streitigen Sachen muss der Kläger die Voraussetzungen der Z 2 oder 3 behaupten und bescheinigen (RS0124087). `none`: außerhalb
streitiger Sachen oder bei Z 1 verlangt der Satz es nicht.
@key 10001697/p28/abs4/satz2 -/
def klaegerErfuellt (streitig : Bool) (stuetztSichAufZ2OderZ3 behauptet bescheinigt : Bool) : Option Bool :=
  if streitig && stuetztSichAufZ2OderZ3 then some (behauptet && bescheinigt) else none

theorem behaupten_und_bescheinigen :
    klaegerErfuellt true true true true = some true ∧ klaegerErfuellt true true true false = some false ∧
      klaegerErfuellt true true false true = some false ∧ klaegerErfuellt false true false false = none ∧
      klaegerErfuellt true false false false = none := by decide

/-- Die Stichtage selbst: am 1. Jänner 1998 gilt schon die neue Fassung, am 1. Mai 1983 schon die ältere gelesene. -/
theorem stichtage_der_fassungen :
    ordination { musterLage with einbringung := ⟨1998, 1, 1⟩, oesterreicher := false } = .nein ∧
      ordination { musterLage with einbringung := ⟨1998, 1, 1⟩, auslandUnzumutbar := .nein, gerichtsbarkeitVereinbartOhneGericht := true } = .ja ∧
      ordination { musterLage with einbringung := ⟨1983, 5, 1⟩ } = .ja := by decide

end AustrianLawLean.JN.InlaendischeGerichtsbarkeit
