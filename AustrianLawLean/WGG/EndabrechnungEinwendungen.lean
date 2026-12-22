import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MRG.Verfahren
import AustrianLawLean.WGG.WohnungseigentumPreis
import AustrianLawLean.WGG.Entgelt
import AustrianLawLean.WGG.Jahresabrechnung
import AustrianLawLean.WEG.ErtraegnisseAbrechnung

/-!
# Vertragsinhalt, Endabrechnung und Einwendungen (§ 18 WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 18 (`NOR40177543`).

Zitate:
* **§ 18 WGG:**
  * § 18 Abs 1 Satz 1: „In Verträgen im Sinne des § 13 Abs. 1 sind die zu erbringenden Grund- und Baukosten getrennt anzuführen und Berechnungsgrundlagen (Preisbasis) aufzunehmen, die nicht länger als ein Jahr, gerechnet vom Vertragsabschluß, zurückliegen und die, sofern mit der Bauführung nicht innerhalb eines Jahres begonnen wird, mit Baubeginn entsprechend berichtigt werden.“
  * § 18 Abs 1 Satz 2: „Ferner sind in den Miet- oder sonstigen Nutzungsverträgen der in § 17 Abs. 4 erster Satz angeführte Zeitpunkt sowie jene Beträge anzuführen, die im Zusammenhang mit dem erstmaligen Bezug des Miet- oder sonstigen Nutzungsgegenstandes als Grund- und Baukostenbeiträge zu leisten waren oder sind.“
  * § 18 Abs 2 Satz 1: „Abweichend von Abs. 1 ist in Verträgen über die Vereinbarung eines Fixpreises gemäß § 15a oder § 15d nur die diesem Preis zugrunde gelegte normale Ausstattung anzuführen.“
  * § 18 Abs 2 Satz 2: „Bei Sonderausstattungen ist anzugeben, was davon im Fixpreis berücksichtigt ist.“
  * § 18 Abs 3 Satz 1: „Die Bauvereinigung ist verpflichtet, jedem Vertragspartner binnen 5 Jahre nach erstmaligem Bezug der Baulichkeit (Wohnung, Geschäftsraum) die Endabrechnung über die gesamten Herstellungskosten (§ 13 Abs., 2) zu legen.“
  * § 18 Abs 3 Satz 2: „Die Frist verlängert sich jeweils um ein Kalenderjahr, sofern das Bauvorhaben gefördert ist und die förderungsrechtliche Endabrechnung nicht spätestens 6 Monate vor ihrem Ablauf durch die Förderstelle genehmigt und bekanntgegeben wurde.“
  * § 18 Abs 3 Satz 3: „Die Bauvereinigung hat ihren Vertragspartnern innerhalb von 3 Jahren nach Legung der Endabrechnung in geeigneter Weise Einsicht in die dazugehörigen Belege – bei Belegen auf Datenträgern Einsicht in Ausdrucke der Belege – zu gewähren.“
  * § 18 Abs 3 Satz 4: „Auf Verlangen der Vertragspartner sind von den eingesehenen Belegen auf ihre Kosten Abschriften (Ablichtungen, weitere Ausdrucke) anfertigen zu lassen.“
  * § 18 Abs 3 Satz 5: „Einwendungen gegen die Höhe der dem Entgelt (Preis) zugrunde gelegten gesamten Herstellungskosten (§ 13 Abs. 2) sind binnen drei Kalenderjahren ab Legung der Abrechnung gerichtlich (bei der Gemeinde, § 39 MRG) geltend zu machen.“
  * § 18 Abs 3a Satz 1: „Einwendungen gegen die Höhe des Fixpreises können nur wegen offenkundiger Unangemessenheit in den Fällen“
  * § 18 Abs 3a Z 1: „des § 15a nach schriftlicher Vereinbarung des Fixpreises, längstens sechs Monate nach Bezug der Baulichkeit (Wohnung, Geschäftsraum),“
  * § 18 Abs 3a Z 2: „des § 15d binnen sechs Monaten nach schriftlichem Angebot gemäß § 15e Abs. 1“
  * § 18 Abs 3a Schlussteil: „gerichtlich geltend gemacht werden.“
  * § 18 Abs 3b: „Ein Fixpreis gemäß §§ 15a und 15d ist offenkundig unangemessen, wenn er den ortsüblichen Preis für frei finanzierte gleichartige Objekte - in den Fällen des § 15d unter Berücksichtigung der vom Mieter oder sonstigen Nutzungsberechtigten zu übernehmenden Verpflichtungen der Bauvereinigung - übersteigt.“
  * § 18 Abs 4 Satz 1: „Einwendungen gegen die Höhe des Entgelts, insbesondere auf Grund offenkundig unangemessener Zinssatzvereinbarungen (§ 14 Abs. 1 Z 2), können auch nach Ablauf der Frist gemäß Abs. 3, längstens jedoch binnen drei Jahren nach schriftlicher Bekanntgabe der zugrunde liegenden Entgeltsanpassungen gerichtlich geltend gemacht werden.“
  * § 18 Abs 4 Satz 2: „§ 16 Abs. 8 zweiter und dritter Satz MRG sind sinngemäß anzuwenden.“
  * § 18 Abs 4 Satz 3: „§ 19 Abs. 1 letzter Satz bleibt unberührt.“
  * § 18 Abs 5: „Beträge die auf Grund einer unwirksamen (teilunwirksamen) Vereinbarung im Sinne des § 21 Abs. 1 Z 1 geleistet wurden, können innerhalb der Frist des Abs. 3 zurückgefordert werden.“

