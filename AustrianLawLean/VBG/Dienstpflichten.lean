import AustrianLawLean.BDG.Dienstpflichten
import AustrianLawLean.BDG.Meldungen
import AustrianLawLean.BDG.Nebenpflichten
import AustrianLawLean.BDG.Zuteilung

/-!
# Vertragsbedienstete des Bundes: Dienstpflichten, Telearbeit, Nebentätigkeit, Dienstverhinderung (§§ 5 bis 5d, 7 und 7a VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`):
§ 5 (`NOR40274515`), § 5a (`NOR12116805`), § 5b (`NOR40220534`), § 5c (`NOR40270965`), § 5d (`NOR40274516`), § 7 (`NOR40133897`),
§ 7a (`NOR40185701`). Personenkreis: Vertragsbedienstete des Bundes. Wo § 5 Abs 1 Bestimmungen des BDG 1979 anwendet, rechnet das
Modell mit den Modulen zu den Beamten und nennt die Abweichungen.

Ergänzend gelesen, nicht als „Fassung“ dieses Moduls: § 56 BDG (`NOR40274165`), § 20 VBG (Fassung am 1. Jänner 2027).

Zitate:
* **§ 5 Abs 1 VBG:** „§ 43, § 43a, § 45a, § 45b, § 46 Abs. 1 bis 4 und Abs. 6, § 47, § 53, § 53a, § 54 Abs. 1, 2 und 4 und die §§ 55 bis 59 BDG 1979, BGBl. Nr. 333, sind anzuwenden. Bei der Anwendung des § 56 Abs. 4 BDG 1979 tritt in Z 1 an die Stelle einer Herabsetzung nach § 50f BDG 1979 eine Wiedereingliederungsteilzeit nach § 20c und an die Stelle der Herabsetzung nach § 50g BDG 1979 die Herabsetzung der regelmäßigen Wochendienstzeit zur Erlangung einer Teilpension nach § 20d und in Z 3 an die Stelle eines Karenzurlaubes nach § 75c BDG 1979 ein Karenzurlaub nach § 29e.“
* **§ 5a Abs 3 VBG (Auszug):** „vor Befolgung der Weisung seine Bedenken dem Vorgesetzten mitzuteilen. Der Vorgesetzte hat eine solche Weisung schriftlich zu erteilen, widrigenfalls sie als zurückgezogen gilt.“
* **§ 5b Abs 4 VBG:** „wenn die Meldung eine amtliche Tätigkeit beeinträchtigen würde, deren Wirksamkeit eines persönlichen Vertrauensverhältnisses bedarf, oder“ „wenn und solange hinreichende Gründe für die Annahme vorliegen, die Strafbarkeit der Tat werde binnen kurzem durch schadenbereinigende Maßnahmen entfallen.“
* **§ 5c Abs 6 VBG (Auszug):** „die oder der Vertragsbedienstete durch Erklärung von der Vereinbarung gemäß Abs. 4 zweiter Satz zurücktritt oder“ „durch Erklärung der oder des Vertragsbediensteten.“
* **§ 5d Abs 3 VBG:** „Die oder der Vertragsbedienstete, die oder der eine Teilzeitbeschäftigung gemäß § 20 Abs. 1 bis 3, § 20c oder § 20d oder nach MSchG oder VKG in Anspruch nimmt, darf eine Nebentätigkeit nur ausüben, wenn und insoweit die oberste Personalstelle dies genehmigt. Die Genehmigung ist zu versagen, wenn die Ausübung der Nebentätigkeit dem Grund der Teilzeitbeschäftigung widerstreitet.“
* **§ 7 Abs 3 VBG:** „Kommt der Vertragsbedienstete diesen Verpflichtungen nicht nach, so verliert er für die Dauer der Säumnis den Anspruch auf seine Bezüge, es sei denn, er macht glaubhaft, daß der Erfüllung dieser Verpflichtung unabwendbare Hindernisse entgegengestanden sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 1. Jänner 2027: `ris.py judikatur "VBG §5"` (8 Treffer, gelesen), `"VBG §5a"` (1 Treffer), `"VBG §5b"`, `"VBG §5c"`, `"VBG §5d"`, `"VBG §7a"` (je 0 Treffer in den Rechtssätzen), `"VBG §7"` (2 Treffer), Gericht Justiz. VwGH und VfGH nicht abgefragt.
* **OGH RS0134244 (8 ObA 91/22y), zu § 5a:** betrifft die Weisung an einen Abteilungsvorstand zur Anwesenheit (§ 45a Abs 1 VBG, Lehrer); im Modell keine Folge.
* **OGH RS0081785 (4 Ob 21/79, 9 ObA 160/98i):** betrifft grobe Pflichtverletzungen als Kündigungsgrund nach einer früheren Fassung des § 32 Abs 2; hier keine Folge.
* **Nicht einschlägig:** RS0031215, RS0031539 (höhere Verwendung und Entgelt), RS0081786, RS0081792 (Kündigungsfälle), RS0031339 (Haftung), RS0054444 (alte Dienstordnung), RS0081787 (Einsatz außerhalb des Pflichtenkreises), RS0119263 (Behandlungsvertrag), RS0081480 (Fernbleiben wegen Genesungsheims, ältere Rechtslage).

