import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.PruefungsberichtBestaetigungsvermerkHaftung
import AustrianLawLean.ZPO.Prozessfaehigkeit
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Aktiengesellschaft: Haftung bei der Gründung, Verzicht und Verjährung (§§ 39 bis 44, 47 AktG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, Aktiengesetz (Gesetzesnummer `10002070`): § 39 (`NOR40109168`), § 40 (`NOR40109169`), § 41 (`NOR40109170`), § 42 (`NOR40109171`), § 43 (`NOR40119920`), § 44 (`NOR40109173`), § 47 (`NOR40109176`); § 43 Vorfassung `NOR40109172` (bis 31. Juli 2010, gerechnet). Gelesene Vorfassungen ohne inhaltlichen Unterschied: `NOR12027285`, `NOR12027286`, `NOR12027287`, `NOR40070137`, `NOR12027290`, `NOR12027293`. Geltungsbeginn der gelesenen Fassungen: 1. August 2009, § 43 1. August 2010. Die §§ 36 bis 38 gibt es in der geltenden Fassung nicht.

Zitate:
* **§ 39 AktG:**
  * § 39 Abs 1 Satz 1: „Die Gründer sind der Gesellschaft als Gesamtschuldner verantwortlich für die Richtigkeit und Vollständigkeit der Angaben, die zum Zwecke der Gründung der Gesellschaft über Übernahme der Aktien, Einzahlung auf die Aktien, Verwendung eingezahlter Beträge, Sondervorteile, Gründungsaufwand, Sacheinlagen und Sachübernahmen gemacht worden sind; sie sind ferner dafür verantwortlich, daß eine zur Annahme von Einzahlungen auf das Grundkapital bestimmte Stelle (§ 49 Abs. 3) hiezu geeignet ist, namentlich die eingezahlten Beträge zur freien Verfügung des Vorstandes stehen.“
  * § 39 Abs 1 Satz 2: „Sie haben, unbeschadet der Verpflichtung zum Ersatz des sonst entstehenden Schadens, fehlende Einzahlungen zu leisten und eine Vergütung, die nicht unter dem Gründungsaufwand aufgenommen ist, zu ersetzen.“
  * § 39 Abs 2: „Wird die Gesellschaft von Gründern durch Einlagen, Sachübernahmen oder Gründungsaufwand vorsätzlich oder aus grober Fahrlässigkeit geschädigt, so sind ihr alle Gründer als Gesamtschuldner zum Ersatz verpflichtet.“
  * § 39 Abs 3: „Von diesen Verpflichtungen ist ein Gründer befreit, wenn er die die Ersatzpflicht begründenden Tatsachen weder kannte noch bei Anwendung der Sorgfalt eines ordentlichen Geschäftsmanns kennen mußte.“
  * § 39 Abs 4: „Entsteht durch Zahlungsunfähigkeit eines Aktionärs der Gesellschaft ein Ausfall, so sind ihr zum Ersatz als Gesamtschuldner die Gründer verpflichtet, die die Beteiligung des Aktionärs in Kenntnis seiner Zahlungsunfähigkeit angenommen haben.“
  * § 39 Abs 5 Satz 1: „Neben den Gründern sind in gleicher Weise Personen verantwortlich, für deren Rechnung die Gründer Aktien übernommen haben.“
  * § 39 Abs 5 Satz 2: „Sie können sich auf ihre eigene Unkenntnis nicht wegen solcher Umstände berufen, die ein für ihre Rechnung handelnder Gründer kannte oder kennen mußte.“
* **§ 40 AktG:**
  * § 40 Satz 1: „Als Gesamtschuldner mit den Gründern und den Personen, für deren Rechnung die Gründer Aktien übernommen haben, ist der Gesellschaft zum Schadenersatz verpflichtet:“
  * § 40 Z 1: „wer bei Empfang einer vorschriftswidrig in den Gründungsaufwand nicht aufgenommenen Vergütung wußte oder den Umständen nach annehmen mußte, daß die Verheimlichung beabsichtigt oder erfolgt war, oder wer zur Verheimlichung wissentlich mitgewirkt hat,“
  * § 40 Z 2: „wer im Fall einer vorsätzlichen oder grobfahrlässigen Schädigung der Gesellschaft durch Einlagen oder Sachübernahmen an der Schädigung wissentlich mitgewirkt hat,“
  * § 40 Z 3: „wer vor Eintragung der Gesellschaft in das Firmenbuch oder in den ersten zwei Jahren nach der Eintragung die Aktien öffentlich ankündigt, um sie in den Verkehr einzuführen, wenn er die Unrichtigkeit oder Unvollständigkeit der Angaben, die zum Zwecke der Gründung der Gesellschaft gemacht worden sind (§ 39 Abs. 1), oder die Schädigung der Gesellschaft durch Einlagen oder Sachübernahmen kannte oder bei Anwendung der Sorgfalt eines ordentlichen Geschäftsmanns kennen mußte.“
* **§ 41 AktG:**
  * § 41: „Mitglieder des Vorstands und des Aufsichtsrats, die bei der Gründung ihre Sorgfaltspflicht außer acht lassen, sind der Gesellschaft für den ihr daraus entstehenden Schaden als Gesamtschuldner verantwortlich; sie sind dafür verantwortlich, daß eine zur Annahme von Einzahlungen auf die Aktien bestimmte Stelle (§ 49 Abs. 3) hiezu geeignet ist, namentlich die eingezahlten Beträge zur freien Verfügung des Vorstands stehen.“
* **§ 42 AktG:**
  * § 42: „Für die Ersatzpflicht des Gründungsprüfers gilt § 275 Abs. 1 bis 4 UGB sinngemäß.“
* **§ 43 AktG:**
  * § 43 Satz 1: „Die Gesellschaft kann auf Ersatzansprüche gegen die Gründer, die neben diesen haftenden Personen und gegen die Mitglieder des Vorstands und des Aufsichtsrats (§§ 39 bis 41) erst nach fünf Jahren seit der Eintragung der Gesellschaft in das Firmenbuch und nur dann verzichten oder sich darüber vergleichen, wenn die Hauptversammlung zustimmt und nicht eine Minderheit, deren Anteile zwanzig vom Hundert des Grundkapitals erreichen, widerspricht.“
  * § 43 Satz 2: „Die zeitliche Beschränkung gilt nicht, wenn der Ersatzpflichtige zahlungsunfähig oder überschuldet ist und sich zur Überwindung der Zahlungsunfähigkeit oder Überschuldung mit seinen Gläubigern vergleicht.“
* **§ 44 AktG:**
  * § 44: „Ersatzansprüche der Gesellschaft nach den §§ 39 bis 42 verjähren in fünf Jahren seit der Eintragung der Gesellschaft in das Firmenbuch.“
* **§ 47 AktG:**
  * § 47 Satz 1: „Für die Nachgründung gelten die §§ 39, 40, 42 bis 44 über die Ersatzansprüche der Gesellschaft.“
  * § 47 Satz 2: „An die Stelle der Gründer treten die Mitglieder des Vorstands und des Aufsichtsrats; sie haben die Sorgfalt eines ordentlichen und gewissenhaften Geschäftsleiters anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz, nur Rechtssätze: § 39 (0 Treffer), § 40 (0), § 41 (0), § 42 (4, alle gelesen), § 43 (0), § 44 (3, alle gelesen), § 47 (0); Stichwort ‚Gründerhaftung Aktiengesellschaft‘ (0). VwGH und VfGH: nicht abgefragt.

* § 42, OGH **RS0135426** (`ECLI:AT:OGH0002:2025:RS0135426`, 6Ob214/24z): »Der Sacheinlageprüfer haftet der Gesellschaft für die Differenz zwischen zu hoch bestätigtem und tatsächlichem Wert der Sacheinlage.« Einordnung: ergangen zur Sacheinlage bei der Kapitalerhöhung (§ 150 AktG), nicht zur Gründung; nicht gerechnet.
* § 42, OGH **RS0135503** (`ECLI:AT:OGH0002:2025:RS0135503`, 6Ob196/24b): »Der Sacheinlageprüfer, der die gebotene Sorgfalt vernachlässigt und deshalb einen unrichtigen Prüfbericht verfasst, wird einem Dritten, der im Vertrauen auf die Verlässlichkeit des Sacheinlageprüfberichts disponiert hat und dadurch einen Schaden erleidet, ersatzpflichtig.« Einordnung: Haftung gegenüber Dritten; § 42 regelt nur die Ersatzpflicht gegenüber der Gesellschaft (sinngemäß § 275 UGB), die Dritthaftung ist nicht gerechnet.
* § 42, OGH **RS0123693** (`ECLI:AT:OGH0002:2008:RS0123693`, 1Ob128/07s) und **RS0120539** (`ECLI:AT:OGH0002:2006:RS0120539`,
  6Ob39/06p): beide zur Sacheinlageprüfung bei der Kapitalerhöhung (§ 150 AktG): kein Anspruch der solventen
  Ein-Aktionärs-Gesellschaft auf den vollen Wert, keine Haftung gegenüber dem Sacheinleger. Nicht gerechnet.
* § 44, OGH **RS0128186** (`ECLI:AT:OGH0002:2012:RS0128186`, 1Ob35/12x): »§ 275 Abs 5 UGB gilt auch gegenüber
  geschädigten Dritten.« Einordnung: Dritthaftung des Prüfers; nicht gerechnet.
* § 44, OGH **RS0128185** (`ECLI:AT:OGH0002:2012:RS0128185`, 10Ob88/11f): »In gleicher Weise wie die (objektiven, von der Kenntnis des Schadens und Schädigers unabhängigen) Fristen gemäß § 275 Abs 5 UGB und § 44 AktG (die nicht nur die kurze, sondern auch die lange Frist des § 1489 ABGB verdrängen) analog auf die Dritthaftung eines Abschluss- oder Gründungs-(Sacheinlagen‑)prüfers anzuwenden sind, ist auch die Präklusivfrist des § 11 Abs 7 KMG (hier: in der Fassung vor der KMG-Novelle 2005, BGBl I 2005/78) für die Verfristung der besonderen Haftung des Prospektkontrollors nach allgemeinen Grundsätzen des Zivilrechts maßgebend.« Einordnung: stützt, dass die Frist des § 44 von der Kenntnis unabhängig ist; die Analogie auf die Prospektkontrolle ist nicht gerechnet.
* § 44, OGH **RS0049330** (`ECLI:AT:OGH0002:1994:RS0049330`, 8Ob629/93), zur Bankbestätigung nach § 29 AktG: »In beiden Fällen verjähren die Ansprüche gegen die Bank in fünf Jahren ab Eintragung der Gesellschaft bzw ab Eintragung der Kapitalerhöhung.« Einordnung: Ansprüche gegen die Bank sind nicht Gegenstand der §§ 39 bis 42; nicht gerechnet.

## Spannungen

**Wortlautfragen (§ 43 und § 47):**

* **Ungeeignete Stelle beim Organ (§ 41):** Der zweite Halbsatz macht Vorstand und Aufsichtsrat für die Eignung der Einzahlungsstelle verantwortlich, ohne Sorgfaltsverstoß oder Schaden zu nennen. `organHaftung41` rechnet die Haftung allein aus der Ungeeignetheit; man kann auch beides dazulesen.
* Ob die fünfjährige Sperre und die Verjährung bei der Nachgründung ab der Eintragung der Gesellschaft oder ab dem Nachgründungsvorgang laufen, sagt § 47 mit ‚gelten die §§ 39, 40, 42 bis 44‘ nicht. Die Funktionen nehmen den Beginn als Eingabe.

## Befunde

* **Jede Person mit eigenem Maß (`verschulden_je_person_ag39`):** Gründer haften für die Angaben, außer sie wussten nichts und mussten auch nichts wissen. Wer eine heimliche Vergütung nimmt, haftet nur, wenn er die Verheimlichung wusste oder annehmen musste. Wer bei einer Schädigung mitwirkt, haftet nur bei Wissen. Wer die Aktien bewirbt, haftet schon bei bloßem Kennenmüssen, aber nur vor der Eintragung oder in den ersten zwei Jahren danach.
* **Befreiung nur für Abs 1 und 2 (`ausfall_ohne_befreiung_ag39`):** Wer die Beteiligung eines zahlungsunfähigen Aktionärs kannte und annahm, haftet für den Ausfall; die Entschuldigung des Abs 3 hilft dort nicht.
* **Verzicht und Vergleich (`verzicht_sperre_ag43`):** Fünf Jahre seit der Eintragung, Zustimmung der Hauptversammlung und kein Widerspruch von 20 Prozent des Grundkapitals. Nur die Zeit fällt weg, wenn der Ersatzpflichtige zahlungsunfähig oder überschuldet ist und sich deshalb mit den Gläubigern vergleicht.
* **Verjährung ab Eintragung (`verjaehrung_ab_eintragung_ag44`):** Die Ansprüche verjähren fünf Jahre nach der Eintragung, auch wenn die Gesellschaft von Schaden und Schädiger nichts weiß.

**Annahmen:** (1) Beträge in Cent. (2) ‚Kannte‘, ‚kennen mußte‘, ‚vorsätzlich‘, ‚grob fahrlässig‘, ‚unrichtig‘ und ‚Sorgfalt außer acht‘ sind Wertungen. (3) Ein freies Ende der Verjährungsfrist rückt nach Art 5 EuFrÜb (Klage ist eine Handlung). (4) ‚Erst nach fünf Jahren‘ meint Tage nach dem fünften Jahrestag. (5) Die ungeeignete Einzahlungsstelle genügt bei Vorstand und Aufsichtsrat ohne Sorgfaltsverstoß und Schaden (§ 41, Lesart).

## Nicht modelliert

* Die Haftung gegenüber Dritten (RS0135503) und die Haftung der Bank (RS0049330).
* Die Höhe des nach § 42 zu ersetzenden Schadens im Einzelnen; die Höchstbeträge des § 275 Abs 2 kommen aus dem Modul zum UGB.
* Aus § 275 Abs 1 bis 4 UGB die Verschwiegenheit und das Verwertungsverbot. Dass die Ersatzpflicht vertraglich weder
  ausgeschlossen noch beschränkt werden kann (Abs 4), steht im Modul zum UGB (`haftungsvereinbarungWirksam`).
* Wer Gründer, Vorstand oder Aufsichtsrat ist.
* @nicht-modelliert p47/t1/satz2: Der Sorgfaltsmaßstab des Geschäftsleiters statt des Geschäftsmanns ändert nur, wie die Wertung ‚musste kennen‘ zu beurteilen ist; er steht bei `Wissen39`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 39, 40, 41, 42, 43, 44, 47 AktG, OGH RS0135426, RS0135503, RS0123693, RS0120539, RS0128186, RS0128185, RS0049330 | `verschulden_je_person_ag39`, `ausfall_ohne_befreiung_ag39`, `verzicht_sperre_ag43`, `verjaehrung_ab_eintragung_ag44`

namespace AustrianLawLean.AktG.Gruendungshaftung39

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.UGB.PruefungsberichtBestaetigungsvermerkHaftung (haftungsgrenzeEuro Grenze)
open AustrianLawLean.UGB.Rechnungslegung (Merkmale)

/-- Erster Tag der gelesenen Fassung der §§ 39 bis 42, 44 und 47. -/
def ab39 : Datum := ⟨2009, 8, 1⟩
/-- Erster Tag der gelesenen Fassung des § 43 (mit der Überschuldung). -/
def ab43 : Datum := ⟨2010, 8, 1⟩

private def gelesen {α : Type} (ab tag : Datum) (x : α) : Option α := if Datum.lt tag ab then none else some x

/-- Die Folge: Die Haftung besteht (`ja`), es folgt nichts (`nein`) oder es ist offen. -/
private def haftung (w : Wertung) : Ausgang :=
  match w with
  | .ja => .besteht
  | .nein => .nichtGeregelt
  | .offen => .offen

/-! ## Gründer und Hintermänner (§ 39) -/

/-- Was ein Gründer wusste oder wissen musste (§ 39 Abs 3 und Abs 5 Satz 2). -/
structure Wissen39 where
  /-- Er kannte die die Ersatzpflicht begründenden Tatsachen. -/
  kannte : Wertung
  /-- Er musste sie bei der Sorgfalt eines ordentlichen Geschäftsmanns kennen (bei der Nachgründung: eines ordentlichen
      und gewissenhaften Geschäftsleiters, § 47 Satz 2). -/
  mussteKennen : Wertung
  deriving DecidableEq

/-- Die Befreiung nach § 39 Abs 3 greift nur, wenn er weder kannte noch kennen musste. -/
def befreit39 (w : Wissen39) : Wertung := Wertung.und (Wertung.nicht w.kannte) (Wertung.nicht w.mussteKennen)

/-- Für den Hintermann zählt neben dem eigenen Wissen das des für ihn handelnden Gründers (§ 39 Abs 5 Satz 2). -/
def wissenHintermann39 (eigenes gruender : Wissen39) : Wissen39 :=
  { kannte := Wertung.oder eigenes.kannte gruender.kannte,
    mussteKennen := Wertung.oder eigenes.mussteKennen gruender.mussteKennen }

/-- **§ 39 Abs 1 Satz 1 und Abs 3:** Haftet ein Gründer (Gesamtschuldner) für die Angaben zum Zweck der Gründung
    (Übernahme, Einzahlung, Verwendung, Sondervorteile, Gründungsaufwand, Sacheinlagen, Sachübernahmen) oder dafür, dass
    die Einzahlungsstelle ungeeignet ist (§ 49 Abs 3, die Beträge stehen nicht zur freien Verfügung)?
    @key 10002070/p39/abs1/satz1
    @key 10002070/p39/abs3 -/
def angabenHaftung39 (tag : Datum) (angabenUnrichtigOderUnvollstaendig stelleUngeeignet : Wertung) (w : Wissen39) :
    Option Ausgang :=
  gelesen ab39 tag
    (haftung (Wertung.und (Wertung.oder angabenUnrichtigOderUnvollstaendig stelleUngeeignet)
      (Wertung.nicht (befreit39 w))))

/-- **§ 39 Abs 2 und 3:** Haftet ein Gründer, weil die Gesellschaft durch Einlagen, Sachübernahmen oder Gründungsaufwand
    vorsätzlich oder aus grober Fahrlässigkeit (von Gründern) geschädigt wurde? Alle Gründer haften, außer der einzelne
    wusste nichts und musste nichts wissen.
    @key 10002070/p39/abs2 -/
def schaedigungHaftung39 (tag : Datum) (vonGruendernVorsaetzlichOderGrobGeschaedigt : Wertung) (w : Wissen39) :
    Option Ausgang :=
  gelesen ab39 tag
    (haftung (Wertung.und vonGruendernVorsaetzlichOderGrobGeschaedigt (Wertung.nicht (befreit39 w))))

/-- **§ 39 Abs 1 Satz 2 und Abs 3:** Was schuldet ein nach Abs 1 haftender Gründer in Geld: die fehlenden Einzahlungen und
    die nicht als Gründungsaufwand aufgenommene Vergütung, ‚unbeschadet‘ des sonst entstehenden Schadens (also zusätzlich).
    Wer befreit ist, schuldet `0`. `none`: offen oder kein Haftungsgrund.
    @key 10002070/p39/abs1/satz2 -/
def gruenderSchuld39 (tag : Datum) (angaben stelle : Wertung) (w : Wissen39)
    (fehlendeEinzahlungen verdeckteVerguetung sonstigerSchaden : Nat) : Option Nat :=
  match angabenHaftung39 tag angaben stelle w with
  | some .besteht => some (fehlendeEinzahlungen + verdeckteVerguetung + sonstigerSchaden)
  | some _ => if befreit39 w = .ja then some 0 else none
  | none => none

/-- **§ 39 Abs 4:** Haftet ein Gründer für den Ausfall durch die Zahlungsunfähigkeit eines Aktionärs? Nur wenn er die
    Beteiligung dieses Aktionärs in Kenntnis seiner Zahlungsunfähigkeit angenommen hat. Die Befreiung des Abs 3 gilt
    ‚von diesen Verpflichtungen‘ der Abs 1 und 2 und hier nicht.
    @key 10002070/p39/abs4 -/
def ausfallHaftung39 (tag : Datum) (ausfallDurchZahlungsunfaehigkeit : Wertung) (beteiligungInKenntnisAngenommen : Wertung) :
    Option Ausgang :=
  gelesen ab39 tag (haftung (Wertung.und ausfallDurchZahlungsunfaehigkeit beteiligungInKenntnisAngenommen))

/-- Der Fall, in dem die Gründer nach § 39 haften. -/
inductive Haftungsfall39 where
  /-- Abs 1: unrichtige Angaben oder ungeeignete Einzahlungsstelle. -/
  | angaben (angaben stelle : Wertung)
  /-- Abs 2: Schädigung durch Einlagen, Sachübernahmen oder Gründungsaufwand. -/
  | schaedigung (vonGruendernVorsaetzlichOderGrobGeschaedigt : Wertung)
  /-- Abs 4: Ausfall durch Zahlungsunfähigkeit, Beteiligung in Kenntnis angenommen. -/
  | ausfall (ausfallDurchZahlungsunfaehigkeit beteiligungInKenntnisAngenommen : Wertung)
  deriving DecidableEq

/-- **§ 39 Abs 5:** Wer haftet ‚in gleicher Weise‘ neben den Gründern? Die Person, für deren Rechnung ein Gründer Aktien
    übernommen hat, in jedem Fall des § 39. Ihr wird das Wissen und Wissenmüssen des für sie handelnden Gründers
    zugerechnet; für den Ausfall (Abs 4) gibt es keine Befreiung.
    @key 10002070/p39/abs5/satz1
    @key 10002070/p39/abs5/satz2 -/
def hintermannHaftung39 (tag : Datum) (fuerSeineRechnungUebernommen : Bool) (fall : Haftungsfall39)
    (eigenes gruender : Wissen39) : Option Ausgang :=
  if !fuerSeineRechnungUebernommen then gelesen ab39 tag .nichtGeregelt
  else match fall with
    | .angaben a s => angabenHaftung39 tag a s (wissenHintermann39 eigenes gruender)
    | .schaedigung g => schaedigungHaftung39 tag g (wissenHintermann39 eigenes gruender)
    | .ausfall a k => ausfallHaftung39 tag a k

/-- **§ 39 Abs 5 mit Abs 1 Satz 2:** Was schuldet die Person, für deren Rechnung übernommen wurde, in Geld? Wie der Gründer,
    mit dem zugerechneten Wissen; ohne Übernahme für ihre Rechnung nichts nach dieser Bestimmung (`none`).
    @key 10002070/p39/abs5/satz1 -/
def hintermannSchuld39 (tag : Datum) (fuerSeineRechnungUebernommen : Bool) (angaben stelle : Wertung)
    (eigenes gruender : Wissen39) (fehlendeEinzahlungen verdeckteVerguetung sonstigerSchaden : Nat) : Option Nat :=
  if !fuerSeineRechnungUebernommen then none
  else gruenderSchuld39 tag angaben stelle (wissenHintermann39 eigenes gruender) fehlendeEinzahlungen verdeckteVerguetung
    sonstigerSchaden

/-! ## Andere Personen (§ 40) -/

/-- **§ 40 Z 1:** Haftet, wer eine nicht in den Gründungsaufwand aufgenommene Vergütung empfängt und weiß oder annehmen
    muss, dass die Verheimlichung beabsichtigt oder erfolgt ist, oder wer wissentlich zur Verheimlichung mitwirkt.
    @key 10002070/p40/t1/satz1
    @key 10002070/p40/z1 -/
def verheimlicherHaftet40 (tag : Datum) (verguetungEmpfangen : Bool) (wussteOderAnnehmenMusste wissentlichMitgewirkt : Wertung) :
    Option Ausgang :=
  gelesen ab39 tag
    (haftung (Wertung.oder (Wertung.und (Wertung.ofBool verguetungEmpfangen) wussteOderAnnehmenMusste)
      wissentlichMitgewirkt))

/-- **§ 40 Z 2:** Haftet, wer an einer vorsätzlichen oder grobfahrlässigen Schädigung durch Einlagen oder
    Sachübernahmen wissentlich mitgewirkt hat.
    @key 10002070/p40/z2 -/
def mitwirkenderHaftet40 (tag : Datum) (vorsaetzlichOderGrobGeschaedigt wissentlichMitgewirkt : Wertung) : Option Ausgang :=
  gelesen ab39 tag (haftung (Wertung.und vorsaetzlichOderGrobGeschaedigt wissentlichMitgewirkt))

/-- **§ 40 Z 3:** Haftet, wer die Aktien öffentlich ankündigt, um sie in den Verkehr einzuführen, vor der Eintragung oder
    in den ersten zwei Jahren danach, und die Unrichtigkeit der Gründungsangaben oder die Schädigung durch Einlagen oder
    Sachübernahmen kannte oder kennen musste. `eintragung = none`: noch nicht eingetragen.
    @key 10002070/p40/z3 -/
def ankuendigerHaftet40 (tag : Datum) (angekuendigt : Datum) (eintragung : Option Datum) (zumInverkehrbringen : Bool)
    (kannteOderKennenMusste : Wertung) : Option Ausgang :=
  let zeit : Bool := match eintragung with
    | none => true
    | some e => Datum.le angekuendigt (Datum.plusJahre e 2)
  gelesen ab39 tag
    (haftung (Wertung.und (Wertung.ofBool (zumInverkehrbringen && zeit)) kannteOderKennenMusste))

/-! ## Vorstand, Aufsichtsrat, Gründungsprüfer (§§ 41, 42) -/

/-- **§ 41:** Haften Mitglieder des Vorstands oder Aufsichtsrats (Gesamtschuldner)? Wenn sie bei der Gründung ihre
    Sorgfaltspflicht außer acht lassen und daraus ein Schaden entsteht, oder wenn die Einzahlungsstelle ungeeignet ist.
    @key 10002070/p41/t1 -/
def organHaftung41 (tag : Datum) (sorgfaltAusserAcht schadenDaraus stelleUngeeignet : Wertung) : Option Ausgang :=
  gelesen ab39 tag (haftung (Wertung.oder (Wertung.und sorgfaltAusserAcht schadenDaraus) stelleUngeeignet))

/-- **§ 42 mit § 275 Abs 2 UGB (sinngemäß):** Wie viel ersetzt der Gründungsprüfer für einen Schaden in Euro? Nichts ohne
    vorsätzliche oder fahrlässige Pflichtverletzung; bei bloßer Fahrlässigkeit höchstens die Grenze nach der
    Größenklasse der Gesellschaft (`haftungsgrenzeEuro` im Modul zum UGB), bei Vorsatz oder Kenntnis der Befangenheit
    unbeschränkt.
    @key 10002070/p42/t1 -/
def prueferErsatz42 (tag : Datum) (verletzt : Bool) (m : Merkmale) (nurFahrlaessig befangen : Bool) (schadenEuro : Nat) :
    Option Nat :=
  gelesen ab39 tag
    (if !verletzt then 0
     else match haftungsgrenzeEuro m nurFahrlaessig befangen with
       | .unbeschraenkt => schadenEuro
       | .hoechstens g => min schadenEuro g)

/-! ## Verzicht und Vergleich (§ 43), Verjährung (§ 44) -/

/-- Die Lage bei einem Verzicht oder Vergleich. `eigene` ist der Ersatzpflichtige. -/
structure Verzicht43 where
  /-- Tag des Verzichts oder Vergleichs. -/
  tag : Datum
  /-- Tag der Eintragung der Gesellschaft (bei der Nachgründung: nach der Lesart der Frage gewählt). -/
  eintragung : Datum
  /-- Die Hauptversammlung stimmt zu. -/
  zustimmung : Bool
  /-- Grundkapital in Cent. -/
  grundkapital : Nat
  /-- Anteile der widersprechenden Minderheit in Cent. -/
  widerspruch : Nat
  /-- Der Ersatzpflichtige ist zahlungsunfähig. -/
  zahlungsunfaehig : Bool
  /-- Der Ersatzpflichtige ist überschuldet (zählt ab dem 1. August 2010). -/
  ueberschuldet : Bool
  /-- Er vergleicht sich zur Überwindung (bis Juli 2010: zur Abwendung oder Beseitigung des Konkurses) mit seinen
      Gläubigern. -/
  vergleichtSichMitGlaeubigern : Bool
  deriving DecidableEq

/-- Fällt die Zeitsperre weg (§ 43 Satz 2)? Seit August 2010 bei Zahlungsunfähigkeit oder Überschuldung, davor nur bei
    Zahlungsunfähigkeit, jeweils mit dem Vergleich mit den Gläubigern. -/
def zeitsperreEntfaellt43 (v : Verzicht43) : Bool :=
  (v.zahlungsunfaehig || (v.ueberschuldet && !Datum.lt v.tag ab43)) && v.vergleichtSichMitGlaeubigern

/-- **§ 43 Satz 1 und 2:** Darf die Gesellschaft auf Ersatzansprüche verzichten oder sich vergleichen? Erst nach fünf
    Jahren seit der Eintragung (außer im Fall des Satzes 2), nur mit Zustimmung der Hauptversammlung und wenn keine
    Minderheit widerspricht, deren Anteile 20 Prozent erreichen. Vor dem 1. August 2009: keine Antwort.
    @key 10002070/p43/t1/satz1
    @key 10002070/p43/t1/satz2 -/
def verzichtErlaubt43 (v : Verzicht43) : Option Ausgang :=
  if v.grundkapital = 0 then none
  else gelesen ab39 v.tag
    (if (Datum.lt (Datum.plusJahre v.eintragung 5) v.tag ∨ zeitsperreEntfaellt43 v = true) ∧ v.zustimmung = true ∧
        ¬ v.grundkapital ≤ 5 * v.widerspruch then .besteht
     else .ausgeschlossen)

/-- **§ 44:** Ist eine Klage am Tag `klage` rechtzeitig? Die Ansprüche nach den §§ 39 bis 42 verjähren fünf Jahre seit
    der Eintragung, ohne Rücksicht auf die Kenntnis. Ein freies Ende rückt. Klage vor der Eintragung: rechtzeitig.
    @key 10002070/p44/t1 -/
def klageRechtzeitig44 (k : Fristkalender) (eintragung klage : Datum) : Option Wertung :=
  gelesen ab39 klage ((AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .zivilrecht k eintragung (fun d => Datum.plusJahre d 5)).rechtzeitig klage.toTag)

/-! ## Nachgründung (§ 47) -/

/-- Die Ersatzvorschriften, die § 47 nennt oder nicht nennt. -/
inductive Vorschrift47 where
  | p39 | p40 | p41 | p42 | p43 | p44
  deriving DecidableEq, Repr

/-- **§ 47 Satz 1:** Gilt die Vorschrift für die Nachgründung? Die §§ 39, 40, 42 bis 44 ja, § 41 nennt der Text nicht.
    @key 10002070/p47/t1/satz1 -/
def giltBeiNachgruendung47 : Vorschrift47 → Ausgang
  | .p41 => .nichtGeregelt
  | _ => .besteht

/-! ## Sätze -/

/-- Jede Person hat ihr eigenes Maß: der Gründer haftet schon bei bloßem Kennenmüssen und ist nur bei Nichtwissen und
    Nichtwissenmüssen befreit; der Verheimlicher braucht das Wissen oder Annehmenmüssen beim Empfang; der Mitwirkende
    wissentliches Mitwirken; der Ankündiger nur Kennenmüssen, aber nur bis zwei Jahre nach der Eintragung. -/
theorem verschulden_je_person_ag39 :
    angabenHaftung39 ⟨2026, 1, 1⟩ .ja .nein { kannte := .nein, mussteKennen := .nein } = some .nichtGeregelt ∧
    angabenHaftung39 ⟨2026, 1, 1⟩ .ja .nein { kannte := .nein, mussteKennen := .ja } = some .besteht ∧
    angabenHaftung39 ⟨2026, 1, 1⟩ .nein .ja { kannte := .ja, mussteKennen := .nein } = some .besteht ∧
    angabenHaftung39 ⟨2026, 1, 1⟩ .nein .nein { kannte := .ja, mussteKennen := .ja } = some .nichtGeregelt ∧
    angabenHaftung39 ⟨2026, 1, 1⟩ .ja .nein { kannte := .nein, mussteKennen := .offen } = some .offen ∧
    schaedigungHaftung39 ⟨2026, 1, 1⟩ .ja { kannte := .nein, mussteKennen := .nein } = some .nichtGeregelt ∧
    schaedigungHaftung39 ⟨2026, 1, 1⟩ .ja { kannte := .ja, mussteKennen := .nein } = some .besteht ∧
    schaedigungHaftung39 ⟨2026, 1, 1⟩ .nein { kannte := .ja, mussteKennen := .ja } = some .nichtGeregelt ∧
    verheimlicherHaftet40 ⟨2026, 1, 1⟩ true .ja .nein = some .besteht ∧
    verheimlicherHaftet40 ⟨2026, 1, 1⟩ false .ja .nein = some .nichtGeregelt ∧
    verheimlicherHaftet40 ⟨2026, 1, 1⟩ false .nein .ja = some .besteht ∧
    mitwirkenderHaftet40 ⟨2026, 1, 1⟩ .ja .ja = some .besteht ∧
    mitwirkenderHaftet40 ⟨2026, 1, 1⟩ .ja .nein = some .nichtGeregelt ∧
    mitwirkenderHaftet40 ⟨2026, 1, 1⟩ .nein .ja = some .nichtGeregelt ∧
    organHaftung41 ⟨2026, 1, 1⟩ .ja .ja .nein = some .besteht ∧
    organHaftung41 ⟨2026, 1, 1⟩ .ja .nein .nein = some .nichtGeregelt ∧
    organHaftung41 ⟨2026, 1, 1⟩ .nein .nein .ja = some .besteht ∧
    angabenHaftung39 ⟨2009, 7, 31⟩ .ja .nein { kannte := .ja, mussteKennen := .ja } = none ∧
    angabenHaftung39 ⟨2009, 8, 1⟩ .ja .nein { kannte := .ja, mussteKennen := .ja } = some .besteht := by
  decide

/-- Die Ankündigung zum Inverkehrbringen: bis zum zweiten Jahrestag der Eintragung (einschließlich) und vor der
    Eintragung; ohne Zweck oder ohne Kennenmüssen nichts. -/
theorem ankuendiger_zwei_jahre_ag40 :
    ankuendigerHaftet40 ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2024, 6, 1⟩) true .ja = some .besteht ∧
    ankuendigerHaftet40 ⟨2026, 1, 1⟩ ⟨2026, 6, 2⟩ (some ⟨2024, 6, 1⟩) true .ja = some .nichtGeregelt ∧
    ankuendigerHaftet40 ⟨2026, 1, 1⟩ ⟨2026, 6, 2⟩ none true .ja = some .besteht ∧
    ankuendigerHaftet40 ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2024, 6, 1⟩) false .ja = some .nichtGeregelt ∧
    ankuendigerHaftet40 ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ (some ⟨2024, 6, 1⟩) true .nein = some .nichtGeregelt := by
  decide

