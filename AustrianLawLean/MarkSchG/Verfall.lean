import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Verfall: Nichtbenutzung, Gattungsbezeichnung, Irreführung, Wirkung der Löschung (§§ 33a bis 34a MSchG)

Wann eine Marke wegen Verfalls (Nichtbenutzung, Gebrauch als Gattungsbezeichnung, Irreführung) gelöscht werden kann, ab wann die
fünfjährige Schonfrist läuft und ab wann eine Löschung wirkt. Die Nichtbenutzung in Monaten und die Bösgläubigkeit (§ 34) rechnet
`Schutz` schon; hier stehen die Grenztage nach dem Datum.

Fassung: RIS, geltende Fassung vom 31. Dezember 2026, CC BY 4.0, MSchG (Gesetzesnummer `10002180`): § 33a (`NOR40209579`), § 33b (`NOR40209580`), § 33c (`NOR40209581`), § 34 (`NOR40209582`), § 34a (`NOR40209598`).

Zitate:
* **§ 33a MSchG:**
  * § 33a Abs 1: „Jedermann kann die Löschung einer im Inland registrierten oder gemäß § 2 Abs. 2 in Österreich Schutz genießenden Marke beantragen, soweit diese für die Waren oder Dienstleistungen, für die sie eingetragen ist, innerhalb der letzten fünf Jahre vor dem Tag der Antragstellung im Inland weder vom Markeninhaber noch mit dessen Zustimmung von einem Dritten ernsthaft kennzeichenmäßig im Sinne des § 10a benutzt wurde, es sei denn, dass der Markeninhaber die Nichtbenutzung rechtfertigen kann.“
  * § 33a Abs 1a: „Ein Antrag gemäß Abs. 1 kann bei einer im Inland registrierten Marke, wenn kein Widerspruch erfolgt ist, frühestens fünf Jahre nach dem Ende der Widerspruchsfrist gemäß § 29a Abs. 1 oder nach rechtskräftiger Entscheidung eines Widerspruchsverfahrens oder dessen Beendigung nach § 29b Abs. 6 oder § 29c Abs. 3 2. Satz für die jeweils betreffenden Waren und Dienstleistungen eingebracht werden.“
  * § 33a Abs 1b Satz 1: „Bei einer gemäß § 2 Abs. 2 in Österreich Schutz genießenden Marke kann, wenn kein Widerspruch erfolgt ist, ein Antrag gemäß Abs. 1 frühestens fünf Jahre ab dem Zeitpunkt eingereicht werden, zu dem die Frist des Art. 5 Abs. 2 des Protokolls zum Madrider Markenabkommen zur Mitteilung einer Schutzverweigerung ungenützt verstrichen ist.“
  * § 33a Abs 1b Satz 2: „Wenn eine vorläufige Schutzverweigerung ergangen ist, kann der Antrag gemäß Abs. 1 frühestens fünf Jahre nach dem Tag der Rechtskraft einer Entscheidung über die Schutzzulassung gemäß Regel 18 ter Abs. 2 der Gemeinsamen Ausführungsordnung zum Madrider Abkommen über die internationale Registrierung von Marken und zum Protokoll zu diesem Abkommen, BGBl. III Nr. 109/1997, unabhängig davon, ob das Verfahren auf absolute Schutzverweigerungsgründe oder auf einen Widerspruch gestützt war, oder eine Beendigung nach § 29b Abs. 6 oder § 29c Abs. 3 2. Satz vorliegt, für die jeweils betreffenden Waren und Dienstleistungen eingebracht werden.“
  * § 33a Abs 2: „Soweit Marken infolge gesetzlicher Beschränkungen des Verkehrs mit den Waren oder Dienstleistungen, für die sie eingetragen sind, nicht benutzt wurden, unterliegen sie der Löschung gemäß Abs. 1 nur dann nicht, wenn wegen der ernsthaften Benutzung des Zeichens im Ausland oder aufgrund anderer berücksichtigungswürdiger Umstände ein schutzwürdiges Interesse am Markenschutz in Österreich anzuerkennen ist.“
  * § 33a Abs 3: „Eine erstmalige oder wiederaufgenommene Benutzung nach einem ununterbrochenen Zeitraum der Nichtbenutzung von fünf Jahren, die innerhalb von drei Monaten vor einem Löschungsantrag gemäß Abs. 1 erfolgt ist, bleibt unberücksichtigt, wenn die Vorbereitungen für diese Benutzung erst stattgefunden haben, nachdem der Markeninhaber Kenntnis davon erlangt hat, dass der Löschungsantrag gestellt werden könnte.“
  * § 33a Abs 4 Satz 1: „Als Benutzung einer Marke gilt auch:“
  * § 33a Abs 4 Z 1: „die Benutzung der Marke in einer Form, die von der Eintragung nur in Bestandteilen abweicht, ohne dass dadurch die Unterscheidungskraft der Marke beeinflusst wird, unabhängig davon, ob die Marke in der benutzten Form auch auf den Namen des Inhabers eingetragen ist;“
  * § 33a Abs 4 Z 2: „das Anbringen der Marke auf Waren oder deren Verpackung ausschließlich für den Export.“
  * § 33a Abs 5: „Die Benutzung ist vom Markeninhaber nachzuweisen.“
