import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Parteien (§§ 1, 2, 3 AußStrG)

Anwendungsbereich, Parteibegriff, Verfahrensfähigkeit, Streitgenossen und Fragerecht. Die Verfahrensfähigkeit richtet sich nach der ZPO (`ZPO.Prozessfaehigkeit.prozessfaehig`).

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, AußStrG (Gesetzesnummer `20003047`): § 1 (`NOR40046629`), § 2 (`NOR40046630`), § 3 (`NOR40046631`).

Zitate:
* **§ 1 AußStrG:**
  * § 1 Abs 1: „Dieses Bundesgesetz regelt das Verfahren außer Streitsachen (Außerstreitverfahren).“
  * § 1 Abs 2: „Das Außerstreitverfahren ist in denjenigen bürgerlichen Rechtssachen anzuwenden, für die dies im Gesetz angeordnet ist.“
  * § 1 Abs 3: „Soweit nichts anderes angeordnet ist, sind die Allgemeinen Bestimmungen dieses Bundesgesetzes auch auf Außerstreitverfahren anzuwenden, die in anderen gesetzlichen Vorschriften geregelt sind.“
* **§ 2 AußStrG:**
  * § 2 Abs 1 Satz 1: „Parteien sind“
  * § 2 Abs 1 Z 1: „der Antragsteller,“
  * § 2 Abs 1 Z 2: „der vom Antragsteller als Antragsgegner oder sonst als Partei Bezeichnete,“
  * § 2 Abs 1 Z 3: „jede Person, soweit ihre rechtlich geschützte Stellung durch die begehrte oder vom Gericht in Aussicht genommene Entscheidung oder durch eine sonstige gerichtliche Tätigkeit unmittelbar beeinflusst würde, sowie“
  * § 2 Abs 1 Z 4: „jede Person oder Stelle, die auf Grund gesetzlicher Vorschriften in das Verfahren einzubeziehen ist.“
  * § 2 Abs 2: „Wer eine Tätigkeit des Gerichtes offensichtlich nur anregt, ist nicht Partei.“
  * § 2 Abs 3: „Die Fähigkeit einer Partei, selbständig vor Gericht zu handeln, und die Stellung des gesetzlichen Vertreters richten sich nach den Bestimmungen der Zivilprozessordnung.“
* **§ 3 AußStrG:**
  * § 3 Abs 1: „Handlungen und Unterlassungen einer Partei wirken nicht unmittelbar für andere Parteien.“
  * § 3 Abs 2 Satz 1: „Jede Partei kann den anderen Parteien oder deren Vertretern, den Zeugen oder Sachverständigen Fragen durch das Gericht stellen lassen oder mit dessen Zustimmung unmittelbar selbst stellen.“
  * § 3 Abs 2 Satz 2: „Unangemessene und unzulässige Fragen hat das Gericht zurückzuweisen.“

