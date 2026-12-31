import AustrianLawLean.ASchG.MehrereArbeitgeber
import AustrianLawLean.UG.Kollegialorgane

/-!
# Medizinische Universitäten: Klinischer Bereich, Ethikkommission, Lehrkrankenhäuser, Klinisch-Praktisches Jahr (§§ 29 bis 35b UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 29 (`NOR40237372`), § 30 (`NOR40168177`), § 31 (`NOR40154631`), § 32 (`NOR40232324`), § 33 (`NOR40154633`), § 34 (`NOR40154634`), § 35 (`NOR40204837`), § 35a (`NOR40204838`), § 35b (`NOR40204842`).

Zitate:
* **§ 29 UG:**
  * § 29 Abs 2 Satz 3: „Vor der Erstellung des Organisationsplans für den Klinischen Bereich hat das Rektorat daher das Einvernehmen mit dem Träger der Krankenanstalt herzustellen.“
  * § 29 Abs 2 Satz 4: „Der Organisationsplan für den Klinischen Bereich bedarf der Zustimmung der Bundesministerin oder des Bundesministers.“
  * § 29 Abs 4 Z 1 Satz 2: „Diese Mitwirkung ist dem Rechtsträger dieser Krankenanstalt und nicht der Medizinischen Universität bzw. der Universität, an der eine Medizinische Fakultät eingerichtet ist, zuzurechnen und gilt als Überlassung im Sinne des § 9 ArbeitnehmerInnenschutzgesetz – ASchG, BGBl. Nr. 450/1994.“
  * § 29 Abs 4 Z 1 Satz 3: „Ein Arbeitsverhältnis zum Rechtsträger der Krankenanstalt, eine Arbeitskräfteüberlassung gemäß Arbeitskräfteüberlassungsgesetz – AÜG, BGBl. Nr. 196/1988 oder eine Überlassung nach anderen gesetzlichen Regelungen wird dadurch nicht begründet.“
  * § 29 Abs 5 Satz 2: „In dieser Vereinbarung über die Zusammenarbeit ist auch festzulegen, dass Universitätsangehörige gemäß § 94 Abs. 1 Z 4 in ärztlicher oder zahnärztlicher Verwendung, mit Ausnahme der Ärztinnen und Ärzte in Facharztausbildung gemäß § 94 Abs. 2 Z 3, die mit der Mitwirkung an der Erfüllung der Aufgaben der Organisationseinheiten des Klinischen Bereichs als Einrichtungen der Krankenanstalt beauftragt sind, in einem Durchrechnungszeitraum von 26 Wochen mindestens 30vH der Normalarbeitszeit dieser Universitätsangehörigen, bezogen auf die Gesamtheit der Organisationseinheiten im Klinischen Bereich, für universitäre Lehre und Forschung verwenden.“
  * § 29 Abs 9 Satz 6: „Ein Arbeitsverhältnis zur Medizinischen Universität bzw. der Universität, an der eine Medizinische Fakultät eingerichtet ist, wird dadurch nichtbegründet.“
* **§ 30 UG:**
  * § 30 Abs 1: „An jeder Medizinischen Universität bzw. an jeder Universität, an der eine Medizinische Fakultät eingerichtet ist, ist vom Senat zur Beurteilung klinischer Prüfungen von Arzneimitteln und Medizinprodukten, der Anwendung neuer medizinischer Methoden und angewandter medizinischer Forschung an Menschen eine Ethikkommission einzurichten.“
  * § 30 Abs 2 Satz 2: „In Abweichung von § 8c Abs. 4 KAKuG haben den Ethikkommissionen mindestens 50 vH Frauen anzugehören (§ 20a).“
  * § 30 Abs 4: „Die Mitglieder der Ethikkommission unterliegen in dieser Funktion weder Weisungen der Organe der Krankenanstalt noch Weisungen der Organe der Universität.“
* **§ 31 UG:**
  * § 31 Abs 2: „Die Organisationseinheiten einer Medizinischen Universität bzw. einer Medizinischen Fakultät, in denen im Rahmen einer Krankenanstalt neben Forschungs- und Lehraufgaben auch ärztliche oder zahnärztliche Leistungen unmittelbar am Menschen erbracht werden, führen die Bezeichnung ‚Universitätsklinik‘.“
  * § 31 Abs 3: „Die Organisationseinheiten einer Medizinischen Universität bzw. einer Medizinischen Fakultät, in denen im Rahmen einer Krankenanstalt neben Forschungs- und Lehraufgaben auch ärztliche Leistungen mittelbar für den Menschen erbracht werden, führen die Bezeichnung ‚Klinisches Institut‘.“