/-- Wer die Zahlungsunfähigkeit kannte und die Beteiligung annahm, haftet für den Ausfall, gleich was er sonst wissen
    musste (Abs 3 gilt dort nicht); ohne Kenntnis oder ohne Ausfall nichts. -/
theorem ausfall_ohne_befreiung_ag39 :
    ausfallHaftung39 ⟨2026, 1, 1⟩ .ja .ja = some .besteht ∧
    ausfallHaftung39 ⟨2026, 1, 1⟩ .ja .nein = some .nichtGeregelt ∧
    ausfallHaftung39 ⟨2026, 1, 1⟩ .nein .ja = some .nichtGeregelt ∧
    gruenderSchuld39 ⟨2026, 1, 1⟩ .ja .nein { kannte := .ja, mussteKennen := .nein } 100 20 3 = some 123 ∧
    gruenderSchuld39 ⟨2026, 1, 1⟩ .ja .nein { kannte := .nein, mussteKennen := .nein } 100 20 3 = some 0 ∧
    gruenderSchuld39 ⟨2026, 1, 1⟩ .nein .nein { kannte := .ja, mussteKennen := .ja } 100 20 3 = none ∧
    gruenderSchuld39 ⟨2026, 1, 1⟩ .offen .nein { kannte := .ja, mussteKennen := .ja } 100 20 3 = none := by
  decide

