import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Strafzeit
import AustrianLawLean.StVG.Vollzugsgericht

/-!
# Formen der Unterbringung, Einzelhaft und getrennte Anhaltung (§§ 123 bis 129 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 123 (`NOR12028285`), § 124 (`NOR12037139`), § 125 (`NOR12037140`), § 127 (`NOR40281234`), seit 1. November 2026, davor `NOR12037142`, § 128 (`NOR12037143`), § 129 (`NOR12037144`).

§ 127 Abs 2 wurde zum 1. November 2026 neu gefasst (Aufenthalt im Freien und Krankenbetreuung statt Bewegung im Freien), Abs 2a ist neu (§ 181 Abs 34). Der ältere Wortlaut ist ab 1. Jänner 2011 gelesen; davor gibt das Modul zu § 127 Abs 2 und 2a keine Antwort. Die anderen Bestimmungen nennt das RIS in der gelesenen Fassung; ältere Wortlaute wurden nicht gelesen.

Zitate:
* **§ 123 StVG:**
  * § 123: „Innerhalb des durch die Bestimmungen dieses Bundesgesetzes geschaffenen Rahmens sind unterschiedliche Formen des Strafvollzuges zu entwickeln, die geeignet sind, die Erreichung der Zwecke des Strafvollzuges (§ 20) zu fördern.“
* **§ 124 StVG:**
  * § 124 Abs 1 Satz 1: „Die Strafgefangenen sind bei Tag so lange wie möglich in Gemeinschaft mit anderen, während der Zeit der Nachtruhe möglichst einzeln unterzubringen.“
  * § 124 Abs 1 Satz 2: „Soweit es nach der Art des Vollzuges und den sonstigen Umständen zweckmäßig ist, hat die Unterbringung in Wohngruppen oder sonst ohne Verschließung der Haft- oder Aufenthaltsräume bei Tag zu erfolgen.“
  * § 124 Abs 2: „Insbesondere bei der Bildung von Wohn-, Arbeits- und Freizeitgruppen der Strafgefangenen ist darauf Rücksicht zu nehmen, daß möglichst ein schädlicher Einfluß auf oder durch Mitgefangene vermieden und ein nützlicher Einfluß gefördert wird.“
  * § 124 Abs 3: „Von der Unterbringung eines Strafgefangenen in Gemeinschaft mit anderen bei Tag ist abzusehen, soweit das aus gesundheitlichen Gründen oder sonst zur Erreichung der Zwecke des Strafvollzuges (§ 20) um seiner selbst oder um seiner Mitgefangenen willen notwendig ist.“
  * § 124 Abs 4 Satz 1: „Von der Einzelunterbringung Strafgefangener bei Nacht darf nur abgesehen werden, soweit die Einrichtungen der Anstalt eine solche nicht zulassen, organisatorische Gründe entgegenstehen oder wenn der Strafgefangene die Unterbringung in Gemeinschaft mit anderen wünscht.“
  * § 124 Abs 4 Satz 2: „Die Einzelunterbringung bei Nacht hat jedoch zu unterbleiben, soweit durch sie eine Gefährdung des körperlichen oder geistigen Zustandes des Strafgefangenen zu besorgen wäre.“
  * § 124 Abs 5: „Die Bestimmungen der §§ 103, 114 und 116 Abs. 2 bleiben unberührt.“
* **§ 125 StVG:**
  * § 125 Abs 1: „Ist ein Strafgefangener, aus welchem Grund immer, bei Tag und bei Nacht einzeln untergebracht (Einzelhaft), so muß er, soweit er keine Besuche erhält (§ 93), mindestens einmal täglich von einem geeigneten Vollzugsbediensteten aufgesucht werden.“
  * § 125 Abs 2 Satz 1: „Über vier Wochen hinaus darf ein Strafgefangener gegen seinen Willen ununterbrochen in Einzelhaft nur auf Anordnung des Vollzugsgerichtes angehalten werden, das hierüber auf Antrag des Anstaltsleiters zu entscheiden hat (§ 16 Abs. 2 Z 7).“
  * § 125 Abs 2 Satz 2: „Ordnet das Vollzugsgericht die Aufrechterhaltung der Einzelhaft an, so hat es zugleich die Dauer der Aufrechterhaltung zu bestimmen.“
  * § 125 Abs 2 Satz 3: „Über sechs Monate hinaus darf ein Strafgefangener nur auf sein Verlangen und nur mit Zustimmung des Anstaltsarztes ununterbrochen in Einzelhaft angehalten werden.“
