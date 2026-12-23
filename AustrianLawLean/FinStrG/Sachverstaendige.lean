import AustrianLawLean.FinStrG.Befangenheit
import AustrianLawLean.FinStrG.Beweise
import AustrianLawLean.FinStrG.Zeugen

/-!
# Sachverständige, Dolmetscher und Augenschein im Finanzstrafverfahren (§§ 109 bis 113 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 109 `NOR40205287`, § 110 `NOR12043140`, § 111 `NOR12043141`, § 112 `NOR12043142`, § 112a `NOR40205300`, § 113 `NOR40205288`. Bis 14. August 2018: § 109 `NOR12043139` (gleicher Text, andere Überschrift), § 113 `NOR12043143` (ohne Ton- und Bildaufnahme).

* **§ 109 Abs 1 und 2:** Ist ein Gutachten „notwendig“, sind die „öffentlich bestellten Sachverständigen beizuziehen“, „ausnahmsweise auch andere geeignete Personen“, „wenn es mit Rücksicht auf die Besonderheit des Falles geboten erscheint“.
* **§ 109 Abs 3:** Folgen muss, wer öffentlich bestellt ist, die Tätigkeit „öffentlich als Erwerb ausübt oder zu deren Ausübung öffentlich angestellt oder ermächtigt ist“.
* **§ 109 Abs 4:** „Auf Antrag des Beschuldigten oder eines Nebenbeteiligten ist aus zutreffenden wichtigen Gründen ein weiterer Sachverständiger beizuziehen.“
* **§ 110:** Enthebung aus den Gründen des § 104; öffentlich Bedienstete auch, wenn ihnen die Tätigkeit „aus dienstlichen Gründen untersagt wird“ oder sie davon „enthoben sind“. Ablehnung nach §§ 72 bis 74 und bei glaubhaft gemachten Umständen, „die die Fachkunde des Sachverständigen in Zweifel stellen“.
* **§ 111:** Wer allgemein vereidigt ist, wird nur erinnert; sonst Eid, „falls es die Finanzstrafbehörde wegen der besonderen Tragweite des Falles für erforderlich hält“.
* **§§ 112, 112a:** Ersatz wie im gerichtlichen Verfahren, „bei sonstigem Verlust binnen zwei Wochen ab Erstattung des Gutachtens oder, wenn dieses entfällt, nach Entlassung des Sachverständigen“. Für Dolmetscher sinngemäß (seit 15. August 2018).
* **§ 113:** Zum Augenschein sind Beschuldigter und Nebenbeteiligte beizuziehen, „wenn dies zweckdienlich ist“, sonst rechtzeitig zu verständigen, „daß ihnen die Teilnahme freisteht“. Dem Verteidiger kann die Beteiligung „nicht versagt werden“. Wer nicht zugezogen wird und keinen Verteidiger bestellt hat, kann eine „Person seines Vertrauens“ beantragen.

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 109 (VwGH 4, VfGH 2, Justiz 0), §§ 110, 111, 112, 113 (je keiner bei VwGH, VfGH und Justiz). Volltext beim VwGH: »FinStrG UND „§ 113“ UND Augenschein« (1), »FinStrG UND „§ 110“ UND Sachverständiger« (1), »FinStrG UND „§ 112“ UND Sachverständiger« (2). Die Trefferzahlen zählen Rechtssätze und Entscheidungstexte zusammen. Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH 2006/15/0359** (ECLI:AT:VWGH:2008:2006150359.X02): Ein Gutachten ist erforderlich, »wenn die eigenen Kenntnisse und Erfahrungen der Behörde nicht ausreichen, einen Sachverhalt festzustellen und zu beurteilen«.
* **VwGH 2010/16/0279** (ECLI:AT:VWGH:2011:2010160279.X03): Das Gutachten hat »nicht die Aufgabe, die rechtliche Würdigung« »vorzunehmen«.
* **VwGH 2002/14/0073** (20. Oktober 2004): Den Antrag, Daten aus dem Verfahren gegen einen anderen einzusehen, behandelte er als Frage der Akteneinsicht, nicht als Augenschein nach § 113.

**Materialien** (Auslegungshilfe): ErläutRV 190 BlgNR XXVI. GP, Zu Z 14 und 15: § 112a soll den ‚Vergütungsanspruch von Dolmetschern ausdrücklich‘ regeln.

## Befunde

