import AustrianLawLean.AktG.GenehmigtesKapital169
import AustrianLawLean.AktG.Einzahlung57
import AustrianLawLean.GmbHG.Kapitalherabsetzung54

/-!
# Ordentliche Kapitalherabsetzung (§§ 175, 176, 177, 178, 179, 180, 181 AktG)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 175 (`NOR40109296`), § 176 (`NOR40109297`), § 177 (`NOR40109298`), § 178 (`NOR40248481`), § 179 (`NOR40109300`), § 180 (`NOR40109301`), § 181 (`NOR40109302`).

Zitate:
* **§ 175 AktG:**
  * § 175 Abs 1 Satz 1: „Eine Herabsetzung des Grundkapitals kann nur mit einer Mehrheit beschlossen werden, die mindestens drei Viertel des bei der Beschlußfassung vertretenen Grundkapitals umfaßt.“
  * § 175 Abs 1 Satz 2: „Die Satzung kann diese Mehrheit durch eine größere Kapitalmehrheit ersetzen und noch andere Erfordernisse aufstellen.“
  * § 175 Abs 2: „Sind mehrer Gattungen von stimmberechtigten Aktien vorhanden, so bedarf der Beschluß der Hauptversammlung zu seiner Wirksamkeit eines in gesonderter Abstimmung gefaßten Beschlusses der Aktionäre jeder Gattung; für diesen gilt Abs. 1.“
  * § 175 Abs 3: „In dem Beschluß ist festzusetzen, zu welchem Zweck die Herabsetzung stattfindet, namentlich ob Teile des Grundkapitals zurückgezahlt werden sollen.“
  * § 175 Abs 4 Satz 1: „Die Herabsetzung des Grundkapitals erfordert bei Gesellschaften mit Nennbetragsaktien die Herabsetzung des Nennbetrags der Aktien.“
  * § 175 Abs 4 Satz 2: „Soweit der auf die einzelne Aktie entfallende anteilige Betrag des herabgesetzten Grundkapitals den Mindestbetrag nach § 8 Abs. 2 oder Abs. 3 unterschreiten würde, erfolgt die Herabsetzung durch Zusammenlegung der Aktien.“
  * § 175 Abs 4 Satz 3: „Der Beschluß muß die Art der Herabsetzung angeben.“
* **§ 176 AktG:**
  * § 176: „Der Vorstand und der Vorsitzende des Aufsichtsrats oder dessen Stellvertreter haben den Beschluß über die Herabsetzung des Grundkapitals zur Eintragung in das Firmenbuch anzumelden.“
* **§ 177 AktG:**
  * § 177: „Mit der Eintragung des Beschlusses über die Herabsetzung des Grundkapitals ist das Grundkapital herabgesetzt.“
* **§ 178 AktG:**
  * § 178 Abs 1 Satz 1: „Den Gläubigern, deren Forderungen vor der Eintragung der Kapitalherabsetzung begründet worden sind, ist, wenn sie sich binnen sechs Monaten nach der Eintragung zu diesem Zweck melden, Sicherheit zu leisten, soweit sie nicht Befriedigung verlangen können.“
  * § 178 Abs 1 Satz 2: „Die Gläubiger sind in der Veröffentlichung der Eintragung auf dieses Recht hinzuweisen.“
  * § 178 Abs 1 Satz 3: „Das Recht, Sicherheitsleistung zu verlangen, steht solchen Gläubigern nicht zu, die im Insolvenzverfahren ein Recht auf vorzugsweise Befriedigung aus einer nach gesetzlicher Vorschrift zu ihren Schutz errichteten und staatlich überwachten Deckungsmasse haben.“
  * § 178 Abs 2 Satz 1: „Zahlungen an die Aktionäre dürfen auf Grund der Herabsetzung des Grundkapitals erst geleistet werden, nachdem seit der Eintragung sechs Monate verstrichen sind und nachdem den Gläubigern, die sich rechtzeitig gemeldet haben, Befriedigung oder Sicherheit gewährt worden ist.“
  * § 178 Abs 2 Satz 2: „Auch eine Befreiung der Aktionäre von der Verpflichtung zur Leistung von Einlagen wird nicht vor dem bezeichneten Zeitpunkt und nicht vor Befriedigung oder Sicherstellung der Gläubiger wirksam, die sich rechtzeitig gemeldet haben.“
  * § 178 Abs 3: „Das Recht der Gläubiger, Sicherheitsleistung zu verlangen, ist unabhängig davon, ob Zahlungen an die Aktionäre auf Grund der Herabsetzung des Grundkapitals geleistet werden.“