* **§ 127 StVG:**
  * § 127 Abs 1: „Strafgefangene, die zum ersten Mal eine Freiheitsstrafe verbüßen, sind getrennt von Strafgefangenen anzuhalten, bei denen dies nicht der Fall ist; bei Strafgefangenen, deren Strafzeit drei Jahre übersteigt, kann mit ihrer Zustimmung von einer solchen Trennung abgesehen werden.“
  * § 127 Abs 2 Satz 1: „Beim Aufenthalt im Freien, bei der Arbeit, beim Gottesdienst, bei Veranstaltungen und bei der Krankenbetreuung ist von der Trennung nach Abs. 1 abzusehen, soweit diese nach den zur Verfügung stehenden Einrichtungen nicht möglich ist.“
  * § 127 Abs 2 Satz 2: „Das Gleiche gilt im Fall der Anhaltung im gelockerten Vollzug.“
  * § 127 Abs 2a: „In den Fällen des § 57 Abs. 1 und § 58 kann von der Trennung nach Abs. 1 abgesehen werden, soweit die erzieherische Betreuung und Beschäftigung der Strafgefangenen in der Freizeit unter Beaufsichtigung stattfinden und eine schädliche Beeinflussung der Insassen untereinander nicht zu erwarten ist.“
  * § 127 Abs 3: „Strafgefangene im Erstvollzug sind, soweit sie dessen bedürfen, in vermehrtem Ausmaß erzieherisch (§ 56) zu betreuen.“
  * § 127 Abs 4: „Strafgefangene, die bereits eine oder mehrere Freiheitsstrafen verbüßt haben, können in den Erstvollzug aufgenommen werden, wenn das nach der Art der strafbaren Handlungen, derentwegen sie verurteilt wurden, vertretbar erscheint und wenn dadurch die Erreichung der erzieherischen Zwecke des Strafvollzuges gefördert wird.“
  * § 127 Abs 5: „Strafgefangene, von denen ein schädlicher Einfluß auf Mitgefangene zu befürchten ist, sind in den Erstvollzug nicht aufzunehmen.“
* **§ 128 StVG:**
  * § 128 Abs 1 Satz 1: „Strafgefangene, die ausschließlich oder überwiegend wegen fahrlässig begangener strafbarer Handlungen oder wegen Begehung einer mit Strafe bedrohten Handlung im Zustand voller Berauschung (§ 287 des Strafgesetzbuches) in bezug auf eine fahrlässig begangene Handlung oder Unterlassung verurteilt worden sind, sind getrennt von Strafgefangenen anzuhalten, bei denen dies nicht der Fall ist.“
  * § 128 Abs 1 Satz 2: „§ 127 Abs. 2 gilt dem Sinne nach.“
  * § 128 Abs 2: „Für Strafgefangene, die wegen fahrlässig begangener strafbarer Handlungen gegen Leib oder Leben oder wegen Begehung einer mit Strafe bedrohten Handlung im Zustand voller Berauschung (§ 287 des Strafgesetzbuches) in bezug auf solche Handlungen oder Unterlassungen verurteilt worden sind, ist, soweit dies den Grundsätzen einer sparsamen, wirtschaftlichen und zweckmäßigen Verwaltung nicht widerspricht, ein Unterricht über die Verhütung von Unfällen und über Erste Hilfe abzuhalten.“
  * § 128 Abs 3: „Auf Strafgefangene, die bereits früher zweimal oder öfter wegen vorsätzlich begangener strafbarer Handlungen schuldig erkannt worden sind oder von denen sonst ein schädlicher Einfluß auf Mitgefangene zu befürchten ist, sind die vorstehenden Bestimmungen nicht anzuwenden.“
* **§ 129 StVG:**
  * § 129 Satz 1: „Strafgefangene, die sich wegen psychischer Besonderheiten nicht für den allgemeinen Strafvollzug eignen, sind unbeschadet des § 133 getrennt von anderen Strafgefangenen zu verwahren und entsprechend ihrem Zustand zu betreuen.“
  * § 129 Satz 2: „§ 127 Abs. 2 gilt dem Sinne nach.“
  * § 129 Satz 3: „Würde die Durchführung des Strafvollzuges auf die regelmäßige Art einem solchen Strafgefangenen schaden, so hat der Anstaltsleiter die der Eigenart des Strafgefangenen angepaßten Abweichungen von den Vorschriften dieses Bundesgesetzes anzuordnen.“
  * § 129 Satz 4: „Dabei dürfen jedoch die den Strafgefangenen eingeräumten Rechte nicht beeinträchtigt werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. und 24. Dezember 2026 (RIS). Rechtssätze: Justiz §§ 123 bis 128 je 0 Treffer, § 129 1 Treffer; VwGH zu §§ 124 und 125 je 5, VfGH 1 zu § 124, 0 zu § 125. Entscheidungstexte zu ‚§ 125 StVG‘: Justiz 3, VwGH 3, VfGH 0 Treffer; zu den anderen Bestimmungen nicht durchsucht. Gelesen:
