import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.MarkSchG.Ansprueche

/-!
# Urheberrecht: gewerbsmäßig hergestellte Filmwerke (§§ 38 bis 40 UrhG)

Fassung: RIS, Urheberrechtsgesetz (Gesetzesnummer `10001848`), geltende Fassung am 1. Jänner 2027, CC BY 4.0. § 38 (`NOR40173315`), § 39 (`NOR12038397`), § 40 (`NOR40241391`).

Zitate:
* **§ 38 UrhG:**
  * § 38 Abs 1 Satz 1: „Wer sich zur Mitwirkung bei der Herstellung eines Filmes verpflichtet, räumt damit für den Fall, dass er ein Urheberrecht am Filmwerk erwirbt, dem Filmhersteller im Zweifel das ausschließliche Recht ein, das Filmwerk sowie Übersetzungen und andere filmische Bearbeitungen oder Umgestaltungen des Filmwerkes auf alle Nutzungsarten zu nutzen.“
  * § 38 Abs 1 Satz 2: „Hat der Urheber des Filmwerkes dieses Nutzungsrecht im Voraus einem Dritten eingeräumt, so behält er gleichwohl stets die Befugnis, dieses Recht beschränkt oder unbeschränkt dem Filmhersteller einzuräumen.“
  * § 38 Abs 1 Satz 3: „Das Urheberrecht an den zur Herstellung des Filmwerkes benutzten Werken, wie Roman, Drehbuch und Filmmusik, bleibt unberührt.“
  * § 38 Abs 1 Satz 4: „Dieser Absatz gilt für die Rechte zur filmischen Verwertung der bei der Herstellung eines Filmwerkes entstehenden Lichtbildwerke entsprechend.“
  * § 38 Abs 1 Satz 5: „Die gesetzlichen Vergütungsansprüche des Filmurhebers stehen dem Filmhersteller und dem Filmurheber je zur Hälfte zu, soweit sie nicht unverzichtbar sind.“
  * § 38 Abs 1a Satz 1: „Gestattet der nach Abs. 1 berechtigte Filmhersteller oder ein Werknutzungsberechtigter gegen Entgelt anderen die Benutzung eines Filmwerks zur gleichzeitigen, vollständigen und unveränderten Weitersendung mit Hilfe von Leitungen, so hat der Urheber Anspruch auf einen Anteil an diesem Entgelt; dieser Anteil beträgt ein Drittel, soweit der Filmhersteller mit dem Urheber nichts anderes vereinbart hat.“
  * § 38 Abs 1a Satz 2: „Gestattet der Filmhersteller oder Werknutzungsberechtigte die Benutzung auch als Inhaber anderer Ausschließungsrechte und wird hiefür ein pauschales Entgelt vereinbart, so steht dem Urheber der Anspruch nach dieser Bestimmung nur an dem Teil des Entgelts zu, der auf die Abgeltung des Werknutzungsrechts am Filmwerk entfällt.“
  * § 38 Abs 1a Satz 3: „Der Urheber kann den Anspruch nach dieser Bestimmung unmittelbar gegenüber demjenigen geltend machen, der zur Zahlung des Entgelts verpflichtet ist, wenn er diesem gegenüber nachweist, dass der Anspruch vom Filmhersteller beziehungsweise Werknutzungsberechtigten anerkannt oder gegen diesen gerichtlich festgestellt ist.“
  * § 38 Abs 1a Satz 4: „Der Anspruch des Urhebers nach dieser Bestimmung kann nur durch Verwertungsgesellschaften geltend gemacht werden.“
  * § 38 Abs 2: „Änderungen des Filmwerkes, seines Titels und der Bezeichnung des Filmherstellers dürfen, unbeschadet der Vorschrift des § 39, Absatz 3, ohne Einwilligung des Filmherstellers nur vorgenommen werden, soweit sie nach der auf den Filmhersteller entsprechend anzuwendenden Vorschrift des § 21, Absatz 1, zulässig sind.“
  * § 38 Abs 3 Satz 1: „Bis zum Beweis des Gegenteils gilt als Filmhersteller, wer als solcher auf den Vervielfältigungsstücken eines Filmwerkes in der üblichen Weise durch Angabe seines wahren Namens, seiner Firma oder eines von ihm bekanntermaßen gebrauchten Decknamens oder Unternehmenskennzeichens bezeichnet wird.“
  * § 38 Abs 3 Satz 2: „Dasselbe gilt von dem, der bei einer öffentlichen Aufführung oder bei einer Rundfunksendung des Filmwerkes auf die angegebene Art als Filmhersteller bezeichnet wird, sofern nicht die im vorigen Satz aufgestellte Vermutung dafür spricht, daß Filmhersteller ein anderer ist.“
