import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EStG.Lohnzettel
import AustrianLawLean.EStG.Sonderzahlungen
import AustrianLawLean.EStG.Veranlagung

/-!
# Lohnkonto, Lohnzahlungszeitraum und Einbehaltung der Lohnsteuer (§§ 76, 77, 78 EStG 1988)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, EStG 1988 (Gesetzesnummer `10004570`): § 76 (`NOR40263371`), § 77 (`NOR40274897`), § 78 (`NOR40205208`).
Das Modul rechnet die Fristen und Angaben des Lohnkontos (§ 76), bestimmt den Lohnzahlungszeitraum und die Neuberechnung durch Aufrollen (§ 77: Berufsverbandsbeiträge, sonstige Bezüge innerhalb des Jahressechstels, Kontrollsechstel, Bezüge für das Vorjahr) und regelt den Einbehalt der Lohnsteuer bei Zahlungen, Abschlägen, Mittelmangel, geldwerten Vorteilen und die Abrechnung (§ 78). Die Neuberechnung der Steuer nach § 77 Abs 4 nutzt `Veranlagung.neuSteuerCent` (dieselbe Formel wie § 41 Abs 4), die Werte 2026 und 2027 stammen aus `Sonderzahlungen`, die Kennung aus `Lohnzettel`. Die Abfuhr steht in `AbfuhrHaftung`.

Zitate:
* **§ 76 EStG 1988:**
  * § 76 Abs 1 Satz 1: „Der Arbeitgeber hat für jeden Arbeitnehmer spätestens ab dem 15. Tag des Monats, der dem Beginn des Dienstverhältnisses folgt, ein Lohnkonto zu führen.“
  * § 76 Abs 1 Satz 2: „Im Lohnkonto hat der Arbeitgeber Folgendes anzugeben:“
  * § 76 Abs 1 Strich 1: „Name,“
  * § 76 Abs 1 Strich 2: „Sozialversicherungsnummer,“
  * § 76 Abs 1 Strich 3: „Wohnsitz,“
  * § 76 Abs 1 Strich 4: „Alleinverdiener/Alleinerzieherabsetzbetrag und Kinderzuschläge zum Alleinverdiener/Alleinerzieherabsetzbetrag laut Antrag des Arbeitnehmers,“
  * § 76 Abs 1 Strich 5: „Name und Sozialversicherungsnummer des (Ehe)Partners, wenn der Alleinverdienerabsetzbetrag berücksichtigt wurde,“
  * § 76 Abs 1 Strich 6: „Name und Sozialversicherungsnummer des (jüngsten) Kindes, wenn der Alleinerzieherabsetzbetrag berücksichtigt wurde,“
  * § 76 Abs 1 Strich 7: „Name und Sozialversicherungsnummer des Kindes (der Kinder), wenn der Kinderzuschlag (die Kinderzuschläge) berücksichtigt wurde,“
  * § 76 Abs 1 Strich 8: „Name, Sozialversicherungsnummer und Geburtsdatum des Kindes (der Kinder), wenn ein Familienbonus Plus gemäß § 33 Abs. 3a berücksichtigt wurde, sowie die Anzahl der Monate und die Höhe des berücksichtigten Familienbonus Plus,“
  * § 76 Abs 1 Strich 9: „Pauschbetrag gemäß § 16 Abs. 1 Z 6 und Kostenbeiträge gemäß § 16 Abs. 1 Z 6 lit. i,“
  * § 76 Abs 1 Strich 10 Satz 1: „Freibetrag laut Mitteilung zur Vorlage beim Arbeitgeber (§ 63).“
  * § 76 Abs 1 Strich 10 Satz 2: „Wurde eine Sozialversicherungsnummer nicht vergeben, ist jeweils das Geburtsdatum anstelle der Sozialversicherungsnummer anzuführen.“
  * § 76 Abs 2 Satz 1: „Der Bundesminister für Finanzen wird ermächtigt, mit Verordnung“
  * § 76 Abs 2 Strich 1: „weitere Daten, die für Zwecke der Berechnung, Einbehaltung, Abfuhr und Prüfung lohnabhängiger Abgaben von Bedeutung und in das Lohnkonto einzutragen sind, und“
  * § 76 Abs 2 Strich 2: „Erleichterungen für bestimmte Gruppen von Steuerpflichtigen bei der Führung des Lohnkontos“
  * § 76 Abs 2 Schlussteil: „festzulegen.“