* **§ 125, VwGH 92/01/0554 (16. September 1992):** Die Beschwerde gegen die mündliche Anordnung, die Einzelhaft fortzusetzen, wurde zurückgewiesen (kein Bescheid); für die Regeln hier folgt daraus nichts.
* **§ 125 mit § 103 Abs 2 Z 1a, OLG Wien 32Bs249/23m (26. Februar 2024):** Ein Beschluss über eine Einzelhaft wurde aufgehoben und zurückverwiesen; über Einzelhaft gegen den Willen für mehr als vier Wochen entscheidet danach das Vollzugsgericht (§ 16 Abs 1 und 2 Z 7).
* **§ 124 Abs 1 und 4, VwGH 2009/06/0083 (ECLI:AT:VWGH:2010:2009060083.X02):** Ein Recht auf Einzelunterbringung bei Nacht besteht »nur im Rahmen der bestehenden Einrichtungen der Justizanstalt und ihrer organisatorischen Möglichkeiten«.
* **§ 124 Abs 3, VwGH 2009/06/0083 (ECLI:AT:VWGH:2010:2009060083.X01):** Ruhe für Studium und Dissertation ist kein Grund für die Einzelunterbringung bei Tag.
* **§ 124 Abs 1, VwGH 2007/06/0069:** Gemeinschaft heißt jedenfalls zwei weitere Gefangene; auch solche unter einer Sicherheitsmaßnahme zählen als andere (nicht gerechnet).
* **§ 125, VwGH 2009/06/0207:** Die Einzelhaft schränkt stärker ein als die Maßnahme nach § 103 Abs 2 Z 1a StVG mit zwei Stunden Gemeinschaft (nicht gerechnet).
* **§ 125, VwGH 84/12/0017 (zur früheren Fassung, die noch einen Abs 4 hatte):** Kumulierte Einzelhaft aus verschiedenen Gründen über vier Wochen war ohne Anordnung des Vollzugsgerichts unzulässig. Der heutige § 125 hat keinen Abs 4; nicht als Regel übernommen.
* **§ 129, OGH RS0135211:** »Die Bestimmungen über die getrennte Anhaltung und Verwahrung bestimmter Gefangener nach den §§ 185 Abs 1 StPO und 129 StVG bezwecken keinen Schutz eines Justizwacheorgans vor Verletzungen durch einen Häftling, der entgegen diesen Normen nicht gesondert angehalten oder verwahrt wurde.« (Haftungsfrage, nicht gerechnet).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Grenztage der Einzelhaft (§ 125 Abs 2):** Ob der Beginntag mitzählt, sagt der Text nicht. Das Modell rechnet beide Zählungen und gibt nur bei Übereinstimmung ein Ergebnis, sonst ‚offen‘.
* **§ 127 Abs 2 Satz 2:** ‚Das Gleiche gilt‘ kann heißen, dass auch im gelockerten Vollzug nur abgesehen wird, soweit die Trennung nach den Einrichtungen nicht möglich ist, oder dass dann allgemein abgesehen wird. Das Modell gibt im zweiten Fall ‚offen‘ aus.

## Befunde

* **Einzelhaft hat zwei Grenzen (`stvgEinzelhaftGrenzen`):** Gegen den Willen braucht es über vier Wochen eine Anordnung des Vollzugsgerichts; über sechs Monate nur mit Verlangen und Zustimmung des Anstaltsarztes.
* **Erstvollzug (`stvgErstvollzugTrennung`):** Bei einer Strafzeit über drei Jahre kann mit Zustimmung von der Trennung abgesehen werden; andere Gründe regeln Abs 2 und 4.

**Annahmen:** Tatfragen sind Eingaben. Die Zuständigkeit des Vollzugsgerichts für die Einzelhaft rechnet `StVG.Vollzugsgericht.gerichtBeiEinzelhaft` (mehr als 28 Tage). Die Tageszählung beginnt am 1. Jänner 2000; für frühere Daten gibt es keine Antwort. ‚Ausgeschlossen‘ gibt das Modul nur aus, wo der Text verbietet oder begrenzt; ordnet ein Satz etwas nur an oder räumt er es ein, ist der andere Fall ‚nicht geregelt‘.

## Nicht modelliert

* @nicht-modelliert p123/t1: Programmsatz (unterschiedliche Vollzugsformen entwickeln); keine Rechtsfolge im Einzelfall
* @nicht-modelliert p124/abs2: Abwägungsgebot bei der Gruppenbildung (‚möglichst‘); keine Voraussetzung und keine Rechtsfolge
* @nicht-modelliert p124/abs5: Vorbehalt zugunsten der §§ 103, 114 und 116 Abs 2, die anderswo stehen (`StVG.Sicherheitsmassnahmen`, `StVG.Ordnungsstrafen`)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 123 bis 129 StVG (Unterbringung bei Tag und Nacht, Einzelhaft, Erstvollzug und Trennung), VwGH zu §§ 124, 125 | `stvgNachtunterbringung`, `stvgEinzelhaftGrenzen`, `stvgErstvollzugTrennung`, `stvgFahrlaessigTrennung`

namespace AustrianLawLean.StVG.Unterbringungsformen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Geltung
open AustrianLawLean.StVG.Strafzeit (Strafzeit)
open AustrianLawLean.StVG.Vollzugsgericht (gerichtBeiEinzelhaft)

/-! ## § 124 -/

/-- § 124 Abs 1 Satz 1 und Abs 3: Bei Tag gilt Gemeinschaft, außer soweit aus gesundheitlichen Gründen oder sonst zur Erreichung der Vollzugszwecke davon abzusehen ist
    (dann ‚besteht‘: die Pflicht zum Absehen).
@key p124/abs1/satz1
@key p124/abs3 -/
def vonGemeinschaftBeiTagAbsehen (gesundheitlichNotwendig zuVollzugszweckenNotwendig : Wertung) : Folge :=
  Folge.angeordnet (Wertung.oder gesundheitlichNotwendig zuVollzugszweckenNotwendig)

/-- § 124 Abs 1 Satz 2: Bei Tag in Wohngruppen oder sonst ohne Verschließung der Räume, soweit zweckmäßig.
@key p124/abs1/satz2 -/
def wohngruppeBeiTag (zweckmaessig : Wertung) : Folge := Folge.angeordnet zweckmaessig

