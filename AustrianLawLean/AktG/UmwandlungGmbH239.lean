import AustrianLawLean.AktG.VerschmelzungGmbH234a
import AustrianLawLean.AktG.Vermoegensuebertragung235
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Umwandlung einer Aktiengesellschaft in eine GmbH (§§ 239 bis 244 AktG)

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Aktiengesetz (Gesetzesnummer `10002070`): § 239 (`NOR40109400`), § 241 (`NOR40109402`), § 242 (`NOR40109403`), § 244 (`NOR40109405`), seit 1. August 2009; § 240 (`NOR40194648`), seit 3. Jänner 2018; § 243 (`NOR40248484`), seit 1. Dezember 2022. Vorfassungen (historisch gelesen): § 240 bis 2. Jänner 2018 (`NOR40109401`, ohne Abs 3), § 243 bis 30. November 2022 (`NOR40109404`, Frist ab der **Veröffentlichung** der Eintragung), § 244 bis 31. Juli 2009 (`NOR40091668`). § 244 Abs 1 und 4 sowie § 234b gelten nach § 262 Abs 13 für Umwandlungsbeschlüsse nach dem 15. Dezember 2007; die neuen Abs 2 und 3 nicht für Hauptversammlungen, die vor dem 1. August 2009 einberufen wurden (§ 262 Abs 16). Vor dem jeweils maßgebenden Tag antwortet das Modul nicht (`none`).

Zitate:
* **§ 239 AktG:**
  * § 239 Abs 1: „Eine Aktiengesellschaft kann durch Beschluß der Hauptversammlung in eine Gesellschaft mit beschränkter Haftung umgewandelt werden.“
  * § 239 Abs 2 Satz 1: „Der Beschluß bedarf einer Mehrheit, die mindestens drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals umfaßt.“
  * § 239 Abs 2 Satz 2: „Die Satzung kann diese Mehrheit durch eine größere Kapitalmehrheit ersetzen und noch andere Erfordernisse aufstellen.“
  * § 239 Abs 3: „Im Beschluß sind die Firma und die weiteren zur Durchführung der Umwandlung nötigen Satzungsänderungen festzusetzen.“
  * § 239 Abs 4 Satz 1: „Der Nennbetrag der Geschäftsanteile kann abweichend von dem Betrag festgesetzt werden, der auf die Aktien als anteiliger Betrag des Grundkapitals entfällt.“
  * § 239 Abs 4 Satz 2: „Der abweichenden Festsetzung muß jeder Aktionär zustimmen, der durch sie gehindert wird, sich mit seinem gesamten Anteil zu beteiligen.“
* **§ 240 AktG:**
  * § 240 Abs 1 Satz 1: „Zugleich mit dem Umwandlungsbeschluss sind die Geschäftsführer und die Gesellschafter zur Eintragung in das Firmenbuch anzumelden.“
  * § 240 Abs 1 Satz 2: „Soweit Aktionäre unbekannt sind, ist dies unter Bezeichnung der Aktienurkunde und des auf die Aktie entfallenden Geschäftsanteils anzugeben.“
  * § 240 Abs 2 Satz 1: „Der Anmeldung ist die Bilanz beizufügen, die der Umwandlung zugrunde gelegt ist.“
  * § 240 Abs 2 Satz 2: „§ 220 Abs. 3 gilt sinngemäß.“
  * § 240 Abs 3: „Ist die übertragende Aktiengesellschaft im Inland börsenotiert, so darf die Umwandlung erst zur Eintragung angemeldet werden, nachdem unter Hinweis auf die geplante Umwandlung innerhalb der letzten sechs Monate vor der Anmeldung oder unter Hinweis auf den gefassten Umwandlungsbeschluss eine Angebotsunterlage nach dem 5. Teil des ÜbG veröffentlicht wurde.“
* **§ 241 AktG:**
  * § 241 Satz 1: „Von der Eintragung der Umwandlung an besteht die Gesellschaft als Gesellschaft mit beschränkter Haftung weiter.“
  * § 241 Satz 2: „Das Grundkapital ist zum Stammkapital, die Aktien sind zu Geschäftsanteilen geworden, die an einer Aktie bestehenden Rechte Dritter bestehen an dem Geschäftsanteil weiter, der an ihre Stelle tritt.“
  * § 241 Satz 3: „Sieht der Gesellschaftsvertrag einen Aufsichtsrat vor, so bleiben die Mitglieder des bisherigen Aufsichtsrats im Amt, wenn die Hauptversammlung nichts anderes beschließt.“
* **§ 242 AktG:**
  * § 242: „Für den Umtausch der Aktien gegen Geschäftsanteile gilt § 67, bei Zusammenlegung von Aktien § 179 über die Kraftloserklärung von Aktien sinngemäß; einer Genehmigung des Gerichts bedarf es nicht.“
* **§ 243 AktG:**
  * § 243 Satz 1: „Den Gläubigern der Gesellschaft, deren Forderungen vor der Eintragung der Umwandlung begründet worden sind, ist, wenn sie sich binnen sechs Monaten nach der Eintragung zu diesem Zweck melden, Sicherheit zu leisten, soweit sie nicht Befriedigung verlangen können.“
  * § 243 Satz 2: „Die Gläubiger sind in der Veröffentlichung der Eintragung auf dieses Recht hinzuweisen.“
* **§ 244 AktG:**
  * § 244 Abs 1: „Jedem Aktionär, der gegen die Umwandlung Widerspruch zur Niederschrift erklärt hat, steht gegenüber der Gesellschaft oder einem Dritten, der die Barabfindung angeboten hat, das Recht auf angemessene Barabfindung gegen Hingabe seiner Geschäftsanteile zu.“
  * § 244 Abs 2: „Der Vorstand hat der Hauptversammlung einen schriftlichen Bericht vorzulegen, in dem die Höhe der den Aktionären angebotenen Barabfindung begründet wird.“
  * § 244 Abs 3 Satz 1: „Die Angemessenheit der Bedingungen der Barabfindung ist durch einen sachverständigen Prüfer zu prüfen.“
  * § 244 Abs 3 Satz 2: „Der Vorstand hat den Prüfungsbericht der Hauptversammlung vorzulegen.“
  * § 244 Abs 4: „Im übrigen gilt § 234b sinngemäß.“
