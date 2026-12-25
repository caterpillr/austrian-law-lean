import AustrianLawLean.GmbHG.Kapitalerhoehung52
import AustrianLawLean.AktG.Grundzuege
import AustrianLawLean.AktG.PruefungAnmeldung
import AustrianLawLean.AktG.GruenderFirma
import AustrianLawLean.AktG.Abstimmungsergebnis128
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Aktiengesellschaft: Kapitalerhöhung gegen Einlagen (§§ 149 bis 154 AktG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, Aktiengesetz (Gesetzesnummer `10002070`): § 149 (`NOR40109270`), § 150 (`NOR40109271`), § 151 (`NOR40109272`), § 152 (`NOR40109273`), § 153 (`NOR40109274`), § 154 (`NOR40109275`). Geltungsbeginn der gelesenen Fassungen: 1. August 2009. Die Fassung des § 153 von 2001 wurde nicht gerechnet.

Zitate:
* **§ 149 AktG:**
  * § 149 Abs 1 Satz 1: „Eine Erhöhung des Grundkapitals durch Ausgabe neuer Aktien kann nur mit einer Mehrheit beschlossen werden, die mindestens drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals umfaßt.“
  * § 149 Abs 1 Satz 2: „Die Satzung kann diese Mehrheit durch eine andere Kapitalmehrheit ersetzen und noch andere Erfordernisse aufstellen.“
  * § 149 Abs 1 Satz 3: „Bei Gesellschaften mit Stückaktien muß sich die Gesamtzahl der Aktien im Verhältnis des Erhöhungsbetrags zum bisherigen Grundkapital vergrößern.“
  * § 149 Abs 2: „Sind mehrere Gattungen von stimmberechtigten Aktien vorhanden, so bedarf der Beschluß der Hauptversammlung zu seiner Wirksamkeit eines in gesonderter Abstimmung gefaßten Beschlusses der Aktionäre jeder Gattung; für diesen gilt Abs. 1.“
  * § 149 Abs 3: „Sollen die neuen Aktien für einen höheren Betrag als den geringsten Ausgabebetrag ausgegeben werden, so ist der Mindestbetrag, unter dem sie nicht ausgegeben werden sollen, im Beschluß über die Erhöhung des Grundkapitals festzusetzen.“
  * § 149 Abs 4 Satz 1: „Das Grundkapital darf nicht erhöht werden, solange noch ausstehende Einlagen auf das bisherige Grundkapital geleistet werden können.“
  * § 149 Abs 4 Satz 2: „Für Versicherungsgesellschaften kann die Satzung etwas anderes bestimmen.“
  * § 149 Abs 4 Satz 3: „Stehen Einlagen in verhältnismäßig unerheblichem Umfang aus, so hindert dies die Erhöhung des Grundkapitals nicht.“
* **§ 150 AktG:**
  * § 150 Abs 1 Satz 1: „Wird eine Sacheinlage (§ 20 Abs. 2) gemacht, so müssen ihr Gegenstand, die Person, von der die Gesellschaft den Gegenstand erwirbt, sowie bei Nennbetragsaktien der Nennbetrag, bei Stückaktien die Zahl und der Ausgabebetrag der bei der Sacheinlage zu gewährenden Aktien im Beschluß über die Erhöhung des Grundkapitals festgesetzt werden.“
  * § 150 Abs 1 Satz 2: „Der Beschluß kann nur gefaßt werden, wenn die Einbringung von Sacheinlagen in der Tagesordnung ausdrücklich angekündigt worden ist.“
  * § 150 Abs 2 Satz 1: „Ohne diese Festsetzung sind Vereinbarungen über Sacheinlagen und die Rechtshandlungen zu ihrer Ausführung der Gesellschaft gegenüber unwirksam.“
  * § 150 Abs 2 Satz 2: „Ist die Durchführung der Erhöhung des Grundkapitals eingetragen, so wird ihre Gültigkeit durch diese Unwirksamkeit nicht berührt.“
  * § 150 Abs 2 Satz 3: „Der Aktionär bleibt verpflichtet, den Ausgabebetrag der Aktien einzuzahlen.“
  * § 150 Abs 2 Satz 4: „Die Unwirksamkeit kann durch Satzungsänderung nicht geheilt werden, nachdem die Durchführung der Erhöhung des Grundkapitals in das Firmenbuch eingetragen worden ist.“
  * § 150 Abs 3 Satz 1: „Bei Kapitalerhöhungen mit Sacheinlagen hat eine Prüfung durch einen oder mehrere Prüfer stattzufinden.“
  * § 150 Abs 3 Satz 2: „§ 25 Abs. 3 bis 5, §§ 26, 27, 42 und 44 gelten sinngemäß.“
* **§ 151 AktG:**
  * § 151 Abs 1 Satz 1: „Der Vorstand und der Vorsitzende des Aufsichtsrats oder dessen Stellvertreter haben den Beschluß über die Erhöhung des Grundkapitals zur Eintragung in das Firmenbuch anzumelden.“
  * § 151 Abs 1 Satz 2: „Der Bericht über die Prüfung der Sacheinlagen (§ 150 Abs. 3) ist der Anmeldung beizufügen.“
  * § 151 Abs 2: „In der Anmeldung ist anzugeben, welche Einlagen auf das bisherige Grundkapital rückständig sind und warum sie nicht geleistet werden können.“
  * § 151 Abs 3 Satz 1: „Das Gericht hat die Eintragung abzulehnen, wenn die Prüfer erklären oder wenn es offensichtlich ist, daß der Wert der Sacheinlagen nicht unwesentlich hinter dem Ausgabebetrag der dafür zu gewährenden Aktien zurückbleibt.“
  * § 151 Abs 3 Satz 2: „Das Gericht hat den Beteiligten vorher Gelegenheit zu geben, den Beanstandungen abzuhelfen.“
* **§ 152 AktG:**
  * § 152 Abs 1 Satz 1: „Die Zeichnung der neuen Aktien geschieht durch schriftliche Erklärung (Zeichnungsschein), aus der die Beteiligung nach der Zahl und bei Nennbetragsaktien dem Nennbetrag sowie, wenn mehrere Gattungen ausgegeben werden, der Gattung der Aktien hervorgehen muß.“
  * § 152 Abs 1 Satz 2: „Der Zeichnungsschein ist doppelt auszustellen; er hat zu enthalten:“
  * § 152 Abs 1 Z 1: „den Tag, an dem die Erhöhung des Grundkapitals beschlossen ist;“
  * § 152 Abs 1 Z 2: „den Ausgabebetrag der Aktien, den Betrag der festgesetzten Einzahlungen sowie den Umfang von Nebenverpflichtungen;“
  * § 152 Abs 1 Z 3: „die im Fall der Kapitalerhöhung mit Sacheinlagen vorgesehenen Festsetzungen und, wenn mehrere Gattungen ausgegeben werden, den auf jede Aktiengattung entfallenden Betrag des Grundkapitals;“
  * § 152 Abs 1 Z 4: „den Zeitpunkt, an dem die Zeichnung unverbindlich wird, wenn nicht bis dahin die Durchführung der Erhöhung des Grundkapitals eingetragen worden ist.“
  * § 152 Abs 2: „Zeichnungsscheine, die diese Angaben nicht vollständig oder die außer dem Vorbehalt im Abs. 1 Z 4 Beschränkungen der Verpflichtung des Zeichners enthalten, sind nichtig.“
  * § 152 Abs 3: „Ist die Durchführung der Erhöhung des Grundkapitals eingetragen, so kann sich der Zeichner auf die Nichtigkeit oder Unverbindlichkeit des Zeichnungsscheins nicht berufen, wenn er auf Grund des Zeichnungsscheins als Aktionär Rechte ausgeübt oder Verpflichtungen erfüllt hat.“
  * § 152 Abs 4: „Jede nicht im Zeichnungsschein enthaltene Beschränkung ist der Gesellschaft gegenüber unwirksam.“
* **§ 153 AktG:**
  * § 153 Abs 1 Satz 1: „Jedem Aktionär muß auf sein Verlangen ein seinem Anteil an dem bisherigen Grundkapital entsprechender Teil der neuen Aktien zugeteilt werden.“
  * § 153 Abs 1 Satz 2: „Für die Ausübung des Bezugsrechts ist eine Frist von mindestens zwei Wochen zu bestimmen.“
  * § 153 Abs 2: „Der Vorstand hat den Ausgabebetrag und zugleich eine nach Abs. 1 bestimmte Frist gemäß § 18 zu veröffentlichen.“
  * § 153 Abs 3 Satz 1: „Das Bezugsrecht kann ganz oder teilweise nur im Beschluß über die Erhöhung des Grundkapitals ausgeschlosssen werden.“
  * § 153 Abs 3 Satz 2: „In diesem Fall bedarf der Beschluß neben den in Gesetz oder Satzung für die Kapitalerhöhung aufgestellten Erfordernissen einer Mehrheit, die mindestens drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals umfaßt.“
  * § 153 Abs 3 Satz 3: „Die Satzung kann diese Mehrheit durch eine größere Kapitalmehrheit ersetzen und noch andere Erfordernisse aufstellen.“
  * § 153 Abs 4 Satz 1: „Ein Beschluß, durch den das Bezugsrecht ganz oder teilweise ausgeschlossen wird, kann nur gefaßt werden, wenn diese Ausschließung in der Tagesordnung ausdrücklich angekündigt worden ist.“
  * § 153 Abs 4 Satz 2: „Der Vorstand hat der Hauptversammlung einen schriftlichen Bericht über den Grund für den teilweisen oder vollständigen Ausschluß des Bezugsrechts vorzulegen; in dem Bericht ist der vorgeschlagene Ausgabebetrag zu begründen.“
  * § 153 Abs 4 Satz 3: „Sollen die neuen Aktien zur Bedienung von Aktienoptionen an Arbeitnehmer, leitende Angestellte und Mitglieder des Vorstands oder des Aufsichtsrats der Gesellschaft oder eines mit ihr verbundenen Unternehmens verwendet werden, so hat der Bericht § 159 Abs. 2 Z 3 zu entsprechen.“
  * § 153 Abs 5: „Die vorrangige Ausgabe von Aktien an Arbeitnehmer, leitende Angestellte und Mitglieder des Vorstands oder des Aufsichtsrats der Gesellschaft oder eines mit ihr verbundenen Unternehmens stellt einen ausreichenden Grund für den Ausschluss des Bezugsrechts dar.“
  * § 153 Abs 6 Satz 1: „Als Ausschluß des Bezugsrechts ist es nicht anzusehen, wenn nach dem Beschluß über die Kapitalerhöhung die neuen Aktien von einem Kreditinstitut mit der Verpflichtung übernommen werden sollen, sie den Aktionären zum Bezug anzubieten.“
  * § 153 Abs 6 Satz 2: „Der Vorstand hat das mittelbare Bezugsangebot unter Angabe des für die Aktien zu leistenden Entgelts und einer für die Annahme gesetzten Frist gemäß § 18 bekanntzumachen.“
* **§ 154 AktG:**
  * § 154 Abs 1: „Rechte auf den Bezug neuer Aktien können nur unter Vorbehalt des Bezugsrechts der Aktionäre (§ 153) zugesichert werden.“
  * § 154 Abs 2: „Zusicherungen vor dem Beschluß über die Erhöhung des Grundkapitals sind der Gesellschaft gegenüber unwirksam.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, Rechtssätze: § 149 (2, beide gelesen), § 150 (7), § 151 (3), § 152 (2), § 153 (2), § 154 (0). Volltextsuche ‚Ausschluss Bezugsrecht sachliche Rechtfertigung‘ (4 Entscheidungen), ‚Sacheinlageprüfung Kapitalerhöhung‘ (7). VwGH und VfGH: nicht abgefragt. Die Rechtssätze RS0123693 und RS0120539 stehen bei `AktG.Gruendungshaftung39`.

* § 149 Abs 1, OGH **RS0118262** (`ECLI:AT:OGH0002:2003:RS0118262`, 3Ob152/02b): »Die in der Satzung einer Aktiengesellschaft bestimmte generelle Herabsetzung von Mehrheitserfordernissen für Hauptversammlungsbeschlüsse im nach dem AktG höchstzulässigen Ausmaß ist auch für ordentliche Kapitalerhöhung zulässig, selbst wenn dies in der Satzungsbestimmung nicht ausdrücklich erwähnt ist.« Einordnung: gerechnet (`Kapitalmehrheit.einfach`).
* § 149, OGH **RS0118263** (`ECLI:AT:OGH0002:2003:RS0118263`, 3Ob152/02b): »Ein Beschluss der Hauptversammlung über eine Kapitalerhöhung muss den Betrag derselben nicht bestimmt nennen.« Einordnung: nicht gerechnet, der Betrag ist in diesem Modul keine Voraussetzung.
* § 150, OGH **RS0123692** (`ECLI:AT:OGH0002:2008:RS0123692`, 1Ob128/07s): »Auf eine Kapitalerhöhung durch Aufrechnung gegen eine bereits bestehende Forderung des künftigen Aktionärs sind die Vorschriften über die Kapitalerhöhung mit Sacheinlagen anzuwenden.« Einordnung: Ob eine Sacheinlage vorliegt, ist Eingabe.
* § 150 Abs 3, OGH **RS0123694** (`ECLI:AT:OGH0002:2008:RS0123694`, 1Ob128/07s): »ob sie auch insoweit „vollwertig" ist, als der Schuldner in der Lage ist, diese vollständig zu erfüllen.« Einordnung: Inhalt der Prüfung; nicht gerechnet.
* § 152, OGH **RS0049457** (`ECLI:AT:OGH0002:1970:RS0049457`, 7Ob62/70): »Jede nicht dieser Form entsprechende Zeichnungserklärung wäre nichtig.« Einordnung: gerechnet (`zeichnungNichtig152`). Das Bezugsrecht selbst kann nach demselben Satz formlos ausgeübt werden; die Ausübung ist nicht gerechnet.
* § 153, OGH **RS0118264** (`ECLI:AT:OGH0002:2003:RS0118264`, 3Ob152/02b): »Einem Ausschluss des gesetzlichen Bezugsrechts stehen solche Erschwerungen des Bezugsrechts gleich, welche die einzelnen Aktionäre nicht rechtlich, aber tatsächlich hindern, von ihrem Bezugsrecht Gebrauch zu machen.« Einordnung: gerechnet als Wertung (`giltAlsAusschluss153`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **§ 149 Abs 1 Satz 2:** ‚eine andere Kapitalmehrheit‘: Ob eine Klausel, die die Hälfte oder weniger genügen lässt, wegfällt und das Gesetz gilt, sagt der Text nicht (`kapitalErreicht` antwortet zwischen der Hälfte und drei Vierteln offen).
* **§ 150 Abs 1 Satz 1:** ‚bei Stückaktien die Zahl und der Ausgabebetrag‘: Ob der Ausgabebetrag auch bei Nennbetragsaktien festzusetzen ist, bleibt offen (`fehlendeFestsetzungen150`); § 161 sagt ausdrücklich ‚jeweils‘.
* **§ 152 Abs 1 Satz 2:** Ob ein Schein, der nicht doppelt ausgestellt ist, nichtig ist, sagt Abs 2 nicht (er nennt Angaben und Beschränkungen; `zeichnungNichtig152` antwortet offen).
* **§ 153 Abs 3:** Eine sachliche Rechtfertigung des Ausschlusses steht nicht im Text. Gefunden wurde eine Aussage des OGH nur zum genehmigten Kapital (6Ob178/22b); `ausschlussZulaessig153` antwortet bei verneinter Rechtfertigung offen.

## Befunde

* **Kapitalerhöhung:** Die AG gibt neue Aktien aus. Dafür braucht es einfache Stimmenmehrheit und drei Viertel des vertretenen Kapitals, die Satzung kann die Kapitalmehrheit ändern (`mehrheiten_ag149`). Ohne Satzungsklausel ist das dieselbe Regel wie für die Satzungsänderung (`erhoehung_wie_satzungsaenderung_ag149`).
* **Sacheinlage:** Zahlt jemand mit Sachen statt mit Geld, muss der Beschluss Sache, Person und Aktien nennen. Fehlt das, ist die Vereinbarung unwirksam; nach Eintragung bleibt die Erhöhung gültig und die Einzahlung in Geld geschuldet (`sacheinlage_folgen_ag150`).
* **Zeichnungsschein:** Das ist die schriftliche Erklärung, neue Aktien zu übernehmen. Fehlt eine Angabe, ist er nichtig (`zeichnung_ag152`). Ist die Erhöhung bis zum genannten Tag nicht eingetragen, ist er unverbindlich (`unverbindlichkeit_ag152`).
* **Bezugsrecht (`bezugsverhaeltnis_ag153`):** Wer Aktien hat, darf im selben Verhältnis neue beziehen, mindestens zwei Wochen lang. Ein Ausschluss geht nur im Erhöhungsbeschluss mit Ankündigung, Bericht und drei Vierteln (`ausschluss_ag153`); die Vorzugsaktionäre behalten ihr Recht auf neue gleichrangige Aktien (`vorzug_bezug_unentziehbar_ag153`).

**Annahmen:** (1) Eine Satzungsklausel zur Kapitalmehrheit ist ein Bruch oder die einfache Mehrheit; ein Bruch von höchstens der Hälfte ist keine Kapitalmehrheit. Ein Bruch mit Nenner oder Zähler null gibt keine Antwort; ein Bruch über eins (mehr als das ganze vertretene Kapital) gibt `offen`, weil der Text nicht sagt, ob die Klausel dann unbeachtlich ist oder den Beschluss hindert (gilt für alle Bestimmungen, die diesen Baustein verwenden). (2) Die Bezugsfrist misst sich vom Beginn bis zum Ende; ‚mindestens zwei Wochen‘ heißt Ende frühestens 14 Tage nach Beginn. (3) ‚Unerheblich‘ und ‚noch geleistet werden können‘ sind Wertungen. (4) Ob eine Beschränkung im Zeichnungsschein vorliegt, ist Eingabe.

## Nicht modelliert

* @nicht-modelliert p150/abs3/satz2: Verweisung auf §§ 25 Abs 3 bis 5, 26, 27, 42 und 44 für die Prüfer; dort gerechnet (Module zur Gründung) und hier nicht wiederholt.

Übergang: § 262 Abs 16 AktG (Hauptversammlung vor dem 1. August 2009 einberufen: altes Recht) ist für § 150 Abs 1 und § 153 Abs 4 gerechnet (`Abstimmungsergebnis128.seitHV`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 149, 150, 151, 152, 153, 154 AktG | `erhoehung_wie_satzungsaenderung_ag149`, `mehrheiten_ag149`, `gattungen_ag149`

namespace AustrianLawLean.AktG.Kapitalerhoehung149

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.AktG.GruenderFirma (seit fassung2009)
open AustrianLawLean.AktG.Grundzuege (einfacheMehrheit dreiViertelKapital satzungsaenderungBeschlossen Aktienart)
open AustrianLawLean.AktG.Abstimmungsergebnis128 (seitHV)

/-! ## Mehrheiten (§ 149 Abs 1, § 153 Abs 3, § 160 Abs 1) -/

/-- Die Kapitalmehrheit, die die Satzung festsetzt. -/
inductive Kapitalmehrheit where
  /-- Die Satzung sagt nichts. -/
  | gesetzlich
  /-- Mehr als die Hälfte des vertretenen Kapitals (RS0118262). -/
  | einfach
  /-- Mindestens `zaehler`/`nenner` des vertretenen Kapitals. -/
  | bruch (zaehler nenner : Nat)
  deriving DecidableEq, Repr

/-- Ist die Kapitalmehrheit erreicht? Nenner oder Zähler null: keine Antwort (`none`). Eine Quote über eins ist `offen` (ob die Klausel dann unbeachtlich ist oder den Beschluss hindert, sagt der Text nicht). Ein Bruch von höchstens der Hälfte
    ist keine Kapitalmehrheit: Ab drei Vierteln ja (auch nach dem Gesetz), bis zur Hälfte nein, dazwischen `offen` (ob die Klausel dann wegfällt und
    das Gesetz gilt, sagt der Text nicht). Mehr Ja-Kapital als vertretenes ist eine unmögliche Eingabe (`none`). Der gemeinsame Baustein für die
    Kapitalmehrheiten der §§ 149, 153, 160, 169, 174, 175, 203, 215, 221, 237, 238 und 239 (ohne Klausel wie § 146 mit `Grundzuege.dreiViertelKapital`, das auch § 45 verwendet). -/
def kapitalErreicht (m : Kapitalmehrheit) (jaKapital vertreten : Nat) : Option Wertung :=
  if vertreten < jaKapital then none else
  match m with
  | .gesetzlich => (dreiViertelKapital jaKapital vertreten).map Wertung.ofBool
  | .einfach => some (Wertung.ofBool (decide (0 < vertreten) && decide (vertreten < 2 * jaKapital)))
  | .bruch z n =>
      if n = 0 then none
      else if n < z then some .offen
      else if z = 0 then none
      else if 2 * z ≤ n then
        some (if 0 < vertreten && 3 * vertreten ≤ 4 * jaKapital then .ja else if 2 * jaKapital ≤ vertreten then .nein else .offen)
      else some (Wertung.ofBool (decide (0 < vertreten) && decide (z * vertreten ≤ n * jaKapital)))

/-- Die gemeinsame Bauart für Beschlüsse mit Kapitalmehrheit (§ 149 Abs 1, § 160 Abs 1): einfache Stimmenmehrheit (§ 121 Abs 2) und Kapitalmehrheit. -/
def mehrheit149 (satzung : Kapitalmehrheit) (ja nein jaKapital vertreten : Nat) : Option Wertung :=
  (kapitalErreicht satzung jaKapital vertreten).map (Wertung.und (Wertung.ofBool (einfacheMehrheit ja nein)))

/-- **§ 149 Abs 1:** Ist der Erhöhungsbeschluss gefasst? Einfache Stimmenmehrheit und Kapitalmehrheit (`mehrheit149`); die Satzung kann die drei Viertel
    durch eine andere, auch kleinere, Kapitalmehrheit ersetzen.
    * @key p149/abs1/satz1
    * @key p149/abs1/satz2 -/
def erhoehungBeschlossen149 (tag : Datum) (satzung : Kapitalmehrheit) (ja nein jaKapital vertreten : Nat) : Option (Option Wertung) :=
  seit fassung2009 tag (mehrheit149 satzung ja nein jaKapital vertreten)

/-- Die Kapitalmehrheit, wenn die Satzung die drei Viertel **nur durch eine größere** ersetzen darf (§ 153 Abs 3 Satz 3, § 160 Abs 1 Satz 1): Eine
    kleinere ist unbeachtlich. Nenner null und eine Quote über eins bleiben stehen, damit `kapitalErreicht` sie gleich behandelt wie in § 149 (`none` bzw. `offen`). -/
def nurGroesser (m : Kapitalmehrheit) : Kapitalmehrheit :=
  match m with
  | .bruch z n => if 3 * n ≤ 4 * z then .bruch z n else .gesetzlich
  | _ => .gesetzlich

/-- **§ 149 Abs 2:** Bei mehreren Gattungen stimmberechtigter Aktien braucht jede in gesonderter Abstimmung die Mehrheit des Abs 1. Je Gattung `(ja,
    nein, jaKapital, vertreten)`. Bei nur einer Gattung gibt es keinen Sonderbeschluss. Die Satzungsmehrheit gilt für alle; Nenner oder Zähler null ergibt keine Antwort (`none`), eine Quote über eins `offen`.
    * @key p149/abs2 -/
def gattungenZugestimmt149 (tag : Datum) (satzung : Kapitalmehrheit) (gattungen : List (Nat × Nat × Nat × Nat)) : Option Ausgang :=
  if gattungen.length ≤ 1 then seit fassung2009 tag .nichtGeregelt
  else (gattungen.mapM (fun g => mehrheit149 satzung g.1 g.2.1 g.2.2.1 g.2.2.2)).bind (fun ws =>
    seit fassung2009 tag (notwendigeBedingung (ws.foldl Wertung.und .ja)))

/-! ## Mindestbetrag, ausstehende Einlagen, Stückaktien (§ 149 Abs 1, 3, 4) -/

/-- **§ 149 Abs 3:** Fehlt der Mindestbetrag? Nötig, wenn die Aktien für mehr als den geringsten Ausgabebetrag ausgegeben werden sollen.
    * @key p149/abs3 -/
def mindestbetragFehlt149 (tag : Datum) (ueberGeringstem : Bool) (mindestbetrag : Option Nat) : Option Bool :=
  seit fassung2009 tag (ueberGeringstem && mindestbetrag.isNone)

/-- **§ 149 Abs 4:** Sperrt die ausstehende Einlage die Erhöhung? Solange noch ausstehende Einlagen geleistet werden können (`leistbar`), nicht bei
    verhältnismäßig unerheblichem Umfang und nicht bei einer Versicherungsgesellschaft, deren Satzung etwas anderes bestimmt.
    * @key p149/abs4/satz1
    * @key p149/abs4/satz2
    * @key p149/abs4/satz3 -/
def ausstehendeSperren149 (tag : Datum) (ausstehend : Nat) (leistbar unerheblich : Wertung) (versicherung satzungAnders : Bool) : Option Ausgang :=
  seit fassung2009 tag
    (if ausstehend = 0 || (versicherung && satzungAnders) then .nichtGeregelt
     else ausschlussWenn (Wertung.und leistbar (Wertung.nicht unerheblich)))

/-- **§ 149 Abs 1 Satz 3:** Bei Stückaktien muss die Zahl der Aktien im Verhältnis des Erhöhungsbetrags zum bisherigen Grundkapital steigen; ohne
    Grundkapital oder alte Aktien nichts zu rechnen (`none`).
    * @key p149/abs1/satz3 -/
def stueckVerhaeltnisGewahrt149 (grundkapital erhoehung anzahlAlt anzahlNeu : Nat) : Option Bool :=
  if grundkapital = 0 || anzahlAlt = 0 then none else some (decide (anzahlNeu * grundkapital = anzahlAlt * erhoehung))

/-! ## Sacheinlagen (§ 150; gemeinsame Bauart mit § 161) -/

/-- Was der Beschluss festsetzen muss. -/
inductive Festsetzung150 where
  | gegenstand
  | person
  | nennbetrag
  | zahl
  | ausgabebetrag
  deriving DecidableEq, Repr

/-- Die fehlenden Festsetzungen: bei Nennbetragsaktien der Nennbetrag, bei Stückaktien die Zahl und der Ausgabebetrag. `ausgabebetragAuchBeiNennbetrag`:
    ‚jeweils der Ausgabebetrag‘ (so § 161 Abs 1; bei § 150 offen, siehe `ausgabebetragBeiNennbetrag150`). -/
def fehlendeFestsetzungen (art : Aktienart) (ausgabebetragAuchBeiNennbetrag gegenstand person nennbetrag zahl ausgabebetrag : Bool) :
    List Festsetzung150 :=
  (if gegenstand then [] else [.gegenstand]) ++ (if person then [] else [.person]) ++
    (match art with
     | .nennbetrag => (if nennbetrag then [] else [.nennbetrag]) ++
         (if ausgabebetragAuchBeiNennbetrag && !ausgabebetrag then [.ausgabebetrag] else [])
     | .stueck => (if zahl then [] else [.zahl]) ++ (if ausgabebetrag then [] else [.ausgabebetrag]))

/-- Der Befund nach § 150 Abs 1: was sicher fehlt und was nach dem Wortlaut offen ist. -/
structure Festsetzungsbefund150 where
  /-- Fehlende Festsetzungen. -/
  fehlt : List Festsetzung150
  /-- Nicht festgesetzt, aber offen, ob nötig. -/
  offen : List Festsetzung150
  deriving DecidableEq, Repr

/-- **§ 150 Abs 1 Satz 1:** Fehlende Festsetzungen im Erhöhungsbeschluss. Bei Nennbetragsaktien ist offen, ob auch der Ausgabebetrag festzusetzen ist
    (Wortlaut ‚bei Nennbetragsaktien der Nennbetrag, bei Stückaktien die Zahl und der Ausgabebetrag‘; in § 161 steht ‚jeweils‘); fehlt er, steht er
    in `offen`.
    * @key p150/abs1/satz1 -/
def fehlendeFestsetzungen150 (einberufen tag : Datum) (art : Aktienart) (gegenstand person nennbetrag zahl ausgabebetrag : Bool) :
    Option Festsetzungsbefund150 :=
  seitHV einberufen tag ⟨fehlendeFestsetzungen art false gegenstand person nennbetrag zahl ausgabebetrag,
    if art == .nennbetrag && !ausgabebetrag then [.ausgabebetrag] else []⟩

/-- **§ 150 Abs 1 Satz 2, § 161 Abs 1 Satz 3:** Kann der Beschluss gefasst werden? Nur wenn die Einbringung von Sacheinlagen in der Tagesordnung
    ausdrücklich angekündigt ist. Ohne Sacheinlage sagt der Satz nichts.
    * @key p150/abs1/satz2 -/
def sacheinlageAngekuendigt150 (einberufen tag : Datum) (sacheinlage angekuendigt : Bool) : Option Ausgang :=
  seitHV einberufen tag (if !sacheinlage then .nichtGeregelt else notwendigeBedingung (Wertung.ofBool angekuendigt))

/-- Was aus einer fehlenden Festsetzung folgt. -/
structure SacheinlageFolge where
  /-- Sind die Vereinbarungen und Ausführungshandlungen der Gesellschaft gegenüber unwirksam? -/
  vereinbarungUnwirksam : Ausgang
  /-- Bleibt die Gültigkeit der Erhöhung unberührt? -/
  gueltigkeitUnberuehrt : Ausgang
  /-- Bleibt der Aktionär zur Einzahlung des Ausgabebetrags verpflichtet? -/
  einzahlungPflicht : Ausgang
  /-- Kann die Unwirksamkeit durch Satzungsänderung geheilt werden (`ausgeschlossen`: nein)? -/
  heilbar : Ausgang
  deriving DecidableEq, Repr

/-- Die gemeinsame Bauart für § 150 Abs 2 und § 161 Abs 2: Ist die Sacheinlage festgesetzt, sagt der Absatz nichts. Sonst sind Vereinbarungen
    unwirksam; nach dem Ereignis (§ 150: Eintragung der Durchführung; § 161: Ausgabe der Bezugsaktien) bleibt die Erhöhung gültig und ist nicht
    heilbar; vorher sagt der Absatz dazu nichts. Die Einzahlungspflicht steht in einem eigenen Satz ohne Zeitangabe; vor dem Ereignis ist offen, ob
    es schon einen Aktionär gibt. -/
def sacheinlageFolge (festgesetzt ereignis : Bool) : SacheinlageFolge :=
  if festgesetzt then ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩
  else ⟨.besteht, if ereignis then .besteht else .nichtGeregelt, if ereignis then .besteht else .offen,
    if ereignis then .ausgeschlossen else .nichtGeregelt⟩

/-- **§ 150 Abs 2:** Folgen der fehlenden Festsetzung; `durchfuehrungEingetragen` ist das Ereignis.
    * @key p150/abs2/satz1
    * @key p150/abs2/satz2
    * @key p150/abs2/satz3
    * @key p150/abs2/satz4 -/
def sacheinlageOhneFestsetzung150 (tag : Datum) (festgesetzt durchfuehrungEingetragen : Bool) : Option SacheinlageFolge :=
  seit fassung2009 tag (sacheinlageFolge festgesetzt durchfuehrungEingetragen)

/-- **§ 150 Abs 3 Satz 1:** Muss geprüft werden? Bei Kapitalerhöhungen mit Sacheinlagen. Die Vorschriften über die Prüfer (§ 25 Abs 3 bis 5,
    §§ 26, 27, 42, 44) gelten sinngemäß (Satz 2).
    * @key p150/abs3/satz1 -/
def sacheinlagePruefungNoetig150 (tag : Datum) (mitSacheinlage : Bool) : Option Ausgang :=
  seit fassung2009 tag (folgeWenn (Wertung.ofBool mitSacheinlage))

/-! ## Anmeldung des Beschlusses (§ 151; gemeinsame Bauart mit § 155 und § 162) -/

/-- **§ 151 Abs 1 Satz 1, § 155 Abs 1, § 162 Abs 1:** Melden an: der Vorstand und der Vorsitzende des Aufsichtsrats oder dessen Stellvertreter. -/
def anmelderVollzaehlig (vorstand vorsitzendOderStellvertreterAR : Bool) : Bool := vorstand && vorsitzendOderStellvertreterAR

/-- Was der Anmeldung nach § 151 fehlen kann. -/
inductive Anmeldeangabe151 where
  | anmelder
  | pruefbericht
  | rueckstaende
  | gruende
  deriving DecidableEq, Repr

/-- **§ 151 Abs 1 und 2:** Was fehlt. Bei Sacheinlagen gehört der Prüfbericht dazu. Anzugeben sind die rückständigen Einlagen und warum sie nicht
    geleistet werden können (bei keinem Rückstand entfällt beides).
    * @key p151/abs1/satz1
    * @key p151/abs1/satz2
    * @key p151/abs2 -/
def fehlendeAnmeldung151 (tag : Datum) (vorstand vorsitzAR mitSacheinlage pruefbericht rueckstand angegeben gruende : Bool) :
    Option (List Anmeldeangabe151) :=
  seit fassung2009 tag ((if anmelderVollzaehlig vorstand vorsitzAR then [] else [.anmelder]) ++
    (if mitSacheinlage && !pruefbericht then [.pruefbericht] else []) ++
    (if rueckstand && !angegeben then [.rueckstaende] else []) ++ (if rueckstand && !gruende then [.gruende] else []))

/-- **§ 151 Abs 3 Satz 1:** Muss das Gericht die Eintragung ablehnen? Gleicher Wortlaut wie bei § 31 Abs 2 zum Wert
    (`PruefungAnmeldung.ablehnungWegenWert31`): Prüfer erklären oder offensichtlich ist, dass der Wert nicht unwesentlich hinter dem Ausgabebetrag der
    zu gewährenden Aktien zurückbleibt.
    * @key p151/abs3/satz1 -/
def ablehnungWegenWert151 (tag : Datum) (prueferErklaeren offensichtlich : Bool) (wert ausgabebetrag : Nat) (nichtUnwesentlich : Wertung) : Option Ausgang :=
  AustrianLawLean.AktG.PruefungAnmeldung.ablehnungWegenWert31 tag prueferErklaeren offensichtlich wert ausgabebetrag nichtUnwesentlich

/-- **§ 151 Abs 3 Satz 2:** Vor der Ablehnung bekommen die Beteiligten Gelegenheit zur Abhilfe; `ablehnung` ist das Ergebnis der Ablehnungsprüfung.
    * @key p151/abs3/satz2 -/
def abhilfeVorAblehnung151 (tag : Datum) (ablehnung : Ausgang) : Option Ausgang :=
  seit fassung2009 tag (match ablehnung with | .besteht => .besteht | .offen => .offen | _ => .nichtGeregelt)

/-! ## Zeichnungsschein (§ 152; gemeinsame Bauart mit der Bezugserklärung § 165) -/

/-- Die Angaben, die die Erklärung enthält (`true`: steht drin). -/
structure Zeichnungsinhalt152 where
  zahl : Bool
  nennbetrag : Bool
  gattung : Bool
  beschlusstag : Bool
  ausgabebetragEinzahlungenNebenpflichten : Bool
  sacheinlageFestsetzungen : Bool
  kapitalJeGattung : Bool
  unverbindlichkeitszeitpunkt : Bool
  /-- Doppelt ausgestellt (§ 152 Abs 1 Satz 2). -/
  doppelt : Bool
  deriving DecidableEq, Repr

/-- Die fehlende Angabe oder Ausfertigung. -/
inductive Zeichnungsmangel152 where
  | zahl
  | nennbetrag
  | gattung
  | beschlusstag
  | betraege
  | sacheinlage
  | kapitalJeGattung
  | unverbindlichkeit
  /-- Nicht doppelt ausgestellt. -/
  | ausfertigung
  deriving DecidableEq, Repr

/-- **§ 152 Abs 1:** Was der Zeichnungsschein an Angaben und an der doppelten Ausstellung vermissen lässt. Nennbetrag nur bei Nennbetragsaktien, Gattung und Kapital je Gattung nur bei
    mehreren Gattungen, Sacheinlage-Festsetzungen nur bei Sacheinlagen.
    * @key p152/abs1/satz1
    * @key p152/abs1/satz2
    * @key p152/abs1/z1
    * @key p152/abs1/z2
    * @key p152/abs1/z3
    * @key p152/abs1/z4 -/
def fehlendeZeichnung152 (tag : Datum) (art : Aktienart) (mehrereGattungen mitSacheinlage : Bool) (i : Zeichnungsinhalt152) :
    Option (List Zeichnungsmangel152) :=
  seit fassung2009 tag ((if i.zahl then [] else [.zahl]) ++ (if art == .nennbetrag && !i.nennbetrag then [.nennbetrag] else []) ++
    (if mehrereGattungen && !i.gattung then [.gattung] else []) ++ (if i.beschlusstag then [] else [.beschlusstag]) ++
    (if i.ausgabebetragEinzahlungenNebenpflichten then [] else [.betraege]) ++
    (if mitSacheinlage && !i.sacheinlageFestsetzungen then [.sacheinlage] else []) ++
    (if mehrereGattungen && !i.kapitalJeGattung then [.kapitalJeGattung] else []) ++
    (if i.unverbindlichkeitszeitpunkt then [] else [.unverbindlichkeit]) ++ (if i.doppelt then [] else [.ausfertigung]))

/-- **§ 152 Abs 1 und 2:** Ist der Schein nichtig? Ja ohne Schriftform (RS0049457), bei unvollständigen Angaben (`fehlende` aus `fehlendeZeichnung152`)
    oder bei anderen Beschränkungen als dem Vorbehalt des Abs 1 Z 4. Fehlt nur die zweite Ausfertigung: `offen` (Abs 2 nennt sie nicht).
    * @key p152/abs1/satz1
    * @key p152/abs2 -/
def zeichnungNichtig152 (tag : Datum) (schriftlich : Bool) (fehlende : List Zeichnungsmangel152) (weitereBeschraenkung : Bool) : Option Wertung :=
  seit fassung2009 tag (if !schriftlich || fehlende.any (fun m => m != .ausfertigung) || weitereBeschraenkung then .ja
    else if fehlende.contains .ausfertigung then .offen else .nein)

/-- **§ 152 Abs 1 Z 4:** Ist die Zeichnung am Tag `tag` unverbindlich? Wenn bis zum genannten Zeitpunkt die Durchführung nicht eingetragen ist.
    * @key p152/abs1/z4 -/
def unverbindlich152 (zeitpunkt : Datum) (durchfuehrungEingetragen : Option Datum) (tag : Datum) : Option Bool :=
  seit fassung2009 tag (Datum.lt zeitpunkt tag &&
    (match durchfuehrungEingetragen with | some e => Datum.lt zeitpunkt e | none => true))

/-- Die gemeinsame Bauart für § 152 Abs 3 und § 165 Abs 3: Nach dem Ereignis (Eintragung der Durchführung bzw. Ausgabe der Bezugsaktien) kann sich der
    Erklärende auf den Mangel nicht berufen, wenn er als Aktionär Rechte ausgeübt oder Verpflichtungen erfüllt hat. Sonst sagt der Absatz nichts. -/
def berufungAusgeschlossen (ereignis rechteAusgeuebt pflichtenErfuellt : Bool) : Ausgang :=
  ausschlussWenn (Wertung.ofBool (ereignis && (rechteAusgeuebt || pflichtenErfuellt)))

/-- **§ 152 Abs 3:** Kann sich der Zeichner noch auf Nichtigkeit oder Unverbindlichkeit berufen?
    * @key p152/abs3 -/
def zeichnerBerufung152 (tag : Datum) (durchfuehrungEingetragen rechteAusgeuebt pflichtenErfuellt : Bool) : Option Ausgang :=
  seit fassung2009 tag (berufungAusgeschlossen durchfuehrungEingetragen rechteAusgeuebt pflichtenErfuellt)

/-- **§ 152 Abs 4, § 165 Abs 4:** Ist eine Beschränkung, die nicht in der Erklärung steht, der Gesellschaft gegenüber unwirksam?
    * @key p152/abs4 -/
def zusatzUnwirksam (tag : Datum) (nichtImScheinEnthalten : Bool) : Option Ausgang :=
  seit fassung2009 tag (folgeWenn (Wertung.ofBool nichtImScheinEnthalten))

/-! ## Bezugsrecht (§ 153) -/

/-- **§ 153 Abs 1 Satz 1:** Der Teil der neuen Aktien, der dem Anteil am bisherigen Grundkapital entspricht: ganze Aktien und der Rest (Zähler über dem
    alten Kapital bzw. der alten Aktienzahl). Was mit Spitzen geschieht, sagt der Text nicht. `none` ohne alten Bestand oder bei mehr Besitz als Bestand.
    * @key p153/abs1/satz1 -/
def bezugsAnteil153 (tag : Datum) (eigene alteGesamt neue : Nat) : Option (Nat × Nat) :=
  if alteGesamt = 0 || alteGesamt < eigene then none
  else seit fassung2009 tag (eigene * neue / alteGesamt, eigene * neue % alteGesamt)

/-- **§ 153 Abs 1 Satz 2:** Die Bezugsfrist beträgt mindestens zwei Wochen.
    * @key p153/abs1/satz2 -/
def bezugsfristGenuegt153 (beginn ende : Datum) : Option Bool :=
  seit fassung2009 beginn (Datum.le (Datum.plusTage beginn 14) ende)

/-- Eine Angabe der Veröffentlichung nach § 153 Abs 2. -/
inductive Bekanntmachung153 where
  | ausgabebetrag
  | bezugsfrist
  deriving DecidableEq, Repr

/-- **§ 153 Abs 2:** Der Vorstand veröffentlicht Ausgabebetrag und Frist gemäß § 18; was fehlt.
    * @key p153/abs2 -/
def fehltInVeroeffentlichung153 (tag : Datum) (ausgabebetrag frist : Bool) : Option (List Bekanntmachung153) :=
  seit fassung2009 tag ((if ausgabebetrag then [] else [.ausgabebetrag]) ++ (if frist then [] else [.bezugsfrist]))

/-- **§ 153 (RS0118264):** Eine Erschwerung, die die Entschlussfreiheit zum Bezug wesentlich einschränkt, steht einem Ausschluss gleich. -/
def giltAlsAusschluss153 (wesentlichEingeschraenkt : Wertung) : Ausgang := folgeWenn wesentlichEingeschraenkt

/-- Die Voraussetzungen eines Ausschlusses im Beschluss. -/
structure Ausschluss153 where
  /-- Im Erhöhungsbeschluss selbst. -/
  imErhoehungsbeschluss : Bool
  /-- In der Tagesordnung ausdrücklich angekündigt. -/
  angekuendigt : Bool
  /-- Schriftlicher Bericht des Vorstands über den Grund. -/
  bericht : Bool
  /-- Darin der Ausgabebetrag begründet. -/
  ausgabebetragBegruendet : Bool
  /-- Bericht nach § 159 Abs 2 Z 3, wenn die Aktien Optionen bedienen sollen. -/
  optionenBerichtEntsprechend : Bool
  /-- Die neuen Aktien bedienen Aktienoptionen. -/
  bedientOptionen : Bool
  deriving DecidableEq, Repr

/-- **§ 153 Abs 5:** Die vorrangige Ausgabe an Arbeitnehmer, leitende Angestellte oder Organmitglieder ist ein ausreichender Grund; sonst hängt die
    sachliche Rechtfertigung von den Umständen ab.
    * @key p153/abs5 -/
def grund153 (vorrangigAnMitarbeiter : Bool) (sachlichGerechtfertigt : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool vorrangigAnMitarbeiter) sachlichGerechtfertigt

/-- **§ 153 Abs 3 und 4:** Ist der Ausschluss des Bezugsrechts zulässig? Nur im Erhöhungsbeschluss, mit der Kapitalmehrheit (drei Viertel, Satzung nur
    größer) zusätzlich zu den Erhöhungserfordernissen, Ankündigung und Bericht. Fehlt eines, ausgeschlossen. Die sachliche Rechtfertigung steht nicht
    im Text (RS- und Entscheidungsstand: zum genehmigten Kapital, 6 Ob 178/22b): Ist sie verneint, ist offen, ob das den Beschluss hindert.
    * @key p153/abs3/satz1
    * @key p153/abs3/satz2
    * @key p153/abs3/satz3
    * @key p153/abs4/satz1
    * @key p153/abs4/satz2
    * @key p153/abs4/satz3 -/
def ausschlussZulaessig153 (einberufen tag : Datum) (a : Ausschluss153) (satzung : Kapitalmehrheit) (jaKapital vertreten : Nat) (grund : Wertung) :
    Option Ausgang :=
  (kapitalErreicht (nurGroesser satzung) jaKapital vertreten).bind fun kapital =>
    seitHV einberufen tag
      (if !(a.imErhoehungsbeschluss && a.angekuendigt && a.bericht && a.ausgabebetragBegruendet &&
            (!a.bedientOptionen || a.optionenBerichtEntsprechend)) || kapital = .nein then
         .ausgeschlossen
       else match kapital, grund with
         | .ja, .ja => .nichtGeregelt
         | _, _ => .offen)

/-- **§ 153 Abs 6 Satz 1:** Kein Ausschluss, wenn nach dem Beschluss ein Kreditinstitut die Aktien mit der Verpflichtung übernehmen soll, sie den
    Aktionären anzubieten. `besteht`: es gilt nicht als Ausschluss.
    * @key p153/abs6/satz1 -/
def keinAusschlussDurchKreditinstitut153 (tag : Datum) (kreditinstitut mitAngebotspflicht : Bool) : Option Ausgang :=
  seit fassung2009 tag (folgeWenn (Wertung.ofBool (kreditinstitut && mitAngebotspflicht)))

/-- Eine Angabe des mittelbaren Bezugsangebots nach § 153 Abs 6 Satz 2. -/
inductive Bezugsangebot153 where
  | entgelt
  | annahmefrist
  deriving DecidableEq, Repr

/-- **§ 153 Abs 6 Satz 2:** Was im Bezugsangebot fehlt: das Entgelt und die Annahmefrist, gemäß § 18 bekanntzumachen.
    * @key p153/abs6/satz2 -/
def fehltImMittelbarenAngebot153 (tag : Datum) (entgelt annahmefrist : Bool) : Option (List Bezugsangebot153) :=
  seit fassung2009 tag ((if entgelt then [] else [.entgelt]) ++ (if annahmefrist then [] else [.annahmefrist]))

/-! ## Zusicherungen (§ 154) -/

/-- **§ 154:** Ist eine Zusicherung von Bezugsrechten auf neue Aktien wirksam? Nur unter Vorbehalt des Bezugsrechts der Aktionäre; vor dem
    Erhöhungsbeschluss ist sie der Gesellschaft gegenüber unwirksam.
    * @key p154/abs1
    * @key p154/abs2 -/
def zusicherung154 (tag : Datum) (vorbehalt vorBeschluss : Bool) : Option Ausgang :=
  seit fassung2009 tag (notwendigeBedingung (Wertung.ofBool (vorbehalt && !vorBeschluss)))

/-! ## Sätze -/

/-- § 149 Abs 1 und § 146: Ohne Satzungsklausel ist der Erhöhungsbeschluss dasselbe wie die Satzungsänderung im Regelfall (für alle Eingaben;
    mehr Ja-Kapital als vertretenes gibt beide Male keine Antwort). -/
theorem erhoehung_wie_satzungsaenderung_ag149 (ja nein jaK v : Nat) :
    erhoehungBeschlossen149 ⟨2027, 1, 1⟩ .gesetzlich ja nein jaK v =
      some ((satzungsaenderungBeschlossen ja nein jaK v).map Wertung.ofBool) := by
  have hs : seit (α := Option Wertung) fassung2009 ⟨2027, 1, 1⟩ = some := by
    funext x; rfl
  simp only [erhoehungBeschlossen149, hs, mehrheit149, kapitalErreicht, satzungsaenderungBeschlossen, dreiViertelKapital]
  by_cases h : v < jaK
  · simp [h]
  · simp only [h, ite_false, Option.map_some]
    cases einfacheMehrheit ja nein <;> cases decide (0 < v) <;> cases decide (3 * v ≤ 4 * jaK) <;> rfl

/-- § 149 Abs 1: Drei Viertel genau genügen, 74 Prozent nicht; die Satzung kann auf die einfache Mehrheit senken (RS0118262), beim Ausschluss des
    Bezugsrechts aber nur erhöhen. -/
theorem mehrheiten_ag149 :
    kapitalErreicht .gesetzlich 75 100 = some .ja ∧ kapitalErreicht .gesetzlich 74 100 = some .nein ∧
      kapitalErreicht .einfach 51 100 = some .ja ∧ kapitalErreicht .einfach 50 100 = some .nein ∧
      kapitalErreicht (.bruch 9 10) 89 100 = some .nein ∧ kapitalErreicht (.bruch 9 10) 90 100 = some .ja ∧
      kapitalErreicht (.bruch 1 0) 1 1 = none ∧ kapitalErreicht (.bruch 3 2) 1 1 = some .offen ∧ kapitalErreicht (.bruch 0 1) 1 1 = none ∧
      nurGroesser .einfach = .gesetzlich ∧ nurGroesser (.bruch 1 2) = .gesetzlich ∧ nurGroesser (.bruch 9 10) = .bruch 9 10 ∧
      nurGroesser (.bruch 3 4) = .bruch 3 4 ∧ nurGroesser (.bruch 5 4) = .bruch 5 4 ∧
      nurGroesser (.bruch 1 0) = .bruch 1 0 ∧ nurGroesser (.bruch 0 4) = .gesetzlich ∧
      kapitalErreicht (nurGroesser (.bruch 1 0)) 80 100 = none ∧ kapitalErreicht (nurGroesser (.bruch 5 4)) 100 100 = some .offen ∧
      kapitalErreicht (nurGroesser (.bruch 5 4)) 1 100 = some .offen ∧
      kapitalErreicht (.bruch 1 10) 10 100 = some .nein ∧ kapitalErreicht (.bruch 1 10) 50 100 = some .nein ∧
      kapitalErreicht (.bruch 1 10) 51 100 = some .offen ∧ kapitalErreicht (.bruch 1 2) 74 100 = some .offen ∧
      kapitalErreicht (.bruch 1 2) 75 100 = some .ja ∧ kapitalErreicht (.bruch 1 2) 1 1 = some .ja ∧ kapitalErreicht (.bruch 51 100) 51 100 = some .ja ∧
      erhoehungBeschlossen149 ⟨2027, 1, 1⟩ (.bruch 1 10) 1 10 80 100 = some (some .nein) ∧
      erhoehungBeschlossen149 ⟨2027, 1, 1⟩ (.bruch 1 10) 10 1 60 100 = some (some .offen) := by
  decide

/-- § 146 und § 149 Abs 1 an den Grenzen: genau drei Viertel ja, ein Cent darunter nein, nichts vertreten nein, mehr Ja-Kapital als vertretenes
    keine Antwort (auch beim Ausschluss des Bezugsrechts). -/
theorem kapital_grenzen_ag149 :
    kapitalErreicht .gesetzlich 75000000 100000000 = some .ja ∧ kapitalErreicht .gesetzlich 74999999 100000000 = some .nein ∧
      kapitalErreicht .gesetzlich 0 0 = some .nein ∧ kapitalErreicht .gesetzlich 101 100 = none ∧ kapitalErreicht .einfach 101 100 = none ∧
      kapitalErreicht (.bruch 1 2) 101 100 = none ∧ kapitalErreicht (.bruch 9 10) 101 100 = none ∧
      dreiViertelKapital 101 100 = none ∧ kapitalErreicht (.bruch 9 10) 0 0 = some .nein ∧
      ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨true, true, true, true, false, false⟩ .gesetzlich 100 100 .ja = some .nichtGeregelt ∧
      erhoehungBeschlossen149 ⟨2027, 1, 1⟩ .gesetzlich 10 1 101 100 = some none ∧
      ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨true, true, true, true, false, false⟩ .gesetzlich 101 100 .ja = none := by
  decide

/-- § 149 Abs 2: Jede Gattung entscheidet für sich; eine ohne Mehrheit verhindert den Beschluss. -/
theorem gattungen_ag149 :
    gattungenZugestimmt149 ⟨2027, 1, 1⟩ .gesetzlich [(10, 1, 80, 100), (10, 1, 75, 100)] = some .nichtGeregelt ∧
      gattungenZugestimmt149 ⟨2027, 1, 1⟩ .gesetzlich [(10, 1, 80, 100), (10, 1, 74, 100)] = some .ausgeschlossen ∧
      gattungenZugestimmt149 ⟨2027, 1, 1⟩ .gesetzlich [(1, 10, 80, 100), (10, 1, 75, 100)] = some .ausgeschlossen ∧
      gattungenZugestimmt149 ⟨2027, 1, 1⟩ .gesetzlich [(10, 1, 80, 100)] = some .nichtGeregelt := by
  decide

/-- § 149 Abs 3 und 4: Ausstehende leistbare Einlagen sperren, außer sie sind unerheblich oder die Versicherungssatzung bestimmt anderes. -/
theorem sperre_ag149 :
    ausstehendeSperren149 ⟨2027, 1, 1⟩ 100 .ja .nein false false = some .ausgeschlossen ∧
      ausstehendeSperren149 ⟨2027, 1, 1⟩ 100 .ja .ja false false = some .nichtGeregelt ∧
      ausstehendeSperren149 ⟨2027, 1, 1⟩ 100 .nein .nein false false = some .nichtGeregelt ∧
      ausstehendeSperren149 ⟨2027, 1, 1⟩ 100 .ja .offen false false = some .offen ∧
      ausstehendeSperren149 ⟨2027, 1, 1⟩ 100 .ja .nein true true = some .nichtGeregelt ∧
      ausstehendeSperren149 ⟨2027, 1, 1⟩ 100 .ja .nein true false = some .ausgeschlossen ∧
      ausstehendeSperren149 ⟨2027, 1, 1⟩ 100 .ja .nein false true = some .ausgeschlossen ∧
      ausstehendeSperren149 ⟨2027, 1, 1⟩ 0 .ja .nein false false = some .nichtGeregelt ∧
      mindestbetragFehlt149 ⟨2027, 1, 1⟩ true none = some true ∧ mindestbetragFehlt149 ⟨2027, 1, 1⟩ true (some 10) = some false ∧
      mindestbetragFehlt149 ⟨2027, 1, 1⟩ false none = some false := by
  decide

/-- § 149 Abs 1 Satz 3: Aus 1 000 000 Euro mit 1 000 Stückaktien werden bei 250 000 Euro Erhöhung 250 neue Aktien. -/
theorem stueckaktien_ag149 :
    stueckVerhaeltnisGewahrt149 1000000 250000 1000 250 = some true ∧ stueckVerhaeltnisGewahrt149 1000000 250000 1000 251 = some false ∧
      stueckVerhaeltnisGewahrt149 0 1 1 1 = none ∧ stueckVerhaeltnisGewahrt149 1 1 0 0 = none := by
  decide

/-- § 150 Abs 1: Bei Nennbetragsaktien ohne Ausgabebetrag fehlt sicher nichts, aber offen bleibt, ob er nötig ist; § 161 verlangt ihn ‚jeweils‘. -/
theorem festsetzungen_ag150 :
    fehlendeFestsetzungen150 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ .nennbetrag true true true false false = some ⟨[], [.ausgabebetrag]⟩ ∧
      fehlendeFestsetzungen150 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ .nennbetrag true true true false true = some ⟨[], []⟩ ∧
      fehlendeFestsetzungen150 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ .stueck false false false false false = some ⟨[.gegenstand, .person, .zahl, .ausgabebetrag], []⟩ ∧
      fehlendeFestsetzungen150 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ .nennbetrag false false false false false = some ⟨[.gegenstand, .person, .nennbetrag], [.ausgabebetrag]⟩ ∧
      fehlendeFestsetzungen .nennbetrag true true true true false false = [.ausgabebetrag] ∧
      sacheinlageAngekuendigt150 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true true = some .nichtGeregelt ∧
      sacheinlageAngekuendigt150 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true false = some .ausgeschlossen ∧
      sacheinlageAngekuendigt150 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ false false = some .nichtGeregelt := by
  decide

/-- § 150 Abs 2 und 3: Vor der Eintragung ist nur die Vereinbarung unwirksam; danach bleibt die Erhöhung gültig, die Einzahlung in Geld geschuldet und
    die Heilung durch Satzungsänderung ausgeschlossen. -/
theorem sacheinlage_folgen_ag150 :
    sacheinlageOhneFestsetzung150 ⟨2027, 1, 1⟩ false true = some ⟨.besteht, .besteht, .besteht, .ausgeschlossen⟩ ∧
      sacheinlageOhneFestsetzung150 ⟨2027, 1, 1⟩ false false = some ⟨.besteht, .nichtGeregelt, .offen, .nichtGeregelt⟩ ∧
      sacheinlageOhneFestsetzung150 ⟨2027, 1, 1⟩ true true = some ⟨.nichtGeregelt, .nichtGeregelt, .nichtGeregelt, .nichtGeregelt⟩ ∧
      sacheinlagePruefungNoetig150 ⟨2027, 1, 1⟩ true = some .besteht ∧ sacheinlagePruefungNoetig150 ⟨2027, 1, 1⟩ false = some .nichtGeregelt := by
  decide

/-- § 151: Ohne Aufsichtsratsvorsitz fehlt der Anmelder; Rückstände brauchen Angabe und Begründung; Ablehnung nur bei nicht unwesentlichem
    Zurückbleiben, und vorher Abhilfe. -/
theorem anmeldung_ag151 :
    fehlendeAnmeldung151 ⟨2027, 1, 1⟩ true false true false true false false = some [.anmelder, .pruefbericht, .rueckstaende, .gruende] ∧
      fehlendeAnmeldung151 ⟨2027, 1, 1⟩ false true false false false false false = some [.anmelder] ∧
      fehlendeAnmeldung151 ⟨2027, 1, 1⟩ true true true true true true true = some [] ∧
      ablehnungWegenWert151 ⟨2027, 1, 1⟩ true false 80 100 .ja = some .besteht ∧
      ablehnungWegenWert151 ⟨2027, 1, 1⟩ true false 80 100 .nein = some .nichtGeregelt ∧
      ablehnungWegenWert151 ⟨2027, 1, 1⟩ false false 80 100 .ja = some .nichtGeregelt ∧
      ablehnungWegenWert151 ⟨2027, 1, 1⟩ true false 100 100 .ja = some .nichtGeregelt ∧
      abhilfeVorAblehnung151 ⟨2027, 1, 1⟩ .besteht = some .besteht ∧ abhilfeVorAblehnung151 ⟨2027, 1, 1⟩ .offen = some .offen ∧
      abhilfeVorAblehnung151 ⟨2027, 1, 1⟩ .nichtGeregelt = some .nichtGeregelt := by
  decide

/-- § 152: Nennbetrag nur bei Nennbetragsaktien; Gattungsangaben nur bei mehreren Gattungen; nichtig bei fehlender Angabe, fehlender Schriftform oder
    weiterer Beschränkung. -/
theorem zeichnung_ag152 :
    fehlendeZeichnung152 ⟨2027, 1, 1⟩ .stueck false false ⟨true, false, false, true, true, false, false, true, true⟩ = some [] ∧
      fehlendeZeichnung152 ⟨2027, 1, 1⟩ .stueck false false ⟨true, false, false, true, true, false, false, true, false⟩ = some [.ausfertigung] ∧
      fehlendeZeichnung152 ⟨2027, 1, 1⟩ .nennbetrag true true ⟨false, false, false, false, false, false, false, false, false⟩ =
        some [.zahl, .nennbetrag, .gattung, .beschlusstag, .betraege, .sacheinlage, .kapitalJeGattung, .unverbindlichkeit, .ausfertigung] ∧
      zeichnungNichtig152 ⟨2027, 1, 1⟩ true [] false = some .nein ∧ zeichnungNichtig152 ⟨2027, 1, 1⟩ false [] false = some .ja ∧
      zeichnungNichtig152 ⟨2027, 1, 1⟩ true [.zahl] false = some .ja ∧ zeichnungNichtig152 ⟨2027, 1, 1⟩ true [] true = some .ja ∧
      zeichnungNichtig152 ⟨2027, 1, 1⟩ true [.ausfertigung] false = some .offen ∧
      zeichnungNichtig152 ⟨2027, 1, 1⟩ true [.ausfertigung, .zahl] false = some .ja := by
  decide

/-- § 152 Abs 1 Z 4, Abs 3 und 4: Unverbindlich erst nach dem Zeitpunkt; die Eintragung bis dahin verhindert es. Berufung entfällt erst nach der
    Eintragung und ausgeübten Rechten oder erfüllten Pflichten. -/
theorem unverbindlichkeit_ag152 :
    unverbindlich152 ⟨2027, 6, 30⟩ none ⟨2027, 6, 30⟩ = some false ∧ unverbindlich152 ⟨2027, 6, 30⟩ none ⟨2027, 7, 1⟩ = some true ∧
      unverbindlich152 ⟨2027, 6, 30⟩ (some ⟨2027, 6, 30⟩) ⟨2027, 7, 1⟩ = some false ∧
      unverbindlich152 ⟨2027, 6, 30⟩ (some ⟨2027, 7, 1⟩) ⟨2027, 7, 1⟩ = some true ∧
      zeichnerBerufung152 ⟨2027, 1, 1⟩ true true false = some .ausgeschlossen ∧
      zeichnerBerufung152 ⟨2027, 1, 1⟩ true false true = some .ausgeschlossen ∧
      zeichnerBerufung152 ⟨2027, 1, 1⟩ false true true = some .nichtGeregelt ∧
      zeichnerBerufung152 ⟨2027, 1, 1⟩ true false false = some .nichtGeregelt ∧
      zusatzUnwirksam ⟨2027, 1, 1⟩ true = some .besteht ∧ zusatzUnwirksam ⟨2027, 1, 1⟩ false = some .nichtGeregelt := by
  decide

/-- § 153 Abs 1: Bei 1 000 000 alten und 250 000 neuen Aktien (Bezugsverhältnis 4 zu 1) bekommt, wer 10 hält, 2 ganze und eine Spitze von 2/4; wer
    4 hält, genau 1. -/
theorem bezugsverhaeltnis_ag153 :
    bezugsAnteil153 ⟨2027, 1, 1⟩ 10 1000000 250000 = some (2, 500000) ∧ bezugsAnteil153 ⟨2027, 1, 1⟩ 4 1000000 250000 = some (1, 0) ∧
      bezugsAnteil153 ⟨2027, 1, 1⟩ 1000000 1000000 250000 = some (250000, 0) ∧ bezugsAnteil153 ⟨2027, 1, 1⟩ 2 1 1 = none ∧
      bezugsAnteil153 ⟨2027, 1, 1⟩ 0 0 1 = none ∧
      bezugsfristGenuegt153 ⟨2027, 5, 3⟩ ⟨2027, 5, 17⟩ = some true ∧ bezugsfristGenuegt153 ⟨2027, 5, 3⟩ ⟨2027, 5, 16⟩ = some false ∧
      fehltInVeroeffentlichung153 ⟨2027, 1, 1⟩ false false = some [.ausgabebetrag, .bezugsfrist] ∧ fehltInVeroeffentlichung153 ⟨2027, 1, 1⟩ true true = some [] ∧
      giltAlsAusschluss153 .ja = .besteht := by
  decide

/-- § 153 Abs 3 bis 6: Ausschluss nur im Erhöhungsbeschluss mit Ankündigung, Bericht und drei Vierteln; die Optionenbedienung braucht den Bericht nach
    § 159 Abs 2 Z 3; Mitarbeiteraktien sind ein ausreichender Grund; das Angebot durch ein Kreditinstitut ist kein Ausschluss. -/
theorem ausschluss_ag153 :
    ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, true, true, true, false, false⟩ .gesetzlich 75 100 (grund153 true .nein) = some .nichtGeregelt ∧
      ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, true, true, true, false, false⟩ .gesetzlich 74 100 .ja = some .ausgeschlossen ∧
      ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, true, true, true, false, false⟩ .einfach 74 100 .ja = some .ausgeschlossen ∧
      ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, true, true, true, false, false⟩ (.bruch 5 4) 100 100 .ja = some .offen ∧
      ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, true, true, true, false, false⟩ (.bruch 1 0) 100 100 .ja = none ∧
      ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨false, true, true, true, false, false⟩ (.bruch 5 4) 100 100 .ja = some .ausgeschlossen ∧
      ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨false, true, true, true, false, false⟩ .gesetzlich 80 100 .ja = some .ausgeschlossen ∧
      ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, false, true, true, false, false⟩ .gesetzlich 80 100 .ja = some .ausgeschlossen ∧
      ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, true, false, true, false, false⟩ .gesetzlich 80 100 .ja = some .ausgeschlossen ∧
      ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, true, true, false, false, false⟩ .gesetzlich 80 100 .ja = some .ausgeschlossen ∧
      ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, true, true, true, false, true⟩ .gesetzlich 80 100 .ja = some .ausgeschlossen ∧
      ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, true, true, true, true, true⟩ .gesetzlich 80 100 .ja = some .nichtGeregelt ∧
      ausschlussZulaessig153 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨true, true, true, true, false, false⟩ .gesetzlich 80 100 (grund153 false .nein) = some .offen ∧
      grund153 false .ja = .ja ∧ grund153 false .offen = .offen ∧
      keinAusschlussDurchKreditinstitut153 ⟨2027, 1, 1⟩ true true = some .besteht ∧
      keinAusschlussDurchKreditinstitut153 ⟨2027, 1, 1⟩ true false = some .nichtGeregelt ∧
      keinAusschlussDurchKreditinstitut153 ⟨2027, 1, 1⟩ false true = some .nichtGeregelt ∧
      fehltImMittelbarenAngebot153 ⟨2027, 1, 1⟩ false true = some [.entgelt] := by
  decide

/-- § 154: Ohne Vorbehalt oder vor dem Beschluss unwirksam. -/
theorem zusicherung_ag154 :
    zusicherung154 ⟨2027, 1, 1⟩ true false = some .nichtGeregelt ∧ zusicherung154 ⟨2027, 1, 1⟩ false false = some .ausgeschlossen ∧
      zusicherung154 ⟨2027, 1, 1⟩ true true = some .ausgeschlossen := by
  decide

/-- § 129 Abs 2 Satz 3 und § 153: Auch mit ausreichendem Grund nach § 153 Abs 5 bleibt das Bezugsrecht der Vorzugsaktionäre auf neue gleichstehende
    Aktien unentziehbar. -/
theorem vorzug_bezug_unentziehbar_ag153 :
    AustrianLawLean.AktG.Abstimmungsergebnis128.bezugEntziehbar129 ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ true true = some .ausgeschlossen ∧
      grund153 true .nein = .ja := by
  decide

/-- §§ 149 bis 154 gelten ab 1. August 2009. -/
theorem geltungstage_ag149 :
    erhoehungBeschlossen149 ⟨2009, 7, 31⟩ .gesetzlich 1 0 1 1 = none ∧
      erhoehungBeschlossen149 ⟨2009, 8, 1⟩ .gesetzlich 1 0 1 1 = some (some .ja) ∧
      fehlendeFestsetzungen150 ⟨2009, 7, 31⟩ ⟨2009, 9, 1⟩ .stueck true true true true true = none ∧
      sacheinlageAngekuendigt150 ⟨2009, 7, 31⟩ ⟨2009, 9, 1⟩ true true = none ∧
      ausschlussZulaessig153 ⟨2009, 7, 31⟩ ⟨2009, 9, 1⟩ ⟨true, true, true, true, false, false⟩ .gesetzlich 80 100 .ja = none ∧
      zusicherung154 ⟨2009, 7, 31⟩ true false = none ∧ bezugsAnteil153 ⟨2009, 7, 31⟩ 1 1 1 = none ∧
      zeichnerBerufung152 ⟨2009, 7, 31⟩ true true true = none := by
  decide

/-- § 149 Abs 1: Grenzfälle der Satzungsmehrheit: ein Kapitalteil genügt sich selbst, ohne vertretenes Kapital ist nichts erreicht, und drei Fünftel
    sind keine größere Mehrheit als drei Viertel. -/
theorem mehrheit_grenzfaelle_ag149 :
    kapitalErreicht .einfach 1 1 = some .ja ∧ kapitalErreicht (.bruch 1 1) 1 1 = some .ja ∧ kapitalErreicht (.bruch 1 2) 0 0 = some .nein ∧
      nurGroesser (.bruch 1 1) = .bruch 1 1 ∧ nurGroesser (.bruch 3 5) = .gesetzlich := by
  decide

/-- § 149 Abs 2: Bei nur einer Gattung kein Sonderbeschluss, auch wenn sie ablehnt; eine unmögliche Satzungsklausel ergibt keine Antwort, eine Klausel unter der Hälfte nur im Zwischenbereich eine offene. -/
theorem gattungen_grenzfaelle_ag149 :
    gattungenZugestimmt149 ⟨2027, 1, 1⟩ .gesetzlich [(1, 10, 0, 100)] = some .nichtGeregelt ∧
      gattungenZugestimmt149 ⟨2027, 1, 1⟩ (.bruch 1 0) [(10, 1, 80, 100), (10, 1, 80, 100)] = none ∧
      gattungenZugestimmt149 ⟨2027, 1, 1⟩ (.bruch 1 10) [(10, 1, 80, 100), (10, 1, 60, 100)] = some .offen ∧
      gattungenZugestimmt149 ⟨2027, 1, 1⟩ (.bruch 1 10) [(10, 1, 80, 100), (10, 1, 50, 100)] = some .ausgeschlossen := by
  decide

/-- § 153 Abs 6 Satz 2: Fehlt nur die Annahmefrist, fehlt genau eine Angabe. -/
theorem annahmefrist_fehlt_ag153 : fehltImMittelbarenAngebot153 ⟨2027, 1, 1⟩ true false = some [.annahmefrist] := by
  decide

/-- Abweichung zur GmbH (§ 52 GmbHG): Dort laufen vier Wochen für das Vorrecht, das Aktiengesetz verlangt für die Bezugsfrist mindestens zwei. -/
theorem bezugsfrist_kuerzer_als_vorrecht_ag153 :
    (AustrianLawLean.GmbHG.Kapitalerhoehung52.vierWochenEnde52 (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) ⟨2027, 5, 3⟩).rechtzeitig
        (Datum.toTag ⟨2027, 5, 31⟩) = .ja ∧
      bezugsfristGenuegt153 ⟨2027, 5, 3⟩ ⟨2027, 5, 17⟩ = some true := by
  decide +kernel

end AustrianLawLean.AktG.Kapitalerhoehung149