/-- Der Hintermann haftet, wenn er selbst oder der Gründer für ihn wusste oder wissen musste; er haftet nicht, wenn
    keine Aktien für seine Rechnung übernommen wurden. -/
theorem hintermann_wissen_zugerechnet_ag39 :
    let n : Wissen39 := { kannte := .nein, mussteKennen := .nein }
    let k : Wissen39 := { kannte := .ja, mussteKennen := .nein }
    let m : Wissen39 := { kannte := .nein, mussteKennen := .ja }
    hintermannHaftung39 ⟨2026, 1, 1⟩ true (.angaben .ja .nein) n k = some .besteht ∧
    hintermannHaftung39 ⟨2026, 1, 1⟩ true (.angaben .ja .nein) n n = some .nichtGeregelt ∧
    hintermannHaftung39 ⟨2026, 1, 1⟩ true (.angaben .ja .nein) n m = some .besteht ∧
    hintermannHaftung39 ⟨2026, 1, 1⟩ true (.angaben .ja .nein) k n = some .besteht ∧
    hintermannHaftung39 ⟨2026, 1, 1⟩ true (.schaedigung .ja) n m = some .besteht ∧
    hintermannHaftung39 ⟨2026, 1, 1⟩ true (.schaedigung .ja) n n = some .nichtGeregelt ∧
    hintermannHaftung39 ⟨2026, 1, 1⟩ true (.ausfall .ja .ja) n n = some .besteht ∧
    hintermannHaftung39 ⟨2026, 1, 1⟩ true (.ausfall .ja .nein) k k = some .nichtGeregelt ∧
    hintermannHaftung39 ⟨2026, 1, 1⟩ false (.angaben .ja .nein) k k = some .nichtGeregelt ∧
    hintermannHaftung39 ⟨2009, 7, 31⟩ false (.angaben .ja .nein) k k = none ∧
    hintermannSchuld39 ⟨2026, 1, 1⟩ true .ja .nein n k 100 20 3 = some 123 ∧
    hintermannSchuld39 ⟨2026, 1, 1⟩ true .ja .nein n n 100 20 3 = some 0 ∧
    hintermannSchuld39 ⟨2026, 1, 1⟩ false .ja .nein k k 100 20 3 = none := by
  decide