* **§ 32 UG:**
  * § 32 Abs 1 Satz 1: „Die Leiterin oder der Leiter einer Organisationseinheit oder einer Klinischen Abteilung einer Medizinischen Universität bzw. einer Medizinischen Fakultät, die gleichzeitig die Funktion einer Krankenabteilung oder einer gleichzuwertenden Einrichtung einer öffentlichen Krankenanstalt (§ 7 Abs. 4, § 7a Abs. 1 sowie § 7b Abs. 1 und 2 KAKuG) hat, ist vom Rektorat zu bestellen.“
  * § 32 Abs 1 Satz 2: „Zur Leiterin oder zum Leiter ist eine entsprechend qualifizierte Person mit einem aufrechten Dienstverhältnis zum Bund, die der Universität zur Dienstleistung zugewiesen ist, oder mit einem aufrechten Arbeitsverhältnis zur Universität oder eine entsprechend qualifizierte Person mit einschlägiger Facharzt- oder Zahnarztbefugnis, die in ein Arbeitsverhältnis zur Universität aufgenommen werden soll, zu bestellen.“
  * § 32 Abs 1 Satz 3: „Die Bestellung hat nach Anhörung der Universitätsprofessorinnen und Universitätsprofessoren der betreffenden Organisationseinheit zu erfolgen.“
  * § 32 Abs 1 Satz 4: „Zur Stellvertreterin oder zum Stellvertreter der Leiterin oder des Leiters darf nur eine Universitätsangehörige oder ein Universitätsangehöriger mit entsprechender Qualifikation als Fachärztin oder Facharzt oder als Zahnärztin oder Zahnarzt bestellt werden.“
  * § 32 Abs 1 Satz 5: „Vor der Bestellung ist dem Rechtsträger der Krankenanstalt Gelegenheit zur Stellungnahme zu geben.“
  * § 32 Abs 1a Satz 1: „Die Leiterin oder der Leiter einer Organisationseinheit oder einer Klinischen Abteilung einer Medizinischen Universität bzw. einer Medizinischen Fakultät, die gleichzeitig die Funktion einer Krankenabteilung oder einer gleichzuwertenden Einrichtung einer öffentlichen Krankenanstalt (§ 7 Abs. 4, § 7a Abs. 1 sowie § 7b Abs. 1 und 2 KAKuG) hat, kann vom Rektorat wegen einer schweren Pflichtverletzung, einer strafgerichtlichen Verurteilung, wegen mangelnder gesundheitlicher Eignung oder wegen eines begründeten Vertrauensverlustes von ihrer oder seiner Funktion abberufen werden.“
  * § 32 Abs 1a Satz 2: „Vor der Abberufung ist dem Rechtsträger der Krankenanstalt Gelegenheit zur Stellungnahme zu geben.“
  * § 32 Abs 2: „Die Bestellung zur Leiterin oder zum Leiter sowie zur Stellvertreterin oder zum Stellvertreter der Leiterin oder des Leiters einer im Abs. 1 genannten Organisationseinheit oder einer Klinischen Abteilung hat zunächst zeitlich befristet zu erfolgen.“
* **§ 33 UG:**
  * § 33 Satz 1: „Die Medizinischen Universitäten bzw. die Universitäten, an denen eine Medizinische Fakultät eingerichtet ist, sind verpflichtet, die Kostenersätze gemäß § 55 KAKuG namens des Bundes an den jeweiligen Rechtsträger der Krankenanstalt zu leisten.“
  * § 33 Satz 2: „Ausgenommen davon sind die Kostenersätze des Bundes für Klinikneubauten und Klinikumbauten sowie für die Ersteinrichtung dieser Gebäude.“
* **§ 34 UG:**
  * § 34: „Die im Klinischen Bereich einer Medizinischen Universität bzw. einer Medizinischen Fakultät tätigen Ärztinnen und Ärzte sowie Zahnärztinnen und Zahnärzte mit Ausnahme der Leiterinnen und Leiter von Organisationseinheiten (§ 32) haben zur Wahrnehmung der Aufgaben gemäß § 3 Abs. 3 des Krankenanstalten-Arbeitszeitgesetzes, BGBl. I Nr. 8/1997, aus ihrer Mitte fünf Vertreterinnen oder Vertreter zu wählen.“
* **§ 35 UG:**
  * § 35 Abs 1 Satz 1: „Krankenanstalten oder Einrichtungen von Krankenanstalten, die nicht zum Klinischen Bereich einer Medizinischen Universität bzw. einer Medizinischen Fakultät gehören, können von den Medizinischen Universitäten bzw. den Universitäten, an denen eine Medizinische Fakultät eingerichtet ist, mit Zustimmung des Rechtsträgers der Krankenanstalt zur Verbesserung und Intensivierung des praktisch-medizinischen Unterrichts herangezogen werden.“
  * § 35 Abs 1 Satz 2: „Diesen Krankenanstalten kann von der betreffenden Medizinischen Universität bzw. von der betreffenden Universität, an der eine Medizinische Fakultät eingerichtet ist, die Bezeichnung ‚Lehrkrankenhaus‘ verliehen werden.“
  * § 35 Abs 2 Satz 1: „Ärztliche Einrichtungen im niedergelassenen Bereich können von den Medizinischen Universitäten bzw. den Universitäten, an denen eine Medizinische Fakultät eingerichtet ist, mit deren Zustimmung zur Verbesserung und Intensivierung des praktisch-medizinischen Unterrichts herangezogen werden.“
  * § 35 Abs 2 Satz 2: „Diesen Einrichtungen kann von der betreffenden Medizinischen Universität bzw. von der betreffenden Universität, an der eine Medizinische Fakultät eingerichtet ist, die Bezeichnung ‚Lehrordination‘ verliehen werden.“