* **§ 179 AktG:**
  * § 179 Abs 1 Satz 1: „Sollen zur Ausführung der Herabsetzung des Grundkapitals Aktien durch Umtausch, Abstempelung oder durch ein ähnliches Verfahren zusammengelegt werden, so kann die Gesellschaft die Aktien für kraftlos erklären, die trotz Aufforderung nicht bei ihr eingereicht worden sind.“
  * § 179 Abs 1 Satz 2: „Gleiches gilt für eingereichte Aktien, welche die zum Ersatz durch neue Aktien nötige Zahl nicht erreichen und der Gesellschaft nicht zur Verwertung für Rechnung der Beteiligten zur Verfügung gestellt sind.“
  * § 179 Abs 2 Satz 1: „Die Aufforderung zur Einreichung der Aktien hat die Kraftloserklärung anzudrohen.“
  * § 179 Abs 2 Satz 2: „Die Kraftloserklärung kann nur erfolgen, wenn die Aufforderung nach § 58 Abs. 2 veröffentlicht worden ist.“
  * § 179 Abs 2 Satz 3: „Sie geschieht durch Veröffentlichung gemäß § 18.“
  * § 179 Abs 3 Satz 1: „Die an Stelle der für kraftlos erklärten Aktien auszugebenden neuen Aktien hat die Gesellschaft unverzüglich für Rechnung der Beteiligten zum Börsenpreis durch Vermittlung eines Börsesensals und beim Fehlen eines Börsenpreises durch öffentliche Versteigerung zu verkaufen.“
  * § 179 Abs 3 Satz 2: „Ist von der Versteigerung am Sitz der Gesellschaft kein angemessener Erfolg zu erwarten, so sind die Aktien zwecks Erzielung eines höheren Erlöses an einen anderen Ort zur Versteigerung zu übersenden.“
  * § 179 Abs 3 Satz 3: „Zeit, Ort und Gegenstand der Versteigerung sind zu veröffentlichen.“
  * § 179 Abs 3 Satz 4: „Die Beteiligten sind besonders zu benachrichtigen; die Benachrichtigung kann unterbleiben, wenn sie untunlich ist.“
  * § 179 Abs 3 Satz 5: „Veröffentlichung und Benachrichtigung müssen mindestens vierzehn Tage vor der Versteigerung ergehen.“
  * § 179 Abs 3 Satz 6: „Der Erlös ist den Beteiligten auszuzahlen oder, wenn ein Recht zur Hinterlegung besteht, zu hinterlegen.“
* **§ 180 AktG:**
  * § 180 Abs 1: „Der Vorstand und der Vorsitzende des Aufsichtsrats oder dessen Stellvertreter haben die Durchführung der Herabsetzung des Grundkapitals zur Eintragung in das Firmenbuch anzumelden.“
  * § 180 Abs 2: „Anmeldung und Eintragung der Durchführung der Herabsetzung des Grundkapitals können mit Anmeldung und Eintragung des Beschlusses über die Herabsetzung verbunden werden.“
* **§ 181 AktG:**
  * § 181 Abs 1: „Das Grundkapital kann unter den nach § 7 zulässigen Mindestnennbetrag herabgesetzt werden, wenn dieser durch eine zugleich mit der Kapitalherabsetzung beschlossene Kapitalerhöhung, bei der Sacheinlagen nicht bedungen sind, wieder erreicht wird.“
  * § 181 Abs 2 Satz 1: „Die Beschlüsse sind nichtig, wenn sie und die Durchführung der Erhöhung nicht binnen sechs Monaten nach der Beschlußfassung in das Firmenbuch eingetragen worden sind; der Lauf der Frist ist gehemmt, solange eine Anfechtungs- oder Nichtigkeitsklage anhängig ist oder eine zur Kapitalherabsetzung oder Kapitalerhöhung beantragte behördliche Genehmigung noch nicht erteilt ist.“
  * § 181 Abs 2 Satz 2: „Die Beschlüsse und die Durchführung der Erhöhung des Grundkapitals sind gemeinsam in das Firmenbuch einzutragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, Rechtssätze: ‚AktG §178‘ (4 Treffer), ‚§175‘ bis ‚§177‘ und ‚§179‘ bis ‚§181‘ (0); Suchworte ‚Kapitalherabsetzung Gläubigerschutz‘ (Rechtssätze 3, Entscheidungstexte 17; nicht alle gelesen). VwGH und VfGH: nicht abgefragt.

* § 178, OGH **RS0112750** (`ECLI:AT:OGH0002:1999:RS0112750`, 6Ob4/99b; zu einer Verschmelzung, zur damaligen Fassung des § 178): »Die Gläubiger müssen bei einer ordentlichen Kapitalherabsetzung ihr Sicherstellungsinteresse, also die Gefährdung der Erfüllung ihrer Forderungen nicht bescheinigen.« Eingerechnet: `sicherheit178` verlangt keine Bescheinigung.

Die übrigen drei Treffer betreffen Verschmelzungen und sind nicht zitiert.

## Spannungen

**Wortlautfragen (§§ 175, 178 und 181):**