## Spannungen

### § 5d Abs 3 und § 56 Abs 4 BDG: welche Teilzeit
**Art:** Wortlaut.
**Wortlaut:** § 5d Abs 3 nennt für die Nebentätigkeit jede Teilzeit nach § 20 Abs 1 bis 3 (auch die vertraglich vereinbarte), § 56 Abs 4 Z 1 BDG mit § 5 Abs 1 für die Nebenbeschäftigung nur die Herabsetzung nach den §§ 50a, 50b, 50e BDG (§ 20 Abs 1), die Wiedereingliederungsteilzeit und die Teilpension. Wer eine Teilzeit nur nach § 20 Abs 3 hat, braucht für eine Nebenbeschäftigung nach dem Wortlaut keine Genehmigung, für eine Nebentätigkeit schon.
**Rechtsprechung:** dazu nicht abgefragt außer den Rechtssätzen zu §§ 5 und 5d oben. **Modell:** rechnet nach dem Wortlaut.

## Befunde

* Nur sonstige Anbringen zum Dienstverhältnis gehören in den Dienstweg; für Rechtsmittel und Klagen sagt das VBG nichts (`vbg_dienstweg_nur_fuer_sonstige_anbringen`).

## Nicht modelliert

* Die Pflichten der Vorgesetzten und der Dienststellenleitung nach § 5b Abs 1 und 2, die keine Rechtsfolge bestimmen; Sondervorschriften einzelner Verwaltungszweige (§ 5 Abs 2); das Gelöbnis (§ 5 Abs 3).
* Die Vorbehalte „soweit verfassungsgesetzlich nicht anderes bestimmt ist“ (§ 5a Abs 1).
* Die Verwendungs- und Funktionsbezeichnungen (§ 7a).

## Mutation

Überlebt sind Musterwerte ohne Einfluss bei Erwerbsmäßigkeit und das Vertauschen der beiden Alternativen beim Urlaub. Gleichwertig ist auch `true` statt `false` beim Dienstweg, weil sonstige Anbringen nie unter § 54 Abs 3 BDG fallen. Die durchgereichten Funktionen zur Telearbeit prüft die Mutation des Moduls `BDG.Zuteilung`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 bis 5d, 7, 7a VBG (Dienstpflichten mit BDG, Telearbeit, Nebentätigkeit, Dienstverhinderung) | `vbg_dienstweg_nur_fuer_sonstige_anbringen`, `vbg_teilzeit_nebentaetigkeit_genehmigung`, `vbg_bescheinigung_ab_viertem_tag`

namespace AustrianLawLean.VBG.Dienstpflichten

open AustrianLawLean

/-! ## Welche Bestimmungen des BDG gelten (§ 5 Abs 1)