/-- Die Unterbringung während der Nachtruhe nach § 124 Abs 1 und 4. -/
inductive Nachtunterbringung where
  /-- Einzeln unterzubringen. -/
  | einzeln
  /-- Die Einzelunterbringung hat zu unterbleiben (Gefährdung). -/
  | einzelunterbringungUnterbleibt
  /-- Von der Einzelunterbringung darf abgesehen werden. -/
  | absehenErlaubt
  /-- Eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 124 Abs 4 (mit Abs 1 Satz 1): Einzeln, soweit nicht die Einrichtungen keine Einzelunterbringung zulassen, organisatorische Gründe entgegenstehen oder der
    Gefangene Gemeinschaft wünscht (dann darf abgesehen werden); droht durch die Einzelunterbringung eine Gefährdung, hat sie zu unterbleiben.
@key p124/abs4/satz1
@key p124/abs4/satz2 -/
def beiNacht (einrichtungenLassenEinzelnNichtZu organisatorischeGruendeEntgegen wuenschtGemeinschaft gefaehrdungDurchEinzelunterbringung : Wertung) : Nachtunterbringung :=
  match gefaehrdungDurchEinzelunterbringung with
  | .ja => .einzelunterbringungUnterbleibt
  | .offen => .offen
  | .nein =>
    match Wertung.oder einrichtungenLassenEinzelnNichtZu (Wertung.oder organisatorischeGruendeEntgegen wuenschtGemeinschaft) with
    | .ja => .absehenErlaubt
    | .nein => .einzeln
    | .offen => .offen

/-! ## § 125: Einzelhaft -/

/-- § 125 Abs 1: Wer in Einzelhaft ist (bei Tag und Nacht einzeln), muss, soweit er keine Besuche erhält, mindestens einmal täglich aufgesucht werden.
@key p125/abs1 -/
def taeglichAufsuchen (beiTagEinzeln beiNachtEinzeln erhaeltBesuch : Bool) : Folge :=
  Folge.angeordnet (Wertung.ofBool (beiTagEinzeln && beiNachtEinzeln && !erhaeltBesuch))

/-- Die Einzelhaft dauert am Tag `tag` über vier Wochen hinaus? Beide Zählungen (mit und ohne den Beginntag) über `gerichtBeiEinzelhaft`; stimmen sie nicht überein, offen. -/
def ueberVierWochen (beginn tag : Datum) : Option Wertung :=
  if !tageRechenbar [beginn, tag] then none
  else
    let d := Datum.toTag tag - Datum.toTag beginn
    some (if gerichtBeiEinzelhaft d true then .ja else if gerichtBeiEinzelhaft (d + 1) true then .offen else .nein)

/-- Die Einzelhaft dauert über sechs Monate hinaus? Am selben Tag des sechsten Folgemonats offen (Zählung). -/
def ueberSechsMonate (beginn tag : Datum) : Wertung :=
  if Datum.lt (beginn.plusMonate 6) tag then .ja else if Datum.lt tag (beginn.plusMonate 6) then .nein else .offen

/-- § 125 Abs 2 Satz 1 und 3: Darf ununterbrochene Einzelhaft an diesem Tag fortgesetzt werden? Über sechs Monate nur auf Verlangen und mit Zustimmung des Anstaltsarztes;
    gegen den Willen über vier Wochen nur auf Anordnung des Vollzugsgerichts, soweit deren Dauer reicht. ‚nichtAusgeschlossen‘ heißt: diese Grenzen stehen nicht entgegen.
@key p125/abs2/satz1
@key p125/abs2/satz3 -/
def fortsetzungZulaessig (beginn tag : Datum) (gegenWillen verlangtSelbst anstaltsarztStimmtZu : Bool) (anordnungBis : Option Datum) : Option Folge :=
  (ueberVierWochen beginn tag).map fun ueber =>
  let sechs := Wertung.und (ueberSechsMonate beginn tag) (Wertung.ofBool (!(verlangtSelbst && anstaltsarztStimmtZu && !gegenWillen)))
  let gedeckt := match anordnungBis with
    | some bis => Datum.le tag bis
    | none => false
  let vier := Wertung.und ueber (Wertung.ofBool (gegenWillen && !gedeckt))
  match Wertung.oder sechs vier with
  | .ja => .ausgeschlossen
  | .nein => .nichtAusgeschlossen
  | .offen => .offen

/-- § 125 Abs 2 Satz 1: Über die Anordnung entscheidet das Vollzugsgericht auf Antrag des Anstaltsleiters.
@key p125/abs2/satz1 -/
def anordnungDurchVollzugsgericht (antragDesAnstaltsleiters : Bool) : Folge := Folge.angeordnet (Wertung.ofBool antragDesAnstaltsleiters)

/-- § 125 Abs 2 Satz 2: Ordnet das Gericht die Aufrechterhaltung an, hat es zugleich die Dauer zu bestimmen.
@key p125/abs2/satz2 -/
def dauerBestimmen (aufrechterhaltungAngeordnet : Bool) : Folge := Folge.angeordnet (Wertung.ofBool aufrechterhaltungAngeordnet)

/-! ## § 127: Erstvollzug -/

/-- Tätigkeiten des § 127 Abs 2 Satz 1. -/
inductive Anlass where
  | aufenthaltImFreien
  | arbeit
  | gottesdienst
  | veranstaltung
  | krankenbetreuung
  | andererAnlass
  deriving DecidableEq, Repr

/-- Die älteste gelesene Fassung des § 127 (1. Jänner 2011). -/
def standP127 : Datum := ⟨2011, 1, 1⟩