* **Kein Vielfaches eines Euros:** Sinkt der Nennbetrag einer Aktie auf keinen vollen Euro, aber nicht unter einen Euro, sagt § 175 Abs 4 nicht, wie vorzugehen ist (`art175` gibt `offen`).
* **Meldung vor der Eintragung:** § 178 Abs 1 verlangt die Meldung binnen sechs Monaten nach der Eintragung; ob eine frühere Meldung genügt, sagt der Text nicht.
* **Alte Fassung:** § 262 Abs 44 ordnet für § 178 Abs 1 und 2 nur das Inkrafttreten mit 1. Dezember 2022 an. Die alte Fassung (Fristen ab der Bekanntmachung der Eintragung) ist nicht modelliert; für Eintragungen davor geben `sicherheit178` und `zahlungWirksam178` `none` aus.
* **Freies Ende der Eintragungsfrist (§ 181):** Ob es verschoben wird, sagt der Text nicht.

## Befunde

Bei der ordentlichen Kapitalherabsetzung verringert die Aktiengesellschaft ihr Grundkapital, etwa um Geld an die Aktionäre zurückzuzahlen. Weil damit das Haftungskapital sinkt, werden die Gläubiger geschützt.

* **Wirkung mit der Eintragung des Beschlusses (`herabgesetzt_mit_eintragung177`):** Anders als bei der Kapitalerhöhung wirkt schon die Eintragung des Beschlusses selbst, nicht erst die der Durchführung.
* **Sicherheit für Gläubiger (`sicherheit_nur_soweit_nicht_faellig178`):** Wer seine Forderung vor der Eintragung begründet hat und sich binnen sechs Monaten meldet, bekommt Sicherheit, aber nur soweit er nicht schon Zahlung verlangen kann (kann er alles verlangen, gar keine). Er muss nicht zeigen, dass seine Forderung gefährdet ist.
* **Zahlungen erst danach (`zahlung_erst_nach_sechs_monaten178`):** Zahlungen an die Aktionäre und die Befreiung von Einlagepflichten sind erst nach sechs Monaten und nach Befriedigung oder Sicherstellung der gemeldeten Gläubiger zulässig.
* **Zusammenlegung (`zusammenlegung_unter_einem_euro175`):** Würde der Anteil einer Aktie unter einen Euro sinken, werden Aktien zusammengelegt.
* **Unter das Mindestkapital (`unter_mindestkapital_nur_mit_erhoehung181`):** Unter 70 000 Euro darf nur herabgesetzt werden, wenn zugleich eine Erhöhung ohne Sacheinlagen diesen Betrag wieder erreicht; dafür bleiben sechs Monate.
* **Anders als bei der GmbH:** Die GmbH muss vor der Eintragung die Gläubiger aufrufen, die Aktiengesellschaft lässt sie nachher melden.

**Annahmen:** (1) Beträge in Cent. (2) Alle Aktien haben denselben Nennbetrag oder anteiligen Betrag. (3) Die Meldung nach § 178 ist eine Erklärung im Zivilrecht; ihr freies Ende rückt nach `Regel.zivilrecht` (Art 5 EuFrÜb), der Rahmen ist Eingabe. Anders liegt es bei der Eintragungsfrist des § 181: Dort handelt das Gericht, und ein freies Ende bleibt offen. Die Sechsmonatssperre für Zahlungen läuft mit dem Ablauf der sechs Monate selbst ab. (4) Die Fassungen gelten ab 1. August 2009 (§ 178: ab 1. Dezember 2022). (5) Die Gläubiger werden in der Veröffentlichung hingewiesen; das ist Sache des Gerichts.

**Stimmenmehrheit:** Die neben der Kapitalmehrheit nötige einfache Stimmenmehrheit (§ 121 Abs 2 AktG) ist die Eingabe `stimmenmehrheit`; sie umfasst auch die gesonderten Abstimmungen der Gattungen. Eine Klausel zur Kapitalmehrheit mit Nenner oder Zähler null gibt keine Antwort (ein Zähler null zählt hier als kleinere Klausel), eine über eins `offen`.

## Nicht modelliert

* @nicht-modelliert p176/t1: Vorstand und Vorsitzender des Aufsichtsrats haben anzumelden; an die Verletzung knüpft § 176 keine Folge.
* @nicht-modelliert p180/abs1: Anmeldung der Durchführung durch dieselben Personen; ebenso ohne Folge.
* @nicht-modelliert p178/abs1/satz2: Hinweispflicht in der Veröffentlichung der Eintragung; sie trifft das Gericht und ändert die Ansprüche nicht.
* @nicht-modelliert p180/abs2: Erlaubnis, die Anmeldung und Eintragung der Durchführung mit der des Beschlusses zu verbinden; ohne Voraussetzung.

§ 179 Abs 3 Satz 2 bis 6 (Versteigerung) sind in `AktG/Einzahlung57.versteigerung59` gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 175–181 AktG, OGH RS0112750 | `herabgesetzt_mit_eintragung177`, `sicherheit_nur_soweit_nicht_faellig178`, `zahlung_erst_nach_sechs_monaten178`, `zusammenlegung_unter_einem_euro175`, `unter_mindestkapital_nur_mit_erhoehung181`

namespace AustrianLawLean.AktG.Kapitalherabsetzung175

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel kalender2026)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AktG.GenehmigtesKapital169 (kapitalMehrheit alleGattungen klausel169 Sonderabstimmung)
open AustrianLawLean.AktG.Grundzuege (mindestGrundkapital Aktienart)
open AustrianLawLean.AktG.Einzahlung57 (Nachfrist58 veroeffentlichungenGenuegen58 Verwertung59)
open AustrianLawLean.GmbHG.Kapitalherabsetzung54 (nachEintragung57 nichtig54 gemeinsamEingetragen54)

