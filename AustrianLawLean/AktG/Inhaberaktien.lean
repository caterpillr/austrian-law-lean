import AustrianLawLean.AktG.FormKonzern
import AustrianLawLean.AktG.Inkrafttreten262

/-!
# Aktiengesellschaft: Namens- und Inhaberaktien, alte Aktienurkunden und die Depotbestätigung (§§ 9, 10, 10a, 262 Abs 28 und 33 AktG)

Eine **Namensaktie** lautet auf eine bestimmte Person; eine **Inhaberaktie** gehört dem, der sie innehat. Inhaberaktien werden in einer
**Sammelurkunde** (eine Urkunde für viele Aktien) bei der Wertpapiersammelbank hinterlegt. Die **Depotbestätigung** ist die Bescheinigung der
depotführenden Bank oder Wertpapierfirma, dass jemand Aktien in seinem Depot hat.

Das Modul erfasst die Regel ‚Namensaktien, außer § 10 Abs 1‘, die Angabe der Teilleistungen, den Ausschluss der Verbriefung (§ 9), wann Aktien auf
Inhaber lauten dürfen, die Sammelurkunde und die Zeit vor und nach der Börsenotierung (§ 10) sowie Aussteller, Inhalt, Alter, Form und Sprache der
Depotbestätigung (§ 10a) und aus dem Übergangsrecht, was mit alten Inhaberaktien und Zwischenscheinen geschah (§ 262 Abs 28 und 33). Jede Funktion bekommt den Tag, für den sie antworten soll; vor Beginn der gelesenen Fassung ist die Antwort `none`.
Beim Aussteller ist auch die Fassung von 2014 bis 29. Juni 2026 gerechnet (sie nennt keine Wertpapierfirma).

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 9 (`NOR40130126`), § 10 (`NOR40208814`), § 10a (`NOR40277157`), § 10a (`NOR40130128`), § 262 (`NOR40279674`). Die erste Nummer des § 10a gilt seit 30. Juni 2026, die zweite von 1. Jänner 2014 bis 29. Juni 2026.

Zitate:
* **§ 9 AktG:**
  * § 9 Abs 1: „Aktien müssen außer in den Fällen des § 10 Abs. 1 auf Namen lauten.“
  * § 9 Abs 2: „Wenn Namensaktien vor der vollen Leistung des Ausgabebetrags ausgegeben werden, ist der Betrag der Teilleistungen in der Aktie anzugeben.“
  * § 9 Abs 3 Satz 1: „In der Satzung kann der Anspruch des Aktionärs auf Verbriefung seines Anteils ausgeschlossen oder eingeschränkt werden.“
  * § 9 Abs 3 Satz 2: „Eine diesbezügliche Satzungsänderung bedarf außer den Mehrheitserfordernissen gemäß § 146 auch der Zustimmung jedes Aktionärs, dem nicht zumindest ein Anspruch auf Verbriefung seines Anteils in einer Sammelurkunde verbleibt, es sei denn, die betreffenden Aktien sind börsenotiert im Sinn des § 3.“
* **§ 10 AktG:**
  * § 10 Abs 1 Satz 1: „Aktien können auf Inhaber lauten, wenn“
  * § 10 Abs 1 Z 1: „die Gesellschaft börsenotiert im Sinn des § 3 ist,“
  * § 10 Abs 1 Z 2: „Aktien der Gesellschaft mit deren Wissen über ein multilaterales Handelssystem (MTF) im Sinn des § 1 Z 24 WAG 2018 gehandelt werden, oder“
  * § 10 Abs 1 Z 3: „die Satzung der Gesellschaft vorsieht, dass eine Börsenotierung (Z 1) oder ein Handel über ein multilaterales Handelssystem (Z 2) beabsichtigt ist.“
  * § 10 Abs 2 Satz 1: „Inhaberaktien dürfen erst nach der vollen Leistung des Ausgabebetrags ausgegeben werden.“
  * § 10 Abs 2 Satz 2: „Sie sind in einer, gegebenenfalls in mehreren Sammelurkunden zu verbriefen und bei einer Wertpapiersammelbank nach § 1 Abs. 3 Depotgesetz zu hinterlegen.“
  * § 10 Abs 3: „Vor der Zulassung zum Börsehandel beziehungsweise vor der Einbeziehung in ein multilaterales Handelssystem sowie nach Ablauf eines Jahres nach deren Beendigung sind auf Inhaberaktien die Vorschriften über Namensaktien sinngemäß anzuwenden.“
  * § 10 Abs 4: „Die Satzung kann bestimmen, dass auf Verlangen eines Aktionärs seine Inhaberaktien in Namensaktien und in den Fällen des Abs. 1 seine Namensaktien in Inhaberaktien umzuwandeln sind.“
* **§ 10a AktG:**
  * § 10a Abs 1 Satz 1: „Bei Inhaberaktien ist der Anteilsbesitz durch eine Bestätigung des depotführenden Kreditinstituts mit Sitz in einem Mitgliedstaat des Europäischen Wirtschaftsraums oder in einem Vollmitgliedstaat der OECD oder der depotführenden Wertpapierfirma mit Sitz in einem Mitgliedstaat des Europäischen Wirtschaftsraums nachzuweisen (Depotbestätigung).“
  * § 10a Abs 1 Satz 2: „In der Satzung oder in der Einberufung können weitere geeignete Personen oder Stellen festgelegt werden, deren Depotbestätigungen von der Gesellschaft entgegengenommen werden.“
  * § 10a Abs 2 Satz 1: „Die Depotbestätigung hat folgende Angaben zu enthalten:“
  * § 10a Abs 2 Z 1: „den Aussteller durch Angabe von Name (Firma) und Anschrift oder eines im Verkehr zwischen Kreditinstituten gebräuchlichen Codes;“
  * § 10a Abs 2 Z 2: „den Aktionär durch Angabe von Name (Firma) und Anschrift, bei natürlichen Personen zusätzlich das Geburtsdatum, bei juristischen Personen gegebenenfalls das Register und die Nummer, unter der die juristische Person in ihrem Herkunftsstaat geführt wird;“
  * § 10a Abs 2 Z 3: „die Nummer des Depots, andernfalls eine sonstige Bezeichnung;“
  * § 10a Abs 2 Z 4: „die Anzahl und gegebenenfalls den Nennbetrag der Aktien des Aktionärs sowie bei mehreren Aktiengattungen die Bezeichnung der Gattung oder die international gebräuchliche Wertpapierkennnummer;“
  * § 10a Abs 2 Z 5: „den Zeitpunkt oder den Zeitraum, auf den sich die Depotbestätigung bezieht.“
  * § 10a Abs 2 Schlussteil Satz 1: „Soll durch die Depotbestätigung der Nachweis der gegenwärtigen Eigenschaft als Aktionär geführt werden, so darf sie zum Zeitpunkt der Vorlage bei der Gesellschaft nicht älter als sieben Tage sein.“
  * § 10a Abs 2 Schlussteil Satz 2: „Die Satzung kann diesen Zeitraum verkürzen, wenn sie vorsieht, dass die Gesellschaft oder eine von ihr benannte Stelle Depotbestätigungen über ein international verbreitetes, besonders gesichertes Kommunikationsnetz der Kreditinstitute entgegennimmt, dessen Teilnehmer eindeutig identifiziert werden können.“
  * § 10a Abs 3 Satz 1: „Die Depotbestätigung bedarf der Schriftform, sofern die Satzung nicht die Textform genügen lässt.“
  * § 10a Abs 3 Satz 2: „Eine börsenotierte Gesellschaft muss Depotbestätigungen jedenfalls über ein international verbreitetes, besonders gesichertes Kommunikationsnetz der Kreditinstitute entgegennehmen, dessen Teilnehmer eindeutig identifiziert werden können.“
  * § 10a Abs 4 Satz 1: „Die Gesellschaft muss Depotbestätigungen in deutscher Sprache und, wenn sie börsenotiert ist, auch in englischer Sprache entgegennehmen.“
  * § 10a Abs 4 Satz 2: „In der Satzung oder in der Einberufung können weitere Sprachen vorgesehen werden.“