/-- § 127 Abs 1: Erstverbüßer sind von anderen getrennt anzuhalten.
@key p127/abs1 -/
def getrenntErstvollzug (erstmaligeFreiheitsstrafe mitGefangenemDerNichtErstmaligVerbuesst : Bool) : Folge :=
  Folge.angeordnet (Wertung.ofBool (erstmaligeFreiheitsstrafe && mitGefangenemDerNichtErstmaligVerbuesst))

/-- § 127 Abs 1 zweiter Halbsatz: Bei Strafzeit über drei Jahren kann mit Zustimmung von der Trennung abgesehen werden (‚besteht‘: Befugnis).
@key p127/abs1 -/
def absehenVonTrennungBeiLangerStrafe (strafzeit : Strafzeit) (zustimmung : Bool) : Folge :=
  Folge.angeordnet (Wertung.ofBool (strafzeit.uebersteigt 36 && zustimmung))

/-- § 127 Abs 2: Von der Trennung ist bei den genannten Anlässen abzusehen, soweit sie nach den Einrichtungen nicht möglich ist; bis 31. Oktober 2026 nannte Satz 1 die
    ‚Bewegung im Freien‘ und nicht die Krankenbetreuung.
@key p127/abs2/satz1 -/
def absehenBeiAnlass (tag : Datum) (a : Anlass) (trennungNachEinrichtungenMoeglich : Wertung) : Option Folge :=
  (fassung standP127 tag).map fun f =>
    match a, f with
    | .andererAnlass, _ => .nichtGeregelt
    | .krankenbetreuung, .alt => .nichtGeregelt
    | _, _ => Folge.angeordnet (Wertung.nicht trennungNachEinrichtungenMoeglich)

/-- § 127 Abs 2 Satz 2: Für den gelockerten Vollzug gilt das Gleiche. Ist die Trennung nicht möglich, ist abzusehen; ist sie möglich, ist offen, ob ‚das Gleiche‘ dann auch
    ein Absehen verlangt.
@key p127/abs2/satz2 -/
def absehenImGelockertenVollzug (tag : Datum) (gelockert : Bool) (trennungNachEinrichtungenMoeglich : Wertung) : Option Folge :=
  (fassung standP127 tag).map fun _ =>
    if !gelockert then .nichtGeregelt
    else match trennungNachEinrichtungenMoeglich with
      | .nein => .besteht
      | _ => .offen

/-- § 127 Abs 2a (seit 1. November 2026): In den Fällen des § 57 Abs 1 und des § 58 kann von der Trennung abgesehen werden, soweit die erzieherische Betreuung und
    Beschäftigung in der Freizeit beaufsichtigt ist und keine schädliche Beeinflussung zu erwarten ist. Davor gab es die Bestimmung nicht (‚nicht geregelt‘).
@key p127/abs2a -/
def absehenBeiFreizeitbetreuung (tag : Datum) (fallDesP57Abs1OderP58 : Bool) (unterBeaufsichtigung keineSchaedlicheBeeinflussungZuErwarten : Wertung) : Option Folge :=
  (fassung standP127 tag).map fun f =>
    match f with
    | .alt => .nichtGeregelt
    | .neu => Folge.angeordnet (Wertung.und (Wertung.ofBool fallDesP57Abs1OderP58) (Wertung.und unterBeaufsichtigung keineSchaedlicheBeeinflussungZuErwarten))

/-- § 127 Abs 3: Erstvollzugsgefangene sind vermehrt erzieherisch zu betreuen, soweit sie dessen bedürfen.
@key p127/abs3 -/
def vermehrtErzieherischBetreuen (imErstvollzug : Bool) (bedarf : Wertung) : Folge := Folge.angeordnet (Wertung.und (Wertung.ofBool imErstvollzug) bedarf)

/-- § 127 Abs 4 und 5: Vorbestrafte können in den Erstvollzug aufgenommen werden, wenn es nach den Taten vertretbar ist und den erzieherischen Zweck fördert; wer einen
    schädlichen Einfluss befürchten lässt, ist nicht aufzunehmen.
@key p127/abs4
@key p127/abs5 -/
def aufnahmeVorbestrafterInErstvollzug (hatBereitsVerbuesst : Bool) (vertretbar foerdertZweck schaedlicherEinflussZuBefuerchten : Wertung) : Folge :=
  match schaedlicherEinflussZuBefuerchten with
  | .ja => .ausgeschlossen
  | s =>
    if !hatBereitsVerbuesst then (match s with | .offen => .offen | _ => .nichtGeregelt)
    else Folge.wenn (Wertung.und (Wertung.nicht s) (Wertung.und vertretbar foerdertZweck))

/-! ## § 128: Fahrlässigkeit -/

/-- § 128 Abs 3: Die Bestimmungen der Abs 1 und 2 gelten nicht, wenn bereits zweimal oder öfter Schuldsprüche wegen Vorsatztaten ergingen oder sonst ein schädlicher Einfluss
    zu befürchten ist.
@key p128/abs3 -/
def fahrlaessigRegelnAusgeschlossen (frueherVorsatzSchuldsprueche : Nat) (schaedlicherEinfluss : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool (decide (2 ≤ frueherVorsatzSchuldsprueche))) schaedlicherEinfluss