* **Für den Eid genügt beim Sachverständigen weniger als bei der Zeugin** (`gutachtereid_leichter_als_zeugeneid`): § 111 verlangt „erforderlich“, § 107 Abs 1 „unbedingt erforderlich“.
* **Die Eidesverbote des § 107 Abs 3 gelten für Sachverständige nicht ausdrücklich:** § 111 verweist nur auf § 107 Abs 1 und 2. Daneben bleibt die Ablehnung nach § 110 Abs 3.
* **Kein Augenschein, ohne dass der Beschuldigte vorher davon erfährt** (`augenschein_nie_ohne_verstaendigung`): § 113 lässt der Behörde nur die Wahl zwischen Beiziehen und rechtzeitigem Verständigen. Ob sie ihn trotzdem nach § 114 Abs 3 ausschließen darf, ist `offen` (`ausschlussVomAugenschein`).

## Auslegung

* **„Die Bestimmungen der §§ 72 bis 74 gelten sinngemäß“ (§ 110 Abs 3):** § 72 Abs 1 lit b schließt Organe aus, die als Sachverständige vernommen werden. Wörtlich übertragen (Lesart 1) wäre jeder Sachverständige wegen seiner eigenen Rolle befangen. Das Modell folgt Lesart 2: Die eigene Rolle zählt nicht, wohl aber eine Vernehmung als Zeuge oder eine Anzeige (`lesart_eigene_rolle`).
* **Vertrauensperson (§ 113 Abs 1 letzter Satz):** „nicht zugezogen“ heißt hier: nur verständigt, nicht beigezogen. Nach einer engeren Lesart ist nur gemeint, wer tatsächlich nicht teilnimmt. Kommt der bloß verständigte Beschuldigte selbst, ist `vertrauenspersonBeantragbar` deshalb `offen`.
* **Muss die Behörde dem Antrag folgen?** Das Gesetz sagt nur, dass der Beschuldigte die Beiziehung „beantragen“ kann. Lesart 1: Sie muss, sonst wäre das Recht wertlos. Lesart 2: Sie entscheidet nach der Wahrheitsfindung wie bei Beweisanträgen. Das Modell sagt nur, wer beantragen darf.
* **Ausschluss vom Augenschein:** Lesart 1: § 113 geht als besondere Regel vor; die Teilnahme „freisteht“, ein Ausschluss ist nicht möglich. Lesart 2: Der Augenschein ist eine Beweisaufnahme; bei besonderen Umständen erlaubt § 114 Abs 3 den Ausschluss. Lässt sich der Augenschein nicht wiederholen, ist er nach beiden verboten.

## Zeitlicher Bereich

* Die Ablehnung wegen Befangenheit gibt es im Modell seit 15. August 2018 (`Befangenheit.befangen`); davor ist `ablehnung` `offen`, außer die Fachkunde ist zweifelhaft.
* Dolmetscher: vor 15. August 2018 stand § 112a nicht im Gesetz. § 84 Abs 3 enthielt bis August 1999 einen eigenen Verweis; ob dazwischen Ersatz nach anderen Bestimmungen gebührte, ist nicht geprüft.

## Nicht modelliert

* Höhe der Gebühren (GebAG), Verfahren und Zeitpunkt der Ablehnung im Einzelnen (`Befangenheit`), Auswahl unter mehreren Sachverständigen, Folgen unentschuldigten Ausbleibens.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 109 bis 113 FinStrG (Sachverständige: Bestellung, Ablehnung, Eid, Gebühren; Dolmetscher; Augenschein), VwGH 2006/15/0359, 2010/16/0279 | `finstrg_beiziehung_beispiele`, `finstrg_sv_ablehnung_beispiele`, `gutachtereid_leichter_als_zeugeneid`, `augenschein_nie_ohne_verstaendigung`

namespace AustrianLawLean.FinStrG.Sachverstaendige

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)

/-! ## Bestellung (§ 109) -/

/-- Wen die Finanzstrafbehörde beiziehen möchte. -/
inductive Person where
  /-- Für Gutachten dieser Art öffentlich bestellt. -/
  | oeffentlichBestellt
  /-- Eine andere Person; `geeignet`: fachlich geeignet; `geboten`: Die Besonderheit des Falles gebietet es ausnahmsweise. -/
  | andere (geeignet geboten : Wertung)
  deriving DecidableEq, Repr

