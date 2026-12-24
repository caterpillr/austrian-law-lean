import AustrianLawLean.AktG.Satzung
import AustrianLawLean.UGB.AbschlusspruefungUnabhaengigkeit

/-!
# Aktiengesellschaft: Gründungsprüfung, Anmeldung, Prüfung durch das Gericht, Eintragung (§§ 25 bis 32 AktG)

Bei der **Gründungsprüfung** prüfen Vorstand und Aufsichtsrat, in bestimmten Fällen zusätzlich ein vom Gericht bestellter Prüfer, ob die Gründung
richtig abgelaufen ist und ob Sacheinlagen so viel wert sind wie die Aktien, die man dafür bekommt.

Das Modul erfasst, wann ein Gründungsprüfer nötig ist, wer es sein darf (§ 25), den Prüfungsumfang und den Bericht (§ 26), die Auskunftspflicht der
Gründer, Streit darüber und die Entlohnung (§ 27), wer anmeldet und unter welchen Voraussetzungen (§ 28), die Angaben, Nachweise und Beilagen
(§ 29), wann das Gericht ablehnt (§ 31) und was eingetragen wird (§ 32). § 30 gibt es nicht mehr: Er wurde mit 31. Juli 2009 aufgehoben (BGBl. I
Nr. 71/2009). Die Ausschlussgründe für den Prüfer rufen die §§ 271 und 271a UGB auf. Jede Funktion bekommt den Tag, für den sie antworten soll;
vor dem 1. August 2009 (§ 27: 1. August 2011) ist die Antwort `none`.

Fassung: RIS, geltende Fassung am 24. Dezember 2026, AktG (Gesetzesnummer `10002070`): § 25 (`NOR40109157`), § 26 (`NOR40109158`), § 27 (`NOR40130130`), § 28 (`NOR40109160`), § 29 (`NOR40109162`), § 31 (`NOR40109163`), § 32 (`NOR40109164`).

Zitate:
* **§ 25 AktG:**
  * § 25 Abs 1: „Die Mitglieder des Vorstands und des Aufsichtsrats haben den Hergang der Gründung zu prüfen.“
  * § 25 Abs 2 Satz 1: „Außerdem hat eine Prüfung des Hergangs der Gründung durch einen oder mehrere Prüfer (Gründungsprüfer) stattzufinden, wenn“
  * § 25 Abs 2 Z 1: „ein Mitglied des Vorstands oder des Aufsichtsrats sich einen besonderen Vorteil oder für die Gründung oder ihre Vorbereitung eine Entschädigung oder Belohnung ausbedungen hat oder“
  * § 25 Abs 2 Z 2: „eine Gründung mit Sacheinlagen oder Sachübernahmen (§ 20) vorliegt.“
  * § 25 Abs 3: „Die Gründungsprüfer bestellt das Gericht.“
  * § 25 Abs 4: „Als Gründungsprüfer dürfen nur Wirtschaftsprüfer oder Wirtschaftsprüfungsgesellschaften bestellt werden.“
  * § 25 Abs 5 Satz 1: „Mitglieder des Vorstands und des Aufsichtsrats sowie Angestellte der Gesellschaft dürfen nicht als Gründungsprüfer bestellt werden; gleiches gilt für Personen und Prüfungsgesellschaften, auf deren Geschäftsführung die Gründer oder Personen, für deren Rechnung die Gründer Aktien übernommen haben, oder die Gesellschaft maßgebenden Einfluß haben.“
  * § 25 Abs 5 Satz 2: „Im übrigen gelten die §§ 271 und 271a UGB sinngemäß.“
* **§ 26 AktG:**
  * § 26 Abs 1 Satz 1: „Die Prüfung durch die Mitglieder des Vorstands und des Aufsichtsrats sowie die Prüfung durch die Gründungsprüfer haben sich namentlich darauf zu erstrecken:“
  * § 26 Abs 1 Z 1: „ob die Angaben der Gründer über die Übernahme der Aktien, über die Einlagen auf das Grundkapital und über die in den §§ 19 und 20 vorgesehenen Festsetzungen richtig und vollständig sind;“
  * § 26 Abs 1 Z 2: „ob der Wert der Sacheinlagen oder Sachübernahmen den Ausgabebetrag der dafür zu gewährenden Aktien oder den Wert der dafür zu gewährenden Leistungen erreicht.“
  * § 26 Abs 2 Satz 1: „Über jede Prüfung ist unter Darlegung dieser Umstände schriftlich zu berichten.“
  * § 26 Abs 2 Satz 2: „In dem Bericht sind der Gegenstand jeder Sacheinlage oder Sachübernahme zu beschreiben und die Bewertungsmethoden für die Ermittlung gemäß Abs. 1 Z 2 zu nennen.“
  * § 26 Abs 3 Satz 1: „Je ein Stück des Berichts der Gründungsprüfer ist dem Gericht und dem Vorstand einzureichen.“
  * § 26 Abs 3 Satz 2: „Jedermann kann den Bericht beim Gericht einsehen.“
* **§ 27 AktG:**
  * § 27 Abs 1 Satz 1: „Die Gründer sind verpflichtet, den Prüfern alle für die sorgfältige Erfüllung ihrer Prüfungspflicht erforderlichen Aufklärungen und Nachweise zu geben.“
  * § 27 Abs 1 Satz 2: „Bei Meinungsverschiedenheiten zwischen den Gründern und den Gründungsprüfern über den Umfang der von den Gründern zu gewährenden Aufklärungen und Nachweise entscheidet das Gericht; die Entscheidung ist unanfechtbar.“
  * § 27 Abs 1 Satz 3: „Solange sich die Gründer weigern, der Entscheidung nachzukommen, wird der Prüfungsbericht nicht erstattet.“
  * § 27 Abs 2 Satz 1: „Die Gründungsprüfer haben Anspruch auf Ersatz der notwendigen baren Auslagen und auf angemessene Entlohnung für ihre Mühewaltung.“
  * § 27 Abs 2 Satz 2: „Diese Beträge bestimmt das Gericht; gegen die Bestimmung kann Rekurs ergriffen werden, gegen die Entscheidung des Gerichts zweiter Instanz ist der Rekurs ausgeschlossen.“
* **§ 28 AktG:**
  * § 28 Abs 1: „Die Gesellschaft ist beim Gericht von sämtlichen Gründern und Mitgliedern des Vorstands und des Aufsichtsrats zur Eintragung in das Firmenbuch anzumelden.“
  * § 28 Abs 2 Satz 1: „Die Anmeldung darf erst erfolgen, wenn“
  * § 28 Abs 2 Z 1: „auf jede Aktie, soweit nicht Sacheinlagen vereinbart sind, der eingeforderte Betrag ordnungsgemäß eingezahlt worden ist (§ 49 Abs. 3) und, soweit er nicht bereits zur Bezahlung der bei der Gründung angefallenen Abgaben, Gebühren und Kosten verwendet wurde, endgültig zur freien Verfügung des Vorstands steht; und“
  * § 28 Abs 2 Z 2: „Vermögensgegenstände, die nach der Satzung als Sacheinlagen zu leisten sind, zur freien Verfügung des Vorstands stehen.“