* **§ 262 AktG (Übergangsrecht):**
  * § 262 Abs 28 Satz 1: „Ab 1. Jänner 2014 sind Gesellschaften mit Inhaberaktien zur Befolgung des § 10 Abs. 2 zweiter und dritter Satz verpflichtet.“
  * § 262 Abs 28 Satz 2: „Ab diesem Zeitpunkt gelten auf Inhaber lautende Aktien, die die Voraussetzungen des § 10 Abs. 1 und 2 nicht erfüllen, sowie Zwischenscheine als Namensaktien; auf Verlangen eines Aktionärs hat ihm die Gesellschaft im Austausch gegen seine Inhaberaktie oder seinen Zwischenschein eine Namensaktie auszustellen.“
  * § 262 Abs 33: „Ausgegebene Urkunden über Inhaberaktien oder Zwischenscheine, die aufgrund des Gesellschaftsrechts-Änderungsgesetzes 2011, BGBl. I Nr. 53/2011, oder wegen des genannten Bundesgesetzes beschlossener Änderungen der Satzung unzulässig geworden sind, gelten mit Ablauf des 30. September 2014 als gemäß § 67 für kraftlos erklärt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026): `--gericht Justiz` ‚AktG §9‘ und ‚AktG §10a‘ keine Rechtssätze, ‚AktG §10‘ zehn (die meisten zu einer früheren Fassung und zu nicht wirksam
verbrieften Anteilsrechten); Suche ‚Inhaberaktie‘ kein Rechtssatz, ‚Depotbestätigung‘ keine Rechtssätze und sechs Entscheidungstexte; VwGH und VfGH
zu § 10a keine Treffer.

* **OLG Wien 33R183/23h** (Entscheidungstext, zum Übernahmeverfahren): »Die Depotbestätigung nach § 10a AktG begründet eine widerlegliche Vermutung der Aktionärsstellung«.
  Die Entscheidung stützt sich dafür auf die Literatur. Das Modell prüft nur Aussteller, Inhalt, Alter, Form und Sprache; ob die Vermutung widerlegt ist, ist Beweisfrage.
* **OGH RS0010517** (6Ob519/82, `ECLI:AT:OGH0002:1982:RS0010517`), zu einer früheren Fassung: »Wenn die Anteilsrechte aktienrechtlich verbrieft nicht wirksam sind, bedarf es zur Übertragung der Gesellschafterstellung des Treuhänders auf den Treugeber keines förmlichen Rechtsaktes; eine solche Übertragung kann auch schlüssig erfolgen.«
  Die Übertragung von Aktien ist nicht Gegenstand des Moduls.

## Befunde

* **Namensaktien sind die Regel (`namensaktie_regel`):** Aktien lauten auf Namen, außer die Gesellschaft ist börsennotiert, die Aktien werden mit ihrem Wissen über ein multilaterales Handelssystem (MTF, eine Handelsplattform) gehandelt oder die Satzung sieht so etwas vor.
* **Inhaberaktien erst nach voller Zahlung (`inhaberaktie_nur_voll_eingezahlt`):** und sie werden in Sammelurkunden bei der Wertpapiersammelbank hinterlegt.
* **Vor der Börse und ab einem Jahr danach wie Namensaktien (`namensregeln_grenztage`):** Am Tag der Zulassung und bis einschließlich dem Jahrestag der Beendigung gilt das nicht; ab dem Tag danach wieder. Der Jahrestag wird nicht wegen Wochenende oder Feiertag verschoben.
* **Verbriefung abschaffen braucht mehr als die Mehrheit (`verbriefung_ausschluss`):** Zur Dreiviertelmehrheit (§ 146) kommt die Zustimmung jedes Aktionärs, dem nicht einmal ein Anspruch auf eine Sammelurkunde bleibt, außer die Aktien sind börsennotiert.
* **Alte Inhaberaktien sind seit 2014 Namensaktien (`alte_inhaberaktie_grenztage`):** Wer nicht (mehr) Inhaberaktien halten durfte, verliert die Beteiligung nicht; auf Verlangen gibt es eine Namensaktie im Austausch.
* **Die alten Papiere gelten seit 1. Oktober 2014 als kraftlos (`alte_urkunden_kraftlos`):** soweit sie wegen der Novelle 2011 unzulässig geworden sind.
* **Depotbestätigung höchstens sieben Tage alt (`sieben_tage`):** Genau sieben Tage sind noch zulässig. Die Satzung darf nur kürzen, und nur wenn sie zugleich die Annahme über das gesicherte Bankennetz vorsieht. Das gilt nur, wenn damit die heutige Aktionärseigenschaft bewiesen werden soll.
* **Seit 30. Juni 2026 auch Wertpapierfirmen (`aussteller_fassungen`):** aus dem Europäischen Wirtschaftsraum.

## Spannungen

