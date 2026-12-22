import AustrianLawLean.BTVG.Ratenplan
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bauträgervertrag: Sicherung des Erwerbers, schuldrechtlich, grundbücherlich, pfandrechtlich (§§ 7 bis 9 und 11 BTVG)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0. Bauträgervertragsgesetz (BTVG, Gesetzesnummer `10003474`):
§ 7 (`NOR40097184`) ab 1. 7. 2008, § 8 (`NOR40097186`) ab 1. 7. 2008, § 9 (`NOR40119940`) ab 1. 8. 2010, § 11 (`NOR12039325`).

Diese Module rechnen das Recht für Bauträgerverträge, die nach dem 30. Juni 2008 abgeschlossen werden (§ 18 Abs 6 BTVG; ob ein Vertrag so
einzuordnen ist, entscheidet `BTVG.Uebergang.regime`). Die Höchstbeträge nach Ratenplan (§ 9 Abs 4, § 10) stehen in `BTVG.Ratenplan`.

Zitate:
* **§ 7 Abs 1 BTVG:** „Der Bauträger hat den Erwerber gegen den Verlust der von diesem auf Grund des Bauträgervertrags geleisteten Zahlungen (§ 1 Abs. 1) mit Ausnahme seiner Zahlungen für Abgaben und Steuern sowie für die Kosten der Vertragserrichtung und -abwicklung zu sichern.“
* **§ 7 Abs 2 BTVG:** „Die Sicherung kann entweder durch schuldrechtliche Sicherung (§ 8), durch grundbücherliche Sicherstellung des Rechtserwerbs auf der zu bebauenden Liegenschaft in Verbindung mit der Zahlung nach Ratenplan (§§ 9 und 10) oder durch pfandrechtliche Sicherung (§ 11) erfolgen.“
* **§ 7 Abs 3 BTVG:** „Soweit der Sicherungszweck dadurch nicht beeinträchtigt wird, können die in diesem Bundesgesetz vorgesehenen Sicherungen auch nebeneinander eingesetzt oder nachträglich einvernehmlich ausgetauscht werden.“
* **§ 7 Abs 4 BTVG:** „Ansprüche des Bauträgers und eines Dritten gemäß § 2 Abs. 4 werden erst fällig, wenn und soweit die in diesem Bundesgesetz vorgesehenen Sicherungen des Erwerbers vorliegen.“
* **§ 7 Abs 5 BTVG:** „Die Sicherungspflicht des Bauträgers endet mit der tatsächlichen Übergabe des fertiggestellten eigentlichen Vertragsgegenstandes und der Sicherung der Erlangung der vereinbarten Rechtsstellung.“
* **§ 7 Abs 6 Satz 1 BTVG:** „Die Sicherungspflicht (Abs. 1 bis 5) ist außer durch die Einhaltung der §§ 8 bis 14 auch erfüllt, wenn“
* **§ 7 Abs 6 Z 1 BTVG:** „eine inländische Gebietskörperschaft Bauträger ist;“
* **§ 7 Abs 6 Z 2 BTVG:** „Zahlungen des Erwerbers auf ein bei einem Kreditinstitut (§ 8 Abs. 3) treuhändig für Rechnung des Erwerbers geführtes Konto des Bauträgers entrichtet werden und mit dem Kreditinstitut zugunsten des Erwerbers vereinbart ist, dass der Bauträger über diese Zahlungen und die angewachsenen Zinsen erst nach der tatsächlichen Übergabe des fertiggestellten eigentlichen Vertragsgegenstandes und der Sicherung der Erlangung der vereinbarten Rechtsstellung verfügen kann, oder“
* **§ 7 Abs 6 Z 3 Satz 1 BTVG:** „eine inländische Gebietskörperschaft eine Förderung aus öffentlichen Mitteln gewährt, der Vertrag den Erwerb eines Bestand- oder sonstigen Nutzungsrechts vorsieht und“
* **§ 7 Abs 6 Z 3 lit a BTVG:** „der Abschluss des Bauträgervertrags erst nach Vorliegen einer rechtskräftigen Baubewilligung und der schriftlichen Zusicherung der Förderung erfolgt,“
* **§ 7 Abs 6 Z 3 lit b BTVG:** „die Finanzierung der gesamten Herstellungskosten des Bauvorhabens – insbesondere der Baukosten und sonstiger Kosten, die nach dem Finanzierungsplan der Gebietskörperschaft der Förderungszusage zugrunde liegen – gesichert und gewährleistet ist, dass außer der Sicherstellung der Finanzierungsmittel nach dem Finanzierungsplan keine weiteren geldwerten Lasten vor Ende der Sicherstellungspflicht ohne Zustimmung der Gebietskörperschaft oder des Erwerbers verbüchert sind oder werden,“
* **§ 7 Abs 6 Z 3 lit c BTVG:** „der Abschlussprüfer oder ein Revisionsverband bzw. der Revisor des Bauträgers bis zu dem vereinbarten Bezugstermin jährlich eine Bescheinigung für das oder mehrere Bauvorhaben ausstellt, dass für den fristgerecht erstellten Jahresabschluss ein uneingeschränkter Bestätigungsvermerk erteilt wurde und allfällige Rückforderungsansprüche der Erwerber aufgrund der sich aus der geprüften Bilanz ergebenden Eigenkapitalausstattung des Bauträgers ausreichend gedeckt werden können,“
* **§ 7 Abs 6 Z 3 lit d BTVG:** „die über Begehren des Bauträgers auszustellende Bescheinigung gemäß lit. c vom Bauträger der fördernden Gebietskörperschaft vorgelegt wird, sowie“
* **§ 7 Abs 6 Z 3 lit e BTVG:** „im Fall einer gemeinnützigen Bauvereinigung der Revisionsverband bzw. der Revisor die Bescheinigung gemäß lit. c auch dem nach dem Sitz der Bauvereinigung zuständigen Amt der Landesregierung als Aufsichtsbehörde übermittelt, wobei unter sinngemäßer Anwendung der §§ 28 Abs. 8 und 29 Abs. 6 Wohnungsgemeinnützigkeitsgesetz für jedermann die Einsichtnahme in diese Bescheinigung zu gewährleisten ist.“
* **§ 7 Abs 7 BTVG:** „Der Abschlussprüfer oder ein Revisionsverband bzw. der Revisor haftet im Rahmen und in Anwendung des § 275 Abs. 2 Unternehmensgesetzbuch dem Erwerber unmittelbar für die Richtigkeit der Bescheinigung gemäß Abs. 6 Z 3 lit. c.“
* **§ 8 Abs 1 Satz 1 BTVG:** „Allfällige Rückforderungsansprüche des Erwerbers können durch eine ihm eingeräumte Garantie oder eine geeignete Versicherung gesichert werden.“
* **§ 8 Abs 1 Satz 2 BTVG:** „Die Sicherungspflicht erstreckt sich auch auf nicht länger als drei Jahre rückständige Zinsen bis zu der in § 14 Abs. 1 genannten Höhe.“
* **§ 8 Abs 1 Satz 3 BTVG:** „Eine Einschränkung der Sicherung auf noch nicht erbrachte Bauleistungen ist ohne entsprechende sonstige Sicherung unwirksam.“
* **§ 8 Abs 2 BTVG:** „Die in Abs. 1 genannten Sicherheiten können durch eine der Höhe nach begrenzte Fertigstellungsgarantie ersetzt werden, die jedenfalls die Rückforderungsansprüche einschließt.“
* **§ 8 Abs 3 BTVG:** „Garanten müssen Kreditinstitute oder Versicherungsunternehmen, die zur Geschäftsausübung im Inland berechtigt sind, oder inländische Gebietskörperschaften sein.“
* **§ 8 Abs 4 BTVG:** „Ein dem Bauträger vertraglich zugestandenes Verfügungsrecht über die dem Erwerber eingeräumte Sicherheit ist unwirksam.“
* **§ 8 Abs 5 Satz 1 BTVG:** „Leistungen aus einer Garantie oder Versicherung können nur von der Entrichtung der Zahlungen des Erwerbers auf das in dieser Sicherheit genannte Konto abhängig gemacht werden.“
* **§ 8 Abs 5 Satz 2 BTVG:** „Die Inanspruchnahme einer solchen Sicherheit durch den Erwerber gilt jedenfalls als Auflösung des Vertrags.“
* **§ 8 Abs 5 Satz 3 BTVG:** „Leistungen aus einer solchen Sicherheit werden spätestens mit der Löschung der zugunsten des Erwerbers erfolgten Grundbuchseintragungen fällig.“
* **§ 9 Abs 1 BTVG:** „Der Erwerber aus einem Bauträgervertrag über den Erwerb des Eigentums, des Wohnungseigentums oder des Baurechts kann auch durch eine ausreichende bücherliche Sicherstellung des Rechtserwerbs auf der zu bebauenden Liegenschaft in Verbindung mit der Zahlung nach Ratenplan (§ 10) gesichert werden.“
* **§ 9 Abs 2 BTVG:** „Bei einem Bauträgervertrag über den Erwerb von Wohnungseigentum stellt die Anmerkung der Einräumung von Wohnungseigentum gemäß § 40 Abs. 2 WEG 2002 eine ausreichende bücherliche Sicherstellung des Erwerbers dar.“
* **§ 9 Abs 3 Satz 1 BTVG:** „Sofern nicht etwas anderes vereinbart worden ist (§ 4 Abs. 1 Z 6), muss weiter die Lastenfreiheit der Liegenschaft hergestellt oder die künftige Lastenfreiheit gesichert sein.“
* **§ 9 Abs 3 Satz 2 BTVG:** „Zwischen dem Hypothekargläubiger und dem Bauträger muss zugunsten des Erwerbers vereinbart sein, dass die Liegenschaft oder der Anteil des Erwerbers freigestellt wird.“
* **§ 9 Abs 3 Satz 3 BTVG:** „Davon können nur jene Teile des Preises ausgenommen werden, die der Erwerber trotz Fälligkeit noch nicht entrichtet hat.“
* **§ 11 Abs 1 Satz 1 BTVG:** „Allfällige Rückforderungsansprüche des Erwerbers können auch durch ein ausreichende Deckung bietendes Pfandrecht auf einer Liegenschaft gesichert werden.“
* **§ 11 Abs 1 Satz 2 BTVG:** „Die Sicherungspflicht erstreckt sich auch auf nicht länger als drei Jahre rückständige Zinsen in der in § 14 Abs. 1 genannten Höhe.“
* **§ 11 Abs 2 Satz 1 BTVG:** „Allfällige Rückforderungsansprüche mehrerer Erwerber können auch durch ein Pfandrecht zugunsten des Treuhänders gesichert werden.“
* **§ 11 Abs 2 Satz 2 BTVG:** „Zur Verfügung über ein solches Pfandrecht und zu seiner Verwertung ist allein der Treuhänder berechtigt.“
* **§ 11 Abs 3 BTVG:** „Das Pfandrecht nach Abs. 1 und 2 kann auch auf einen Höchstbetrag lauten, bis zu dem die Deckung reichen soll.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. § 9 Abs 4 ist in `BTVG.Ratenplan` zitiert.

