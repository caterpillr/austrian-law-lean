import AustrianLawLean.AktG.EinberufungFristen

/-!
# Aktiengesellschaft: Ort und Form der Hauptversammlung, Teilnahme und Vertretung (§§ 102, 103 und 111 bis 115 AktG)

Wer darf an der **Hauptversammlung** teilnehmen, wo und in welcher Form, und wer darf sich vertreten lassen? Entscheidend ist bei börsennotierten
Gesellschaften der **Nachweisstichtag**: der Stand am Ende des zehnten Tages vor der Versammlung. Eine **Depotbestätigung** ist die Bestätigung der Bank über den
Aktienbesitz (§ 10a). Eine **Satellitenversammlung** ist eine zweite Versammlung an anderem Ort, verbunden mit Bild und Ton.

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 102 (`NOR40109239`), § 103 (`NOR40109240`), § 111 (`NOR40208815`), § 112 (`NOR40130146`), § 113 (`NOR40109250`), § 114 (`NOR40130147`), § 115 (`NOR40109252`). §§ 102, 103, 113 und 115 antworten ab dem 1. August 2009 (§ 10a Abs 4, `NOR40277157`, gilt für § 111 Abs 3 Satz 2), § 111 ab dem 1. Jänner 2019, § 112 ab dem 1. Jänner 2014, § 114 ab dem 1. August 2011. Die Regeln für virtuelle
Versammlungen (VirtGesG) sind nicht erfasst.

Zitate:
* **§ 102 AktG:**
  * § 102 Abs 1: „Die Hauptversammlung dient der gemeinschaftlichen Willensbildung der Aktionäre in den Angelegenheiten der Gesellschaft.“
  * § 102 Abs 2 Satz 1: „Die Hauptversammlung muss an einem Ort im Inland stattfinden, den die Satzung bestimmt.“
  * § 102 Abs 2 Satz 2: „Wenn die Satzung nichts anderes bestimmt, findet die Hauptversammlung am Sitz der Gesellschaft statt oder am Sitz einer inländischen Börse, an der die Aktien der Gesellschaft notiert sind.“
  * § 102 Abs 3 Satz 1: „Die Satzung kann vorsehen oder den Vorstand ermächtigen vorzusehen, dass die Aktionäre an der Hauptversammlung im Weg elektronischer Kommunikation teilnehmen und auf diese Weise einzelne oder alle Rechte ausüben können.“
  * § 102 Abs 3 Satz 2: „Den Aktionären können insbesondere eine oder mehrere der nachstehend angeführten Formen der Teilnahme angeboten werden:“
  * § 102 Abs 3 Z 1: „Teilnahme an einer zeitgleich mit der Hauptversammlung an einem anderen Ort im Inland oder Ausland stattfindenden Versammlung, die entsprechend den Vorschriften für die Hauptversammlung einberufen und durchgeführt wird und für die gesamte Dauer der Hauptversammlung mit dieser durch eine optische und akustische Zweiweg-Verbindung in Echtzeit verbunden ist (Satellitenversammlung);“
  * § 102 Abs 3 Z 2: „Teilnahme an der Hauptversammlung während ihrer gesamten Dauer von jedem Ort aus mittels einer akustischen und allenfalls auch optischen Zweiweg-Verbindung in Echtzeit, die es den Aktionären ermöglicht, dem Verlauf der Verhandlungen zu folgen und sich, sofern ihnen der Vorsitzende das Wort erteilt, selbst an die Hauptversammlung zu wenden (Fernteilnahme);“
  * § 102 Abs 3 Z 3: „Abgabe der Stimme auf elektronischem Weg von jedem Ort aus (Fernabstimmung; § 126).“
  * § 102 Abs 4 Satz 1: „Die Satzung kann auch vorsehen oder den Vorstand ermächtigen vorzusehen, dass die Hauptversammlung für die nicht anwesenden Aktionäre akustisch und allenfalls auch optisch in Echtzeit übertragen wird (Übertragung der Hauptversammlung).“
  * § 102 Abs 4 Satz 2: „Bei einer börsenotierten Gesellschaft kann auch die öffentliche Übertragung vorgesehen werden.“
  * § 102 Abs 5 Satz 1: „Ist bei einer Satellitenversammlung (Abs. 3 Z 1) die Kommunikation zwischen den Versammlungsorten gestört, so hat der Vorsitzende die Hauptversammlung für die Dauer der Störung zu unterbrechen.“
  * § 102 Abs 5 Satz 2: „In allen anderen Fällen der elektronischen Teilnahme gemäß Abs. 3 sowie bei einer Übertragung gemäß Abs. 4 kann ein Aktionär aus einer Störung der Kommunikation nur dann einen Anspruch gegen die Gesellschaft ableiten, wenn diese ein Verschulden trifft.“
  * § 102 Abs 6: „Die Satzung kann vorsehen, dass die Aktionäre durch die Abstimmung per Brief gemäß § 127 an der Hauptversammlung teilnehmen können.“
* **§ 103 AktG:**
  * § 103 Abs 1: „Die Hauptversammlung beschließt in den im Gesetz oder in der Satzung ausdrücklich bestimmten Fällen.“
  * § 103 Abs 2: „Über Fragen der Geschäftsführung kann die Hauptversammlung nur entscheiden, wenn dies der Vorstand oder, sofern es sich um ein gemäß § 95 Abs. 5 seiner Zustimmung vorbehaltenes Geschäft handelt, der Aufsichtsrat verlangt.“
* **§ 111 AktG:**
  * § 111 Abs 1 Satz 1: „Die Berechtigung zur Teilnahme an der Hauptversammlung einer börsenotierten Gesellschaft und zur Ausübung der Aktionärsrechte, die im Rahmen der Hauptversammlung geltend zu machen sind, richtet sich bei Inhaberaktien nach dem Anteilsbesitz, bei Namensaktien nach der Eintragung im Aktienbuch jeweils am Ende des zehnten Tages vor dem Tag der Hauptversammlung (Nachweisstichtag).“
  * § 111 Abs 1 Satz 2: „Abweichend davon kann eine Gesellschaft, die nach ihrer Satzung ausschließlich Namensaktien ausgibt, in der Satzung vorsehen, dass der Stand des Aktienbuchs am Beginn des Tages der Hauptversammlung maßgeblich ist.“
  * § 111 Abs 2: „Bei depotverwahrten Inhaberaktien genügt für den Nachweis des Anteilsbesitzes am Nachweisstichtag eine Depotbestätigung gemäß § 10a, die der Gesellschaft spätestens am dritten Werktag vor der Hauptversammlung unter der in der Einberufung hierfür mitgeteilten Adresse zugehen muss, wenn nicht in der Einberufung ein späterer Zeitpunkt festgelegt wird.“
  * § 111 Abs 3 Satz 1: „Bei Namensaktien kann in der Einberufung festgelegt werden, dass nur solche Aktionäre zur Teilnahme an der Hauptversammlung berechtigt sind, deren Anmeldung in Textform der Gesellschaft spätestens am dritten Werktag vor der Versammlung unter der in der Einberufung hierfür mitgeteilten Adresse zugeht, wenn nicht in der Einberufung ein späterer Zeitpunkt festgelegt wird.“
  * § 111 Abs 3 Satz 2: „§ 10a Abs. 4 und § 114 Abs. 2 gelten sinngemäß.“
  * § 111 Abs 4: „Für die elektronische Teilnahme (§ 102 Abs. 3) oder die Abstimmung per Brief (§ 127) kann in der Satzung oder, soweit die Satzung dazu ermächtigt, in der Einberufung eine gesonderte Anmeldung verlangt werden, wobei für das Ende der Anmeldefrist auch ein früherer Zeitpunkt festgelegt werden kann; im Übrigen gilt Abs. 3 sinngemäß.“
  * § 111 Abs 5: „Die vorstehenden Absätze gelten sinngemäß für Gesellschaften im Sinn des § 10 Abs. 1 Z 2, soweit deren Satzung nichts anderes bestimmt.“