## Übergangsrecht (§ 39, `NOR40268886`)

* **§ 39 Abs 8 Z 3 WGG** (vor Inkrafttreten des WGG bezogene Baulichkeiten): „§ 22 gilt nicht für Anträge, die auf eine Überprüfung der Endabrechnung der gesamten Baukosten oder des Saldos, der zum 31. Dezember 1978 auszuweisen ist, gerichtet sind; diesbezügliche Einwendungen können nicht nach den Bestimmungen dieses Bundesgesetzes, sondern nur auf Grund der bisherigen gesetzlichen Bestimmungen oder vertraglicher Vereinbarungen erhoben werden;“ (für diese Baulichkeiten gibt `verfristet` nichts an; nicht gerechnet).
* **§ 39 Abs 26 WGG:** „§ 18 Abs. 5 ist auch auf Vereinbarungen anzuwenden, die vor dem 1. Juli 2000 geschlossen wurden.“ (`rueckforderung` kennt deshalb keinen Tag der Vereinbarung.)
* § 39 Abs 31 lit b (Einwendungen gegen die Schlussabrechnung nach § 19b) ist im Modul `WGG.Jahresabrechnung` gerechnet.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (RIS Justiz): „WGG §18“ (11 Treffer, erste 10 gelesen). VwGH und VfGH nicht abgefragt.

Gerechnet:
* OGH **RS0124635** (`ECLI:AT:OGH0002:2009:RS0124635`, 5Ob15/09f; 2024-05-27): »auch wenn der Fixpreis nur geringfügig höher als der ortsübliche Preis ist« (`EndabrechnungEinwendungen.offenkundigUnangemessen18`; zu § 18 Abs 3b idF WRN 2002.)
* OGH **RS0112051** (`ECLI:AT:OGH0002:1999:RS0112051`, 5Ob150/99s; 2010-04-20): »Es muss zunächst eine prüffähige Abrechnung vorliegen, bevor es zu diesbezüglichen Einwendungen oder zu deren Verfristung kommen kann.« (`EndabrechnungEinwendungen.verfristet`.)
* OGH **RS0112050** (`ECLI:AT:OGH0002:1999:RS0112050`, 5Ob150/99s; 2022-09-27): »Hat der erstmalige Bezug der Baulichkeit schon vor dem 1. 1. 1994 stattgefunden, so beginnt die Frist« (`EndabrechnungEinwendungen.fruehererFristbeginn`; zur früheren Fassung (Lauf ab Bezug), der geltende Satz 5 läuft ab Legung.)
* OGH **RS0131042** (`ECLI:AT:OGH0002:2016:RS0131042`, 5Ob54/16a; 2016-09-29): »Die vom Mieter oder sonstigen Nutzungsberechtigten auf seine Kosten durchgeführten werterhöhenden Investitionen sind vielmehr (nur) insofern relevant und zu bewerten, als sie nach den Vorgaben des § 20 Abs 5 WGG kaufpreismindernd zu berücksichtigen sind.« (Investitionsabzug in `EndabrechnungEinwendungen.offenkundigUnangemessen18`.)
* OGH **RS0127757** (`ECLI:AT:OGH0002:2012:RS0127757`, 5Ob203/11f; 2012-03-20): »Eine solche Verpflichtung ist nicht zu bewerten und kann daher bei der Prüfung der vom Antragsteller geltend gemachten offenkundigen Unangemessenheit« (nur bewertbare Verpflichtungen als Eingabe.)
* OGH **RS0083189** (`ECLI:AT:OGH0002:1987:RS0083189`, 5Ob53/87; 1987-06-23): »verlangt nicht auch die zahlenmäßig bestimmte Angabe dieser Beträge« (zu § 18 Satz 2 der früheren Fassung; `EndabrechnungEinwendungen.mietvertragVollstaendig` prüft nur die Anführung.)
* Zu § 15h: RS0134804 ist im Modul `WGG.MietzinsNachEigentumsuebertragung` gerechnet.

Nicht übernommen:
* OGH **RS0083522**: Folgen verspäteter Preisbasis (Anfechtung, Schadenersatz) nach allgemeinem Zivilrecht.
* OGH **RS0083367**: Zulässigkeit nachträglicher Baukostenzuschüsse, ohne Rechenregel in § 18.
* OGH **RS0018638**: Anwendung des Bestandrechts auf den Genossenschaftsvertrag.

## Spannungen

**Wortlautfragen:**
* „binnen drei Kalenderjahren ab Legung der Abrechnung“: Jahrestag oder drei volle Kalenderjahre; ohne Lesart nur bei Übereinstimmung entschieden (`kalenderjahre_lesarten`).
* Abs 3 Satz 2 verlängert „jeweils um ein Kalenderjahr“; gerechnet sind zwölf Monate ab dem Fristende.
* Abs 3b gibt den Maßstab (Übersteigen des ortsüblichen Preises) selbst; `WohnungseigentumPreis.offenkundigUnangemessen` rechnet ihn auch zu § 15a Abs 2.

## Befunde