/-- Erster Tag der gelesenen Fassungen der §§ 175 bis 181 (außer § 178). -/
def ab175 : Datum := ⟨2009, 8, 1⟩

/-- Erster Tag der gelesenen Fassung des § 178. -/
def ab178 : Datum := ⟨2022, 12, 1⟩

private def gelesen {α : Type} (tag : Datum) (x : α) : Option α := if Datum.lt tag ab175 then none else some x

private def gelesen178 {α : Type} (eintragung : Datum) (x : α) : Option α := if Datum.lt eintragung ab178 then none else some x

/-! ## Beschluss (§ 175) -/

/-- **§ 175 Abs 1 und 2:** Ist die Herabsetzung beschlossen? Drei Viertel des vertretenen Grundkapitals, die Satzung nur strenger,
    bei mehreren Gattungen stimmberechtigter Aktien jede gesondert, dazu die weiteren Erfordernisse der Satzung. Daneben die einfache Mehrheit der abgegebenen Stimmen (§ 121 Abs 2): `stimmenmehrheit` ist sie
    für den Beschluss und jede gesonderte Abstimmung zusammen.
    @key 10002070/p175/abs1/satz1
    @key 10002070/p175/abs1/satz2
    @key 10002070/p175/abs2 -/
def beschlussHerabsetzung175 (tag : Datum) (satzung : Option (Nat × Nat)) (jaKapital vertreten : Nat) (gattungen : List Sonderabstimmung)
    (stimmenmehrheit weitereErfordernisse : Wertung) : Option Wertung :=
  (kapitalMehrheit .nurGroessere (klausel169 satzung) jaKapital vertreten).bind fun k =>
    (alleGattungen .nurGroessere (klausel169 satzung) gattungen).bind fun g =>
      gelesen tag (Wertung.und (Wertung.und (Wertung.und k g) stimmenmehrheit) weitereErfordernisse)

/-- Was im Beschluss fehlen kann. -/
inductive Mangel175 where
  | zweckNichtFestgesetzt
  | artNichtAngegeben
  deriving DecidableEq

/-- **§ 175 Abs 3 und Abs 4 Satz 3:** Der Beschluss muss den Zweck (namentlich eine Rückzahlung) und die Art der Herabsetzung angeben.
    @key 10002070/p175/abs3
    @key 10002070/p175/abs4/satz3 -/
def beschlussMaengel175 (tag : Datum) (zweckFestgesetzt artAngegeben : Bool) : Option (List Mangel175) :=
  gelesen tag
    ((if zweckFestgesetzt then [] else [.zweckNichtFestgesetzt]) ++ (if artAngegeben then [] else [.artNichtAngegeben]))

/-- Wie die Herabsetzung an den Aktien durchgeführt wird. -/
inductive Art175 where
  | nennbetragHerabsetzen
  /-- Stückaktien: Die Zahl bleibt, der anteilige Betrag sinkt. -/
  | anteiligerBetragSinkt
  | zusammenlegung
  /-- Der Text sagt es nicht. -/
  | offen
  deriving DecidableEq

/-- **§ 175 Abs 4 Satz 1 und 2:** `aktienZahl` Aktien, `grundkapitalNeu` nach der Herabsetzung (Cent). Unterschreitet der auf eine
    Aktie entfallende Betrag einen Euro (§ 8 Abs 2 und 3), wird zusammengelegt. Keine Aktien: `none`.
    @key 10002070/p175/abs4/satz1
    @key 10002070/p175/abs4/satz2 -/
def art175 (tag : Datum) (art : Aktienart) (aktienZahl grundkapitalNeu : Nat) : Option Art175 :=
  if aktienZahl = 0 then none else
  gelesen tag
    (if grundkapitalNeu < 100 * aktienZahl then .zusammenlegung
     else match art with
      | .stueck => .anteiligerBetragSinkt
      | .nennbetrag => if grundkapitalNeu % (100 * aktienZahl) = 0 then .nennbetragHerabsetzen else .offen)

/-! ## Wirkung (§ 177) -/

/-- **§ 177:** Ist das Grundkapital am Tag `tag` herabgesetzt? Mit der Eintragung des Beschlusses (`none`: nicht eingetragen).
    @key 10002070/p177/t1 -/
def herabgesetzt177 (eintragungBeschluss : Option Datum) (tag : Datum) : Option Wertung :=
  gelesen tag
    (match eintragungBeschluss with
      | none => .nein
      | some e => Wertung.ofBool (Datum.le e tag))

/-! ## Gläubigerschutz (§ 178) -/

/-- Der Anspruch eines Gläubigers auf Sicherheit. -/
structure Sicherheit178 where
  /-- Besteht der Anspruch? -/
  anspruch : Wertung
  /-- Höchstens so viel ist sicherzustellen (Cent). -/
  betrag : Nat
  deriving DecidableEq