/-- § 128 Abs 1 Satz 1 mit Abs 3: Getrennt anzuhalten ist, wer ausschließlich oder überwiegend wegen Fahrlässigkeit (auch im Rausch, § 287 StGB) verurteilt ist.
@key p128/abs1/satz1
@key p128/abs3 -/
def fahrlaessigGetrennt (ueberwiegendFahrlaessigOderRauschFahrlaessig : Bool) (frueherVorsatzSchuldsprueche : Nat) (schaedlicherEinfluss : Wertung) : Folge :=
  Folge.angeordnet (Wertung.und (Wertung.ofBool ueberwiegendFahrlaessigOderRauschFahrlaessig)
    (Wertung.nicht (fahrlaessigRegelnAusgeschlossen frueherVorsatzSchuldsprueche schaedlicherEinfluss)))

/-- § 128 Abs 1 Satz 2: § 127 Abs 2 gilt dem Sinne nach.
@key p128/abs1/satz2 -/
def fahrlaessigTrennungAbsehen (tag : Datum) (a : Anlass) (trennungNachEinrichtungenMoeglich : Wertung) : Option Folge :=
  absehenBeiAnlass tag a trennungNachEinrichtungenMoeglich

/-- § 128 Abs 2 mit Abs 3: Unterricht über Unfallverhütung und Erste Hilfe für wegen Fahrlässigkeit gegen Leib oder Leben Verurteilte, soweit mit sparsamer Verwaltung
    vereinbar.
@key p128/abs2 -/
def unfallverhuetungsUnterricht (fahrlaessigGegenLeibOderLeben : Bool) (verwaltungsgrundsaetzeWiderspruch : Wertung) (frueherVorsatzSchuldsprueche : Nat)
    (schaedlicherEinfluss : Wertung) : Folge :=
  Folge.angeordnet (Wertung.und (Wertung.ofBool fahrlaessigGegenLeibOderLeben)
    (Wertung.und (Wertung.nicht verwaltungsgrundsaetzeWiderspruch) (Wertung.nicht (fahrlaessigRegelnAusgeschlossen frueherVorsatzSchuldsprueche schaedlicherEinfluss))))

/-- § 128 Abs 1 Satz 2: ‚§ 127 Abs 2 gilt dem Sinne nach‘, also auch sein Satz 2 über den gelockerten Vollzug.
@key p128/abs1/satz2 -/
def fahrlaessigAbsehenImGelockertenVollzug (tag : Datum) (gelockert : Bool) (trennungNachEinrichtungenMoeglich : Wertung) : Option Folge :=
  absehenImGelockertenVollzug tag gelockert trennungNachEinrichtungenMoeglich

/-! ## § 129: psychische Besonderheiten -/

/-- § 129 Satz 1: Wer sich wegen psychischer Besonderheiten nicht für den allgemeinen Vollzug eignet, ist getrennt zu verwahren und entsprechend zu betreuen (unbeschadet § 133).
@key p129/t1/satz1 -/
def besondereVerwahrung (nichtFuerAllgemeinenVollzugGeeignet : Wertung) : Folge := Folge.angeordnet nichtFuerAllgemeinenVollzugGeeignet

/-- § 129 Satz 2: § 127 Abs 2 gilt dem Sinne nach.
@key p129/t1/satz2 -/
def besondereVerwahrungAbsehen (tag : Datum) (a : Anlass) (trennungNachEinrichtungenMoeglich : Wertung) : Option Folge :=
  absehenBeiAnlass tag a trennungNachEinrichtungenMoeglich

/-- § 129 Satz 2: ‚§ 127 Abs 2 gilt dem Sinne nach‘, also auch sein Satz 2 über den gelockerten Vollzug.
@key p129/t1/satz2 -/
def besondereVerwahrungAbsehenImGelockertenVollzug (tag : Datum) (gelockert : Bool) (trennungNachEinrichtungenMoeglich : Wertung) : Option Folge :=
  absehenImGelockertenVollzug tag gelockert trennungNachEinrichtungenMoeglich

/-- § 129 Satz 3 und 4: Würde der regelmäßige Vollzug schaden, ordnet der Anstaltsleiter angepasste Abweichungen an; eingeräumte Rechte dürfen nicht beeinträchtigt werden.
@key p129/t1/satz3
@key p129/t1/satz4 -/
def abweichungZulaessig (regelmaessigerVollzugWuerdeSchaden : Wertung) (beeintraechtigtEingeraeumteRechte : Bool) : Folge :=
  if beeintraechtigtEingeraeumteRechte then .ausgeschlossen else Folge.angeordnet regelmaessigerVollzugWuerdeSchaden

/-! ## Grenzfälle -/

/-- § 124: Tag und Nacht. -/
theorem stvgNachtunterbringung :
    vonGemeinschaftBeiTagAbsehen .ja .nein = .besteht ∧ vonGemeinschaftBeiTagAbsehen .nein .ja = .besteht
      ∧ vonGemeinschaftBeiTagAbsehen .nein .nein = .nichtGeregelt ∧ vonGemeinschaftBeiTagAbsehen .offen .nein = .offen
      ∧ wohngruppeBeiTag .ja = .besteht ∧ wohngruppeBeiTag .nein = .nichtGeregelt
      ∧ beiNacht .nein .nein .nein .nein = .einzeln ∧ beiNacht .ja .nein .nein .nein = .absehenErlaubt
      ∧ beiNacht .nein .ja .nein .nein = .absehenErlaubt ∧ beiNacht .nein .nein .ja .nein = .absehenErlaubt
      ∧ beiNacht .ja .ja .ja .ja = .einzelunterbringungUnterbleibt ∧ beiNacht .ja .ja .ja .offen = .offen
      ∧ beiNacht .offen .nein .nein .nein = .offen := by decide