* **§ 39 UrhG:**
  * § 39 Abs 1: „Wer an der Schaffung eines gewerbsmäßig hergestellten Filmwerkes derart mitgewirkt hat, daß der Gesamtgestaltung des Werkes die Eigenschaft einer eigentümlichen geistigen Schöpfung zukommt, kann vom Hersteller verlangen, auf dem Film und in Ankündigungen des Filmwerkes als dessen Urheber genannt zu werden.“
  * § 39 Abs 2: „Die Urheberbezeichnung (Absatz 1) ist in den Ankündigungen von öffentlichen Aufführungen und von Rundfunksendungen des Filmwerkes anzuführen.“
  * § 39 Abs 3: „Zu einer nach § 21 nur mit Einwilligung des Urhebers zulässigen Änderung des Filmwerkes, seines Titels und der Urheberbezeichnung bedarf es, unbeschadet der Vorschrift des § 38, Absatz 2, der Einwilligung der in der Urheberbezeichnung genannten Urheber.“
  * § 39 Abs 4 Satz 1: „Zur Verwertung von Bearbeitungen und Übersetzungen des Filmwerkes bedarf es außer der Einwilligung des Filmherstellers auch der Einwilligung der in der Urheberbezeichnung genannten Urheber.“
  * § 39 Abs 4 Satz 2: „Soweit diese Urheber mit dem Filmhersteller nichts anderes vereinbart haben, bedarf es dieser Einwilligung nicht für Übersetzungen und Bearbeitungen einschließlich der Fertigstellung des unvollendet gebliebenen Filmwerks, die nach den im redlichen Verkehr geltenden Gewohnheiten und Gebräuchen zur normalen Verwertung des Filmwerks erforderlich sind und die geistigen Interessen der Urheber am Werk nicht beeinträchtigen.“
* **§ 40 UrhG:**
  * § 40 Abs 1 Satz 1: „Die dem Filmhersteller zustehenden Verwertungsrechte sind vererblich und veräußerlich und können ohne Einschränkung in Exekution gezogen werden.“
  * § 40 Abs 1 Satz 2: „Werden sie auf einen anderen übertragen, so kann dem Erwerber auch das Recht eingeräumt werden, sich als Hersteller des Filmwerkes zu bezeichnen.“
  * § 40 Abs 1 Satz 3: „In diesem Falle gilt der Erwerber fortan als Filmhersteller und genießt auch den diesem nach § 38, Absatz 2, zukommenden Schutz.“
  * § 40 Abs 2: „Werknutzungsrechte an gewerbsmäßig hergestellten Filmwerken können, wenn mit dem Hersteller nichts anderes vereinbart worden ist, ohne dessen Einwilligung auf einen anderen übertragen werden.“
  * § 40 Abs 3: „Die Vorschriften der §§ 29 und 31a gelten für Werknutzungsbewilligungen oder Werknutzungsrechte an gewerbsmäßig hergestellten Filmwerken nicht.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

`ris.py judikatur "UrhG §38"` (22 Rechtssätze, davon 10 als Rechtssatz gelesen), § 39 (1), § 40 (5). Volltext: OGH 4 Ob 184/13g, 4 Ob 28/04b, 4 Ob 307/00a.

* **RS0129244** (4 Ob 184/13g): § 38 Abs 1 in der Fassung vor Oktober 2015 begründet bei unionsrechtskonformer Auslegung nur eine widerlegbare Vermutung, dass die Verwertungsrechte dem Filmhersteller
  zustehen.
* **RS0118986** (4 Ob 28/04b): Die Urheber »neuer« Filme behalten auch nach dem 31. Dezember 1997 einen Anteil an den Kabelentgelten, weil der OGH Art VI Abs 3 mit den Prozentsätzen des Abs 2 sinngemäß
  anwendet.
* **RS0114827** (4 Ob 307/00a): Bis zur Novelle 1996 erfasste die cessio legis auch die gesetzlichen Vergütungsansprüche.
* **RS0076410**: Filmhersteller ist, wer die wirtschaftlichen und organisatorischen Leistungen erbringt. **RS0076483**: gewerbsmäßig. **RS0076360**: Die Urheberbezeichnung muss klar erkennen lassen, wer
  gemeint ist. **RS0125287**: Übertragung von Rechten an Filmwerken ohne Einwilligung des Herstellers möglich. **RS0077682** (4 Ob 93/94): Die schenkweise Einräumung an einem erst zu schaffenden Werk
  braucht einen Notariatsakt, soweit nicht durch spätere Übergabe geheilt.