* **§ 29 AktG:**
  * § 29 Abs 1 Satz 1: „In der Anmeldung ist die Erklärung abzugeben, daß die Voraussetzungen des § 28 Abs. 2 und des § 28a erfüllt sind; dabei sind der Betrag, zu dem die Aktien ausgegeben werden, und der darauf eingezahlte Betrag anzugeben.“
  * § 29 Abs 1 Satz 2: „Es ist nachzuweisen, daß der Vorstand in der Verfügung über den eingezahlten Betrag nicht, namentlich nicht durch Gegenforderungen, beschränkt ist.“
  * § 29 Abs 1 Satz 3: „Dieser Nachweis ist stets durch Vorlage einer schriftlichen Bestätigung eines Kreditinstituts zu führen; für die Richtigkeit der Bestätigung ist das Kreditinstitut der Gesellschaft verantwortlich.“
  * § 29 Abs 1 Satz 4: „Sind von dem eingezahlten Betrag Abgaben, Gebühren und Kosten bezahlt worden, so ist diese nach Art und Höhe der Beträge nachzuweisen.“
  * § 29 Abs 1 Satz 5: „In der Anmeldung sind ferner das Geburtsdatum und die Vertretungsbefugnis der Vorstandsmitglieder anzugeben.“
  * § 29 Abs 2 Satz 1: „Der Anmeldung sind beizufügen:“
  * § 29 Abs 2 Z 1: „die Satzung und die Urkunden gemäß § 16 Abs. 2 und 22;“
  * § 29 Abs 2 Z 2: „im Fall der §§ 19 und 20 die Verträge, die den Festsetzungen zugrunde liegen oder zu ihrer Ausfüllung geschlossen sind, und eine Berechnung des der Gesellschaft zur Last fallenden Gründungsaufwands; in der Berechnung sind die Vergütungen nach Art und Höhe und die Empfänger einzeln anzuführen;“
  * § 29 Abs 2 Z 3: „die Urkunden über die Bestellung des Vorstands und des Aufsichtsrats;“
  * § 29 Abs 2 Z 4: „der Gründungsbericht und die Prüfungsberichte der Mitglieder des Vorstands und des Aufsichtsrats sowie der Gründungsprüfer nebst ihren urkundlichen Unterlagen;“
  * § 29 Abs 2 Z 5: „wenn es für den Gegenstand des Unternehmens der behördlichen Genehmigung bedarf, die Genehmigungsurkunde.“
  * § 29 Abs 3: „Die Vorstandsmitglieder haben ihre Namensunterschrift zur Aufbewahrung beim Gericht zu zeichnen.“
  * § 29 Abs 4: „Die Dokumente sind in Urschrift, Ausfertigung oder öffentlich beglaubigter Abschrift einzureichen und in die Urkundensammlung (§ 12 FBG) aufzunehmen.“
* **§ 31 AktG:**
  * § 31 Abs 1 Satz 1: „Das Gericht hat zu prüfen, ob die Gesellschaft ordnungsgemäß errichtet und angemeldet ist.“
  * § 31 Abs 1 Satz 2: „Ist dies nicht der Fall, so hat es die Eintragung abzulehnen.“
  * § 31 Abs 2 Satz 1: „Das Gericht hat die Eintragung auch abzulehnen, wenn die Gründungsprüfer erklären oder wenn es offensichtlich ist, daß der Gründungsbericht oder der Prüfungsbericht der Mitglieder des Vorstands und des Aufsichtsrats unrichtig oder unvollständig ist oder den gesetzlichen Vorschriften nicht entspricht; gleiches gilt, wenn die Gründungsprüfer erklären oder wenn es offensichtlich ist, daß der Wert der Sacheinlagen oder Sachübernahmen nicht unwesentlich hinter dem Ausgabebetrag der dafür zu gewährenden Aktien oder dem Wert der dafür zu gewährenden Leistungen zurückbleibt.“
  * § 31 Abs 2 Satz 2: „Das Gericht hat den Beteiligten vorher Gelegenheit zu geben, den Beanstandungen abzuhelfen.“