/-- § 109 Abs 1 und 2: Darf diese Person als Sachverständige beigezogen werden? `notwendig`: Die Aufnahme eines Beweises durch Sachverständige ist notwendig, weil die Behörde die Tatsache nicht selbst beurteilen kann (VwGH 2006/15/0359); Rechtsfragen gehören nicht dazu (2010/16/0279). -/
def beiziehung (notwendig : Wertung) : Person → Wertung
  | .oeffentlichBestellt => notwendig
  | .andere g b => Wertung.und notwendig (Wertung.und g b)

/-- Beispiele zur Beiziehung. -/
theorem finstrg_beiziehung_beispiele :
    beiziehung .ja .oeffentlichBestellt = .ja ∧ beiziehung .nein .oeffentlichBestellt = .nein ∧ beiziehung .ja (.andere .ja .ja) = .ja ∧ beiziehung .ja (.andere .ja .nein) = .nein ∧ beiziehung .ja (.andere .nein .ja) = .nein ∧ beiziehung .nein (.andere .ja .ja) = .nein := by
  decide

/-- Beruf der bestellten Person, bezogen auf das Fach des Gutachtens. -/
inductive Berufsbezug where
  | oeffentlichBestellt
  /-- Übt die Wissenschaft, Kunst oder Tätigkeit öffentlich als Erwerb aus. -/
  | erwerb
  /-- Ist zu ihrer Ausübung öffentlich angestellt. -/
  | angestellt
  /-- Ist zu ihrer Ausübung öffentlich ermächtigt. -/
  | ermaechtigt
  /-- Nichts davon, etwa eine Sammlerin mit privatem Fachwissen. -/
  | nurPrivat
  deriving DecidableEq, Repr

/-- § 109 Abs 3: Muss die Person der Bestellung folgen? `enthebung`: Ergebnis von `enthebung` (§ 110). -/
def folgepflicht (b : Berufsbezug) (enthebung : Wertung) : Wertung := Wertung.und (Wertung.ofBool (b != .nurPrivat)) (Wertung.nicht enthebung)

/-- § 109 Abs 4: Ist ein weiterer Sachverständiger beizuziehen? `antrag`: Antrag des Beschuldigten oder eines Nebenbeteiligten; `wichtigerGrund`: Die vorgebrachten wichtigen Gründe treffen zu. -/
def weitererSachverstaendiger (antrag : Bool) (wichtigerGrund : Wertung) : Wertung := Wertung.und (Wertung.ofBool antrag) wichtigerGrund

/-- Beispiele zum weiteren Sachverständigen. -/
theorem finstrg_weiterer_sachverstaendiger : weitererSachverstaendiger true .ja = .ja ∧ weitererSachverstaendiger true .nein = .nein ∧ weitererSachverstaendiger false .ja = .nein ∧ weitererSachverstaendiger true .offen = .offen := by
  decide

/-! ## Enthebung und Ablehnung (§ 110) -/

/-- Warum die Person nicht Sachverständige sein soll. -/
inductive Enthebungsgrund where
  /-- Abs 1: ein Weigerungsgrund des § 104 mit Glaubhaftmachung; nur auf Begehren der Person. -/
  | weigerungsgrund (g : Zeugen.Weigerungsgrund) (glaubhaft : Wertung) (begehrt : Bool)
  /-- Abs 2: Vorgesetzte untersagen die Tätigkeit; `oeffentlichBedienstet`: Die Person ist öffentlich Bedienstete; `dienstlich`: aus dienstlichen Gründen. -/
  | untersagt (oeffentlichBedienstet dienstlich : Bool)
  /-- Abs 2: Eine besondere Anordnung enthebt sie der Pflicht; gilt nur für öffentlich Bedienstete. -/
  | besondereAnordnung (oeffentlichBedienstet : Bool)
  deriving DecidableEq, Repr

/-- § 110 Abs 1 und 2: Ist die Person zu entheben? -/
def enthebung (tag : Datum) : Enthebungsgrund → Wertung
  | .weigerungsgrund g gl b => Wertung.und (Wertung.ofBool b) (Zeugen.darfSchweigen tag g gl)
  | .untersagt o d => Wertung.ofBool (o && d)
  | .besondereAnordnung o => Wertung.ofBool o