* RS0109111, RS0076418, RS0076488 betreffen die frühere cessio legis und sind für neue Verpflichtungen nicht einschlägig.

## Zeitliche Geltung

§ 38 Abs 1 in der heutigen Form seit 1. Oktober 2015 (§ 116 Abs 9, der nur das Inkrafttreten regelt). Vorher (Fassung 1996, davor Fassung 1936/1980): Die Verwertungsrechte stehen dem Hersteller zu
(widerlegbar, RS0129244); ob diese Fassung für ältere Verpflichtungen fortgilt, ist eine Lesart. § 38 Abs 1a (Kabelanteil ein Drittel) gilt nur für Filme, mit deren Aufnahme nach dem
31. Dezember 2005 begonnen wurde (Art IV Abs 2 BGBl. I Nr. 22/2006). Für ältere Filme richtet sich der Anteil nach Art VI BGBl. Nr. 151/1996 (`filmgruppe`):
»neu« (Aufnahme nach dem Stichtag), »mittelalt« (ältere, nach dem 31. Dezember 1969 veröffentlicht) und die übrigen, für die Art VI nichts zuteilt. § 40 Abs 3 seit 2022 nimmt auch § 31a aus.

## Spannungen

* **Art: Höchstgericht.** Der Stichtag für die Aufnahme: Art VI Abs 1 nennt im Bundesgesetzblatt (BGBl. Nr. 151/1996) und in der konsolidierten Fassung den 31. Dezember 1995. Der OGH (4 Ob 28/04b) hält dies
  für den Stand der Regierungsvorlage 1994 und rechnet mit dem 31. März 1996. Für Aufnahmen vom 1. Jänner bis 31. März 1996 ist die Gruppe daher strittig (`.strittig`); gerechnet wird dort nur, wo beide
  Lesarten dasselbe ergeben.

## Zweifel

* § 38 Abs 1 in der Fassung 1996 ließ andere Vereinbarungen zu Hälfte und Staffel zu, die heutige Fassung nicht ausdrücklich. Ob eine Abrede die Hälfte verschiebt, bleibt bei jeder Abrede `offen`.
  Ebenso, wie sich Art VI, der auf die Fassung 1996 verweist, zur Fassung 2015 verhält.
* Der Anteil an den Kabelentgelten für »neue« Filme vor 2006 ist eine Analogie des OGH, keine Gesetzesvorschrift.

## Annahmen

* §§ 38 Abs 2, 39 Abs 3 und 4 rechnen für Filme, für die sie nach Art VI gelten; das Recht davor ist nicht geprüft.
* Soweit eine Funktion es nicht als Eingabe führt: Es geht um ein geschütztes Werk (§ 1) oder ein Programm bzw. Datenbankwerk, der Schutz läuft und keine Einwilligung oder freie
  Werknutzung regelt den Fall anders. Vertragliche Abreden, die das Gesetz zulässt, gehen vor, wo eine Eingabe sie nennt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38–40 UrhG, OGH RS0129244, RS0118986 | `urhg_filmvermutung_beispiele`, `urhg_filmverguetung_beispiele`, `urhg_filmurheber_beispiele`

namespace AustrianLawLean.UrhG.Filmwerke

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ja nein offen)
open AustrianLawLean.MarkSchG.Ansprueche (Anspruchsfolge folgtWenn ausgeschlossenWenn)

/-! ## Rechte am Filmwerk (§ 38) -/

/-- Worauf sich die Rechtseinräumung beziehen soll. -/
inductive Werk where
  | filmwerk
  /-- Bei der Herstellung entstehende Lichtbildwerke, für die filmische Verwertung (Satz 4). -/
  | standbild
  /-- Zur Herstellung benutzte Werke wie Roman, Drehbuch und Filmmusik (Satz 3). -/
  | benutztesWerk
  deriving DecidableEq, Repr

