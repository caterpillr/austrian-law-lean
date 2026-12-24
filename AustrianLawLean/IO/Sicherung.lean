import AustrianLawLean.IO.Glaeubigerausschuss
import AustrianLawLean.IO.Insolvenzgericht

/-!
# Einstweilige Vorkehrungen, Sicherung der Masse und Postsperre (§§ 73, 78, 78a IO)

Fassung: RIS, Insolvenzordnung (Gesetzesnummer `10001736`), geltende Fassung am 24. Dezember 2026, CC BY 4.0. § 73 (`NOR40193974`), § 78 (`NOR40222709`), § 78a (`NOR40118459`).

Benachbarte Bestimmungen, hier nur als Eingabe oder Rechengröße: § 90 (`NOR40236941`, gerechnet in `IO.Glaeubigerausschuss`), § 176 (`NOR40118010`), § 187 (`NOR40236979`), § 190 (`NOR40236980`), § 278 (`NOR40194075`).

* **§ 73 Abs 1:** Kann das Verfahren „nicht sofort eröffnet werden“ und ist der Antrag „nicht offenbar unbegründet“, hat das Gericht „dienliche einstweilige Vorkehrungen nach Erhebungen anzuordnen“.
* **§ 73 Abs 2:** Verboten werden können dem Schuldner „insbesondere Rechtshandlungen, die nicht zum gewöhnlichen Unternehmensbetrieb gehören, das Veräußern oder Belasten von Liegenschaften, das Bestellen von Absonderungsrechten, das Eingehen von Bürgschaften und unentgeltliche Verfügungen“, ganz oder ohne Zustimmung des Richters oder eines einstweiligen Verwalters. Dessen Bestellung ist „öffentlich bekanntzumachen“.
* **§ 73 Abs 3:** Verbotene Rechtshandlungen „sind den Gläubigern gegenüber unwirksam, wenn der Dritte das Verbot kannte oder kennen mußte oder wenn er selbst die Eröffnung des Insolvenzverfahrens beantragt hat“.
* **§ 73 Abs 4:** Die Vorkehrungen „sind aufzuheben, wenn das Insolvenzverfahren nicht eröffnet wird“ oder sie nicht mehr nötig sind. „Sie erlöschen mit der Eröffnung“, soweit das Gericht sie nicht als Sicherungsmaßnahme aufrechterhält.
* **§ 73 Abs 5:** Über Rekurse „entscheidet das Gericht zweiter Instanz endgültig“.
* **§ 78 Abs 1:** Mit der Eröffnung hat das Gericht „alle Maßnahmen zu treffen, die zur Sicherung der Masse und zur Fortführung eines Unternehmens dienlich sind“. Vor einer Schließung hat es den Insolvenzverwalter und den Gläubigerausschuss „sowie, wenn es rechtzeitig möglich ist, den Schuldner und sonstige Auskunftspersonen“ zu vernehmen.
* **§ 78 Abs 2 (Postsperre):** Solange das Gericht „keinen gegenteiligen Beschluß faßt“, bekommt der Insolvenzverwalter „alle Sendungen …, die sonst dem Schuldner auszufolgen wären“, außer amtliche Briefe mit einem Vermerk, dass sie trotz der Postsperre zuzustellen sind.
* **§ 78 Abs 3:** Der Verwalter „darf die ihm ausgehändigten Sendungen öffnen“. Amtliche Schriftstücke, „die die Masse nicht berühren“, schickt er mit einem Vermerk zurück; andere solche Sendungen hat er dem Schuldner „unverzüglich auszufolgen“; in die übrigen gewährt er Einsicht.
* **§ 78a:** Der Verwalter hat die Arbeitnehmer „unverzüglich von der Eröffnung des Insolvenzverfahrens zu verständigen, wenn sie nicht bereits vom Insolvenzgericht verständigt worden sind oder die Eröffnung des Insolvenzverfahrens nicht allgemein bekannt ist“.
* **§ 176 Z 1, § 187 Abs 1 Z 1:** Bei Eigenverwaltung darf der Schuldner „alle Sendungen nach § 78 Abs. 2“ selbst entgegennehmen.

## Rechtsprechung