* Zu § 243 bis 30. November 2022 (`NOR40109404`, historisch): „Den Gläubigern der Gesellschaft, deren Forderungen vor der Veröffentlichung der Eintragung der Umwandlung in das Firmenbuch begründet sind, ist, wenn sie sich binnen sechs Monaten nach der Veröffentlichung der Eintragung zu diesem Zwecke melden, Sicherheit zu leisten, soweit sie nicht Befriedigung verlangen können. Die Gläubiger sind in der Veröffentlichung auf dieses Recht hinzuweisen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 25. Dezember 2026, Justiz: Rechtssätze zu § 239 (4), § 240 (1), § 241 (4), § 244 (1), alle gesichtet; § 242 und § 243 ohne Treffer. Suchworte ‚formwechselnde Umwandlung‘ (Rechtssätze 3, Entscheidungstexte 11) und ‚Barabfindung Umwandlung‘ (2 / 38). VwGH und VfGH zu § 239 (Review, 25. Dezember 2026): keine Treffer; zu §§ 240 bis 244 nicht abgefragt.

* § 239, § 241, OGH **RS0049496** (`ECLI:AT:OGH0002:1989:RS0049496`, 6Ob702/88): »Durch formwechselnde Umwandlung einer Aktiengesellschaft in eine GmbH gemäß § 239 AktG wird die Identität der Gesellschaft nicht berührt.« Gerechnet (`wirkung241`).
* § 239, OGH **RS0122411** (`ECLI:AT:OGH0002:2007:RS0122411`, 2Ob105/07s): »werden beim Formwechsel die Rechtsverhältnisse, wie zum Beispiel aufrechte Arbeitsverhältnisse, als ident fortgesetzt.« Entspricht dem Fortbestand.
* § 239 Abs 1, OGH **RS0117065** (`ECLI:AT:OGH0002:2002:RS0117065`, 6Ob164/02i): »Die formwechselnde Umwandlung einer aufgelösten (in Liquidation befindlichen) Aktiengesellschaft in eine Gesellschaft mit beschränkter Haftung in Liquidation ist nicht zulässig.« Gerechnet (`umwandlung239`).
* § 244, OGH **RS0129030** (`ECLI:AT:OGH0002:2013:RS0129030`, 6Ob83/13v), »materiell-rechtliche Frist«: gerechnet im Modul zu § 234b.
* **RS0049501** und **RS0049464** (§ 241) betreffen Einbringung nach dem StruktVG und Nichtigkeit von Beschlüssen, nicht die Wirkungen der Umwandlung; **RS0049499** (§ 240) die Liquidation nach einer Verschmelzung; **RS0122412** die Abgrenzung zum UmwG. Nicht gerechnet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Sechs Monate vor der Anmeldung (§ 240 Abs 3):** Die Rückrechnung an einem freien Tag regelt der Satz nicht; zwischen dem rechnerischen Tag und dem vorangehenden Werktag `offen` (`angebotsunterlage240`). Am Tag der Anmeldung selbst veröffentlicht: ob ‚nachdem‘ erfüllt ist, `offen`.
* **Ausnahmen von der Prüfung (§ 244 Abs 3 und 4):** Ob die Ausnahmen des § 234b Abs 2 (Alleingesellschafter, Verzicht) über Abs 4 auch die eigene Prüfungspflicht des Abs 3 aufheben, sagt der Text nicht: `offen` (`pruefungNoetig244`).
* **Übergang (§ 243):** § 262 Abs 44 regelt nur das Inkrafttreten, keine Übergangsregel. Für Eintragungen vor dem 1. Dezember 2022 rechnet `sicherheit243` wie zu § 226 mit der Veröffentlichung, auch wenn sie erst danach erfolgte.
* **Ausschluss im neuen Gesellschaftsvertrag (§ 244 Abs 4):** Nach § 244 Abs 4 gilt § 234b sinngemäß, dessen Abs 4 den Ausschluss im Vertrag einer GmbH erlaubt (Lesart: er wirkt). Der Vertrag der GmbH entsteht aber erst mit dem Mehrheitsbeschluss, und Abs 4 Satz 2 verlangt für Änderungen alle Gesellschafter; § 262 Abs 13 nennt die Klausel nur zu § 234b Abs 4 und § 253, nicht zu § 244 (Lesart: er nimmt nichts). `anspruch244` gibt darum `offen`.
* **Aufsichtsrat (§ 241 Satz 3):** Der Satz spricht nur vom Fall, dass der Gesellschaftsvertrag einen Aufsichtsrat vorsieht.

## Befunde

* **Formwechsel:** Aus der Aktiengesellschaft wird eine GmbH, **dieselbe** Gesellschaft. Das Grundkapital wird zum Stammkapital, Aktien werden zu Geschäftsanteilen, Rechte Dritter (etwa ein Pfandrecht) hängen dann am Anteil (`wirkung241`).
* **Mehrheit (`beschluss239`):** Drei Viertel des vertretenen Kapitals, die Satzung darf nur mehr verlangen. Weicht der Nennbetrag der Anteile ab, muss jeder Aktionär zustimmen, der dadurch nicht mit allem mitkommt.
* **Gläubiger (`sicherheit243`):** Wer vor der Eintragung eine Forderung hatte und sich binnen sechs Monaten meldet, bekommt Sicherheit, soweit er noch nicht Zahlung verlangen kann. Anders als bei der Verschmelzung (§ 226) muss er keine Gefährdung glaubhaft machen (`sicherheit243_ohne_gefaehrdung`).
* **Barabfindung (`anspruch244`):** Wer Widerspruch zur Niederschrift erklärt hat und bis zur Geltendmachung Aktionär war, kann die Anteile gegen angemessenes Geld hergeben; dafür gelten die Regeln zu § 234b. Ob der neue Gesellschaftsvertrag das einschränken kann, ist offen.
* **Verschmelzung mit einer GmbH (`angebotsunterlage234a`):** Auch dort muss eine börsenotierte AG vorher eine Angebotsunterlage veröffentlichen (`sinngemaess239_beispiele`).