@nicht-modelliert p5/abs2: Verweis auf Sondervorschriften einzelner Verwaltungszweige, ohne Nennung, welche
@nicht-modelliert p5/abs3: Gelöbnis beim Dienstantritt, ohne bestimmte Rechtsfolge eines Unterbleibens
-/

/-- Stellen des BDG, die § 5 Abs 1 anwendet oder ausspart. -/
inductive BdgStelle where
  /-- §§ 43, 43a: Allgemeine Dienstpflichten, Achtung und Mobbing. -/
  | paragraph43oder43a
  /-- §§ 45a, 45b: Mitarbeitergespräch, Teamarbeitsbesprechung. -/
  | paragraph45aoder45b
  /-- § 46 Abs 1 bis 4 und 6: Geheimhaltung. -/
  | paragraph46Abs1bis4oder6
  /-- § 46 Abs 5: Geheimhaltung im Disziplinarverfahren. -/
  | paragraph46Abs5
  /-- § 47: Befangenheit. -/
  | paragraph47
  /-- §§ 53, 53a: Meldepflichten, Schutz vor Benachteiligung. -/
  | paragraph53oder53a
  /-- § 54 Abs 1, 2 und 4: Dienstweg. -/
  | paragraph54Abs1_2oder4
  /-- § 54 Abs 3: ohne Dienstweg in Dienstrechtssachen. -/
  | paragraph54Abs3
  /-- §§ 55 bis 59. -/
  | paragraph55bis59
  /-- Eine andere Bestimmung des BDG. -/
  | andere
  deriving DecidableEq, Repr

/-- § 5 Abs 1 Satz 1: Ist die Bestimmung nach § 5 Abs 1 auf Vertragsbedienstete anzuwenden? `false` heißt: nicht nach dieser
    Bestimmung; andere Verweise bleiben unberührt. @key p5/abs1/satz1 -/
def nachParagraph5Anzuwenden : BdgStelle → Bool
  | .paragraph43oder43a | .paragraph45aoder45b | .paragraph46Abs1bis4oder6 | .paragraph47 | .paragraph53oder53a
  | .paragraph54Abs1_2oder4 | .paragraph55bis59 => true
  | .paragraph46Abs5 | .paragraph54Abs3 | .andere => false

example : nachParagraph5Anzuwenden .paragraph43oder43a = true ∧ nachParagraph5Anzuwenden .paragraph45aoder45b = true ∧
    nachParagraph5Anzuwenden .paragraph46Abs1bis4oder6 = true ∧ nachParagraph5Anzuwenden .paragraph46Abs5 = false ∧
    nachParagraph5Anzuwenden .paragraph47 = true ∧ nachParagraph5Anzuwenden .paragraph53oder53a = true ∧
    nachParagraph5Anzuwenden .paragraph54Abs1_2oder4 = true ∧ nachParagraph5Anzuwenden .paragraph54Abs3 = false ∧
    nachParagraph5Anzuwenden .paragraph55bis59 = true ∧ nachParagraph5Anzuwenden .andere = false := by decide

/-- § 54 Abs 1, 2 und 4 BDG mit § 5 Abs 1 VBG: Muss der Dienstweg eingehalten werden? § 54 Abs 3 BDG (Rechtsmittel,
    Säumnisbeschwerden, Höchstgerichte ohne Dienstweg) ist nicht genannt. Daraus folgt nicht, dass solche Eingaben in den Dienstweg
    gehören: Das Dienstverhältnis ist privatrechtlich, Ansprüche daraus werden mit Klage beim Arbeits- und Sozialgericht verfolgt,
    und eine Klage ist kein Anbringen bei der oder dem Vorgesetzten. Für diese Eingaben deshalb `none`: Das VBG sagt dazu nichts.
    @key p5/abs1/satz1 -/
def dienstwegErforderlich (e : BDG.Meldungen.Eingabe) (gefahrImVerzug unzumutbar meldungNach53a : Bool) : Option Bool :=
  if e = .sonstiges then some (BDG.Meldungen.dienstwegErforderlich e false gefahrImVerzug unzumutbar meldungNach53a) else none