* **§ 112 AktG:**
  * § 112 Abs 1 Satz 1: „Die Berechtigung zur Teilnahme an der Hauptversammlung einer nicht börsenotierten Gesellschaft und zur Ausübung der Aktionärsrechte, die im Rahmen der Hauptversammlung geltend zu machen sind, richtet sich nach der Eintragung im Aktienbuch zu Beginn der Versammlung, sofern nicht die Satzung den Nachweisstichtag gemäß § 111 Abs. 1 erster Satz für maßgeblich erklärt.“
  * § 112 Abs 3: „Mangels abweichender Regelung in der Satzung müssen Aktionäre zur Hauptversammlung zugelassen werden, deren Anmeldung der Gesellschaft spätestens am dritten Werktag vor der Versammlung zugeht.“
  * § 112 Abs 4: „§ 111 Abs. 4 gilt sinngemäß.“
* **§ 113 AktG:**
  * § 113 Abs 1 Satz 1: „Jeder Aktionär, der zur Teilnahme an der Hauptversammlung berechtigt ist, hat das Recht, eine natürliche oder juristische Person zum Vertreter zu bestellen.“
  * § 113 Abs 1 Satz 2: „Der Vertreter nimmt im Namen des Aktionärs an der Hauptversammlung teil und hat dieselben Rechte wie der Aktionär, den er vertritt.“
  * § 113 Abs 1 Satz 3: „Er kann diese Rechte mittels jeder von der Gesellschaft angebotenen Form der Teilnahme ausüben.“
  * § 113 Abs 2: „Eine börsenotierte Gesellschaft darf für Personen, die zu Vertretern bestellt werden können, weder besondere Anforderungen vorsehen noch ihre Anzahl beschränken.“
  * § 113 Abs 3: „In einer börsenotierten Gesellschaft darf die Gesellschaft selbst oder ein Mitglied des Vorstands oder des Aufsichtsrats das Stimmrecht als Bevollmächtigter nur ausüben, soweit der Aktionär eine ausdrückliche Weisung zu den einzelnen Tagesordnungspunkten erteilt hat.“
* **§ 114 AktG:**
  * § 114 Abs 1 Satz 1: „Die Vollmacht muss einer bestimmten Person schriftlich erteilt werden, sofern die Satzung nicht die Textform genügen lässt.“
  * § 114 Abs 1 Satz 2: „Bei einer börsenotierten Gesellschaft ist die Textform jedenfalls ausreichend.“
  * § 114 Abs 1 Satz 3: „Die Vollmacht muss der Gesellschaft übermittelt und von dieser aufbewahrt oder nachprüfbar festgehalten werden.“
  * § 114 Abs 1 Satz 4: „Hat der Aktionär seinem depotführenden Kreditinstitut (§ 10a) Vollmacht erteilt, so genügt es, wenn dieses zusätzlich zur Depotbestätigung die Erklärung abgibt, dass ihm Vollmacht erteilt wurde; § 10a Abs. 3 gilt sinngemäß.“
  * § 114 Abs 2 Satz 1: „Eine börsenotierte Gesellschaft muss für die Übermittlung von Vollmachten zumindest einen elektronischen Kommunikationsweg eröffnen, für den nur solche formalen Anforderungen vorgesehen werden dürfen, die für die Identifizierbarkeit des Aktionärs und die Feststellung des Inhalts der Vollmacht notwendig und angemessen sind.“
  * § 114 Abs 2 Satz 2: „Sofern die Satzung keinen anderen solchen Kommunikationsweg vorsieht, ist jedenfalls die Übermittlung von Vollmachten per Telefax zulässig.“
  * § 114 Abs 3: „Die zwingende Verwendung eines bestimmten Formulars für die Erteilung einer Vollmacht kann in der Einberufung nur verfügt werden, wenn dieses Formular auf der im Firmenbuch eingetragenen Internetseite der Gesellschaft zugänglich gemacht wird und auch die Erteilung einer beschränkten Vollmacht ermöglicht.“
  * § 114 Abs 4: „Abs. 1 bis 3 gelten sinngemäß für den Widerruf der Vollmacht.“
* **§ 115 AktG:**
  * § 115: „Niemand kann das Stimmrecht aus Aktien ausüben, die ihm nicht gehören, wenn er nicht vom Aktionär bevollmächtigt ist; § 61 Abs. 2 bleibt unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, nur Rechtssätze: ‚AktG §102‘ sieben Treffer, ‚AktG §103‘ einer, ‚AktG §111‘ vier, ‚AktG §112‘ drei, ‚AktG §113‘
keiner, ‚AktG §114‘ fünfzehn, ‚AktG §115‘ zwei; Themensuche ‚Vollmacht UND Hauptversammlung UND Aktionär‘ ein Rechtssatz und dreizehn Entscheidungstexte,
‚Depotbestätigung UND Hauptversammlung‘ ohne Rechtssatz, drei Entscheidungstexte. Die meisten Treffer betreffen die frühere Zählung (vor dem 1. August 2009) mit anderen Inhalten.

* **OGH RS0129740** (6Ob77/14p, `ECLI:AT:OGH0002:2014:RS0129740`), zu § 103 Abs 2: »die Hauptversammlung kann gemäß § 103 Abs 2 AktG über Fragen der Geschäftsführung nur entscheiden, wenn dies der Vorstand oder, sofern es sich um ein gemäß § 95 Abs 5 AktG seiner Zustimmung vorbehaltenes Geschäft handelt, der Aufsichtsrat verlangt«.
  Entspricht `geschaeftsfuehrungsfrage103`.
* **OGH RS0118806** (5Ob262/02v, `ECLI:AT:OGH0002:2004:RS0118806`), zur Stimmrechtsausübung durch Dritte, zum früheren § 114 Abs 3: »ein Widerruf der Vollmacht ist jederzeit formfrei möglich«.
  Zur früheren Rechtslage; der heutige § 114 Abs 4 verlangt für den Widerruf dieselbe Form wie für die Erteilung (siehe Spannungen).