* **§ 77 EStG 1988:**
  * § 77 Abs 1 Satz 1: „Ist der Arbeitnehmer bei einem Arbeitgeber im Kalendermonat durchgehend beschäftigt, ist der Lohnzahlungszeitraum der Kalendermonat.“
  * § 77 Abs 1 Satz 2: „Beginnt oder endet die Beschäftigung während eines Kalendermonats, so ist der Lohnzahlungszeitraum der Kalendertag.“
  * § 77 Abs 1 Satz 3: „Der Kalendertag ist auch dann der Lohnzahlungszeitraum, wenn bei der Berechnung der Lohnsteuer unter Berücksichtigung eines Abkommens zur Vermeidung der Doppelbesteuerung oder einer Maßnahme gemäß § 48 BAO ein Teil des für den Kalendermonat bezogenen Lohns aus der inländischen Steuerbemessungsgrundlage ausgeschieden wird.“
  * § 77 Abs 2 Satz 1: „Eine durchgehende Beschäftigung liegt insbesondere auch dann vor, wenn der Arbeitnehmer während eines Kalendermonats regelmäßig beschäftigt ist (aufrechtes Dienstverhältnis).“
  * § 77 Abs 2 Satz 2: „Dabei kann der Arbeitnehmer auch für einzelne Tage keinen Lohn beziehen.“
  * § 77 Abs 3 Satz 1: „Der Arbeitgeber kann im laufenden Kalenderjahr von den zum laufenden Tarif zu versteuernden Bezügen durch Aufrollen der vergangenen Lohnzahlungszeiträume die Lohnsteuer neu berechnen.“
  * § 77 Abs 3 Satz 2: „Umfaßt die Aufrollung die Bezüge des Monats Dezember, können dabei vom Arbeitnehmer entrichtete Beiträge für die freiwillige Mitgliedschaft bei Berufsverbänden gemäß § 16 Abs. 1 Z 3 lit. b berücksichtigt werden, wenn“
  * § 77 Abs 3 Strich 1: „der Arbeitnehmer im Kalenderjahr ständig von diesem Arbeitgeber Arbeitslohn (§ 25) erhalten hat,“
  * § 77 Abs 3 Strich 2: „der Arbeitgeber keine Freibeträge auf Grund einer Mitteilung im Sinne des § 63 berücksichtigt hat und“
  * § 77 Abs 3 Strich 3 Satz 1: „dem Arbeitgeber die entsprechenden Belege vorgelegt werden.“
  * § 77 Abs 3 Strich 3 Satz 2: „Eine Neuberechnung der Lohnsteuer ist, abgesehen von Fällen gemäß Abs. 4a, nicht mehr zulässig, wenn im laufenden Kalenderjahr an den Arbeitnehmer Krankengeld aus der gesetzlichen Krankenversicherung ausbezahlt wird.“
  * § 77 Abs 4 Satz 1: „Der Arbeitgeber kann bei Arbeitnehmern, die im Kalenderjahr ständig von diesem Arbeitgeber Arbeitslohn (§ 25) erhalten haben, in dem Monat, in dem der letzte sonstige Bezug für das Kalenderjahr ausgezahlt wird, die Lohnsteuer für die im Kalenderjahr zugeflossenen sonstigen Bezüge innerhalb des Jahressechstels gemäß § 67 Abs. 1 und 2 sowie für Bezüge gemäß § 67 Abs. 5 zweiter Teilstrich, die gemäß § 67 Abs. 1 zu versteuern sind, neu berechnen, wenn das Jahressechstel 2 615 Euro … übersteigt.“
  * § 77 Abs 4 Satz 2: „Die Bemessungsgrundlage sind die sonstigen Bezüge innerhalb des Jahressechstels gemäß § 67 Abs. 1 und 2 sowie Bezüge gemäß § 67 Abs. 5 zweiter Teilstrich, die gemäß § 67 Abs. 1 zu versteuern sind, abzüglich der darauf entfallenden Beiträge gemäß § 62 Z 3, 4 und 5.“
  * § 77 Abs 4 Satz 3: „Bis zu einem Jahressechstel von 25 000 Euro beträgt die Steuer 6% der 620 Euro übersteigenden Bemessungsgrundlage, jedoch höchstens 30% der 2 490 Euro … übersteigenden Bemessungsgrundlage.“
  * § 77 Abs 4a Satz 1: „Der Arbeitgeber hat bei Auszahlung des letzten laufenden Bezuges im Kalenderjahr ein Sechstel der im Kalenderjahr zugeflossenen laufenden Bezüge zu ermitteln (Kontrollsechstel).“
  * § 77 Abs 4a Z 1 Satz 1: „Wurden im laufenden Kalenderjahr insgesamt mehr sonstige Bezüge als das Kontrollsechstel mit den festen Steuersätzen gemäß § 67 Abs. 1 versteuert, hat der Arbeitgeber die das Kontrollsechstel übersteigenden Beträge durch Aufrollen nach § 67 Abs. 10 zu versteuern; dies gilt nicht, wenn beim Arbeitnehmer im Kalenderjahr mindestens einer der folgenden Fälle vorliegt:“
  * § 77 Abs 4a Z 1 lit a: „Elternkarenz,“
  * § 77 Abs 4a Z 1 lit b: „Bezug von Krankengeld aus der gesetzlichen Krankenversicherung,“
  * § 77 Abs 4a Z 1 lit c: „Bezug von Rehabilitationsgeld gemäß § 143a ASVG,“
  * § 77 Abs 4a Z 1 lit d: „Pflegekarenz oder Pflegeteilzeit gemäß § 14c oder § 14d AVRAG,“
  * § 77 Abs 4a Z 1 lit e: „Familienhospizkarenz oder Familienhospizteilzeit gemäß § 14a oder § 14b AVRAG,“
  * § 77 Abs 4a Z 1 lit f: „Wiedereingliederungsteilzeit gemäß § 13a AVRAG,“
  * § 77 Abs 4a Z 1 lit g: „Grundwehrdienst gemäß § 20 Wehrgesetz 2001 oder Zivildienst gemäß § 6a Zivildienstgesetz 1986,“
  * § 77 Abs 4a Z 1 lit h: „Bezug von Altersteilzeitgeld gemäß § 27 AlVG,“
  * § 77 Abs 4a Z 1 lit i: „Teilpension gemäß § 4a Allgemeines Pensionsgesetz (APG) oder“
  * § 77 Abs 4a Z 1 lit j: „Beendigung des Dienstverhältnisses, wenn im Kalenderjahr kein neues Dienstverhältnis bei demselben Arbeitgeber oder einem mit diesem verbundenen Konzernunternehmen eingegangen wird.“
  * § 77 Abs 4a Z 2: „Wurden im laufenden Kalenderjahr insgesamt weniger sonstige Bezüge als das Kontrollsechstel mit den festen Steuersätzen gemäß § 67 Abs. 1 versteuert, hat der Arbeitgeber den nicht ausgeschöpften Differenzbetrag auf das Kontrollsechstel durch Aufrollen nach § 67 Abs. 1 zu versteuern, wenn entsprechende sonstige Bezüge gemäß § 67 Abs. 1 und 2 ausbezahlt und gemäß § 67 Abs. 10 besteuert worden sind.“
  * § 77 Abs 5 Satz 1: „Werden Bezüge für das Vorjahr bis zum 15. Februar ausgezahlt, kann der Arbeitgeber durch Aufrollen der Lohnzahlungszeiträume des Vorjahres die Lohnsteuer neu berechnen.“
  * § 77 Abs 5 Satz 2: „Erfolgt keine Aufrollung, sind die Bezüge dem Lohnzahlungszeitraum Dezember des Vorjahres zuzuordnen.“
  * § 77 Abs 5 Satz 3: „(___________________ Anm. 1: gemäß BGBl. II Nr. 260/2026 für 2027: 2 675 Euro Anm. 2: für 2027: 2 547 Euro)“
* **§ 78 EStG 1988:**
  * § 78 Abs 1 Satz 1: „Der Arbeitgeber hat die Lohnsteuer des Arbeitnehmers bei jeder Lohnzahlung einzubehalten.“
  * § 78 Abs 1 Satz 2: „Als Lohnzahlungen gelten auch Vorschuss- oder Abschlagszahlungen, sonstige vorläufige Zahlungen auf erst später fällig werdenden Arbeitslohn, Bezüge aus einer gesetzlichen Krankenversorgung sowie im Rahmen des Dienstverhältnisses von einem Dritten geleistete Vergütungen, wenn der Arbeitgeber weiß oder wissen muss, dass derartige Vergütungen geleistet werden.“
  * § 78 Abs 2 Satz 1: „Arbeitgeber, die ihren Arbeitnehmern den Arbeitslohn während eines Kalendermonats regelmäßig nur in ungefährer Höhe in Teilbeträgen auszahlen (Abschlagszahlung) und erst für den Kalendermonat eine genaue Lohnabrechnung vornehmen, können die Lohnsteuer abweichend von Abs. 1 erst bei der Lohnabrechnung einbehalten.“
  * § 78 Abs 2 Satz 2: „Voraussetzung ist, daß die Lohnabrechnung bis zum 15. Tag des folgenden Kalendermonats erfolgt.“
  * § 78 Abs 2 Satz 3: „Das Finanzamt kann jedoch anordnen, daß die Lohnsteuer gemäß Abs. 1 einzubehalten ist.“
  * § 78 Abs 3: „Reichen die dem Arbeitgeber zur Verfügung stehenden Mittel zur Zahlung des vollen vereinbarten Arbeitslohnes nicht aus, so hat er die Lohnsteuer von dem tatsächlich zur Auszahlung gelangenden niedrigeren Betrag zu berechnen und einzubehalten.“
  * § 78 Abs 4 Satz 1: „Besteht der Arbeitslohn ganz oder teilweise aus geldwerten Vorteilen und reicht der Barlohn zur Deckung der unter Berücksichtigung des Wertes der geldwerten Vorteile (§ 15 Abs. 2) einzubehaltenden Lohnsteuer nicht aus, so hat der Arbeitnehmer dem Arbeitgeber den zur Deckung der Lohnsteuer erforderlichen Betrag, soweit er nicht durch Barlohn gedeckt ist, zu zahlen.“
  * § 78 Abs 4 Satz 2: „Soweit der Arbeitnehmer dieser Verpflichtung nicht nachkommt, hat der Arbeitgeber einen dem Betrag im Wert entsprechenden Teil des Arbeitslohnes (geldwerten Vorteiles) zurückzubehalten und daraus die Lohnsteuer für Rechnung des Arbeitnehmers zu decken.“
  * § 78 Abs 5 Satz 1: „Der Arbeitgeber hat dem Arbeitnehmer spätestens mit der Lohnzahlung für den Lohnzahlungszeitraum eine Abrechnung für den im Kalendermonat ausbezahlten Arbeitslohn auszuhändigen oder elektronisch zur Verfügung zu stellen.“
  * § 78 Abs 5 Satz 2: „Diese Abrechnung hat zumindest folgende Angaben zu enthalten:“
  * § 78 Abs 5 Strich 1: „Bruttobezüge gemäß § 25,“
  * § 78 Abs 5 Strich 2: „Beitragsgrundlage für Pflichtbeiträge gemäß § 16 Abs. 1 Z 3 lit. a, Z 4 und Z 5,“
  * § 78 Abs 5 Strich 3: „Pflichtbeiträge gemäß § 16 Abs. 1 Z 3 lit. a, Z 4 und 5,“
  * § 78 Abs 5 Strich 4: „Bemessungsgrundlage für die Ermittlung der Lohnsteuer,“
  * § 78 Abs 5 Strich 5: „die Bemessungsgrundlage für den Beitrag zur Mitarbeitervorsorgekasse (§ 26 Z 7 lit. d) und den geleisteten Beitrag,“
  * § 78 Abs 5 Strich 6: „die Höhe des berücksichtigten Familienbonus Plus (§ 33 Abs. 3a),“
  * § 78 Abs 5 Strich 7: „Lohnsteuer.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 15. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 76 (1 Treffer), § 77 (0 Treffer), § 78 (1 Treffer); 0 Treffer heißt nur, dass unter dieser Zitierung nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.