Abfrage am 24. Dezember 2026 nach Norm (Justiz), IO/KO: § 73 0/18, § 78 2/15, § 78a 0/0; VwGH: § 78 0/39 (zur KO, nicht ausgewertet). Je Norm sind höchstens die 20 jüngsten Rechtssätze gelesen. Das Gesetz hieß bis 30. Juni 2010 Konkursordnung (KO); Rechtssätze zur KO sind so gekennzeichnet. 8 Ob 129/04k und 8 Ob 85/16g sind im Volltext gelesen.

* **OGH 8 Ob 129/04k, RS0120013** (zur KO, zuletzt 2021): Vorkehrungen nach § 73 schützen die spätere Masse vor Rechtshandlungen des Schuldners vor der Eröffnung; Rechte Dritter berühren sie nur nach Abs 3.
* **OGH 8 Ob 129/04k, RS0120014** (zur KO, zuletzt 2021): Nach § 78 kann das Gericht »auch Gebote und Verbote an individuell bezeichnete Dritte erlassen«; ihre Notwendigkeit hat es »mit besonderer Sorgfalt zu prüfen«. Ob eine Sache zur Masse gehört, wird damit nicht entschieden: Hat der Schuldner sie schon vor der Eröffnung verkauft, bleiben Klage und einstweilige Verfügung.
* **OGH 8 Ob 85/16g, RS0131230** (zuletzt 2021): Gegen Rechtshandlungen des Schuldners selbst nur, wenn die Wirkungen des § 3 Abs 1 nicht ausreichen, etwa wenn Verstöße »im Ausland konkret zu befürchten sind«.
* **OGH RS0065292** (zur KO, 1989): Die Postsperre ist aufzuheben, »sobald ihr Zweck erreicht ist«.
* **OGH RS0081663** (zur KO, 1995): § 73 Abs 5 gilt auch im Schuldenregulierungsverfahren; dort entscheidet das übergeordnete Landesgericht unanfechtbar.

**Materialien** (Auslegungshilfe): ErläutRV 612 BlgNR XXIV. GP zu § 176: Weil der Schuldner das Unternehmen selbst weiterführt, ‚ist eine Postsperre entbehrlich‘. ErläutRV 734 BlgNR XX. GP zu § 73: ‚Gericht zweiter Instanz‘ umfasst auch das Landesgericht über dem Bezirksgericht.

## Befunde

* **Ein Verbot allein macht den Verkauf nicht unwirksam** (`io_vorkehrung_verkauf`): Es kommt darauf an, ob der Käufer davon wusste oder wissen musste.
* **Wer selbst den Insolvenzantrag gestellt hat, kann sich nicht auf Unwissen berufen** (`io_vorkehrung_verkauf`).
* **Mit der Eröffnung enden die Verbote von selbst, ohne Eröffnung nur durch Beschluss** (`io_vorkehrung_ende`).
* **Im Privatkonkurs kommt die Post meist weiter zum Schuldner** (`io_postsperre`), weil er in der Regel die Eigenverwaltung hat.
* **§ 78a ist missglückt formuliert** (`io_arbeitnehmer_verstaendigen`): Nach dem Wortlaut („oder“) müsste der Verwalter Arbeitnehmer auch dann verständigen, wenn das Gericht es schon getan hat.

## Auslegung

* **Rechtshandlungen im gewöhnlichen Betrieb** (§ 73 Abs 2): Die Liste ist mit „insbesondere“ nur beispielhaft. Ob auch ein gewöhnliches Geschäft verboten werden darf, hängt davon ab, ob es dem Zweck des Abs 1 dient: `offen`.
* **Zustimmung:** Stimmt der Richter oder einstweilige Verwalter zu, liegt keine „entgegenstehende“ Rechtshandlung vor. Bei einem Verbot „überhaupt“ hilft keine Zustimmung.
* **§ 78a:** Hat nur eines von beidem stattgefunden (Verständigung durch das Gericht oder allgemeine Bekanntheit), ist die Pflicht `offen`: Der Wortlaut bejaht sie, der Zweck spricht dagegen. Materialien dazu sind nicht gefunden.
* **Entzogene Eigenverwaltung ohne Verwalter** (§ 190 Abs 1 letzter Satz): Auch dann nimmt der Schuldner seine Post selbst entgegen, weil § 187 Abs 1 Z 1 weiter gilt.
* **Amtlicher Brief mit Vermerk:** Er geht an den Schuldner; die Post muss ihn nicht dem Verwalter geben.