* **§ 35a UG:**
  * § 35a Abs 2 Satz 2: „Diese Teilnahme an der Betreuung von Patientinnen und Patienten ist dem Rechtsträger der Lehreinrichtung und nicht der Medizinischen Universität bzw. der Universität, an der eine Medizinische Fakultät eingerichtet ist, oder den in Ausbildung stehenden Studierenden zuzurechnen.“
  * § 35a Abs 2 Satz 3: „Ein Dienst- oder Arbeitsverhältnis zum Rechtsträger der Lehreinrichtung wird dadurch nicht begründet.“
  * § 35a Abs 3: „Bloße Unterstützungsleistungen zur Lebensführung der Studierenden durch den Rechtsträger der Lehreinrichtung begründen kein Dienst- oder Arbeitsverhältnis.“
* **§ 35b UG:**
  * § 35b Abs 2 Satz 2: „Diese Teilnahme an der Betreuung von Patientinnen und Patienten ist dem Rechtsträger der Lehreinrichtung und nicht der Medizinischen Universität oder den in Ausbildung stehenden Studierenden zuzurechnen.“
  * § 35b Abs 2 Satz 3: „Ein Dienst- oder Arbeitsverhältnis zum Rechtsträger der Lehreinrichtung wird dadurch nicht begründet.“
  * § 35b Abs 3: „Bloße Unterstützungsleistungen zur Lebensführung der Studierenden durch den Rechtsträger der Lehreinrichtung begründen kein Dienst- oder Arbeitsverhältnis.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** §§ 35 bis 35b gelten in der heutigen Fassung seit 15. August 2018; § 29 Abs 4 Z 1 Satz 2 (zweiter Halbsatz) und die Aussage zum AÜG in Satz 3 rechnen seit 1. Oktober 2021 (§ 143 Abs 86); die übrigen Sätze sind ohne Tag gerechnet und geben die heutige Fassung wieder. § 29 Abs 5 Satz 2 gilt nach § 143 Abs 25 nur für Vereinbarungen, die nach der Novelle 2009 geschlossen wurden.

## Rechtsprechung

Gesucht im RIS am 31. Dezember 2026, Justiz (`UG 2002 §N`), Verwaltungsgerichtshof und Verfassungsgerichtshof (`UniversitätsG 2002 §N`). Die genannten VwGH- und VfGH-Entscheidungen sind an den zitierten Stellen im Volltext gelesen. 

* **VwGH 2010/11/0193** (2014, `ECLI:AT:VWGH:2014:2010110193.X01` und `.X03`, ebenso 2010/11/0079): Die Medizinische Universität bleibt auch im Klinischen Bereich Dienstgeber im Sinn des KA-AZG; die Zurechnung in § 29 Abs 4 Z 1 an den Träger der Krankenanstalt ist eine reine Haftungsregelung gegenüber den Patientinnen und Patienten und keine Überlassung nach § 11a KA-AZG. Beide Erkenntnisse sind zur Fassung BGBl I 134/2008; seit 1. Oktober 2021 gilt die Mitwirkung nach § 29 Abs 4 Z 1 Satz 2 ausdrücklich als Überlassung im Sinn des § 9 ASchG (`ueberlassungIsdP9ASchG`). `behandlungGegenueberPatientenUniZugerechnet` ist nur für die Haftungszurechnung zu lesen.
* **VfGH A13/09** (2011): Klage des Landes Tirol auf Ersatz des klinischen Mehraufwands; die Universität ist für die Kostenersätze bloß Zahlstelle und leistet namens des Bundes (`kostenersatzDurchUni`).
* **VwGH 2009/10/0254** (23. Oktober 2012): Die Ethikkommission nach § 30 ist ein Sachverständigenorgan; ihre Beurteilung ist kein verbindlicher Hoheitsakt, sondern ein Gutachten. Keine Funktion behauptet Bindung.
* VwGH § 29: vierzehn Treffer, §§ 32: zwei, VfGH § 29: ein Treffer; nicht gelesen. § 31: VwGH zwei Treffer (2009/12/0140, Gliederung des Klinischen Bereichs), nicht näher ausgewertet; § 33, 35a, 35b keine.

## Spannungen

Keine belegte Spannung.

## Befunde