/-- Befund: Sonstige Anbringen zum Dienstverhältnis gehören in den Dienstweg, außer bei Gefahr im Verzug, Unzumutbarkeit oder
    Hinweisgebung. Für Rechtsmittel befreit das BDG die Beamten ausdrücklich; für Vertragsbedienstete sagt das VBG dazu nichts. -/
theorem vbg_dienstweg_nur_fuer_sonstige_anbringen :
    dienstwegErforderlich .sonstiges false false false = some true ∧ dienstwegErforderlich .sonstiges true false false = some false ∧
    dienstwegErforderlich .sonstiges false true false = some false ∧ dienstwegErforderlich .sonstiges false false true = some false ∧
    BDG.Meldungen.dienstwegErforderlich .rechtsmittel true false false false = false ∧
    dienstwegErforderlich .rechtsmittel false false false = none ∧ dienstwegErforderlich .saeumnisOderFristsetzung false false false = none ∧
    dienstwegErforderlich .wiederaufnahmeOderWiedereinsetzung false false false = none ∧
    dienstwegErforderlich .hoechstgericht false false false = none := by
  decide

/-- § 56 Abs 4 BDG mit § 5 Abs 1 Satz 2 VBG: Welche Herabsetzungen und Karenzen lösen die Genehmigungspflicht aus? Statt der
    Herabsetzungen nach §§ 50f und 50g BDG die Wiedereingliederungsteilzeit (§ 20c) und die Teilpension (§ 20d), statt des
    Karenzurlaubs nach § 75c BDG der nach § 29e. Die Herabsetzung nach §§ 50a, 50b, 50e BDG gilt über § 20 Abs 1.
    @key p5/abs1/satz2 -/
def nebenbeschaeftigungsPruefung (n : BDG.Dienstpflichten.Nebenbeschaeftigung)
    (herabsetzungNach50a50bOder50e wiedereingliederungsteilzeit teilpension mschgOderVkgTeilzeit karenzurlaubNach29e : Bool) :
    BDG.Dienstpflichten.Nebenbeschaeftigungspruefung :=
  BDG.Dienstpflichten.pruefeNebenbeschaeftigung
    { n with herabgesetztOderKarenz := herabsetzungNach50a50bOder50e || wiedereingliederungsteilzeit || teilpension ||
        mschgOderVkgTeilzeit || karenzurlaubNach29e }

/-- Muster einer erwerbsmäßigen, sonst unbedenklichen Nebenbeschäftigung. -/
def nebenbeschaeftigungMuster : BDG.Dienstpflichten.Nebenbeschaeftigung :=
  { blossesInnehaben := false, behindertDienst := false, vermutungBefangenheit := false, gefaehrdetInteressen := false,
    erwerbsmaessig := true, organEinerGewinngerichtetenPerson := false, herabgesetztOderKarenz := false,
    widerstreitetGrundDerMassnahme := false, nebentaetigkeit := false }

example :
    nebenbeschaeftigungsPruefung nebenbeschaeftigungMuster false false false false false = .meldepflichtig ∧
    nebenbeschaeftigungsPruefung nebenbeschaeftigungMuster true false false false false = .genehmigungErforderlich ∧
    nebenbeschaeftigungsPruefung nebenbeschaeftigungMuster false true false false false = .genehmigungErforderlich ∧
    nebenbeschaeftigungsPruefung nebenbeschaeftigungMuster false false true false false = .genehmigungErforderlich ∧
    nebenbeschaeftigungsPruefung nebenbeschaeftigungMuster false false false true false = .genehmigungErforderlich ∧
    nebenbeschaeftigungsPruefung nebenbeschaeftigungMuster false false false false true = .genehmigungErforderlich ∧
    nebenbeschaeftigungsPruefung { nebenbeschaeftigungMuster with widerstreitetGrundDerMassnahme := true } false true false false false = .genehmigungZuVersagen ∧
    nebenbeschaeftigungsPruefung { nebenbeschaeftigungMuster with herabgesetztOderKarenz := true } false false false false false = .meldepflichtig := by
  decide