## Zeitlicher Bereich

* **§ 73 Abs 2:** Bestellung und Befugnisse des einstweiligen Verwalters sind bekannt zu machen, wenn er nach dem 25. Juni 2017 bestellt wird (§ 278 Abs 5); davor sagte § 73 (`NOR40118455`) dazu nichts (`einstweiligenVerwalterBekanntmachen`).
* **§ 78:** Seit 5. April 2020 gibt es die Verständigung der Banken (Abs 4 alt) und der Dienstbehörde (Abs 5 alt) nicht mehr (davor `NOR40117936`). Beides ist nicht gerechnet. § 176 Z 1 verweist noch auf den aufgehobenen Abs 4.
* Die übrigen Regeln gelten so für Verfahren ab 1. Juli 2010; davor galt die Konkursordnung. Die Funktionen kennen diesen Stichtag nicht.

## Nicht modelliert

* Wer die Erhebungen führt und wie der einstweilige Verwalter entlohnt wird; Anmerkung im Grundbuch und Firmenbuch (§ 77a Abs 1 Z 4: `IO.Bekanntmachung`); Schadenersatz wegen unberechtigter Vorkehrungen; Schließung des Unternehmens (§ 115).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 73, 78, 78a IO (einstweilige Vorkehrungen, Sicherung, Postsperre, Verständigung der Arbeitnehmer), OGH 8 Ob 129/04k, 8 Ob 85/16g | `io_vorkehrung_anordnen`, `io_vorkehrung_verkauf`, `io_vorkehrung_ende`, `io_einstweiliger_verwalter_bekannt`, `io_vorkehrung_rechtszug`, `io_sicherung_massnahme`, `io_schliessung_vernehmen`, `io_postsperre`, `io_post_nach_oeffnung`, `io_arbeitnehmer_verstaendigen`

namespace AustrianLawLean.IO.Sicherung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.IO.Glaeubigerausschuss (ausschussOderGericht)
open AustrianLawLean.IO.Insolvenzgericht (Gericht)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn)

/-! ## Vor der Eröffnung: einstweilige Vorkehrungen (§ 73) -/

/-- § 73 Abs 1: Muss das Gericht Vorkehrungen anordnen? `sofortEroeffenbar`: Das Verfahren kann gleich eröffnet werden. `offenbarUnbegruendet`: Der Antrag hat erkennbar keine Grundlage. `dienlich`: Die Vorkehrung sichert die Masse oder die Fortführung.
    * @key p73/abs1 -/
def vorkehrungAnordnen (sofortEroeffenbar : Bool) (offenbarUnbegruendet dienlich : Wertung) : Ausgang :=
  folgeWenn (((Wertung.ofBool !sofortEroeffenbar).und offenbarUnbegruendet.nicht).und dienlich)

/-- Was dem Schuldner verboten werden soll. -/
inductive Handlung where
  /-- Eine Rechtshandlung außerhalb des gewöhnlichen Unternehmensbetriebs. -/
  | ungewoehnlich
  /-- Eine Liegenschaft verkaufen oder belasten. -/
  | liegenschaft
  /-- Ein Pfandrecht oder anderes Absonderungsrecht bestellen. -/
  | absonderungsrecht
  /-- Eine Bürgschaft eingehen. -/
  | buergschaft
  /-- Etwas verschenken. -/
  | unentgeltlich
  /-- Ein gewöhnliches Geschäft des Betriebs. -/
  | gewoehnlich
  deriving DecidableEq, Repr

/-- § 73 Abs 2 Satz 1: Kann das Gericht diese Handlung verbieten?
    * @key p73/abs2/satz1 -/
def verbietbar : Handlung → Ausgang
  | .gewoehnlich => .offen
  | .ungewoehnlich | .liegenschaft | .absonderungsrecht | .buergschaft | .unentgeltlich => .besteht