/-- **§ 178 Abs 1 Satz 1 und 3, Abs 3:** Forderung vor der Eintragung begründet, Meldung binnen sechs Monaten, Sicherheit nur soweit
    nicht Befriedigung verlangt werden kann (kann der Gläubiger alles verlangen, besteht kein Anspruch); nicht bei vorzugsweiser
    Befriedigung aus einer staatlich überwachten Deckungsmasse. Auf Zahlungen an die Aktionäre kommt es nicht an. `rahmen` verschiebt
    ein freies Ende der Meldefrist; für die Meldung als Erklärung im Zivilrecht ist das `Regel.zivilrecht`.
    @key 10002070/p178/abs1/satz1
    @key 10002070/p178/abs1/satz3
    @key 10002070/p178/abs3 -/
def sicherheit178 (k : Fristkalender) (rahmen : Regel) (begruendet eintragung meldung : Datum) (forderung befriedigungVerlangbar : Nat)
    (deckungsmasse : Bool) : Option Sicherheit178 :=
  gelesen178 eintragung
    (let vorher := (nachEintragung57 (some eintragung) begruendet).nicht
     let rechtzeitig := if Datum.lt meldung eintragung then Wertung.offen
       else (rahmen.ende k (Datum.plusMonate eintragung 6).toTag).rechtzeitig meldung.toTag
     let a := Wertung.und vorher (Wertung.und rechtzeitig
       (Wertung.ofBool (!deckungsmasse && decide (befriedigungVerlangbar < forderung))))
     { anspruch := a, betrag := if a = .nein then 0 else forderung - befriedigungVerlangbar })

/-- **§ 178 Abs 2:** Darf am Tag `tag` an die Aktionäre gezahlt oder eine Befreiung von der Einlagepflicht wirksam werden? Erst wenn
    seit der Eintragung sechs Monate verstrichen und alle rechtzeitig gemeldeten Gläubiger befriedigt oder sichergestellt sind.
    @key 10002070/p178/abs2/satz1
    @key 10002070/p178/abs2/satz2 -/
def zahlungWirksam178 (eintragung tag : Datum) (gemeldeteBefriedigtOderGesichert : Bool) : Option Wertung :=
  gelesen178 eintragung
    (Wertung.ofBool (Datum.lt (Datum.plusMonate eintragung 6) tag && gemeldeteBefriedigtOderGesichert))

/-! ## Kraftloserklärung (§ 179) -/

/-- **§ 179 Abs 1:** Darf die Gesellschaft Aktien für kraftlos erklären? Nur bei Zusammenlegung: nicht eingereichte Aktien trotz
    Aufforderung, oder eingereichte, die zum Ersatz nicht reichen und nicht zur Verwertung überlassen sind.
    @key 10002070/p179/abs1/satz1
    @key 10002070/p179/abs1/satz2 -/
def kraftlosMoeglich179 (tag : Datum) (zusammenlegung trotzAufforderungNichtEingereicht eingereichtAberZuWenige zurVerwertungGestellt : Bool) :
    Option Ausgang :=
  gelesen tag
    (if zusammenlegung && (trotzAufforderungNichtEingereicht || (eingereichtAberZuWenige && !zurVerwertungGestellt)) then .besteht
     else .nichtGeregelt)

/-- **§ 179 Abs 2:** Ist die Kraftloserklärung wirksam? Die Aufforderung muss sie angedroht haben und nach § 58 Abs 2 veröffentlicht
    worden sein, und die Erklärung selbst ist nach § 18 zu veröffentlichen.
    @key 10002070/p179/abs2/satz1
    @key 10002070/p179/abs2/satz2
    @key 10002070/p179/abs2/satz3 -/
def kraftloserklaerung179 (k : Fristkalender) (aufforderung : Nachfrist58) (angedroht erklaerungVeroeffentlicht : Bool) :
    Option Wertung :=
  gelesen aufforderung.fristende
    (Wertung.und (Wertung.ofBool (angedroht && erklaerungVeroeffentlicht)) (veroeffentlichungenGenuegen58 k aufforderung))

/-- **§ 179 Abs 3 Satz 1:** Die neuen Aktien werden für Rechnung der Beteiligten verkauft, mit Börsenpreis durch einen
    Börsesensal, sonst durch öffentliche Versteigerung.
    @key 10002070/p179/abs3/satz1 -/
def verwertungNeuerAktien179 (tag : Datum) (hatBoersenpreis : Bool) : Option Verwertung59 :=
  gelesen tag (if hatBoersenpreis then .boersensensal else .oeffentlicheVersteigerung)

/-! ## Unter den Mindestnennbetrag (§ 181) -/

/-- **§ 181 Abs 1:** Ist die Herabsetzung unter das Mindestgrundkapital zulässig? Nur mit zugleich beschlossener Erhöhung ohne
    Sacheinlagen, die es wieder erreicht. Bleibt es mindestens erreicht, sagt § 181 nichts.
    @key 10002070/p181/abs1 -/