/-- Der Gründungsprüfer: ohne Pflichtverletzung nichts, bei Fahrlässigkeit in einer kleinen Gesellschaft höchstens zwei
    Millionen Euro, bei Vorsatz oder bekannter Befangenheit der ganze Schaden. -/
theorem pruefer_grenze_ag42 :
    prueferErsatz42 ⟨2026, 1, 1⟩ true { bilanzsumme := 1000000, umsatz := 1000000, arbeitnehmer := 5 } true false 3000000 =
      some 2000000 ∧
    prueferErsatz42 ⟨2026, 1, 1⟩ true { bilanzsumme := 1000000, umsatz := 1000000, arbeitnehmer := 5 } true false 1000000 =
      some 1000000 ∧
    prueferErsatz42 ⟨2026, 1, 1⟩ true { bilanzsumme := 1000000, umsatz := 1000000, arbeitnehmer := 5 } false false 3000000 =
      some 3000000 ∧
    prueferErsatz42 ⟨2026, 1, 1⟩ true { bilanzsumme := 1000000, umsatz := 1000000, arbeitnehmer := 5 } true true 3000000 =
      some 3000000 ∧
    prueferErsatz42 ⟨2026, 1, 1⟩ false { bilanzsumme := 1000000, umsatz := 1000000, arbeitnehmer := 5 } false false 3000000 =
      some 0 := by
  decide