/-- Anordnen muss das Gericht, wenn die Eröffnung noch dauert und der Antrag nicht offenbar unbegründet ist; verbieten kann es jede der genannten Handlungen. -/
theorem io_vorkehrung_anordnen :
    vorkehrungAnordnen false .nein .ja = .besteht ∧ vorkehrungAnordnen true .nein .ja = .nichtGeregelt ∧ vorkehrungAnordnen false .ja .ja = .nichtGeregelt ∧ vorkehrungAnordnen false .nein .nein = .nichtGeregelt ∧ vorkehrungAnordnen false .offen .ja = .offen ∧
    ([Handlung.ungewoehnlich, .liegenschaft, .absonderungsrecht, .buergschaft, .unentgeltlich].all (fun h => verbietbar h = .besteht)) = true ∧ verbietbar .gewoehnlich = .offen := by
  decide

/-- Wie weit ein Verbot reicht. -/
inductive Verbot where
  /-- Für diese Handlung gibt es keines. -/
  | keines
  /-- Nur mit Zustimmung des Richters oder des einstweiligen Verwalters; ob sie vorliegt. -/
  | ohneZustimmung (zugestimmt : Bool)
  /-- Ganz verboten. -/
  | ueberhaupt
  deriving DecidableEq, Repr

/-- § 73 Abs 3 Satz 2: Ist die Rechtshandlung des Schuldners den Gläubigern gegenüber unwirksam? `kannte`: Der Dritte kannte das Verbot. `kennenMusste`: Er hätte es kennen müssen. `selbstBeantragt`: Er hat die Eröffnung beantragt.
    * @key p73/abs3/satz2
    * @nicht-modelliert p73/abs3/satz1: Anmerkung in den öffentlichen Büchern. -/
def unwirksam (v : Verbot) (kannte : Bool) (kennenMusste : Wertung) (selbstBeantragt : Bool) : Ausgang :=
  match v with
  | .keines | .ohneZustimmung true => .nichtGeregelt
  | .ohneZustimmung false | .ueberhaupt => folgeWenn ((Wertung.ofBool (kannte || selbstBeantragt)).oder kennenMusste)

/-- Verkauf trotz Verbots: Gegenüber den Gläubigern unwirksam nur, wenn der Käufer das Verbot kannte, kennen musste oder selbst den Antrag gestellt hat. -/
theorem io_vorkehrung_verkauf :
    unwirksam .ueberhaupt true .nein false = .besteht ∧ unwirksam .ueberhaupt false .ja false = .besteht ∧ unwirksam .ueberhaupt false .nein true = .besteht ∧ unwirksam .ueberhaupt false .nein false = .nichtGeregelt ∧ unwirksam .ueberhaupt false .offen false = .offen ∧
    unwirksam (.ohneZustimmung true) true .ja true = .nichtGeregelt ∧ unwirksam (.ohneZustimmung false) true .nein false = .besteht ∧ unwirksam .keines true .ja true = .nichtGeregelt := by
  decide

/-- Was nach der Anordnung geschah. -/
inductive Entwicklung where
  /-- Das Verfahren wurde eröffnet; ob das Gericht die Vorkehrung als Sicherungsmaßnahme aufrechterhält. -/
  | eroeffnet (aufrechterhalten : Bool)
  /-- Das Verfahren wird nicht eröffnet. -/
  | nichtEroeffnet
  /-- Die Vorkehrung ist nicht mehr nötig. -/
  | nichtMehrNoetig
  /-- Keines davon. -/
  | unveraendert
  deriving DecidableEq, Repr

/-- Was aus der Vorkehrung wird. -/
inductive Schicksal where
  /-- Sie endet von selbst. -/
  | erlischt
  /-- Sie gilt als Sicherungsmaßnahme nach § 78 weiter. -/
  | sicherungsmassnahme
  /-- Das Gericht muss sie aufheben; bis dahin gilt sie. -/
  | aufzuheben
  /-- Sie bleibt. -/
  | bleibt
  deriving DecidableEq, Repr

/-- § 73 Abs 4: Was geschieht mit der Vorkehrung?
    * @key p73/abs4/satz1
    * @key p73/abs4/satz2 -/
def schicksal : Entwicklung → Schicksal
  | .eroeffnet aufrechterhalten => if aufrechterhalten then .sicherungsmassnahme else .erlischt
  | .nichtEroeffnet | .nichtMehrNoetig => .aufzuheben
  | .unveraendert => .bleibt