* **OGH RS0121480** (4Ob101/06s, `ECLI:AT:OGH0002:2006:RS0121480`), zum früheren § 112 (Fragerecht), heute § 118: dort behandelt.
* Die übrigen Treffer zu §§ 102, 111, 112, 114 und 115 (Außerstreitverfahren, Vorsitz, Stimmverbot, ausländische Entscheidungen) betreffen andere Fassungen oder
  Inhalte und sind nicht verwendet.

## Spannungen

### Widerruf der Vollmacht: früher formfrei, heute an die Form gebunden
**Art:** Novelle

**Wortlaut:** § 114 Abs 4 AktG „Abs. 1 bis 3 gelten sinngemäß für den Widerruf der Vollmacht.“ (`NOR40130147`)

**Rechtsprechung:** OGH RS0118806 (5Ob262/02v), zum früheren § 114 Abs 3: »ein Widerruf der Vollmacht ist jederzeit formfrei möglich«.

**Modell:** `vollmachtFormGewahrt114` folgt dem heutigen Gesetz und prüft den Widerruf wie die Erteilung.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* `beschlussZustaendig103`: Weil das Gesetz von ausdrücklich bestimmten Fällen spricht, ist eine unbenannte Zuständigkeit als ausgeschlossen gelesen.
* `anmeldeschluss111`: Abs 2 und 3 erlauben nur einen späteren Zeitpunkt; Abs 4 auch einen früheren für die gesonderte Anmeldung.

## Befunde

* **Verkaufen nach dem Stichtag ändert nichts (`stichtag_grenze111`, `verkauf_nach_stichtag111`):** Wer zehn Tage vor der Versammlung hielt, darf teilnehmen; wer später kauft, nicht.
* **Ohne Börsennotierung gilt das Aktienbuch zu Beginn (`nichtBoersennotiert_beispiele112`).**
* **Nachweise drei Werktage vorher (`anmeldung_beispiele111`).**
* **Vorstand und Aufsichtsrat stimmen nur mit Weisung für andere (`vertretung_beispiele113`).**
* **Die Vollmacht: schriftlich, bei Börsenotierung genügt Textform (`vollmacht_beispiele114`);** über die Depotbank genügt deren Erklärung.
* **Eine Störung der Technik gibt nur bei Verschulden etwas her (`formen_beispiele102`).**

**Annahmen:** (1) Der Tag der Versammlung ist als Zahl der Tage seit dem 1. Jänner 2000 angegeben. (2) Eintragung oder Erwerb und Verlust sind ganze Tage. (3) Beim Weg über das Kreditinstitut (§ 114 Abs 1 Satz 4) ersetzt dessen Erklärung die Übermittlung, nicht die Form der Vollmacht.

## Nicht modelliert

* Die Depotbestätigung selbst (§ 10a), § 10 Abs 1 Z 2 und § 61 Abs 2 (Pakete 1 und 2) sowie das VirtGesG und frühere Fassungen.
* @nicht-modelliert p102/abs1: Beschreibt den Zweck der Hauptversammlung.
* @nicht-modelliert p112/abs1/satz2: Bloße Anmerkung zum aufgehobenen Abs 2.
* @nicht-modelliert p113/abs1/satz1: Wer zur Teilnahme berechtigt ist, darf sich vertreten lassen; das Ergebnis wäre nur die Teilnahmeberechtigung (§§ 111, 112) selbst.
* @nicht-modelliert p113/abs1/satz2: Der Vertreter hat dieselben Rechte wie der Aktionär; keine eigene Prüfung.
* @nicht-modelliert p113/abs1/satz3: Ausübung in jeder angebotenen Teilnahmeform; keine eigene Prüfung.
* @nicht-modelliert p114/abs2/satz1: Maßstab, dass nur notwendige und angemessene Formerfordernisse zulässig sind; ohne eigene Rechnung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 102, 103, 111–115 AktG, OGH RS0129740 | `ort_beispiele102`, `stichtag_grenze111`, `anmeldung_beispiele111`, `vertretung_beispiele113`, `vollmacht_beispiele114`

namespace AustrianLawLean.AktG.TeilnahmeVertretung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.AktG.EinberufungFristen (seitTag fassungHV2009 werktagVor)

/-- Beginn der gelesenen Fassung des § 111 (BGBl. I Nr. 63/2018). -/
def fassung111 : Datum := ⟨2019, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 112. -/
def fassung112 : Datum := ⟨2014, 1, 1⟩
/-- Beginn der gelesenen Fassung des § 114. -/
def fassung114 : Datum := ⟨2011, 8, 1⟩

/-! ## Ort und Form der Teilnahme (§ 102) -/

/-- **§ 102 Abs 2:** Darf die Versammlung an diesem Ort stattfinden? Im Inland an dem Ort, den die Satzung bestimmt; bestimmt sie nichts, am Sitz der
    Gesellschaft oder am Sitz einer inländischen Börse, an der die Aktien notiert sind.
    * @key p102/abs2/satz1
    * @key p102/abs2/satz2 -/
def ortZulaessig102 (tag : Datum) (imInland satzungBestimmtOrt amSatzungsort amSitz amSitzDerInlaendischenBoerseDerNotierung : Bool) : Option Ausgang :=
  seitTag fassungHV2009 tag (
    if !imInland then .ausgeschlossen
    else if satzungBestimmtOrt then (if amSatzungsort then .besteht else .ausgeschlossen)
    else if amSitz || amSitzDerInlaendischenBoerseDerNotierung then .besteht else .ausgeschlossen)

/-- Die besonderen Formen der Teilnahme (§ 102 Abs 3 Z 1 bis 3, Abs 6). -/
inductive Form102 where
  | satellitenversammlung
  | fernteilnahme
  | fernabstimmung
  | brief
  deriving DecidableEq, Repr

/-- Die Merkmale der Formen. -/
structure Merkmale102 where
  /-- Z 1: zeitgleich an einem anderen Ort. -/
  zeitgleichAnderemOrt : Bool
  /-- Z 1: wie die Hauptversammlung einberufen und durchgeführt. -/
  wieHauptversammlungEinberufenUndDurchgefuehrt : Bool
  /-- Z 1: die ganze Dauer Bild und Ton in beide Richtungen in Echtzeit. -/
  bildUndTonZweiwegGanzeDauer : Bool
  /-- Z 2: während der ganzen Dauer von jedem Ort. -/
  ganzeDauerVonJedemOrt : Bool
  /-- Z 2: Ton in beide Richtungen in Echtzeit. -/
  tonZweiwegEchtzeit : Bool
  /-- Z 2: wer das Wort erhält, kann sich selbst an die Versammlung wenden. -/
  wortmeldungMoeglich : Bool
  /-- Z 3: die Stimme auf elektronischem Weg von jedem Ort. -/
  stimmeElektronischVonJedemOrt : Bool