/-- Einzelhaft: tägliches Aufsuchen und die Grenze von vier Wochen (Beginn 1. September 2026). -/
theorem stvgEinzelhaftVierWochen :
    taeglichAufsuchen true true false = .besteht ∧ taeglichAufsuchen true true true = .nichtGeregelt
      ∧ taeglichAufsuchen false true false = .nichtGeregelt ∧ taeglichAufsuchen true false false = .nichtGeregelt
      ∧ ueberVierWochen ⟨2026, 9, 1⟩ ⟨2026, 9, 28⟩ = some .nein ∧ ueberVierWochen ⟨2026, 9, 1⟩ ⟨2026, 9, 29⟩ = some .offen
      ∧ ueberVierWochen ⟨2026, 9, 1⟩ ⟨2026, 9, 30⟩ = some .ja
      ∧ fortsetzungZulaessig ⟨2026, 9, 1⟩ ⟨2026, 9, 28⟩ true false false none = some .nichtAusgeschlossen
      ∧ fortsetzungZulaessig ⟨2026, 9, 1⟩ ⟨2026, 9, 29⟩ true false false none = some .offen
      ∧ fortsetzungZulaessig ⟨2026, 9, 1⟩ ⟨2026, 10, 5⟩ true false false none = some .ausgeschlossen
      ∧ fortsetzungZulaessig ⟨2026, 9, 1⟩ ⟨2026, 10, 5⟩ true false false (some ⟨2026, 10, 5⟩) = some .nichtAusgeschlossen
      ∧ fortsetzungZulaessig ⟨2026, 9, 1⟩ ⟨2026, 10, 6⟩ true false false (some ⟨2026, 10, 5⟩) = some .ausgeschlossen
      ∧ fortsetzungZulaessig ⟨2026, 9, 1⟩ ⟨2026, 10, 5⟩ false false false none = some .nichtAusgeschlossen := by decide

/-- Einzelhaft über sechs Monate: nur auf Verlangen und mit Zustimmung des Anstaltsarztes, und nicht gegen den Willen. -/
theorem stvgEinzelhaftGrenzen :
    ueberSechsMonate ⟨2026, 1, 15⟩ ⟨2026, 7, 14⟩ = .nein ∧ ueberSechsMonate ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ = .offen
      ∧ ueberSechsMonate ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ = .ja
      ∧ fortsetzungZulaessig ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ false true true none = some .nichtAusgeschlossen
      ∧ fortsetzungZulaessig ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ false false true none = some .ausgeschlossen
      ∧ fortsetzungZulaessig ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ false true false none = some .ausgeschlossen
      ∧ fortsetzungZulaessig ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ true true true (some ⟨2026, 8, 1⟩) = some .ausgeschlossen
      ∧ fortsetzungZulaessig ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ false false false none = some .offen
      ∧ anordnungDurchVollzugsgericht true = .besteht ∧ anordnungDurchVollzugsgericht false = .nichtGeregelt
      ∧ dauerBestimmen true = .besteht ∧ dauerBestimmen false = .nichtGeregelt := by decide

/-- Erstvollzug: Trennung, Zustimmung bei Strafzeit über drei Jahre, Aufnahme Vorbestrafter. -/
theorem stvgErstvollzugTrennung :
    getrenntErstvollzug true true = .besteht ∧ getrenntErstvollzug true false = .nichtGeregelt ∧ getrenntErstvollzug false true = .nichtGeregelt
      ∧ absehenVonTrennungBeiLangerStrafe ⟨36, 0⟩ true = .nichtGeregelt ∧ absehenVonTrennungBeiLangerStrafe ⟨36, 1⟩ true = .besteht
      ∧ absehenVonTrennungBeiLangerStrafe ⟨48, 0⟩ false = .nichtGeregelt
      ∧ aufnahmeVorbestrafterInErstvollzug true .ja .ja .nein = .besteht ∧ aufnahmeVorbestrafterInErstvollzug true .nein .ja .nein = .ausgeschlossen
      ∧ aufnahmeVorbestrafterInErstvollzug true .ja .nein .nein = .ausgeschlossen ∧ aufnahmeVorbestrafterInErstvollzug true .ja .ja .ja = .ausgeschlossen
      ∧ aufnahmeVorbestrafterInErstvollzug true .ja .ja .offen = .offen ∧ aufnahmeVorbestrafterInErstvollzug false .ja .ja .nein = .nichtGeregelt
      ∧ aufnahmeVorbestrafterInErstvollzug false .ja .ja .offen = .offen ∧ aufnahmeVorbestrafterInErstvollzug false .ja .ja .ja = .ausgeschlossen
      ∧ vermehrtErzieherischBetreuen true .ja = .besteht ∧ vermehrtErzieherischBetreuen false .ja = .nichtGeregelt := by decide