/-- Fünf Jahre seit der Eintragung am 1. März 2020: am 1. März 2025 noch gesperrt, am 2. März 2025 offen. Genau 20
    Prozent Widerspruch sperren, ein Cent weniger nicht; ohne Zustimmung nie. Die Zeit fällt nur bei Zahlungsunfähigkeit
    oder Überschuldung mit Gläubigervergleich weg, die Überschuldung erst ab dem 1. August 2010. -/
theorem verzicht_sperre_ag43 :
    let v : Verzicht43 := {
      tag := ⟨2025, 3, 2⟩, eintragung := ⟨2020, 3, 1⟩, zustimmung := true, grundkapital := 7000000,
      widerspruch := 1399999, zahlungsunfaehig := false, ueberschuldet := false, vergleichtSichMitGlaeubigern := false }
    verzichtErlaubt43 v = some .besteht ∧
    verzichtErlaubt43 { v with tag := ⟨2025, 3, 1⟩ } = some .ausgeschlossen ∧
    verzichtErlaubt43 { v with widerspruch := 1400000 } = some .ausgeschlossen ∧
    verzichtErlaubt43 { v with zustimmung := false } = some .ausgeschlossen ∧
    verzichtErlaubt43 { v with tag := ⟨2021, 1, 1⟩, zahlungsunfaehig := true, vergleichtSichMitGlaeubigern := true } =
      some .besteht ∧
    verzichtErlaubt43 { v with tag := ⟨2021, 1, 1⟩, zahlungsunfaehig := true } = some .ausgeschlossen ∧
    verzichtErlaubt43 { v with tag := ⟨2021, 1, 1⟩, vergleichtSichMitGlaeubigern := true } = some .ausgeschlossen ∧
    verzichtErlaubt43 { v with tag := ⟨2021, 1, 1⟩, ueberschuldet := true, vergleichtSichMitGlaeubigern := true } =
      some .besteht ∧
    verzichtErlaubt43 { v with tag := ⟨2010, 7, 31⟩, ueberschuldet := true, vergleichtSichMitGlaeubigern := true } =
      some .ausgeschlossen ∧
    verzichtErlaubt43 { v with tag := ⟨2010, 8, 1⟩, ueberschuldet := true, vergleichtSichMitGlaeubigern := true } =
      some .besteht ∧
    verzichtErlaubt43 { v with tag := ⟨2009, 7, 31⟩ } = none ∧
    verzichtErlaubt43 { v with widerspruch := 1400000, tag := ⟨2021, 1, 1⟩, zahlungsunfaehig := true, vergleichtSichMitGlaeubigern := true }
      = some .ausgeschlossen := by
  decide