* **Fristverlängerung (`verlaengerung_grenzen`):** Ohne bekanntgegebene Förderabrechnung steht kein Ende fest.
* **Prüffähigkeit (`kalenderjahre_lesarten`, `verfristet_schliesst_rueckforderung_aus`):** Ohne prüffähige Abrechnung keine Verfristung; verfristet und Rückforderung nach Abs 5 schließen einander aus.

**Annahmen:** Beträge in Cent. Die Verschiebung eines Fristendes: für materielle Handlungen (Endabrechnung, Einsicht) die Zivilrechtsregel, für gerichtliche Einwendungen die Verfahrens- oder Zivilrechtsregel, offen bei Divergenz. ‚spätestens sechs Monate vor Ablauf‘ ist als Genehmigung plus sechs Monate nicht nach dem Fristende gerechnet. Die Förderstelle und ihre Bekanntgabe sind Eingabe. Der Beginn mit der Bauführung wird ab dem Vertragsabschluss gezählt (Lesart).

## Mutationstest

`tools/mutiere.py`, `-j 2`, 22. Dezember 2026: 107 Mutanten, 85 gültig, 79 getötet, 6 überlebt, 22 ungültig. Überlebt: die Zahl der höchstens geprüften Verlängerungen (99 oder 101 statt 100) und gleichwertige Mutationen (Reihenfolge von Und, gleiche Werte bei Übereinstimmung der Lesarten, Grenztag 1. Jänner 1994 mit gleichem Ergebnis). `einwendungsEnde18` mit eigenem Mutanten geprüft (getötet).

## Nicht modelliert

* Der Verweis des Abs 5 auf § 21 Abs 1 Z 1: Ob die Vereinbarung unwirksam ist, ist Eingabe (nicht in diesem Paket).
* Die Berechnung der Herstellungskosten (§ 13 Abs 2) und das Verfahren nach § 22.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 18 WGG, OGH RS0124635, RS0112051, RS0112050, RS0131042, RS0127757, RS0083189 | `verlaengerung_grenzen`, `kalenderjahre_lesarten`, `fixpreis_einwendung_grenzen`, `unangemessenheit_grenzen`, `entgelt_einwendung_grenzen`, `rueckforderung_abs5`, `verfristet_schliesst_rueckforderung_aus`

namespace AustrianLawLean.WGG.EndabrechnungEinwendungen

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender Regel argKalender)
open AustrianLawLean.MRG.Verfahren (endeZpoOderZivil)
open AustrianLawLean.WGG.WohnungseigentumPreis (offenkundigUnangemessen)
open AustrianLawLean.WGG.Entgelt (geltendmachungMonate verjaehrungMonate)
open AustrianLawLean.WGG.Jahresabrechnung (Abrechnungsart)

/-! ## § 18 Abs 1 und 2: Vertragsinhalt -/

/-- § 18 Abs 1 Satz 1: Die Preisbasis liegt nicht länger als ein Jahr, gerechnet vom Vertragsabschluss, zurück (Zeitablauf; am Jahrestag
    noch). Eine nach dem Abschluss liegende Preisbasis ist nicht zurückliegend. Vgl. `Finanzierungsbeitrag.preisbasisOk` (§ 17 Abs 6,
    in Monaten).

    @key p18/abs1/satz1 -/
def preisbasisZulaessig (preisbasis vertragsabschluss : Datum) : Bool :=
  Datum.le preisbasis vertragsabschluss && Datum.le vertragsabschluss (Datum.plusJahre preisbasis 1)

/-- § 18 Abs 1 Satz 1: Die Grund- und Baukosten sind getrennt anzuführen und die Preisbasis aufzunehmen. -/
def vertragNach13Vollstaendig (grundUndBaukostenGetrennt preisbasisAufgenommen : Bool) : Bool :=
  grundUndBaukostenGetrennt && preisbasisAufgenommen

/-- § 18 Abs 1 Satz 1: Die Basis ist mit Baubeginn zu berichtigen, wenn mit der Bauführung nicht innerhalb eines Jahres (ab Vertragsabschluss,
    Lesart) begonnen wird; `baubeginn = none`: noch nicht begonnen, dann entscheidet der Tag heute. -/
def berichtigungNoetig (vertragsabschluss : Datum) (baubeginn : Option Datum) (heute : Datum) : Bool :=
  Datum.lt (Datum.plusJahre vertragsabschluss 1) (baubeginn.getD heute)

/-- § 18 Abs 1 Satz 2: die Angaben in Miet- oder sonstigen Nutzungsverträgen. RS0083189 (zur früheren Fassung): Eine zahlenmäßig
    bestimmte Angabe der Beträge ist nicht verlangt. -/
structure Mietvertragsangaben where
  zeitpunktNach17Abs4 : Bool
  beitraegeAngefuehrt : Bool
  deriving Repr

/-- § 18 Abs 1 Satz 2: vollständig.

    @key p18/abs1/satz2 -/
def mietvertragVollstaendig (a : Mietvertragsangaben) : Bool := a.zeitpunktNach17Abs4 && a.beitraegeAngefuehrt

/-- § 18 Abs 2: Fixpreisverträge nach § 15a oder § 15d. -/
structure Fixpreisangaben where
  normaleAusstattungAngefuehrt : Bool
  hatSonderausstattung : Bool
  imPreisBeruecksichtigtesAngegeben : Bool
  deriving Repr