* § 76 und § 78, OGH **RS0123007** (`ECLI:AT:OGH0002:2007:RS0123007`, 14Os51/07t; 2007-12-04): gelesen; der Rechtssatz betrifft die Strafbarkeit der Nichtabgabe von Lohnsteueranmeldungen nach dem FinStrG (Offenlegungspflicht, § 33 Abs 1 FinStrG) und sagt ausdrücklich, es sei unerheblich, ob die Pflicht zur Führung von Lohnkonten nach § 76 verletzt wurde. Er ändert die Rechenregeln dieses Moduls nicht; er betrifft das Finanzstrafrecht und ist nicht modelliert.

## Spannungen

**Wortlautfragen ohne Rechtsprechung** (nicht als Spannung geführt):
* § 76 Abs 1 Strich 9 („Pauschbetrag … und Kostenbeiträge“) nennt keine Bedingung; das Modell nimmt an, dass die Angabe nur nötig ist, wenn ein Pauschbetrag oder Kostenbeiträge anfallen.
* § 77 Abs 4 Satz 1 knüpft an „das Jahressechstel 2 615 Euro“ an, Satz 3 „bis zu einem Jahressechstel von 25 000 Euro“; § 41 Abs 4 spricht von den sonstigen Bezügen (siehe `Veranlagung.neuberechnung`). Das Modell folgt dem Wortlaut des § 77 (Jahressechstel) und rechnet die Steuer von der Bemessungsgrundlage. Für ein Jahressechstel über 25 000 Euro sagt § 77 Abs 4 nichts (`none`).
* § 77 Abs 4a Z 2: Lesart: Aufgerollt wird höchstens die Summe der nach Abs 10 besteuerten Bezüge („entsprechende sonstige Bezüge“), denn nur sie stehen zum Aufrollen bereit. Die Ausnahmen der Z 1 gelten nach dem Wortlaut nur für Z 1; das Modell wendet sie bei Z 2 nicht an. Weitere Anforderungen an die Entsprechung prüft das Modell nicht.
* § 77 Abs 3 Satz 2 und Strich 3: Der Text ist so gegliedert, dass der Satz über das Krankengeld am dritten Strich hängt; das Modell liest ihn als eigenen Satz (`aufrollenZulaessig`).
* § 77 Abs 4 Satz 1: Die Neuberechnung ist „in dem Monat, in dem der letzte sonstige Bezug für das Kalenderjahr ausgezahlt wird“ vorgesehen; das Modell prüft den Monat (`neuberechnungImMonat`, `neuberechnungMitZeitpunktCent`) und gibt außerhalb dieses Monats `none`, weil der Text für andere Monate nichts sagt.
* § 78 Abs 1 Satz 2: Für eine Vergütung Dritter, von der der Arbeitgeber nicht weiß und nicht wissen muss, sagt der Text nur, dass sie nicht als Lohnzahlung gilt; ob dann keine Einbehaltungspflicht besteht, sagt er nicht (`offen`).
* § 77 Abs 5: Das Aufrollen „kann“ der Arbeitgeber, der Text sagt nichts darüber, ob er es muss.
* § 78 Abs 1 Satz 2: Der Nebensatz „wenn der Arbeitgeber weiß oder wissen muss“ steht nach „Vergütungen“; das Modell bezieht ihn nur auf diese.
* § 78 Abs 2: „kann … erst bei der Lohnabrechnung einbehalten“ ist ein Wahlrecht; das Modell sagt „erlaubt“, nicht „muss“.

## Befunde

* **Lohnkonto (`lohnkonto_beispiele`, `lohnkonto_rechtzeitig_grenze`, `pflichtangaben_beispiele`, `kennung_beispiele`):** Ab dem 15. Tag des Folgemonats, auch über den Jahreswechsel; ohne Umstände drei Angaben, mit allen zehn.
* **Zeitraum und Aufrollen (`zeitraum_beispiele`, `berufsverband_beispiele`, `aufrollen_krankengeld`, `vorjahresbezug_beispiele`):** Monat oder Tag; Berufsverbandsbeiträge nur bei vier Voraussetzungen; Krankengeld sperrt das Aufrollen außer in Fällen des Abs 4a; Vorjahresbezüge bis 15. Februar.
* **Sechstel (`abs4_grenzen`, `anmerkung_2027`, `bemessung_abs4`, `kontrollsechstel_beispiel`, `jede_ausnahme_genuegt`, `aufrollung_beispiele`):** Die Neuberechnung gilt erst ab einem Jahressechstel über der Freigrenze (2 615 Euro; 2027: 2 675 Euro) und bis 25 000 Euro; Kontrollsechstel mit zehn Ausnahmen.
* **Einbehaltung (`einbehaltung_beispiele`, `zeitpunkt_beispiele`, `zeitpunkt_november`, `neuberechnung_zeitpunkt`, `mittelmangel_und_fehlbetrag`, `abrechnung_beispiele`):** Bei jeder Lohnzahlung, Abschläge bis zur Abrechnung am 15. des Folgemonats; Mittelmangel mindert die Bemessung; sieben Pflichtangaben der Abrechnung.

**Annahmen:**

Beträge in Cent. Die Umstände des Lohnkontos, die Ausnahmen des Abs 4a und der Zahlungsart sind Tatsachen des Aufrufers; ob der Arbeitgeber „weiß oder wissen muss“, ist eine Wertung. Die Steuer nach Abs 4 rechnet die vorhandene Formel nach `Veranlagung.neuSteuerCent`; die Lohnsteuer nach dem Tarif (§ 66) und die Berechnung der Sozialversicherungsbeiträge sind Eingaben. Prozentsätze und das Sechstel werden abgerundet.

## Mutationstest

`tools/mutiere.py` (Stand der Korrekturrunde): 157 Mutanten, 149 gültig, 148 getötet, 1 überlebt, 8 ungültig; Sätze ohne brechenden Mutanten: `anmerkung_2027`; Definitionen ohne gültigen Mutanten: `abrechnungVollstaendig` (alle Mutanten sind ungültig).
Überlebende Mutanten und ihre Behandlung:
* `neuberechnungMitZeitpunktCent` (vertauschte Argumente von `neuberechnungImMonat`): gleichwertig, die Gleichheit von Jahr und Monat ist symmetrisch.
* `anmerkung_2027` prüft nur Konstanten des Moduls Sonderzahlungen; in dieser Datei ist dafür nichts mutierbar.
* Der Monat November (Mutant `monat / 11`) ist durch `zeitpunkt_november` getötet.

## Nicht modelliert

* @nicht-modelliert p76/abs2: Verordnungsermächtigung (weitere Daten, Erleichterungen), keine Rechenregel


**Änderung BGBl. I Nr. 129/2026** (§ 77 Abs 5, `NOR40282704`, § 124b Z 513): neuer Satz „Änderungen der Lohnsteuerberechnung für das Vorjahr, einschließlich der Berichtigung zu Unrecht einbehaltener Beträge gemäß § 240 Abs. 1 BAO oder der Berechnung der Lohnsteuer unter Berücksichtigung eines Abkommens zur Vermeidung der Doppelbesteuerung oder einer Maßnahme gemäß § 48 BAO, kann der Arbeitgeber durch Aufrollen der Lohnzahlungszeiträume des Vorjahres bis zum 15. Februar vornehmen.“ Modelliert in `aenderungDurchAufrollenZulaessig`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 76, 77, 78 EStG 1988 (Lohnkonto, Lohnzahlungszeitraum, Aufrollen, Kontrollsechstel, Einbehaltung der Lohnsteuer), OGH RS0123007 | `lohnkonto_beispiele`, `abs4_grenzen`, `aufrollung_beispiele`, `zeitpunkt_beispiele`