def unterMindestkapital181 (tag : Datum) (neuNachHerabsetzung erhoehung : Nat) (zugleichBeschlossen sacheinlagenBedungen : Bool) :
    Option Ausgang :=
  gelesen tag
    (if mindestGrundkapital ≤ neuNachHerabsetzung then .nichtGeregelt
     else if zugleichBeschlossen && !sacheinlagenBedungen && decide (mindestGrundkapital ≤ neuNachHerabsetzung + erhoehung) then .besteht
     else .ausgeschlossen)

/-- **§ 181 Abs 2 Satz 1:** Sind die Beschlüsse nichtig, weil sie und die Durchführung der Erhöhung nicht binnen sechs Monaten
    eingetragen sind? Die Rechnung ist die des § 54 Abs 4 GmbHG (`nichtig54`, offen bei freiem Ende); der Lauf ist gehemmt, solange
    eine Klage anhängig ist oder eine Genehmigung aussteht (Zahl der gehemmten Tage). Noch nicht eingetragen: den Stichtag
    einsetzen; `nichtGeregelt` heißt dann, dass die Frist noch läuft.
    @key 10002070/p181/abs2/satz1 -/
def nichtig181 (k : Fristkalender) (neuNachHerabsetzung : Nat) (beschluss eintragungHerabsetzung eintragungErhoehung : Datum)
    (hemmungstage : Nat) : Option Ausgang :=
  if Datum.lt beschluss ab175 then none
  else nichtig54 k (decide (neuNachHerabsetzung < mindestGrundkapital)) beschluss eintragungHerabsetzung eintragungErhoehung hemmungstage

/-- **§ 181 Abs 2 Satz 2:** Sind die Beschlüsse über Herabsetzung und Erhöhung und die Durchführung der Erhöhung gemeinsam
    eingetragen? Tatfrage: am selben Tag (wie `GmbHG.VereinfachteHerabsetzung59.gemeinsamEingetragen60`).
    @key 10002070/p181/abs2/satz2 -/
def gemeinsamEingetragen181 (eintragungHerabsetzung eintragungErhoehung eintragungDurchfuehrung : Datum) : Option Bool :=
  gelesen eintragungHerabsetzung
    (gemeinsamEingetragen54 eintragungHerabsetzung eintragungErhoehung && gemeinsamEingetragen54 eintragungHerabsetzung eintragungDurchfuehrung)

/-! ## Befunde als Sätze -/

/-- Am Tag der Eintragung des Beschlusses ist das Grundkapital herabgesetzt, am Vortag noch nicht. -/
theorem herabgesetzt_mit_eintragung177 :
    herabgesetzt177 (some ⟨2026, 3, 5⟩) ⟨2026, 3, 5⟩ = some .ja ∧ herabgesetzt177 (some ⟨2026, 3, 5⟩) ⟨2026, 3, 4⟩ = some .nein ∧
      herabgesetzt177 none ⟨2026, 3, 5⟩ = some .nein := by decide

/-- Kann der Gläubiger schon alles verlangen, ist nichts sicherzustellen; sonst nur der Rest. Grenztag der Meldung: der letzte Tag der
    sechs Monate genügt, ein Tag später nicht. -/
theorem sicherheit_nur_soweit_nicht_faellig178 :
    sicherheit178 kalender2026 .art5 ⟨2026, 1, 9⟩ ⟨2026, 3, 5⟩ ⟨2026, 3, 9⟩ 100000 100000 false
        = some { anspruch := .nein, betrag := 0 } ∧
      sicherheit178 kalender2026 .art5 ⟨2026, 1, 9⟩ ⟨2026, 3, 5⟩ ⟨2026, 3, 9⟩ 100000 99999 false
        = some { anspruch := .ja, betrag := 1 } ∧
      sicherheit178 kalender2026 .art5 ⟨2026, 1, 9⟩ ⟨2026, 3, 5⟩ ⟨2026, 3, 9⟩ 100000 40000 false
        = some { anspruch := .ja, betrag := 60000 } ∧
      (sicherheit178 kalender2026 .art5 ⟨2026, 1, 9⟩ ⟨2026, 3, 5⟩ ⟨2026, 9, 7⟩ 100000 0 false).map (·.anspruch) = some .ja ∧
      (sicherheit178 kalender2026 .keine ⟨2026, 1, 9⟩ ⟨2026, 3, 5⟩ ⟨2026, 9, 7⟩ 100000 0 false).map (·.anspruch) = some .nein ∧
      (sicherheit178 kalender2026 .art5 ⟨2026, 1, 9⟩ ⟨2026, 3, 5⟩ ⟨2026, 9, 8⟩ 100000 0 false).map (·.anspruch) = some .nein ∧
      (sicherheit178 kalender2026 .art5 ⟨2026, 3, 6⟩ ⟨2026, 3, 5⟩ ⟨2026, 3, 9⟩ 100000 0 false).map (·.anspruch) = some .nein ∧
      (sicherheit178 kalender2026 .art5 ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ ⟨2026, 3, 9⟩ 100000 0 false).map (·.anspruch) = some .offen ∧
      sicherheit178 kalender2026 .art5 ⟨2022, 1, 9⟩ ⟨2022, 3, 5⟩ ⟨2022, 3, 9⟩ 1 0 false = none := by decide