**Wortlautfragen:** § 262 Abs 28 nennt für den Umtauschanspruch (`umtauschAnspruch262`) kein Ende. Ob der Anspruch nach der Kraftloserklärung der alten Urkunden (Abs 33) noch „im Austausch gegen“ das Papier zu erfüllen ist oder auf andere Weise nachzuweisen ist, sagt der Text nicht; das Modell lässt den Anspruch bestehen und prüft den Nachweis nicht.

**Annahmen:** (1) Die Sätze zur Zeit vor und nach der Börsenotierung sind auf einen einzigen Zeitraum der Notierung angewendet. (2) „Nicht älter als sieben Tage“ rechnet die Tage zwischen Ausstellung und Vorlage. (3) Der Aussteller ist der depotführende.

## Nicht modelliert

* Die früheren Fassungen: § 9 vor 1. August 2011, § 10 vor 1. Jänner 2019 (dazwischen andere Regeln), § 10a vor 1. Jänner 2014.
* Das übrige Übergangsrecht des § 262 (nur die Abs 28 und 33 sind hier gerechnet); die Kraftloserklärung nach § 67 selbst.
* @nicht-modelliert p262/abs1-2: Übrige Inkrafttretens- und Übergangsregeln des § 262, die andere Teile des Gesetzes betreffen; hier sind nur Abs 28 und 33 gerechnet, der Rest ist noch nicht modelliert.
* @nicht-modelliert p262/abs5-27: Übrige Inkrafttretens- und Übergangsregeln des § 262, die andere Teile des Gesetzes betreffen; hier sind nur Abs 28 und 33 gerechnet, der Rest ist noch nicht modelliert.
* @nicht-modelliert p262/abs29: Übrige Inkrafttretens- und Übergangsregeln des § 262, die andere Teile des Gesetzes betreffen; hier sind nur Abs 28 und 33 gerechnet, der Rest ist noch nicht modelliert.
* @nicht-modelliert p262/abs31-32: Übrige Inkrafttretens- und Übergangsregeln des § 262, die andere Teile des Gesetzes betreffen; hier sind nur Abs 28 und 33 gerechnet, der Rest ist noch nicht modelliert.
* @nicht-modelliert p262/abs34-49: Übrige Inkrafttretens- und Übergangsregeln des § 262, die andere Teile des Gesetzes betreffen; hier sind nur Abs 28 und 33 gerechnet, der Rest ist noch nicht modelliert.
* @nicht-modelliert p262/abs28/satz1: Pflicht zur Befolgung der Sammelurkunden-Regeln ab 2014 ohne eigene Bedingung; der Inhalt ist `sammelurkundenPflichtErfuellt10`.
* Die Nachweisstichtag-Regel des § 111 AktG für börsennotierte Gesellschaften.
* @nicht-modelliert p9/abs3/satz1: Bloße Erlaubnis („kann … ausgeschlossen oder eingeschränkt werden“); die Voraussetzungen einer Änderung stehen in Satz 2 (`aenderungVerbriefung9`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9, 10, 10a, 262 AktG, OLG Wien 33R183/23h | `inhaberaktie_nur_voll_eingezahlt`, `namensregeln_grenztage`, `sieben_tage`, `alte_inhaberaktie_grenztage`

namespace AustrianLawLean.AktG.Inhaberaktien

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn notwendigeBedingung)
open AustrianLawLean.AktG.GruenderFirma (seit fassung2009 fassung2011)

/-- Beginn der gelesenen Fassung des § 10. -/
def fassung10 : Datum := AktG.Inkrafttreten262.inKraftAb262 .abs40

/-- Beginn der Fassung des § 10a ohne Wertpapierfirma (`NOR40130128`). -/
def fassung10aAlt : Datum := AktG.Inkrafttreten262.inKraftAb262 .abs23Satz2

/-- Beginn der geltenden Fassung des § 10a. -/
def fassung10aNeu : Datum := AktG.Inkrafttreten262.inKraftAb262 .abs48

/-- Ab diesem Tag gelten die Folgen des § 262 Abs 28 (Umtausch, Namensaktien). -/
def beginnUebergang262 : Datum := ⟨2014, 1, 1⟩

/-- Letzter Tag vor der Kraftloserklärung nach § 262 Abs 33 („mit Ablauf des 30. September 2014“). -/
def ablaufKraftlos262 : Datum := ⟨2014, 9, 30⟩

/-! ## Namensaktien (§ 9) -/

/-- **§ 9 Abs 1:** Aktien müssen außer in den Fällen des § 10 Abs 1 auf Namen lauten. `inhaberZulaessig` ist das Ergebnis von `inhaberaktieZulaessig10`.
    * @key p9/abs1 -/
def namensaktienPflicht9 (tag : Datum) (inhaberZulaessig : Wertung) : Option Ausgang :=
  seit fassung2011 tag (folgeWenn (Wertung.nicht inhaberZulaessig))

/-- **§ 9 Abs 2:** Werden Namensaktien vor der vollen Leistung des Ausgabebetrags ausgegeben, ist der Betrag der Teilleistungen in der Aktie anzugeben.
    * @key p9/abs2 -/
def teilleistungenAngeben9 (tag : Datum) (namensaktie vorVollerLeistung : Bool) : Option Ausgang :=
  seit fassung2011 tag (folgeWenn (Wertung.ofBool (namensaktie && vorVollerLeistung)))

/-- Ein Aktionär bei der Änderung zur Verbriefung: ob ihm zumindest der Anspruch auf eine Sammelurkunde bleibt und ob er zustimmt. -/
structure Aktionaer9 where
  /-- Bleibt ihm zumindest der Anspruch auf Verbriefung in einer Sammelurkunde? -/
  sammelurkundenAnspruchBleibt : Bool
  /-- Stimmt er der Satzungsänderung zu? -/
  stimmtZu : Bool
  deriving DecidableEq, Repr

/-- **§ 9 Abs 3 Satz 2:** Eine Änderung, die die Verbriefung ausschließt oder einschränkt, braucht die Mehrheit nach § 146 und die Zustimmung jedes
    Aktionärs, dem nicht zumindest ein Sammelurkunden-Anspruch bleibt, außer die betreffenden Aktien sind börsennotiert. Fehlt etwas, ist sie
    ausgeschlossen.
    * @key p9/abs3/satz2 -/