/-- Hat die Gestaltung die Merkmale der Form? Brief: keine weiteren (Abs 6, § 127). -/
def hatMerkmale102 (f : Form102) (m : Merkmale102) : Bool :=
  match f with
  | .satellitenversammlung => m.zeitgleichAnderemOrt && m.wieHauptversammlungEinberufenUndDurchgefuehrt && m.bildUndTonZweiwegGanzeDauer
  | .fernteilnahme => m.ganzeDauerVonJedemOrt && m.tonZweiwegEchtzeit && m.wortmeldungMoeglich
  | .fernabstimmung => m.stimmeElektronischVonJedemOrt
  | .brief => true

/-- **§ 102 Abs 3 und 6:** Darf diese Form angeboten werden? Die elektronischen Formen, wenn die Satzung die elektronische Teilnahme vorsieht oder der von ihr
    ermächtigte Vorstand sie vorgesehen hat; die Abstimmung per Brief nur, wenn die Satzung sie vorsieht. Sonst sagt das Gesetz nichts; erlaubt, aber ohne die
    Merkmale der Form: ausgeschlossen (es ist diese Form nicht).
    * @key p102/abs3/satz1
    * @key p102/abs3/satz2
    * @key p102/abs3/z1
    * @key p102/abs3/z2
    * @key p102/abs3/z3
    * @key p102/abs6 -/
def teilnahmeform102 (tag : Datum) (satzungSiehtVor vorstandErmaechtigtUndVorgesehen : Bool) (f : Form102) (m : Merkmale102) : Option Ausgang :=
  seitTag fassungHV2009 tag (
    if !(match f with | .brief => satzungSiehtVor | _ => satzungSiehtVor || vorstandErmaechtigtUndVorgesehen) then .nichtGeregelt
    else if hatMerkmale102 f m then .besteht else .ausgeschlossen)

/-- **§ 102 Abs 4:** Darf die Versammlung für nicht Anwesende übertragen werden? Wenn die Satzung es vorsieht oder den Vorstand dazu ermächtigt; öffentlich
    nur bei Börsenotierung (für nicht börsennotierte sagt der Absatz nichts).
    * @key p102/abs4/satz1
    * @key p102/abs4/satz2 -/
def uebertragung102 (tag : Datum) (vorgesehenNachSatzung oeffentlich boersenotiert : Bool) : Option Ausgang :=
  seitTag fassungHV2009 tag (
    if !vorgesehenNachSatzung then .nichtGeregelt
    else if oeffentlich && !boersenotiert then .nichtGeregelt else .besteht)

/-- **§ 102 Abs 5 Satz 1:** Muss der Vorsitzende unterbrechen? Bei gestörter Verbindung zwischen den Orten einer Satellitenversammlung.
    * @key p102/abs5/satz1 -/
def unterbrechungPflicht102 (tag : Datum) (satellitenversammlung verbindungGestoert : Bool) : Option Ausgang :=
  seitTag fassungHV2009 tag (if satellitenversammlung && verbindungGestoert then .besteht else .nichtGeregelt)

/-- **§ 102 Abs 5 Satz 2:** Kann ein Aktionär aus einer Störung bei anderen elektronischen Formen oder einer Übertragung einen Anspruch ableiten? Nur bei
    Verschulden der Gesellschaft; ob mit Verschulden ein Anspruch besteht, sagt der Satz nicht. Die Satellitenversammlung erfasst er nicht.
    * @key p102/abs5/satz2 -/
def anspruchAusStoerung102 (tag : Datum) (satellitenversammlung : Bool) (verschuldenDerGesellschaft : Wertung) : Option Ausgang :=
  seitTag fassungHV2009 tag (
    if satellitenversammlung then .nichtGeregelt
    else match verschuldenDerGesellschaft with
      | .nein => .ausgeschlossen
      | .ja => .nichtGeregelt
      | .offen => .offen)

/-! ## Zuständigkeit (§ 103) -/

/-- **§ 103 Abs 1:** Ist die Hauptversammlung zuständig? Nur ‚ausdrücklich‘ im Gesetz oder in der Satzung bestimmte Fälle.
    * @key p103/abs1 -/
def beschlussZustaendig103 (tag : Datum) (imGesetzAusdruecklich inSatzungAusdruecklich : Bool) : Option Ausgang :=
  seitTag fassungHV2009 tag (if imGesetzAusdruecklich || inSatzungAusdruecklich then .besteht else .ausgeschlossen)

/-- **§ 103 Abs 2:** Darf sie über eine Frage der Geschäftsführung entscheiden? Nur auf Verlangen des Vorstands, oder des Aufsichtsrats bei einem nach § 95 Abs 5
    zustimmungspflichtigen Geschäft.
    * @key p103/abs2 -/
def geschaeftsfuehrungsfrage103 (tag : Datum) (vorstandVerlangt aufsichtsratVerlangt zustimmungspflichtigNach95Abs5 : Bool) : Option Ausgang :=
  seitTag fassungHV2009 tag (
    if vorstandVerlangt || (aufsichtsratVerlangt && zustimmungspflichtigNach95Abs5) then .besteht else .ausgeschlossen)

/-! ## Wer teilnehmen darf (§§ 111, 112) -/

/-- Zu welchem Stand die Berechtigung bestimmt wird. -/
inductive Stand where
  /-- Ende des Tages mit dieser Nummer (Nachweisstichtag). -/
  | endeDesTages (tag : Nat)
  /-- Beginn des Tages mit dieser Nummer (Tag der Versammlung). -/
  | beginnDesTages (tag : Nat)
  deriving DecidableEq, Repr

/-- **§ 111 Abs 5:** Gelten die Regeln der börsennotierten Gesellschaft? Für börsennotierte ja; für Gesellschaften nach § 10 Abs 1 Z 2 sinngemäß, soweit die
    Satzung nichts anderes bestimmt (bestimmt sie etwas, offen); sonst nein.
    * @key p111/abs5 -/
def regelnDerBoersennotierten111 (tag : Datum) (boersenotiert gesellschaftNach10Abs1Z2 satzungBestimmtAnderes : Bool) : Option Wertung :=
  seitTag fassung111 tag (
    if boersenotiert then .ja
    else if gesellschaftNach10Abs1Z2 then (if satzungBestimmtAnderes then .offen else .ja)
    else .nein)

/-- **§ 111 Abs 1:** Maßgeblicher Stand bei börsennotierter Gesellschaft: Ende des zehnten Tages vor der Versammlung (Nachweisstichtag, ohne Verschiebung).
    Nur eine Gesellschaft mit ausschließlich Namensaktien laut Satzung kann den Beginn des Versammlungstags bestimmen.
    * @key p111/abs1/satz1
    * @key p111/abs1/satz2 -/
def stand111 (tag : Datum) (hv : Nat) (nurNamensaktienNachSatzung satzungBestimmtBeginnDesVersammlungstags : Bool) : Option Stand :=
  seitTag fassung111 tag (
    if nurNamensaktienNachSatzung && satzungBestimmtBeginnDesVersammlungstags then .beginnDesTages hv else .endeDesTages (hv - 10))