* **Das Klinisch-Praktische Jahr allein begründet kein Arbeitsverhältnis zum Krankenhaus (`uni_klinik_praktikum`).**

## Annahmen

* Die Bediensteten-, Zuweisungs- und Qualifikationsfragen sind Eingaben.
* § 30 Abs 2: Die Rundung des § 20a Abs 2 (bei ungerader Zahl abrunden) ist nach dem Verweis übernommen; § 30 selbst sagt nur mindestens 50 vH.

## Nicht modelliert

* @nicht-modelliert 20002128/p29/abs1: Aufgabenerfüllung im Zusammenwirken mit Krankenanstalten.
* @nicht-modelliert 20002128/p29/abs2/satz1: Abstimmungsgebot ohne Maß.
* @nicht-modelliert 20002128/p29/abs2/satz2: Festlegung der unterstützenden Einrichtungen.
* @nicht-modelliert 20002128/p29/abs3: Beteiligung an einer Betriebsgesellschaft (Berechtigung ohne Voraussetzung).
* @nicht-modelliert 20002128/p29/abs4/satz1: Einleitung.
* @nicht-modelliert 20002128/p29/abs4/z1/satz1: Beauftragungspflicht der Universität; die Folgen der Mitwirkung rechnen die Sätze 2 und 3.
* @nicht-modelliert 20002128/p29/abs4/z2/satz1: Erhebung und Dokumentation von Daten (Verfahren).
* @nicht-modelliert 20002128/p29/abs4/z2/satz2: Zugrundelegung des Ergebnisses nach KAKuG (Verweis).
* @nicht-modelliert 20002128/p29/abs4/z3/satz1: Mittelfristige Anlagenplanung.
* @nicht-modelliert 20002128/p29/abs4/z3/satz2: Grundsätze der Sparsamkeit ohne Maß.
* @nicht-modelliert 20002128/p29/abs5/satz1: Pflicht zur Vereinbarung über die Zusammenarbeit (Verfahren).
* @nicht-modelliert 20002128/p29/abs6/satz1: Übertragung von Aufgaben des Gesundheitswesens.
* @nicht-modelliert 20002128/p29/abs6/satz2: Befugnis zu Untersuchungen, soweit sie der Forschung dienen (ohne Gegenstück hier).
* @nicht-modelliert 20002128/p29/abs6/satz3: Keine Anwendung des KAKuG (Verweis).
* @nicht-modelliert 20002128/p29/abs7: Vertretungsbefugnis der Leitung der Zahnklinik Wien.
* @nicht-modelliert 20002128/p29/abs9/satz1: Befugnis, Bedienstete des Trägers einzusetzen.
* @nicht-modelliert 20002128/p29/abs9/satz2: Pflicht zur Vereinbarung darüber (Inhalt ohne Maß).
* @nicht-modelliert 20002128/p29/abs9/satz3: Bedarf und Qualifikation berücksichtigen.
* @nicht-modelliert 20002128/p29/abs9/satz4: Verweis auf § 2.
* @nicht-modelliert 20002128/p29/abs9/satz5: Betrauung durch die Rektorin oder den Rektor.
* @nicht-modelliert 20002128/p29/abs9/satz7: Gleichstellung mit Angehörigen nach § 94.
* @nicht-modelliert 20002128/p29/abs9/satz8: Stellungnahme des Senats vor der Vorlage.
* @nicht-modelliert 20002128/p30/abs2/satz1: Verweis auf § 8c KAKuG (siehe KAKuG-Module).
* @nicht-modelliert 20002128/p30/abs3: Geschäftsordnung und Kenntnisnahme.
* @nicht-modelliert 20002128/p31/abs1: Begriff des Klinischen Bereichs.
* @nicht-modelliert 20002128/p31/abs4: Gliederung in Klinische Abteilungen; die Verantwortung richtet sich nach § 7b KAKuG.
* @nicht-modelliert 20002128/p32/abs3: Wirksamwerden der Einbeziehung mit der Bestellung.
* @nicht-modelliert 20002128/p35a/abs1: Zweck und Teil des Studiums.
* @nicht-modelliert 20002128/p35a/abs2/satz1: Verweis auf das Ärztegesetz.
* @nicht-modelliert 20002128/p35b/abs1: Zweck und Teil des Studiums.
* @nicht-modelliert 20002128/p35b/abs2/satz1: Verweis auf das Zahnärztegesetz.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 29–35b UG: Klinischer Bereich, Ethikkommission, Klinikleitung, KPJ | `uni_klinik_mitwirkung`, `uni_klinik_organe`, `uni_klinik_praktikum`

set_option autoImplicit false

namespace AustrianLawLean.UG.Klinik

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UG.Kollegialorgane

/-- § 29 Abs 4 Z 1 Satz 3: Ärztliche Mitwirkung im Klinischen Bereich begründet kein Arbeitsverhältnis zum Träger der
    Krankenanstalt.
    * @key 20002128/p29/abs4/z1/satz3 -/