/-- Alle Fälle. -/
theorem io_vorkehrung_ende :
    schicksal (.eroeffnet false) = .erlischt ∧ schicksal (.eroeffnet true) = .sicherungsmassnahme ∧ schicksal .nichtEroeffnet = .aufzuheben ∧ schicksal .nichtMehrNoetig = .aufzuheben ∧ schicksal .unveraendert = .bleibt := by
  decide

/-- § 73 Abs 2 Satz 2 und 3 mit § 278 Abs 5: Muss die Bestellung des einstweiligen Verwalters in der Insolvenzdatei stehen? `abweisungRechtskraeftig`: Der Antrag auf Eröffnung wurde rechtskräftig abgewiesen; dann ist sie zu löschen.
    * @key p73/abs2/satz2
    * @key p73/abs2/satz3 -/
def einstweiligenVerwalterBekanntmachen (bestellt : Datum) (abweisungRechtskraeftig : Bool) : Ausgang :=
  if Datum.le bestellt ⟨2017, 6, 25⟩ then .nichtGeregelt
  else if abweisungRechtskraeftig then .ausgeschlossen
  else .besteht

/-- Bestellung am 25. und am 26. Juni 2017; Löschung nach rechtskräftiger Abweisung. -/
theorem io_einstweiliger_verwalter_bekannt :
    einstweiligenVerwalterBekanntmachen ⟨2017, 6, 25⟩ false = .nichtGeregelt ∧ einstweiligenVerwalterBekanntmachen ⟨2017, 6, 26⟩ false = .besteht ∧ einstweiligenVerwalterBekanntmachen ⟨2027, 2, 1⟩ true = .ausgeschlossen := by
  decide

/-- Gericht, das zuletzt über eine Vorkehrung entscheidet. -/
inductive Zweitinstanz where
  /-- Landesgericht. -/
  | landesgericht
  /-- Oberlandesgericht. -/
  | oberlandesgericht
  deriving DecidableEq, Repr

/-- § 73 Abs 5: Wer entscheidet endgültig über Rekurse? Einen weiteren Rechtszug an den OGH gibt es nicht. `none`: Das Gericht erster Instanz steht nicht fest.
    * @key p73/abs5 -/
def letzteInstanz : Gericht → Option Zweitinstanz
  | .bezirksgericht => some .landesgericht
  | .landesgericht | .handelsgerichtWien => some .oberlandesgericht
  | .gerichtDerGesellschaft => none

/-- Im Schuldenregulierungsverfahren das Landesgericht, sonst das Oberlandesgericht. -/
theorem io_vorkehrung_rechtszug :
    letzteInstanz .bezirksgericht = some .landesgericht ∧ letzteInstanz .landesgericht = some .oberlandesgericht ∧ letzteInstanz .handelsgerichtWien = some .oberlandesgericht ∧ letzteInstanz .gerichtDerGesellschaft = none := by
  decide

/-! ## Nach der Eröffnung: Sicherungsmaßnahmen (§ 78 Abs 1) -/

/-- Was das Gericht nach § 78 anordnen will. -/
inductive Massnahme where
  /-- Ein Gebot oder Verbot an einen Dritten. `bezeichnet`: Er ist einzeln genannt. `gehoertZurMasse`: Es steht fest, dass die Sache zur Masse gehört. `erforderlich`: Der Schutz der Masse vor Zugriffen erfordert es, sorgfältig geprüft (RS0120014). -/
  | gegenDritten (bezeichnet : Bool) (gehoertZurMasse erforderlich : Wertung)
  /-- Ein Verbot gegen Rechtshandlungen des Schuldners. `par3Reicht`: Die Unwirksamkeit nach § 3 Abs 1 schützt schon genug (RS0131230). -/
  | gegenSchuldner (par3Reicht : Wertung)
  /-- Etwas anderes, etwa ein Lager versiegeln oder den Betrieb mit Strom versorgen lassen. -/
  | andere
  deriving DecidableEq, Repr

/-- § 78 Abs 1 Satz 1: Hat das Gericht diese Maßnahme zu treffen? `dienlich`: Sie dient der Sicherung der Masse oder der Fortführung eines Unternehmens. Die zusätzlichen Grenzen gelten nur, wo die Rechtsprechung sie zieht.
    * @key p78/abs1/satz1 -/