/-- Ist der Inhaber (bei Inhaberaktien der Anteilsbesitz, bei Namensaktien die Eintragung im Aktienbuch) zum maßgeblichen Stand vorhanden? `ab`: Tag des
    Erwerbs oder der Eintragung; `bis`: Tag des Verlusts (`none`: hält noch). Wer am Stichtag erwirbt, hält am Ende des Tages; wer an ihm verliert, nicht. -/
def haeltZumStand (s : Stand) (ab : Nat) (bis : Option Nat) : Bool :=
  match s with
  | .endeDesTages d => decide (ab ≤ d) && (match bis with | some b => decide (d < b) | none => true)
  | .beginnDesTages d => decide (ab < d) && (match bis with | some b => decide (d ≤ b) | none => true)

/-- **§ 111 Abs 1:** Berechtigt nach Anteilsbesitz oder Eintragung zum Stichtag (ohne Anmeldung und Nachweis)? Ein Verkauf nach dem Stichtag ändert nichts,
    ein Erwerb danach hilft nicht.
    * @key p111/abs1/satz1 -/
def berechtigt111 (tag : Datum) (hv : Nat) (nurNamensaktienNachSatzung satzungBestimmtBeginnDesVersammlungstags : Bool) (ab : Nat) (bis : Option Nat) :
    Option Bool :=
  (stand111 tag hv nurNamensaktienNachSatzung satzungBestimmtBeginnDesVersammlungstags).map (fun s => haeltZumStand s ab bis)

/-- Letzter Zugangstag von Nachweis oder Anmeldung: dritter Werktag (§ 13 Abs 6) vor der Versammlung; die Einberufung kann einen späteren bestimmen, für die
    gesonderte Anmeldung zur elektronischen Teilnahme oder Briefwahl auch einen früheren. -/
def anmeldeschluss111 (hv : Nat) (festgelegt : Option Nat) (gesondertElektronischOderBrief : Bool) : Nat :=
  let grund := werktagVor 3 hv
  match festgelegt with
  | some f => if gesondertElektronischOderBrief then f else max grund f
  | none => grund

/-- **§ 111 Abs 2:** Depotbestätigung für depotverwahrte Inhaberaktien rechtzeitig?
    * @key p111/abs2 -/
def depotbestaetigungRechtzeitig111 (tag : Datum) (zugang hv : Nat) (spaetererTagLautEinberufung : Option Nat) : Option Bool :=
  seitTag fassung111 tag (decide (zugang ≤ anmeldeschluss111 hv spaetererTagLautEinberufung false))

/-- **§ 111 Abs 3 Satz 1:** Sind die Namensaktionäre nach der Anmeldung zugelassen? Nur wenn die Einberufung eine Anmeldung verlangt, ist eine in Textform
    nötig; dann rechtzeitig.
    * @key p111/abs3/satz1 -/
def anmeldungNamensaktien111 (tag : Datum) (einberufungVerlangtAnmeldung textform : Bool) (zugang : Option Nat) (hv : Nat)
    (spaetererTagLautEinberufung : Option Nat) : Option Bool :=
  seitTag fassung111 tag (
    !einberufungVerlangtAnmeldung
      || (textform && (match zugang with | some z => decide (z ≤ anmeldeschluss111 hv spaetererTagLautEinberufung false) | none => false)))

/-- Die Sprache einer Anmeldung. -/
inductive Sprache111 where
  | deutsch
  | englisch
  | andere
  deriving DecidableEq, Repr

/-- **§ 111 Abs 3 Satz 2 mit § 10a Abs 4:** Muss die Gesellschaft eine Anmeldung in dieser Sprache entgegennehmen? Deutsch immer, Englisch bei Börsenotierung,
    weitere, wenn die Satzung oder die Einberufung sie vorsieht; sonst sagt der Absatz nichts.
    * @key p111/abs3/satz2 -/
def anmeldungSpracheAnzunehmen111 (tag : Datum) (boersenotiert : Bool) (sprache : Sprache111) (vorgesehen : Bool) : Option Ausgang :=
  seitTag fassung111 tag (
    if vorgesehen then .besteht
    else match sprache with
      | .deutsch => .besteht
      | .englisch => if boersenotiert then .besteht else .nichtGeregelt
      | .andere => .nichtGeregelt)

/-- **§ 111 Abs 3 Satz 2 mit § 114 Abs 2:** Ist Telefax für die Anmeldung jedenfalls zulässig? In der börsennotierten Gesellschaft, wenn die Satzung keinen anderen
    elektronischen Weg vorsieht (wie bei der Vollmacht, `telefaxVollmacht114`).
    * @key p111/abs3/satz2 -/
def telefaxAnmeldung111 (tag : Datum) (boersenotiert satzungSiehtAnderenWegVor : Bool) : Option Ausgang :=
  seitTag fassung111 tag (if boersenotiert && !satzungSiehtAnderenWegVor then .besteht else .nichtGeregelt)

/-- **§ 111 Abs 4, § 112 Abs 4:** Kann eine gesonderte Anmeldung für elektronische Teilnahme oder Briefwahl verlangt werden? In der Satzung oder, soweit sie
    dazu ermächtigt, in der Einberufung.
    * @key p111/abs4
    * @key p112/abs4 -/
def gesonderteAnmeldung111 (tag : Datum) (satzungVerlangt satzungErmaechtigtUndEinberufungVerlangt : Bool) : Option Ausgang :=
  seitTag fassung112 tag (if satzungVerlangt || satzungErmaechtigtUndEinberufungVerlangt then .besteht else .nichtGeregelt)

/-- **§ 112 Abs 1:** Maßgeblicher Stand bei der nicht börsennotierten Gesellschaft: Eintragung im Aktienbuch zu Beginn der Versammlung, außer die Satzung
    erklärt den Nachweisstichtag für maßgeblich.
    * @key p112/abs1/satz1 -/
def stand112 (tag : Datum) (hv : Nat) (satzungNachweisstichtag : Bool) : Option Stand :=
  seitTag fassung112 tag (if satzungNachweisstichtag then .endeDesTages (hv - 10) else .beginnDesTages hv)

/-- **§ 112 Abs 3:** Muss die Gesellschaft nach der Anmeldung zulassen? Ohne abweichende Satzungsregel ja bei Zugang bis zum dritten Werktag; eine spätere
    Anmeldung regelt der Absatz nicht, eine abweichende Satzung entscheidet (offen).
    * @key p112/abs3 -/
def zulassungNachAnmeldung112 (tag : Datum) (satzungRegeltAbweichend : Bool) (zugang hv : Nat) : Option Ausgang :=
  seitTag fassung112 tag (
    if satzungRegeltAbweichend then .offen else if zugang ≤ werktagVor 3 hv then .besteht else .nichtGeregelt)

/-! ## Vertretung (§§ 113 bis 115) -/

/-- **§ 113 Abs 2:** Darf eine börsennotierte Gesellschaft Anforderungen an Vertreter stellen oder ihre Zahl beschränken? Nein.
    * @key p113/abs2 -/
def vertreterBeschraenkung113 (tag : Datum) (boersenotiert : Bool) : Option Ausgang :=
  seitTag fassungHV2009 tag (if boersenotiert then .ausgeschlossen else .nichtGeregelt)