def mitwirkungArbeitsverhaeltnisZumTraeger : Bool → Wertung
  | true => .nein
  | false => .offen

/-- § 29 Abs 4 Z 1 Satz 2 und 3 seit 1. Oktober 2021 (§ 143 Abs 86): Die Mitwirkung „gilt als Überlassung im Sinne des § 9
    ArbeitnehmerInnenschutzgesetz“; der Träger der Krankenanstalt ist damit Beschäftiger im Sinn des ASchG
    (`ASchG.MehrereArbeitgeber.giltAlsArbeitgeber`). Vor diesem Tag `offen` (frühere Fassung nicht gerechnet).
    * @key 20002128/p29/abs4/z1/satz2 -/
def ueberlassungIsdP9ASchG (mitwirkungImKlinischenBereich : Bool) (tag : Datum) : Wertung :=
  if mitwirkungImKlinischenBereich && Datum.le ⟨2021, 10, 1⟩ tag then .ja else .offen

/-- § 29 Abs 4 Z 1 Satz 3 seit 1. Oktober 2021: Eine Arbeitskräfteüberlassung nach dem AÜG wird nicht begründet. Vor diesem
    Tag `offen`.
    * @key 20002128/p29/abs4/z1/satz3 -/
def ueberlassungNachAueg (mitwirkungImKlinischenBereich : Bool) (tag : Datum) : Wertung :=
  if mitwirkungImKlinischenBereich && Datum.le ⟨2021, 10, 1⟩ tag then .nein else .offen

/-- § 29 Abs 4 Z 1 Satz 2: Die Mitwirkung ist dem Träger der Krankenanstalt zuzurechnen, nicht der Universität. Nach VwGH
    2010/11/0193 (zur Fassung BGBl I 134/2008) eine reine Haftungsregelung gegenüber den Patientinnen und Patienten; die
    Universität bleibt Dienstgeber im Sinn des KA-AZG. `nein`: insoweit wird die Behandlung nicht der Universität zugerechnet.
    * @key 20002128/p29/abs4/z1/satz2 -/
def behandlungGegenueberPatientenUniZugerechnet (mitwirkungImKlinischenBereich : Bool) : Wertung :=
  if mitwirkungImKlinischenBereich then .nein else .offen

/-- § 29 Abs 5 Satz 2: Die Vereinbarung muss festlegen, dass ärztlich oder zahnärztlich verwendete Universitätsangehörige
    (ohne Facharztausbildung) im Klinischen Bereich in 26 Wochen mindestens 30 vH der Normalarbeitszeit für Lehre und Forschung
    verwenden, bezogen auf alle Einheiten zusammen. Es ist kein Anspruch der einzelnen Person. Die Regel in der Fassung BGBl. I
    Nr. 81/2009 gilt nur für Vereinbarungen, die nach ihrem Inkrafttreten abgeschlossen wurden (§ 143 Abs 25).
    * @key 20002128/p29/abs5/satz2 -/
def forschungsanteilGewahrt (forschungLehreStunden normalStunden : Nat) : Wertung :=
  if normalStunden = 0 then .offen else ofBool (decide (30 * normalStunden ≤ 100 * forschungLehreStunden))

/-- § 29 Abs 5 Satz 2: Fällt eine Person unter den Forschungsanteil der Vereinbarung? Erfasst sind „Universitätsangehörige
    gemäß § 94 Abs. 1 Z 4“ in ärztlicher oder zahnärztlicher Verwendung, die mit der Mitwirkung beauftragt sind; Ärztinnen
    und Ärzte in Facharztausbildung nicht.
    * @key 20002128/p29/abs5/satz2 -/
def vomForschungsanteilErfasst (angehoerigeNachP94Abs1Z4 aerztlichVerwendet facharztAusbildung mitwirkungBeauftragt : Bool) :
    Wertung :=
  ofBool (angehoerigeNachP94Abs1Z4 && aerztlichVerwendet && !facharztAusbildung && mitwirkungBeauftragt)

/-- § 29 Abs 9 Satz 6: Bedient sich die Universität eines Bediensteten des Trägers, entsteht dadurch kein Arbeitsverhältnis zur
    Universität.
    * @key 20002128/p29/abs9/satz6 -/
def arbeitsverhaeltnisDurchBetrauung (betrautBedienstetenDesTraegers : Bool) : Wertung :=
  if betrautBedienstetenDesTraegers then .nein else .offen

/-- § 29 Abs 2 Satz 3 und 4: Der Organisationsplan für den Klinischen Bereich braucht das Einvernehmen mit dem Träger und die
    Zustimmung des Ministeriums.
    * @key 20002128/p29/abs2/satz3
    * @key 20002128/p29/abs2/satz4 -/
def organisationsplanKlinischWirksam (einvernehmenTraeger zustimmungMinister : Bool) : Wertung :=
  if einvernehmenTraeger && zustimmungMinister then .offen else .nein