namespace AustrianLawLean.EStG.LohnkontoEinbehaltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.EStG.Sonderzahlungen (Werte)

/-! ## Lohnkonto (§ 76) -/

/-- @key p76/abs1/satz1
    Das Lohnkonto ist spätestens ab dem 15. Tag des Monats zu führen, der dem Beginn des Dienstverhältnisses
    folgt (bei Beginn im Dezember: der 15. Jänner des Folgejahres). -/
def lohnkontoSpaetestensAb (beginn : Datum) : Datum :=
  ⟨beginn.jahr + beginn.monat / 12, beginn.monat % 12 + 1, 15⟩

/-- Das Lohnkonto wird rechtzeitig geführt, wenn die Führung spätestens am 15. Tag des Folgemonats beginnt. -/
def lohnkontoRechtzeitig (beginn gefuehrtAb : Datum) : Bool := Datum.le gefuehrtAb (lohnkontoSpaetestensAb beginn)

/-- Die Angaben im Lohnkonto. -/
inductive Angabe where
  | name
  | sozialversicherungsnummer
  | wohnsitz
  | absetzbetragUndKinderzuschlaegeLautAntrag
  | partnerBeiAlleinverdiener
  | kindBeiAlleinerzieher
  | kinderBeiKinderzuschlag
  | kinderBeiFamilienbonus
  | pauschbetragUndKostenbeitraege
  | freibetragLautMitteilung
  deriving DecidableEq, Repr

/-- Die Umstände, von denen die Angaben abhängen. -/
structure Umstaende where
  /-- Der Arbeitnehmer hat den Alleinverdiener- oder Alleinerzieherabsetzbetrag oder Kinderzuschläge beantragt. -/
  absetzbetragBeantragt : Bool
  /-- Der Alleinverdienerabsetzbetrag wurde berücksichtigt. -/
  alleinverdienerBeruecksichtigt : Bool
  /-- Der Alleinerzieherabsetzbetrag wurde berücksichtigt. -/
  alleinerzieherBeruecksichtigt : Bool
  /-- Kinderzuschläge wurden berücksichtigt. -/
  kinderzuschlagBeruecksichtigt : Bool
  /-- Ein Familienbonus Plus wurde berücksichtigt. -/
  familienbonusBeruecksichtigt : Bool
  /-- Ein Pauschbetrag nach § 16 Abs 1 Z 6 oder Kostenbeiträge sind angefallen (der Text nennt keine
      Bedingung; das ist die Annahme des Modells). -/
  pauschbetragAngefallen : Bool
  /-- Eine Mitteilung zur Vorlage beim Arbeitgeber (§ 63) mit Freibetrag liegt vor. -/
  freibetragMitteilung : Bool

/-- Die Angaben, die das Lohnkonto enthalten muss: immer Name, Sozialversicherungsnummer und Wohnsitz, die
    anderen nur, wenn der Umstand vorliegt.
    @key p76/abs1/satz2, p76/abs1/strich1, p76/abs1/strich2, p76/abs1/strich3, p76/abs1/strich4, p76/abs1/strich5, p76/abs1/strich6, p76/abs1/strich7, p76/abs1/strich8, p76/abs1/strich9, p76/abs1/strich10/satz1 -/
def pflichtangaben (u : Umstaende) : List Angabe :=
  [.name, .sozialversicherungsnummer, .wohnsitz]
  ++ (if u.absetzbetragBeantragt then [.absetzbetragUndKinderzuschlaegeLautAntrag] else [])
  ++ (if u.alleinverdienerBeruecksichtigt then [.partnerBeiAlleinverdiener] else [])
  ++ (if u.alleinerzieherBeruecksichtigt then [.kindBeiAlleinerzieher] else [])
  ++ (if u.kinderzuschlagBeruecksichtigt then [.kinderBeiKinderzuschlag] else [])
  ++ (if u.familienbonusBeruecksichtigt then [.kinderBeiFamilienbonus] else [])
  ++ (if u.pauschbetragAngefallen then [.pauschbetragUndKostenbeitraege] else [])
  ++ (if u.freibetragMitteilung then [.freibetragLautMitteilung] else [])

/-- @key p76/abs1/strich10/satz2
    Wurde eine Sozialversicherungsnummer nicht vergeben, steht jeweils das Geburtsdatum an ihrer Stelle (wie auf
    dem Lohnzettel, `AustrianLawLean.EStG.Lohnzettel.kennung`). -/
def kennung (svNummerVergeben : Bool) : AustrianLawLean.EStG.Lohnzettel.Kennung :=
  AustrianLawLean.EStG.Lohnzettel.kennung svNummerVergeben

/-! ## Lohnzahlungszeitraum und Aufrollen (§ 77) -/

/-- Der Lohnzahlungszeitraum. -/
inductive Zeitraum where
  | kalendermonat
  | kalendertag
  deriving DecidableEq, Repr

/-- @key p77/abs2/satz1, p77/abs2/satz2
    Eine durchgehende Beschäftigung liegt auch vor, wenn der Arbeitnehmer während des Kalendermonats regelmäßig
    beschäftigt ist (aufrechtes Dienstverhältnis); dabei kann er für einzelne Tage keinen Lohn beziehen
    (das ändert nichts, deshalb hat die Funktion dafür keinen Parameter). -/
def durchgehendBeschaeftigt (durchgehend regelmaessigImAufrechtenDienstverhaeltnis : Bool) : Bool :=
  durchgehend || regelmaessigImAufrechtenDienstverhaeltnis

/-- @key p77/abs1/satz1, p77/abs1/satz2, p77/abs1/satz3
    Bei durchgehender Beschäftigung ist der Lohnzahlungszeitraum der Kalendermonat; beginnt oder endet die
    Beschäftigung während des Monats, oder wird ein Teil des Lohns wegen eines Doppelbesteuerungsabkommens
    oder einer Maßnahme nach § 48 BAO aus der inländischen Bemessungsgrundlage ausgeschieden, ist es der
    Kalendertag. Trifft nichts zu (die Beschäftigung ist weder durchgehend noch beginnt oder endet sie), sagt
    § 77 nichts (`none`). -/
def lohnzahlungszeitraum (durchgehend beginntOderEndetImMonat teilAusgeschieden : Bool) : Option Zeitraum :=
  if beginntOderEndetImMonat || teilAusgeschieden then some .kalendertag
  else if durchgehend then some .kalendermonat
  else none

/-- @key p77/abs3/satz2
    Beiträge für die freiwillige Mitgliedschaft bei Berufsverbänden können bei einer Aufrollung, die den
    Dezember umfasst, nur berücksichtigt werden, wenn der Arbeitnehmer ständig von diesem Arbeitgeber
    Arbeitslohn erhalten hat, der Arbeitgeber keine Freibeträge nach § 63 berücksichtigt hat und die Belege
    vorgelegt werden. -/
def berufsverbandBeruecksichtigbar (aufrollungUmfasstDezember staendigVonDiesem keineFreibetraege belegeVorgelegt : Bool) : Bool :=
  aufrollungUmfasstDezember && staendigVonDiesem && keineFreibetraege && belegeVorgelegt

/-- @key p77/abs3/satz1, p77/abs3/strich1, p77/abs3/strich2, p77/abs3/strich3/satz1, p77/abs3/strich3/satz2
    Der Arbeitgeber kann im laufenden Kalenderjahr durch Aufrollen neu berechnen. Nicht mehr zulässig ist es,
    abgesehen von Fällen des Abs 4a, wenn im laufenden Kalenderjahr Krankengeld aus der gesetzlichen
    Krankenversicherung ausbezahlt wird. -/
def aufrollenZulaessig (krankengeldAusbezahlt fallAbs4a : Bool) : Bool := !(krankengeldAusbezahlt && !fallAbs4a)

/-- 25 000 Euro in Cent. -/
def grenze25000Cent : Nat := 2500000

/-- @key p77/abs4/satz2
    Die Bemessungsgrundlage: die sonstigen Bezüge innerhalb des Jahressechstels abzüglich der darauf
    entfallenden Beiträge nach § 62 Z 3, 4 und 5 (nicht unter null). -/