**Annahmen:** (1) Die Meldefrist nach § 243 läuft wie die nach § 226 (`GmbHG.Verschmelzung96.meldefristEnde96`). (2) ‚Im Inland börsenotiert‘ ist eine Eingabe.

## Nicht modelliert

* @nicht-modelliert p239/abs4/satz1: Gestattung, den Nennbetrag abweichend festzusetzen; die Folge (Zustimmung) rechnet `nennbetragZustimmung239`.
* @nicht-modelliert p243/t1/satz2: Hinweis in der Veröffentlichung; Ordnungspflicht ohne genannte Rechtsfolge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 239, 240, 241, 242, 243, 244 AktG, OGH RS0049496, RS0122411, RS0117065, RS0129030 | `umwandlung239_beispiele`, `angebotsunterlage240_rueckrechnung`, `sicherheit243_ohne_gefaehrdung`, `anspruch244_wie_234b`

namespace AustrianLawLean.AktG.UmwandlungGmbH239

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.AVG.Fristen (Tag tagNr)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Fristfunktion argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (notwendigeBedingung)
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.AktG.GruenderFirma (seit)
open AustrianLawLean.AktG.Kapitalerhoehung149 (Kapitalmehrheit)
open AustrianLawLean.AktG.VerschmelzungGmbH234a (anspruch234b Ausschluss234b nachStichtag234)
open AustrianLawLean.AktG.Vermoegensuebertragung235 (ab236 beschluss237)

/-- Inkrafttreten der heutigen Fassungen der §§ 239, 241, 242 (und 244). -/
def ab239 : Datum := ⟨2009, 8, 1⟩
/-- Inkrafttreten des § 240 Abs 3. -/
def ab240 : Datum := ⟨2018, 1, 3⟩
/-- Inkrafttreten der heutigen Fassung des § 243. -/
def ab243 : Datum := ⟨2022, 12, 1⟩

/-! ## Voraussetzungen (§ 239) -/

/-- **§ 239 Abs 1:** Kann die Aktiengesellschaft in eine GmbH umgewandelt werden? Durch Beschluss der Hauptversammlung ja (`besteht`), ohne Beschluss sagt
    der Satz nichts; eine aufgelöste Gesellschaft nicht (RS0117065).
    * @key p239/abs1 -/
def umwandlung239 (tag : Datum) (aufgeloest beschlossen : Bool) : Option Ausgang :=
  seit ab239 tag (if aufgeloest then .ausgeschlossen else if beschlossen then .besteht else .nichtGeregelt)

/-- **§ 239 Abs 2:** Ist der Umwandlungsbeschluss gefasst? Dieselbe Regel wie nach § 237 Abs 1 (`Vermoegensuebertragung235.beschluss237`): drei Viertel
    des vertretenen Kapitals, nur vergrößerbar.
    * @key p239/abs2/satz1
    * @key p239/abs2/satz2 -/
def beschluss239 (tag : Datum) (satzung : Kapitalmehrheit) (ja nein jaKapital vertreten : Nat) (weitereErfordernisse : Wertung) : Option (Option Wertung) :=
  beschluss237 tag satzung ja nein jaKapital vertreten weitereErfordernisse

/-- Was der Beschluss festsetzen muss. -/
inductive Festsetzung239 where
  | firma
  | satzungsaenderungen
  deriving DecidableEq, Repr

/-- **§ 239 Abs 3:** Die fehlenden Festsetzungen: Firma und die nötigen Satzungsänderungen.
    * @key p239/abs3 -/
def fehlendeFestsetzungen239 (tag : Datum) (firma satzungsaenderungen : Bool) : Option (List Festsetzung239) :=
  seit ab239 tag ((if firma then [] else [.firma]) ++ (if satzungsaenderungen then [] else [.satzungsaenderungen]))

/-- Ein Aktionär bei abweichendem Nennbetrag. -/
structure Aktionaer239 where
  /-- Hindert ihn die Festsetzung, sich mit dem gesamten Anteil zu beteiligen? -/
  gehindert : Bool
  /-- Hat er zugestimmt? -/
  zugestimmt : Bool
  deriving DecidableEq, Repr

/-- **§ 239 Abs 4 Satz 2:** Fehlt eine nötige Zustimmung zum abweichenden Nennbetrag? Jeder gehinderte Aktionär muss zustimmen (`ausgeschlossen`, wenn
    einer fehlt); sonst, und ohne Abweichung, ‚nicht geregelt‘.
    * @key p239/abs4/satz2 -/
def nennbetragZustimmung239 (tag : Datum) (abweichend : Bool) (aktionaere : List Aktionaer239) : Option Ausgang :=
  seit ab239 tag (if !abweichend then .nichtGeregelt
    else notwendigeBedingung (Wertung.ofBool (aktionaere.all (fun a => !a.gehindert || a.zugestimmt))))

/-! ## Anmeldung (§ 240) -/

/-- Wer mit dem Beschluss anzumelden ist. -/
inductive Anzumelden240 where
  | geschaeftsfuehrer
  | gesellschafter
  deriving DecidableEq, Repr

/-- **§ 240 Abs 1 Satz 1:** Wer fehlt in der Anmeldung, die zugleich mit dem Beschluss zu machen ist: Geschäftsführer und Gesellschafter.
    * @key p240/abs1/satz1 -/
def fehlendeAnmeldung240 (tag : Datum) (geschaeftsfuehrer gesellschafter : Bool) : Option (List Anzumelden240) :=
  seit ab239 tag ((if geschaeftsfuehrer then [] else [.geschaeftsfuehrer]) ++ (if gesellschafter then [] else [.gesellschafter]))