def aenderungVerbriefung9 (tag : Datum) (mehrheit146 : Bool) (boersennotiert : Wertung) (betroffene : List Aktionaer9) : Option Ausgang :=
  seit fassung2011 tag (notwendigeBedingung (Wertung.und (Wertung.ofBool mehrheit146)
    (Wertung.oder boersennotiert (Wertung.ofBool (betroffene.all (fun a => a.sammelurkundenAnspruchBleibt || a.stimmtZu))))))

/-! ## Inhaberaktien (§ 10) -/

/-- **§ 10 Abs 1:** Aktien können auf Inhaber lauten, wenn die Gesellschaft börsennotiert ist (Z 1), oder Aktien mit ihrem Wissen über ein MTF
    gehandelt werden (Z 2), oder die Satzung eine Börsenotierung oder einen MTF-Handel beabsichtigt (Z 3).
    * @key p10/abs1/z1
    * @key p10/abs1/z2
    * @key p10/abs1/z3
    * @key p10/abs1/satz1 -/
def inhaberaktieZulaessig10 (tag : Datum) (boersennotiert : Wertung) (mtfGehandelt mitWissen satzungSiehtVor : Bool) : Option Wertung :=
  seit fassung10 tag (Wertung.oder boersennotiert (Wertung.oder (Wertung.ofBool (mtfGehandelt && mitWissen)) (Wertung.ofBool satzungSiehtVor)))

/-- **§ 10 Abs 2 Satz 1:** Inhaberaktien dürfen erst nach der vollen Leistung des Ausgabebetrags ausgegeben werden; dafür müssen sie auch nach Abs 1
    zulässig sein.
    * @key p10/abs2/satz1 -/
def ausgabeInhaberaktie10 (tag : Datum) (zulaessig : Wertung) (voll : Bool) : Option Ausgang :=
  seit fassung10 tag (notwendigeBedingung (Wertung.und zulaessig (Wertung.ofBool voll)))

/-- **§ 10 Abs 2 Satz 2:** Inhaberaktien sind in einer oder mehreren Sammelurkunden zu verbriefen und bei einer Wertpapiersammelbank (§ 1 Abs 3
    Depotgesetz) zu hinterlegen. Beides ist bei Inhaberaktien nötig; für Namensaktien sagt der Satz nichts.
    * @key p10/abs2/satz2 -/
def sammelurkundenPflichtErfuellt10 (tag : Datum) (inhaberaktie inSammelurkunden beiSammelbankHinterlegt : Bool) : Option Ausgang :=
  seit fassung10 tag (if inhaberaktie then notwendigeBedingung (Wertung.ofBool (inSammelurkunden && beiSammelbankHinterlegt)) else .nichtGeregelt)

/-- **§ 10 Abs 3:** Vor der Zulassung oder MTF-Einbeziehung und nach Ablauf eines Jahres nach deren Beendigung sind auf Inhaberaktien die Vorschriften
    über Namensaktien sinngemäß anzuwenden. `beginn` ist der Tag der Zulassung (`none`: nie zugelassen), `ende` der Tag der Beendigung (`none`:
    nicht beendet). `besteht`: die Namensaktien-Vorschriften gelten; `nichtGeregelt`: Abs 3 ordnet es an diesem Tag nicht an.
    Widerspruch in den Angaben (`ende` ohne `beginn` oder vor `beginn`): `none`.
    * @key p10/abs3 -/
def namensregelnAufInhaberaktien10 (tag : Datum) (beginn ende : Option Datum) : Option Ausgang :=
  (match beginn, ende with
    | none, none => some .besteht
    | none, some _ => none
    | some b, none => some (if Datum.lt tag b then .besteht else .nichtGeregelt)
    | some b, some e =>
      if Datum.lt e b then none
      else some (if Datum.lt tag b || Datum.lt (Datum.plusJahre e 1) tag then .besteht else .nichtGeregelt)
    : Option Ausgang).bind (fun a => seit fassung10 tag a)

/-- **§ 10 Abs 4 mit Abs 2 Satz 1:** Wenn die Satzung es bestimmt, sind auf Verlangen Inhaberaktien in Namensaktien und, in den Fällen des Abs 1,
    Namensaktien in Inhaberaktien umzuwandeln. Inhaberaktien gibt es erst nach voller Leistung (`voll`), sonst ist die Umwandlung in eine solche
    ausgeschlossen. `inhaberaktie`: ob das Verlangen eine Inhaberaktie betrifft.
    * @key p10/abs4 -/
def umwandlungAufVerlangen10 (tag : Datum) (satzungBestimmt verlangt inhaberaktie : Bool) (inhaberZulaessig : Wertung) (voll : Bool) : Option Ausgang :=
  seit fassung10 tag (if satzungBestimmt && verlangt then
    (if inhaberaktie then .besteht else if voll then folgeWenn inhaberZulaessig else .ausgeschlossen)
    else .nichtGeregelt)

/-! ## Alte Inhaberaktien (§ 262 Abs 28 und 33) -/

/-- **§ 262 Abs 28 Satz 2 Halbsatz 1:** Ab 1. Jänner 2014 gelten Inhaberaktien, die § 10 Abs 1 und 2 nicht erfüllen, und alle Zwischenscheine als
    Namensaktien. `erfuellt10` ist, ob § 10 Abs 1 und 2 erfüllt sind.
    * @key p262/abs28/satz2 -/
def giltAlsNamensaktie262 (tag : Datum) (zwischenschein inhaberaktie : Bool) (erfuellt10 : Wertung) : Option Ausgang :=
  seit beginnUebergang262 tag (folgeWenn (Wertung.oder (Wertung.ofBool zwischenschein)
    (Wertung.und (Wertung.ofBool inhaberaktie) (Wertung.nicht erfuellt10))))

/-- **§ 262 Abs 28 Satz 2 Halbsatz 2:** Verlangt der Aktionär es, muss die Gesellschaft im Austausch gegen die Inhaberaktie oder den Zwischenschein,
    die als Namensaktie gelten, eine Namensaktie ausstellen.
    * @key p262/abs28/satz2 -/
def umtauschAnspruch262 (tag : Datum) (verlangt zwischenschein inhaberaktie : Bool) (erfuellt10 : Wertung) : Option Ausgang :=
  seit beginnUebergang262 tag (folgeWenn (Wertung.und (Wertung.ofBool verlangt) (Wertung.oder (Wertung.ofBool zwischenschein)
    (Wertung.und (Wertung.ofBool inhaberaktie) (Wertung.nicht erfuellt10)))))