/-! ## Nebentätigkeit (§ 5d) -/

/-- § 5d Abs 1 und 2: Liegt eine Nebentätigkeit vor? Weitere Tätigkeit für den Bund in einem anderen Wirkungskreis ohne
    unmittelbaren Zusammenhang mit den Aufgaben, nach Vereinbarung, oder eine Organfunktion in einer privaten juristischen Person
    mit Bundesanteil auf Veranlassung der Personalstelle.
    @key p5d/abs1 @key p5d/abs2 -/
def istNebentaetigkeit (vereinbart ohneDienstlichenZusammenhang anderenWirkungskreisFuerBund organfunktionBundesgesellschaft
    aufVeranlassungDerPersonalstelle : Bool) : Bool :=
  (vereinbart && ohneDienstlichenZusammenhang && anderenWirkungskreisFuerBund) ||
    (organfunktionBundesgesellschaft && aufVeranlassungDerPersonalstelle)

example : istNebentaetigkeit true true true false false = true ∧ istNebentaetigkeit false true true false false = false ∧
    istNebentaetigkeit true false true false false = false ∧ istNebentaetigkeit true true false false false = false ∧
    istNebentaetigkeit false false false true true = true ∧ istNebentaetigkeit false false false true false = false ∧
    istNebentaetigkeit false false false false true = false := by decide

/-- Die Genehmigung der obersten Personalstelle für eine Nebentätigkeit. -/
inductive Genehmigung where
  /-- Nach Abs 3 keine Genehmigung nötig. -/
  | nichtNoetig
  /-- Nur mit Genehmigung der obersten Personalstelle. -/
  | erforderlich
  /-- Die Genehmigung ist zu versagen. -/
  | zuVersagen
  deriving DecidableEq, Repr

/-- § 5d Abs 3: Bei einer Teilzeitbeschäftigung nach § 20 Abs 1 bis 3, § 20c, § 20d, MSchG oder VKG. Die Genehmigung ist zu
    versagen, wenn die Tätigkeit dem Grund der Teilzeit widerstreitet.
    @key p5d/abs3/satz1 @key p5d/abs3/satz2 -/
def nebentaetigkeitGenehmigung (teilzeit widerstreitetGrund : Bool) : Genehmigung :=
  if !teilzeit then .nichtNoetig else if widerstreitetGrund then .zuVersagen else .erforderlich

/-- Befund: Wer nicht in Teilzeit ist, braucht keine Genehmigung; in Teilzeit schon, und widerstreitet die Tätigkeit dem Grund der
    Teilzeit, ist sie zu versagen. -/
theorem vbg_teilzeit_nebentaetigkeit_genehmigung :
    nebentaetigkeitGenehmigung false true = .nichtNoetig ∧ nebentaetigkeitGenehmigung true false = .erforderlich ∧
    nebentaetigkeitGenehmigung true true = .zuVersagen := by decide

/-! ## Weisungen und Vorgesetzte (§§ 5a, 5b)

@nicht-modelliert p5a/abs1/satz1: Unterstützungs- und Befolgungspflicht mit dem Vorbehalt des Verfassungsrechts; die Weigerungsgründe stehen in Abs 2
@nicht-modelliert p5b/abs1/satz1: Aufsichtspflicht ohne bestimmte Rechtsfolge
@nicht-modelliert p5b/abs1/satz2: Anleitung und Einhaltung der Dienstzeit; Organisationspflicht
@nicht-modelliert p5b/abs1/satz3: Fürsorgepflicht ohne Zahl oder Frist
@nicht-modelliert p5b/abs3/satz2: Verweis auf § 78 StPO, der Umfang der Anzeigepflicht dort wird hier nicht gerechnet
@nicht-modelliert p5b/abs2: Zusammenwirken der Organisationseinheiten; Organisationspflicht der Leitung
-/