/-- **§ 240 Abs 1 Satz 2:** Ist ein unbekannter Aktionär richtig angegeben? Mit Bezeichnung der Aktienurkunde **und** des entfallenden Geschäftsanteils
    (sonst `ausgeschlossen`); für bekannte Aktionäre sagt der Satz nichts.
    * @key p240/abs1/satz2 -/
def unbekannterAktionaer240 (tag : Datum) (unbekannt urkundeBezeichnet anteilBezeichnet : Bool) : Option Ausgang :=
  seit ab239 tag (if !unbekannt then .nichtGeregelt else notwendigeBedingung (Wertung.ofBool (urkundeBezeichnet && anteilBezeichnet)))

/-- **§ 240 Abs 2 Satz 1:** Fehlt die Bilanz, die der Umwandlung zugrunde liegt, ist die Anmeldung nicht vollständig (`ausgeschlossen`), sonst sagt der
    Satz nichts.
    * @key p240/abs2/satz1 -/
def bilanzBeigefuegt240 (tag : Datum) (beigefuegt : Bool) : Option Ausgang :=
  seit ab239 tag (notwendigeBedingung (Wertung.ofBool beigefuegt))

/-- **§ 240 Abs 2 Satz 2 mit § 220 Abs 3 Satz 3:** Liegt der Stichtag der Bilanz höchstens neun Monate vor der Anmeldung? Wie bei der Verschmelzung
    (`GmbHG.Verschmelzung96.anmeldungEnde96`), auch mit dem offenen Ende im Frühjahr 2020.
    * @key p240/abs2/satz2 -/
def bilanzRechtzeitig240 (k : Fristkalender) (stichtag anmeldung : KalenderTag) : Option Wertung :=
  seit ab239 anmeldung.val ((GmbHG.Verschmelzung96.anmeldungEnde96 k stichtag).rechtzeitig anmeldung.val.toTag)

/-- Worauf die Angebotsunterlage hingewiesen hat. -/
inductive Hinweis240 where
  | geplanteUmwandlung
  | gefassterBeschluss
  | keiner
  deriving DecidableEq, Repr

/-- **§ 240 Abs 3 (Rückrechnung):** Ist die Angebotsunterlage nach dem 5. Teil ÜbG richtig veröffentlicht? Unter Hinweis auf die geplante Umwandlung in den
    letzten sechs Monaten vor der Anmeldung (rechnerisch `monateZurueck`, an einem freien Tag zurückgerechnet bis zum vorangehenden Werktag `offen`) oder
    unter Hinweis auf den gefassten Beschluss. Am Tag der Anmeldung: `offen`; danach nein.
    * @key p240/abs3 -/
def veroeffentlichungPasst240 (k : Fristkalender) (h : Hinweis240) (veroeffentlicht anmeldung : Datum) : Wertung :=
  if Datum.lt anmeldung veroeffentlicht then .nein
  else match h with
    | .keiner => .nein
    | .gefassterBeschluss => if veroeffentlicht = anmeldung then .offen else .ja
    | .geplanteUmwandlung =>
      let grenze := (Fristfunktion.rueckwaerts).ende k (Grundlagen.DatumZurueck.monateZurueck anmeldung 6).toTag
      if veroeffentlicht.toTag < grenze.frueh then .nein
      else if veroeffentlicht.toTag < grenze.spaet then .offen
      else if veroeffentlicht = anmeldung then .offen else .ja

/-- **§ 240 Abs 3:** Darf die Umwandlung angemeldet werden? Nur bei im Inland börsenotierter Gesellschaft gilt die Sperre; ohne Unterlage oder
    Veröffentlichung `ausgeschlossen`; vor dem 3. Jänner 2018 keine Antwort.
    * @key p240/abs3 -/
def angebotsunterlage240 (k : Fristkalender) (boersenotiert : Bool) (unterlage : Option (Hinweis240 × Datum)) (anmeldung : Datum) : Option Ausgang :=
  seit ab240 anmeldung (if !boersenotiert then .nichtGeregelt
    else match unterlage with
      | none => .ausgeschlossen
      | some (h, d) => notwendigeBedingung (veroeffentlichungPasst240 k h d anmeldung))

/-- **§ 234a Abs 2 Satz 1 mit § 240 Abs 3 (sinngemäß):** Darf die Verschmelzung der Aktiengesellschaft mit einer GmbH angemeldet werden? Ist die
    übertragende AG im Inland börsenotiert, braucht es zuvor die Angebotsunterlage: unter Hinweis auf die geplante Verschmelzung innerhalb der letzten sechs
    Monate oder auf den gefassten Verschmelzungsbeschluss (`Hinweis240.geplanteUmwandlung` steht hier für die geplante Verschmelzung). Für Beschlüsse bis
    15. Dezember 2007 und Anmeldungen vor dem 3. Jänner 2018 keine Antwort.
    * @key p234a/abs2/satz1 -/
def angebotsunterlage234a (k : Fristkalender) (beschluss : Datum) (boersenotiert : Bool) (unterlage : Option (Hinweis240 × Datum)) (anmeldung : Datum) :
    Option Ausgang :=
  (angebotsunterlage240 k boersenotiert unterlage anmeldung).bind (nachStichtag234 beschluss)

/-! ## Wirkung der Eintragung (§ 241) und Umtausch (§ 242) -/

/-- **§ 241 Satz 1:** Von der Eintragung an besteht dieselbe Gesellschaft als GmbH weiter. Davor sagt der Satz nichts.
    * @key p241/t1/satz1 -/
def wirkung241 (eintragung : Option Datum) (tag : Datum) : Option Ausgang :=
  seit ab239 tag (match eintragung with
    | none => .nichtGeregelt
    | some e => if Datum.lt tag e then .nichtGeregelt else .besteht)