/-- § 38 Abs 1 Satz 1, 3 und 4: Stehen die Nutzungsrechte im Zweifel dem Filmhersteller zu? Nur bei gewerbsmäßig hergestellten Filmen. Ab 1. Oktober 2015 räumt, wer sich zur Mitwirkung
    verpflichtet und am Film ein Urheberrecht erwirbt, im Zweifel das ausschließliche Recht ein; Vereinbarungen gehen vor. Davor standen die Verwertungsrechte dem Hersteller zu (widerlegbar,
    RS0129244): Die Wirkung ist eine andere (Zuordnung statt Einräumung), die Voraussetzungen des heutigen Satzes 1 gibt es nicht; Standbilder nennt die alte Fassung nicht (`offen`). An
    benutzten Werken ändert keine Fassung etwas.
    @key 10001848/p38/abs1/satz1
    @key 10001848/p38/abs1/satz3
    @key 10001848/p38/abs1/satz4
    @nicht-modelliert p38/abs1/satz2: Trotz einer Vorausverfügung an Dritte bleibt die Einräumung an den Filmhersteller möglich; eine Befugnis ohne eigenes Merkmal. -/
def herstellerRechtImZweifel (verpflichtungstag : Datum) (gewerbsmaessig verpflichtetZurMitwirkung erwirbtUrheberrecht abweichendVereinbart : Wertung) (w : Werk) : Anspruchsfolge :=
  if w = .benutztesWerk then .nichtAusDieser
  else if (Datum.mk 2015 10 1).toTag ≤ verpflichtungstag.toTag then
    folgtWenn (und gewerbsmaessig (und verpflichtetZurMitwirkung (und erwirbtUrheberrecht (nicht abweichendVereinbart))))
  else if w = .standbild then .offen
  else folgtWenn (und gewerbsmaessig (nicht abweichendVereinbart))

theorem urhg_filmvermutung_beispiele :
    herstellerRechtImZweifel ⟨2027, 1, 1⟩ ja ja ja nein .filmwerk = .besteht ∧ herstellerRechtImZweifel ⟨2027, 1, 1⟩ ja ja ja ja .filmwerk = .nichtAusDieser ∧
    herstellerRechtImZweifel ⟨2027, 1, 1⟩ nein ja ja nein .filmwerk = .nichtAusDieser ∧ herstellerRechtImZweifel ⟨2027, 1, 1⟩ offen ja ja nein .filmwerk = .offen ∧
    herstellerRechtImZweifel ⟨2027, 1, 1⟩ ja nein ja nein .filmwerk = .nichtAusDieser ∧ herstellerRechtImZweifel ⟨2027, 1, 1⟩ ja ja nein nein .filmwerk = .nichtAusDieser ∧
    herstellerRechtImZweifel ⟨2027, 1, 1⟩ ja ja ja nein .standbild = .besteht ∧ herstellerRechtImZweifel ⟨2027, 1, 1⟩ ja ja ja nein .benutztesWerk = .nichtAusDieser ∧
    herstellerRechtImZweifel ⟨2015, 10, 1⟩ ja ja ja nein .filmwerk = .besteht ∧ herstellerRechtImZweifel ⟨2015, 10, 1⟩ ja nein ja nein .filmwerk = .nichtAusDieser ∧ herstellerRechtImZweifel ⟨2015, 9, 30⟩ ja nein nein nein .filmwerk = .besteht ∧
    herstellerRechtImZweifel ⟨2015, 9, 30⟩ nein ja ja nein .filmwerk = .nichtAusDieser ∧ herstellerRechtImZweifel ⟨2015, 9, 30⟩ ja ja ja ja .filmwerk = .nichtAusDieser ∧
    herstellerRechtImZweifel ⟨2015, 9, 30⟩ ja ja ja nein .standbild = .offen ∧ herstellerRechtImZweifel ⟨2015, 9, 30⟩ ja ja ja nein .benutztesWerk = .nichtAusDieser := by decide

/-! ## Gesetzliche Vergütung und Kabelentgelt (§ 38, Art VI BGBl. Nr. 151/1996) -/

/-- Die Filmgruppen des Art VI BGBl. Nr. 151/1996. -/
inductive Filmgruppe where
  /-- Art VI Abs 1: Aufnahme nach dem Stichtag. -/
  | neu
  /-- Art VI Abs 2: ältere, nach dem 31. Dezember 1969 veröffentlichte Filme. -/
  | mittelalt
  /-- Vor 1970 veröffentlicht oder gar nicht veröffentlicht: Art VI teilt nichts zu. -/
  | alt
  /-- Aufnahme vom 1. Jänner bis 31. März 1996: Stichtag des Gesetzestexts gegen den des OGH. -/
  | strittig
  deriving DecidableEq, Repr

/-- Gruppe eines Films nach Aufnahmebeginn und Veröffentlichung (`none`: nicht veröffentlicht). -/
def filmgruppe (aufnahmebeginn : Datum) (veroeffentlicht : Option Datum) : Filmgruppe :=
  if (Datum.mk 1996 4 1).toTag ≤ aufnahmebeginn.toTag then .neu
  else if (Datum.mk 1996 1 1).toTag ≤ aufnahmebeginn.toTag then .strittig
  else match veroeffentlicht with
    | some v => if (Datum.mk 1970 1 1).toTag ≤ v.toTag then .mittelalt else .alt
    | none => .alt