* **§ 33b MSchG:**
  * § 33b: „Jedermann kann die Löschung einer Marke begehren, wenn sie nach dem Zeitpunkt ihrer Eintragung infolge des Verhaltens oder der Untätigkeit ihres Inhabers im geschäftlichen Verkehr zur gebräuchlichen Bezeichnung einer Ware oder Dienstleistung, für die sie eingetragen ist, geworden ist.“
* **§ 33c MSchG:**
  * § 33c: „Jedermann kann die Löschung einer Marke begehren, wenn sie nach dem Zeitpunkt ihrer Eintragung infolge ihrer Benutzung durch den Inhaber oder mit seiner Zustimmung für Waren oder Dienstleistungen, für die sie eingetragen ist, geeignet ist, das Publikum insbesondere über die Art, die Beschaffenheit oder die geographische Herkunft dieser Waren oder Dienstleistungen irrezuführen.“
* **§ 34 MSchG:**
  * § 34: „Jedermann kann die Löschung einer Marke begehren, wenn der Anmelder bei der Anmeldung bösgläubig war.“
* **§ 34a MSchG:**
  * § 34a Abs 1 Satz 1: „Eine Entscheidung mit der einem bei der Nichtigkeitsabteilung gestellten Löschungsantrag stattgegeben wird, kann einen Teil oder die Gesamtheit der Waren und Dienstleistungen einer Marke betreffen.“
  * § 34a Abs 1 Satz 2: „Ebenso gilt hinsichtlich der Einrede der Nichtbenutzung im Sinne des § 30 Abs. 6 eine Marke für dieses Verfahren nur für den Teil der Waren und Dienstleistungen als zu Recht bestehend, für den sie benutzt worden ist.“
  * § 34a Abs 2: „Bei einer Zustimmung des Inhabers der älteren Marke oder des älteren Rechts zur Eintragung der jüngeren Marke kann unter geeigneten Umständen ein auf die Bestimmungen gemäß §§ 30 bis 32c gestützter Löschungsantrag abgewiesen werden.“
  * § 34a Abs 3 Satz 1: „Mit einem Löschungserkenntnis gemäß §§ 30 bis 33, 34, 66 Abs. 2 oder § 66a Abs. 2 wird die Marke mit Wirkung zum Beginn der Schutzdauer (§ 19 Abs. 1) nichtig erklärt.“
  * § 34a Abs 3 Satz 2: „Wenn der Löschungsgrund gemäß § 66 Abs. 2 oder § 66a Abs. 2 in einer geänderten Satzung begründet ist, wird die Marke mit Wirkung zum Zeitpunkt der Eintragung der Satzung im Register nichtig erklärt.“
  * § 34a Abs 4 Satz 1: „Mit einem Löschungserkenntnis gemäß §§ 33a, 33b, 33c, 66 Abs. 1 oder § 66a Abs. 1 wird die Marke mit Wirkung zum Zeitpunkt der Antragstellung für verfallen erklärt.“
  * § 34a Abs 4 Satz 2: „Über Antrag einer Partei kann bei einem früheren Eintritt des Verfallsgrundes ein früherer Zeitpunkt der Wirksamkeit festgesetzt werden, bei einem Löschungserkenntnis gemäß § 33a jedoch höchstens bis zum Ablauf des fünften Jahres nach dem Zeitpunkt gemäß § 33a Abs. 1a oder 1b.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Justiz, abgefragt am 31. Dezember 2026 (je Paragraph die ersten 10 Treffer). Die Rechtssätze sind im Wortlaut; Entscheidungen im Volltext