/-- Was bei einem Formwechsel zwischen AG und GmbH an die Stelle von etwas anderem tritt. -/
inductive Stueck241 where
  | grundkapital
  | stammkapital
  | aktie
  | geschaeftsanteil
  | rechtDritterAnAktie
  | rechtDritterAmGeschaeftsanteil
  deriving DecidableEq, Repr

/-- **§ 241 Satz 2:** Was tritt am Tag `tag` an die Stelle? Ab der Eintragung wird das Grundkapital zum Stammkapital, die Aktie zum Geschäftsanteil, und
    das Recht eines Dritten an der Aktie besteht am Anteil weiter. Vor der Eintragung und für anderes sagt der Satz nichts (`none` innen).
    * @key p241/t1/satz2 -/
def nachfolger241 (eintragung : Option Datum) (tag : Datum) (s : Stueck241) : Option (Option Stueck241) :=
  (wirkung241 eintragung tag).map (fun w =>
    if w = .besteht then
      match s with
      | .grundkapital => some .stammkapital
      | .aktie => some .geschaeftsanteil
      | .rechtDritterAnAktie => some .rechtDritterAmGeschaeftsanteil
      | _ => none
    else none)

/-- **§ 241 Satz 3:** Bleiben die Mitglieder des bisherigen Aufsichtsrats im Amt? Nur wenn der Gesellschaftsvertrag einen vorsieht und die
    Hauptversammlung nichts anderes beschließt; ohne Aufsichtsrat im Vertrag und bei abweichendem Beschluss ‚nicht geregelt‘.
    * @key p241/t1/satz3 -/
def aufsichtsratBleibt241 (tag : Datum) (vertragSiehtAufsichtsratVor hauptversammlungAndersBeschlossen : Bool) : Option Ausgang :=
  seit ab239 tag (if vertragSiehtAufsichtsratVor && !hauptversammlungAndersBeschlossen then .besteht else .nichtGeregelt)

/-- Die Vorschrift für die Kraftloserklärung. -/
inductive Kraftlos242 where
  | p67
  | p179
  deriving DecidableEq, Repr

/-- Die Regel des Umtauschs. -/
structure Umtausch242 where
  vorschrift : Kraftlos242
  /-- Genehmigung des Gerichts (`ausgeschlossen`: nicht nötig). -/
  gerichtsgenehmigung : Ausgang
  deriving DecidableEq, Repr

/-- **§ 242:** Für den Umtausch gilt § 67, bei Zusammenlegung § 179 sinngemäß; keine Genehmigung des Gerichts.
    * @key p242/t1 -/
def umtausch242 (tag : Datum) (zusammenlegung : Bool) : Option Umtausch242 :=
  seit ab239 tag ⟨if zusammenlegung then .p179 else .p67, .ausgeschlossen⟩

/-! ## Gläubigerschutz (§ 243) -/

/-- Das Ergebnis zum Gläubigerschutz. -/
inductive Sicherheit243 where
  /-- Sicherheit für diesen Betrag in Cent. -/
  | sicherheit (betragCent : Nat)
  /-- Keine Sicherheit. -/
  | keine
  /-- Nicht entschieden (gleicher Tag, Meldefrist offen, Übergang). -/
  | offen
  deriving DecidableEq, Repr

/-- **§ 243 Satz 1:** Sicherheit für die Forderung, ‚soweit sie nicht Befriedigung verlangen können‘. Für Eintragungen ab dem 1. Dezember 2022 zählen
    Begründung vor der **Eintragung** und Meldung binnen sechs Monaten nach ihr; für Eintragungen davor (§ 262 Abs 44 regelt nur das Inkrafttreten) die
    **Veröffentlichung** der Eintragung (`NOR40109404`), deren Tag man angeben muss, sonst keine Antwort (wie `GmbHG.Verschmelzung96.sicherheit96`).
    Kein Erfordernis einer Gefährdung. Gleicher Tag von Begründung und Stichtag oder Meldung vor dem Stichtag: `offen`.
    * @key p243/t1/satz1 -/
def sicherheit243 (k : Fristkalender) (begruendet eintragung : KalenderTag) (veroeffentlichung : Option KalenderTag) (meldung : KalenderTag)
    (forderungCent befriedigungVerlangbarCent : Nat) : Option Sicherheit243 :=
  if Datum.lt eintragung.val ab239 then none
  else (if Datum.le ab243 eintragung.val then some eintragung else veroeffentlichung).map (fun s =>
    if Datum.lt s.val begruendet.val then .keine
    else match (GmbHG.Verschmelzung96.meldefristEnde96 k s).rechtzeitig meldung.val.toTag with
      | .nein => .keine
      | z =>
        if forderungCent - befriedigungVerlangbarCent = 0 then .keine
        else if z = .offen || begruendet.val = s.val || Datum.lt meldung.val s.val then .offen
        else .sicherheit (forderungCent - befriedigungVerlangbarCent))

/-! ## Barabfindung (§ 244) -/

/-- **§ 244 Abs 1 mit Abs 4 und § 234b Abs 3:** Barabfindung gegen Hingabe der Anteile nach Widerspruch zur Niederschrift und durchgehender
    Gesellschafterstellung bis zur Geltendmachung (`VerschmelzungGmbH234a.anspruch234b`, die andere Rechtsform liegt vor). Sieht der neue
    Gesellschaftsvertrag einen Ausschluss oder eine Einschränkung vor, ist offen, ob das wirkt (siehe Wortlautfragen).
    * @key p244/abs1
    * @key p244/abs4 -/
def anspruch244 (beschluss : Datum) (widerspruch durchgehend : Bool) (a : Ausschluss234b) : Option Ausgang :=
  (anspruch234b beschluss true widerspruch durchgehend .keiner).map (fun x => if x = .besteht ∧ a ≠ .keiner then .offen else x)

/-- **§ 244 Abs 2:** Ist der Bericht zur Barabfindung da? Schriftlich und mit Begründung der Höhe, vorzulegen an die Hauptversammlung; bei Einberufung vor
    dem 1. August 2009 keine Antwort.
    * @key p244/abs2 -/