/-- § 30 Abs 1: Beurteilt die Ethikkommission der Universität ein Vorhaben? Sie ist an Medizinischen Universitäten und an
    Universitäten mit Medizinischer Fakultät einzurichten, zur Beurteilung klinischer Prüfungen von Arzneimitteln oder
    Medizinprodukten, neuer medizinischer Methoden und angewandter medizinischer Forschung am Menschen. Anderswo oder für
    andere Vorhaben sagt Abs 1 nichts (`offen`). Die Ethikkommissionen müssen auch § 8c Abs 1 bis 5 und 7 KAKuG entsprechen
    (Abs 2 Satz 1, siehe `KAKuG.Ethikkommission`).
    * @key 20002128/p30/abs1 -/
def ethikkommissionZustaendig (medizinischeUniversitaetOderFakultaet klinischePruefung neueMethode forschungAmMenschen : Bool) :
    Wertung :=
  if medizinischeUniversitaetOderFakultaet && (klinischePruefung || neueMethode || forschungAmMenschen) then .ja else .offen

/-- § 30 Abs 2 Satz 2: mindestens 50 vH Frauen (§ 20a), in Abweichung von § 8c Abs 4 KAKuG. Die Rundungsregel des § 20a
    Abs 2 (bei ungerader Zahl abrunden, `UG.Kollegialorgane.frauenanteilGewahrt`) gilt nach dem Verweis.
    * @key 20002128/p30/abs2/satz2 -/
def ethikFrauenanteilGewahrt (frauen mitglieder : Nat) : Wertung := frauenanteilGewahrt .sonstiges mitglieder frauen

/-- § 30 Abs 4: Mitglieder unterliegen in dieser Funktion keinen Weisungen der Organe der Anstalt oder der Universität.
    * @key 20002128/p30/abs4 -/
def weisungAnMitgliedZulaessig (inDieserFunktion : Bool) : Wertung := if inDieserFunktion then .nein else .offen

/-- § 31 Abs 2 und 3: Bezeichnung der Einheit. Unmittelbar am Menschen: Universitätsklinik; nur mittelbar: Klinisches Institut.
    * @key 20002128/p31/abs2
    * @key 20002128/p31/abs3 -/
inductive Bezeichnung where
  | universitaetsklinik
  | klinischesInstitut
  | keine
deriving DecidableEq

/-- § 31 Abs 2 und 3: zu rechnen nur für Einheiten in einer Krankenanstalt, die auch forschen und lehren.
    * @key 20002128/p31/abs2
    * @key 20002128/p31/abs3 -/
def bezeichnung (unmittelbar mittelbar : Bool) : Bezeichnung :=
  if unmittelbar then .universitaetsklinik else if mittelbar then .klinischesInstitut else .keine

/-- § 32 Abs 1 Satz 2: Wer kann Leitung werden? Qualifiziert und im aufrechten Dienstverhältnis zum Bund mit Zuweisung oder
    im Arbeitsverhältnis zur Universität, oder mit Facharzt- oder Zahnarztbefugnis für eine künftige Anstellung. Fehlt das,
    `nein`; ist es erfüllt, `offen`: Es ist nur eine Voraussetzung.
    * @key 20002128/p32/abs1/satz2 -/
def leiterBestellbar (qualifiziert bundesdienstZugewiesen uniArbeitsverhaeltnis facharztMitKuenftigerAnstellung : Bool) : Wertung :=
  if qualifiziert && (bundesdienstZugewiesen || uniArbeitsverhaeltnis || facharztMitKuenftigerAnstellung) then .offen else .nein

/-- § 32 Abs 1 Satz 4: Stellvertretung nur durch Universitätsangehörige mit Facharzt- oder Zahnarztqualifikation.
    * @key 20002128/p32/abs1/satz4 -/
def stellvertreterBestellbar (universitaetsangehoerig facharztOderZahnarzt : Bool) : Wertung :=
  if universitaetsangehoerig && facharztOderZahnarzt then .offen else .nein

/-- § 32 Abs 1 Satz 1, 3 und 5: Bestellung durch das Rektorat nach Anhörung der Professorinnen und Professoren der Einheit und
    nach Gelegenheit zur Stellungnahme an den Träger. Fehlt eines, `nein`; sonst `offen` (Qualifikation und Befristung, Abs 1
    Satz 2 und Abs 2, sind nicht mitgeprüft).
    * @key 20002128/p32/abs1/satz1
    * @key 20002128/p32/abs1/satz3
    * @key 20002128/p32/abs1/satz5 -/
def bestellungOrdnungsgemaess (vomRektorat professorenAngehoert traegerGelegenheit : Bool) : Wertung :=
  if vomRektorat && professorenAngehoert && traegerGelegenheit then .offen else .nein