def bemessungAbs4Cent (sonstigeInnerhalbSechstelCent beitraegeCent : Nat) : Nat := sonstigeInnerhalbSechstelCent - beitraegeCent

/-- @key p77/abs4/satz1, p77/abs4/satz3
    Der Arbeitgeber kann die Lohnsteuer auf die sonstigen Bezüge innerhalb des Jahressechstels neu berechnen,
    wenn der Arbeitnehmer im Kalenderjahr ständig von ihm Arbeitslohn erhalten hat und das Jahressechstel
    2 615 Euro übersteigt (2027: 2 675 Euro). Bis zu einem Jahressechstel von 25 000 Euro beträgt die Steuer 6 %
    der 620 Euro übersteigenden Bemessungsgrundlage, höchstens 30 % der 2 490 Euro (2027: 2 547 Euro)
    übersteigenden Bemessungsgrundlage. Für ein Jahressechstel darüber und für alle, die die Voraussetzungen
    nicht erfüllen, sagt Abs 4 nichts (`none`); das Modell rechnet nach `Veranlagung.neuSteuerCent`. -/
def neuberechnungAbs4Cent (w : Werte) (staendigVonDiesem : Bool) (jahressechstelCent bemessungCent : Nat) : Option Nat :=
  if staendigVonDiesem && 100 * w.freigrenzeEuro < jahressechstelCent && jahressechstelCent ≤ grenze25000Cent then
    some (AustrianLawLean.EStG.Veranlagung.neuSteuerCent w bemessungCent)
  else none

/-- @key p77/abs4/satz1
    Zeitpunkt der Neuberechnung: in dem Monat, in dem der letzte sonstige Bezug für das Kalenderjahr
    ausgezahlt wird (`neuberechnung` ist der Tag der Neuberechnung, `letzterSonstigerBezug` der Tag der
    Auszahlung des letzten sonstigen Bezuges). -/
def neuberechnungImMonat (neuberechnung letzterSonstigerBezug : Datum) : Bool :=
  neuberechnung.jahr = letzterSonstigerBezug.jahr && neuberechnung.monat = letzterSonstigerBezug.monat

/-- @key p77/abs4/satz1
    Die Neuberechnung nach Abs 4 mit Zeitpunkt: außerhalb des Monats des letzten sonstigen Bezuges sagt der
    Text nichts (`none`). -/
def neuberechnungMitZeitpunktCent (w : Werte) (staendigVonDiesem : Bool) (jahressechstelCent bemessungCent : Nat)
    (neuberechnung letzterSonstigerBezug : Datum) : Option Nat :=
  if neuberechnungImMonat neuberechnung letzterSonstigerBezug then
    neuberechnungAbs4Cent w staendigVonDiesem jahressechstelCent bemessungCent
  else none

/-- Ausnahmen des Abs 4a Z 1: mindestens einer der Fälle liegt im Kalenderjahr vor. -/
structure Ausnahmen where
  elternkarenz : Bool
  krankengeld : Bool
  rehabilitationsgeld : Bool
  pflegekarenzOderTeilzeit : Bool
  familienhospizkarenzOderTeilzeit : Bool
  wiedereingliederungsteilzeit : Bool
  grundwehrdienstOderZivildienst : Bool
  altersteilzeitgeld : Bool
  teilpension : Bool
  /-- Beendigung des Dienstverhältnisses, wenn im Kalenderjahr kein neues bei demselben Arbeitgeber oder
      einem verbundenen Konzernunternehmen eingegangen wird. -/
  beendigungOhneNeuesDienstverhaeltnis : Bool

/-- Mindestens einer der zehn Fälle liegt vor.
    @key p77/abs4a/z1/lita, p77/abs4a/z1/litb, p77/abs4a/z1/litc, p77/abs4a/z1/litd, p77/abs4a/z1/lite, p77/abs4a/z1/litf, p77/abs4a/z1/litg, p77/abs4a/z1/lith, p77/abs4a/z1/liti, p77/abs4a/z1/litj -/
def ausnahmeVorliegt (a : Ausnahmen) : Bool :=
  a.elternkarenz || a.krankengeld || a.rehabilitationsgeld || a.pflegekarenzOderTeilzeit ||
  a.familienhospizkarenzOderTeilzeit || a.wiedereingliederungsteilzeit || a.grundwehrdienstOderZivildienst ||
  a.altersteilzeitgeld || a.teilpension || a.beendigungOhneNeuesDienstverhaeltnis

/-- @key p77/abs4a/satz1
    Das Kontrollsechstel: ein Sechstel der im Kalenderjahr zugeflossenen laufenden Bezüge (bei Auszahlung des
    letzten laufenden Bezuges; abgerundet). -/
def kontrollsechstelCent (laufendeBezuegeCent : Nat) : Nat := laufendeBezuegeCent / 6

/-- Das Ergebnis der Prüfung gegen das Kontrollsechstel. -/
inductive Aufrollung where
  /-- Der übersteigende Betrag ist durch Aufrollen nach § 67 Abs 10 zu versteuern. -/
  | nachAbs10 (betragCent : Nat)
  /-- Der nicht ausgeschöpfte Differenzbetrag ist durch Aufrollen nach § 67 Abs 1 zu versteuern. -/
  | nachAbs1 (betragCent : Nat)
  /-- Abs 4a verlangt kein Aufrollen. -/
  | keinePflichtNachAbs4a
  deriving DecidableEq, Repr

/-- Wurden mehr sonstige Bezüge als das Kontrollsechstel mit den festen Sätzen versteuert, sind die
    übersteigenden Beträge nach Abs 10 aufzurollen, außer bei einer Ausnahme (Z 1). Wurden weniger versteuert,
    ist der Differenzbetrag nach Abs 1 aufzurollen, wenn entsprechende sonstige Bezüge nach Abs 10 besteuert
    worden sind (`nachAbs10VersteuertCent` ist ihre Summe; Z 2 kennt die Ausnahmen der Z 1 nicht).
    @key p77/abs4a/z1/satz1, p77/abs4a/z2 -/
def aufrollung (kontrollsechstel festVersteuertCent nachAbs10VersteuertCent : Nat) (a : Ausnahmen) : Aufrollung :=
  if kontrollsechstel < festVersteuertCent then
    (if ausnahmeVorliegt a then .keinePflichtNachAbs4a else .nachAbs10 (festVersteuertCent - kontrollsechstel))
  else if festVersteuertCent < kontrollsechstel && 0 < nachAbs10VersteuertCent then
    .nachAbs1 (min (kontrollsechstel - festVersteuertCent) nachAbs10VersteuertCent)
  else .keinePflichtNachAbs4a

/-- Wohin ein Bezug für das Vorjahr fällt. -/
inductive Zuordnung where
  /-- Der Arbeitgeber kann die Lohnzahlungszeiträume des Vorjahres aufrollen. -/
  | aufrollenDesVorjahres
  /-- Ohne Aufrollung: dem Lohnzahlungszeitraum Dezember des Vorjahres zuzuordnen. -/
  | dezemberVorjahr
  /-- Der Text regelt die Auszahlung nach dem 15. Februar nicht. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- @key p77/abs5/satz1, p77/abs5/satz2
    Werden Bezüge für das Vorjahr bis zum 15. Februar ausgezahlt, kann der Arbeitgeber aufrollen; erfolgt keine
    Aufrollung, sind sie dem Lohnzahlungszeitraum Dezember des Vorjahres zuzuordnen. Danach sagt der Text nichts. -/
def vorjahresbezug (fuerJahr : Nat) (ausgezahlt : Datum) (aufgerollt : Bool) : Zuordnung :=
  if ausgezahlt.jahr = fuerJahr + 1 && Datum.le ausgezahlt ⟨fuerJahr + 1, 2, 15⟩ then
    (if aufgerollt then .aufrollenDesVorjahres else .dezemberVorjahr)
  else .nichtGeregelt

/-! ## Einbehaltung (§ 78) -/