/-- § 18 Abs 2: „abweichend von Abs. 1“ ist nur die normale Ausstattung anzuführen; bei Sonderausstattungen, was davon im Preis
    berücksichtigt ist.

    @key p18/abs2/satz1 p18/abs2/satz2 -/
def fixpreisvertragVollstaendig (a : Fixpreisangaben) : Bool :=
  a.normaleAusstattungAngefuehrt && (!a.hatSonderausstattung || a.imPreisBeruecksichtigtesAngegeben)

/-! ## § 18 Abs 3: Endabrechnung -/

/-- Höchstzahl der Verlängerungsschritte, die die Rechnung prüft. -/
def maxVerlaengerungen : Nat := 100

/-- Schritt der Verlängerung: liegt die bekanntgegebene Genehmigung der Förderstelle spätestens sechs Monate vor Ablauf, bleibt die Frist;
    sonst ein Kalenderjahr mehr. -/
def verlaengert (genehmigung : Datum) : Nat → Datum → Datum
  | 0, frist => frist
  | n + 1, frist =>
    if Datum.le (Datum.plusMonate genehmigung 6) frist then frist else verlaengert genehmigung n (Datum.plusJahre frist 1)

/-- § 18 Abs 3 Satz 1 und 2: Ende der Frist zur Endabrechnung: fünf Jahre nach dem erstmaligen Bezug, bei gefördertem Bauvorhaben
    verlängert, solange die Genehmigung nicht spätestens sechs Monate vor Ablauf bekanntgegeben wurde. Ein Kalenderjahr ist hier als zwölf
    Monate ab dem Fristende gerechnet (Lesart). Fehlt die Genehmigung noch, steht kein Ende fest (none).

    @key p18/abs3/satz1 p18/abs3/satz2 -/
def endabrechnungsFrist (bezug : Datum) (gefoerdert : Bool) (genehmigungBekanntgegeben : Option Datum) : Option Datum :=
  let basis := Datum.plusJahre bezug 5
  if !gefoerdert then some basis
  else match genehmigungBekanntgegeben with
    | some g => some (verlaengert g maxVerlaengerungen basis)
    | none => none

/-- Ist die Endabrechnung am Tag gelegt rechtzeitig? Die Handlung rückt nach der Zivilrechtsregel. Fehlt bei gefördertem Bauvorhaben die
    Genehmigung, kann sich die Frist nur verlängern (Abs 3 Satz 2): bis zum Ende der fünf Jahre ja, danach offen. -/
def endabrechnungRechtzeitig (k : Fristkalender) (bezug : Datum) (gefoerdert : Bool) (genehmigung : Option Datum) (gelegt : Datum) :
    Wertung :=
  match endabrechnungsFrist bezug gefoerdert genehmigung with
  | some f => (Regel.zivilrecht.ende k (Datum.toTag f)).rechtzeitig (Datum.toTag gelegt)
  | none =>
    match (Regel.zivilrecht.ende k (Datum.toTag (Datum.plusJahre bezug 5))).rechtzeitig (Datum.toTag gelegt) with
    | .ja => .ja
    | .nein | .offen => .offen

/-- § 18 Abs 3 Satz 3: Einsicht in die Belege innerhalb von drei Jahren nach Legung; letzter Tag.

    @key p18/abs3/satz3 -/
def einsichtsEnde (k : Fristkalender) (legung : Datum) : Ende := Regel.zivilrecht.ende k (Datum.toTag (Datum.plusJahre legung 3))

/-- § 18 Abs 3 Satz 3: Einsicht in geeigneter Weise, bei Datenträgern in Ausdrucke (`WEG.ErtraegnisseAbrechnung.einsichtErfuellt`), innerhalb der drei
    Jahre. -/
def einsichtErfuellt18 (k : Fristkalender) (legung gewaehrt : Datum) (datentraeger ausdrucke : Bool) (geeignet : Wertung) : Wertung :=
  Wertung.und ((einsichtsEnde k legung).rechtzeitig (Datum.toTag gewaehrt))
    (AustrianLawLean.WEG.ErtraegnisseAbrechnung.einsichtErfuellt datentraeger ausdrucke geeignet)

/-- § 18 Abs 3 Satz 4: Abschriften der eingesehenen Belege sind auf Verlangen der Vertragspartner auf ihre Kosten anzufertigen
    (`WEG.ErtraegnisseAbrechnung.kopienPflicht`); ein Verlangen allein ohne Kostenübernahme genügt nicht.

    @key p18/abs3/satz4 -/
theorem abschriften_auf_kosten (v : Bool) :
    AustrianLawLean.WEG.ErtraegnisseAbrechnung.kopienPflicht v false = .offen ∧
    AustrianLawLean.WEG.ErtraegnisseAbrechnung.kopienPflicht true true = .ja := by
  cases v <;> decide

/-! ## § 18 Abs 3 Satz 5: Einwendungen gegen die Herstellungskosten -/

/-- Lesarten zu ‚binnen drei Kalenderjahren ab Legung‘. -/
inductive Jahreslesart where
  /-- Drei Jahre vom Tag der Legung an. -/
  | jahrestag
  /-- Drei volle Kalenderjahre nach dem Jahr der Legung. -/
  | volleKalenderjahre
  deriving DecidableEq, Repr