sind als solche genannt. Nicht abgefragt: VwGH und VfGH.
* **RS0123518:** »Der Beklagte muss im Verletzungsprozess nach Ablauf der Benutzungsschonfrist das Erlöschen der Marke wegen nicht ernsthafter Benutzung nur behaupten; dem Kläger (Markeninhaber) obliegt dann die Behauptung und der Beweis, dass er oder mit seiner Zustimmung ein Dritter die Marke ernsthaft benutzt habe. Bei Fehlen entsprechender Behauptungen oder einem non liquet auf der Sachverhaltsebene ist vom Vorliegen des Löschungstatbestands und damit auch vom Erlöschen des Unterlassungsanspruchs auszugehen. Diese Behauptungs- und Beweislast gilt auch in einem allfälligen Oppositionsprozess.«
* **RS0123519:** »Eine Marke wird ernsthaft benutzt, wenn sie entsprechend ihrer Hauptfunktion - die Ursprungsidentität der Waren oder Dienstleistungen, für die sie eingetragen wurde, zu garantieren - benutzt wird, um für diese Waren und Dienstleistungen einen Absatzmarkt zu erschließen oder zu sichern, unter Ausschluss symbolischer Verwendungen, die allein der Wahrung der durch die Marke verliehenen Rechte dienen. Die Frage, ob die Benutzung ernsthaft ist, ist anhand sämtlicher Umstände zu prüfen, die belegen können, dass die Marke tatsächlich geschäftlich verwertet wird; dazu gehören insbesondere Verwendungen, die im betreffenden Wirtschaftszweig als gerechtfertigt angesehen werden, um Marktanteile für die durch die Marke geschützten Waren oder Dienstleistungen zu behalten oder zu gewinnen, die Art dieser Waren oder Dienstleistungen, die Merkmale des Marktes sowie der Umfang und die Häufigkeit der Benutzung der Marke.«
* **RS0121289:** »Es kommt darauf an, ob das abweichend benutzte Zeichen vom Verkehr bei und trotz Wahrnehmung der Unterschiede dem Gesamteindruck nach noch mit der eingetragenen Marke gleichgesetzt wird. Das setzt voraus, dass der Verkehr den weggelassenen oder hinzugefügten Bestandteilen keine maßgebende eigene kennzeichnende Wirkung beimisst. Die Marke muss auch in der tatsächlich benutzten (erweiterten) Form eindeutig das die Herkunft aus einem bestimmten Unternehmen kennzeichnende Element bilden.«
* **RS0112170:** »Trotz Entwicklung zum Freizeichen bleibt Markenschutz bestehen, wenn dem Markeninhaber der Beweis gelingt, die Entwicklung seiner Marke zum Freizeichen sei nicht infolge seines Verhaltens oder seiner Untätigkeit eingetreten. Ein Verschulden des Markeninhabers an dieser Entwicklung ist dabei nicht erforderlich; es genügt die objektive Zurechenbarkeit. Eine solche ist etwa anzunehmen, wenn der Markeninhaber in seiner Produktwerbung selbst die Marke austauschbar mit der Produktbezeichnung (substantivisch) einsetzt oder untätig bleibt, obwohl er bei angemessener Marktbeobachtung die Entwicklung seiner Marke zu einer Gattungsbezeichnung hätte erkennen können oder es trotz dieser Kenntnis unterlassen hat, entsprechende Maßnahmen zu ergreifen, um dieser Entwicklung entgegenzuwirken.«
* **RS0119140:** »An die Feststellung der Umwandlung einer Marke zur Gattungsbezeichnung sind grundsätzlich strenge Anforderungen zu stellen. Es ist deshalb für den Erhalt des Markenrechts nicht erforderlich, dass die im Sprachgebrauch in Verwendung stehenden Alternativbegriffe zur Marke dem Markenwort in jeder Hinsicht (insbesondere im Ausmaß ihrer Verbreitung) gleichwertig sind.«
* **RS0123318:** »Bösgläubiger Markenrechtserwerb im Sinn des § 34 MSchG setzt die Absicht des Anmelders voraus, mit der Registrierung eines von einem Dritten bereits benutzten Zeichens als Marke eine Waffe in die Hand zu bekommen, um ein von einem Mitbewerber aufgebautes System zu stören. Diese Absicht muss nicht der einzige Beweggrund des Anmelders sein, es genügt, dass es sich um ein wesentliches Motiv handelt.«
* **RS0129667:** »Eine Markenanmeldung ist auch dann bösgläubig, wenn sie ohne eigene Benutzungs- oder Vermarktungsabsicht erfolgt, sondern hauptsächlich dazu dient, dritte Unternehmen, die später gleiche oder ähnliche Zeichen nutzen, auf Unterlassung und Zahlung in Anspruch zu nehmen. Das ist insbesondere dann anzunehmen, wenn der Anmelder ohne konkrete Geschäftsbeziehung mit potentiellen Nutzern eine Vielzahl von Marken mit geringer oder fehlender Kennzeichnungskraft anmeldet, nur ein geringer Teil dieser Anmeldungen tatsächlich zu einer Registrierung führt und ein realistisches Geschäftsmodell für eine über das Geltendmachen von Unterlassungs- und Zahlungsansprüchen hinausgehende Nutzung dieser Marken nicht erkennbar ist.«
* Im Volltext gelesen: **4Ob186/21p** (OGH, Teillöschung: verfallen ist die Marke für die nicht benutzten Waren) und **33R79/22p** (OLG Wien,
  Beschränkung auf eine Untergruppe mit Wirkung ab dem Antrag; die Revision wurde zugelassen, eine spätere Entscheidung des OGH ist nicht
  geprüft). **4Ob98/14m** (OGH, Spekulationsmarke als bösgläubig, § 34, siehe `Schutz.loeschbarWegenBoesglaeubigkeit`).