/-- Fünf Jahre seit der Eintragung: Eintragung am 2. März 2021, Klage am 2. März 2026 rechtzeitig, am 3. März nicht.
    Fällt das Ende auf einen Sonntag (Eintragung am 8. März 2021), rückt es auf den Montag. -/
theorem verjaehrung_ab_eintragung_ag44 :
    klageRechtzeitig44 argKalender ⟨2021, 3, 2⟩ ⟨2026, 3, 2⟩ = some .ja ∧
    klageRechtzeitig44 argKalender ⟨2021, 3, 2⟩ ⟨2026, 3, 3⟩ = some .nein ∧
    klageRechtzeitig44 argKalender ⟨2021, 3, 8⟩ ⟨2026, 3, 9⟩ = some .ja ∧
    klageRechtzeitig44 argKalender ⟨2021, 3, 8⟩ ⟨2026, 3, 10⟩ = some .nein ∧
    klageRechtzeitig44 argKalender ⟨2004, 3, 2⟩ ⟨2009, 7, 31⟩ = none ∧
    klageRechtzeitig44 argKalender ⟨1990, 3, 2⟩ ⟨2026, 3, 2⟩ = some .nein := by
  decide +kernel

/-- § 47: Bei der Nachgründung gelten die Vorschriften außer § 41. -/
theorem nachgruendung_vorschriften_ag47 (v : Vorschrift47) : giltBeiNachgruendung47 v = .nichtGeregelt ↔ v = .p41 := by
  cases v <;> decide