/-- Sechs Monate genau reichen für die Zahlung nicht, der Tag danach nur, wenn die Gemeldeten befriedigt oder gesichert sind. -/
theorem zahlung_erst_nach_sechs_monaten178 :
    zahlungWirksam178 ⟨2026, 3, 5⟩ ⟨2026, 9, 5⟩ true = some .nein ∧ zahlungWirksam178 ⟨2026, 3, 5⟩ ⟨2026, 9, 6⟩ true = some .ja ∧
      zahlungWirksam178 ⟨2026, 3, 5⟩ ⟨2026, 9, 6⟩ false = some .nein := by decide

/-- Ein Grundkapital von 100 000 Euro in 100 000 Aktien darf nicht auf 70 000 Euro sinken, ohne dass Aktien zusammengelegt werden;
    bei 100 000 Euro in 10 000 Aktien zu je 10 Euro sinkt der Nennbetrag auf 7 Euro. -/
theorem zusammenlegung_unter_einem_euro175 :
    art175 ⟨2026, 1, 2⟩ .nennbetrag 100000 7000000 = some .zusammenlegung ∧
      art175 ⟨2026, 1, 2⟩ .nennbetrag 10000 7000000 = some .nennbetragHerabsetzen ∧
      art175 ⟨2026, 1, 2⟩ .stueck 70000 7000000 = some .anteiligerBetragSinkt ∧
      art175 ⟨2026, 1, 2⟩ .stueck 70001 7000000 = some .zusammenlegung ∧
      art175 ⟨2026, 1, 2⟩ .nennbetrag 30000 7000000 = some .offen := by decide

/-- Unter 70 000 Euro nur mit zugleich beschlossener Bar-Erhöhung, die wieder mindestens 70 000 Euro erreicht. -/
theorem unter_mindestkapital_nur_mit_erhoehung181 :
    unterMindestkapital181 ⟨2026, 1, 2⟩ 5000000 2000000 true false = some .besteht ∧
      unterMindestkapital181 ⟨2026, 1, 2⟩ 5000000 1999999 true false = some .ausgeschlossen ∧
      unterMindestkapital181 ⟨2026, 1, 2⟩ 5000000 2000000 true true = some .ausgeschlossen ∧
      unterMindestkapital181 ⟨2026, 1, 2⟩ 5000000 2000000 false false = some .ausgeschlossen ∧
      unterMindestkapital181 ⟨2026, 1, 2⟩ 7000000 0 false true = some .nichtGeregelt := by decide

/-- Beide Grenztage der gelesenen Fassungen (§ 178: 1. Dezember 2022). -/
theorem fassung_grenztage175 :
    (beschlussHerabsetzung175 ⟨2009, 8, 1⟩ none 3 4 [] .ja .ja).isSome ∧ (beschlussHerabsetzung175 ⟨2009, 7, 31⟩ none 3 4 [] .ja .ja).isNone ∧
    (beschlussMaengel175 ⟨2009, 8, 1⟩ true true).isSome ∧ (beschlussMaengel175 ⟨2009, 7, 31⟩ true true).isNone ∧
    (gemeinsamEingetragen181 ⟨2009, 8, 1⟩ ⟨2009, 8, 1⟩ ⟨2009, 8, 1⟩).isSome ∧
    (gemeinsamEingetragen181 ⟨2009, 7, 31⟩ ⟨2009, 7, 31⟩ ⟨2009, 7, 31⟩).isNone ∧
    (kraftlosMoeglich179 ⟨2009, 8, 1⟩ true true true true).isSome ∧ (kraftlosMoeglich179 ⟨2009, 7, 31⟩ true true true true).isNone ∧
    (verwertungNeuerAktien179 ⟨2009, 8, 1⟩ true).isSome ∧ (verwertungNeuerAktien179 ⟨2009, 7, 31⟩ true).isNone ∧
    (nichtig181 Grundlagen.Fristende.kalender2026 5000000 ⟨2009, 8, 1⟩ ⟨2009, 9, 1⟩ ⟨2009, 9, 1⟩ 0).isSome ∧
    (nichtig181 Grundlagen.Fristende.kalender2026 5000000 ⟨2009, 7, 31⟩ ⟨2009, 9, 1⟩ ⟨2009, 9, 1⟩ 0).isNone ∧
    (zahlungWirksam178 ⟨2022, 12, 1⟩ ⟨2023, 12, 1⟩ true).isSome ∧ (zahlungWirksam178 ⟨2022, 11, 30⟩ ⟨2023, 12, 1⟩ true).isNone := by
  decide