/-- § 5a Abs 1 Satz 2: Vorgesetzter ist, wer mit der Dienst- oder Fachaufsicht betraut ist. @key p5a/abs1/satz2 -/
def istVorgesetzter (dienstaufsicht fachaufsicht : Bool) : Bool := dienstaufsicht || fachaufsicht

example : istVorgesetzter true false = true ∧ istVorgesetzter false true = true ∧ istVorgesetzter false false = false := by decide

/-- § 5a Abs 2 und 3 Satz 1: Dieselbe Regel wie § 44 Abs 2 und 3 BDG. @key p5a/abs2 @key p5a/abs3/satz1 -/
def weisungsreaktion (unzustaendig strafgesetzwidrig sonstRechtswidrig gefahrImVerzug : Bool) : BDG.Dienstpflichten.Weisungsreaktion :=
  BDG.Dienstpflichten.weisungsreaktion unzustaendig strafgesetzwidrig sonstRechtswidrig gefahrImVerzug

/-- § 5a Abs 3 Satz 2: Nach Bedenken ist die Weisung schriftlich zu erteilen, sonst gilt sie als zurückgezogen. @key p5a/abs3/satz2 -/
def weisungNachBedenken (schriftlich : Bool) : BDG.Dienstpflichten.Weisungslage := BDG.Dienstpflichten.weisungNachBedenken schriftlich

example : weisungsreaktion true false false false = .ablehnenZulaessig ∧ weisungsreaktion false true false false = .ablehnenZulaessig ∧
    weisungsreaktion false false true false = .bedenkenMitteilenVorBefolgung ∧
    weisungsreaktion false false true true = .befolgenOhneVorherigeMitteilung ∧ weisungsreaktion false false false false = .befolgen ∧
    weisungNachBedenken false = .giltAlsZurueckgezogen ∧ weisungNachBedenken true = .zuBefolgen := by decide

/-- § 5b Abs 1a: Bei drohendem Verfall von Urlaub oder absehbarer Beendigung auf die Inanspruchnahme hinzuwirken (wie § 45 Abs 1a
    BDG). @key p5b/abs1a -/
def urlaubHinwirkenPflicht (verfallDroht beendigungAbsehbar : Bool) : Bool :=
  BDG.Nebenpflichten.urlaubHinwirkenPflicht verfallDroht beendigungAbsehbar

example : urlaubHinwirkenPflicht true false = true ∧ urlaubHinwirkenPflicht false true = true ∧
    urlaubHinwirkenPflicht false false = false := by decide

/-- § 5b Abs 3 und 4: Anzeigepflicht der Dienststellenleitung. Abweichung zu § 45 BDG: Die Ausnahme für das Vorgehen nach § 109 Abs 1
    BDG gibt es nicht. @key p5b/abs3/satz1 @key p5b/abs4/satz1 @key p5b/abs4/z1 @key p5b/abs4/z2 -/
def anzeigepflicht (begruendeterVerdacht vonAmtsWegenImWirkungsbereich vertrauensverhaeltnis schadensgutmachungErwartet : Bool) : Bool :=
  BDG.Nebenpflichten.anzeigepflicht
    { begruendeterVerdacht, vonAmtsWegenImWirkungsbereich, verfahrenNach109 := false, vertrauensverhaeltnis, schadensgutmachungErwartet }

example : anzeigepflicht true true false false = true ∧ anzeigepflicht false true false false = false ∧
    anzeigepflicht true false false false = false ∧ anzeigepflicht true true true false = false ∧
    anzeigepflicht true true false true = false := by decide

/-! ## Telearbeit (§ 5c)

@nicht-modelliert p5c/abs2/satz1: Einleitung der Liste zum Inhalt der Vereinbarung
@nicht-modelliert p5c/abs2/z1: Inhalt der Vereinbarung (Arbeitserfolg); keine Rechtsfolge bei Fehlen
@nicht-modelliert p5c/abs2/z2: Inhalt der Vereinbarung (Abläufe und Kommunikation); Verstoß wirkt über Abs 6 Z 1 lit b
@nicht-modelliert p5c/abs2/z3: Inhalt der Vereinbarung (Erreichbarkeit); Verstoß wirkt über Abs 6 Z 1 lit b
@nicht-modelliert p5c/abs2/z4: Inhalt der Vereinbarung (Anwesenheit); Verstoß wirkt über Abs 6 Z 1 lit b
@nicht-modelliert p5c/abs2/z5: Inhalt der Vereinbarung (Ausstattung); die Höhe ist keine Zahl des Gesetzes
-/