## Geltung

§§ 33a bis 34a gelten in der heutigen Fassung seit dem 14. Jänner 2019 (§ 81c Abs 1). Auf vorher eingereichte Anträge ist das alte Recht
anzuwenden (§ 77f Abs 1). `verfallWegenNichtbenutzung` und `frueherVerfallstag` prüfen den Antragstag und antworten dort offen; die
übrigen Funktionen haben keinen Antragstag, rechnen nur die heutige Fassung und sind für ältere Anträge nicht zu verwenden.

## Zweifel

* Der fünfte Jahrestag selbst ist offen (Lesart zu „frühestens fünf Jahre nach“).
* Fällt das Ende der Widerspruchsfrist auf den Karfreitag, rechnet `schonfristBeginn` mit dem nächsten Werktag (spätere Lesart).
* Unionsrechtliche Auslegung (Richtlinie (EU) 2015/2436) nicht gelesen.

## Nicht modelliert

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 33a, 33b, 33c, 34a MSchG 1970 | `schonfrist_beispiele`, `markenverfall_beispiele`, `verfallsgruende_beispiele`, `markenverfall_wirkung_beispiele`

namespace AustrianLawLean.MarkSchG.Verfall

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-- Beginn der heutigen Fassung der §§ 30 bis 34a: Anträge, die vorher eingereicht wurden, richten sich nach dem alten Recht (§ 77f Abs 1). -/
def neueLoeschungAb : Datum := ⟨2019, 1, 14⟩