/-- Die Art einer Zahlung. -/
inductive Zahlungsart where
  /-- Lohnzahlung. -/
  | lohn
  /-- Vorschuss- oder Abschlagszahlung. -/
  | vorschussOderAbschlag
  /-- Sonstige vorläufige Zahlung auf erst später fällig werdenden Arbeitslohn. -/
  | vorlaeufigeZahlung
  /-- Bezug aus einer gesetzlichen Krankenversorgung. -/
  | krankenversorgung
  /-- Im Rahmen des Dienstverhältnisses von einem Dritten geleistete Vergütung. -/
  | drittvergtuetung
  /-- Eine andere Zahlung. -/
  | andere
  deriving DecidableEq, Repr

/-- @key p78/abs1/satz1, p78/abs1/satz2
    Der Arbeitgeber behält die Lohnsteuer bei jeder Lohnzahlung ein; als Lohnzahlung gelten auch Vorschüsse,
    vorläufige Zahlungen, Bezüge aus gesetzlicher Krankenversorgung und Vergütungen Dritter, wenn der
    Arbeitgeber weiß oder wissen muss, dass sie geleistet werden (Wertung `weissOderMussWissen`; im Text hängt
    die Bedingung am Satzende und gilt nach dem Satzbau für Dritte, das Modell wendet sie nur dort an). Weiß
    der Arbeitgeber es nicht und muss er es nicht wissen, gilt die Vergütung des Dritten nach dem Text nicht als
    Lohnzahlung; ob dann keine Pflicht besteht, sagt der Text nicht (`offen`, nicht `nein`). Eine andere Zahlung
    regelt der Text nicht (`offen`). -/
def einbehaltungErforderlich (z : Zahlungsart) (weissOderMussWissen : Wertung) : Wertung :=
  match z with
  | .drittvergtuetung => if weissOderMussWissen = .ja then .ja else .offen
  | .andere => .offen
  | _ => .ja

/-- Wann einbehalten wird. -/
inductive Einbehaltung where
  /-- Bei jeder Lohnzahlung (Abs 1). -/
  | beiJederZahlung
  /-- Der Arbeitgeber darf erst bei der Lohnabrechnung einbehalten (Abs 2). -/
  | beiLohnabrechnungErlaubt
  deriving DecidableEq, Repr

/-- @key p78/abs2/satz1, p78/abs2/satz2, p78/abs2/satz3
    Zahlt der Arbeitgeber den Lohn regelmäßig nur in ungefährer Höhe in Teilbeträgen (Abschlagszahlung) und
    rechnet er erst für den Kalendermonat genau ab, darf er erst bei der Lohnabrechnung einbehalten, wenn
    die Abrechnung bis zum 15. Tag des folgenden Kalendermonats erfolgt und das Finanzamt nichts anderes
    anordnet. -/
def einbehaltungszeitpunkt (jahr monat : Nat) (regelmaessigAbschlag : Bool) (abrechnung : Datum) (finanzamtOrdnetAn : Bool) :
    Einbehaltung :=
  if regelmaessigAbschlag && !finanzamtOrdnetAn &&
     Datum.le abrechnung ⟨jahr + monat / 12, monat % 12 + 1, 15⟩ then .beiLohnabrechnungErlaubt else .beiJederZahlung

/-- @key p78/abs3
    Reichen die Mittel für den vollen vereinbarten Arbeitslohn nicht aus, wird die Lohnsteuer von dem tatsächlich
    zur Auszahlung gelangenden niedrigeren Betrag berechnet. -/
def bemessungsbetragCent (vereinbartCent verfuegbarCent : Nat) : Nat := min vereinbartCent verfuegbarCent

/-- @key p78/abs4/satz1
    Besteht der Arbeitslohn ganz oder teilweise aus geldwerten Vorteilen und reicht der Barlohn für die
    einzubehaltende Lohnsteuer nicht aus, zahlt der Arbeitnehmer den Fehlbetrag. -/
def fehlbetragCent (lohnsteuerCent barlohnCent : Nat) : Nat := lohnsteuerCent - barlohnCent

/-- @key p78/abs4/satz2
    Zahlt der Arbeitnehmer nicht, behält der Arbeitgeber einen entsprechenden Teil des Arbeitslohns
    (geldwerten Vorteils) zurück: den Teil des Fehlbetrags, den der Arbeitnehmer nicht gezahlt hat. -/
def zurueckzubehaltenCent (fehlbetrag gezahltCent : Nat) : Nat := fehlbetrag - gezahltCent

/-- Die Angaben der Abrechnung. -/
inductive Abrechnungsangabe where
  | bruttobezuege
  | beitragsgrundlagePflichtbeitraege
  | pflichtbeitraege
  | bemessungsgrundlageLohnsteuer
  | mitarbeitervorsorgekasse
  | familienbonusPlus
  | lohnsteuer
  deriving DecidableEq, Repr

/-- Die Abrechnung enthält zumindest diese sieben Angaben.
    @key p78/abs5/satz2, p78/abs5/strich1, p78/abs5/strich2, p78/abs5/strich3, p78/abs5/strich4, p78/abs5/strich5, p78/abs5/strich6, p78/abs5/strich7 -/
def abrechnungPflicht : List Abrechnungsangabe :=
  [.bruttobezuege, .beitragsgrundlagePflichtbeitraege, .pflichtbeitraege, .bemessungsgrundlageLohnsteuer,
   .mitarbeitervorsorgekasse, .familienbonusPlus, .lohnsteuer]

/-- Die Abrechnung ist vollständig, wenn jede Pflichtangabe enthalten ist. -/
def abrechnungVollstaendig (angegeben : List Abrechnungsangabe) : Bool := abrechnungPflicht.all (fun a => angegeben.contains a)

/-- @key p78/abs5/satz1
    Die Abrechnung ist dem Arbeitnehmer spätestens mit der Lohnzahlung auszuhändigen oder elektronisch zur
    Verfügung zu stellen. -/
def abrechnungRechtzeitig (lohnzahlung abrechnung : Datum) : Bool := Datum.le abrechnung lohnzahlung

/-! ## Sätze -/

/-- Lohnkonto: beginnt das Dienstverhältnis im März, ist das Lohnkonto spätestens ab 15. April zu führen;
    im Dezember ab 15. Jänner. -/
theorem lohnkonto_beispiele :
    lohnkontoSpaetestensAb ⟨2026, 3, 10⟩ = ⟨2026, 4, 15⟩ ∧ lohnkontoSpaetestensAb ⟨2026, 12, 1⟩ = ⟨2027, 1, 15⟩ ∧
    lohnkontoSpaetestensAb ⟨2026, 11, 30⟩ = ⟨2026, 12, 15⟩ ∧ lohnkontoSpaetestensAb ⟨2026, 1, 31⟩ = ⟨2026, 2, 15⟩ := by decide

/-- Rechtzeitigkeit beidseitig: am 15. des Folgemonats noch, am 16. nicht. -/
theorem lohnkonto_rechtzeitig_grenze :
    lohnkontoRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 15⟩ = true ∧ lohnkontoRechtzeitig ⟨2026, 3, 10⟩ ⟨2026, 4, 16⟩ = false ∧
    lohnkontoRechtzeitig ⟨2026, 12, 10⟩ ⟨2027, 1, 15⟩ = true ∧ lohnkontoRechtzeitig ⟨2026, 12, 10⟩ ⟨2027, 1, 16⟩ = false := by
  decide

/-- Ohne besondere Umstände genügen drei Angaben; mit allen Umständen zehn. -/
theorem pflichtangaben_beispiele :
    pflichtangaben ⟨false, false, false, false, false, false, false⟩ = [.name, .sozialversicherungsnummer, .wohnsitz] ∧
    (pflichtangaben ⟨true, true, true, true, true, true, true⟩).length = 10 ∧
    pflichtangaben ⟨false, true, false, false, false, false, false⟩ = [.name, .sozialversicherungsnummer, .wohnsitz, .partnerBeiAlleinverdiener] ∧
    pflichtangaben ⟨false, false, true, false, false, false, false⟩ = [.name, .sozialversicherungsnummer, .wohnsitz, .kindBeiAlleinerzieher] ∧
    pflichtangaben ⟨false, false, false, true, false, false, false⟩ = [.name, .sozialversicherungsnummer, .wohnsitz, .kinderBeiKinderzuschlag] ∧
    pflichtangaben ⟨false, false, false, false, true, false, false⟩ = [.name, .sozialversicherungsnummer, .wohnsitz, .kinderBeiFamilienbonus] ∧
    pflichtangaben ⟨false, false, false, false, false, true, false⟩ = [.name, .sozialversicherungsnummer, .wohnsitz, .pauschbetragUndKostenbeitraege] ∧
    pflichtangaben ⟨false, false, false, false, false, false, true⟩ = [.name, .sozialversicherungsnummer, .wohnsitz, .freibetragLautMitteilung] ∧
    pflichtangaben ⟨true, false, false, false, false, false, false⟩ = [.name, .sozialversicherungsnummer, .wohnsitz, .absetzbetragUndKinderzuschlaegeLautAntrag] := by
  decide