/-- **§ 262 Abs 33:** Ausgegebene Urkunden über Inhaberaktien oder Zwischenscheine, die wegen der Novelle 2011 oder der deshalb beschlossenen
    Satzungsänderungen unzulässig geworden sind, gelten mit Ablauf des 30. September 2014 als kraftlos (`besteht`: kraftlos, also ab 1. Oktober 2014).
    * @key p262/abs33 -/
def urkundeKraftlos262 (tag : Datum) (unzulaessigGeworden : Wertung) : Option Ausgang :=
  seit beginnUebergang262 tag (if Datum.lt ablaufKraftlos262 tag then folgeWenn unzulaessigGeworden else .nichtGeregelt)

/-! ## Depotbestätigung (§ 10a) -/

/-- Wo der Aussteller sitzt. -/
inductive Sitz10a where
  /-- Mitgliedstaat des Europäischen Wirtschaftsraums. -/
  | ewr
  /-- Vollmitgliedstaat der OECD außerhalb des EWR. -/
  | oecdVollmitglied
  /-- Anderswo. -/
  | sonst
  deriving DecidableEq, Repr

/-- Wer die Bestätigung ausstellt. -/
inductive Aussteller10a where
  /-- Die depotführende Bank. -/
  | kreditinstitut (sitz : Sitz10a)
  /-- Die depotführende Wertpapierfirma. -/
  | wertpapierfirma (sitz : Sitz10a)
  /-- Eine weitere Person oder Stelle: ob Satzung oder Einberufung sie festlegen und ob sie geeignet ist (Wertung). -/
  | weitereStelle (festgelegt : Bool) (geeignet : Wertung)
  deriving DecidableEq, Repr

/-- **§ 10a Abs 1:** Wer darf den Anteilsbesitz bei Inhaberaktien bestätigen? Seit 30. Juni 2026 die depotführende Bank (Sitz EWR oder
    OECD-Vollmitglied) oder Wertpapierfirma (Sitz EWR); davor (ab 2014) nur die Bank. Weitere Stellen nur, wenn Satzung oder Einberufung sie festlegen
    und sie geeignet sind.
    * @key p10a/abs1/satz1
    * @key p10a/abs1/satz2 -/
def ausstellerZulaessig10a (tag : Datum) (a : Aussteller10a) : Option Ausgang :=
  seit fassung10aAlt tag (match a with
    | .kreditinstitut .ewr | .kreditinstitut .oecdVollmitglied => .besteht
    | .kreditinstitut .sonst => .ausgeschlossen
    | .wertpapierfirma .ewr => if Datum.lt tag fassung10aNeu then .ausgeschlossen else .besteht
    | .wertpapierfirma _ => .ausgeschlossen
    | .weitereStelle festgelegt geeignet =>
      match Wertung.und (Wertung.ofBool festgelegt) geeignet with
      | .ja => .besteht
      | .nein => .ausgeschlossen
      | .offen => .offen)

/-- Eine fehlende Angabe der Depotbestätigung. -/
inductive Angabe10a where
  /-- Z 1: Aussteller (Name und Anschrift oder Bankencode). -/
  | aussteller
  /-- Z 2: Name und Anschrift des Aktionärs. -/
  | aktionaer
  /-- Z 2: Geburtsdatum (natürliche Person). -/
  | geburtsdatum
  /-- Z 2: Register und Nummer (juristische Person, gegebenenfalls). -/
  | registerUndNummer
  /-- Z 3: Depotnummer oder sonstige Bezeichnung. -/
  | depot
  /-- Z 4: Anzahl. -/
  | anzahl
  /-- Z 4: Nennbetrag, gegebenenfalls. -/
  | nennbetrag
  /-- Z 4: Gattung oder Wertpapierkennnummer bei mehreren Gattungen. -/
  | gattung
  /-- Z 5: Zeitpunkt oder Zeitraum. -/
  | zeitpunkt
  deriving DecidableEq, Repr

/-- Der Aktionär, für den die Bestätigung gilt. -/
inductive Person10a where
  /-- Natürliche Person. -/
  | natuerlich
  /-- Juristische Person; `imRegisterGefuehrt`: ob sie im Herkunftsstaat unter Register und Nummer geführt wird. -/
  | juristisch (imRegisterGefuehrt : Bool)
  deriving DecidableEq, Repr

/-- Die Angaben, die eine vorgelegte Depotbestätigung enthält. -/
structure Depotbestaetigung10a where
  /-- Name (Firma) und Anschrift des Ausstellers oder ein Bankencode. -/
  ausstellerAngegeben : Bool
  /-- Name (Firma) und Anschrift des Aktionärs. -/
  aktionaerNameUndAnschrift : Bool
  /-- Geburtsdatum. -/
  geburtsdatum : Bool
  /-- Register und Nummer. -/
  registerUndNummer : Bool
  /-- Depotnummer oder sonstige Bezeichnung. -/
  depot : Bool
  /-- Anzahl der Aktien. -/
  anzahl : Bool
  /-- Nennbetrag. -/
  nennbetrag : Bool
  /-- Gattung oder Wertpapierkennnummer. -/
  gattung : Bool
  /-- Zeitpunkt oder Zeitraum. -/
  zeitpunkt : Bool
  deriving DecidableEq, Repr

/-- **§ 10a Abs 2:** Die Liste der fehlenden Pflichtangaben. `hatNennbetrag`: Haben die Aktien einen Nennbetrag? `mehrereGattungen`: Bestehen mehrere
    Aktiengattungen?
    * @key p10a/abs2/satz1
    * @key p10a/abs2/z1
    * @key p10a/abs2/z2
    * @key p10a/abs2/z3
    * @key p10a/abs2/z4
    * @key p10a/abs2/z5 -/
def fehlendeAngaben10a (tag : Datum) (person : Person10a) (hatNennbetrag mehrereGattungen : Bool) (d : Depotbestaetigung10a) :
    Option (List Angabe10a) :=
  seit fassung10aAlt tag
    ((if d.ausstellerAngegeben then [] else [.aussteller]) ++
    (if d.aktionaerNameUndAnschrift then [] else [.aktionaer]) ++
    (if person = .natuerlich && !d.geburtsdatum then [.geburtsdatum] else []) ++
    (if person = .juristisch true && !d.registerUndNummer then [.registerUndNummer] else []) ++
    (if d.depot then [] else [.depot]) ++ (if d.anzahl then [] else [.anzahl]) ++
    (if hatNennbetrag && !d.nennbetrag then [.nennbetrag] else []) ++
    (if mehrereGattungen && !d.gattung then [.gattung] else []) ++ (if d.zeitpunkt then [] else [.zeitpunkt]))