def bericht244 (einberufen : Datum) (schriftlich begruendet vorgelegt : Bool) : Option Ausgang :=
  seit ab239 einberufen (notwendigeBedingung (Wertung.ofBool (schriftlich && begruendet && vorgelegt)))

/-- **§ 244 Abs 3 Satz 2:** Hat der Vorstand den Prüfungsbericht der Hauptversammlung vorgelegt? ‚Hat vorzulegen‘: ohne Vorlage `ausgeschlossen`
    (Pflicht nicht erfüllt), mit ihr ‚nicht geregelt‘; bei Einberufung vor dem 1. August 2009 keine Antwort.
    * @key p244/abs3/satz2 -/
def pruefberichtVorgelegt244 (einberufen : Datum) (vorgelegt : Bool) : Option Ausgang :=
  seit ab239 einberufen (notwendigeBedingung (Wertung.ofBool vorgelegt))

/-- **§ 244 Abs 3 Satz 1:** Ist die Angemessenheit durch einen sachverständigen Prüfer zu prüfen? Ja (`besteht`); liegen die Ausnahmen des § 234b Abs 2
    vor, ist offen, ob sie über Abs 4 auch hier gelten.
    * @key p244/abs3/satz1 -/
def pruefungNoetig244 (einberufen : Datum) (ausnahmeNach234b : Bool) : Option Ausgang :=
  seit ab239 einberufen (if ausnahmeNach234b then .offen else .besteht)

/-! ## Sätze -/

private def k26 : Fristkalender := argKalender .offen

/-- Aufgelöst geht nicht; sonst braucht es den Beschluss; vor dem 1. August 2009 keine Antwort. -/
theorem umwandlung239_beispiele :
    umwandlung239 ⟨2026, 1, 1⟩ false true = some .besteht ∧ umwandlung239 ⟨2026, 1, 1⟩ false false = some .nichtGeregelt ∧
      umwandlung239 ⟨2026, 1, 1⟩ true true = some .ausgeschlossen ∧ umwandlung239 ⟨2009, 7, 31⟩ false true = none ∧
      beschluss239 ⟨2026, 1, 1⟩ .gesetzlich 2 1 75 100 .ja = some (some .ja) ∧ beschluss239 ⟨2026, 1, 1⟩ .gesetzlich 2 1 74 100 .ja = some (some .nein) := by
  decide

/-- Zustimmung nur der gehinderten Aktionäre, aber jedes von ihnen. -/
theorem nennbetrag239_beispiele :
    nennbetragZustimmung239 ⟨2026, 1, 1⟩ true [⟨true, true⟩, ⟨false, false⟩] = some .nichtGeregelt ∧
      nennbetragZustimmung239 ⟨2026, 1, 1⟩ true [⟨true, true⟩, ⟨true, false⟩] = some .ausgeschlossen ∧
      nennbetragZustimmung239 ⟨2026, 1, 1⟩ false [⟨true, false⟩] = some .nichtGeregelt ∧
      fehlendeFestsetzungen239 ⟨2026, 1, 1⟩ false false = some [.firma, .satzungsaenderungen] ∧
      fehlendeFestsetzungen239 ⟨2026, 1, 1⟩ true false = some [.satzungsaenderungen] ∧
      fehlendeAnmeldung240 ⟨2026, 1, 1⟩ true false = some [.gesellschafter] ∧ fehlendeAnmeldung240 ⟨2026, 1, 1⟩ false true = some [.geschaeftsfuehrer] ∧
      unbekannterAktionaer240 ⟨2026, 1, 1⟩ true true false = some .ausgeschlossen ∧ unbekannterAktionaer240 ⟨2026, 1, 1⟩ true false true = some .ausgeschlossen ∧
      unbekannterAktionaer240 ⟨2026, 1, 1⟩ true true true = some .nichtGeregelt ∧ unbekannterAktionaer240 ⟨2026, 1, 1⟩ false false false = some .nichtGeregelt ∧
      bilanzBeigefuegt240 ⟨2026, 1, 1⟩ false = some .ausgeschlossen ∧ bilanzBeigefuegt240 ⟨2026, 1, 1⟩ true = some .nichtGeregelt := by decide

/-- Anmeldung am 4. Mai 2027: Die sechs Monate reichen rechnerisch bis Mittwoch, 4. November 2026. Anmeldung am 25. April 2027: rechnerisch der Sonntag,
    25. Oktober 2026; der Samstag, 24. Oktober, ist der vorangehende Werktag (dazwischen `offen`). Nach dem gefassten Beschluss gibt es keine Grenze. -/
theorem angebotsunterlage240_rueckrechnung :
    veroeffentlichungPasst240 k26 .geplanteUmwandlung ⟨2026, 11, 4⟩ ⟨2027, 5, 4⟩ = .ja ∧
      veroeffentlichungPasst240 k26 .geplanteUmwandlung ⟨2026, 11, 3⟩ ⟨2027, 5, 4⟩ = .nein ∧
      veroeffentlichungPasst240 k26 .geplanteUmwandlung ⟨2026, 10, 25⟩ ⟨2027, 4, 25⟩ = .ja ∧
      veroeffentlichungPasst240 k26 .geplanteUmwandlung ⟨2026, 10, 24⟩ ⟨2027, 4, 25⟩ = .offen ∧
      veroeffentlichungPasst240 k26 .geplanteUmwandlung ⟨2026, 10, 23⟩ ⟨2027, 4, 25⟩ = .nein ∧
      veroeffentlichungPasst240 k26 .gefassterBeschluss ⟨2020, 1, 2⟩ ⟨2027, 4, 25⟩ = .ja ∧
      veroeffentlichungPasst240 k26 .gefassterBeschluss ⟨2027, 4, 25⟩ ⟨2027, 4, 25⟩ = .offen ∧
      veroeffentlichungPasst240 k26 .gefassterBeschluss ⟨2027, 4, 26⟩ ⟨2027, 4, 25⟩ = .nein ∧
      veroeffentlichungPasst240 k26 .keiner ⟨2027, 4, 1⟩ ⟨2027, 4, 25⟩ = .nein := by decide +kernel