/-- Jede Funktion antwortet ab dem 1. August 2009 und nicht am Vortag. -/
theorem geltungstage_ag39 :
    (schaedigungHaftung39 ⟨2009, 8, 1⟩ .ja { kannte := .ja, mussteKennen := .ja }).isSome = true ∧
    schaedigungHaftung39 ⟨2009, 7, 31⟩ .ja { kannte := .ja, mussteKennen := .ja } = none ∧
    (gruenderSchuld39 ⟨2009, 8, 1⟩ .ja .nein { kannte := .ja, mussteKennen := .ja } 1 1 1).isSome = true ∧
    gruenderSchuld39 ⟨2009, 7, 31⟩ .ja .nein { kannte := .ja, mussteKennen := .ja } 1 1 1 = none ∧
    (ausfallHaftung39 ⟨2009, 8, 1⟩ .ja .ja).isSome = true ∧
    ausfallHaftung39 ⟨2009, 7, 31⟩ .ja .ja = none ∧
    (verheimlicherHaftet40 ⟨2009, 8, 1⟩ true .ja .nein).isSome = true ∧
    verheimlicherHaftet40 ⟨2009, 7, 31⟩ true .ja .nein = none ∧
    (mitwirkenderHaftet40 ⟨2009, 8, 1⟩ .ja .ja).isSome = true ∧
    mitwirkenderHaftet40 ⟨2009, 7, 31⟩ .ja .ja = none ∧
    (ankuendigerHaftet40 ⟨2009, 8, 1⟩ ⟨2009, 1, 1⟩ none true .ja).isSome = true ∧
    ankuendigerHaftet40 ⟨2009, 7, 31⟩ ⟨2009, 1, 1⟩ none true .ja = none ∧
    (organHaftung41 ⟨2009, 8, 1⟩ .ja .ja .nein).isSome = true ∧
    organHaftung41 ⟨2009, 7, 31⟩ .ja .ja .nein = none ∧
    (prueferErsatz42 ⟨2009, 8, 1⟩ false { bilanzsumme := 1, umsatz := 1, arbeitnehmer := 1 } true false 1).isSome = true ∧
    prueferErsatz42 ⟨2009, 7, 31⟩ false { bilanzsumme := 1, umsatz := 1, arbeitnehmer := 1 } true false 1 = none ∧
    (klageRechtzeitig44 argKalender ⟨2009, 1, 1⟩ ⟨2009, 8, 1⟩).isSome = true ∧
    klageRechtzeitig44 argKalender ⟨2009, 1, 1⟩ ⟨2009, 7, 31⟩ = none := by
  decide +kernel