/-- Der Stand eines Widerspruchsverfahrens gegen die Marke, deren Schonfrist gesucht wird. -/
inductive Widerspruchsstand where
  /-- Es wurde kein Widerspruch erhoben. -/
  | keiner
  /-- Ein Widerspruchsverfahren läuft noch. -/
  | anhaengig
  /-- Rechtskräftig entschieden oder beendet (§§ 29b Abs 6, 29c Abs 3; eine Ruhensanzeige gilt als Beendigung). -/
  | erledigt (am : Datum)
  deriving DecidableEq, Repr

/-- § 33a Abs 1a: Ab wann die fünf Jahre laufen: nach dem Ende der Widerspruchsfrist (drei Monate ab der Veröffentlichung, § 29a Abs 1,
    am freien Tag der nächste Werktag wie in `Widerspruch.widerspruchsfrist`), oder, wenn Widerspruch erhoben wurde, ab der
    rechtskräftigen Entscheidung oder Beendigung. Solange das Verfahren läuft, haben die fünf Jahre nicht begonnen (`none`). Bei vor dem
    1. Juli 2010 veröffentlichten Marken Veröffentlichung plus drei Monate (§ 77f Abs 3). Für international registrierte Marken (Abs 1b)
    geben Sie den dort genannten Tag selbst als `erledigt` an.
    @key 10002180/p33a/abs1a 
    @key 10002180/p77f/abs3 -/
def schonfristBeginn (veroeffentlicht : Datum) (stand : Widerspruchsstand) : Option Datum :=
  match stand with
  | .anhaengig => none
  | .erledigt d => some d
  | .keiner =>
    let ende := veroeffentlicht.plusMonate 3
    if Datum.lt veroeffentlicht ⟨2010, 7, 1⟩ then some ende
    else some (Datum.ofTag (Regel.art5.verschiebe (argKalender .offen) true ende.toTag))

/-- §§ 33a Abs 1a und 1b: Sind die fünf Jahre ab `beginn` am Tag `antrag` vorbei? Am Tag des fünften Jahrestags selbst offen
    (Lesart: „frühestens fünf Jahre nach“ lässt beide Zählweisen zu).
    @key 10002180/p33a/abs1b/satz1
    @key 10002180/p33a/abs1b/satz2 -/
def schonfristVorbei (beginn antrag : Datum) : Wertung :=
  if Datum.lt (beginn.plusJahre 5) antrag then .ja
  else if antrag = beginn.plusJahre 5 then .offen else .nein

/-- § 33a Abs 4: Was als Benutzung der Marke gilt. -/
inductive Benutzungsform where
  /-- Die Marke wird wie eingetragen benutzt. -/
  | wieEingetragen
  /-- Die benutzte Form weicht in Bestandteilen ab (Z 1); die Wertung sagt, ob dadurch die Unterscheidungskraft beeinflusst wird. -/
  | abweichend (beeinflusstUnterscheidungskraft : Wertung)
  /-- Die Marke wird nur für den Export auf Waren oder Verpackung angebracht (Z 2). -/
  | nurExport
  deriving DecidableEq, Repr

/-- § 33a Abs 4: Zählt die Form als Benutzung? Ändert die Abweichung die Unterscheidungskraft, ist es nicht mehr die Marke (RS0121289).
    @key 10002180/p33a/abs4/satz1
    @key 10002180/p33a/abs4/z1
    @key 10002180/p33a/abs4/z2 -/
def formZaehlt : Benutzungsform → Wertung
  | .wieEingetragen | .nurExport => .ja
  | .abweichend w => nicht w