/-- Art VI Abs 2: Anteil der Urheber in Promille im Jahr der Vergütung: 1996 33, jährlich um 33 mehr, ab 2005 330. Vor 1996 gibt es keinen. -/
def staffelPromille (jahr : Nat) : Option Nat :=
  if jahr < 1996 then none else if 2005 ≤ jahr then some 330 else some ((jahr - 1995) * 33)

/-- Wie groß der Anteil des Urhebers ist. -/
inductive Anteil where
  | bruch (zaehler nenner : Nat)
  /-- Nach der Vereinbarung mit dem Filmhersteller. -/
  | wieVereinbart
  /-- Die Übergangsbestimmungen teilen dem Urheber nichts zu. -/
  | keiner
  /-- Die Regel gilt hier nicht. -/
  | nichtAusDieser
  | offen
  deriving DecidableEq, Repr

/-- § 38 Abs 1 Satz 5 mit Art VI: Welchen Anteil an den gesetzlichen Vergütungsansprüchen hat der Filmurheber im Jahr `jahr`? »Neue« Filme: die Hälfte. »Mittelalte«: die Staffel. Übrige: Art VI
    teilt nichts zu. Nur bei gewerbsmäßigen Filmen und nicht unverzichtbaren Ansprüchen. Bei jeder abweichenden Vereinbarung `offen`.
    @key 10001848/p38/abs1/satz5 -/
def verguetungsanteil (aufnahmebeginn : Datum) (veroeffentlicht : Option Datum) (jahr : Nat) (gewerbsmaessig unverzichtbar anderesVereinbart : Wertung) : Anteil :=
  match und gewerbsmaessig (nicht unverzichtbar) with
  | .nein => .nichtAusDieser
  | .offen => .offen
  | .ja =>
    match filmgruppe aufnahmebeginn veroeffentlicht with
    | .neu => if anderesVereinbart = nein then .bruch 1 2 else .offen
    | .mittelalt =>
      match staffelPromille jahr with
      | some p => if anderesVereinbart = nein then .bruch p 1000 else .offen
      | none => .keiner
    | .alt => .keiner
    | .strittig => .offen

/-- § 38 Abs 1a Satz 1 und 2, Art VI Abs 3: Anteil am Entgelt, wenn gegen Entgelt die Kabelweitersendung gestattet wird. Filme mit Aufnahme ab 2006: ein Drittel, sofern nichts anderes vereinbart
    ist (`wieVereinbart`). Ältere: die Staffel, ohne Vorbehalt einer Abrede (»mittelalte« nach Art VI Abs 3, »neue« bis 2005 nach der Analogie des OGH, 4 Ob 28/04b). Bei einem Pauschalentgelt
    rechnet nur der Teil für das Werknutzungsrecht am Filmwerk (Abs 1a Satz 2, auch für Art VI Abs 3: Art IV Abs 3 BGBl. I Nr. 22/2006). Bis Ende 1997 war das Kabelentgelt eine gesetzliche
    Vergütung (`verguetungsanteil`).
    @key 10001848/p38/abs1a/satz1
    @key 10001848/p38/abs1a/satz2
    * @key 10001848/art4@NOR40074752/abs3 -/
def kabelanteil (aufnahmebeginn : Datum) (veroeffentlicht : Option Datum) (jahr : Nat) (gewerbsmaessig anderesVereinbart : Wertung) : Anteil :=
  match gewerbsmaessig with
  | .nein => .nichtAusDieser
  | .offen => .offen
  | .ja =>
    if jahr < 1998 then .nichtAusDieser
    else if (Datum.mk 2006 1 1).toTag ≤ aufnahmebeginn.toTag then
      match anderesVereinbart with
      | .nein => .bruch 1 3
      | .ja => .wieVereinbart
      | .offen => .offen
    else
      let staffel : Anteil := match staffelPromille jahr with
        | some p => .bruch p 1000
        | none => .keiner
      match filmgruppe aufnahmebeginn veroeffentlicht with
      | .neu | .mittelalt => staffel
      | .alt => .keiner
      -- Aufnahme 1996: eine Veröffentlichung liegt nach 1969, ohne sie greift Art VI Abs 2 nicht.
      | .strittig => if veroeffentlicht.isSome then staffel else .offen