## Rechtsprechung

Abgefragt: OGH (`Justiz`) zu `BTVG §7` (5 Treffer), `§8` (1), `§9` (8) und `§11` (0 Treffer; das heißt nur, dass unter dieser Norm nichts
verzeichnet ist), je höchstens zehn gespeichert, 22. 12. 2026. VwGH und VfGH (22. 12. 2026): keine Rechtssätze zum Suchwort ‚BTVG‘ und
zur Norm `BTVG §7`; Entscheidungstexte zum Suchwort ‚BTVG‘: VfGH 0, VwGH 9 (eine mit BTVG-Normen, Ra 2018/04/0175 zu § 2; die
übrigen nicht gelesen).

* **OGH RS0134870** (10 Ob 29/24y, ECLI:AT:OGH0002:2024:RS0134870): »Das Optionsentgelt ist nach § 7 Abs 1 BTVG zu sichern und diese
  Sicherungspflicht endet bis zur Sicherung der Erlangung der vereinbarten Rechtsstellung auch nicht.« Zu § 7 Abs 1 und 5: Ein Optionsentgelt
  ist eine Zahlung im Sinn des Abs 1 (Satz `zuSichern`); der zweite Halbsatz passt zu `sicherungspflichtBeendet`.
* **OGH RS0119706** (8 Ob 113/04g, ECLI:AT:OGH0002:2005:RS0119706): »Gewährleistungsansprüche sind nicht Gegenstand der
  Sicherungspflicht.« § 7 Abs 1 sichert Zahlungen; das Modell führt Gewährleistung nicht als gesicherten Betrag.