/-- **§ 113 Abs 3:** Dürfen die Gesellschaft, ein Vorstands- oder Aufsichtsratsmitglied als Bevollmächtigte zu diesem Punkt stimmen? In der börsennotierten
    Gesellschaft nur mit ausdrücklicher Weisung zu dem Punkt.
    * @key p113/abs3 -/
def organStimmrechtsvertretung113 (tag : Datum) (boersenotiert vertreterIstGesellschaftOderOrgan ausdruecklicheWeisungZumPunkt : Bool) : Option Ausgang :=
  seitTag fassungHV2009 tag (
    if boersenotiert && vertreterIstGesellschaftOderOrgan then (if ausdruecklicheWeisungZumPunkt then .besteht else .ausgeschlossen)
    else .nichtGeregelt)

/-- **§ 114 Abs 1 Satz 1 und 2, Abs 4:** Ist die Form gewahrt (Erteilung und Widerruf)? Schriftlich, oder Textform, wenn die Satzung sie genügen lässt oder die
    Gesellschaft börsennotiert ist.
    * @key p114/abs1/satz1
    * @key p114/abs1/satz2
    * @key p114/abs4 -/
def vollmachtFormGewahrt114 (tag : Datum) (boersenotiert satzungLaesstTextformGenuegen schriftlich textform : Bool) : Option Bool :=
  seitTag fassung114 tag (schriftlich || (textform && (satzungLaesstTextformGenuegen || boersenotiert)))

/-- **§ 114 Abs 1 Satz 4:** Genügt eine Erklärung des depotführenden Kreditinstituts? Wenn ihm Vollmacht erteilt wurde und es die Erklärung zusätzlich zur
    Depotbestätigung abgibt.
    * @key p114/abs1/satz4 -/
def bankErklaerungGenuegt114 (tag : Datum) (vollmachtAnDepotfuehrendesInstitut erklaerungZusaetzlichZurDepotbestaetigung : Bool) : Option Ausgang :=
  seitTag fassung114 tag (
    if vollmachtAnDepotfuehrendesInstitut && erklaerungZusaetzlichZurDepotbestaetigung then .besteht else .nichtGeregelt)

/-- **§ 114 Abs 1 Satz 1, 3 und 4:** Ist die Vollmacht ordnungsgemäß? Einer bestimmten Person in gewahrter Form erteilt und der Gesellschaft übermittelt; die
    Übermittlung ersetzt beim depotführenden Kreditinstitut dessen Erklärung zur Depotbestätigung (Satz 4).
    * @key p114/abs1/satz1
    * @key p114/abs1/satz3
    * @key p114/abs1/satz4 -/
def vollmachtOrdnungsgemaess114 (tag : Datum) (boersenotiert satzungLaesstTextformGenuegen bestimmtePerson schriftlich textform uebermittelt
    vollmachtAnDepotfuehrendesInstitut erklaerungZusaetzlichZurDepotbestaetigung : Bool) : Option Bool :=
  (vollmachtFormGewahrt114 tag boersenotiert satzungLaesstTextformGenuegen schriftlich textform).map (fun f =>
    bestimmtePerson && f && (uebermittelt
      || bankErklaerungGenuegt114 tag vollmachtAnDepotfuehrendesInstitut erklaerungZusaetzlichZurDepotbestaetigung == some .besteht))

/-- **§ 114 Abs 2:** Ist Telefax jedenfalls zulässig? In der börsennotierten Gesellschaft, wenn die Satzung keinen anderen elektronischen Weg vorsieht; die
    Formerfordernisse des Wegs müssen notwendig und angemessen sein.
    * @key p114/abs2/satz2 -/
def telefaxVollmacht114 (tag : Datum) (boersenotiert satzungSiehtAnderenWegVor : Bool) : Option Ausgang :=
  seitTag fassung114 tag (if boersenotiert && !satzungSiehtAnderenWegVor then .besteht else .nichtGeregelt)

/-- **§ 114 Abs 3:** Darf die Einberufung ein Formular vorschreiben? Nur, wenn es im Netz steht und eine beschränkte Vollmacht zulässt.
    * @key p114/abs3 -/
def formularZwang114 (tag : Datum) (formularImNetz beschraenkteVollmachtMoeglich : Bool) : Option Ausgang :=
  seitTag fassung114 tag (if formularImNetz && beschraenkteVollmachtMoeglich then .besteht else .ausgeschlossen)

/-- **§ 115:** Darf jemand aus Aktien stimmen? Aus eigenen, oder mit Vollmacht des Aktionärs. Die Sonderregel des § 61 Abs 2 bleibt unberührt und ist hier
    nicht geregelt. Sonst nein.
    * @key p115/t1 -/
def stimmrechtAusAktien115 (tag : Datum) (aktienGehoerenIhm vomAktionaerBevollmaechtigt fallDes61Abs2 : Bool) : Option Ausgang :=
  seitTag fassungHV2009 tag (
    if aktienGehoerenIhm || vomAktionaerBevollmaechtigt then .besteht else if fallDes61Abs2 then .nichtGeregelt else .ausgeschlossen)

/-! ## Sätze -/

/-- **Ort** (§ 102 Abs 2): Satzungsort, sonst Sitz oder Börsensitz; nie im Ausland. -/
theorem ort_beispiele102 :
    ortZulaessig102 fassungHV2009 true true true false false = some .besteht ∧ ortZulaessig102 fassungHV2009 true true false true true = some .ausgeschlossen ∧
    ortZulaessig102 fassungHV2009 true false false true false = some .besteht ∧ ortZulaessig102 fassungHV2009 true false false false true = some .besteht ∧
    ortZulaessig102 fassungHV2009 true false false false false = some .ausgeschlossen ∧
    ortZulaessig102 fassungHV2009 false false false true true = some .ausgeschlossen ∧ ortZulaessig102 ⟨2009, 7, 31⟩ true true true false false = none := by
  decide

/-- Alle Merkmale einer Satellitenversammlung, Fernteilnahme und Fernabstimmung. -/
def alleMerkmale102 : Merkmale102 := ⟨true, true, true, true, true, true, true⟩