/-- § 38 Abs 1a Satz 3: Kann der Urheber den Anspruch unmittelbar beim Zahlungspflichtigen geltend machen? Wenn er diesem nachweist, dass er anerkannt oder gerichtlich festgestellt ist.
    @key 10001848/p38/abs1a/satz3
    @nicht-modelliert p38/abs1a/satz4: Nur Verwertungsgesellschaften können den Anspruch geltend machen; Zuständigkeit, die im Anspruch selbst nichts ändert. -/
def unmittelbarGeltendmachbar (anerkanntOderFestgestellt nachgewiesen : Wertung) : Wertung := und anerkanntOderFestgestellt nachgewiesen

/-- § 38 Abs 2: Darf jemand das Filmwerk, den Titel oder die Herstellerbezeichnung eines gewerbsmäßigen Films ändern? Mit Einwilligung des Filmherstellers oder, soweit § 21 Abs 1 (entsprechend) es
    zulässt (§ 39 Abs 3 verlangt daneben die Urheber). Für andere Filme sagt die Regel nichts (`offen`).
    @key 10001848/p38/abs2 -/
def aenderungGegenueberHerstellerZulaessig (gewerbsmaessig einwilligungHersteller nach21Abs1Zulaessig : Wertung) : Wertung :=
  if gewerbsmaessig = ja then oder einwilligungHersteller nach21Abs1Zulaessig else offen

/-- § 38 Abs 3: Wird vermutet, dass die bezeichnete Person Filmherstellerin ist? Wenn sie auf den Vervielfältigungsstücken in der üblichen Weise bezeichnet wird, oder bei Aufführung oder
    Sendung, sofern nicht die Angabe auf den Stücken für jemand anderen spricht. Bis zum Beweis des Gegenteils.
    @key 10001848/p38/abs3/satz1
    @key 10001848/p38/abs3/satz2 -/
def vermutetHersteller (gewerbsmaessig aufStueckBezeichnet beiAuffuehrungOderSendungBezeichnet stueckNenntAnderen gegenteilBewiesen : Wertung) : Wertung :=
  und gewerbsmaessig (und (oder aufStueckBezeichnet (und beiAuffuehrungOderSendungBezeichnet (nicht stueckNenntAnderen))) (nicht gegenteilBewiesen))