/-- **§ 10a Abs 2 Schlussteil:** Soll die gegenwärtige Aktionärseigenschaft bewiesen werden, darf die Bestätigung bei der Vorlage nicht älter als
    sieben Tage sein; die Satzung kann den Zeitraum verkürzen (`satzungTage`), wenn sie die Annahme über das gesicherte Bankennetz vorsieht. Sonst bleibt
    es bei sieben Tagen. Vorlage vor der Ausstellung oder Ausstellung vor 2000 (keine Tageszählung): `none`.
    * @key p10a/abs2/s1/satz1
    * @key p10a/abs2/s1/satz2 -/
def alterDerDepotbestaetigung10a (tag ausstellung vorlage : Datum) (gegenwaertigerNachweis : Bool) (satzungTage : Option Nat)
    (satzungSiehtBankennetzVor : Bool) : Option Ausgang :=
  if Datum.lt vorlage ausstellung || ausstellung.jahr < 2000 then none
  else
    let hoechstens : Nat := match satzungTage with
      | some n => if satzungSiehtBankennetzVor then min n 7 else 7
      | none => 7
    seit fassung10aAlt tag (if !gegenwaertigerNachweis then .nichtGeregelt
      else notwendigeBedingung (Wertung.ofBool (decide (vorlage.toTag - ausstellung.toTag ≤ hoechstens))))

/-- **§ 10a Abs 3 Satz 1:** Die Bestätigung braucht Schriftform, außer die Satzung lässt Textform genügen. `schriftform` schließt die Textform über das
    gesicherte Bankennetz (§ 13 Abs 3) ein.
    * @key p10a/abs3/satz1 -/
def formDerDepotbestaetigung10a (tag : Datum) (schriftform textform satzungLaesstTextformGenuegen : Bool) : Option Ausgang :=
  seit fassung10aAlt tag (notwendigeBedingung (Wertung.ofBool (schriftform || (textform && satzungLaesstTextformGenuegen))))

/-- **§ 10a Abs 3 Satz 2:** Eine börsennotierte Gesellschaft muss Bestätigungen über das gesicherte Bankennetz jedenfalls entgegennehmen.
    * @key p10a/abs3/satz2 -/
def mussUeberNetzAnnehmen10a (tag : Datum) (boersennotiert : Wertung) (ueberGesichertesNetz : Bool) : Option Ausgang :=
  seit fassung10aAlt tag (folgeWenn (Wertung.und boersennotiert (Wertung.ofBool ueberGesichertesNetz)))

/-- Die Sprache der Bestätigung. -/
inductive Sprache10a where
  /-- Deutsch. -/
  | deutsch
  /-- Englisch. -/
  | englisch
  /-- Eine andere Sprache. -/
  | andere
  deriving DecidableEq, Repr

/-- **§ 10a Abs 4:** Die Gesellschaft muss Bestätigungen auf Deutsch, eine börsennotierte auch auf Englisch annehmen; weitere Sprachen können in
    Satzung oder Einberufung vorgesehen werden (`vorgesehen`).
    * @key p10a/abs4/satz1
    * @key p10a/abs4/satz2 -/
def mussSpracheAnnehmen10a (tag : Datum) (s : Sprache10a) (boersennotiert : Wertung) (vorgesehen : Bool) : Option Ausgang :=
  seit fassung10aAlt tag (match s with
    | .deutsch => .besteht
    | .englisch => folgeWenn (Wertung.oder boersennotiert (Wertung.ofBool vorgesehen))
    | .andere => folgeWenn (Wertung.ofBool vorgesehen))

/-! ## Sätze -/

/-- § 9 Abs 1 und § 10 Abs 1: Nicht börsennotiert, kein MTF, nichts in der Satzung: Namensaktien-Pflicht. -/
theorem namensaktie_regel :
    inhaberaktieZulaessig10 ⟨2026, 12, 24⟩ .nein false false false = some .nein ∧
    namensaktienPflicht9 ⟨2026, 12, 24⟩ .nein = some .besteht ∧
    inhaberaktieZulaessig10 ⟨2026, 12, 24⟩ .nein false false true = some .ja ∧
    inhaberaktieZulaessig10 ⟨2026, 12, 24⟩ .nein true false false = some .nein ∧
    inhaberaktieZulaessig10 ⟨2026, 12, 24⟩ .nein true true false = some .ja ∧
    inhaberaktieZulaessig10 ⟨2026, 12, 24⟩ .ja false false false = some .ja := by decide

/-- § 10 Abs 2: Ohne volle Zahlung nie. -/
theorem inhaberaktie_nur_voll_eingezahlt (w : Wertung) :
    ausgabeInhaberaktie10 ⟨2026, 12, 24⟩ w false = some .ausgeschlossen := by cases w <;> decide

/-- § 10 Abs 3: Grenztage rund um Zulassung 1. März 2024 und Beendigung 1. März 2025. -/
theorem namensregeln_grenztage :
    namensregelnAufInhaberaktien10 ⟨2024, 2, 29⟩ (some ⟨2024, 3, 1⟩) (some ⟨2025, 3, 1⟩) = some .besteht ∧
    namensregelnAufInhaberaktien10 ⟨2024, 3, 1⟩ (some ⟨2024, 3, 1⟩) (some ⟨2025, 3, 1⟩) = some .nichtGeregelt ∧
    namensregelnAufInhaberaktien10 ⟨2026, 3, 1⟩ (some ⟨2024, 3, 1⟩) (some ⟨2025, 3, 1⟩) = some .nichtGeregelt ∧
    namensregelnAufInhaberaktien10 ⟨2026, 3, 2⟩ (some ⟨2024, 3, 1⟩) (some ⟨2025, 3, 1⟩) = some .besteht ∧
    namensregelnAufInhaberaktien10 ⟨2026, 3, 2⟩ none none = some .besteht ∧
    namensregelnAufInhaberaktien10 ⟨2026, 3, 2⟩ (some ⟨2025, 3, 1⟩) (some ⟨2024, 3, 1⟩) = none ∧
    namensregelnAufInhaberaktien10 ⟨2018, 12, 31⟩ none none = none := by decide

/-- § 9 Abs 3: Ohne Sammelurkunden-Anspruch braucht es die Zustimmung, außer börsennotiert. -/
theorem verbriefung_ausschluss :
    aenderungVerbriefung9 ⟨2026, 12, 24⟩ true .nein [⟨false, false⟩] = some .ausgeschlossen ∧
    aenderungVerbriefung9 ⟨2026, 12, 24⟩ true .nein [⟨false, true⟩, ⟨true, false⟩] = some .nichtGeregelt ∧
    aenderungVerbriefung9 ⟨2026, 12, 24⟩ true .ja [⟨false, false⟩] = some .nichtGeregelt ∧
    aenderungVerbriefung9 ⟨2026, 12, 24⟩ false .ja [] = some .ausgeschlossen := by decide