* **§ 32 AktG:**
  * § 32 Abs 1 Satz 1: „Bei der Eintragung der Gesellschaft sind die Firma, der Sitz sowie die für Zustellungen maßgebliche Geschäftsanschrift der Gesellschaft, der Tag der Feststellung der Satzung, Name und Geburtsdatum des Vorsitzenden, seiner Stellvertreter und der übrigen Mitglieder des Aufsichtsrats, die Höhe des Grundkapitals, sowie Name und Geburtsdatum der Vorstandsmitglieder anzugeben.“
  * § 32 Abs 1 Satz 2: „Ferner ist einzutragen, welche Vertretungsbefugnis die Vorstandsmitglieder haben.“
  * § 32 Abs 2: „Enthält die Satzung Bestimmungen über die Zeitdauer der Gesellschaft oder über das genehmigte Kapital, so sind auch diese Bestimmungen einzutragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`: ‚AktG §25‘ und ‚AktG §26‘ je zwei Treffer, ‚AktG §27‘ und ‚AktG §32‘ keine, ‚AktG §28‘ einer, ‚AktG §29‘ vier, ‚AktG §31‘
einer; Suche ‚Gründungsprüfer‘ zwei Rechtssätze und 14 Entscheidungstexte.

* **OGH RS0125868** (6Ob162/09f, `ECLI:AT:OGH0002:2010:RS0125868`): »Ein solcher Antrag ist nur dann abzuweisen, wenn sich schon aus dem Antragsvorbringen ohne weitere Prüfung ergibt, dass ein gründungsprüfungspflichtiger Sachverhalt offensichtlich nicht vorliegt.«
  Zu nachträglichen Sanierungsfällen; das Verfahren ist nicht modelliert.
* **OGH RS0123696** (1Ob128/07s, `ECLI:AT:OGH0002:2008:RS0123696`): »Auch ein im Ergebnis positiver Prüfbericht darf ja vom Gericht seiner Entscheidung nicht zugrunde gelegt werden, wenn er erkennbar unschlüssig oder unvollständig ist.«
  Passt zu § 31 Abs 2 (offensichtlich unrichtig oder unvollständig).
* **OGH RS0128599** (2Ob125/12i, `ECLI:AT:OGH0002:2012:RS0128599`): »Grundsätzlich ist es nicht Aufgabe eines Gründungsprüfers, Grundstücksbewertungen von Immobiliensachverständigen auf ihre Richtigkeit zu überprüfen.«
  Der Umfang der Prüfung der Bewertung ist nicht gerechnet.
* **OGH RS0049330** (8Ob629/93, `ECLI:AT:OGH0002:1994:RS0049330`), zu § 29 Abs 1: Die Haftung der Bank für unrichtige Bestätigungen verjährt »in fünf Jahren ab Eintragung der Gesellschaft bzw ab Eintragung der Kapitalerhöhung«.
  Die Fristberechnung steht in `GmbHG.Anmeldung9.verjaehrungsende10` (gleiche Fünfjahresfrist ab Eintragung); hier nicht noch einmal gerechnet.

## Befunde

* **Wann ein Prüfer nötig ist (`pruefer_noetig_faelle`):** Wenn jemand aus Vorstand oder Aufsichtsrat sich einen Vorteil oder eine Belohnung ausbedungen hat, oder bei Sacheinlagen und Sachübernahmen.
* **Wer nicht Prüfer sein darf (`pruefer_ausschluss`):** Nur Wirtschaftsprüfer, und weder Organmitglieder noch Angestellte; dazu die Ausschlussgründe der §§ 271 und 271a UGB.
* **Auch Befangenheit sperrt (`pruefer_befangen_offen`):** Steht nur ein offener Grund im Raum, ist die Antwort offen, nie ‚kein Ausschluss‘. Wie weit die zusätzlichen Gründe für sehr große Gesellschaften hier gelten, ist eine Frage der sinngemäßen Anwendung.
* **Bericht ist einsehbar (`bericht_einsicht`):** Den Bericht der Gründungsprüfer darf jede Person beim Gericht einsehen.
* **Streit über Auskünfte (`aufklaerungsstreit`):** Das Gericht entscheidet, unanfechtbar; solange sich die Gründer weigern, gibt es keinen Prüfbericht.
* **Erst einzahlen, dann anmelden (`anmeldung_einzahlung`):** Das eingeforderte Geld muss ordnungsgemäß gezahlt sein und, soweit nicht für Gründungsabgaben verbraucht, dem Vorstand frei zur Verfügung stehen; Sacheinlagen ebenfalls.
* **Mindesteinforderung mit Aufgeld (`einforderung_ohne_aufgeld`):** Ein Viertel des geringsten Ausgabebetrags und das gesamte Aufgeld.
* **Ablehnung und Nachbesserung (`ablehnung_und_abhilfe`):** Ablehnen muss das Gericht bei Mängeln, und vor der Ablehnung nach Abs 2 Gelegenheit zur Abhilfe geben.

**Annahmen:** (1) Beträge in Cent. (2) „Angemessene Entlohnung“ und „notwendige Auslagen“ werden als Beträge eingegeben, die das Gericht bestimmt. (3) § 271a Abs 1 gilt im UGB nur für sehr große Gesellschaften; ob seine Gründe (auch nach Abs 2 und 3) bei der Gründungsprüfung sinngemäß gelten, ist eine Wertung (`ugbAusschlussGrund25`). (4) Bei § 28 sind „Gründer“, „Vorstand“ und „Aufsichtsrat“ je als „alle haben angemeldet“ eingegeben.

## Nicht modelliert

* Die frühen Fassungen vor 1. August 2009 (§ 27: 2011).
* § 30 (aufgehoben mit 31. Juli 2009).
* Ablauf des Firmenbuchverfahrens, Rechtsmittel dagegen.
* @nicht-modelliert p25/abs1: Prüfpflicht der Vorstands- und Aufsichtsratsmitglieder ohne eigene Bedingung und ohne genannte Rechtsfolge; was zu prüfen ist, steht in `pruefpunkte26`.
* @nicht-modelliert p29/abs3: Pflicht der Vorstandsmitglieder zur Unterschriftszeichnung beim Gericht ohne eigene Bedingung und ohne genannte Rechtsfolge.
* Die Verantwortlichkeit des Kreditinstituts für die Richtigkeit seiner Bestätigung (§ 29 Abs 1 Satz 3 zweiter Halbsatz) ist nicht gerechnet.
* @nicht-modelliert p25/abs3: Zuständigkeit („Die Gründungsprüfer bestellt das Gericht“); welches Gericht, steht in `FormKonzern.gericht14`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25, 26, 27, 28, 29, 31, 32 AktG, OGH RS0125868, RS0123696, RS0128599, RS0049330 | `pruefer_noetig_faelle`, `anmeldung_einzahlung`, `ablehnung_und_abhilfe`

namespace AustrianLawLean.AktG.PruefungAnmeldung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.ZPO.Revisionszulaessigkeit502 (folgeWenn ausschlussWenn notwendigeBedingung)
open AustrianLawLean.AktG.GruenderFirma (seit fassung2009 fassung2011)
open AustrianLawLean.UGB.AbschlusspruefungUnabhaengigkeit (Grund Grund271a neutral neutral271a)

/-! ## Gründungsprüfung (§§ 25 bis 27) -/

/-- **§ 25 Abs 2:** Außerdem prüft ein Gründungsprüfer, wenn sich ein Vorstands- oder Aufsichtsratsmitglied einen besonderen Vorteil oder eine
    Entschädigung oder Belohnung ausbedungen hat (Z 1) oder Sacheinlagen oder Sachübernahmen vorliegen (Z 2).
    * @key p25/abs2/satz1
    * @key p25/abs2/z1
    * @key p25/abs2/z2 -/
def gruendungsprueferNoetig25 (tag : Datum) (vorteilFuerVorstandOderAufsichtsrat sacheinlagenOderUebernahmen : Bool) : Option Ausgang :=
  seit fassung2009 tag (folgeWenn (Wertung.ofBool (vorteilFuerVorstandOderAufsichtsrat || sacheinlagenOderUebernahmen)))

/-- **§ 25 Abs 5 Satz 2:** Die §§ 271 und 271a UGB gelten sinngemäß. Zusammengefasst werden: Befangenheit (§ 271 Abs 1, `befangen`), die Gründe des
    § 271 Abs 2 und 3, die Gründe für eine Prüfungsgesellschaft (§ 271 Abs 4, `gesellschaft271`, bei einer natürlichen Person `nein`) und, soweit er
    sinngemäß gilt (`anwendung271a`), § 271a: Abs 1 (`g271a`) sowie Abs 2 und 3 (`weitere271a`). Kein `nein`, solange ein Grund offen ist.
    * @key p25/abs5/satz2 -/
def ugbAusschlussGrund25 (tag : Datum) (befangen : Wertung) (g : Grund) (berufsgemeinschaftMitAusgeschlossenem : Bool) (partner : Grund)
    (gemeinsamZ7 gesellschaft271 anwendung271a : Wertung) (g271a : Grund271a) (weitere271a : Wertung) : Option Wertung :=
  seit fassung2009 tag (Wertung.oder
    (Wertung.oder befangen
      (AustrianLawLean.UGB.AbschlusspruefungUnabhaengigkeit.ausgeschlossen g berufsgemeinschaftMitAusgeschlossenem partner gemeinsamZ7))
    (Wertung.oder gesellschaft271 (Wertung.und anwendung271a
      (Wertung.oder (AustrianLawLean.UGB.AbschlusspruefungUnabhaengigkeit.gruende271a g271a) weitere271a))))

/-- **§ 25 Abs 4 und 5:** Gründungsprüfer darf nur ein Wirtschaftsprüfer oder eine Wirtschaftsprüfungsgesellschaft sein, nicht ein Organmitglied oder
    Angestellter, nicht wer unter maßgebendem Einfluss der Gründer, der Personen, für die sie Aktien übernommen haben, oder der Gesellschaft steht, und
    nicht wer nach §§ 271, 271a UGB ausgeschlossen ist (`ugbGrund`).
    * @key p25/abs4
    * @key p25/abs5/satz1 -/
def bestellbarAlsGruendungspruefer25 (tag : Datum) (wirtschaftsprueferOderGesellschaft organmitglied angestellter : Bool)
    (unterMassgebendemEinfluss ugbGrund : Wertung) : Option Ausgang :=
  seit fassung2009 tag (notwendigeBedingung (Wertung.und (Wertung.ofBool wirtschaftsprueferOderGesellschaft)
    (Wertung.nicht (Wertung.oder (Wertung.ofBool (organmitglied || angestellter)) (Wertung.oder unterMassgebendemEinfluss ugbGrund)))))

/-- Ein Punkt, auf den sich die Prüfung erstreckt. -/
inductive Pruefpunkt26 where
  /-- Z 1: Richtigkeit und Vollständigkeit der Angaben. -/
  | angaben
  /-- Z 2: Wert der Sacheinlagen oder Sachübernahmen. -/
  | wert
  deriving DecidableEq, Repr

/-- **§ 26 Abs 1:** Die Prüfung erstreckt sich namentlich auf die Angaben (Z 1) und, bei Sacheinlagen oder Sachübernahmen, auf deren Wert (Z 2).
    ‚Namentlich‘: weitere Punkte sind nicht ausgeschlossen.
    * @key p26/abs1/satz1
    * @key p26/abs1/z1
    * @key p26/abs1/z2 -/
def pruefpunkte26 (tag : Datum) (sacheinlagenOderUebernahmen : Bool) : Option (List Pruefpunkt26) :=
  seit fassung2009 tag (.angaben :: (if sacheinlagenOderUebernahmen then [.wert] else []))

/-- Eine fehlende Angabe des Prüfungsberichts. -/
inductive Berichtsmangel26 where
  /-- Schriftform. -/
  | schriftlich
  /-- Darlegung der geprüften Umstände. -/
  | darlegung
  /-- Beschreibung jedes Gegenstands. -/
  | gegenstand
  /-- Bewertungsmethoden. -/
  | methoden
  deriving DecidableEq, Repr

/-- **§ 26 Abs 2:** Der Bericht ist schriftlich unter Darlegung der Umstände; bei Sacheinlagen und Sachübernahmen beschreibt er jeden Gegenstand und nennt
    die Bewertungsmethoden.
    * @key p26/abs2/satz1
    * @key p26/abs2/satz2 -/
def berichtsmaengel26 (tag : Datum) (schriftlich darlegtUmstaende sacheinlagenOderUebernahmen beschreibtGegenstaende nenntMethoden : Bool) :
    Option (List Berichtsmangel26) :=
  seit fassung2009 tag ((if schriftlich then [] else [.schriftlich]) ++ (if darlegtUmstaende then [] else [.darlegung]) ++
    (if sacheinlagenOderUebernahmen && !beschreibtGegenstaende then [.gegenstand] else []) ++
    (if sacheinlagenOderUebernahmen && !nenntMethoden then [.methoden] else []))

/-- **§ 26 Abs 3 Satz 1:** Vom Bericht der Gründungsprüfer ist je ein Stück dem Gericht und dem Vorstand einzureichen; für den Bericht der
    Organmitglieder sagt der Satz nichts.
    * @key p26/abs3/satz1 -/
def berichtEingereicht26 (tag : Datum) (berichtDerGruendungspruefer anGericht anVorstand : Bool) : Option Ausgang :=
  seit fassung2009 tag (if berichtDerGruendungspruefer then notwendigeBedingung (Wertung.ofBool (anGericht && anVorstand)) else .nichtGeregelt)

/-- **§ 26 Abs 3 Satz 2:** Jedermann kann den Bericht (der Gründungsprüfer) beim Gericht einsehen.
    * @key p26/abs3/satz2 -/
def berichtEinsehbar26 (tag : Datum) (berichtDerGruendungspruefer beimGericht : Bool) : Option Ausgang :=
  seit fassung2009 tag (folgeWenn (Wertung.ofBool (berichtDerGruendungspruefer && beimGericht)))

/-- **§ 27 Abs 1 Satz 1:** Die Gründer müssen den Prüfern die für eine sorgfältige Prüfung erforderlichen Aufklärungen und Nachweise geben.
    * @key p27/abs1/satz1 -/
def aufklaerungspflicht27 (tag : Datum) (erforderlichFuerDiePruefung : Wertung) : Option Ausgang :=
  seit fassung2011 tag (folgeWenn erforderlichFuerDiePruefung)

/-- **§ 27 Abs 1 Satz 2:** Bei Streit über den Umfang entscheidet das Gericht; die Entscheidung ist unanfechtbar (`ausgeschlossen`: ein Rechtsmittel).
    * @key p27/abs1/satz2 -/
def rechtsmittelGegenAufklaerungsentscheidung27 (tag : Datum) (streitUeberUmfang : Bool) : Option Ausgang :=
  seit fassung2011 tag (ausschlussWenn (Wertung.ofBool streitUeberUmfang))

/-- **§ 27 Abs 1 Satz 3:** Solange sich die Gründer weigern, der Entscheidung nachzukommen, wird der Prüfungsbericht nicht erstattet.
    * @key p27/abs1/satz3 -/
def pruefberichtErstattet27 (tag : Datum) (gruenderWeigernSich : Bool) : Option Ausgang :=
  seit fassung2011 tag (ausschlussWenn (Wertung.ofBool gruenderWeigernSich))

/-- Der Anspruch der Gründungsprüfer: was feststeht, und die Auslagen, deren Notwendigkeit offen ist. -/
structure Anspruch27 where
  /-- Notwendige Auslagen und angemessene Entlohnung (Cent). -/
  feststehend : Nat
  /-- Beträge (Cent) mit offener Notwendigkeit. -/
  offeneAuslagen : List Nat
  deriving DecidableEq, Repr

/-- **§ 27 Abs 2 Satz 1:** Anspruch auf die notwendigen baren Auslagen (`auslagen` als `(Betrag, notwendig)`) und auf angemessene Entlohnung.
    Auslagen mit offener Notwendigkeit stehen getrennt.
    * @key p27/abs2/satz1 -/
def anspruchDerPruefer27 (tag : Datum) (auslagen : List (Nat × Wertung)) (angemesseneEntlohnung : Nat) : Option Anspruch27 :=
  seit fassung2011 tag
    ⟨((auslagen.filter (fun a => a.2 = .ja)).map Prod.fst).sum + angemesseneEntlohnung, (auslagen.filter (fun a => a.2 = .offen)).map Prod.fst⟩

/-- Welche Instanz entschieden hat. -/
inductive Instanz27 where
  /-- Das Gericht, das die Beträge bestimmt. -/
  | erste
  /-- Das Gericht zweiter Instanz. -/
  | zweite
  deriving DecidableEq, Repr

/-- **§ 27 Abs 2 Satz 2:** Gegen die Bestimmung der Beträge ist Rekurs möglich, gegen die Entscheidung zweiter Instanz nicht.
    * @key p27/abs2/satz2 -/
def rekursGegenEntlohnung27 (tag : Datum) (i : Instanz27) : Option Ausgang :=
  seit fassung2011 tag (match i with | .erste => .besteht | .zweite => .ausgeschlossen)

/-! ## Anmeldung (§§ 28, 29) -/

/-- **§ 28 Abs 1:** Anmelden müssen sämtliche Gründer und Mitglieder des Vorstands und des Aufsichtsrats. Fehlt eine Gruppe, keine wirksame Anmeldung.
    * @key p28/abs1 -/
def anmeldendeVollzaehlig28 (tag : Datum) (alleGruender alleVorstandsmitglieder alleAufsichtsratsmitglieder : Bool) : Option Ausgang :=
  seit fassung2009 tag (notwendigeBedingung (Wertung.ofBool (alleGruender && alleVorstandsmitglieder && alleAufsichtsratsmitglieder)))

/-- **§ 28 Abs 2 Z 1:** Der eingeforderte Betrag ist ordnungsgemäß eingezahlt (§ 49 Abs 3), und soweit er nicht für Gründungsabgaben, Gebühren und Kosten
    verwendet wurde, steht er dem Vorstand endgültig zur freien Verfügung (Cent; `frei`: zur freien Verfügung stehender Betrag). Die Norm spricht von
    ‚jeder Aktie‘: die Beträge sind die je Aktie, jede muss die Bedingung erfüllen (ein Mehr bei einer gleicht ein Weniger bei einer anderen nicht aus).
    * @key p28/abs2/z1 -/
def bareinlageErfuellt28 (tag : Datum) (ordnungsgemaessEingezahlt : Bool) (eingefordert eingezahlt verwendetFuerKosten frei : Nat) : Option Bool :=
  seit fassung2009 tag (ordnungsgemaessEingezahlt && decide (eingefordert ≤ eingezahlt) && decide (eingefordert - verwendetFuerKosten ≤ frei))

/-- **§ 28 Abs 2:** Die Anmeldung darf erst erfolgen, wenn die Bareinlagen (Z 1) und die nach der Satzung zu leistenden Sacheinlagen (Z 2) zur freien
    Verfügung stehen. `sacheinlagenFrei` ist `true` auch, wenn keine Sacheinlagen vereinbart sind.
    * @key p28/abs2/satz1
    * @key p28/abs2/z2 -/
def anmeldungZulaessig28 (tag : Datum) (bareinlagenErfuellt sacheinlagenFrei : Bool) : Option Ausgang :=
  seit fassung2009 tag (notwendigeBedingung (Wertung.ofBool (bareinlagenErfuellt && sacheinlagenFrei)))

/-- **§ 28a Abs 1** (Prüfung der Erklärung nach § 29 Abs 1): Eingefordert sein muss mindestens ein Viertel des geringsten Ausgabebetrags und bei einem
    höheren Ausgabebetrag der ganze Mehrbetrag. `none`, wenn der Ausgabebetrag unter dem geringsten liegt. Ohne Aufgeld gleich `Grundzuege.einforderungOk`. -/
def eingeforderterBetragGenuegt28a (tag : Datum) (geringsterAusgabebetrag ausgabebetrag eingefordert : Nat) : Option Bool :=
  if ausgabebetrag < geringsterAusgabebetrag then none
  else seit fassung2009 tag (decide (geringsterAusgabebetrag + 4 * (ausgabebetrag - geringsterAusgabebetrag) ≤ 4 * eingefordert))

/-- Eine fehlende Angabe der Anmeldung (§ 29 Abs 1). -/
inductive Anmeldeangabe29 where
  /-- Erklärung, dass die Voraussetzungen der §§ 28 Abs 2 und 28a erfüllt sind. -/
  | erklaerung
  /-- Ausgabebetrag. -/
  | ausgabebetrag
  /-- Eingezahlter Betrag. -/
  | eingezahlterBetrag
  /-- Geburtsdatum eines Vorstandsmitglieds. -/
  | geburtsdatum
  /-- Vertretungsbefugnis der Vorstandsmitglieder. -/
  | vertretungsbefugnis
  deriving DecidableEq, Repr

/-- **§ 29 Abs 1 Satz 1 und 5:** Die fehlenden Angaben der Anmeldung.
    * @key p29/abs1/satz1
    * @key p29/abs1/satz5 -/
def fehlendeAnmeldeangaben29 (tag : Datum) (erklaerung ausgabebetrag eingezahlterBetrag geburtsdaten vertretungsbefugnis : Bool) :
    Option (List Anmeldeangabe29) :=
  seit fassung2009 tag ((if erklaerung then [] else [.erklaerung]) ++ (if ausgabebetrag then [] else [.ausgabebetrag]) ++
    (if eingezahlterBetrag then [] else [.eingezahlterBetrag]) ++ (if geburtsdaten then [] else [.geburtsdatum]) ++
    (if vertretungsbefugnis then [] else [.vertretungsbefugnis]))

/-- **§ 29 Abs 1 Satz 2 und 3:** Der Nachweis, dass der Vorstand über den eingezahlten Betrag unbeschränkt verfügt (namentlich nicht durch
    Gegenforderungen), ist stets durch eine schriftliche Bestätigung eines Kreditinstituts zu führen.
    * @key p29/abs1/satz2
    * @key p29/abs1/satz3 -/
def nachweisFreieVerfuegung29 (tag : Datum) (schriftlicheBestaetigungEinesKreditinstituts : Bool) : Option Ausgang :=
  seit fassung2009 tag (notwendigeBedingung (Wertung.ofBool schriftlicheBestaetigungEinesKreditinstituts))

/-- **§ 29 Abs 1 Satz 4:** Sind aus dem eingezahlten Betrag Abgaben, Gebühren und Kosten bezahlt worden (`verwendetFuerKosten` in Cent), sind sie nach
    Art und Höhe nachzuweisen; ohne solche Zahlung sagt der Satz nichts.
    * @key p29/abs1/satz4 -/
def kostennachweisGenuegt29 (tag : Datum) (verwendetFuerKosten : Nat) (artNachgewiesen hoeheNachgewiesen : Bool) : Option Ausgang :=
  seit fassung2009 tag (if verwendetFuerKosten = 0 then .nichtGeregelt
    else notwendigeBedingung (Wertung.ofBool (artNachgewiesen && hoeheNachgewiesen)))

/-- Eine Beilage der Anmeldung (§ 29 Abs 2). -/
inductive Beilage29 where
  /-- Z 1: Satzung und Urkunden nach §§ 16 Abs 2 und 22. -/
  | satzungUndUrkunden
  /-- Z 2: Verträge zu den Festsetzungen. -/
  | vertraege
  /-- Z 2: Berechnung des Gründungsaufwands (Vergütungen einzeln nach Art, Höhe und Empfänger). -/
  | aufwandsberechnung
  /-- Z 3: Bestellungsurkunden für Vorstand und Aufsichtsrat. -/
  | bestellungsurkunden
  /-- Z 4: Gründungsbericht und Prüfungsberichte der Organmitglieder. -/
  | berichte
  /-- Z 4: Prüfungsbericht der Gründungsprüfer mit Unterlagen. -/
  | pruefberichtDerGruendungspruefer
  /-- Z 5: behördliche Genehmigung. -/
  | genehmigung
  deriving DecidableEq, Repr

/-- **§ 29 Abs 2:** Die erforderlichen Beilagen. `festsetzungenNach19oder20`: liegen solche Festsetzungen vor? `gruendungspruefer`: war einer zu
    bestellen? `genehmigungsbeduerftig`: braucht der Gegenstand des Unternehmens eine behördliche Genehmigung?
    * @key p29/abs2/satz1
    * @key p29/abs2/z1
    * @key p29/abs2/z2
    * @key p29/abs2/z3
    * @key p29/abs2/z4
    * @key p29/abs2/z5 -/
def beilagen29 (tag : Datum) (festsetzungenNach19oder20 gruendungspruefer genehmigungsbeduerftig : Bool) : Option (List Beilage29) :=
  seit fassung2009 tag (.satzungUndUrkunden :: (if festsetzungenNach19oder20 then [.vertraege, .aufwandsberechnung] else []) ++
    [.bestellungsurkunden, .berichte] ++ (if gruendungspruefer then [.pruefberichtDerGruendungspruefer] else []) ++
    (if genehmigungsbeduerftig then [.genehmigung] else []))

/-- In welcher Form ein Dokument eingereicht wird. -/
inductive Einreichform29 where
  /-- Urschrift. -/
  | urschrift
  /-- Ausfertigung. -/
  | ausfertigung
  /-- Öffentlich beglaubigte Abschrift. -/
  | beglaubigteAbschrift
  /-- Einfache Kopie. -/
  | einfacheKopie
  deriving DecidableEq, Repr

/-- **§ 29 Abs 4:** Urschrift, Ausfertigung oder öffentlich beglaubigte Abschrift.
    * @key p29/abs4 -/
def einreichformGenuegt29 (tag : Datum) (f : Einreichform29) : Option Ausgang :=
  seit fassung2009 tag (notwendigeBedingung (Wertung.ofBool (decide (f ≠ .einfacheKopie))))

/-! ## Prüfung durch das Gericht (§ 31) und Eintragung (§ 32) -/

/-- **§ 31 Abs 1:** Das Gericht prüft, ob die Gesellschaft ordnungsgemäß errichtet und angemeldet ist; wenn nicht, lehnt es die Eintragung ab
    (`besteht`: Ablehnungspflicht).
    * @key p31/abs1/satz1
    * @key p31/abs1/satz2 -/
def ablehnungWegenErrichtung31 (tag : Datum) (ordnungsgemaessErrichtetUndAngemeldet : Wertung) : Option Ausgang :=
  seit fassung2009 tag (folgeWenn (Wertung.nicht ordnungsgemaessErrichtetUndAngemeldet))

/-- **§ 31 Abs 2 Satz 1 erster Halbsatz:** Ablehnung auch, wenn die Gründungsprüfer erklären oder es offensichtlich ist, dass der Gründungs- oder
    Prüfungsbericht unrichtig oder unvollständig ist oder nicht den Vorschriften entspricht.
    * @key p31/abs2/satz1 -/
def ablehnungWegenBericht31 (tag : Datum) (prueferErklaerenMangel offensichtlicherMangel : Bool) : Option Ausgang :=
  seit fassung2009 tag (folgeWenn (Wertung.ofBool (prueferErklaerenMangel || offensichtlicherMangel)))

/-- **§ 31 Abs 2 Satz 1 zweiter Halbsatz:** Gleiches gilt, wenn der Wert der Sacheinlagen oder Sachübernahmen nicht unwesentlich hinter dem
    Ausgabebetrag der Aktien oder dem Wert der Leistungen zurückbleibt (`gegenwert`), und die Prüfer das erklären oder es offensichtlich ist. Kein
    Zurückbleiben (`wert ≥ gegenwert`): dieser Grund greift nicht (`nichtGeregelt`).
    * @key p31/abs2/satz1 -/
def ablehnungWegenWert31 (tag : Datum) (prueferErklaeren offensichtlich : Bool) (wert gegenwert : Nat) (nichtUnwesentlich : Wertung) : Option Ausgang :=
  seit fassung2009 tag (if gegenwert ≤ wert then .nichtGeregelt
    else folgeWenn (Wertung.und (Wertung.ofBool (prueferErklaeren || offensichtlich)) nichtUnwesentlich))

/-- **§ 31 Abs 2 Satz 2:** Bevor das Gericht nach Satz 1 ablehnt, gibt es den Beteiligten Gelegenheit, den Beanstandungen abzuhelfen. `bericht` und
    `wert` sind die Ergebnisse von `ablehnungWegenBericht31` und `ablehnungWegenWert31`; für die Ablehnung nach Abs 1 sagt der Satz nichts.
    * @key p31/abs2/satz2 -/
def gelegenheitZurAbhilfe31 (tag : Datum) (bericht wert : Ausgang) : Option Ausgang :=
  seit fassung2009 tag (if bericht = .besteht || wert = .besteht then .besteht
    else if bericht = .offen || wert = .offen then .offen else .nichtGeregelt)

/-- Ein Punkt der Eintragung (§ 32). -/
inductive Eintrag32 where
  /-- Firma. -/
  | firma
  /-- Sitz. -/
  | sitz
  /-- Geschäftsanschrift für Zustellungen. -/
  | geschaeftsanschrift
  /-- Tag der Feststellung der Satzung. -/
  | tagDerSatzung
  /-- Name und Geburtsdatum des Vorsitzenden, seiner Stellvertreter und der übrigen Aufsichtsratsmitglieder. -/
  | aufsichtsrat
  /-- Höhe des Grundkapitals. -/
  | grundkapital
  /-- Name und Geburtsdatum der Vorstandsmitglieder. -/
  | vorstand
  /-- Vertretungsbefugnis der Vorstandsmitglieder. -/
  | vertretungsbefugnis
  /-- Zeitdauer der Gesellschaft. -/
  | zeitdauer
  /-- Genehmigtes Kapital. -/
  | genehmigtesKapital
  deriving DecidableEq, Repr

/-- **§ 32:** Der Inhalt der Eintragung; Bestimmungen der Satzung über die Zeitdauer oder das genehmigte Kapital werden mit eingetragen.
    * @key p32/abs1/satz1
    * @key p32/abs1/satz2
    * @key p32/abs2 -/
def eintragungsinhalt32 (tag : Datum) (satzungBestimmtZeitdauer satzungBestimmtGenehmigtesKapital : Bool) : Option (List Eintrag32) :=
  seit fassung2009 tag ([.firma, .sitz, .geschaeftsanschrift, .tagDerSatzung, .aufsichtsrat, .grundkapital, .vorstand, .vertretungsbefugnis] ++
    (if satzungBestimmtZeitdauer then [.zeitdauer] else []) ++ (if satzungBestimmtGenehmigtesKapital then [.genehmigtesKapital] else []))

/-! ## Sätze -/

/-- § 25 Abs 2: Jeder der beiden Fälle genügt; ohne beide ordnet Abs 2 keinen Prüfer an. -/
theorem pruefer_noetig_faelle :
    gruendungsprueferNoetig25 ⟨2026, 12, 24⟩ true false = some .besteht ∧ gruendungsprueferNoetig25 ⟨2026, 12, 24⟩ false true = some .besteht ∧
    gruendungsprueferNoetig25 ⟨2026, 12, 24⟩ false false = some .nichtGeregelt ∧ gruendungsprueferNoetig25 ⟨2009, 7, 31⟩ true true = none := by
  decide

/-- § 25 Abs 4 und 5: Nur Wirtschaftsprüfer; Organe und Angestellte nie; UGB-Gründe sperren. -/
theorem pruefer_ausschluss :
    bestellbarAlsGruendungspruefer25 ⟨2026, 12, 24⟩ false false false .nein .nein = some .ausgeschlossen ∧
    bestellbarAlsGruendungspruefer25 ⟨2026, 12, 24⟩ true true false .nein .nein = some .ausgeschlossen ∧
    bestellbarAlsGruendungspruefer25 ⟨2026, 12, 24⟩ true false true .nein .nein = some .ausgeschlossen ∧
    bestellbarAlsGruendungspruefer25 ⟨2026, 12, 24⟩ true false false .ja .nein = some .ausgeschlossen ∧
    bestellbarAlsGruendungspruefer25 ⟨2026, 12, 24⟩ true false false .offen .nein = some .offen ∧
    bestellbarAlsGruendungspruefer25 ⟨2026, 12, 24⟩ true false false .nein .ja = some .ausgeschlossen ∧
    bestellbarAlsGruendungspruefer25 ⟨2026, 12, 24⟩ true false false .nein .nein = some .nichtGeregelt := by decide

/-- § 25 Abs 5 Satz 2: Anteile an der Gesellschaft schließen über §§ 271 UGB aus; die neutrale Person nicht. -/
theorem pruefer_ugb_grund :
    ugbAusschlussGrund25 ⟨2026, 12, 24⟩ .nein neutral false neutral .nein .nein .nein neutral271a .nein = some .nein ∧
    ugbAusschlussGrund25 ⟨2026, 12, 24⟩ .nein { neutral with besitztAnteileGesellschaft := true } false neutral .nein .nein .nein neutral271a .nein
      = some .ja := by decide

/-- § 25 Abs 5 Satz 2: Befangenheit (§ 271 Abs 1), Gesellschaftsgründe (Abs 4) und § 271a, soweit er sinngemäß gilt; ein offener Grund gibt `offen`,
    nie `nein`. Gilt § 271a nicht sinngemäß, sperrt er nicht. -/
theorem pruefer_befangen_offen :
    ugbAusschlussGrund25 ⟨2026, 12, 24⟩ .ja neutral false neutral .nein .nein .nein neutral271a .nein = some .ja ∧
    ugbAusschlussGrund25 ⟨2026, 12, 24⟩ .offen neutral false neutral .nein .nein .nein neutral271a .nein = some .offen ∧
    ugbAusschlussGrund25 ⟨2026, 12, 24⟩ .nein neutral false neutral .nein .ja .nein neutral271a .nein = some .ja ∧
    ugbAusschlussGrund25 ⟨2026, 12, 24⟩ .nein neutral false neutral .nein .offen .nein neutral271a .nein = some .offen ∧
    ugbAusschlussGrund25 ⟨2026, 12, 24⟩ .nein neutral false neutral .nein .nein .ja
      { neutral271a with mitwirkungInformationssysteme := true } .nein = some .ja ∧
    ugbAusschlussGrund25 ⟨2026, 12, 24⟩ .nein neutral false neutral .nein .nein .offen
      { neutral271a with mitwirkungInformationssysteme := true } .nein = some .offen ∧
    ugbAusschlussGrund25 ⟨2026, 12, 24⟩ .nein neutral false neutral .nein .nein .nein
      { neutral271a with mitwirkungInformationssysteme := true } .nein = some .nein ∧
    ugbAusschlussGrund25 ⟨2026, 12, 24⟩ .nein neutral false neutral .nein .nein .ja neutral271a .ja = some .ja ∧
    ugbAusschlussGrund25 ⟨2026, 12, 24⟩ .nein neutral false neutral .nein .nein .nein neutral271a .ja = some .nein ∧
    ugbAusschlussGrund25 ⟨2009, 7, 31⟩ .ja neutral false neutral .nein .nein .nein neutral271a .nein = none := by decide

/-- § 26: Umfang, Berichtsinhalt, Einreichung. -/
theorem pruefung_und_bericht :
    pruefpunkte26 ⟨2026, 12, 24⟩ false = some [.angaben] ∧ pruefpunkte26 ⟨2026, 12, 24⟩ true = some [.angaben, .wert] ∧
    berichtsmaengel26 ⟨2026, 12, 24⟩ true true false false false = some [] ∧
    berichtsmaengel26 ⟨2026, 12, 24⟩ false false true false false = some [.schriftlich, .darlegung, .gegenstand, .methoden] ∧
    berichtEingereicht26 ⟨2026, 12, 24⟩ true true false = some .ausgeschlossen ∧
    berichtEingereicht26 ⟨2026, 12, 24⟩ true false true = some .ausgeschlossen ∧
    berichtEingereicht26 ⟨2026, 12, 24⟩ true true true = some .nichtGeregelt ∧
    berichtEingereicht26 ⟨2026, 12, 24⟩ false false false = some .nichtGeregelt := by decide

/-- § 26 Abs 3 Satz 2: Der Bericht ist beim Gericht einsehbar, ohne Interessennachweis. -/
theorem bericht_einsicht :
    berichtEinsehbar26 ⟨2026, 12, 24⟩ true true = some .besteht ∧ berichtEinsehbar26 ⟨2026, 12, 24⟩ false true = some .nichtGeregelt ∧
    berichtEinsehbar26 ⟨2026, 12, 24⟩ true false = some .nichtGeregelt := by decide

/-- § 27 Abs 1: Unanfechtbare Entscheidung, kein Bericht bei Weigerung; vor 1. August 2011 keine Antwort. -/
theorem aufklaerungsstreit :
    rechtsmittelGegenAufklaerungsentscheidung27 ⟨2026, 12, 24⟩ true = some .ausgeschlossen ∧
    rechtsmittelGegenAufklaerungsentscheidung27 ⟨2026, 12, 24⟩ false = some .nichtGeregelt ∧
    pruefberichtErstattet27 ⟨2026, 12, 24⟩ true = some .ausgeschlossen ∧ pruefberichtErstattet27 ⟨2026, 12, 24⟩ false = some .nichtGeregelt ∧
    aufklaerungspflicht27 ⟨2026, 12, 24⟩ .ja = some .besteht ∧ aufklaerungspflicht27 ⟨2026, 12, 24⟩ .offen = some .offen ∧
    aufklaerungspflicht27 ⟨2011, 7, 31⟩ .ja = none := by decide

/-- § 27 Abs 2: Nur notwendige Auslagen zählen zum Feststehenden; offene Posten stehen getrennt. -/
theorem pruefer_anspruch :
    anspruchDerPruefer27 ⟨2026, 12, 24⟩ [(500, .ja), (300, .nein)] 10000 = some ⟨10500, []⟩ ∧
    anspruchDerPruefer27 ⟨2026, 12, 24⟩ [(500, .ja), (300, .offen), (7, .offen)] 10000 = some ⟨10500, [300, 7]⟩ ∧
    anspruchDerPruefer27 ⟨2011, 7, 31⟩ [] 10000 = none ∧
    rekursGegenEntlohnung27 ⟨2026, 12, 24⟩ .erste = some .besteht ∧ rekursGegenEntlohnung27 ⟨2026, 12, 24⟩ .zweite = some .ausgeschlossen := by decide

/-- § 28: Alle drei Gruppen; die Einzahlung darf um bezahlte Gründungskosten vermindert zur Verfügung stehen. -/
theorem anmeldung_einzahlung :
    anmeldendeVollzaehlig28 ⟨2026, 12, 24⟩ true true false = some .ausgeschlossen ∧
    anmeldendeVollzaehlig28 ⟨2026, 12, 24⟩ true true true = some .nichtGeregelt ∧
    bareinlageErfuellt28 ⟨2026, 12, 24⟩ true 1000 1000 100 900 = some true ∧
    bareinlageErfuellt28 ⟨2026, 12, 24⟩ true 1000 1000 0 900 = some false ∧
    bareinlageErfuellt28 ⟨2026, 12, 24⟩ true 1000 999 100 900 = some false ∧
    bareinlageErfuellt28 ⟨2026, 12, 24⟩ false 1000 1000 0 1000 = some false ∧
    anmeldungZulaessig28 ⟨2026, 12, 24⟩ true false = some .ausgeschlossen ∧
    anmeldungZulaessig28 ⟨2026, 12, 24⟩ true true = some .nichtGeregelt := by decide

/-- § 28a Abs 1 ohne Aufgeld wie `Grundzuege.einforderungOk`; mit Aufgeld der ganze Mehrbetrag dazu. -/
theorem einforderung_ohne_aufgeld (g e : Nat) :
    eingeforderterBetragGenuegt28a ⟨2026, 12, 24⟩ g g e = some (AustrianLawLean.AktG.Grundzuege.einforderungOk g e) := by
  have hd : Datum.lt ⟨2026, 12, 24⟩ fassung2009 = false := by decide
  simp [eingeforderterBetragGenuegt28a, seit, hd, AustrianLawLean.AktG.Grundzuege.einforderungOk]

/-- § 28a Abs 1: Bei 100 Cent Mindestbetrag und 150 Cent Ausgabebetrag sind 75 Cent einzufordern. -/
theorem einforderung_mit_aufgeld :
    eingeforderterBetragGenuegt28a ⟨2026, 12, 24⟩ 100 150 75 = some true ∧
    eingeforderterBetragGenuegt28a ⟨2026, 12, 24⟩ 100 150 74 = some false ∧
    eingeforderterBetragGenuegt28a ⟨2026, 12, 24⟩ 100 99 75 = none := by decide

/-- § 29: Angaben, Nachweise, Beilagen, Form. -/
theorem anmeldeunterlagen :
    fehlendeAnmeldeangaben29 ⟨2026, 12, 24⟩ true false true false true = some [.ausgabebetrag, .geburtsdatum] ∧
    nachweisFreieVerfuegung29 ⟨2026, 12, 24⟩ false = some .ausgeschlossen ∧
    nachweisFreieVerfuegung29 ⟨2026, 12, 24⟩ true = some .nichtGeregelt ∧
    kostennachweisGenuegt29 ⟨2026, 12, 24⟩ 0 false false = some .nichtGeregelt ∧
    kostennachweisGenuegt29 ⟨2026, 12, 24⟩ 1 true true = some .nichtGeregelt ∧
    kostennachweisGenuegt29 ⟨2026, 12, 24⟩ 1 false true = some .ausgeschlossen ∧
    kostennachweisGenuegt29 ⟨2026, 12, 24⟩ 1 true false = some .ausgeschlossen ∧
    beilagen29 ⟨2026, 12, 24⟩ false false false = some [.satzungUndUrkunden, .bestellungsurkunden, .berichte] ∧
    beilagen29 ⟨2026, 12, 24⟩ true true true = some [.satzungUndUrkunden, .vertraege, .aufwandsberechnung, .bestellungsurkunden, .berichte,
      .pruefberichtDerGruendungspruefer, .genehmigung] ∧
    einreichformGenuegt29 ⟨2026, 12, 24⟩ .einfacheKopie = some .ausgeschlossen ∧
    einreichformGenuegt29 ⟨2026, 12, 24⟩ .ausfertigung = some .nichtGeregelt := by decide

/-- § 31: Ablehnungsgründe und Abhilfe. -/
theorem ablehnung_und_abhilfe :
    ablehnungWegenErrichtung31 ⟨2026, 12, 24⟩ .nein = some .besteht ∧ ablehnungWegenErrichtung31 ⟨2026, 12, 24⟩ .ja = some .nichtGeregelt ∧
    ablehnungWegenBericht31 ⟨2026, 12, 24⟩ false true = some .besteht ∧ ablehnungWegenBericht31 ⟨2026, 12, 24⟩ false false = some .nichtGeregelt ∧
    ablehnungWegenWert31 ⟨2026, 12, 24⟩ true false 99 100 .ja = some .besteht ∧
    ablehnungWegenWert31 ⟨2026, 12, 24⟩ true false 100 100 .ja = some .nichtGeregelt ∧
    ablehnungWegenWert31 ⟨2026, 12, 24⟩ false false 1 100 .ja = some .nichtGeregelt ∧
    ablehnungWegenWert31 ⟨2026, 12, 24⟩ false true 90 100 .offen = some .offen ∧
    gelegenheitZurAbhilfe31 ⟨2026, 12, 24⟩ .besteht .nichtGeregelt = some .besteht ∧
    gelegenheitZurAbhilfe31 ⟨2026, 12, 24⟩ .nichtGeregelt .besteht = some .besteht ∧
    gelegenheitZurAbhilfe31 ⟨2026, 12, 24⟩ .offen .besteht = some .besteht ∧
    gelegenheitZurAbhilfe31 ⟨2026, 12, 24⟩ .nichtGeregelt .offen = some .offen ∧
    gelegenheitZurAbhilfe31 ⟨2026, 12, 24⟩ .offen .nichtGeregelt = some .offen ∧
    gelegenheitZurAbhilfe31 ⟨2026, 12, 24⟩ .nichtGeregelt .nichtGeregelt = some .nichtGeregelt := by decide

/-- § 32: Zeitdauer und genehmigtes Kapital nur, wenn die Satzung sie regelt. -/
theorem eintragungsinhalt_grund :
    eintragungsinhalt32 ⟨2026, 12, 24⟩ false false
      = some [.firma, .sitz, .geschaeftsanschrift, .tagDerSatzung, .aufsichtsrat, .grundkapital, .vorstand, .vertretungsbefugnis] ∧
    (eintragungsinhalt32 ⟨2026, 12, 24⟩ true true).map List.length = some 10 := by decide

/-- § 25 Abs 5: Ausschlussgründe eines Berufsgenossen wirken nur bei gemeinsamer Berufsausübung; §§ 29 und 32: die vollständigen Listen. -/
theorem aktg_listen25_29_32 :
    ugbAusschlussGrund25 ⟨2026, 12, 24⟩ .nein neutral true { neutral with besitztAnteileGesellschaft := true } .nein .nein .nein neutral271a .nein = some .ja ∧
    ugbAusschlussGrund25 ⟨2026, 12, 24⟩ .nein neutral false { neutral with besitztAnteileGesellschaft := true } .nein .nein .nein neutral271a .nein = some .nein ∧
    fehlendeAnmeldeangaben29 ⟨2026, 12, 24⟩ false false false false false
      = some [.erklaerung, .ausgabebetrag, .eingezahlterBetrag, .geburtsdatum, .vertretungsbefugnis] ∧
    eintragungsinhalt32 ⟨2026, 12, 24⟩ true false
      = some [.firma, .sitz, .geschaeftsanschrift, .tagDerSatzung, .aufsichtsrat, .grundkapital, .vorstand, .vertretungsbefugnis, .zeitdauer] ∧
    eintragungsinhalt32 ⟨2026, 12, 24⟩ false true
      = some [.firma, .sitz, .geschaeftsanschrift, .tagDerSatzung, .aufsichtsrat, .grundkapital, .vorstand, .vertretungsbefugnis, .genehmigtesKapital] := by decide +kernel

end AustrianLawLean.AktG.PruefungAnmeldung