/-- Beispiele zur Enthebung: die Schwester des Beschuldigten, eine Beamtin, eine private Angestellte. -/
theorem finstrg_enthebung_beispiele :
    let e := enthebung ⟨2026, 3, 2⟩
    e (.weigerungsgrund (.angehoeriger .geschwister) .ja true) = .ja ∧ e (.weigerungsgrund (.angehoeriger .geschwister) .ja false) = .nein ∧ e (.weigerungsgrund (.angehoeriger .fremd) .ja true) = .nein ∧ e (.weigerungsgrund (.angehoeriger .geschwister) .nein true) = .nein ∧ e (.untersagt true true) = .ja ∧ e (.untersagt true false) = .nein ∧ e (.untersagt false true) = .nein ∧ e (.besondereAnordnung true) = .ja ∧ e (.besondereAnordnung false) = .nein := by
  decide +kernel

/-- Beispiele zur Folgepflicht (§ 109 Abs 3), jeder Berufsbezug und eine Enthebung. -/
theorem finstrg_folgepflicht_beispiele :
    folgepflicht .oeffentlichBestellt .nein = .ja ∧ folgepflicht .erwerb .nein = .ja ∧ folgepflicht .angestellt .nein = .ja ∧ folgepflicht .ermaechtigt .nein = .ja ∧ folgepflicht .nurPrivat .nein = .nein ∧
    folgepflicht .erwerb (enthebung ⟨2026, 3, 2⟩ (.weigerungsgrund (.angehoeriger .geschwister) .ja true)) = .nein := by
  decide +kernel

/-- § 110 Abs 3 mit § 72: Können Beschuldigte und Nebenbeteiligte den Sachverständigen ablehnen? `l`: Umstände wie bei einem Organ (`Befangenheit.Lage`; `zeugeOderAnzeiger` nur, wenn er Zeuge oder Anzeiger war, siehe Auslegung); `fachkundeZweifelhaft`: Umstände, die seine Fachkunde in Zweifel stellen, sind glaubhaft gemacht. Vor 15. August 2018 ist die Befangenheit `offen` (ältere Fassung des § 72 nicht verglichen), die Fachkunde zählt auch davor. -/
def ablehnung (tag : Datum) (l : Befangenheit.Lage) (fachkundeZweifelhaft : Wertung) : Wertung := Wertung.oder fachkundeZweifelhaft ((Befangenheit.befangen tag l).getD .offen)

/-- Beispiele: unbedenklich, zweifelhafte Fachkunde, Schwester des Beschuldigten, Anzeiger, Grenztag. -/
theorem finstrg_sv_ablehnung_beispiele :
    let a := ablehnung ⟨2026, 3, 2⟩
    a Befangenheit.musterOrgan .nein = .nein ∧ a Befangenheit.musterOrgan .ja = .ja ∧ a { Befangenheit.musterOrgan with sache := .andererPerson .geschwister } .nein = .ja ∧ a { Befangenheit.musterOrgan with zeugeOderAnzeiger := true } .nein = .ja ∧
    ablehnung ⟨2018, 8, 14⟩ Befangenheit.musterOrgan .ja = .ja ∧ ablehnung ⟨2018, 8, 14⟩ Befangenheit.musterOrgan .nein = .offen ∧ ablehnung ⟨2018, 8, 15⟩ Befangenheit.musterOrgan .nein = .nein := by
  decide +kernel

/-- Lesart 1 zu § 110 Abs 3: § 72 Abs 1 lit b wörtlich; die eigene Vernehmung als Sachverständiger zählt mit. -/
def ablehnungWoertlich (tag : Datum) (l : Befangenheit.Lage) (fachkundeZweifelhaft : Wertung) : Wertung := ablehnung tag { l with zeugeOderAnzeiger := true } fachkundeZweifelhaft

/-- **Auslegung:** Wörtlich genommen wäre auch der unbedenklichste Sachverständige abzulehnen; das kann nicht gemeint sein. -/
theorem lesart_eigene_rolle :
    ablehnungWoertlich ⟨2026, 3, 2⟩ Befangenheit.musterOrgan .nein = .ja ∧ ablehnung ⟨2026, 3, 2⟩ Befangenheit.musterOrgan .nein = .nein := by
  decide +kernel

/-! ## Eid (§ 111) -/

/-- Was vor dem Gutachten geschieht. -/
inductive Eidschritt where
  /-- Erinnerung an den allgemein geleisteten Eid. -/
  | erinnerung
  /-- Sachverständigeneid vor Beginn der Beweisaufnahme. -/
  | eid
  /-- Kein Eid. -/
  | keiner
  /-- Hängt davon ab, ob der Eid erforderlich ist. -/
  | ungewiss
  deriving DecidableEq, Repr