/-- § 32 Abs 1a: Abberufung vom Rektorat wegen schwerer Pflichtverletzung, strafgerichtlicher Verurteilung, mangelnder
    gesundheitlicher Eignung oder begründeten Vertrauensverlusts, nach Gelegenheit zur Stellungnahme an den Träger. Ohne diese
    Gelegenheit `nein`. Ohne Grund `offen`, nicht `nein`: ‚kann … wegen … abberufen werden‘ sagt nicht ausdrücklich ‚nur‘.
    * @key 20002128/p32/abs1a/satz1
    * @key 20002128/p32/abs1a/satz2 -/
def klinikleitungAbberufbar (grund : Abberufungsgrund) (traegerGelegenheit : Bool) : Wertung :=
  if !traegerGelegenheit then .nein else if grund.liegtVor == .ja then .ja else .offen

/-- § 32 Abs 2: Die erste Bestellung ist befristet.
    * @key 20002128/p32/abs2 -/
def erstbestellungUnbefristetZulaessig (erstbestellung : Bool) : Wertung := if erstbestellung then .nein else .offen

/-- § 33: Die Universität leistet die Kostenersätze nach § 55 KAKuG namens des Bundes; nicht die für Neu- und Umbauten und die
    Ersteinrichtung.
    * @key 20002128/p33/t1/satz1
    * @key 20002128/p33/t1/satz2 -/
def kostenersatzDurchUni (neubauUmbauErsteinrichtung : Bool) : Wertung := if neubauUmbauErsteinrichtung then .nein else .ja

/-- § 34: Die im Klinischen Bereich tätigen Ärztinnen, Ärzte und Zahnärztinnen (ohne Leitungen) wählen aus ihrer Mitte fünf
    Vertreterinnen oder Vertreter.
    * @key 20002128/p34/t1 -/
def vertreterZahlRichtig (anzahl : Nat) : Wertung := ofBool (decide (anzahl = 5))

/-- § 35 Abs 1 und 2: Die Bezeichnung Lehrkrankenhaus oder Lehrordination kann verliehen werden, wenn die Einrichtung nicht
    zum Klinischen Bereich gehört, mit Zustimmung für den praktisch-medizinischen Unterricht herangezogen wird. Sonst `offen`
    (Erlaubnisnorm).
    * @key 20002128/p35/abs1/satz1
    * @key 20002128/p35/abs1/satz2
    * @key 20002128/p35/abs2/satz1
    * @key 20002128/p35/abs2/satz2 -/
def lehreinrichtungVerleihbar (imKlinischenBereich zustimmung herangezogen : Bool) : Wertung :=
  if !imKlinischenBereich && zustimmung && herangezogen then .ja else .offen

/-- § 35a Abs 2 und 3 und § 35b Abs 2 und 3: Entsteht durch die Teilnahme an der Patientenbetreuung im Praktikum oder durch eine
    bloße Unterstützungsleistung zur Lebensführung ein Dienst- oder Arbeitsverhältnis zum Träger? `weiteres`: es gibt darüber
    hinaus Umstände (etwa Entgelt für Arbeit), die das Gesetz hier nicht regelt.
    * @key 20002128/p35a/abs2/satz3
    * @key 20002128/p35a/abs3
    * @key 20002128/p35b/abs2/satz3
    * @key 20002128/p35b/abs3 -/
def arbeitsverhaeltnisDurchPraktikum (praktikumOderUnterstuetzung weiteres : Bool) : Wertung :=
  if praktikumOderUnterstuetzung && !weiteres then .nein else .offen

/-- § 35a Abs 2 Satz 2 und § 35b Abs 2 Satz 2: Die Teilnahme an der Betreuung ist dem Träger zuzurechnen, nicht der Universität
    und nicht den Studierenden.
    * @key 20002128/p35a/abs2/satz2
    * @key 20002128/p35b/abs2/satz2 -/
def betreuungStudierendenZugerechnet (imPraktikum : Bool) : Wertung := if imPraktikum then .nein else .offen