/-- Womit der Inhaber eine Nichtbenutzung entschuldigt. -/
inductive Entschuldigung where
  /-- Keine gesetzliche Verkehrsbeschränkung; die Wertung sagt, ob der Inhaber die Nichtbenutzung rechtfertigen kann (§ 33a Abs 1). -/
  | rechtfertigung (w : Wertung)
  /-- Die Waren durften wegen gesetzlicher Beschränkungen nicht vertrieben werden (§ 33a Abs 2); dann hilft nur ein schutzwürdiges
      Interesse am Markenschutz in Österreich (etwa ernsthafte Benutzung im Ausland). -/
  | verkehrsbeschraenkung (schutzwuerdigesInteresse : Wertung)
  deriving DecidableEq, Repr

/-- Rettet die Entschuldigung die Marke? -/
def Entschuldigung.hilft : Entschuldigung → Wertung
  | .rechtfertigung w => w
  | .verkehrsbeschraenkung w => w

/-- § 33a Abs 1, 1a, 2 und 5: Ist die Marke am Tag `antrag` für die fraglichen Waren wegen Nichtbenutzung zu löschen? `beginn` ist
    `schonfristBeginn`; ohne Beginn (Widerspruchsverfahren läuft) kann der Antrag noch nicht gestellt werden. `benutzungNachgewiesen`:
    Der Inhaber weist ernsthafte kennzeichenmäßige Benutzung im Inland in den letzten fünf Jahren vor dem Antrag nach, von ihm oder mit
    seiner Zustimmung (§ 33a Abs 5; bleibt die Frage offen, geht das am Ende zu seinen Lasten, RS0123518). Eine Aufnahme in den letzten
    drei Monaten, die erst nach Kenntnis vom möglichen Antrag vorbereitet wurde, zählt nicht mit (Abs 3, gerechnet in
    `Schutz.unberuecksichtigt`). Anträge vor dem 14. Jänner 2019 bleiben offen (altes Recht).
    @key 10002180/p33a/abs2
    @key 10002180/p33a/abs5 -/
def verfallWegenNichtbenutzung (beginn : Option Datum) (antrag : Datum) (benutzungNachgewiesen : Wertung) (e : Entschuldigung) :
    Wertung :=
  if Datum.lt antrag neueLoeschungAb then .offen
  else match beginn with
  | none => .nein
  | some b => und (schonfristVorbei b antrag) (und (nicht benutzungNachgewiesen) (nicht e.hilft))

/-- § 33b: Die Marke ist nach der Eintragung durch Verhalten oder Untätigkeit des Inhabers zur gebräuchlichen Bezeichnung der Ware
    geworden. Ein Verschulden braucht es nicht, die objektive Zurechnung genügt (RS0112170).
    @key 10002180/p33b/t1 -/
def verfallAlsGattungsbezeichnung (nachEintragung gebraeuchlich inhaberZurechenbar : Wertung) : Wertung :=
  und nachEintragung (und gebraeuchlich inhaberZurechenbar)

/-- § 33c: Die Marke ist nach der Eintragung durch die Benutzung des Inhabers (oder mit seiner Zustimmung) geeignet, das Publikum
    irrezuführen.
    @key 10002180/p33c/t1 -/
def verfallWegenIrrefuehrung (nachEintragung benutzungDurchOderMitInhaber irrefuehrend : Wertung) : Wertung :=
  und nachEintragung (und benutzungDurchOderMitInhaber irrefuehrend)

/-- § 34a Abs 1: Die Löschung kann nur einen Teil der Waren betreffen. `eingetragen` und `benutzt` sind Kennungen der Waren und
    Dienstleistungen (etwa Untergruppen): Wegen Nichtbenutzung sind die nicht benutzten betroffen (4Ob186/21p).
    @key 10002180/p34a/abs1/satz1
    @key 10002180/p34a/abs1/satz2 -/
def nichtBenutzteWaren (eingetragen benutzt : List Nat) : List Nat := eingetragen.filter (fun w => !benutzt.contains w)