/-- Das rechnerische Ende der Lesart. -/
def einwendungsStichtag (l : Jahreslesart) (legung : Datum) : Datum :=
  match l with
  | .jahrestag => Datum.plusJahre legung 3
  | .volleKalenderjahre => ⟨legung.jahr + 3, 12, 31⟩

/-- § 18 Abs 3 Satz 5: Ende der Einwendungsfrist, gerichtlich (bei der Gemeinde); Verfahrens- oder Zivilrechtsregel bleibt offen. -/
def einwendungsEnde18 (k : Fristkalender) (l : Jahreslesart) (legung : Datum) : Ende :=
  endeZpoOderZivil k (einwendungsStichtag l legung)

/-- § 18 Abs 3 Satz 5: Ist eine gerichtliche Einwendung am Tag tag verfristet? Ohne prüffähige Abrechnung gibt es keine Verfristung
    (RS0112051). Ohne Lesart der Frist ist die Antwort nur bei Übereinstimmung entschieden.

    @key p18/abs3/satz5 -/
def verfristet (k : Fristkalender) (legung tag : Datum) (pruefFaehig : Wertung) (l : Option Jahreslesart) : Wertung :=
  let nach := fun j => Wertung.nicht ((einwendungsEnde18 k j legung).rechtzeitig (Datum.toTag tag))
  let frist := match l with
    | some j => nach j
    | none => if nach .jahrestag = nach .volleKalenderjahre then nach .jahrestag else .offen
  Wertung.und pruefFaehig frist

/-- RS0112050 (zur früheren Fassung, dort lief die Frist ab Bezug): Lag der erste Bezug vor dem 1. Jänner 1994, beginnt sie an diesem Tag. -/
def fruehererFristbeginn (erstbezug : Datum) : Datum :=
  if Datum.lt erstbezug ⟨1994, 1, 1⟩ then ⟨1994, 1, 1⟩ else erstbezug

/-! ## § 18 Abs 3a und 3b: Fixpreis -/

/-- Auf welchem Weg der Fixpreis zustande kam. -/
inductive Fixpreisfall where
  /-- § 15a, mit dem Tag des Bezugs. -/
  | p15a (schriftlichVereinbart : Bool) (bezug : Datum)
  /-- § 15d, mit dem Tag des schriftlichen Angebots nach § 15e Abs 1. -/
  | p15d (angebot : Datum)
  deriving Repr

/-- § 18 Abs 3a: Ende der Frist zur gerichtlichen Geltendmachung; ohne schriftliche Vereinbarung nach § 15a keine Frist (none).

    @key p18/abs3a/z1 p18/abs3a/z2 -/
def fixpreisEnde (k : Fristkalender) : Fixpreisfall → Option Ende
  | .p15a true bezug => some (endeZpoOderZivil k (Datum.plusMonate bezug 6))
  | .p15a false _ => none
  | .p15d angebot => some (endeZpoOderZivil k (Datum.plusMonate angebot 6))

/-- § 18 Abs 3a: Einwendungen gegen die Höhe des Fixpreises sind nur wegen offenkundiger Unangemessenheit möglich; im Fall des § 15a erst
    nach schriftlicher Vereinbarung.

    @key p18/abs3a/satz1 p18/abs3a/s1 -/
def fixpreisEinwendung (k : Fristkalender) (f : Fixpreisfall) (wegenOffenkundigerUnangemessenheit : Bool) (tag : Datum) : Wertung :=
  if !wegenOffenkundigerUnangemessenheit then .nein
  else match fixpreisEnde k f with
    | some e => e.rechtzeitig (Datum.toTag tag)
    | none => .nein

/-- § 18 Abs 3b mit RS0131042 und RS0127757: der Vergleichspreis: ortsüblicher Preis, gemindert um nach § 20 Abs 5 kaufpreismindernd zu
    berücksichtigende Mieterinvestitionen; im Fall des § 15d plus die vom Nutzer übernommenen Verpflichtungen, soweit sie zu bewerten sind
    (förderungsrechtliche Sicherungen nach RS0127757 nicht), auf der Fixpreisseite. -/
def fixpreisMitVerpflichtungen (f : Fixpreisfall) (fixpreisCent bewertbareVerpflichtungenCent : Nat) : Nat :=
  match f with
  | .p15a .. => fixpreisCent
  | .p15d _ => fixpreisCent + bewertbareVerpflichtungenCent

/-- § 18 Abs 3b: Offenkundig unangemessen ist der Fixpreis, der den ortsüblichen Preis übersteigt, auch nur geringfügig (RS0124635); das
    Übersteigen rechnet `WohnungseigentumPreis.offenkundigUnangemessen` mit dem Maßstab des ortsüblichen Preises. Nach Abschlag der
    Mieterinvestitionen; im Fall des § 15d mit den Verpflichtungen.

    @key p18/abs3b -/
def offenkundigUnangemessen18 (f : Fixpreisfall) (fixpreisCent ortsueblichCent investitionsAbzugCent bewertbareVerpflichtungenCent : Nat)
    : Wertung :=
  offenkundigUnangemessen (fixpreisMitVerpflichtungen f fixpreisCent bewertbareVerpflichtungenCent)
    (some (ortsueblichCent - investitionsAbzugCent))

/-! ## § 18 Abs 4 und 5: Einwendungen gegen das Entgelt, Rückforderung -/