/-- § 111: `allgemeinVereidigt`: für Gutachten dieser Art allgemein vereidigt; `erforderlich`: Die Finanzstrafbehörde hält den Eid wegen der besonderen Tragweite des Falles für erforderlich. -/
def eidschritt (allgemeinVereidigt : Bool) (erforderlich : Wertung) : Eidschritt :=
  if allgemeinVereidigt then .erinnerung else match erforderlich with
    | .ja => .eid
    | .nein => .keiner
    | .offen => .ungewiss

/-- Ausgewiesen (alle Fälle). -/
theorem finstrg_eidschritt_faelle : eidschritt true .ja = .erinnerung ∧ eidschritt true .nein = .erinnerung ∧ eidschritt false .ja = .eid ∧ eidschritt false .nein = .keiner ∧ eidschritt false .offen = .ungewiss := by
  decide

/-- **Befund:** Ist der Eid wegen der besonderen Tragweite erforderlich, aber nicht unbedingt, kann der Sachverständige vereidigt werden, die Zeugin nicht. -/
theorem gutachtereid_leichter_als_zeugeneid : eidschritt false .ja = .eid ∧ Zeugen.vereidigung ⟨.ja, .nein, 40, []⟩ = .nein := by
  decide

/-! ## Gebühren (§§ 112, 112a) -/

/-- Womit die Tätigkeit endete. -/
inductive Ende where
  /-- Das Gutachten wurde erstattet. -/
  | gutachten (tag : Datum)
  /-- Das Gutachten entfiel; der Sachverständige wurde entlassen. -/
  | entlassung (tag : Datum)
  deriving DecidableEq, Repr

/-- Der Tag, ab dem die Frist läuft. -/
def Ende.tag : Ende → Datum
  | .gutachten t | .entlassung t => t

/-- § 112 Abs 2: letzter Tag, um den Ersatz geltend zu machen: zwei Wochen, nach § 108 BAO. Danach ist der Anspruch verloren. Dieselbe Rechnung wie bei Zeugen. -/
def ersatzBis (k : AVG.Fristen.Kalender) (e : Ende) : Datum := Zeugen.ersatzBis k e.tag

/-- § 112a: Ersatz und Frist für Dolmetscher (`ende`: Ende der Übersetzung); `none` vor 15. August 2018. -/
def dolmetscherErsatzBis (tag : Datum) (k : AVG.Fristen.Kalender) (ende : Datum) : Option Datum := if seit .milderung2018 tag then some (ersatzBis k (.gutachten ende)) else none

/-- Beispiele und Grenztag 15. August 2018. -/
theorem finstrg_sv_ersatz_beispiele :
    ersatzBis AVG.Fristen.kalender2026 (.gutachten ⟨2026, 3, 2⟩) = ⟨2026, 3, 16⟩ ∧ ersatzBis AVG.Fristen.kalender2026 (.entlassung ⟨2026, 3, 20⟩) = ⟨2026, 4, 7⟩ ∧
    dolmetscherErsatzBis ⟨2026, 3, 2⟩ AVG.Fristen.kalender2026 ⟨2026, 3, 2⟩ = some ⟨2026, 3, 16⟩ ∧ dolmetscherErsatzBis ⟨2018, 8, 14⟩ AVG.Fristen.kalender2026 ⟨2018, 8, 14⟩ = none ∧ (dolmetscherErsatzBis ⟨2018, 8, 15⟩ AVG.Fristen.kalender2026 ⟨2018, 8, 15⟩).isSome = true := by
  decide +kernel

/-! ## Augenschein (§ 113) -/

/-- Wie Beschuldigte und Nebenbeteiligte eingebunden werden. -/
inductive Einbindung where
  /-- Sie sind beizuziehen. -/
  | beiziehen
  /-- Sie sind rechtzeitig zu verständigen, mit dem Hinweis, dass ihnen die Teilnahme freisteht. -/
  | verstaendigen
  /-- Eines von beidem; welches, hängt von der Zweckdienlichkeit ab. -/
  | ungewiss
  deriving DecidableEq, Repr

/-- § 113 Abs 1 Satz 2 und 3. -/
def einbindung : Wertung → Einbindung
  | .ja => .beiziehen
  | .nein => .verstaendigen
  | .offen => .ungewiss