/-- **Elektronische Formen, Brief und Störungen** (§ 102 Abs 3 bis 6). -/
theorem formen_beispiele102 :
    teilnahmeform102 fassungHV2009 true false .satellitenversammlung alleMerkmale102 = some .besteht ∧
    teilnahmeform102 fassungHV2009 false true .fernteilnahme alleMerkmale102 = some .besteht ∧
    teilnahmeform102 fassungHV2009 false false .fernabstimmung alleMerkmale102 = some .nichtGeregelt ∧
    teilnahmeform102 fassungHV2009 true false .satellitenversammlung ⟨true, false, true, true, true, true, true⟩ = some .ausgeschlossen ∧
    teilnahmeform102 fassungHV2009 true false .satellitenversammlung ⟨false, true, true, true, true, true, true⟩ = some .ausgeschlossen ∧
    teilnahmeform102 fassungHV2009 true false .satellitenversammlung ⟨true, true, false, true, true, true, true⟩ = some .ausgeschlossen ∧
    teilnahmeform102 fassungHV2009 true false .fernteilnahme ⟨true, true, true, false, true, true, true⟩ = some .ausgeschlossen ∧
    teilnahmeform102 fassungHV2009 true false .fernteilnahme ⟨true, true, true, true, false, true, true⟩ = some .ausgeschlossen ∧
    teilnahmeform102 fassungHV2009 true false .fernteilnahme ⟨true, true, true, true, true, false, true⟩ = some .ausgeschlossen ∧
    teilnahmeform102 fassungHV2009 true false .fernabstimmung ⟨true, true, true, true, true, true, false⟩ = some .ausgeschlossen ∧
    teilnahmeform102 fassungHV2009 true false .brief ⟨false, false, false, false, false, false, false⟩ = some .besteht ∧
    teilnahmeform102 fassungHV2009 false true .brief alleMerkmale102 = some .nichtGeregelt ∧
    teilnahmeform102 ⟨2009, 7, 31⟩ true true .brief alleMerkmale102 = none ∧
    uebertragung102 fassungHV2009 true true true = some .besteht ∧ uebertragung102 fassungHV2009 true true false = some .nichtGeregelt ∧
    uebertragung102 fassungHV2009 true false false = some .besteht ∧ uebertragung102 fassungHV2009 false false true = some .nichtGeregelt ∧
    unterbrechungPflicht102 fassungHV2009 true true = some .besteht ∧ unterbrechungPflicht102 fassungHV2009 false true = some .nichtGeregelt ∧
    anspruchAusStoerung102 fassungHV2009 false .nein = some .ausgeschlossen ∧ anspruchAusStoerung102 fassungHV2009 false .ja = some .nichtGeregelt ∧
    anspruchAusStoerung102 fassungHV2009 false .offen = some .offen ∧ anspruchAusStoerung102 fassungHV2009 true .nein = some .nichtGeregelt := by decide

/-- **Zuständigkeit** (§ 103): Geschäftsführungsfragen nur auf Verlangen. -/
theorem zustaendigkeit_beispiele103 :
    beschlussZustaendig103 fassungHV2009 true false = some .besteht ∧ beschlussZustaendig103 fassungHV2009 false true = some .besteht ∧
    beschlussZustaendig103 fassungHV2009 false false = some .ausgeschlossen ∧
    geschaeftsfuehrungsfrage103 fassungHV2009 true false false = some .besteht ∧
    geschaeftsfuehrungsfrage103 fassungHV2009 false true true = some .besteht ∧
    geschaeftsfuehrungsfrage103 fassungHV2009 false true false = some .ausgeschlossen ∧
    geschaeftsfuehrungsfrage103 fassungHV2009 false false true = some .ausgeschlossen := by decide

/-- **Verkauft und gekauft** (Versammlung am Tag 100, Nachweisstichtag 90): Verkauf nach dem Stichtag schadet nicht, Kauf danach hilft nicht; am Stichtag selbst
    zählt der Stand am Tagesende. -/
theorem stichtag_grenze111 :
    stand111 fassung111 100 false false = some (.endeDesTages 90) ∧ stand111 fassung111 100 true true = some (.beginnDesTages 100) ∧
    stand111 fassung111 100 false true = some (.endeDesTages 90) ∧ stand111 ⟨2018, 12, 31⟩ 100 false false = none ∧
    berechtigt111 fassung111 100 false false 1 (some 93) = some true ∧ berechtigt111 fassung111 100 false false 1 (some 91) = some true ∧
    berechtigt111 fassung111 100 false false 1 (some 90) = some false ∧ berechtigt111 fassung111 100 false false 90 none = some true ∧
    berechtigt111 fassung111 100 false false 91 none = some false ∧ berechtigt111 fassung111 100 true true 95 none = some true ∧
    berechtigt111 fassung111 100 true true 100 none = some false ∧ berechtigt111 fassung111 100 true true 1 (some 100) = some true ∧
    berechtigt111 fassung111 100 true true 1 (some 99) = some false := by decide

/-- **Nachweis und Anmeldung** (Versammlung Montag, 14. Juni 2027: dritter Werktag davor ist der 9. Juni): am 9. ja, am 10. nein; die Einberufung kann
    später, für elektronische Teilnahme auch früher bestimmen. -/
theorem anmeldung_beispiele111 :
    depotbestaetigungRechtzeitig111 fassung111 (Datum.toTag ⟨2027, 6, 9⟩) (Datum.toTag ⟨2027, 6, 14⟩) none = some true ∧
    depotbestaetigungRechtzeitig111 fassung111 (Datum.toTag ⟨2027, 6, 10⟩) (Datum.toTag ⟨2027, 6, 14⟩) none = some false ∧
    depotbestaetigungRechtzeitig111 fassung111 (Datum.toTag ⟨2027, 6, 10⟩) (Datum.toTag ⟨2027, 6, 14⟩) (some (Datum.toTag ⟨2027, 6, 11⟩)) = some true ∧
    anmeldeschluss111 (Datum.toTag ⟨2027, 6, 14⟩) (some 0) false = Datum.toTag ⟨2027, 6, 9⟩ ∧
    anmeldeschluss111 (Datum.toTag ⟨2027, 6, 14⟩) (some 0) true = 0 ∧
    anmeldungNamensaktien111 fassung111 false false none (Datum.toTag ⟨2027, 6, 14⟩) none = some true ∧
    anmeldungNamensaktien111 fassung111 true true (some 0) (Datum.toTag ⟨2027, 6, 14⟩) none = some true ∧
    anmeldungNamensaktien111 fassung111 true false (some 0) (Datum.toTag ⟨2027, 6, 14⟩) none = some false ∧
    anmeldungNamensaktien111 fassung111 true true none (Datum.toTag ⟨2027, 6, 14⟩) none = some false ∧
    regelnDerBoersennotierten111 fassung111 true false false = some .ja ∧ regelnDerBoersennotierten111 fassung111 false true false = some .ja ∧
    regelnDerBoersennotierten111 fassung111 false true true = some .offen ∧ regelnDerBoersennotierten111 fassung111 false false false = some .nein := by
  decide

/-- **Nicht börsennotiert** (§ 112): Stand zu Versammlungsbeginn, Satzung kann den Nachweisstichtag wählen; Anmeldung bis zum dritten Werktag verpflichtet zur
    Zulassung. -/