def sicherung (dienlich : Wertung) (m : Massnahme) : Ausgang :=
  let grenze : Wertung := match m with
    | .gegenDritten bezeichnet gehoertZurMasse erforderlich => ((Wertung.ofBool bezeichnet).und gehoertZurMasse).und erforderlich
    | .gegenSchuldner par3Reicht => par3Reicht.nicht
    | .andere => .ja
  match grenze with
  | .nein => .ausgeschlossen
  | g => folgeWenn (dienlich.und g)

/-- Ein Verbot an den Lagerhalter ist möglich, eines an alle nicht. Hat der Schuldner die Sache schon vorher verkauft, braucht es eine Klage. Gegen den Schuldner nur, wenn § 3 nicht reicht, etwa im Ausland. Sonst genügt, dass die Maßnahme dienlich ist, auch nur für die Fortführung. -/
theorem io_sicherung_massnahme :
    sicherung .ja (.gegenDritten true .ja .ja) = .besteht ∧ sicherung .ja (.gegenDritten false .ja .ja) = .ausgeschlossen ∧ sicherung .ja (.gegenDritten true .nein .ja) = .ausgeschlossen ∧ sicherung .ja (.gegenDritten true .offen .ja) = .offen ∧ sicherung .ja (.gegenDritten true .ja .nein) = .ausgeschlossen ∧
    sicherung .ja (.gegenSchuldner .nein) = .besteht ∧ sicherung .ja (.gegenSchuldner .ja) = .ausgeschlossen ∧ sicherung .offen (.gegenSchuldner .nein) = .offen ∧
    sicherung .ja .andere = .besteht ∧ sicherung .nein .andere = .nichtGeregelt ∧ sicherung .offen .andere = .offen := by
  decide

/-- Wer vor der Schließung des Unternehmens vernommen wurde. -/
structure Vernehmung where
  /-- Der Insolvenzverwalter. -/
  verwalter : Bool
  /-- Der Gläubigerausschuss; `none`, wenn keiner bestellt ist; dann hat das Gericht seine Aufgaben (§ 90) und niemanden zu vernehmen. -/
  ausschuss : Option Bool
  /-- Schuldner und sonstige Auskunftspersonen. -/
  schuldner : Bool
  /-- Deren Vernehmung ist rechtzeitig möglich. -/
  rechtzeitigMoeglich : Bool
  deriving DecidableEq, Repr

/-- § 78 Abs 1 Satz 2: Sind alle vernommen, die vor der Schließung zu vernehmen sind?
    * @key p78/abs1/satz2 -/
def vernehmungGenuegt (v : Vernehmung) : Bool := v.verwalter && ausschussOderGericht v.ausschuss true && (v.schuldner || !v.rechtzeitigMoeglich)

/-- Der Schuldner darf nur fehlen, wenn es mit ihm zu lange dauern würde. -/
theorem io_schliessung_vernehmen :
    vernehmungGenuegt ⟨true, some true, true, true⟩ = true ∧ vernehmungGenuegt ⟨true, none, true, true⟩ = true ∧ vernehmungGenuegt ⟨true, some true, false, false⟩ = true ∧ vernehmungGenuegt ⟨true, some true, false, true⟩ = false ∧ vernehmungGenuegt ⟨false, some true, true, true⟩ = false ∧ vernehmungGenuegt ⟨true, some false, true, true⟩ = false := by
  decide

/-! ## Die Post des Schuldners (§ 78 Abs 2 und 3) -/

/-- Wer die Masse verwaltet. -/
inductive Verwaltung where
  /-- Ein Insolvenzverwalter. -/
  | verwalter
  /-- Der Schuldner selbst: Sanierungsverfahren mit Eigenverwaltung oder Schuldenregulierungsverfahren mit Eigenverwaltung. -/
  | eigenverwaltung
  /-- Im Schuldenregulierungsverfahren niemand: Die Eigenverwaltung ist zu entziehen, ein Verwalter wird aber nicht bestellt (§ 190 Abs 1). -/
  | ohneVerwalter
  deriving DecidableEq, Repr