/-- § 127 Abs 2 und 2a: Wortlaut vor und ab dem 1. November 2026. -/
theorem stvgTrennungAnlaesse :
    absehenBeiAnlass ⟨2026, 11, 1⟩ .krankenbetreuung .nein = some .besteht ∧ absehenBeiAnlass ⟨2026, 10, 31⟩ .krankenbetreuung .nein = some .nichtGeregelt
      ∧ absehenBeiAnlass ⟨2026, 10, 31⟩ .arbeit .nein = some .besteht ∧ absehenBeiAnlass ⟨2026, 11, 1⟩ .arbeit .ja = some .nichtGeregelt
      ∧ absehenBeiAnlass ⟨2026, 11, 1⟩ .andererAnlass .nein = some .nichtGeregelt ∧ absehenBeiAnlass ⟨2010, 12, 31⟩ .arbeit .nein = none
      ∧ absehenImGelockertenVollzug ⟨2026, 12, 23⟩ true .nein = some .besteht ∧ absehenImGelockertenVollzug ⟨2026, 12, 23⟩ true .ja = some .offen
      ∧ absehenImGelockertenVollzug ⟨2026, 12, 23⟩ false .nein = some .nichtGeregelt ∧ absehenImGelockertenVollzug ⟨2010, 12, 31⟩ true .nein = none
      ∧ absehenBeiFreizeitbetreuung ⟨2026, 11, 1⟩ true .ja .ja = some .besteht ∧ absehenBeiFreizeitbetreuung ⟨2026, 11, 1⟩ false .ja .ja = some .nichtGeregelt
      ∧ absehenBeiFreizeitbetreuung ⟨2026, 11, 1⟩ true .nein .ja = some .nichtGeregelt ∧ absehenBeiFreizeitbetreuung ⟨2026, 11, 1⟩ true .ja .nein = some .nichtGeregelt
      ∧ absehenBeiFreizeitbetreuung ⟨2026, 10, 31⟩ true .ja .ja = some .nichtGeregelt ∧ absehenBeiFreizeitbetreuung ⟨2010, 12, 31⟩ true .ja .ja = none := by
  decide

/-- § 128: Ausschluss ab zwei früheren Vorsatzschuldsprüchen oder schädlichem Einfluss; Unterricht. -/
theorem stvgFahrlaessigTrennung :
    fahrlaessigGetrennt true 1 .nein = .besteht ∧ fahrlaessigGetrennt true 2 .nein = .nichtGeregelt ∧ fahrlaessigGetrennt true 0 .ja = .nichtGeregelt
      ∧ fahrlaessigGetrennt false 0 .nein = .nichtGeregelt ∧ fahrlaessigGetrennt true 0 .offen = .offen
      ∧ fahrlaessigTrennungAbsehen ⟨2026, 12, 23⟩ .arbeit .nein = some .besteht
      ∧ unfallverhuetungsUnterricht true .nein 1 .nein = .besteht ∧ unfallverhuetungsUnterricht true .ja 0 .nein = .nichtGeregelt
      ∧ unfallverhuetungsUnterricht false .nein 0 .nein = .nichtGeregelt ∧ unfallverhuetungsUnterricht true .nein 2 .nein = .nichtGeregelt := by decide

/-- § 129: Verwahrung und Abweichungen ohne Eingriff in Rechte. -/
theorem stvgPsychischeBesonderheiten :
    besondereVerwahrung .ja = .besteht ∧ besondereVerwahrung .nein = .nichtGeregelt ∧ besondereVerwahrung .offen = .offen
      ∧ besondereVerwahrungAbsehen ⟨2026, 12, 23⟩ .arbeit .nein = some .besteht
      ∧ abweichungZulaessig .ja false = .besteht ∧ abweichungZulaessig .ja true = .ausgeschlossen ∧ abweichungZulaessig .nein false = .nichtGeregelt := by decide

/-- Der erste gelesene Tag des § 127. -/
theorem stvgTrennungErsterTag :
    absehenBeiAnlass ⟨2011, 1, 1⟩ .arbeit .nein = some .besteht := by decide

/-- § 128 Abs 1 Satz 2 und § 129 Satz 2: Auch der gelockerte Vollzug (§ 127 Abs 2 Satz 2) gilt sinngemäß. -/
theorem stvgGelockerterVollzugSinngemaess :
    fahrlaessigAbsehenImGelockertenVollzug ⟨2026, 12, 23⟩ true .nein = some .besteht
      ∧ fahrlaessigAbsehenImGelockertenVollzug ⟨2026, 12, 23⟩ true .ja = some .offen
      ∧ fahrlaessigAbsehenImGelockertenVollzug ⟨2026, 12, 23⟩ false .nein = some .nichtGeregelt
      ∧ fahrlaessigAbsehenImGelockertenVollzug ⟨2010, 12, 31⟩ true .nein = none
      ∧ besondereVerwahrungAbsehenImGelockertenVollzug ⟨2026, 12, 23⟩ true .nein = some .besteht
      ∧ besondereVerwahrungAbsehenImGelockertenVollzug ⟨2026, 12, 23⟩ false .nein = some .nichtGeregelt
      ∧ besondereVerwahrungAbsehenImGelockertenVollzug ⟨2010, 12, 31⟩ true .nein = none := by decide

/-- Einzelhaft vor dem 1. Jänner 2000: keine Antwort; ab diesem Tag wieder. -/
theorem stvgEinzelhaftVorZweitausend :
    ueberVierWochen ⟨1999, 12, 1⟩ ⟨2000, 1, 5⟩ = none ∧ fortsetzungZulaessig ⟨1999, 12, 1⟩ ⟨2000, 1, 5⟩ true false false none = none
      ∧ fortsetzungZulaessig ⟨2000, 1, 1⟩ ⟨2000, 2, 5⟩ true false false none = some .ausgeschlossen
      ∧ ueberVierWochen ⟨2000, 1, 1⟩ ⟨1999, 12, 31⟩ = none := by decide

end AustrianLawLean.StVG.Unterbringungsformen