/-- **Klinischer Bereich:** Zurechnung, Forschungsanteil, Organisationsplan. -/
theorem uni_klinik_mitwirkung :
    mitwirkungArbeitsverhaeltnisZumTraeger true = .nein ∧ mitwirkungArbeitsverhaeltnisZumTraeger false = .offen ∧
    ueberlassungIsdP9ASchG true ⟨2021, 10, 1⟩ = .ja ∧ ueberlassungIsdP9ASchG true ⟨2021, 9, 30⟩ = .offen ∧
    ueberlassungIsdP9ASchG false ⟨2027, 1, 1⟩ = .offen ∧ ueberlassungNachAueg true ⟨2021, 10, 1⟩ = .nein ∧
    ueberlassungNachAueg true ⟨2021, 9, 30⟩ = .offen ∧ ueberlassungNachAueg false ⟨2027, 1, 1⟩ = .offen ∧
    behandlungGegenueberPatientenUniZugerechnet true = .nein ∧ behandlungGegenueberPatientenUniZugerechnet false = .offen ∧
    forschungsanteilGewahrt 30 100 = .ja ∧ forschungsanteilGewahrt 29 100 = .nein ∧ forschungsanteilGewahrt 0 0 = .offen ∧
    vomForschungsanteilErfasst true true false true = .ja ∧ vomForschungsanteilErfasst true true true true = .nein ∧
    vomForschungsanteilErfasst true false false true = .nein ∧ vomForschungsanteilErfasst true true false false = .nein ∧
    vomForschungsanteilErfasst false true false true = .nein ∧
    arbeitsverhaeltnisDurchBetrauung true = .nein ∧ arbeitsverhaeltnisDurchBetrauung false = .offen ∧
    organisationsplanKlinischWirksam true true = .offen ∧ organisationsplanKlinischWirksam false true = .nein ∧
    organisationsplanKlinischWirksam true false = .nein ∧ kostenersatzDurchUni false = .ja ∧ kostenersatzDurchUni true = .nein ∧
    vertreterZahlRichtig 5 = .ja ∧ vertreterZahlRichtig 4 = .nein ∧ vertreterZahlRichtig 6 = .nein ∧
    forschungsanteilGewahrt 299 1000 = .nein := by decide +kernel

/-- **Überlassung nach § 9 ASchG:** der Träger der Krankenanstalt ist Beschäftiger. -/
theorem uni_klinik_ueberlassung :
    ueberlassungIsdP9ASchG true ⟨2027, 1, 1⟩ = .ja ∧
    ASchG.MehrereArbeitgeber.giltAlsArbeitgeber true = .beschaeftiger := by decide

/-- **Ethikkommission und Leitung einer Klinik.** -/
theorem uni_klinik_organe :
    ethikkommissionZustaendig true true false false = .ja ∧ ethikkommissionZustaendig true false true false = .ja ∧
    ethikkommissionZustaendig true false false true = .ja ∧ ethikkommissionZustaendig true false false false = .offen ∧
    ethikkommissionZustaendig false true true true = .offen ∧
    ethikFrauenanteilGewahrt 5 10 = .ja ∧ ethikFrauenanteilGewahrt 4 10 = .nein ∧ ethikFrauenanteilGewahrt 4 9 = .ja ∧
    ethikFrauenanteilGewahrt 0 0 = .offen ∧
    weisungAnMitgliedZulaessig true = .nein ∧ weisungAnMitgliedZulaessig false = .offen ∧
    bezeichnung true false = .universitaetsklinik ∧ bezeichnung true true = .universitaetsklinik ∧
    bezeichnung false true = .klinischesInstitut ∧ bezeichnung false false = .keine ∧
    leiterBestellbar true true false false = .offen ∧ leiterBestellbar true false true false = .offen ∧
    leiterBestellbar true false false true = .offen ∧ leiterBestellbar false true true true = .nein ∧
    leiterBestellbar true false false false = .nein ∧ stellvertreterBestellbar true true = .offen ∧
    stellvertreterBestellbar false true = .nein ∧ stellvertreterBestellbar true false = .nein ∧
    bestellungOrdnungsgemaess true true true = .offen ∧ bestellungOrdnungsgemaess false true true = .nein ∧
    bestellungOrdnungsgemaess true false true = .nein ∧ bestellungOrdnungsgemaess true true false = .nein ∧
    klinikleitungAbberufbar { pflichtverletzung := .ja, verurteilung := false, gesundheit := .nein, vertrauensverlust := .nein } true
      = .ja ∧
    klinikleitungAbberufbar { pflichtverletzung := .ja, verurteilung := false, gesundheit := .nein, vertrauensverlust := .nein } false
      = .nein ∧
    klinikleitungAbberufbar { pflichtverletzung := .nein, verurteilung := false, gesundheit := .nein, vertrauensverlust := .nein } true
      = .offen ∧
    erstbestellungUnbefristetZulaessig true = .nein ∧ erstbestellungUnbefristetZulaessig false = .offen := by decide +kernel

/-- **Lehreinrichtungen und Praktisches Jahr:** das Praktikum allein begründet kein Arbeitsverhältnis. -/
theorem uni_klinik_praktikum :
    lehreinrichtungVerleihbar false true true = .ja ∧ lehreinrichtungVerleihbar false false true = .offen ∧
    lehreinrichtungVerleihbar false true false = .offen ∧ lehreinrichtungVerleihbar true true true = .offen ∧
    arbeitsverhaeltnisDurchPraktikum true false = .nein ∧ arbeitsverhaeltnisDurchPraktikum true true = .offen ∧
    arbeitsverhaeltnisDurchPraktikum false false = .offen ∧
    betreuungStudierendenZugerechnet true = .nein ∧ betreuungStudierendenZugerechnet false = .offen := by decide +kernel

end AustrianLawLean.UG.Klinik