/-- § 18 Abs 4 Satz 1 mit § 16 Abs 8 Satz 2 und 3 MRG (sinngemäß, Satz 2): Ende der drei Jahre ab schriftlicher Bekanntgabe; bei befristetem
    Verhältnis frühestens sechs Monate nach Auflösung oder Umwandlung (`Entgelt.geltendmachungMonate`, gerechnet vom selben Beginn).

    @key p18/abs4/satz1 p18/abs4/satz2 -/
def entgeltEinwendungsEnde (k : Fristkalender) (bekanntgabe : Datum) (befristet : Bool) (monateBisAufloesung : Nat) : Ende :=
  endeZpoOderZivil k (Datum.plusMonate bekanntgabe (geltendmachungMonate befristet monateBisAufloesung))

/-- § 16 Abs 8 Satz 3 MRG (sinngemäß): die Verjährung beim befristeten Verhältnis (`Entgelt.verjaehrungMonate`). -/
def entgeltVerjaehrungsEnde (k : Fristkalender) (beginn : Datum) (befristet : Bool) : Option Ende :=
  (verjaehrungMonate befristet).map fun m => endeZpoOderZivil k (Datum.plusMonate beginn m)

/-- § 18 Abs 4 Satz 1 bis 3: Die Einwendung ist rechtzeitig bis zum Ende; Satz 3 lässt § 19 Abs 1 letzter Satz unberührt: ist die
    Abrechnung dort anerkannt (`Jahresabrechnung.anerkannt`), bleibt sie es.

    @key p18/abs4/satz3 -/
def entgeltEinwendungZulaessig (k : Fristkalender) (bekanntgabe : Datum) (befristet : Bool) (monateBisAufloesung : Nat) (tag : Datum)
    (abrechnungAnerkannt : Wertung) : Wertung :=
  Wertung.und (Wertung.nicht abrechnungAnerkannt)
    ((entgeltEinwendungsEnde k bekanntgabe befristet monateBisAufloesung).rechtzeitig (Datum.toTag tag))

/-- § 18 Abs 5: Beträge aus einer unwirksamen (teilunwirksamen) Vereinbarung nach § 21 Abs 1 Z 1 können in der Frist des Abs 3 (drei
    Kalenderjahre ab Legung, `verfristet` mit derselben Prüffähigkeit) zurückgefordert werden. Ohne unwirksame Vereinbarung sagt Abs 5
    nichts (offen). Er gilt auch für Vereinbarungen vor dem 1. Juli 2000 (§ 39 Abs 26).

    @key p18/abs5 p39/abs26 -/
def rueckforderung (k : Fristkalender) (vereinbarungUnwirksam : Wertung) (legung tag : Datum) (pruefFaehig : Wertung)
    (l : Option Jahreslesart) : Wertung :=
  match vereinbarungUnwirksam with
  | .ja => Wertung.nicht (verfristet k legung tag pruefFaehig l)
  | .nein | .offen => .offen

/-! ## Sätze -/

/-- Preisbasis am Jahrestag zulässig, einen Tag später nicht; Berichtigung bei Baubeginn nach mehr als einem Jahr. -/
theorem preisbasis_grenzen :
    preisbasisZulaessig ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧ preisbasisZulaessig ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ = false ∧
    preisbasisZulaessig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = false ∧ preisbasisZulaessig ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ = true ∧
    berichtigungNoetig ⟨2026, 3, 1⟩ (some ⟨2027, 3, 1⟩) ⟨2030, 1, 1⟩ = false ∧
    berichtigungNoetig ⟨2026, 3, 1⟩ (some ⟨2027, 3, 2⟩) ⟨2030, 1, 1⟩ = true ∧
    berichtigungNoetig ⟨2026, 3, 1⟩ none ⟨2027, 3, 1⟩ = false ∧ berichtigungNoetig ⟨2026, 3, 1⟩ none ⟨2027, 3, 2⟩ = true := by decide

/-- Vertragsangaben: jedes Feld einzeln nötig; beim Fixpreis braucht es weder die Trennung der Kosten noch die Preisbasis. -/
theorem vertragsangaben :
    vertragNach13Vollstaendig true true = true ∧ vertragNach13Vollstaendig false true = false ∧ vertragNach13Vollstaendig true false = false ∧
    mietvertragVollstaendig ⟨true, true⟩ = true ∧ mietvertragVollstaendig ⟨false, true⟩ = false ∧
    mietvertragVollstaendig ⟨true, false⟩ = false ∧ fixpreisvertragVollstaendig ⟨true, false, false⟩ = true ∧
    fixpreisvertragVollstaendig ⟨false, false, false⟩ = false ∧ fixpreisvertragVollstaendig ⟨true, true, false⟩ = false ∧
    fixpreisvertragVollstaendig ⟨true, true, true⟩ = true := by decide

/-- Fünf Jahre ab 1. 4. 2024 enden am 1. 4. 2029 (Sonntag; der 2. 4. ist Ostermontag, also 3. 4.). Ohne Förderabrechnung bis dahin ja,
    danach offen. -/