theorem nichtBoersennotiert_beispiele112 :
    stand112 fassung112 100 false = some (.beginnDesTages 100) ∧ stand112 fassung112 100 true = some (.endeDesTages 90) ∧
    stand112 ⟨2013, 12, 31⟩ 100 false = none ∧
    zulassungNachAnmeldung112 fassung112 false (Datum.toTag ⟨2027, 6, 9⟩) (Datum.toTag ⟨2027, 6, 14⟩) = some .besteht ∧
    zulassungNachAnmeldung112 fassung112 false (Datum.toTag ⟨2027, 6, 10⟩) (Datum.toTag ⟨2027, 6, 14⟩) = some .nichtGeregelt ∧
    zulassungNachAnmeldung112 fassung112 true 0 (Datum.toTag ⟨2027, 6, 14⟩) = some .offen ∧
    gesonderteAnmeldung111 fassung112 true false = some .besteht ∧ gesonderteAnmeldung111 fassung112 false true = some .besteht ∧
    gesonderteAnmeldung111 fassung112 false false = some .nichtGeregelt := by decide

/-- **Vertretung** (§§ 113 bis 115). -/
theorem vertretung_beispiele113 :
    vertreterBeschraenkung113 fassungHV2009 true = some .ausgeschlossen ∧ vertreterBeschraenkung113 fassungHV2009 false = some .nichtGeregelt ∧
    organStimmrechtsvertretung113 fassungHV2009 true true true = some .besteht ∧
    organStimmrechtsvertretung113 fassungHV2009 true true false = some .ausgeschlossen ∧
    organStimmrechtsvertretung113 fassungHV2009 false true false = some .nichtGeregelt ∧
    stimmrechtAusAktien115 fassungHV2009 true false false = some .besteht ∧ stimmrechtAusAktien115 fassungHV2009 false true false = some .besteht ∧
    stimmrechtAusAktien115 fassungHV2009 false false false = some .ausgeschlossen ∧
    stimmrechtAusAktien115 fassungHV2009 false false true = some .nichtGeregelt := by decide

/-- **Form der Vollmacht** (§ 114): Textform nur mit Satzung oder bei Börsenotierung; Übermittlung und Formular. -/
theorem vollmacht_beispiele114 :
    vollmachtFormGewahrt114 fassung114 false false true false = some true ∧ vollmachtFormGewahrt114 fassung114 false false false true = some false ∧
    vollmachtFormGewahrt114 fassung114 false true false true = some true ∧ vollmachtFormGewahrt114 fassung114 true false false true = some true ∧
    vollmachtFormGewahrt114 fassung114 true true false false = some false ∧ vollmachtFormGewahrt114 ⟨2011, 7, 31⟩ true true true true = none ∧
    vollmachtOrdnungsgemaess114 fassung114 false false true true false true false false = some true ∧
    vollmachtOrdnungsgemaess114 fassung114 false false false true false true false false = some false ∧
    vollmachtOrdnungsgemaess114 fassung114 false false true true false false false false = some false ∧
    vollmachtOrdnungsgemaess114 fassung114 false false true true false false true true = some true ∧
    vollmachtOrdnungsgemaess114 fassung114 false false true true false false true false = some false ∧
    vollmachtOrdnungsgemaess114 fassung114 false false true false false false true true = some false ∧
    bankErklaerungGenuegt114 fassung114 true true = some .besteht ∧ bankErklaerungGenuegt114 fassung114 true false = some .nichtGeregelt ∧
    telefaxVollmacht114 fassung114 true false = some .besteht ∧ telefaxVollmacht114 fassung114 true true = some .nichtGeregelt ∧
    telefaxVollmacht114 fassung114 false false = some .nichtGeregelt ∧
    formularZwang114 fassung114 true true = some .besteht ∧ formularZwang114 fassung114 true false = some .ausgeschlossen ∧
    formularZwang114 fassung114 false true = some .ausgeschlossen := by decide

/-- **Wer nach dem Stichtag verkauft, bleibt berechtigt; wer danach kauft, nicht** (§ 111 Abs 1), bei jedem Tag der Versammlung. -/
theorem verkauf_nach_stichtag111 (ab b d : Nat) (h : ab ≤ d) (hb : d < b) :
    haeltZumStand (.endeDesTages d) ab (some b) = true ∧ haeltZumStand (.endeDesTages d) (d + 1) none = false := by
  simp [haeltZumStand, h, hb, Nat.not_le.mpr (Nat.lt_succ_self d)]

/-- **Erste Tage der Fassungen und Vortage.** -/
theorem fassungen111 :
    regelnDerBoersennotierten111 ⟨2019, 1, 1⟩ true false false = some .ja ∧ regelnDerBoersennotierten111 ⟨2018, 12, 31⟩ true false false = none ∧
    depotbestaetigungRechtzeitig111 ⟨2018, 12, 31⟩ 0 100 none = none ∧ anmeldungNamensaktien111 ⟨2018, 12, 31⟩ true true none 100 none = none ∧
    stand112 ⟨2014, 1, 1⟩ 100 false = some (.beginnDesTages 100) ∧ gesonderteAnmeldung111 ⟨2013, 12, 31⟩ true true = none ∧
    zulassungNachAnmeldung112 ⟨2013, 12, 31⟩ false 0 100 = none ∧ formularZwang114 ⟨2011, 8, 1⟩ true true = some .besteht := by decide

/-- **Anmeldeschluss und Vollmacht an den Grenzen:** am dritten Werktag selbst rechtzeitig; ein früher bestimmter Tag zählt hier nicht. -/
theorem anmeldung_grenze111 :
    depotbestaetigungRechtzeitig111 fassung111 (Datum.toTag ⟨2027, 6, 9⟩) (Datum.toTag ⟨2027, 6, 14⟩) (some 0) = some true ∧
    anmeldungNamensaktien111 fassung111 true true (some (Datum.toTag ⟨2027, 6, 9⟩)) (Datum.toTag ⟨2027, 6, 14⟩) (some 0) = some true ∧
    vollmachtOrdnungsgemaess114 fassung114 true false true false true true false false = some true ∧
    vollmachtOrdnungsgemaess114 fassung114 false true true false true true false false = some true ∧
    vollmachtOrdnungsgemaess114 fassung114 true false true false false true false false = some false := by decide

/-- **Anmeldung in Textform** (§ 111 Abs 3 Satz 2): Deutsch und bei Börsenotierung Englisch, Telefax ohne anderen Weg. -/
theorem anmeldung_wege111 :
    anmeldungSpracheAnzunehmen111 fassung111 false .deutsch false = some .besteht ∧
    anmeldungSpracheAnzunehmen111 fassung111 true .englisch false = some .besteht ∧
    anmeldungSpracheAnzunehmen111 fassung111 false .englisch false = some .nichtGeregelt ∧
    anmeldungSpracheAnzunehmen111 fassung111 true .andere false = some .nichtGeregelt ∧
    anmeldungSpracheAnzunehmen111 fassung111 false .andere true = some .besteht ∧
    anmeldungSpracheAnzunehmen111 ⟨2018, 12, 31⟩ true .deutsch true = none ∧
    telefaxAnmeldung111 fassung111 true false = some .besteht ∧ telefaxAnmeldung111 fassung111 true true = some .nichtGeregelt ∧
    telefaxAnmeldung111 fassung111 false false = some .nichtGeregelt ∧ telefaxAnmeldung111 ⟨2018, 12, 31⟩ true false = none := by decide

end AustrianLawLean.AktG.TeilnahmeVertretung