/-- § 10a Abs 2: Sieben Tage zulässig, acht nicht; die Verkürzung wirkt nur mit Bankennetz; eine Verlängerung nie. -/
theorem sieben_tage :
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 1⟩ ⟨2026, 12, 8⟩ true none false = some .nichtGeregelt ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ true none false = some .ausgeschlossen ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 1⟩ ⟨2026, 12, 7⟩ true (some 3) true = some .ausgeschlossen ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 1⟩ ⟨2026, 12, 7⟩ true (some 3) false = some .nichtGeregelt ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ true (some 30) true = some .ausgeschlossen ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 1⟩ ⟨2026, 12, 24⟩ false none false = some .nichtGeregelt ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 8⟩ ⟨2026, 12, 1⟩ true none false = none ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨1999, 12, 31⟩ ⟨2026, 12, 1⟩ true none false = none := by decide +kernel

/-- § 10a Abs 1: Vor dem 30. Juni 2026 keine Wertpapierfirma, seither schon. -/
theorem aussteller_fassungen :
    ausstellerZulaessig10a ⟨2026, 6, 29⟩ (.wertpapierfirma .ewr) = some .ausgeschlossen ∧
    ausstellerZulaessig10a ⟨2026, 6, 30⟩ (.wertpapierfirma .ewr) = some .besteht ∧
    ausstellerZulaessig10a ⟨2026, 6, 30⟩ (.wertpapierfirma .oecdVollmitglied) = some .ausgeschlossen ∧
    ausstellerZulaessig10a ⟨2026, 6, 30⟩ (.kreditinstitut .oecdVollmitglied) = some .besteht ∧
    ausstellerZulaessig10a ⟨2026, 6, 30⟩ (.kreditinstitut .sonst) = some .ausgeschlossen ∧
    ausstellerZulaessig10a ⟨2026, 6, 30⟩ (.weitereStelle true .offen) = some .offen ∧
    ausstellerZulaessig10a ⟨2026, 6, 30⟩ (.weitereStelle false .ja) = some .ausgeschlossen ∧
    ausstellerZulaessig10a ⟨2013, 12, 31⟩ (.kreditinstitut .ewr) = none := by decide

/-- § 10a Abs 2: Eine juristische Person ohne Registerführung braucht keine Registerangabe. -/
theorem depotangaben10a_beispiele :
    fehlendeAngaben10a ⟨2026, 12, 24⟩ (.juristisch false) false false ⟨true, true, false, false, true, true, false, false, true⟩ = some [] ∧
    fehlendeAngaben10a ⟨2026, 12, 24⟩ (.juristisch true) true true ⟨true, true, false, false, true, true, false, false, true⟩
      = some [.registerUndNummer, .nennbetrag, .gattung] ∧
    fehlendeAngaben10a ⟨2026, 12, 24⟩ .natuerlich false false ⟨false, false, false, false, false, false, false, false, false⟩
      = some [.aussteller, .aktionaer, .geburtsdatum, .depot, .anzahl, .zeitpunkt] := by decide

/-- § 9 Abs 2, § 10 Abs 2 und 4, § 10a Abs 3 und 4: Beispiele. -/
theorem inhaberaktien_beispiele :
    teilleistungenAngeben9 ⟨2026, 12, 24⟩ true true = some .besteht ∧ teilleistungenAngeben9 ⟨2026, 12, 24⟩ true false = some .nichtGeregelt ∧
    sammelurkundenPflichtErfuellt10 ⟨2026, 12, 24⟩ true true false = some .ausgeschlossen ∧
    sammelurkundenPflichtErfuellt10 ⟨2026, 12, 24⟩ true false true = some .ausgeschlossen ∧
    sammelurkundenPflichtErfuellt10 ⟨2026, 12, 24⟩ true true true = some .nichtGeregelt ∧
    sammelurkundenPflichtErfuellt10 ⟨2026, 12, 24⟩ false false false = some .nichtGeregelt ∧
    umwandlungAufVerlangen10 ⟨2026, 12, 24⟩ true true true .nein false = some .besteht ∧
    umwandlungAufVerlangen10 ⟨2026, 12, 24⟩ true true false .ja true = some .besteht ∧
    umwandlungAufVerlangen10 ⟨2026, 12, 24⟩ true true false .ja false = some .ausgeschlossen ∧
    umwandlungAufVerlangen10 ⟨2026, 12, 24⟩ true true false .nein true = some .nichtGeregelt ∧
    umwandlungAufVerlangen10 ⟨2026, 12, 24⟩ false true true .ja true = some .nichtGeregelt ∧
    umwandlungAufVerlangen10 ⟨2026, 12, 24⟩ true false false .ja true = some .nichtGeregelt ∧
    formDerDepotbestaetigung10a ⟨2026, 12, 24⟩ false true false = some .ausgeschlossen ∧
    formDerDepotbestaetigung10a ⟨2026, 12, 24⟩ false true true = some .nichtGeregelt ∧
    formDerDepotbestaetigung10a ⟨2026, 12, 24⟩ true false false = some .nichtGeregelt ∧
    mussUeberNetzAnnehmen10a ⟨2026, 12, 24⟩ .ja true = some .besteht ∧ mussUeberNetzAnnehmen10a ⟨2026, 12, 24⟩ .nein true = some .nichtGeregelt ∧
    mussSpracheAnnehmen10a ⟨2026, 12, 24⟩ .englisch .nein false = some .nichtGeregelt ∧
    mussSpracheAnnehmen10a ⟨2026, 12, 24⟩ .englisch .ja false = some .besteht ∧
    mussSpracheAnnehmen10a ⟨2026, 12, 24⟩ .deutsch .nein false = some .besteht ∧
    mussSpracheAnnehmen10a ⟨2026, 12, 24⟩ .andere .ja false = some .nichtGeregelt := by decide