theorem endabrechnung_frist :
    endabrechnungsFrist ⟨2024, 4, 1⟩ false none = some ⟨2029, 4, 1⟩ ∧
    endabrechnungRechtzeitig (argKalender .offen) ⟨2024, 4, 1⟩ false none ⟨2029, 4, 3⟩ = .ja ∧
    endabrechnungRechtzeitig (argKalender .offen) ⟨2024, 4, 1⟩ false none ⟨2029, 4, 4⟩ = .nein ∧
    endabrechnungsFrist ⟨2024, 4, 1⟩ true none = none ∧
    endabrechnungRechtzeitig (argKalender .offen) ⟨2024, 4, 1⟩ true none ⟨2025, 4, 1⟩ = .ja ∧
    endabrechnungRechtzeitig (argKalender .offen) ⟨2024, 4, 1⟩ true none ⟨2029, 4, 3⟩ = .ja ∧
    endabrechnungRechtzeitig (argKalender .offen) ⟨2024, 4, 1⟩ true none ⟨2029, 4, 4⟩ = .offen := by decide +kernel

/-- Die Verlängerung: Genehmigung genau sechs Monate vor Ablauf verlängert nicht, einen Tag später ein Jahr, sehr spät mehrere Jahre. -/
theorem verlaengerung_grenzen :
    endabrechnungsFrist ⟨2024, 4, 1⟩ true (some ⟨2028, 10, 1⟩) = some ⟨2029, 4, 1⟩ ∧
    endabrechnungsFrist ⟨2024, 4, 1⟩ true (some ⟨2028, 10, 2⟩) = some ⟨2030, 4, 1⟩ ∧
    endabrechnungsFrist ⟨2024, 4, 1⟩ true (some ⟨2030, 1, 1⟩) = some ⟨2031, 4, 1⟩ := by decide +kernel

/-- Einsicht drei Jahre nach Legung: 1. 4. 2029 (Sonntag) rückt auf 2. 4. 2029 (Ostermontag), also 3. 4. 2029. -/
theorem einsicht_frist :
    einsichtsEnde (argKalender .offen) ⟨2026, 4, 1⟩ = .am (Datum.toTag ⟨2029, 4, 3⟩) ∧
    einsichtErfuellt18 (argKalender .offen) ⟨2026, 4, 1⟩ ⟨2029, 4, 3⟩ false false .ja = .ja ∧
    einsichtErfuellt18 (argKalender .offen) ⟨2026, 4, 1⟩ ⟨2029, 4, 4⟩ false false .ja = .nein ∧
    einsichtErfuellt18 (argKalender .offen) ⟨2026, 4, 1⟩ ⟨2027, 1, 1⟩ true false .ja = .nein := by decide +kernel

/-- Die Lesarten zu den drei Kalenderjahren: Legung am 15. 3. 2026 endet am 15. 3. 2029 oder am 31. 12. 2029. -/
theorem kalenderjahre_lesarten :
    verfristet (argKalender .offen) ⟨2026, 3, 15⟩ ⟨2029, 3, 15⟩ .ja none = .nein ∧
    verfristet (argKalender .offen) ⟨2026, 3, 15⟩ ⟨2029, 4, 1⟩ .ja (some .jahrestag) = .ja ∧
    verfristet (argKalender .offen) ⟨2026, 3, 15⟩ ⟨2029, 4, 1⟩ .ja (some .volleKalenderjahre) = .nein ∧
    verfristet (argKalender .offen) ⟨2026, 3, 15⟩ ⟨2029, 4, 1⟩ .ja none = .offen ∧
    verfristet (argKalender .offen) ⟨2026, 3, 15⟩ ⟨2030, 2, 1⟩ .ja none = .ja ∧
    verfristet (argKalender .offen) ⟨2026, 3, 15⟩ ⟨2030, 2, 1⟩ .nein none = .nein ∧
    verfristet (argKalender .offen) ⟨2026, 3, 15⟩ ⟨2030, 2, 1⟩ .offen none = .offen ∧
    einwendungsStichtag .volleKalenderjahre ⟨2026, 3, 15⟩ = ⟨2029, 12, 31⟩ ∧
    verfristet (argKalender .offen) ⟨2026, 3, 15⟩ ⟨2029, 12, 31⟩ .ja (some .volleKalenderjahre) = .nein ∧
    verfristet (argKalender .offen) ⟨2026, 3, 15⟩ ⟨2030, 1, 2⟩ .ja (some .volleKalenderjahre) = .ja ∧
    fruehererFristbeginn ⟨1993, 12, 31⟩ = ⟨1994, 1, 1⟩ ∧ fruehererFristbeginn ⟨1994, 1, 2⟩ = ⟨1994, 1, 2⟩ ∧
    fruehererFristbeginn ⟨1994, 6, 1⟩ = ⟨1994, 6, 1⟩ ∧ fruehererFristbeginn ⟨1993, 6, 1⟩ = ⟨1994, 1, 1⟩ ∧
    fruehererFristbeginn ⟨1990, 5, 1⟩ = ⟨1994, 1, 1⟩ ∧ fruehererFristbeginn ⟨1994, 1, 1⟩ = ⟨1994, 1, 1⟩ ∧
    fruehererFristbeginn ⟨2000, 5, 1⟩ = ⟨2000, 5, 1⟩ := by decide +kernel

/-- Fixpreis: sechs Monate ab Bezug oder Angebot, nur wegen offenkundiger Unangemessenheit; ohne schriftliche Vereinbarung nach § 15a
    nicht. -/