/-- Wer einen Brief bekommt. -/
inductive Empfaenger where
  /-- Der Schuldner. -/
  | schuldner
  /-- Der Insolvenzverwalter. -/
  | verwalter
  deriving DecidableEq, Repr

/-- § 78 Abs 2 mit § 176 Z 1, § 187 Abs 1 Z 1: Wem gibt die Post den Brief? `aufgehoben`: Das Gericht hat die Postsperre aufgehoben. `amtlichMitVermerk`: amtlicher Brief mit dem Vermerk, dass er trotz der Postsperre zuzustellen ist.
    * @key p78/abs2/satz2
    * @key p78/abs2/satz3
    * @nicht-modelliert p78/abs2/satz1: Verständigung der Post durch das Gericht. -/
def postAn (v : Verwaltung) (aufgehoben amtlichMitVermerk : Bool) : Empfaenger :=
  match v with
  | .eigenverwaltung | .ohneVerwalter => .schuldner
  | .verwalter => if aufgehoben || amtlichMitVermerk then .schuldner else .verwalter

/-- Mit Verwalter geht die Post an ihn, außer nach Aufhebung der Sperre und bei Briefen mit Vermerk. Bei Eigenverwaltung bekommt sie der Schuldner. -/
theorem io_postsperre :
    postAn .verwalter false false = .verwalter ∧ postAn .verwalter true false = .schuldner ∧ postAn .verwalter false true = .schuldner ∧ postAn .eigenverwaltung false false = .schuldner ∧ postAn .ohneVerwalter false false = .schuldner := by
  decide

/-- Was der Verwalter mit einem geöffneten Brief tut. -/
inductive Behandlung where
  /-- Mit dem Vermerk, dass ein Insolvenzverfahren läuft, an die Behörde zurücksenden. -/
  | zurueckAnBehoerde
  /-- Dem Schuldner unverzüglich ausfolgen. -/
  | demSchuldnerAusfolgen
  /-- Behalten und dem Schuldner Einsicht geben. -/
  | behaltenMitEinsicht
  deriving DecidableEq, Repr

/-- § 78 Abs 3: Was geschieht mit dem Brief? Nur amtliche Schriftstücke gehen zurück, und nur, wenn sie die Masse nicht berühren; „ansonsten“ gilt Satz 3.
    * @key p78/abs3/satz1
    * @key p78/abs3/satz2
    * @key p78/abs3/satz3
    * @nicht-modelliert p78/abs3/satz4: Anmerkung des RIS zu den aufgehobenen Abs 4 und 5. -/
def nachOeffnung (amtlich beruehrtMasse : Bool) : Behandlung :=
  if beruehrtMasse then .behaltenMitEinsicht else if amtlich then .zurueckAnBehoerde else .demSchuldnerAusfolgen

/-- Privater Brief, Rechnung, Strafverfügung, Bescheid, der die Masse betrifft. -/
theorem io_post_nach_oeffnung :
    nachOeffnung false false = .demSchuldnerAusfolgen ∧ nachOeffnung false true = .behaltenMitEinsicht ∧ nachOeffnung true false = .zurueckAnBehoerde ∧ nachOeffnung true true = .behaltenMitEinsicht := by
  decide

/-! ## Die Arbeitnehmer (§ 78a) -/

/-- § 78a: Muss der Insolvenzverwalter die Arbeitnehmer unverzüglich verständigen?
    * @key p78a/t1 -/
def arbeitnehmerVerstaendigen (vomGerichtVerstaendigt allgemeinBekannt : Bool) : Ausgang :=
  match vomGerichtVerstaendigt, allgemeinBekannt with
  | false, false => .besteht
  | true, true => .nichtGeregelt
  | _, _ => .offen

/-- Wissen die Arbeitnehmer noch nichts, ja; bei halber Kenntnis gehen Wortlaut und Zweck auseinander. -/
theorem io_arbeitnehmer_verstaendigen :
    arbeitnehmerVerstaendigen false false = .besteht ∧ arbeitnehmerVerstaendigen true true = .nichtGeregelt ∧ arbeitnehmerVerstaendigen true false = .offen ∧ arbeitnehmerVerstaendigen false true = .offen := by
  decide

end AustrianLawLean.IO.Sicherung