/-- Die Löschungsgründe in den Gruppen des § 34a Abs 3 und 4. -/
inductive Grundgruppe where
  /-- §§ 30 bis 33 und 34, § 66 Abs 2, § 66a Abs 2 (Nichtigkeit). -/
  | nichtigkeit
  /-- § 66 Abs 2 oder § 66a Abs 2 wegen einer geänderten Satzung. -/
  | nichtigkeitAusSatzungsaenderung
  /-- §§ 33a, 33b, 33c, § 66 Abs 1, § 66a Abs 1 (Verfall). -/
  | verfall
  deriving DecidableEq, Repr

/-- Ab wann die Löschung wirkt. -/
inductive Wirkung where
  /-- Ab Beginn der Schutzdauer (die Marke war nie geschützt). -/
  | abSchutzbeginn
  /-- Ab Eintragung der Satzung im Register. -/
  | abEintragungDerSatzung
  /-- Ab dem Antrag; auf Antrag einer Partei auch früher, wenn der Verfallsgrund früher eingetreten ist. -/
  | abAntrag
  deriving DecidableEq, Repr

/-- § 34a Abs 3 und 4 Satz 1, § 29b Abs 5 (Widerspruch wirkt wie Nichtigkeit).
    @key 10002180/p34a/abs3/satz1
    @key 10002180/p34a/abs3/satz2
    @key 10002180/p34a/abs4/satz1 -/
def wirkung : Grundgruppe → Wirkung
  | .nichtigkeit => .abSchutzbeginn
  | .nichtigkeitAusSatzungsaenderung => .abEintragungDerSatzung
  | .verfall => .abAntrag

/-- § 34a Abs 4 Satz 2 bei § 33a: Kann der Verfall schon ab dem Tag `verlangt` festgesetzt werden? Höchstens zurück bis zum Ablauf des
    fünften Jahres ab `beginn`, nicht nach dem Antrag, und der Grund muss damals schon bestanden haben (`grundBestandDamals`).
    Für Anträge vor dem 14. Jänner 2019 gilt § 34a nicht (§ 77f Abs 1 Satz 2): offen.
    @key 10002180/p34a/abs4/satz2 -/
def frueherVerfallstag (beginn antrag verlangt : Datum) (grundBestandDamals : Wertung) : Wertung :=
  if Datum.lt antrag neueLoeschungAb then .offen
  else if Datum.lt antrag verlangt || Datum.lt verlangt (beginn.plusJahre 5) then .nein else grundBestandDamals

/-- Die Schonfrist beginnt nach der Widerspruchsfrist (am Wochenende erst am Montag) oder mit der Erledigung des Widerspruchs, bei
    laufendem Verfahren gar nicht; am fünften Jahrestag offen. -/
theorem schonfrist_beispiele :
    schonfristBeginn ⟨2021, 3, 22⟩ .keiner = some ⟨2021, 6, 22⟩ ∧ schonfristBeginn ⟨2021, 3, 20⟩ .keiner = some ⟨2021, 6, 21⟩ ∧
    schonfristBeginn ⟨2010, 3, 20⟩ .keiner = some ⟨2010, 6, 20⟩ ∧
    schonfristBeginn ⟨2010, 7, 4⟩ .keiner = some ⟨2010, 10, 4⟩ ∧ schonfristBeginn ⟨2010, 7, 2⟩ .keiner = some ⟨2010, 10, 4⟩ ∧
    schonfristBeginn ⟨2021, 3, 22⟩ (.erledigt ⟨2023, 1, 9⟩) = some ⟨2023, 1, 9⟩ ∧
    schonfristBeginn ⟨2021, 3, 22⟩ .anhaengig = none ∧ schonfristBeginn ⟨2026, 12, 26⟩ .keiner = some ⟨2027, 3, 30⟩ ∧
    schonfristVorbei ⟨2021, 6, 22⟩ ⟨2026, 6, 21⟩ = .nein ∧ schonfristVorbei ⟨2021, 6, 22⟩ ⟨2026, 6, 22⟩ = .offen ∧
    schonfristVorbei ⟨2021, 6, 22⟩ ⟨2026, 6, 23⟩ = .ja := by decide +kernel