theorem fixpreis_einwendung_grenzen :
    fixpreisEinwendung (argKalender .offen) (.p15a true ⟨2026, 3, 16⟩) true ⟨2026, 9, 16⟩ = .ja ∧
    fixpreisEinwendung (argKalender .offen) (.p15a true ⟨2026, 3, 16⟩) true ⟨2026, 9, 17⟩ = .nein ∧
    fixpreisEinwendung (argKalender .offen) (.p15a false ⟨2026, 3, 16⟩) true ⟨2026, 4, 1⟩ = .nein ∧
    fixpreisEinwendung (argKalender .offen) (.p15d ⟨2026, 5, 8⟩) true ⟨2026, 11, 9⟩ = .ja ∧
    fixpreisEinwendung (argKalender .offen) (.p15d ⟨2026, 5, 8⟩) true ⟨2026, 11, 10⟩ = .nein ∧
    fixpreisEinwendung (argKalender .offen) (.p15d ⟨2026, 5, 8⟩) false ⟨2026, 6, 1⟩ = .nein := by decide +kernel

/-- Übersteigen: ein Cent genügt, Gleichheit nicht; die Verpflichtungen zählen nur bei § 15d; die Investitionen mindern den Vergleich. -/
theorem unangemessenheit_grenzen :
    offenkundigUnangemessen18 (.p15d ⟨2026, 1, 1⟩) 100000 100000 0 0 = .nein ∧
    offenkundigUnangemessen18 (.p15d ⟨2026, 1, 1⟩) 100001 100000 0 0 = .ja ∧
    offenkundigUnangemessen18 (.p15d ⟨2026, 1, 1⟩) 100000 100000 0 1 = .ja ∧
    offenkundigUnangemessen18 (.p15a true ⟨2026, 1, 1⟩) 100000 100000 0 1 = .nein ∧
    offenkundigUnangemessen18 (.p15a true ⟨2026, 1, 1⟩) 100000 100000 1 0 = .ja := by decide

/-- Entgelt: drei Jahre ab Bekanntgabe 16. 3. 2026 bis 16. 3. 2029; befristet bis sechs Monate nach Auflösung nach 40 Monaten (46 Monate);
    anerkannte Abrechnung bleibt. Verjährung nur beim befristeten. -/
theorem entgelt_einwendung_grenzen :
    entgeltEinwendungZulaessig (argKalender .offen) ⟨2026, 3, 16⟩ false 0 ⟨2029, 3, 16⟩ .nein = .ja ∧
    entgeltEinwendungZulaessig (argKalender .offen) ⟨2026, 3, 16⟩ false 0 ⟨2029, 3, 17⟩ .nein = .nein ∧
    entgeltEinwendungZulaessig (argKalender .offen) ⟨2026, 3, 16⟩ false 0 ⟨2027, 1, 1⟩ .ja = .nein ∧
    entgeltEinwendungZulaessig (argKalender .offen) ⟨2026, 3, 16⟩ false 0 ⟨2027, 1, 1⟩ .offen = .offen ∧
    entgeltEinwendungsEnde (argKalender .offen) ⟨2026, 3, 16⟩ true 40 = .am (Datum.toTag ⟨2030, 1, 16⟩) ∧
    entgeltEinwendungZulaessig (argKalender .offen) ⟨2026, 3, 16⟩ true 40 ⟨2029, 6, 1⟩ .nein = .ja ∧
    entgeltVerjaehrungsEnde (argKalender .offen) ⟨2026, 3, 16⟩ false = none ∧
    entgeltVerjaehrungsEnde (argKalender .offen) ⟨2026, 3, 16⟩ true = some (.am (Datum.toTag ⟨2036, 3, 17⟩)) := by decide +kernel

/-- Rückforderung: bei unwirksamer Vereinbarung bis zum Ende der Frist, ohne sie sagt Abs 5 nichts; ohne prüffähige Abrechnung keine
    Verfristung. -/
theorem rueckforderung_abs5 :
    rueckforderung (argKalender .offen) .ja ⟨2026, 3, 15⟩ ⟨2029, 3, 15⟩ .ja none = .ja ∧
    rueckforderung (argKalender .offen) .nein ⟨2026, 3, 15⟩ ⟨2029, 3, 15⟩ .ja none = .offen ∧
    rueckforderung (argKalender .offen) .offen ⟨2026, 3, 15⟩ ⟨2029, 3, 15⟩ .ja none = .offen ∧
    rueckforderung (argKalender .offen) .ja ⟨2026, 3, 15⟩ ⟨2030, 2, 1⟩ .ja none = .nein ∧
    rueckforderung (argKalender .offen) .ja ⟨2026, 3, 15⟩ ⟨2030, 2, 1⟩ .nein none = .ja ∧
    rueckforderung (argKalender .offen) .ja ⟨2026, 3, 15⟩ ⟨2030, 2, 1⟩ .offen none = .offen := by decide +kernel

/-- Verfristet und Rückforderung nach Abs 5 schließen einander aus. -/
theorem verfristet_schliesst_rueckforderung_aus (k : Fristkalender) (u : Wertung) (legung tag : Datum) (p : Wertung)
    (l : Option Jahreslesart) (h : verfristet k legung tag p l = .ja) : rueckforderung k u legung tag p l ≠ .ja := by
  unfold rueckforderung
  cases u <;> simp [h, Wertung.nicht]

end AustrianLawLean.WGG.EndabrechnungEinwendungen