/-- § 113 Abs 1 Satz 2 und 3: Hat die Behörde den Beschuldigten richtig eingebunden? `verstaendigt`: rechtzeitig und mit dem Hinweis, dass ihm die Teilnahme freisteht. -/
def einbindungKorrekt (e : Einbindung) (beigezogen verstaendigt : Bool) : Wertung := match e with
  | .beiziehen => Wertung.ofBool beigezogen
  | .verstaendigen => Wertung.ofBool (beigezogen || verstaendigt)
  | .ungewiss => if beigezogen then .ja else if verstaendigt then .offen else .nein

/-- **Befund:** Ein Augenschein, von dem der Beschuldigte vorher gar nichts erfährt, verletzt § 113 immer; ihn beizuziehen genügt immer. -/
theorem augenschein_nie_ohne_verstaendigung (z : Wertung) : einbindungKorrekt (einbindung z) false false = .nein ∧ einbindungKorrekt (einbindung z) true false = .ja := by
  cases z <;> decide

/-- Beispiele zur bloßen Verständigung. -/
theorem finstrg_augenschein_beispiele : einbindungKorrekt (einbindung .nein) false true = .ja ∧ einbindungKorrekt (einbindung .ja) false true = .nein ∧ einbindungKorrekt (einbindung .offen) false true = .offen := by
  decide

/-- § 113 Abs 1 und § 114 Abs 3: Darf der Beschuldigte vom Augenschein ausgeschlossen werden? Nur wo § 114 Abs 3 es bei einer Beweisaufnahme erlaubte, und auch dann `offen`, weil § 113 vorgehen könnte (siehe Auslegung). -/
def ausschlussVomAugenschein (wiederholbar besondereUmstaende : Wertung) : Wertung := Wertung.und (Beweise.ausschlussErlaubt wiederholbar besondereUmstaende) .offen

/-- Beispiele zum Ausschluss. -/
theorem finstrg_augenschein_ausschluss : ausschlussVomAugenschein .nein .ja = .nein ∧ ausschlussVomAugenschein .ja .nein = .nein ∧ ausschlussVomAugenschein .ja .ja = .offen := by
  decide

/-- Rechte eines bestellten Verteidigers beim Augenschein. -/
inductive Verteidigerlage where
  /-- Verständigt und zugelassen. -/
  | verstaendigtUndZugelassen
  /-- Nicht verständigt. -/
  | nichtVerstaendigt
  /-- Verständigt, aber die Beteiligung wurde versagt. -/
  | versagt
  deriving DecidableEq, Repr

/-- § 113 Abs 1 Satz 4 und 5: Ist der Verteidiger richtig eingebunden? `none`, wenn (noch) keiner bestellt ist. -/
def verteidigerKorrekt (bestellt : Bool) (l : Verteidigerlage) : Option Bool := if bestellt then some (l == .verstaendigtUndZugelassen) else none

/-- Ausgewiesen (alle Fälle). -/
theorem finstrg_verteidiger_augenschein : verteidigerKorrekt true .verstaendigtUndZugelassen = some true ∧ verteidigerKorrekt true .nichtVerstaendigt = some false ∧ verteidigerKorrekt true .versagt = some false ∧ verteidigerKorrekt false .nichtVerstaendigt = none := by
  decide

/-- § 113 Abs 1 letzter Satz: Darf der Beschuldigte beantragen, dass eine Person seines Vertrauens beigezogen wird? Für Nebenbeteiligte gilt der Satz nicht. `selbstAnwesend`: Der bloß verständigte Beschuldigte nimmt selbst teil. Ob dem Antrag zu folgen ist, siehe Auslegung. -/
def vertrauenspersonBeantragbar (beigezogen verteidiger selbstAnwesend : Bool) : Wertung :=
  if beigezogen || verteidiger then .nein else if selbstAnwesend then .offen else .ja

/-- Beispiele zu jeder Voraussetzung. -/
theorem finstrg_augenschein_vertrauensperson :
    vertrauenspersonBeantragbar false false false = .ja ∧ vertrauenspersonBeantragbar true false false = .nein ∧ vertrauenspersonBeantragbar false true false = .nein ∧ vertrauenspersonBeantragbar false false true = .offen := by
  decide

end AustrianLawLean.FinStrG.Sachverstaendige