/-- Die Sperre nur bei Börsenotierung; ohne Unterlage keine Anmeldung; vor dem 3. Jänner 2018 keine Antwort. -/
theorem angebotsunterlage240_beispiele :
    angebotsunterlage240 k26 false none ⟨2027, 4, 25⟩ = some .nichtGeregelt ∧ angebotsunterlage240 k26 true none ⟨2027, 4, 25⟩ = some .ausgeschlossen ∧
      angebotsunterlage240 k26 true (some (.gefassterBeschluss, ⟨2027, 4, 1⟩)) ⟨2027, 4, 25⟩ = some .nichtGeregelt ∧
      angebotsunterlage240 k26 true none ⟨2018, 1, 2⟩ = none := by decide +kernel

/-- Ab der Eintragung ist es dieselbe Gesellschaft als GmbH; vorher ‚nicht geregelt‘. Der Aufsichtsrat bleibt nur mit Aufsichtsrat im Vertrag. -/
theorem wirkung241_beispiele :
    wirkung241 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ = some .besteht ∧ wirkung241 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 3⟩ = some .nichtGeregelt ∧
      wirkung241 none ⟨2026, 5, 4⟩ = some .nichtGeregelt ∧
      aufsichtsratBleibt241 ⟨2026, 1, 1⟩ true false = some .besteht ∧ aufsichtsratBleibt241 ⟨2026, 1, 1⟩ true true = some .nichtGeregelt ∧
      aufsichtsratBleibt241 ⟨2026, 1, 1⟩ false false = some .nichtGeregelt ∧
      umtausch242 ⟨2026, 1, 1⟩ false = some ⟨.p67, .ausgeschlossen⟩ ∧ umtausch242 ⟨2026, 1, 1⟩ true = some ⟨.p179, .ausgeschlossen⟩ := by decide

/-- Sechs Monate ab Eintragung am 4. Mai 2026 (rechnerisch 4. November): Meldung an diesem Tag sichert, einen Tag später nicht; der Deckel ist die nicht
    schon verlangbare Forderung; die Begründung nach der Eintragung zählt nicht. Vor dem 1. Dezember 2022 läuft die Frist ab der Veröffentlichung. -/
theorem sicherheit243_grenzen :
    sicherheit243 k26 (kt 2026 4 1) (kt 2026 5 4) none (kt 2026 11 4) 1000 0 = some (.sicherheit 1000) ∧
      sicherheit243 k26 (kt 2026 4 1) (kt 2026 5 4) none (kt 2026 11 5) 1000 0 = some .keine ∧
      sicherheit243 k26 (kt 2026 4 1) (kt 2026 5 4) none (kt 2026 9 1) 1000 400 = some (.sicherheit 600) ∧
      sicherheit243 k26 (kt 2026 4 1) (kt 2026 5 4) none (kt 2026 9 1) 1000 1000 = some .keine ∧
      sicherheit243 k26 (kt 2026 5 5) (kt 2026 5 4) none (kt 2026 9 1) 1000 0 = some .keine ∧
      sicherheit243 k26 (kt 2026 5 4) (kt 2026 5 4) none (kt 2026 9 1) 1000 0 = some .offen ∧
      sicherheit243 k26 (kt 2026 4 1) (kt 2026 5 4) none (kt 2026 4 30) 1000 0 = some .offen ∧
      sicherheit243 k26 (kt 2022 1 1) (kt 2022 5 4) (some (kt 2022 6 1)) (kt 2022 12 1) 1000 0 = some (.sicherheit 1000) ∧
      sicherheit243 k26 (kt 2022 5 10) (kt 2022 5 4) (some (kt 2022 6 1)) (kt 2022 7 1) 1000 0 = some (.sicherheit 1000) ∧
      sicherheit243 k26 (kt 2022 1 1) (kt 2022 11 30) (some (kt 2022 12 5)) (kt 2023 1 9) 1000 0 = some (.sicherheit 1000) ∧
      sicherheit243 k26 (kt 2022 1 1) (kt 2022 11 30) none (kt 2023 1 9) 1000 0 = none ∧
      sicherheit243 k26 (kt 2009 1 1) (kt 2009 7 31) none (kt 2009 9 1) 1000 0 = none := by decide +kernel

/-- Anders als bei der Verschmelzung (§ 226 über § 96 Abs 2 GmbHG) braucht es keine glaubhafte Gefährdung: dieselbe Forderung, fristgerecht gemeldet. -/
theorem sicherheit243_ohne_gefaehrdung :
    GmbHG.Verschmelzung96.sicherheit96 k26 (kt 2026 5 4) none (kt 2026 9 1) false .nein .nein = some .ausgeschlossen ∧
      sicherheit243 k26 (kt 2026 4 1) (kt 2026 5 4) none (kt 2026 9 1) 1000 0 = some (.sicherheit 1000) := by decide +kernel

/-- Die Barabfindung bei der Umwandlung ist die des § 234b mit anderer Rechtsform. -/
theorem anspruch244_wie_234b (b : Datum) (w d : Bool) :
    anspruch244 b w d .keiner = anspruch234b b true w d .keiner ∧ anspruch244 ⟨2026, 1, 1⟩ true true .keiner = some .besteht ∧
      anspruch244 ⟨2026, 1, 1⟩ false true .keiner = some .ausgeschlossen ∧ anspruch244 ⟨2026, 1, 1⟩ true false .keiner = some .ausgeschlossen ∧
      anspruch244 ⟨2026, 1, 1⟩ true true .ausgeschlossen = some .offen ∧ anspruch244 ⟨2026, 1, 1⟩ true true .eingeschraenkt = some .offen ∧
      anspruch244 ⟨2026, 1, 1⟩ false true .ausgeschlossen = some .ausgeschlossen ∧ anspruch244 ⟨2007, 12, 15⟩ true true .keiner = none := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩
  unfold anspruch244
  cases anspruch234b b true w d .keiner <;> simp