@nicht-modelliert p1/abs1: Gegenstand des Gesetzes, keine Rechtsfolge.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz und VfGH, mit Text, je Paragraf die ersten 50 Treffer (Justiz) bzw. 20 (VfGH). Die Trefferlisten sind nicht vollständig gelesen, wo mehr als 50 Treffer bestehen. Rechtssätze im Wortlaut (Anfang):
* § 1, OGH **RS0012214** (`ECLI:AT:OGH0002:1979:RS0012214`, 7Ob725/78; 1Ob701/79; 7Ob636/81; 2025-10-30): »Grundsätzlich gehören alle in die Zuständigkeit der Gerichte fallenden Sachen auf den Prozessweg, soferne ein Gesetz nicht ausnahmsweise etwas anderes bestimmt.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Parteien.verfahrenAnzuwenden`: ohne Anordnung kein Ergebnis.
* § 2, OGH **RS0123812** (`ECLI:AT:OGH0002:2008:RS0123812`, 3Ob128/08g; 1Ob72/15t; 16Ok4/26p; 2026-04-27): »Der formelle Parteibegriff des § 2 Abs 1 Z 1 AußStrG führte ohne einschränkende Auslegung zu einer vom Gesetzgeber offenkundig nicht gewünschten uferlosen Anerkennung von Verfahrensparteien. § 2 Abs 1 Z 1 AußStrG muss daher im Zusammenhang mit § 2 Abs 2 gelesen werden, wonach derjenige nicht Partei ist, der eine Tätigkeit des Gerichts offensichtlich nur anregt.« Einordnung: nicht anders modelliert: dieselbe Folge wie § 2 Abs 2, `AustrianLawLean.AussStrG.Parteien.parteistellung`.
* § 2, OGH **RS0123813** (`ECLI:AT:OGH0002:2008:RS0123813`, 3Ob128/08g; 6Ob243/15a; 2Ob147/16f; 2026-04-27): »Die Parteistellung des formellen Antragstellers hängt von der Begründung des Antrags ab. Ist dem Antrag ein Vorbringen, dass der Einschreiter auch ein eigenes subjektives Recht geltend machen wollte, nicht ausreichend deutlich zu entnehmen, so ist in einem reinen Rechtsfürsorgeverfahren trotz formeller Antragstellung die Parteistellung und Rechtsmittelbefugnis des Einschreiters zu verneinen.« Einordnung: nicht modelliert: Auslegung des Antragsvorbringens im Rechtsfürsorgeverfahren.
* § 2, OGH **RS0123029** (`ECLI:AT:OGH0002:2007:RS0123029`, 6Ob186/07g; 8Ob83/09b; 5Ob238/09z; 2026-04-27): »Die Bestimmung des § 2 Abs 1 Z 3 AußStrG ist eng auszulegen. (So schon 1 Ob 156/06g)« Einordnung: nicht modelliert: Auslegungsmaßstab für die Wertung `stellungBeeinflusst`.
* § 2, OGH **RS0123027** (`ECLI:AT:OGH0002:2007:RS0123027`, 6Ob186/07g; 16Ok3/11; 4Ob119/11w; 2026-08-12): »Ob eine rechtlich geschützte Stellung beeinflusst wird, ergibt sich aus dem materiellen Recht.« Einordnung: im Modell berücksichtigt: `stellungBeeinflusst` ist eine Wertung nach materiellem Recht.
* § 3, OGH **RS0125593** (`ECLI:AT:OGH0002:2009:RS0125593`, 5Ob103/09x; 5Ob200/10p; 5Ob21/12t; 2025-09-23): »Das Außerstreitgesetz verwendet zwar den Begriff des Streitgenossen nicht, regelt die Streitgenossenschaft jedoch im Wesentlichen gleich wie die Zivilprozessordnung. Auch im Verfahren außer Streitsachen ergibt sich aus der Rechtsnatur des geltend gemachten Anspruchs oder der Anordnung von Wirkungen allen aktenkundigen Parteien gegenüber, also aus dem materiellen Recht, ob Dispositionen über den Verfahrensgegenstand der Einstimmigkeit der Parteien bedürfen, oder ob eine Partei allein tätig werden darf und was bei widerstreitenden Erklärungen gilt.« Einordnung: im Modell berücksichtigt in `AustrianLawLean.AussStrG.Parteien.wirktFuerAndere` (`offen`).

## Spannungen

### Einheitliche Streitpartei trotz § 3 Abs 1
**Art:** Ergänzung

**Wortlaut:** § 3 Abs 1: „Handlungen und Unterlassungen einer Partei wirken nicht unmittelbar für andere Parteien.“

**Rechtsprechung:** OGH RS0125593: »Das Außerstreitgesetz verwendet zwar den Begriff des Streitgenossen nicht, regelt die Streitgenossenschaft jedoch im Wesentlichen gleich wie die Zivilprozessordnung.«

**Modell:** `wirktFuerAndere` gibt für eine mögliche einheitliche Streitpartei `offen`, nur für sicher keine `ausgeschlossen`.

## Befunde

* **Wer nur anregt, ist nicht Partei, auch als Antragsteller (`anreger_nie_partei`, `antragsgegner_ist_partei`).**

## Annahmen

* Ein bloß formeller Parteistatus (Z 1, Z 2) genügt; bei Z 3 und Z 4 schadet eine bloße Anregung nicht.

## Nicht modelliert

* **Wirkungen der Parteistellung** (Zustellung, Rechtsmittel): spätere Pakete.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 3 AußStrG, OGH RS0012214, RS0123027, RS0125593 (Anwendungsbereich, Parteistellung, Fragerecht) | `anreger_nie_partei`, `parteistellung_materiell`

namespace AustrianLawLean.AussStrG.Parteien

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang Lage prozessfaehig musterLage)

/-- **§ 1 Abs 2:** Ist das Außerstreitverfahren anzuwenden? Wo das Gesetz es anordnet (`besteht`); ohne Anordnung sagt Abs 2 nichts (RS0012214: dann der Prozessweg, außer etwas anderes ist bestimmt).
    * @key 20003047/p1/abs2 -/
def verfahrenAnzuwenden (gesetzOrdnetAn : Bool) : Ausgang :=
  if gesetzOrdnetAn then .besteht else .nichtGeregelt

/-- **§ 1 Abs 3:** Gelten die Allgemeinen Bestimmungen in einem Außerstreitverfahren eines anderen Gesetzes? Ja, soweit nichts anderes angeordnet ist.
    * @key 20003047/p1/abs3 -/
def allgemeineBestimmungenGelten (ausserstreitverfahrenNachAnderemGesetz anderesAngeordnet : Bool) : Ausgang :=
  if !ausserstreitverfahrenNachAnderemGesetz then .nichtGeregelt
  else if anderesAngeordnet then .ausgeschlossen else .besteht

/-- Die Lage einer Person zum Verfahren (§ 2). -/
structure Parteilage where
  /-- Die Person ist Antragsteller (Z 1). -/
  antragsteller : Bool
  /-- Der Antragsteller bezeichnet sie als Antragsgegner oder sonst als Partei (Z 2). -/
  alsParteiBezeichnet : Bool
  /-- Ihre rechtlich geschützte Stellung würde durch die Entscheidung oder sonstige Tätigkeit unmittelbar beeinflusst (Z 3); nach RS0123027 eine Frage des materiellen Rechts. -/
  stellungBeeinflusst : Wertung := .offen
  /-- Sie ist auf Grund gesetzlicher Vorschriften in das Verfahren einzubeziehen (Z 4). -/
  kraftGesetzesEinzubeziehen : Bool
  /-- Sie regt die Tätigkeit des Gerichtes offensichtlich nur an (Abs 2). -/
  nurAnregung : Wertung := .offen
  deriving DecidableEq, Repr

/-- **§ 2 Abs 1 und 2:** Ist die Person Partei? Z 3 und Z 4 tragen für sich. Ohne sie zählt die formelle Stellung (Z 1, Z 2), außer die Person regt offensichtlich nur an
    (Abs 2: `ausgeschlossen`). Trifft nichts zu, ist sie nach der Aufzählung des Abs 1 nicht Partei.
    * @key 20003047/p2/abs1/satz1
    * @key 20003047/p2/abs1/z1
    * @key 20003047/p2/abs1/z2
    * @key 20003047/p2/abs1/z3
    * @key 20003047/p2/abs1/z4
    * @key 20003047/p2/abs2 -/
def parteistellung (l : Parteilage) : Ausgang :=
  let materiell := Wertung.oder l.stellungBeeinflusst (Wertung.ofBool l.kraftGesetzesEinzubeziehen)
  let formell := Wertung.und (Wertung.ofBool (l.antragsteller || l.alsParteiBezeichnet)) (Wertung.nicht l.nurAnregung)
  match Wertung.oder materiell formell with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- **§ 2 Abs 3:** Die Fähigkeit, selbständig vor Gericht zu handeln, richtet sich nach der ZPO (`ZPO.Prozessfaehigkeit.prozessfaehig`).
    * @key 20003047/p2/abs3 -/
def verfahrensfaehig (l : Lage) : Ausgang :=
  match prozessfaehig l with
  | .ja => .besteht
  | .nein => .ausgeschlossen
  | .offen => .offen

/-- **§ 3 Abs 1:** Wirkt die Handlung oder Unterlassung einer Partei unmittelbar für eine andere? Nach dem Wortlaut nicht. Nach RS0125593 kann aus dem materiellen Recht
    eine einheitliche Streitpartei folgen, bei der die dem Standpunkt günstigste Erklärung gilt: dann `offen`.
    * @key 20003047/p3/abs1 -/
def wirktFuerAndere (einheitlicheStreitpartei : Wertung) : Ausgang :=
  match einheitlicheStreitpartei with
  | .nein => .ausgeschlossen
  | _ => .offen

/-- Wie die Partei fragen will (§ 3 Abs 2). -/
inductive Frageweg where
  /-- Die Fragen durch das Gericht stellen lassen. -/
  | durchDasGericht
  /-- Selbst unmittelbar fragen. -/
  | unmittelbar
  deriving DecidableEq, Repr

/-- **§ 3 Abs 2:** Darf die Partei diese Frage stellen? Unangemessene oder unzulässige Fragen sind zurückzuweisen; unmittelbar fragen darf sie nur mit Zustimmung des Gerichtes.
    * @key 20003047/p3/abs2/satz1
    * @key 20003047/p3/abs2/satz2 -/
def frageZulaessig (weg : Frageweg) (gerichtStimmtZu : Bool) (unangemessenOderUnzulaessig : Wertung) : Ausgang :=
  if weg = .unmittelbar && !gerichtStimmtZu then .ausgeschlossen
  else match unangemessenOderUnzulaessig with
    | .ja => .ausgeschlossen
    | .nein => .besteht
    | .offen => .offen

theorem anwendung_ausstrg_beispiele :
    verfahrenAnzuwenden true = .besteht ∧ verfahrenAnzuwenden false = .nichtGeregelt ∧
    allgemeineBestimmungenGelten true false = .besteht ∧ allgemeineBestimmungenGelten true true = .ausgeschlossen ∧
    allgemeineBestimmungenGelten false false = .nichtGeregelt := by decide

/-- Der Antragsgegner ist Partei, auch wenn seine materielle Betroffenheit offen oder verneint ist. -/
theorem antragsgegner_ist_partei (w : Wertung) :
    parteistellung { antragsteller := false, alsParteiBezeichnet := true, stellungBeeinflusst := w, kraftGesetzesEinzubeziehen := false, nurAnregung := .nein }
      = .besteht := by
  cases w <;> rfl

/-- Wer offensichtlich nur anregt und weder betroffen noch kraft Gesetzes einzubeziehen ist, ist nie Partei, auch nicht als „Antragsteller“ bezeichnet. -/
theorem anreger_nie_partei (a b : Bool) :
    parteistellung { antragsteller := a, alsParteiBezeichnet := b, stellungBeeinflusst := .nein, kraftGesetzesEinzubeziehen := false, nurAnregung := .ja }
      = .ausgeschlossen := by
  cases a <;> cases b <;> rfl

theorem parteistellung_materiell (a b : Bool) (n : Wertung) :
    parteistellung { antragsteller := a, alsParteiBezeichnet := b, stellungBeeinflusst := .ja, kraftGesetzesEinzubeziehen := false, nurAnregung := n } = .besteht ∧
    parteistellung { antragsteller := a, alsParteiBezeichnet := b, stellungBeeinflusst := .nein, kraftGesetzesEinzubeziehen := true, nurAnregung := n } = .besteht := by
  cases n <;> cases a <;> cases b <;> exact ⟨rfl, rfl⟩

theorem parteistellung_sonst :
    parteistellung { antragsteller := false, alsParteiBezeichnet := false, stellungBeeinflusst := .nein, kraftGesetzesEinzubeziehen := false, nurAnregung := .nein } = .ausgeschlossen ∧
    parteistellung { antragsteller := false, alsParteiBezeichnet := false, stellungBeeinflusst := .offen, kraftGesetzesEinzubeziehen := false, nurAnregung := .nein } = .offen ∧
    parteistellung { antragsteller := true, alsParteiBezeichnet := false, stellungBeeinflusst := .nein, kraftGesetzesEinzubeziehen := false, nurAnregung := .nein } = .besteht := by decide

theorem verfahrensfaehig_beispiele :
    verfahrensfaehig (musterLage .ja) = .besteht ∧ verfahrensfaehig (musterLage .nein) = .ausgeschlossen ∧
    verfahrensfaehig (musterLage .offen) = .offen := by decide

theorem wirktFuerAndere_beispiele :
    wirktFuerAndere .nein = .ausgeschlossen ∧ wirktFuerAndere .ja = .offen ∧ wirktFuerAndere .offen = .offen := by decide

theorem frageZulaessig_beispiele :
    frageZulaessig .unmittelbar false .nein = .ausgeschlossen ∧ frageZulaessig .unmittelbar true .nein = .besteht ∧
    frageZulaessig .durchDasGericht false .nein = .besteht ∧ frageZulaessig .durchDasGericht false .ja = .ausgeschlossen ∧
    frageZulaessig .durchDasGericht false .offen = .offen := by decide

end AustrianLawLean.AussStrG.Parteien