/-- Auch die Antwort für den, für dessen Rechnung nicht übernommen wurde, gibt es ab dem ersten Tag der Fassung. -/
theorem hintermann_geltungstag_ag39 :
    hintermannHaftung39 ⟨2009, 8, 1⟩ false (.angaben .ja .nein) { kannte := .ja, mussteKennen := .ja } { kannte := .ja, mussteKennen := .ja } =
      some .nichtGeregelt := by
  decide

/-- Ohne Grundkapital gibt es keine Antwort. -/
theorem verzicht_ohne_kapital_ag43 :
    verzichtErlaubt43 {
      tag := ⟨2026, 1, 1⟩, eintragung := ⟨2010, 1, 1⟩, zustimmung := true, grundkapital := 0, widerspruch := 0,
      zahlungsunfaehig := false, ueberschuldet := false, vergleichtSichMitGlaeubigern := false } = none := by
  decide

/-- Frühjahr 2020 (§ 2 1. COVID-19-JuBG), beide Grenztage. -/
example :
    klageRechtzeitig44 argKalender ⟨2015, 4, 1⟩ ⟨2020, 5, 11⟩ = some .ja ∧
    klageRechtzeitig44 argKalender ⟨2015, 4, 1⟩ ⟨2020, 5, 12⟩ = some .nein := by decide +kernel

end AustrianLawLean.AktG.Gruendungshaftung39