* **OGH RS0119103** (8 Ob 42/04s, ECLI:AT:OGH0002:2004:RS0119103): »Bei dem Sicherungsmodell nach § 8 BTVG sind die Rückforderungsansprüche
  des Erwerbers gesichert, während beim grundbücherlichen Sicherstellungsmodell nach § 9 BTVG nicht der Rückforderungsanspruch des Erwerbers,
  sondern das besondere Interesse des Erwerbers an dem Erwerb einer bestimmten Wohnung gesichert ist.« Erklärt den Unterschied zwischen `garantieTauglich`
  und `grundbuchSicherungVerwirklicht`.
* **OGH RS0132311** (6 Ob 173/18m, ECLI:AT:OGH0002:2018:RS0132311): »Fehlt es auch nur an einer einzigen Voraussetzung, so ist das
  grundbücherliche Sicherungsmodell nicht verwirklicht, alle Zahlungen des Erwerbers werden nicht fällig.« Der Rechtssatz nennt Ratenplan,
  behördliche Genehmigungen, Titelurkunde und Lastenfreiheit neben der Anmerkung (`grundbuchSicherungVerwirklicht`).
* **OGH RS0134750** (4 Ob 158/23y, ECLI:AT:OGH0002:2024:RS0134750): »Die Freistellungsvereinbarung muss schon vor der Weiterleitung der ersten
  Zahlung an den Bauträger bzw die Bank vorliegen.« Eingabe `lastenfreiheit` (§ 9 Abs 3) zum Zeitpunkt der Weiterleitung.
* **OGH RS0134749** (4 Ob 158/23y, ECLI:AT:OGH0002:2024:RS0134749): »Eine Freistellungsverpflichtung, die schon ihrem Wortlaut nach die nach
  Ratenplan noch nicht fälligen Beträge von der Freistellung ausnimmt, ist unzureichend.« Satz `ausnahme_von_nicht_faelligem`.
* **OGH RS0132312** (6 Ob 173/18m, ECLI:AT:OGH0002:2018:RS0132312): »Der Treuhänder darf Zahlungen unter anderem erst dann weiterleiten, wenn eine
  durchsetzbare Freistellungsverpflichtung des Hypothekargläubigers (der finanzierenden Bank) vorliegt« (Pflicht des Treuhänders vor der
  Weiterleitung; sie und die Einzelheiten der Löschungserklärungen sind nicht modelliert).
* **OGH RS0127718** (1 Ob 11/12t, ECLI:AT:OGH0002:2012:RS0127718): »Auch die Zusage der Einräumung von Wohnungseigentum zu Gunsten schlichter
  Miteigentümer ist als tauglicher Gegenstand für eine Anmerkung nach § 40 Abs 2 WEG 2002 zu sehen« (siehe `WEG.BewerberGrundbuch`).
* **OGH RS0119704** (8 Ob 113/04g, ECLI:AT:OGH0002:2005:RS0119704): »Für die Fälligkeit im Sinne des § 10 Abs 3 BTVG ist das Vorliegen einer
  Baubewilligung nicht erforderlich.« Zu § 10, in `BTVG.Ratenplan` verwertet; zu einer früheren Fassung ergangen.
* **OGH RS0119104** (8 Ob 42/04s, ECLI:AT:OGH0002:2004:RS0119104, zu einer früheren Fassung): »Die Unterlassung der Belehrung über andere
  Sicherungsmöglichkeiten als die grundbücherliche Sicherung nach § 9 BTVG ist nur dann für den durch die Insolvenz des Bauträgers
  entstandenen Schaden kausal, wenn der Erwerber« anders entschieden oder erfolgreich auf einer anderen Sicherung beharrt hätte. Betrifft die
  Kausalität eines Schadenersatzanspruchs gegen den Treuhänder; nicht modelliert.

## Befunde

* **§ 7 Abs 4 rechnet nach Teilbeträgen** (`faelligNachSicherung`): „wenn und soweit“. Deckt eine Sicherung nur einen Teil, wird nur dieser
  Teil fällig; ohne Sicherung nichts (wie `BTVG.Ratenplan.pruefen`, `ohne_sicherung_passt_zum_ratenplan`).
* **§ 7 Abs 6 Z 3 verlangt alle fünf Voraussetzungen** (lit e nur bei gemeinnützigen Bauvereinigungen), und gilt nur für den Erwerb eines
  Bestand- oder sonstigen Nutzungsrechts.
* **Die Anmerkung nach § 40 Abs 2 WEG 2002 allein genügt nicht** (`anmerkung_allein_genuegt_nicht`, RS0132311).

## Lesarten

* **§ 9 Abs 3:** Satz 1 lässt nur die vereinbarten Lasten (§ 4 Abs 1 Z 6) weg, Satz 2 (Freistellungsvereinbarung) verlangt er unabhängig
  davon. Gibt es keinen Hypothekargläubiger, sagt Satz 2 nichts: Das Ergebnis ist dann `offen`, nie `ja`.
* **§ 7 Abs 6:** Die Zahlen 1 bis 3 sind alternativ („oder“); erfüllt eine, ist die Sicherungspflicht erfüllt. Ist keine erfüllt, sagt Abs 6
  nichts darüber, ob §§ 8 bis 14 eingehalten sind.
* **§ 8 Abs 1 Satz 3:** Unwirksam ist die Einschränkung nur „ohne entsprechende sonstige Sicherung“; liegt eine vor, sagt der Satz nichts über
  die Wirksamkeit (`none`).

## Mutationstest

`tools/mutiere.py`, `-j 1`, 22. Dezember 2026, nach der Behebung der Review-Befunde nur die dabei geänderten Definitionen: `faelligNachSicherung`, `prueferHaftetUnmittelbar`, `lastenfreiheitGesichert`, `grundbuchSicherungVerwirklicht`: 20 gültige Mutanten, alle getötet.

## Nicht modelliert

* Welche Versicherung „geeignet“ ist, ob eine Deckung „ausreichend“ ist und ob eine Kombination den Sicherungszweck beeinträchtigt: Wertungen
  (Eingaben).