/-- Ohne Sozialversicherungsnummer das Geburtsdatum. -/
theorem kennung_beispiele :
    kennung true = .sozialversicherungsnummer ∧ kennung false = .geburtsdatum := by decide

/-- Lohnzahlungszeitraum: Monat bei durchgehender Beschäftigung, Tag bei Beginn oder Ende oder bei Ausscheidung
    (auch bei durchgehender Beschäftigung); ohne eines dieser Merkmale `none`. -/
theorem zeitraum_beispiele :
    lohnzahlungszeitraum true false false = some .kalendermonat ∧ lohnzahlungszeitraum true true false = some .kalendertag ∧
    lohnzahlungszeitraum true false true = some .kalendertag ∧ lohnzahlungszeitraum false true false = some .kalendertag ∧
    lohnzahlungszeitraum false false false = none ∧
    durchgehendBeschaeftigt false true = true ∧ durchgehendBeschaeftigt true false = true ∧
    durchgehendBeschaeftigt false false = false := by decide

/-- Berufsverbandsbeiträge: alle vier Voraussetzungen nötig. -/
theorem berufsverband_beispiele :
    berufsverbandBeruecksichtigbar true true true true = true ∧ berufsverbandBeruecksichtigbar false true true true = false ∧
    berufsverbandBeruecksichtigbar true false true true = false ∧ berufsverbandBeruecksichtigbar true true false true = false ∧
    berufsverbandBeruecksichtigbar true true true false = false := by decide

/-- Krankengeld sperrt das Aufrollen, außer bei den Fällen des Abs 4a. -/
theorem aufrollen_krankengeld :
    aufrollenZulaessig false false = true ∧ aufrollenZulaessig true false = false ∧ aufrollenZulaessig true true = true ∧
    aufrollenZulaessig false true = true := by decide

/-- Abs 4: Jahressechstel 2 615 Euro sind noch nicht genug, 2 616 Euro schon; bis 25 000 Euro; darüber nichts.
    Bemessungsgrundlage 2 600 Euro bei Jahressechstel 3 000 Euro: 30 % der 110 Euro Überschuss sind 33 Euro (die
    6 %-Grenze wäre 118,80 Euro). -/
theorem abs4_grenzen :
    neuberechnungAbs4Cent Sonderzahlungen.werte2026 true 261500 260000 = none ∧
    neuberechnungAbs4Cent Sonderzahlungen.werte2026 true 261600 260000 = some 3300 ∧
    neuberechnungAbs4Cent Sonderzahlungen.werte2026 true 2500000 260000 = some 3300 ∧
    neuberechnungAbs4Cent Sonderzahlungen.werte2026 true 2500001 260000 = none ∧
    neuberechnungAbs4Cent Sonderzahlungen.werte2026 false 300000 260000 = none ∧
    neuberechnungAbs4Cent Sonderzahlungen.werte2027 true 267500 260000 = none ∧
    neuberechnungAbs4Cent Sonderzahlungen.werte2027 true 267600 260000 = some 1590 := by decide

/-- Die Werte für 2027 laut Anmerkung zu § 77: 2 675 Euro und 2 547 Euro.
    @key p77/abs5/satz3 -/
theorem anmerkung_2027 :
    Sonderzahlungen.werte2027.freigrenzeEuro = 2675 ∧ Sonderzahlungen.werte2027.grenze30Euro = 2547 := by decide

/-- Bemessungsgrundlage nach Abzug der Beiträge, nicht unter null. -/
theorem bemessung_abs4 : bemessungAbs4Cent 300000 20000 = 280000 ∧ bemessungAbs4Cent 1000 2000 = 0 := by decide

/-- Kontrollsechstel: ein Sechstel, abgerundet. -/
theorem kontrollsechstel_beispiel : kontrollsechstelCent 600000 = 100000 ∧ kontrollsechstelCent 5 = 0 := by decide

/-- Keine Ausnahme. -/
def keineAusnahme : Ausnahmen :=
  { elternkarenz := false, krankengeld := false, rehabilitationsgeld := false, pflegekarenzOderTeilzeit := false,
    familienhospizkarenzOderTeilzeit := false, wiedereingliederungsteilzeit := false,
    grundwehrdienstOderZivildienst := false, altersteilzeitgeld := false, teilpension := false,
    beendigungOhneNeuesDienstverhaeltnis := false }

/-- Jede der zehn Ausnahmen genügt. -/
theorem jede_ausnahme_genuegt :
    ausnahmeVorliegt keineAusnahme = false ∧ ausnahmeVorliegt { keineAusnahme with elternkarenz := true } = true ∧
    ausnahmeVorliegt { keineAusnahme with krankengeld := true } = true ∧
    ausnahmeVorliegt { keineAusnahme with rehabilitationsgeld := true } = true ∧
    ausnahmeVorliegt { keineAusnahme with pflegekarenzOderTeilzeit := true } = true ∧
    ausnahmeVorliegt { keineAusnahme with familienhospizkarenzOderTeilzeit := true } = true ∧
    ausnahmeVorliegt { keineAusnahme with wiedereingliederungsteilzeit := true } = true ∧
    ausnahmeVorliegt { keineAusnahme with grundwehrdienstOderZivildienst := true } = true ∧
    ausnahmeVorliegt { keineAusnahme with altersteilzeitgeld := true } = true ∧
    ausnahmeVorliegt { keineAusnahme with teilpension := true } = true ∧
    ausnahmeVorliegt { keineAusnahme with beendigungOhneNeuesDienstverhaeltnis := true } = true := by decide

/-- Kontrollsechstel: mehr fest versteuert: Aufrollen nach Abs 10 (außer bei Ausnahme), genau gleich: nichts,
    weniger: Differenz nach Abs 1, wenn Bezüge nach Abs 10 besteuert wurden. -/
theorem aufrollung_beispiele :
    aufrollung 100000 100001 0 keineAusnahme = .nachAbs10 1 ∧
    aufrollung 100000 100001 0 { keineAusnahme with elternkarenz := true } = .keinePflichtNachAbs4a ∧
    aufrollung 100000 100000 0 keineAusnahme = .keinePflichtNachAbs4a ∧
    aufrollung 100000 99999 5000 keineAusnahme = .nachAbs1 1 ∧
    aufrollung 100000 99999 0 keineAusnahme = .keinePflichtNachAbs4a ∧
    aufrollung 100000 80000 5000 { keineAusnahme with elternkarenz := true } = .nachAbs1 5000 := by decide

/-- Vorjahresbezüge: bis 15. Februar beidseitig; mit und ohne Aufrollung; danach nicht geregelt. -/
theorem vorjahresbezug_beispiele :
    vorjahresbezug 2026 ⟨2027, 2, 15⟩ true = .aufrollenDesVorjahres ∧ vorjahresbezug 2026 ⟨2027, 2, 15⟩ false = .dezemberVorjahr ∧
    vorjahresbezug 2026 ⟨2027, 2, 16⟩ false = .nichtGeregelt ∧ vorjahresbezug 2026 ⟨2027, 1, 1⟩ false = .dezemberVorjahr ∧
    vorjahresbezug 2026 ⟨2026, 12, 31⟩ false = .nichtGeregelt ∧ vorjahresbezug 2026 ⟨2028, 1, 1⟩ false = .nichtGeregelt := by decide