/-- Erster Tag und Vortag der gelesenen Fassungen (§ 10: 2019, § 10a: 2014) und weitere Grenzfälle zu §§ 10 und 10a. -/
theorem stichtage_und_grenzen :
    inhaberaktieZulaessig10 ⟨2019, 1, 1⟩ .ja false false false ≠ none ∧
    inhaberaktieZulaessig10 ⟨2018, 12, 31⟩ .ja false false false = none ∧
    ausgabeInhaberaktie10 ⟨2019, 1, 1⟩ .ja true ≠ none ∧
    ausgabeInhaberaktie10 ⟨2018, 12, 31⟩ .ja true = none ∧
    sammelurkundenPflichtErfuellt10 ⟨2019, 1, 1⟩ true true true ≠ none ∧
    sammelurkundenPflichtErfuellt10 ⟨2018, 12, 31⟩ true true true = none ∧
    namensregelnAufInhaberaktien10 ⟨2019, 1, 1⟩ none none ≠ none ∧
    namensregelnAufInhaberaktien10 ⟨2018, 12, 31⟩ none none = none ∧
    umwandlungAufVerlangen10 ⟨2019, 1, 1⟩ true true true .ja true ≠ none ∧
    umwandlungAufVerlangen10 ⟨2018, 12, 31⟩ true true true .ja true = none ∧
    ausstellerZulaessig10a ⟨2014, 1, 1⟩ (.kreditinstitut .ewr) ≠ none ∧
    ausstellerZulaessig10a ⟨2013, 12, 31⟩ (.kreditinstitut .ewr) = none ∧
    fehlendeAngaben10a ⟨2014, 1, 1⟩ .natuerlich false false ⟨true, true, true, true, true, true, true, true, true⟩ ≠ none ∧
    fehlendeAngaben10a ⟨2013, 12, 31⟩ .natuerlich false false ⟨true, true, true, true, true, true, true, true, true⟩ = none ∧
    alterDerDepotbestaetigung10a ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ true none false ≠ none ∧
    alterDerDepotbestaetigung10a ⟨2013, 12, 31⟩ ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ true none false = none ∧
    formDerDepotbestaetigung10a ⟨2014, 1, 1⟩ true false false ≠ none ∧
    formDerDepotbestaetigung10a ⟨2013, 12, 31⟩ true false false = none ∧
    mussUeberNetzAnnehmen10a ⟨2014, 1, 1⟩ .ja true ≠ none ∧
    mussUeberNetzAnnehmen10a ⟨2013, 12, 31⟩ .ja true = none ∧
    mussSpracheAnnehmen10a ⟨2014, 1, 1⟩ .deutsch .nein false ≠ none ∧
    mussSpracheAnnehmen10a ⟨2013, 12, 31⟩ .deutsch .nein false = none ∧
    namensregelnAufInhaberaktien10 ⟨2024, 2, 29⟩ (some ⟨2024, 3, 1⟩) none = some .besteht ∧
    namensregelnAufInhaberaktien10 ⟨2024, 3, 1⟩ (some ⟨2024, 3, 1⟩) none = some .nichtGeregelt ∧
    namensregelnAufInhaberaktien10 ⟨2026, 12, 24⟩ (some ⟨2024, 3, 1⟩) (some ⟨2024, 3, 1⟩) = some .besteht ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2000, 1, 1⟩ ⟨2026, 12, 1⟩ true none false = some .ausgeschlossen ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ true none false = some .nichtGeregelt ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 1⟩ ⟨2026, 12, 8⟩ true (some 7) true = some .nichtGeregelt ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 1⟩ ⟨2026, 12, 8⟩ true (some 3) false = some .nichtGeregelt ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ true (some 3) false = some .ausgeschlossen := by decide +kernel

/-- § 10 Abs 4 und Abs 2 Satz 1 widersprechen einander nie: Wo die Ausgabe als Inhaberaktie ausgeschlossen ist, kommt keine Umwandlung in eine solche
    heraus. -/
theorem umwandlung_und_ausgabe (tag : Datum) (w : Wertung) (voll : Bool) :
    ¬ (umwandlungAufVerlangen10 tag true true false w voll = some .besteht ∧ ausgabeInhaberaktie10 tag w voll = some .ausgeschlossen) := by
  unfold umwandlungAufVerlangen10 ausgabeInhaberaktie10 AustrianLawLean.AktG.GruenderFirma.seit
  cases Datum.lt tag fassung10 <;> cases w <;> cases voll <;> decide

/-- § 262 Abs 28: Grenztage 31. Dezember 2013 und 1. Jänner 2014; eine zulässige Inhaberaktie bleibt eine, ein Zwischenschein gilt immer als Namensaktie. -/
theorem alte_inhaberaktie_grenztage :
    giltAlsNamensaktie262 ⟨2013, 12, 31⟩ false true .nein = none ∧
    giltAlsNamensaktie262 ⟨2014, 1, 1⟩ false true .nein = some .besteht ∧
    giltAlsNamensaktie262 ⟨2026, 12, 24⟩ false true .ja = some .nichtGeregelt ∧
    giltAlsNamensaktie262 ⟨2026, 12, 24⟩ false true .offen = some .offen ∧
    giltAlsNamensaktie262 ⟨2026, 12, 24⟩ true false .ja = some .besteht ∧
    giltAlsNamensaktie262 ⟨2026, 12, 24⟩ false false .nein = some .nichtGeregelt ∧
    umtauschAnspruch262 ⟨2013, 12, 31⟩ true false true .nein = none ∧
    umtauschAnspruch262 ⟨2014, 1, 1⟩ true false true .nein = some .besteht ∧
    umtauschAnspruch262 ⟨2026, 12, 24⟩ false false true .nein = some .nichtGeregelt ∧
    umtauschAnspruch262 ⟨2026, 12, 24⟩ true true false .ja = some .besteht ∧
    umtauschAnspruch262 ⟨2026, 12, 24⟩ true false true .ja = some .nichtGeregelt := by decide +kernel

/-- § 262 Abs 33: Grenztage 30. September und 1. Oktober 2014. -/
theorem alte_urkunden_kraftlos :
    urkundeKraftlos262 ⟨2014, 9, 30⟩ .ja = some .nichtGeregelt ∧
    urkundeKraftlos262 ⟨2014, 10, 1⟩ .ja = some .besteht ∧
    urkundeKraftlos262 ⟨2026, 12, 24⟩ .nein = some .nichtGeregelt ∧
    urkundeKraftlos262 ⟨2026, 12, 24⟩ .offen = some .offen ∧
    urkundeKraftlos262 ⟨2013, 12, 31⟩ .ja = none ∧
    urkundeKraftlos262 ⟨2014, 1, 1⟩ .ja = some .nichtGeregelt := by decide +kernel

end AustrianLawLean.AktG.Inhaberaktien