* Die grundbuchsrechtlichen Voraussetzungen der Anmerkung (`WEG.BewerberGrundbuch`), die Höhe der Zinsen in Euro.
* Der Haftungsrahmen des § 7 Abs 7 (§ 275 Abs 2 UGB: Verschulden, Höchstbeträge).
* Die Vorfassungen der §§ 7, 8 und 9 für Verträge bis 30. Juni 2008 (`BTVG.Uebergang`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 9 Abs 1 bis 3, 11 BTVG, OGH RS0132311, RS0134749 | `zuSichern_ohne_abgaben`, `teilweise_sicherung`, `ausnahme_z3_alle_litera`, `ohne_freistellung_nie_ja`, `anmerkung_allein_genuegt_nicht`, `ausnahme_von_nicht_faelligem`

namespace AustrianLawLean.BTVG.Sicherung

open Grundlagen.Wertung (Wertung)
open BTVG.Ratenplan (Plan Abschnitt)

/-! ## Umfang, Arten und Ende der Sicherungspflicht (§ 7) -/

/-- § 7 Abs 1: Gesichert werden die auf Grund des Vertrags geleisteten Zahlungen „mit Ausnahme“ der Zahlungen für Abgaben und Steuern
    sowie für die Kosten der Vertragserrichtung und -abwicklung. `gesamtCent`: alle Zahlungen, darin enthalten `abgabenCent` und
    vertragskostenCent; `none`: die Ausnahmen sind größer als die Summe (die Eingaben passen nicht zusammen).
    @key p7/abs1 -/
def zuSichern (gesamtCent abgabenCent vertragskostenCent : Nat) : Option Nat :=
  if abgabenCent + vertragskostenCent ≤ gesamtCent then some (gesamtCent - abgabenCent - vertragskostenCent) else none

/-- § 7 Abs 1: Bei 100 000 € Zahlungen, davon 3 500 € Abgaben und 2 000 € Vertragskosten, sind 94 500 € zu sichern; mehr Ausnahmen als
    Zahlungen gibt es nicht. -/
theorem zuSichern_ohne_abgaben :
    zuSichern 10000000 350000 200000 = some 9450000 ∧ zuSichern 10000000 0 0 = some 10000000 ∧
    zuSichern 100 60 50 = none := by decide

/-- § 7 Abs 1: Decken Abgaben und Vertragskosten die Zahlungen genau, ist der zu sichernde Betrag null. -/
theorem zuSichern_grenze : zuSichern 100 60 40 = some 0 ∧ zuSichern 100 60 41 = none := by decide

/-- § 7 Abs 2: die drei Arten der Sicherung. -/
inductive Art where
  /-- Schuldrechtlich (§ 8). -/
  | schuldrechtlich
  /-- Grundbücherliche Sicherstellung mit Ratenplan (§§ 9 und 10). -/
  | grundbuecherlich
  /-- Pfandrechtlich (§ 11). -/
  | pfandrechtlich
  deriving DecidableEq, Repr

/-- § 7 Abs 3: Nebeneinander oder ausgetauscht werden dürfen Sicherungen, soweit „der Sicherungszweck dadurch nicht beeinträchtigt
    wird“; Austausch nur einvernehmlich. `gleichzeitig`: nebeneinander (sonst Austausch), einvernehmlich: nur beim Austausch bedeutsam.
    @key p7/abs2
    @key p7/abs3 -/
def wechselZulaessig (gleichzeitig einvernehmlich : Bool) (zweckBeeintraechtigt : Wertung) : Wertung :=
  if gleichzeitig || einvernehmlich then zweckBeeintraechtigt.nicht else .nein

/-- § 7 Abs 3: Nebeneinander braucht es kein Einvernehmen, beim Austausch schon; eine Beeinträchtigung schließt beides aus, eine offene
    Wertung bleibt offen. -/
theorem wechsel_ausgaenge :
    wechselZulaessig true false .nein = .ja ∧ wechselZulaessig false false .nein = .nein ∧
    wechselZulaessig false true .nein = .ja ∧ wechselZulaessig true true .ja = .nein ∧
    wechselZulaessig false true .offen = .offen := by decide

/-- § 7 Abs 4: „wenn und soweit“ die Sicherungen vorliegen: fällig wird höchstens der gesicherte Teil des Anspruchs; bei einem
    Wohnungseigentumsobjekt ohne Anmerkung nach § 40 Abs 2 WEG 2002 nichts (`BTVG.Ratenplan.wegSperrt`, § 37 Abs 1 WEG 2002).
    `wohnungseigentumAnmerkung`: wie in `BTVG.Ratenplan.Stand`.
    @key p7/abs4 -/
def faelligNachSicherung (anspruchCent gesichertCent : Nat) (wohnungseigentumAnmerkung : Option Bool) : Nat :=
  if BTVG.Ratenplan.wegSperrt wohnungseigentumAnmerkung then 0 else min anspruchCent gesichertCent

/-- § 7 Abs 4: Bei 60 000 € Anspruch und 40 000 € Sicherung werden 40 000 € fällig, ohne Sicherung nichts, mit voller Sicherung alles;
    ohne Anmerkung bei Wohnungseigentum nichts. -/
theorem teilweise_sicherung :
    faelligNachSicherung 6000000 4000000 none = 4000000 ∧ faelligNachSicherung 6000000 0 none = 0 ∧
    faelligNachSicherung 6000000 9000000 (some true) = 6000000 ∧ faelligNachSicherung 6000000 9000000 (some false) = 0 := by decide

/-- § 7 Abs 4 und `BTVG.Ratenplan.pruefen`: Ohne jede Sicherung ist nichts fällig und jede Zahlung über null überschritten. -/
theorem ohne_sicherung_passt_zum_ratenplan (s : BTVG.Ratenplan.Stand) (h : s.sicherungLiegtVor = false) (hz : 0 < s.gezahltCent) :
    BTVG.Ratenplan.pruefen s = .ueberschritten ∧
    faelligNachSicherung s.gezahltCent 0 s.wohnungseigentumAnmerkung = 0 := by
  have : s.gezahltCent ≠ 0 := by omega
  simp [BTVG.Ratenplan.pruefen, h, this, faelligNachSicherung]

/-- § 7 Abs 5: Die Sicherungspflicht endet erst, wenn der fertiggestellte Vertragsgegenstand tatsächlich übergeben und die Erlangung der
    Rechtsstellung gesichert ist.
    @key p7/abs5 -/
def sicherungspflichtBeendet (fertigUebergeben rechtsstellungGesichert : Bool) : Bool :=
  fertigUebergeben && rechtsstellungGesichert

/-- § 7 Abs 5: nur beides zusammen beendet die Pflicht. -/
theorem sicherungspflicht_ende :
    sicherungspflichtBeendet true true = true ∧ sicherungspflichtBeendet true false = false ∧
    sicherungspflichtBeendet false true = false := by decide

/-- § 7 Abs 6 Z 3 lit a bis e: die Voraussetzungen der Förderungsvariante. -/
structure Foerderungsmodell where
  /-- Z 3: eine inländische Gebietskörperschaft gewährt Förderung aus öffentlichen Mitteln. -/
  gefoerdert : Bool
  /-- Z 3: der Vertrag sieht den Erwerb eines Bestand- oder sonstigen Nutzungsrechts vor. -/
  nutzungsrecht : Bool
  /-- lit a: Vertragsabschluss erst nach rechtskräftiger Baubewilligung und schriftlicher Förderungszusicherung. -/
  abschlussNachBewilligungUndZusage : Bool
  /-- lit b: Finanzierung der gesamten Herstellungskosten gesichert, keine weiteren geldwerten Lasten ohne Zustimmung. -/
  finanzierungGesichert : Bool
  /-- lit c: jährliche Bescheinigung mit uneingeschränktem Bestätigungsvermerk und Deckung der Rückforderungen. -/
  bescheinigungJaehrlich : Bool
  /-- lit d: die Bescheinigung wird der fördernden Gebietskörperschaft vorgelegt. -/
  bescheinigungVorgelegt : Bool
  /-- lit e: der Bauträger ist eine gemeinnützige Bauvereinigung. -/
  gemeinnuetzig : Bool
  /-- lit e: die Bescheinigung wird der Aufsichtsbehörde übermittelt (samt Einsichtsrecht). -/
  anAufsichtUebermittelt : Bool
  deriving DecidableEq, Repr

/-- § 7 Abs 6 Z 3: alle Voraussetzungen; lit e nur im Fall einer gemeinnützigen Bauvereinigung.
    @key p7/abs6/z3 -/
def Foerderungsmodell.erfuellt (f : Foerderungsmodell) : Bool :=
  f.gefoerdert && f.nutzungsrecht && f.abschlussNachBewilligungUndZusage && f.finanzierungGesichert && f.bescheinigungJaehrlich &&
  f.bescheinigungVorgelegt && (!f.gemeinnuetzig || f.anAufsichtUebermittelt)

/-- Beispiel: alle Voraussetzungen erfüllt, private Bauträgerin. -/
def musterFoerderung : Foerderungsmodell :=
  { gefoerdert := true, nutzungsrecht := true, abschlussNachBewilligungUndZusage := true, finanzierungGesichert := true,
    bescheinigungJaehrlich := true, bescheinigungVorgelegt := true, gemeinnuetzig := false, anAufsichtUebermittelt := false }

/-- § 7 Abs 6 Z 3: Fällt eine Voraussetzung weg, ist der Tatbestand nicht erfüllt; die Übermittlung an die Aufsicht zählt nur für
    gemeinnützige Bauvereinigungen. -/
theorem ausnahme_z3_alle_litera :
    musterFoerderung.erfuellt = true ∧
    ({ musterFoerderung with gefoerdert := false }).erfuellt = false ∧
    ({ musterFoerderung with nutzungsrecht := false }).erfuellt = false ∧
    ({ musterFoerderung with abschlussNachBewilligungUndZusage := false }).erfuellt = false ∧
    ({ musterFoerderung with finanzierungGesichert := false }).erfuellt = false ∧
    ({ musterFoerderung with bescheinigungJaehrlich := false }).erfuellt = false ∧
    ({ musterFoerderung with bescheinigungVorgelegt := false }).erfuellt = false ∧
    ({ musterFoerderung with gemeinnuetzig := true }).erfuellt = false ∧
    ({ musterFoerderung with gemeinnuetzig := true, anAufsichtUebermittelt := true }).erfuellt = true := by decide

/-- § 7 Abs 6 Z 2: das Konto des Bauträgers bei einem Kreditinstitut (§ 8 Abs 3), treuhändig für den Erwerber, über das der Bauträger erst
    nach Übergabe und gesicherter Rechtsstellung verfügen kann. -/
structure Treuhandkonto where
  /-- Das Konto ist bei einem Kreditinstitut (§ 8 Abs 3) treuhändig für Rechnung des Erwerbers geführt. -/
  treuhaendigBeiKreditinstitut : Bool
  /-- Mit dem Kreditinstitut zugunsten des Erwerbers vereinbarte Verfügungssperre bis Übergabe und gesicherter Rechtsstellung. -/
  verfuegungssperreVereinbart : Bool
  deriving DecidableEq, Repr

/-- § 7 Abs 6 Satz 1 mit Z 1 bis 3: Ist die Sicherungspflicht auch ohne §§ 8 bis 14 erfüllt? bautraegerGebietskoerperschaft: Z 1;
    `konto`: Z 2 (`none`: kein solches Konto); `foerderung`: Z 3. ‚false‘ heißt nur, dass Abs 6 sie nicht erfüllt.
    @key p7/abs6/satz1
    @key p7/abs6/z1
    @key p7/abs6/z2 -/
def erfuelltNachAbs6 (bautraegerGebietskoerperschaft : Bool) (konto : Option Treuhandkonto) (foerderung : Foerderungsmodell) : Bool :=
  bautraegerGebietskoerperschaft ||
  (match konto with
   | some k => k.treuhaendigBeiKreditinstitut && k.verfuegungssperreVereinbart
   | none => false) ||
  foerderung.erfuellt

/-- § 7 Abs 6: jede der drei Zahlen allein genügt; ein Konto ohne Verfügungssperre nicht; ohne Gebietskörperschaft, Konto und Förderung
    bleibt es bei §§ 8 bis 14. -/
theorem abs6_ausgaenge :
    let ohne := { musterFoerderung with gefoerdert := false }
    erfuelltNachAbs6 true none ohne = true ∧ erfuelltNachAbs6 false (some ⟨true, true⟩) ohne = true ∧
    erfuelltNachAbs6 false (some ⟨true, false⟩) ohne = false ∧ erfuelltNachAbs6 false (some ⟨false, true⟩) ohne = false ∧
    erfuelltNachAbs6 false none musterFoerderung = true ∧ erfuelltNachAbs6 false none ohne = false := by decide

/-! ## Haftung für die Bescheinigung (§ 7 Abs 7) -/

/-- § 7 Abs 7: Der Abschlussprüfer, Revisionsverband oder Revisor haftet dem Erwerber unmittelbar für die Richtigkeit der Bescheinigung
    nach Abs 6 Z 3 lit c, „im Rahmen und in Anwendung des § 275 Abs. 2 Unternehmensgesetzbuch“ (Rahmen nicht modelliert). `none`: keine
    solche Bescheinigung oder sie ist richtig, dazu sagt der Absatz nichts; `some w`: Anspruch dem Grunde nach, soweit die Unrichtigkeit
    (`unrichtig`, Wertung) feststeht.
    @key p7/abs7 -/
def prueferHaftetUnmittelbar (bescheinigungLitC : Bool) (unrichtig : Wertung) : Option Wertung :=
  if !bescheinigungLitC then none else
  match unrichtig with
  | .ja => some .ja
  | .offen => some .offen
  | .nein => none

/-- § 7 Abs 7: nur für die Bescheinigung nach lit c und nur bei Unrichtigkeit. -/
theorem pruefer_haftung_ausgaenge :
    prueferHaftetUnmittelbar true .ja = some .ja ∧ prueferHaftetUnmittelbar true .offen = some .offen ∧
    prueferHaftetUnmittelbar true .nein = none ∧ prueferHaftetUnmittelbar false .ja = none := by decide

/-! ## Schuldrechtliche Sicherung (§ 8) -/

/-- § 8 Abs 1 und 2: die Sicherheit. -/
inductive Sicherheitsart where
  /-- Garantie. -/
  | garantie
  /-- „geeignete Versicherung“. -/
  | versicherung
  /-- Der Höhe nach begrenzte Fertigstellungsgarantie (Abs 2). -/
  | fertigstellungsgarantie
  deriving DecidableEq, Repr

/-- § 8 Abs 1 und 2 mit Abs 3 (Garanten: `garantZulaessig`, in `BTVG.Ratenplan` definiert): Taugt die angebotene Sicherheit? Der Garant muss zulässig sein; eine Versicherung muss „geeignet“ sein
    (Wertung); eine Fertigstellungsgarantie muss die Rückforderungsansprüche einschließen. -/
def garantieTauglich (a : Sicherheitsart) (g : Garant) (geeignet : Wertung) (rueckforderungEingeschlossen : Bool) : Wertung :=
  if !garantZulaessig g then .nein else
  match a with
  | .garantie => .ja
  | .versicherung => geeignet
  | .fertigstellungsgarantie => if rueckforderungEingeschlossen then .ja else .nein

/-- § 8 Abs 1 bis 3: Fehlt die Zulässigkeit des Garanten, ist auch bei offener Eignung nichts offen (feststehend schlägt offen).
    @key p8/abs1/satz1
    @key p8/abs2 -/
theorem tauglich_ausgaenge :
    garantieTauglich .garantie .kreditinstitutInland .offen false = .ja ∧
    garantieTauglich .versicherung .versicherungInland .offen false = .offen ∧
    garantieTauglich .versicherung .andere .offen false = .nein ∧
    garantieTauglich .fertigstellungsgarantie .kreditinstitutInland .offen true = .ja ∧
    garantieTauglich .fertigstellungsgarantie .kreditinstitutInland .offen false = .nein := by decide

/-- § 8 Abs 1 Satz 2 und § 11 Abs 1 Satz 2: Die Sicherungspflicht erstreckt sich auf höchstens drei Jahre rückständiger Zinsen (in ganzen
    Jahren gerechnet).
    @key p8/abs1/satz2
    @key p11/abs1/satz2 -/
def gesicherteZinsJahre (rueckstaendigJahre : Nat) : Nat := min rueckstaendigJahre 3

/-- § 8 Abs 1 Satz 2: zwei rückständige Jahre ganz, fünf nur drei. -/
theorem zinsen_hoechstens_drei : gesicherteZinsJahre 2 = 2 ∧ gesicherteZinsJahre 3 = 3 ∧ gesicherteZinsJahre 5 = 3 := by decide

/-- Vertragsklauseln zur Sicherheit, die § 8 begrenzt. -/
inductive Klausel where
  /-- Abs 1 Satz 3: Einschränkung der Sicherung auf noch nicht erbrachte Bauleistungen. -/
  | beschraenkungAufKuenftigeLeistungen
  /-- Abs 4: dem Bauträger zugestandenes Verfügungsrecht über die Sicherheit. -/
  | verfuegungsrechtBautraeger
  /-- Abs 5 Satz 1: Leistung abhängig von einer anderen Bedingung als der Zahlung auf das genannte Konto. -/
  | andereLeistungsbedingung
  deriving DecidableEq, Repr

/-- § 8 Abs 1 Satz 3, Abs 4, Abs 5 Satz 1: Ist die Klausel unwirksam? sonstigeSicherung: liegt eine „entsprechende sonstige Sicherung“
    vor (nur bei der Beschränkung bedeutsam; Wertung). `none`: der Satz sagt nichts (Beschränkung mit sonstiger Sicherung).
    @key p8/abs1/satz3
    @key p8/abs4
    @key p8/abs5/satz1 -/
def klauselUnwirksam (k : Klausel) (sonstigeSicherung : Wertung) : Option Wertung :=
  match k with
  | .beschraenkungAufKuenftigeLeistungen =>
    match sonstigeSicherung with
    | .nein => some .ja
    | .offen => some .offen
    | .ja => none
  | .verfuegungsrechtBautraeger => some .ja
  | .andereLeistungsbedingung => some .ja

/-- § 8: Beschränkung ohne sonstige Sicherung unwirksam, mit ihr nicht geregelt; Verfügungsrecht und andere Bedingungen immer unwirksam. -/
theorem klauseln_ausgaenge :
    klauselUnwirksam .beschraenkungAufKuenftigeLeistungen .nein = some .ja ∧
    klauselUnwirksam .beschraenkungAufKuenftigeLeistungen .ja = none ∧
    klauselUnwirksam .beschraenkungAufKuenftigeLeistungen .offen = some .offen ∧
    klauselUnwirksam .verfuegungsrechtBautraeger .ja = some .ja ∧
    klauselUnwirksam .andereLeistungsbedingung .ja = some .ja := by decide

/-- § 8 Abs 5 Satz 2 und 3: Nimmt der Erwerber die Sicherheit in Anspruch, gilt das „jedenfalls“ als Auflösung des Vertrags (aufgeloest);
    ohne Inanspruchnahme sagt der Satz nichts (`none`).
    @key p8/abs5/satz2 -/
def vertragAufgeloest (inanspruchnahme : Bool) : Option Bool := if inanspruchnahme then some true else none

/-- § 8 Abs 5 Satz 2: nur die Inanspruchnahme löst auf. -/
theorem inanspruchnahme_loest_auf : vertragAufgeloest true = some true ∧ vertragAufgeloest false = none := by decide

/-- § 8 Abs 5 Satz 3: „spätestens“ mit der Löschung der zugunsten des Erwerbers erfolgten Grundbuchseintragungen; eine frühere vereinbarte
    Fälligkeit bleibt (Tage als fortlaufende Nummern, `vertraglich = none`: keine Vereinbarung).
    @key p8/abs5/satz3 -/
def faelligSpaetestens (vertraglich : Option Nat) (loeschung : Nat) : Nat :=
  match vertraglich with
  | some v => min v loeschung
  | none => loeschung

/-- § 8 Abs 5 Satz 3: eine spätere Vereinbarung wird auf den Löschungstag gekappt, eine frühere bleibt. -/
theorem faellig_spaetestens_grenze :
    faelligSpaetestens (some 200) 100 = 100 ∧ faelligSpaetestens (some 80) 100 = 80 ∧ faelligSpaetestens none 100 = 100 := by decide

/-! ## Grundbücherliche Sicherstellung (§ 9 Abs 1 bis 3) -/

/-- Die Rechte, auf die ein Bauträgervertrag nach § 2 Abs 1 gerichtet sein kann. -/
inductive Recht where
  | eigentum
  | wohnungseigentum
  | baurecht
  /-- Bestandrecht, sonstiges Nutzungsrecht, Leasing. -/
  | nutzungsrecht
  deriving DecidableEq, Repr

/-- § 9 Abs 1: Die grundbücherliche Sicherstellung steht nur Erwerbern von Eigentum, Wohnungseigentum oder Baurecht offen.
    @key p9/abs1 -/
def grundbuecherlichMoeglich : Recht → Bool
  | .nutzungsrecht => false
  | _ => true

/-- § 9 Abs 1: nicht für Bestand- und sonstige Nutzungsrechte. -/
theorem grundbuch_nur_dingliche_rechte :
    grundbuecherlichMoeglich .eigentum = true ∧ grundbuecherlichMoeglich .wohnungseigentum = true ∧
    grundbuecherlichMoeglich .baurecht = true ∧ grundbuecherlichMoeglich .nutzungsrecht = false := by decide

/-- Die Voraussetzungen der grundbücherlichen Sicherstellung nach § 9 und RS0132311. -/
structure Grundbuchlage where
  /-- Ausreichende bücherliche Sicherstellung (bei Wohnungseigentum: Anmerkung nach § 40 Abs 2 WEG 2002, § 9 Abs 2; sonst Wertung). -/
  buecherlich : Wertung
  /-- § 9 Abs 3: Ergebnis von `lastenfreiheitGesichert`. -/
  lastenfreiheit : Wertung
  /-- RS0132311: Die Zahlungen halten den Ratenplan ein. -/
  ratenplanEingehalten : Bool
  /-- RS0132311: Die behördlichen Genehmigungen liegen vor. -/
  genehmigungen : Bool
  /-- RS0132311: Eine zur grundbücherlichen Durchführung geeignete Titelurkunde liegt beim Erwerber bzw. Treuhänder. -/
  titelurkunde : Bool
  deriving DecidableEq, Repr

/-- § 9 Abs 2: Bei Wohnungseigentum ist die Anmerkung der Einräumung eine ausreichende bücherliche Sicherstellung; ohne sie und bei
    anderen Rechten ist es eine Wertung.
    @key p9/abs2 -/
def buecherlichAusreichend (r : Recht) (anmerkung : Bool) (sonstAusreichend : Wertung) : Wertung :=
  if r = .wohnungseigentum && anmerkung then .ja else sonstAusreichend

/-- § 9 Abs 2: Anmerkung genügt als bücherliche Sicherstellung nur bei Wohnungseigentum. -/
theorem anmerkung_buecherlich :
    buecherlichAusreichend .wohnungseigentum true .nein = .ja ∧ buecherlichAusreichend .eigentum true .offen = .offen ∧
    buecherlichAusreichend .wohnungseigentum false .nein = .nein := by decide

/-- § 9 mit RS0132311: Das Modell der grundbücherlichen Sicherung ist nur verwirklicht, wenn alle Voraussetzungen vorliegen; ein fester
    Mangel schlägt eine offene Wertung. -/
def grundbuchSicherungVerwirklicht (g : Grundbuchlage) : Wertung :=
  if g.ratenplanEingehalten && g.genehmigungen && g.titelurkunde then g.lastenfreiheit.und g.buecherlich else .nein

/-- Alle übrigen Voraussetzungen erfüllt, Anmerkung als bücherliche Sicherstellung. -/
def musterGrundbuch : Grundbuchlage :=
  { buecherlich := .ja, lastenfreiheit := .ja, ratenplanEingehalten := true, genehmigungen := true, titelurkunde := true }

/-- **Rechtsprechungssatz (OGH RS0132311, ECLI:AT:OGH0002:2018:RS0132311):** Die Anmerkung allein genügt nicht: Fehlt Lastenfreiheit,
    Ratenplan, Genehmigung oder Titelurkunde, ist die Sicherung nicht verwirklicht. -/
theorem anmerkung_allein_genuegt_nicht :
    grundbuchSicherungVerwirklicht musterGrundbuch = .ja ∧
    grundbuchSicherungVerwirklicht { musterGrundbuch with lastenfreiheit := .nein, buecherlich := .offen } = .nein ∧
    grundbuchSicherungVerwirklicht { musterGrundbuch with lastenfreiheit := .offen } = .offen ∧
    grundbuchSicherungVerwirklicht { musterGrundbuch with ratenplanEingehalten := false } = .nein ∧
    grundbuchSicherungVerwirklicht { musterGrundbuch with genehmigungen := false } = .nein ∧
    grundbuchSicherungVerwirklicht { musterGrundbuch with titelurkunde := false, buecherlich := .offen } = .nein ∧
    grundbuchSicherungVerwirklicht { musterGrundbuch with buecherlich := .offen } = .offen := by decide

/-- Eine dingliche oder obligatorische Last auf der Liegenschaft. -/
structure Last where
  /-- § 4 Abs 1 Z 6: Der Erwerber hat die Übernahme dieser Last vereinbart. -/
  uebernahmeVereinbart : Bool
  /-- § 9 Abs 3 Satz 1: Die Freiheit von dieser Last ist hergestellt oder künftig gesichert. -/
  freiOderGesichert : Bool
  deriving DecidableEq, Repr

/-- § 9 Abs 3 Satz 1 und 2: Lastenfreiheit muss für jede nicht übernommene Last („Sofern nicht etwas anderes vereinbart worden ist“)
    hergestellt oder gesichert sein; unabhängig davon muss zwischen Hypothekargläubiger und Bauträger eine Freistellung zugunsten des
    Erwerbers vereinbart sein. `freistellung`: `some b`: es gibt einen Hypothekargläubiger, `b` = Freistellung vereinbart; `none`: keiner
    (dann sagt Satz 2 nichts, Ergebnis `offen`).
    @key p9/abs3/satz1
    @key p9/abs3/satz2 -/
def lastenfreiheitGesichert (lasten : List Last) (freistellung : Option Bool) : Wertung :=
  if lasten.any (fun l => !l.uebernahmeVereinbart && !l.freiOderGesichert) then .nein else
  match freistellung with
  | some true => .ja
  | some false => .nein
  | none => .offen

/-- § 9 Abs 3: Eine übernommene Last braucht keine Befreiung, ersetzt aber nicht die Freistellung; eine weitere, nicht übernommene Last
    muss befreit sein. -/
theorem lastenfreiheit_ausgaenge :
    lastenfreiheitGesichert [] (some true) = .ja ∧ lastenfreiheitGesichert [⟨true, false⟩] (some true) = .ja ∧
    lastenfreiheitGesichert [⟨true, false⟩] (some false) = .nein ∧ lastenfreiheitGesichert [⟨false, true⟩] (some true) = .ja ∧
    lastenfreiheitGesichert [⟨true, false⟩, ⟨false, false⟩] (some true) = .nein ∧
    lastenfreiheitGesichert [] none = .offen ∧ lastenfreiheitGesichert [⟨false, false⟩] none = .nein := by decide

/-- § 9 Abs 3 Satz 2: Ohne Freistellungsvereinbarung nie `ja`, für alle Lasten. -/
theorem ohne_freistellung_nie_ja (l : List Last) (f : Option Bool) (h : f ≠ some true) : lastenfreiheitGesichert l f ≠ .ja := by
  unfold lastenfreiheitGesichert
  split
  · decide
  · match f, h with
    | some false, _ => decide
    | none, _ => decide

/-- § 9 Abs 3 Satz 3: Von der Freistellung ausgenommen werden darf nur der Teil des Preises, der fällig, aber nicht entrichtet ist.
    @key p9/abs3/satz3 -/
def ausnahmeZulaessig (faelligCent gezahltCent ausgenommenCent : Nat) : Bool := decide (ausgenommenCent ≤ faelligCent - gezahltCent)

/-- **Rechtsprechungssatz (OGH RS0134749, ECLI:AT:OGH0002:2024:RS0134749):** Noch nicht fällige Teile des Preises dürfen nicht von der
    Freistellung ausgenommen werden: Ist nichts fällig, ist jede Ausnahme über null unzulässig; bei 60 000 € fällig und 50 000 € gezahlt
    sind 10 000 € zulässig, ein Cent mehr nicht. -/
theorem ausnahme_von_nicht_faelligem :
    ausnahmeZulaessig 0 0 1 = false ∧ ausnahmeZulaessig 6000000 5000000 1000000 = true ∧
    ausnahmeZulaessig 6000000 5000000 1000001 = false ∧ ausnahmeZulaessig 6000000 7000000 1 = false := by decide

/-! ## Pfandrechtliche Sicherung (§ 11) -/

/-- § 11 Abs 1 und 3: Deckung durch ein Pfandrecht; lautet es auf einen Höchstbetrag, reicht die Deckung nur bis dorthin.
    @key p11/abs3 -/
def pfandDeckung (anspruchCent : Nat) (hoechstbetragCent : Option Nat) : Nat :=
  match hoechstbetragCent with
  | some h => min anspruchCent h
  | none => anspruchCent

/-- § 11 Abs 3: Höchstbetrag kappt die Deckung, ohne ihn deckt das Pfandrecht den Anspruch. -/
theorem hoechstbetrag_kappt :
    pfandDeckung 5000000 (some 3000000) = 3000000 ∧ pfandDeckung 2000000 (some 3000000) = 2000000 ∧
    pfandDeckung 5000000 none = 5000000 := by decide

/-- § 11 Abs 1 Satz 1: Rückforderungsansprüche „können auch“ durch ein Pfandrecht gesichert werden, das ausreichende Deckung bietet
    (Wertung).
    @key p11/abs1/satz1 -/
def pfandTauglich (ausreichendeDeckung : Wertung) (anspruchCent : Nat) (hoechstbetragCent : Option Nat) : Wertung :=
  if pfandDeckung anspruchCent hoechstbetragCent < anspruchCent then .nein else ausreichendeDeckung

/-- § 11 Abs 1 und 3: Ein Höchstbetrag unter dem Anspruch reicht nicht, sonst bleibt es bei der Wertung. -/
theorem pfand_ausgaenge :
    pfandTauglich .ja 5000000 (some 3000000) = .nein ∧ pfandTauglich .offen 5000000 (some 5000000) = .offen ∧
    pfandTauglich .ja 5000000 none = .ja := by decide

/-- § 11 Abs 2: Lautet das Pfandrecht für mehrere Erwerber auf den Treuhänder, ist „allein der Treuhänder“ zur Verfügung und Verwertung
    berechtigt; sonst sagt der Absatz nichts (`none`).
    @key p11/abs2/satz1
    @key p11/abs2/satz2 -/
def verfuegungBerechtigt (zugunstenTreuhaender istTreuhaender : Bool) : Option Bool :=
  if zugunstenTreuhaender then some istTreuhaender else none

/-- § 11 Abs 2 Satz 2: nur der Treuhänder. -/
theorem nur_treuhaender_verwertet :
    verfuegungBerechtigt true true = some true ∧ verfuegungBerechtigt true false = some false ∧
    verfuegungBerechtigt false false = none := by decide

end AustrianLawLean.BTVG.Sicherung