theorem urhg_filmverguetung_beispiele :
    filmgruppe ⟨1996, 4, 1⟩ none = .neu ∧ filmgruppe ⟨1996, 3, 31⟩ (some ⟨1996, 5, 1⟩) = .strittig ∧ filmgruppe ⟨1996, 1, 1⟩ (some ⟨1996, 5, 1⟩) = .strittig ∧ filmgruppe ⟨1995, 12, 31⟩ (some ⟨1970, 1, 1⟩) = .mittelalt ∧
    filmgruppe ⟨1969, 1, 1⟩ (some ⟨1969, 12, 31⟩) = .alt ∧ filmgruppe ⟨1995, 1, 1⟩ none = .alt ∧
    staffelPromille 1995 = none ∧ staffelPromille 1996 = some 33 ∧ staffelPromille 1997 = some 66 ∧ staffelPromille 2004 = some 297 ∧ staffelPromille 2005 = some 330 ∧
    staffelPromille 2027 = some 330 ∧
    verguetungsanteil ⟨2027, 1, 1⟩ none 2027 ja nein nein = .bruch 1 2 ∧ verguetungsanteil ⟨2027, 1, 1⟩ none 2027 ja nein ja = .offen ∧
    verguetungsanteil ⟨2027, 1, 1⟩ none 2027 nein nein nein = .nichtAusDieser ∧ verguetungsanteil ⟨2027, 1, 1⟩ none 2027 ja ja nein = .nichtAusDieser ∧
    verguetungsanteil ⟨2027, 1, 1⟩ none 2027 ja offen nein = .offen ∧ verguetungsanteil ⟨1990, 1, 1⟩ (some ⟨1991, 1, 1⟩) 2000 ja nein nein = .bruch 165 1000 ∧
    verguetungsanteil ⟨1990, 1, 1⟩ (some ⟨1991, 1, 1⟩) 1995 ja nein nein = .keiner ∧ verguetungsanteil ⟨1990, 1, 1⟩ (some ⟨1991, 1, 1⟩) 2000 ja nein ja = .offen ∧
    verguetungsanteil ⟨1960, 1, 1⟩ (some ⟨1961, 1, 1⟩) 2027 ja nein nein = .keiner ∧ verguetungsanteil ⟨1996, 2, 1⟩ (some ⟨1996, 5, 1⟩) 2027 ja nein nein = .offen ∧
    kabelanteil ⟨2027, 1, 1⟩ none 2027 ja nein = .bruch 1 3 ∧ kabelanteil ⟨2006, 1, 1⟩ none 2027 ja ja = .wieVereinbart ∧ kabelanteil ⟨2006, 1, 1⟩ none 2027 ja offen = .offen ∧
    kabelanteil ⟨2005, 12, 31⟩ none 2027 ja nein = .bruch 330 1000 ∧ kabelanteil ⟨1990, 1, 1⟩ (some ⟨1991, 1, 1⟩) 1998 ja ja = .bruch 99 1000 ∧
    kabelanteil ⟨1990, 1, 1⟩ (some ⟨1991, 1, 1⟩) 1997 ja nein = .nichtAusDieser ∧ kabelanteil ⟨1960, 1, 1⟩ (some ⟨1961, 1, 1⟩) 2027 ja nein = .keiner ∧
    kabelanteil ⟨2027, 1, 1⟩ none 2027 nein nein = .nichtAusDieser ∧ kabelanteil ⟨2027, 1, 1⟩ none 2027 offen nein = .offen ∧
    kabelanteil ⟨1996, 2, 1⟩ (some ⟨1996, 5, 1⟩) 2027 ja nein = .bruch 330 1000 ∧ kabelanteil ⟨1996, 2, 1⟩ none 2027 ja nein = .offen ∧
    unmittelbarGeltendmachbar ja ja = ja ∧ unmittelbarGeltendmachbar ja nein = nein ∧ unmittelbarGeltendmachbar nein ja = nein ∧
    aenderungGegenueberHerstellerZulaessig ja ja nein = ja ∧ aenderungGegenueberHerstellerZulaessig ja nein ja = ja ∧ aenderungGegenueberHerstellerZulaessig ja nein nein = nein ∧
    aenderungGegenueberHerstellerZulaessig nein ja ja = offen ∧
    vermutetHersteller ja ja nein ja nein = ja ∧ vermutetHersteller ja nein ja nein nein = ja ∧ vermutetHersteller ja nein ja ja nein = nein ∧ vermutetHersteller ja nein nein nein nein = nein ∧
    vermutetHersteller ja ja nein nein ja = nein ∧ vermutetHersteller nein ja nein nein nein = nein := by decide

/-! ## Nennung und Mitwirkungsrechte der Urheber (§ 39) -/

/-- § 39 Abs 1 und 2: Kann jemand verlangen, als Urheber des Films genannt zu werden (auf dem Film, in Ankündigungen, auch von Aufführungen und Sendungen)? Bei gewerbsmäßig hergestellten
    Filmen, wenn seine Mitwirkung die Gesamtgestaltung zur eigentümlichen Schöpfung macht. Die heutige Fassung gilt für »neue« und »mittelalte« Filme (Art VI Abs 1 und 2); für die übrigen ist offen,
    was gilt.
    @key 10001848/p39/abs1
    @key 10001848/p39/abs2 -/
def nennungVerlangbar (aufnahmebeginn : Datum) (veroeffentlicht : Option Datum) (gewerbsmaessigesFilmwerk praegtGesamtgestaltung : Wertung) : Anspruchsfolge :=
  let folge := folgtWenn (und gewerbsmaessigesFilmwerk praegtGesamtgestaltung)
  match filmgruppe aufnahmebeginn veroeffentlicht with
  | .neu | .mittelalt => folge
  | .alt => .offen
  | .strittig => if veroeffentlicht.isSome then folge else .offen

/-- § 39 Abs 3: Braucht eine Änderung eines gewerbsmäßigen Filmwerks, seines Titels oder der Urheberbezeichnung die Einwilligung der genannten Urheber? Ja, wenn sie nach § 21 nur mit Einwilligung
    zulässig ist. Für andere Filme sagt die Regel nichts (`offen`).
    @key 10001848/p39/abs3 -/
def einwilligungGenannteNoetig (gewerbsmaessig nach21NurMitEinwilligung inUrheberbezeichnungGenannt : Wertung) : Wertung :=
  if gewerbsmaessig = ja then und nach21NurMitEinwilligung inUrheberbezeichnungGenannt else offen