theorem markenverfall_beispiele :
    let b : Option Datum := some ⟨2021, 6, 22⟩
    let a : Datum := ⟨2027, 1, 11⟩
    verfallWegenNichtbenutzung b a .nein (.rechtfertigung .nein) = .ja ∧
    verfallWegenNichtbenutzung b a .ja (.rechtfertigung .nein) = .nein ∧
    verfallWegenNichtbenutzung b a .nein (.rechtfertigung .ja) = .nein ∧
    verfallWegenNichtbenutzung b a .nein (.rechtfertigung .offen) = .offen ∧
    verfallWegenNichtbenutzung b a .nein (.verkehrsbeschraenkung .ja) = .nein ∧
    verfallWegenNichtbenutzung b a .nein (.verkehrsbeschraenkung .nein) = .ja ∧
    verfallWegenNichtbenutzung none a .nein (.rechtfertigung .nein) = .nein ∧
    verfallWegenNichtbenutzung b ⟨2024, 1, 1⟩ .nein (.rechtfertigung .nein) = .nein ∧
    verfallWegenNichtbenutzung (some ⟨2012, 1, 1⟩) ⟨2019, 1, 13⟩ .nein (.rechtfertigung .nein) = .offen ∧
    verfallWegenNichtbenutzung (some ⟨2012, 1, 1⟩) ⟨2019, 1, 14⟩ .nein (.rechtfertigung .nein) = .ja := by decide

theorem verfallsgruende_beispiele :
    formZaehlt .wieEingetragen = .ja ∧ formZaehlt .nurExport = .ja ∧ formZaehlt (.abweichend .nein) = .ja ∧
    formZaehlt (.abweichend .ja) = .nein ∧ formZaehlt (.abweichend .offen) = .offen ∧
    verfallAlsGattungsbezeichnung .ja .ja .ja = .ja ∧ verfallAlsGattungsbezeichnung .nein .ja .ja = .nein ∧
    verfallAlsGattungsbezeichnung .ja .ja .nein = .nein ∧ verfallWegenIrrefuehrung .ja .ja .ja = .ja ∧
    verfallWegenIrrefuehrung .ja .nein .ja = .nein ∧ verfallWegenIrrefuehrung .ja .ja .offen = .offen ∧
    nichtBenutzteWaren [1, 2, 3] [2] = [1, 3] := by decide

theorem markenverfall_wirkung_beispiele :
    wirkung .nichtigkeit = .abSchutzbeginn ∧ wirkung .nichtigkeitAusSatzungsaenderung = .abEintragungDerSatzung ∧
    wirkung .verfall = .abAntrag ∧
    frueherVerfallstag ⟨2019, 3, 1⟩ ⟨2027, 2, 1⟩ ⟨2024, 3, 1⟩ .ja = .ja ∧
    frueherVerfallstag ⟨2019, 3, 1⟩ ⟨2027, 2, 1⟩ ⟨2024, 2, 29⟩ .ja = .nein ∧
    frueherVerfallstag ⟨2019, 3, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ .ja = .ja ∧
    frueherVerfallstag ⟨2019, 3, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 2⟩ .ja = .nein ∧
    frueherVerfallstag ⟨2019, 3, 1⟩ ⟨2027, 2, 1⟩ ⟨2025, 1, 1⟩ .offen = .offen ∧
    frueherVerfallstag ⟨2010, 1, 1⟩ ⟨2019, 1, 13⟩ ⟨2017, 1, 1⟩ .ja = .offen ∧
    frueherVerfallstag ⟨2010, 1, 1⟩ ⟨2019, 1, 14⟩ ⟨2017, 1, 1⟩ .ja = .ja := by decide

end AustrianLawLean.MarkSchG.Verfall