/-- § 5c Abs 1 und 7: Kann Telearbeit vereinbart werden? Dieselben Voraussetzungen wie beim Beamten (`BDG.Zuteilung`), die
    Zustimmung ist hier die Vereinbarung.
    @key p5c/abs1/satz1 @key p5c/abs1/z1 @key p5c/abs1/z2 @key p5c/abs1/z3 @key p5c/abs7 -/
def telearbeitVereinbar (t : BDG.Zuteilung.Telearbeit) : BDG.Zuteilung.Zulaessigkeit := BDG.Zuteilung.telearbeitAnordenbar t

/-- § 5c Abs 3: Höchstens ein Jahr, Verlängerungen um je höchstens ein Jahr. @key p5c/abs3/satz1 @key p5c/abs3/satz2 -/
def telearbeitDauerZulaessig (monate : Nat) : Bool := BDG.Zuteilung.telearbeitDauerZulaessig monate

/-- § 5c Abs 3a: Wird trotz Anregung nicht vereinbart, ist schriftlich zu begründen. @key p5c/abs3a -/
def ablehnungZuBegruenden (angeregt vereinbart : Bool) : Bool := BDG.Zuteilung.ablehnungSchriftlichZuBegruenden angeregt true vereinbart

/-- § 5c Abs 4 und 5: Wer die Ausstattung stellt; mit Vereinbarung (ohne entgegenstehende Interessen) darf abgewichen werden, dann
    gebührt eine Aufwandsentschädigung. @key p5c/abs4/satz1 @key p5c/abs4/satz2 @key p5c/abs5 -/
def ausstattung (abweichungVereinbart interessenEntgegen : Bool) : BDG.Zuteilung.Ausstattung :=
  BDG.Zuteilung.ausstattung abweichungVereinbart interessenEntgegen

example : telearbeitVereinbar BDG.Zuteilung.telearbeitMuster = .zulaessig ∧
    telearbeitVereinbar { BDG.Zuteilung.telearbeitMuster with zustimmung := false } = .unzulaessig ∧
    telearbeitDauerZulaessig 12 = true ∧ telearbeitDauerZulaessig 13 = false ∧ ablehnungZuBegruenden true false = true ∧
    ablehnungZuBegruenden false false = false ∧ ablehnungZuBegruenden true true = false ∧
    ausstattung true false = .eigeneMitAufwandsentschaedigung ∧ ausstattung true true = .bundStellt ∧
    ausstattung false false = .bundStellt := by decide

/-- Wer die Vereinbarung durch Erklärung beendet. -/
inductive Erklaerender where
  /-- Der Dienstgeber. -/
  | dienstgeber
  /-- Die oder der Vertragsbedienstete. -/
  | vertragsbedienstete
  deriving DecidableEq, Repr

/-- Gründe, aus denen der Dienstgeber erklären kann (§ 5c Abs 6 Z 1). -/
inductive Beendigungsgrund where
  /-- lit a: Eine Voraussetzung nach Abs 1 besteht nicht mehr. -/
  | voraussetzungEntfallen
  /-- lit b: Wiederholte Verletzung der Pflichten aus Abs 1 Z 3 oder Abs 2 Z 2 bis 5. -/
  | wiederholtePflichtverletzung
  /-- lit c: Wiederholt nicht der zu erwartende Arbeitserfolg. -/
  | wiederholtOhneArbeitserfolg
  /-- lit d: Rücktritt von der Vereinbarung über die eigene Ausstattung. -/
  | ausstattungsvereinbarungZurueckgenommen
  deriving DecidableEq, Repr