/-- Einbehaltung: Lohn, Vorschüsse, Krankenversorgung: ja; Vergütung Dritter nur bei Wissen sicher, sonst offen; andere offen. -/
theorem einbehaltung_beispiele :
    einbehaltungErforderlich .lohn .nein = .ja ∧ einbehaltungErforderlich .vorschussOderAbschlag .nein = .ja ∧
    einbehaltungErforderlich .vorlaeufigeZahlung .offen = .ja ∧ einbehaltungErforderlich .krankenversorgung .nein = .ja ∧
    einbehaltungErforderlich .drittvergtuetung .ja = .ja ∧ einbehaltungErforderlich .drittvergtuetung .nein = .offen ∧
    einbehaltungErforderlich .drittvergtuetung .offen = .offen ∧ einbehaltungErforderlich .andere .ja = .offen := by decide

/-- Abschlagszahlung: Abrechnung bis 15. des Folgemonats beidseitig; Anordnung des Finanzamts; Dezember. -/
theorem zeitpunkt_beispiele :
    einbehaltungszeitpunkt 2026 3 true ⟨2026, 4, 15⟩ false = .beiLohnabrechnungErlaubt ∧
    einbehaltungszeitpunkt 2026 3 true ⟨2026, 4, 16⟩ false = .beiJederZahlung ∧
    einbehaltungszeitpunkt 2026 3 true ⟨2026, 4, 15⟩ true = .beiJederZahlung ∧
    einbehaltungszeitpunkt 2026 3 false ⟨2026, 4, 15⟩ false = .beiJederZahlung ∧
    einbehaltungszeitpunkt 2026 12 true ⟨2027, 1, 15⟩ false = .beiLohnabrechnungErlaubt ∧
    einbehaltungszeitpunkt 2026 12 true ⟨2027, 1, 16⟩ false = .beiJederZahlung := by decide

/-- Mittelmangel und Fehlbetrag. -/
theorem mittelmangel_und_fehlbetrag :
    bemessungsbetragCent 300000 250000 = 250000 ∧ bemessungsbetragCent 300000 350000 = 300000 ∧
    fehlbetragCent 50000 30000 = 20000 ∧ fehlbetragCent 30000 50000 = 0 ∧
    zurueckzubehaltenCent 20000 5000 = 15000 ∧ zurueckzubehaltenCent 20000 25000 = 0 := by decide

/-- Abrechnung: sieben Pflichtangaben; fehlt eine, ist sie unvollständig; Frist mit der Lohnzahlung. -/
theorem abrechnung_beispiele :
    abrechnungPflicht.length = 7 ∧ abrechnungVollstaendig abrechnungPflicht = true ∧
    abrechnungVollstaendig (abrechnungPflicht.drop 1) = false ∧ abrechnungVollstaendig (abrechnungPflicht.take 6) = false ∧
    abrechnungVollstaendig [] = false ∧
    abrechnungRechtzeitig ⟨2026, 5, 31⟩ ⟨2026, 5, 31⟩ = true ∧ abrechnungRechtzeitig ⟨2026, 5, 31⟩ ⟨2026, 6, 1⟩ = false := by decide

/-- Beidseitige Ränder der Aufrollung: bei Gleichheit nichts; Z 2 verlangt echt weniger und mindestens einen
    Cent nach Abs 10 Versteuertes. -/
theorem aufrollung_raender :
    aufrollung 100 100 5 keineAusnahme = .keinePflichtNachAbs4a ∧ aufrollung 100 99 1 keineAusnahme = .nachAbs1 1 ∧
    aufrollung 100 99 0 keineAusnahme = .keinePflichtNachAbs4a := by decide

/-- Die sieben Pflichtangaben der Abrechnung stehen alle in der Liste. -/
theorem abrechnung_pflicht_vollstaendig :
    abrechnungPflicht.length = 7 ∧ Abrechnungsangabe.bruttobezuege ∈ abrechnungPflicht ∧
    Abrechnungsangabe.beitragsgrundlagePflichtbeitraege ∈ abrechnungPflicht ∧
    Abrechnungsangabe.pflichtbeitraege ∈ abrechnungPflicht ∧
    Abrechnungsangabe.bemessungsgrundlageLohnsteuer ∈ abrechnungPflicht ∧
    Abrechnungsangabe.mitarbeitervorsorgekasse ∈ abrechnungPflicht ∧
    Abrechnungsangabe.familienbonusPlus ∈ abrechnungPflicht ∧ Abrechnungsangabe.lohnsteuer ∈ abrechnungPflicht := by decide

/-- Der Zeitpunkt der Neuberechnung nach Abs 4: nur im Monat des letzten sonstigen Bezuges; sonst und über der
    Grenze sagt der Text nichts. -/
theorem neuberechnung_zeitpunkt :
    neuberechnungMitZeitpunktCent Sonderzahlungen.werte2026 true 261600 260000 ⟨2026, 11, 20⟩ ⟨2026, 11, 5⟩ = some 3300 ∧
    neuberechnungMitZeitpunktCent Sonderzahlungen.werte2026 true 261600 260000 ⟨2026, 12, 1⟩ ⟨2026, 11, 5⟩ = none ∧
    neuberechnungMitZeitpunktCent Sonderzahlungen.werte2026 true 261600 260000 ⟨2027, 11, 20⟩ ⟨2026, 11, 5⟩ = none ∧
    neuberechnungMitZeitpunktCent Sonderzahlungen.werte2026 true 261500 260000 ⟨2026, 11, 20⟩ ⟨2026, 11, 5⟩ = none := by decide

/-- Im November rechnet die Abschlagsfrist bis zum 15. Dezember desselben Jahres. -/
theorem zeitpunkt_november :
    einbehaltungszeitpunkt 2026 11 true ⟨2026, 12, 15⟩ false = .beiLohnabrechnungErlaubt ∧
    einbehaltungszeitpunkt 2026 11 true ⟨2026, 12, 16⟩ false = .beiJederZahlung ∧
    einbehaltungszeitpunkt 2026 11 true ⟨2027, 1, 15⟩ false = .beiJederZahlung := by decide

/-- § 77 Abs 5 Satz 3 (BGBl. I Nr. 129/2026, in Kraft ab 1. Jänner 2027, erstmalig für das Veranlagungsjahr 2026
    bzw. Lohnzahlungszeiträume nach dem 31. Dezember 2025, § 124b Z 513): Der Arbeitgeber kann Änderungen der
    Lohnsteuerberechnung für das Vorjahr (auch Berichtigungen nach § 240 Abs 1 BAO) durch Aufrollen bis zum
    15. Februar vornehmen. Fällt der 15. Februar auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember,
    zählt der nächste andere Tag (§ 108 Abs 3 BAO). `none` für Vorjahre vor 2026 (der Satz gilt dort nicht), sonst ob bis zum 15. Februar
    des Folgejahres aufgerollt wird.
    @key p77/abs5/satz3 -/
def aenderungDurchAufrollenZulaessig (fuerJahr : Nat) (vorgenommen : Datum) : Option Bool :=
  if fuerJahr < 2026 then none
  else some (vorgenommen.jahr = fuerJahr + 1 && Datum.le vorgenommen (AustrianLawLean.Grundlagen.Fristende.fristendeBao108 ⟨fuerJahr + 1, 2, 15⟩))

theorem aufrollen_aenderung_grenzen :
    aenderungDurchAufrollenZulaessig 2026 ⟨2027, 2, 15⟩ = some true ∧
    aenderungDurchAufrollenZulaessig 2026 ⟨2027, 2, 16⟩ = some false ∧
    aenderungDurchAufrollenZulaessig 2026 ⟨2028, 1, 1⟩ = some false ∧
    aenderungDurchAufrollenZulaessig 2025 ⟨2026, 1, 1⟩ = none ∧
    aenderungDurchAufrollenZulaessig 2030 ⟨2031, 2, 17⟩ = some true ∧
    aenderungDurchAufrollenZulaessig 2030 ⟨2031, 2, 18⟩ = some false := by decide +kernel

end AustrianLawLean.EStG.LohnkontoEinbehaltung