/-- Bericht schriftlich, begründet und vorgelegt; die Prüfung ist nötig, die Ausnahmen des § 234b Abs 2 lassen sie offen. -/
theorem bericht244_beispiele :
    bericht244 ⟨2026, 1, 1⟩ true true true = some .nichtGeregelt ∧ bericht244 ⟨2026, 1, 1⟩ true false true = some .ausgeschlossen ∧
      bericht244 ⟨2026, 1, 1⟩ false true true = some .ausgeschlossen ∧ bericht244 ⟨2009, 7, 31⟩ true true true = none ∧
      pruefungNoetig244 ⟨2026, 1, 1⟩ false = some .besteht ∧ pruefungNoetig244 ⟨2026, 1, 1⟩ true = some .offen := by decide

/-- Vorlage des Prüfungsberichts; die Angebotsunterlage gilt auch bei der Verschmelzung mit der GmbH; Kapital, Aktien und Rechte Dritter gehen ab der
    Eintragung in den neuen Formen auf. -/
theorem sinngemaess239_beispiele :
    pruefberichtVorgelegt244 ⟨2026, 1, 1⟩ false = some .ausgeschlossen ∧ pruefberichtVorgelegt244 ⟨2026, 1, 1⟩ true = some .nichtGeregelt ∧
      pruefberichtVorgelegt244 ⟨2009, 7, 31⟩ true = none ∧
      pruefberichtVorgelegt244 ⟨2009, 8, 1⟩ true = some .nichtGeregelt ∧
      angebotsunterlage234a k26 ⟨2026, 6, 1⟩ true none ⟨2027, 4, 25⟩ = some .ausgeschlossen ∧
      angebotsunterlage234a k26 ⟨2026, 6, 1⟩ false none ⟨2027, 4, 25⟩ = some .nichtGeregelt ∧
      angebotsunterlage234a k26 ⟨2007, 12, 15⟩ true none ⟨2027, 4, 25⟩ = none ∧
      angebotsunterlage234a k26 ⟨2026, 6, 1⟩ true (some (.gefassterBeschluss, ⟨2027, 4, 1⟩)) ⟨2027, 4, 25⟩ = some .nichtGeregelt ∧
      nachfolger241 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ .grundkapital = some (some .stammkapital) ∧
      nachfolger241 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ .aktie = some (some .geschaeftsanteil) ∧
      nachfolger241 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ .rechtDritterAnAktie = some (some .rechtDritterAmGeschaeftsanteil) ∧
      nachfolger241 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ .stammkapital = some none ∧
      nachfolger241 (some ⟨2026, 5, 4⟩) ⟨2026, 5, 3⟩ .aktie = some none ∧ nachfolger241 none ⟨2009, 7, 31⟩ .aktie = none := by decide +kernel

/-- Die Fassungen ab 1. August 2009: je der erste Tag und der Vortag. -/
theorem stichtage239_grenzen :
    umwandlung239 ⟨2009, 8, 1⟩ false true = some .besteht ∧ umwandlung239 ⟨2009, 7, 31⟩ false true = none ∧
      (fehlendeFestsetzungen239 ⟨2009, 8, 1⟩ true true).isSome = true ∧ (nennbetragZustimmung239 ⟨2009, 8, 1⟩ false []).isSome = true ∧
      (fehlendeAnmeldung240 ⟨2009, 8, 1⟩ true true).isSome = true ∧ (unbekannterAktionaer240 ⟨2009, 8, 1⟩ false false false).isSome = true ∧
      (bilanzBeigefuegt240 ⟨2009, 8, 1⟩ true).isSome = true ∧ (bilanzRechtzeitig240 k26 (kt 2009 1 1) (kt 2009 8 1)).isSome = true ∧
      wirkung241 none ⟨2009, 8, 1⟩ = some .nichtGeregelt ∧ (aufsichtsratBleibt241 ⟨2009, 8, 1⟩ true false).isSome = true ∧
      (umtausch242 ⟨2009, 8, 1⟩ false).isSome = true ∧ (bericht244 ⟨2009, 8, 1⟩ true true true).isSome = true ∧
      (pruefungNoetig244 ⟨2009, 8, 1⟩ false).isSome = true := by decide +kernel

/-- § 240 Abs 3 ab 3. Jänner 2018; eine am Tag der Anmeldung selbst veröffentlichte Unterlage nach dem Beschluss bleibt `offen`. -/
theorem stichtag240_grenzen :
    angebotsunterlage240 k26 false none ⟨2018, 1, 3⟩ = some .nichtGeregelt ∧
      veroeffentlichungPasst240 k26 .geplanteUmwandlung ⟨2027, 4, 25⟩ ⟨2027, 4, 25⟩ = .offen := by decide +kernel

/-- § 243: die Grenztage der beiden Fassungen (Eintragung 1. August 2009 und 1. Dezember 2022, Veröffentlichung am 1. Dezember 2022, Meldung am Stichtag). -/
theorem sicherheit243_stichtage :
    sicherheit243 k26 (kt 2009 1 1) (kt 2009 8 1) (some (kt 2009 8 5)) (kt 2009 9 1) 1000 0 = some (.sicherheit 1000) ∧
      sicherheit243 k26 (kt 2022 1 1) (kt 2022 12 1) none (kt 2023 1 9) 1000 0 = some (.sicherheit 1000) ∧
      sicherheit243 k26 (kt 2022 1 1) (kt 2022 5 4) (some (kt 2022 12 1)) (kt 2022 12 9) 1000 0 = some (.sicherheit 1000) ∧
      sicherheit243 k26 (kt 2026 4 1) (kt 2026 5 4) none (kt 2026 5 4) 1000 0 = some (.sicherheit 1000) := by decide +kernel

end AustrianLawLean.AktG.UmwandlungGmbH239