/-- § 39 Abs 4: Braucht die Verwertung einer Bearbeitung oder Übersetzung die Einwilligung der genannten Urheber? Ja; nein für das, was nach redlichem Gebrauch zur normalen Verwertung nötig
    ist (auch Fertigstellen) und die geistigen Interessen nicht beeinträchtigt, soweit nichts anderes vereinbart ist. Die Einwilligung des Filmherstellers kommt stets dazu.
    @key 10001848/p39/abs4/satz1
    @key 10001848/p39/abs4/satz2
    @nicht-modelliert p39/abs4/satz3: Nur der Aufhebungsvermerk zu Abs 5. -/
def urheberEinwilligungFuerBearbeitung (gewerbsmaessig genannt normaleVerwertungErforderlich interessenBeeintraechtigt anderesVereinbart : Wertung) : Wertung :=
  if gewerbsmaessig = ja then und genannt (nicht (und normaleVerwertungErforderlich (und (nicht interessenBeeintraechtigt) (nicht anderesVereinbart)))) else offen

theorem urhg_filmurheber_beispiele :
    nennungVerlangbar ⟨2027, 1, 1⟩ none ja ja = .besteht ∧ nennungVerlangbar ⟨2027, 1, 1⟩ none ja nein = .nichtAusDieser ∧ nennungVerlangbar ⟨2027, 1, 1⟩ none nein ja = .nichtAusDieser ∧
    nennungVerlangbar ⟨1990, 1, 1⟩ (some ⟨1991, 1, 1⟩) ja ja = .besteht ∧ nennungVerlangbar ⟨1960, 1, 1⟩ (some ⟨1961, 1, 1⟩) ja ja = .offen ∧
    nennungVerlangbar ⟨1996, 2, 1⟩ (some ⟨1996, 5, 1⟩) ja ja = .besteht ∧ nennungVerlangbar ⟨1996, 2, 1⟩ none ja ja = .offen ∧
    einwilligungGenannteNoetig ja ja ja = ja ∧ einwilligungGenannteNoetig ja ja nein = nein ∧ einwilligungGenannteNoetig ja nein ja = nein ∧ einwilligungGenannteNoetig nein ja ja = offen ∧
    urheberEinwilligungFuerBearbeitung ja ja ja nein nein = nein ∧ urheberEinwilligungFuerBearbeitung ja ja nein nein nein = ja ∧
    urheberEinwilligungFuerBearbeitung ja ja ja ja nein = ja ∧ urheberEinwilligungFuerBearbeitung ja ja ja nein ja = ja ∧ urheberEinwilligungFuerBearbeitung ja nein nein nein nein = nein ∧
    urheberEinwilligungFuerBearbeitung nein ja nein nein nein = offen := by decide

/-! ## Verwertungs- und Werknutzungsrechte (§ 40) -/

/-- § 40 Abs 1: Gilt der Erwerber der Verwertungsrechte an einem gewerbsmäßigen Film fortan als Filmhersteller? Wenn ihm die Rechte übertragen wurden und auch das Recht, sich als Hersteller zu
    bezeichnen. Vererblichkeit, Veräußerlichkeit und volle Exekutionsfähigkeit stehen im ersten Satz (`UrhG.Lizenzen.exekutionGesperrt`).
    @key 10001848/p40/abs1/satz2
    @key 10001848/p40/abs1/satz3 -/
def giltAlsHersteller (gewerbsmaessig rechteUebertragen bezeichnungsrechtEingeraeumt : Wertung) : Wertung := und gewerbsmaessig (und rechteUebertragen bezeichnungsrechtEingeraeumt)

/-- § 40 Abs 2: Darf ein Werknutzungsrecht an einem gewerbsmäßig hergestellten Filmwerk ohne Einwilligung des Herstellers weitergegeben werden? Ja, wenn mit ihm nichts anderes vereinbart ist.
    § 40 Abs 3 (§§ 29 und 31a gelten für solche Filme nicht) führen die Funktionen dort als Eingabe.
    @key 10001848/p40/abs2
    @key 10001848/p40/abs3 -/
def filmRechtOhneEinwilligung (gewerbsmaessig anderesVereinbart : Wertung) : Anspruchsfolge := folgtWenn (und gewerbsmaessig (nicht anderesVereinbart))

theorem urhg_filmrechte_beispiele :
    giltAlsHersteller ja ja ja = ja ∧ giltAlsHersteller ja ja nein = nein ∧ giltAlsHersteller ja nein ja = nein ∧ giltAlsHersteller nein ja ja = nein ∧
    filmRechtOhneEinwilligung ja nein = .besteht ∧ filmRechtOhneEinwilligung ja ja = .nichtAusDieser ∧ filmRechtOhneEinwilligung nein nein = .nichtAusDieser := by decide

end AustrianLawLean.UrhG.Filmwerke