/-- Beschluss und Inhalt. -/
theorem beschluss_und_inhalt175 :
    beschlussHerabsetzung175 ⟨2026, 1, 2⟩ none 3 4 [] .ja .ja = some .ja ∧
    beschlussHerabsetzung175 ⟨2026, 1, 2⟩ none 2 4 [] .ja .ja = some .nein ∧
    beschlussHerabsetzung175 ⟨2026, 1, 2⟩ none 3 4 [] .ja .nein = some .nein ∧
    beschlussHerabsetzung175 ⟨2026, 1, 2⟩ none 3 4 [none, none] .ja .ja = some .nein ∧
    beschlussMaengel175 ⟨2026, 1, 2⟩ true true = some [] ∧
    beschlussMaengel175 ⟨2026, 1, 2⟩ false true = some [.zweckNichtFestgesetzt] ∧
    beschlussMaengel175 ⟨2026, 1, 2⟩ true false = some [.artNichtAngegeben] ∧
    beschlussMaengel175 ⟨2026, 1, 2⟩ false false = some [.zweckNichtFestgesetzt, .artNichtAngegeben] ∧
    art175 ⟨2026, 1, 2⟩ .nennbetrag 1 7000000 = some .nennbetragHerabsetzen ∧ art175 ⟨2026, 1, 2⟩ .nennbetrag 0 7000000 = none := by
  decide

/-- Gemeinsam heißt alle am selben Tag. -/
theorem gemeinsame_eintragung181 :
    gemeinsamEingetragen181 ⟨2026, 4, 1⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 1⟩ = some true ∧
      gemeinsamEingetragen181 ⟨2026, 4, 1⟩ ⟨2026, 4, 2⟩ ⟨2026, 4, 1⟩ = some false ∧
      gemeinsamEingetragen181 ⟨2026, 4, 1⟩ ⟨2026, 4, 1⟩ ⟨2026, 4, 2⟩ = some false ∧
    beschlussHerabsetzung175 ⟨2026, 1, 2⟩ none 3 4 [] .nein .ja = some .nein ∧
    beschlussHerabsetzung175 ⟨2026, 1, 2⟩ none 3 4 [] .offen .ja = some .offen := by decide

/-- Meldung vor oder am Tag der Eintragung und der Betrag bei Verneinung und Offenheit. -/
theorem sicherheit178_raender :
    (sicherheit178 Grundlagen.Fristende.kalender2026 .art5 ⟨2026, 1, 9⟩ ⟨2026, 3, 5⟩ ⟨2026, 3, 4⟩ 100 0 false)
      = some { anspruch := .offen, betrag := 100 } ∧
    (sicherheit178 Grundlagen.Fristende.kalender2026 .art5 ⟨2026, 1, 9⟩ ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ 100 0 false)
      = some { anspruch := .ja, betrag := 100 } ∧
    (sicherheit178 Grundlagen.Fristende.kalender2026 .art5 ⟨2026, 1, 9⟩ ⟨2026, 3, 5⟩ ⟨2026, 9, 8⟩ 100 0 false)
      = some { anspruch := .nein, betrag := 0 } := by decide

/-- Kraftloserklärung und Verwertung. -/
theorem kraftlos179 :
    kraftlosMoeglich179 ⟨2026, 1, 2⟩ true true false false = some .besteht ∧
    kraftlosMoeglich179 ⟨2026, 1, 2⟩ true false true false = some .besteht ∧
    kraftlosMoeglich179 ⟨2026, 1, 2⟩ true false true true = some .nichtGeregelt ∧
    kraftlosMoeglich179 ⟨2026, 1, 2⟩ true false false false = some .nichtGeregelt ∧
    kraftlosMoeglich179 ⟨2026, 1, 2⟩ false true true false = some .nichtGeregelt ∧
    kraftloserklaerung179 Grundlagen.Fristende.kalender2026 AktG.Einzahlung57.beispielNachfrist58 true true = some .ja ∧
    kraftloserklaerung179 Grundlagen.Fristende.kalender2026 AktG.Einzahlung57.beispielNachfrist58 false true = some .nein ∧
    kraftloserklaerung179 Grundlagen.Fristende.kalender2026 AktG.Einzahlung57.beispielNachfrist58 true false = some .nein ∧
    kraftloserklaerung179 Grundlagen.Fristende.kalender2026
      { AktG.Einzahlung57.beispielNachfrist58 with veroeffentlichungen := [] } true true = some .nein ∧
    verwertungNeuerAktien179 ⟨2026, 1, 2⟩ true = some .boersensensal ∧
    verwertungNeuerAktien179 ⟨2026, 1, 2⟩ false = some .oeffentlicheVersteigerung := by decide

/-- § 181 Abs 2 greift nur unter dem Mindestkapital: genau 70 000 Euro zählen nicht. -/
theorem nichtig181_nur_unter_mindestkapital :
    nichtig181 Grundlagen.Fristende.kalender2026 6999999 ⟨2026, 3, 5⟩ ⟨2026, 9, 9⟩ ⟨2026, 9, 9⟩ 0 = some .besteht ∧
    nichtig181 Grundlagen.Fristende.kalender2026 7000000 ⟨2026, 3, 5⟩ ⟨2026, 9, 9⟩ ⟨2026, 9, 9⟩ 0 = some .nichtGeregelt := by decide

end AustrianLawLean.AktG.Kapitalherabsetzung175