/-- § 5c Abs 6: Endet die Vereinbarung durch die Erklärung? Durch die der oder des Vertragsbediensteten immer, durch die des
    Dienstgebers nur mit einem Grund der Z 1.
    @key p5c/abs6/satz1 @key p5c/abs6/z1/satz1 @key p5c/abs6/z1/lita @key p5c/abs6/z1/litb @key p5c/abs6/z1/litc
    @key p5c/abs6/z1/litd @key p5c/abs6/z2 -/
def telearbeitEndet (wer : Erklaerender) (gruende : List Beendigungsgrund) : Bool :=
  match wer with
  | .vertragsbedienstete => true
  | .dienstgeber => !gruende.isEmpty

example : telearbeitEndet .vertragsbedienstete [] = true ∧ telearbeitEndet .dienstgeber [] = false ∧
    telearbeitEndet .dienstgeber [.voraussetzungEntfallen] = true ∧ telearbeitEndet .dienstgeber [.wiederholtePflichtverletzung] = true ∧
    telearbeitEndet .dienstgeber [.wiederholtOhneArbeitserfolg] = true ∧
    telearbeitEndet .dienstgeber [.ausstattungsvereinbarungZurueckgenommen] = true := by decide

/-! ## Dienstverhinderung (§ 7) und Bezeichnungen (§ 7a)

@nicht-modelliert p7a/abs1: Recht, die in den Sonderbestimmungen vorgesehenen Bezeichnungen zu führen; ohne eigene Liste
@nicht-modelliert p7a/abs2/satz1: Zusatz zur Dienststelle, erlaubt ohne weitere Voraussetzung
@nicht-modelliert p7a/abs2/satz2: Der Zusatz ist nicht Bestandteil der Bezeichnung
-/

/-- § 7 Abs 1: Zu bescheinigen auf Verlangen der Vorgesetzten und jedenfalls, wenn die Verhinderung länger als drei Arbeitstage
    dauert (wie `BDG.Meldungen.bescheinigungVorzulegen`, aber für jeden wichtigen Grund). Anzuzeigen ist jede Verhinderung ohne Verzug. @key p7/abs1/satz1 @key p7/abs1/satz2 -/
def bescheinigungVorzulegen (verhindert : Bool) (arbeitstage : Nat) (verlangt : Bool) : Bool :=
  BDG.Meldungen.bescheinigungVorzulegen verhindert arbeitstage verlangt

/-- Befund: Ohne Verlangen ist die Bescheinigung erst ab dem vierten Arbeitstag fällig. -/
theorem vbg_bescheinigung_ab_viertem_tag :
    bescheinigungVorzulegen true 3 false = false ∧ bescheinigungVorzulegen true 4 false = true ∧
    bescheinigungVorzulegen true 1 true = true ∧ bescheinigungVorzulegen false 9 true = false := by decide

/-- § 7 Abs 2: Bei Abwesenheit wegen Krankheit und Anordnung der Vorgesetzten die ärztliche Untersuchung. @key p7/abs2 -/
def untersuchungPflichtig (wegenKrankheitAbwesend angeordnet : Bool) : Option Bool :=
  if wegenKrankheitAbwesend && angeordnet then some true else none

example : untersuchungPflichtig true true = some true ∧ untersuchungPflichtig false true = none ∧
    untersuchungPflichtig true false = none := by decide

/-- § 7 Abs 3: Verliert die oder der Vertragsbedienstete die Bezüge für die Dauer der Säumnis? Ja, wenn eine Verpflichtung nicht
    erfüllt ist und nicht glaubhaft gemacht wird, dass unabwendbare Hindernisse entgegenstanden. Ohne Säumnis sagt Abs 3 nichts.
    @key p7/abs3 -/
def bezugsverlust (saeumig hindernisGlaubhaft : Bool) : Option Bool :=
  if saeumig then some (!hindernisGlaubhaft) else none

example : bezugsverlust true false = some true ∧ bezugsverlust true true = some false ∧ bezugsverlust false false = none := by decide

end AustrianLawLean.VBG.Dienstpflichten
