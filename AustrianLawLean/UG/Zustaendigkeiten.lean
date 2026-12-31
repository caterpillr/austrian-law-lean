import AustrianLawLean.Grundlagen.Wertung

/-!
# Wer ist zuständig? Aufgaben von Universitätsrat, Rektorat, Rektorin oder Rektor und Senat (§§ 21 bis 25 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 21 (`NOR40269708`), § 22 (`NOR40237370`), § 23 (`NOR40269709`), § 25 (`NOR40282507`).

Zitate:
* **§ 21 UG:**
  * § 21 Abs 1 Z 1: „Genehmigung des Entwicklungsplans, des Organisationsplans, des Entwurfs der Leistungsvereinbarung sowie der Geschäftsordnung des Rektorats;“
  * § 21 Abs 1 Z 2: „Ausschreibung der Funktion der Rektorin oder des Rektors;“
  * § 21 Abs 1 Z 5: „Wahl der Vizerektorinnen und Vizerektoren auf Grund eines Vorschlags der Rektorin oder des Rektors und nach Stellungnahme des Senats;“
  * § 21 Abs 1 Z 6: „Abschluss der Zielvereinbarungen mit der Rektorin oder dem Rektor und dem Rektorat;“
  * § 21 Abs 1 Z 6a: „Abschluss der Arbeitsverträge mit der Rektorin oder dem Rektor und den Vizerektorinnen und Vizerektoren;“
  * § 21 Abs 1 Z 7: „Abberufung der Rektorin oder des Rektors und der Vizerektorinnen und Vizerektoren;“
  * § 21 Abs 1 Z 8: „Nominierung eines weiblichen und eines männlichen Mitglieds für die Schiedskommission;“
  * § 21 Abs 1 Z 9: „Genehmigung der Gründung von Gesellschaften und Stiftungen sowie der Beteiligung an Gesellschaften;“
  * § 21 Abs 1 Z 10: „Genehmigung der Richtlinien für die Gebarung sowie Genehmigung des Rechnungsabschlusses und der Wissensbilanz des Rektorats und Weiterleitung an die Bundesministerin oder den Bundesminister;“
  * § 21 Abs 1 Z 11: „Bestellung einer Abschlussprüferin oder eines Abschlussprüfers zur Prüfung des Rechnungsabschlusses der Universität;“
  * § 21 Abs 1 Z 12: „Zustimmung zur Begründung von Verbindlichkeiten, die über die laufende Geschäftstätigkeit der Universität hinausgehen, sowie Ermächtigung des Rektorats, solche Verbindlichkeiten bis zu einer bestimmten Höhe ohne vorherige Einholung der Zustimmung des Universitätsrats einzugehen;“
  * § 21 Abs 1 Z 16: „Erlassung der Geschäftsordnung des Universitätsrats;“
  * § 21 Abs 1 Z 17: „Genehmigung einer interhochschulischen Organisationseinheit gemäß § 20d Abs. 1.“
* **§ 22 UG:**
  * § 22 Abs 1 Z 1: „Erstellung eines Entwurfs der Satzung sowie von Entwürfen von Satzungsänderungen zur Vorlage an den Senat;“
  * § 22 Abs 1 Z 2: „Erstellung eines Entwicklungsplans der Universität zur Vorlage an den Senat und an den Universitätsrat;“
  * § 22 Abs 1 Z 3: „Erstellung eines Organisationsplans der Universität zur Vorlage an den Senat und an den Universitätsrat;“
  * § 22 Abs 1 Z 4: „Erstellung eines Entwurfs der Leistungsvereinbarung zur Vorlage an den Universitätsrat;“
  * § 22 Abs 1 Z 5: „Bestellung und Abberufung der Leiterinnen und Leiter von Organisationseinheiten;“
  * § 22 Abs 1 Z 6: „Abschluss von Zielvereinbarungen mit den Leiterinnen und Leitern der Organisationseinheiten;“
  * § 22 Abs 1 Z 7: „Zuordnung der Universitätsangehörigen (§ 94 Abs. 1 Z 2 bis 6) zu den einzelnen Organisationseinheiten;“
  * § 22 Abs 1 Z 8: „Aufnahme der Studierenden;“
  * § 22 Abs 1 Z 9: „Einhebung der Studienbeiträge in der gesetzlich festgelegten Höhe;“
  * § 22 Abs 1 Z 9a: „Festlegung der Lehrgangsbeiträge gemäß § 56 Abs. 5;“
  * § 22 Abs 1 Z 10: „Veranlassung von Evaluierungen und der Veröffentlichung von Evaluierungsergebnissen;“
  * § 22 Abs 1 Z 11: „Erteilung der Lehrbefugnis (venia docendi);“
  * § 22 Abs 1 Z 12: „Initiierung der Erlassung und Änderung von Curricula und Information des Senats; das zuständige vom Senat eingesetzte Kollegialorgan für Studienangelegenheiten gemäß § 25 Abs. 8 Z 3 hat die Vorschläge des Rektorats innerhalb von sechs Monaten zu behandeln und den Senat und das Rektorat über das Ergebnis seiner Beratungen zu informieren;“
  * § 22 Abs 1 Z 12a: „Erlassung von Richtlinien zur strukturellen Gestaltung von Curricula nach Stellungnahme des Senates;“
  * § 22 Abs 1 Z 12b: „Einrichtung und Auflassung von Studien, Stellungnahme zu den Curricula, Untersagung von Curricula oder deren Änderungen, wenn diese dem Entwicklungsplan oder den Richtlinien gemäß Z 12a widersprechen oder wenn diese nicht bedeckbar sind, oder, wenn ein vom Rektorat in Auftrag gegebenes nach international anerkannten wissenschaftlichen Kriterien erstelltes Gutachten zu dem Schluss kommt, dass der Inhalt des Curriculums in Hinblick auf die wissenschaftliche und künstlerische Berufsvorbildung und die Qualifizierung für berufliche Tätigkeiten, welche die Anwendung wissenschaftlicher und künstlerischer Erkenntnisse und Methoden erfordern, nicht ausreichend ist; bei der Auflassung eines Studiums oder Untersagung eines Curriculums oder dessen Änderung sowie der Beauftragung eines Gutachtens ist nach Möglichkeit das Einvernehmen mit dem Senat herzustellen;“
  * § 22 Abs 1 Z 13: „Einrichtung eines Rechnungs- und Berichtswesens;“
  * § 22 Abs 1 Z 14: „Erstellung des Budgetvoranschlages zur Vorlage an den Universitätsrat und Budgetzuteilung;“
  * § 22 Abs 1 Z 14a: „Übermittlung des Budgetvoranschlages an den Senat zur Information;“
  * § 22 Abs 1 Z 15: „Erstellung des Rechnungsabschlusses und der Wissensbilanz;“
  * § 22 Abs 1 Z 16: „Erlassung von Richtlinien für die Bevollmächtigung von Arbeitnehmerinnen und Arbeitnehmern der Universität gemäß § 28 Abs. 1;“
  * § 22 Abs 1 Z 17: „die Errichtung eines Planungs- und Berichterstattungssystems, das die Erfüllung der Berichterstattungspflichten durch die Universitäten nach den gesetzlichen Vorschriften und den Vorgaben der Bundesministerin oder des Bundesministers für Finanzen hinsichtlich der Einrichtung eines Beteiligungs- und Finanzcontrolling gewährleistet.“
* **§ 23 UG:**
  * § 23 Abs 1 Z 1: „Vorsitzende oder Vorsitzender sowie Sprecherin oder Sprecher des Rektorats;“
  * § 23 Abs 1 Z 2: „Erstellung eines Vorschlags für die Wahl der Vizerektorinnen und Vizerektoren;“
  * § 23 Abs 1 Z 3: „Leitung des Amts der Universität;“
  * § 23 Abs 1 Z 4: „Verhandlung und Abschluss der Leistungsvereinbarungen mit der Bundesministerin oder dem Bundesminister und unverzügliche Information über das Ergebnis an den Universitätsrat;“
  * § 23 Abs 1 Z 5: „Ausübung der Funktion der oder des obersten Vorgesetzten des gesamten Universitätspersonals; (Anm.: Z 6 aufgehoben durch BGBl. I Nr. 81/2009)“
  * § 23 Abs 1 Z 7: „Auswahlentscheidung aus Besetzungsvorschlägen der Berufungskommissionen für Universitätsprofessorinnen und Universitätsprofessoren;“
  * § 23 Abs 1 Z 8: „Führung von Berufungsverhandlungen;“
  * § 23 Abs 1 Z 9: „Abschluss von Arbeits- und Werkverträgen;“
  * § 23 Abs 1 Z 10: „Erteilung von Vollmachten gemäß § 28 Abs. 1.“
  * § 23 Abs 4: „Der Arbeitsvertrag und die Zielvereinbarung mit der Rektorin oder dem Rektor wird vom Universitätsrat abgeschlossen.“
* **§ 25 UG:**
  * § 25 Abs 1 Z 1: „Erlassung und Änderung der Satzung auf Vorschlag des Rektorates;“
  * § 25 Abs 1 Z 4: „Änderung der Größe des Universitätsrats und Wahl von Mitgliedern des Universitätsrats (§ 21 Abs. 6 Z 1, Abs. 6a und Abs. 7);“
  * § 25 Abs 1 Z 5a Satz 1: „Erstellung eines Dreiervorschlages an den Universitätsrat für die Wahl der Rektorin oder des Rektors unter Berücksichtigung des Vorschlages der Findungskommission innerhalb von längstens vier Wochen ab Vorlage des Vorschlages.“
  * § 25 Abs 1 Z 6: „Stellungnahme zu den Vorschlägen der Rektorin oder des Rektors bezüglich der Vizerektorinnen und Vizerektoren (Anzahl, Beschäftigungsausmaß und Wahlvorschlag);“
  * § 25 Abs 1 Z 7: „Mitwirkung bei der Abberufung von Mitgliedern des Universitätsrats, der Rektorin oder des Rektors sowie von Vizerektorinnen und Vizerektoren;“
  * § 25 Abs 1 Z 8: „Mitwirkung an Habilitationsverfahren;“
  * § 25 Abs 1 Z 9: „Mitwirkung an Berufungsverfahren;“
  * § 25 Abs 1 Z 10: „Stellungnahme an das Rektorat zu den Richtlinien zur strukturellen Gestaltung von Curricula;“
  * § 25 Abs 1 Z 10a: „Erlassung und Änderung der Curricula für Studien (§§ 56 und 58) nach Maßgabe der §§ 22 Abs. 1 Z 12 und 54d Abs. 2;“
  * § 25 Abs 1 Z 11: „Festlegung von akademischen Graden und Bezeichnungen für die Absolventinnen und Absolventen von Universitätslehrgängen;“
  * § 25 Abs 1 Z 12: „Abgabe von Gutachten im Beschwerdevorentscheidungsverfahren gemäß § 14 des Verwaltungsgerichtsverfahrensgesetzes – VwGVG, BGBl. I Nr. 33/2013 bei Beschwerden in Studienangelegenheiten; (Anm.: Z 13 aufgehoben durch Art. 5 Z 8, BGBl. I Nr. 129/2017)“
  * § 25 Abs 1 Z 14: „Einsetzung von Kollegialorganen mit und ohne Entscheidungsbefugnis (Abs. 7 und 8);“
  * § 25 Abs 1 Z 15: „Erlassung von Richtlinien für die Tätigkeit von Kollegialorganen;“
  * § 25 Abs 1 Z 16: „Genehmigung der Durchführung von Beschlüssen der entscheidungsbefugten Kollegialorgane;“
  * § 25 Abs 1 Z 17: „Stellungnahme an das Rektorat vor der Zuordnung von Personen zu den einzelnen Organisationseinheiten durch das Rektorat;“
  * § 25 Abs 1 Z 18: „Einrichtung eines Arbeitskreises für Gleichbehandlungsfragen;“
  * § 25 Abs 1 Z 19 Satz 1: „Nominierung eines weiblichen und eines männlichen Mitglieds für die Schiedskommission.“
  * § 25 Abs 1 Z 19 Satz 2: „(Anm.: Z 20 aufgehoben durch BGBl. I Nr. 81/2009)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** Heutige Fassung zum 31. Dezember 2026. § 21 Abs 1 Z 2 und 4 (2024, 2025) sowie § 22 Abs 1 Z 9a, 12 bis 12b, 25 Abs 1 Z 5a, 10, 10a (2021) wurden geändert; ältere Zuständigkeiten sind nicht gerechnet. Die Fassungsnummern stehen in den Modulen `UG.Universitaetsrat`, `UG.Rektorat` und `UG.Senat`.

## Rechtsprechung

Gesucht im RIS am 31. Dezember 2026, Justiz (`UG 2002 §N`), Verwaltungsgerichtshof und Verfassungsgerichtshof (`UniversitätsG 2002 §N`). Gelesen sind Rechtssätze, nicht die Volltexte. Siehe `UG.Universitaetsrat`, `UG.Rektorat` und `UG.Senat`. Nach OGH RS0131922 fällt die Beendigung von Arbeitsverhältnissen in die Kompetenz der Rektorin oder des Rektors; diese Liste führt nur Aufgaben, die der Gesetzestext nennt.

## Spannungen

Keine belegte Spannung.

## Befunde

* **Die Rektorin oder den Rektor wählt der Universitätsrat aus einem Dreiervorschlag des Senats (`uni_zustaendig_rat`, `uni_zustaendig_rektor_senat`).**

## Annahmen

* Die Listen nennen ‚insbesondere‘ (§ 22) nur Beispiele; Aufgaben, die nicht genannt sind, kommen hier nicht vor.

## Nicht modelliert

Alle Stellen sind gerechnet.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 21 bis 25 UG: Aufgaben der obersten Organe als Zuordnung | `uni_zustaendig_rat`, `uni_zustaendig_rektorat`, `uni_zustaendig_rektor_senat`

set_option autoImplicit false

namespace AustrianLawLean.UG.Zustaendigkeiten


/-- Wer nach den §§ 21 bis 25 zuständig ist. -/
inductive Organ where
  | universitaetsrat
  | rektorat
  | rektor
  | senat
  deriving DecidableEq, Repr

/-- Die Aufgaben, die die §§ 21 bis 25 ausdrücklich einem obersten Organ geben. -/
inductive Aufgabe where
  /-- § 21 Abs 1 Z 1: Entwicklungs-, Organisationsplan, Entwurf der Leistungsvereinbarung und Geschäftsordnung genehmigen. -/
  | plaeneGenehmigen
  | rektorAusschreiben
  | wahlbestimmungenRektor
  | rektorWaehlen
  | vizerektorenWaehlen
  | zielvereinbarungenRektorat
  | vertraegeRektorat
  | abberufenRektorUndVize
  | schiedskommissionNominierenRat
  | gesellschaftenGenehmigen
  | gebarungsrichtlinienUndAbschluss
  | abschlusspruefer
  | verbindlichkeiten
  | budgetZustimmen
  | stellungnahmeLv
  | geschaeftsordnungRat
  | interhochschulischGenehmigen
  | satzungsentwurf
  | entwicklungsplanErstellen
  | organisationsplanErstellen
  | lvEntwurf
  | leiterBestellen
  | zielvereinbarungenLeiter
  | angehoerigeZuordnen
  | studierendeAufnehmen
  | studienbeitraegeEinheben
  | lehrgangsbeitraege
  | evaluierungenVeranlassen
  | lehrbefugnisErteilen
  | curriculaInitiieren
  | curriculaRichtlinien
  | studienEinrichtenAuflassen
  | rechnungswesen
  | budgetvoranschlagErstellen
  | budgetAnSenat
  | abschlussUndWissensbilanzErstellen
  | vollmachtsrichtlinien
  | berichtssystem
  | rektoratVorsitz
  | vorschlagVizerektoren
  | amtDerUniversitaet
  | lvAbschliessen
  | vorgesetzter
  | berufungAuswaehlen
  | berufungsverhandlungen
  | arbeitsvertraegeAbschliessen
  | vollmachtenErteilen
  | satzungErlassen
  | senatGroesseUniversitaetsrat
  | dreiervorschlagRektor
  | vizevorschlagStellungnahme
  | abberufungMitwirken
  | habilitationMitwirken
  | berufungMitwirken
  | curriculaRichtlinienStellungnahme
  | curriculaErlassen
  | gradeUniversitaetslehrgaenge
  | beschwerdegutachten
  | kollegialorganeEinsetzen
  | richtlinienKollegialorgane
  | beschluesseGenehmigen
  | zuordnungStellungnahme
  | arbeitskreisEinrichten
  | schiedskommissionNominierenSenat
  deriving DecidableEq, Repr

/-- §§ 21 Abs 1, 22 Abs 1, 23 Abs 1 und 4, 25 Abs 1: Welches Organ hat die Aufgabe?
    * @key 20002128/p21/abs1/z1
    * @key 20002128/p21/abs1/z2
    * @key 20002128/p21/abs1/z5
    * @key 20002128/p21/abs1/z6
    * @key 20002128/p21/abs1/z6a
    * @key 20002128/p21/abs1/z7
    * @key 20002128/p21/abs1/z8
    * @key 20002128/p21/abs1/z9
    * @key 20002128/p21/abs1/z10
    * @key 20002128/p21/abs1/z11
    * @key 20002128/p21/abs1/z12
    * @key 20002128/p21/abs1/z16
    * @key 20002128/p21/abs1/z17
    * @key 20002128/p22/abs1/z1
    * @key 20002128/p22/abs1/z2
    * @key 20002128/p22/abs1/z3
    * @key 20002128/p22/abs1/z4
    * @key 20002128/p22/abs1/z5
    * @key 20002128/p22/abs1/z6
    * @key 20002128/p22/abs1/z7
    * @key 20002128/p22/abs1/z8
    * @key 20002128/p22/abs1/z9
    * @key 20002128/p22/abs1/z9a
    * @key 20002128/p22/abs1/z10
    * @key 20002128/p22/abs1/z11
    * @key 20002128/p22/abs1/z12
    * @key 20002128/p22/abs1/z12a
    * @key 20002128/p22/abs1/z12b
    * @key 20002128/p22/abs1/z13
    * @key 20002128/p22/abs1/z14
    * @key 20002128/p22/abs1/z14a
    * @key 20002128/p22/abs1/z15
    * @key 20002128/p22/abs1/z16
    * @key 20002128/p22/abs1/z17
    * @key 20002128/p23/abs1/z1
    * @key 20002128/p23/abs1/z2
    * @key 20002128/p23/abs1/z3
    * @key 20002128/p23/abs1/z4
    * @key 20002128/p23/abs1/z5
    * @key 20002128/p23/abs1/z7
    * @key 20002128/p23/abs1/z8
    * @key 20002128/p23/abs1/z9
    * @key 20002128/p23/abs1/z10
    * @key 20002128/p23/abs4
    * @key 20002128/p25/abs1/z1
    * @key 20002128/p25/abs1/z4
    * @key 20002128/p25/abs1/z5a/satz1
    * @key 20002128/p25/abs1/z6
    * @key 20002128/p25/abs1/z7
    * @key 20002128/p25/abs1/z8
    * @key 20002128/p25/abs1/z9
    * @key 20002128/p25/abs1/z10
    * @key 20002128/p25/abs1/z10a
    * @key 20002128/p25/abs1/z11
    * @key 20002128/p25/abs1/z12
    * @key 20002128/p25/abs1/z14
    * @key 20002128/p25/abs1/z15
    * @key 20002128/p25/abs1/z16
    * @key 20002128/p25/abs1/z17
    * @key 20002128/p25/abs1/z18
    * @key 20002128/p25/abs1/z19 -/
def zustaendig : Aufgabe → Organ
  | .plaeneGenehmigen | .rektorAusschreiben | .wahlbestimmungenRektor | .rektorWaehlen | .vizerektorenWaehlen
  | .zielvereinbarungenRektorat | .vertraegeRektorat | .abberufenRektorUndVize | .schiedskommissionNominierenRat
  | .gesellschaftenGenehmigen | .gebarungsrichtlinienUndAbschluss | .abschlusspruefer | .verbindlichkeiten
  | .budgetZustimmen | .stellungnahmeLv | .geschaeftsordnungRat | .interhochschulischGenehmigen => .universitaetsrat
  | .satzungsentwurf | .entwicklungsplanErstellen | .organisationsplanErstellen | .lvEntwurf | .leiterBestellen
  | .zielvereinbarungenLeiter | .angehoerigeZuordnen | .studierendeAufnehmen | .studienbeitraegeEinheben
  | .lehrgangsbeitraege | .evaluierungenVeranlassen | .lehrbefugnisErteilen | .curriculaInitiieren | .curriculaRichtlinien
  | .studienEinrichtenAuflassen | .rechnungswesen | .budgetvoranschlagErstellen | .budgetAnSenat
  | .abschlussUndWissensbilanzErstellen | .vollmachtsrichtlinien | .berichtssystem => .rektorat
  | .rektoratVorsitz | .vorschlagVizerektoren | .amtDerUniversitaet | .lvAbschliessen | .vorgesetzter | .berufungAuswaehlen
  | .berufungsverhandlungen | .arbeitsvertraegeAbschliessen | .vollmachtenErteilen => .rektor
  | _ => .senat

/-- **Universitätsrat.** -/
theorem uni_zustaendig_rat :
    zustaendig .plaeneGenehmigen = .universitaetsrat ∧ zustaendig .rektorAusschreiben = .universitaetsrat ∧
    zustaendig .wahlbestimmungenRektor = .universitaetsrat ∧ zustaendig .rektorWaehlen = .universitaetsrat ∧
    zustaendig .vizerektorenWaehlen = .universitaetsrat ∧ zustaendig .zielvereinbarungenRektorat = .universitaetsrat ∧
    zustaendig .vertraegeRektorat = .universitaetsrat ∧ zustaendig .abberufenRektorUndVize = .universitaetsrat ∧
    zustaendig .schiedskommissionNominierenRat = .universitaetsrat ∧ zustaendig .gesellschaftenGenehmigen = .universitaetsrat ∧
    zustaendig .gebarungsrichtlinienUndAbschluss = .universitaetsrat ∧ zustaendig .abschlusspruefer = .universitaetsrat ∧
    zustaendig .verbindlichkeiten = .universitaetsrat ∧ zustaendig .budgetZustimmen = .universitaetsrat ∧
    zustaendig .stellungnahmeLv = .universitaetsrat ∧ zustaendig .geschaeftsordnungRat = .universitaetsrat ∧
    zustaendig .interhochschulischGenehmigen = .universitaetsrat := by decide

/-- **Rektorat.** -/
theorem uni_zustaendig_rektorat :
    zustaendig .satzungsentwurf = .rektorat ∧ zustaendig .entwicklungsplanErstellen = .rektorat ∧
    zustaendig .organisationsplanErstellen = .rektorat ∧ zustaendig .lvEntwurf = .rektorat ∧ zustaendig .leiterBestellen = .rektorat ∧
    zustaendig .zielvereinbarungenLeiter = .rektorat ∧ zustaendig .angehoerigeZuordnen = .rektorat ∧
    zustaendig .studierendeAufnehmen = .rektorat ∧ zustaendig .studienbeitraegeEinheben = .rektorat ∧
    zustaendig .lehrgangsbeitraege = .rektorat ∧ zustaendig .evaluierungenVeranlassen = .rektorat ∧
    zustaendig .lehrbefugnisErteilen = .rektorat ∧ zustaendig .curriculaInitiieren = .rektorat ∧
    zustaendig .curriculaRichtlinien = .rektorat ∧ zustaendig .studienEinrichtenAuflassen = .rektorat ∧
    zustaendig .rechnungswesen = .rektorat ∧ zustaendig .budgetvoranschlagErstellen = .rektorat ∧
    zustaendig .budgetAnSenat = .rektorat ∧ zustaendig .abschlussUndWissensbilanzErstellen = .rektorat ∧
    zustaendig .vollmachtsrichtlinien = .rektorat ∧ zustaendig .berichtssystem = .rektorat := by decide

/-- **Rektorin oder Rektor und Senat.** -/
theorem uni_zustaendig_rektor_senat :
    zustaendig .rektoratVorsitz = .rektor ∧ zustaendig .vorschlagVizerektoren = .rektor ∧ zustaendig .amtDerUniversitaet = .rektor ∧
    zustaendig .lvAbschliessen = .rektor ∧ zustaendig .vorgesetzter = .rektor ∧ zustaendig .berufungAuswaehlen = .rektor ∧
    zustaendig .berufungsverhandlungen = .rektor ∧ zustaendig .arbeitsvertraegeAbschliessen = .rektor ∧
    zustaendig .vollmachtenErteilen = .rektor ∧ zustaendig .satzungErlassen = .senat ∧
    zustaendig .senatGroesseUniversitaetsrat = .senat ∧ zustaendig .dreiervorschlagRektor = .senat ∧
    zustaendig .vizevorschlagStellungnahme = .senat ∧ zustaendig .abberufungMitwirken = .senat ∧
    zustaendig .habilitationMitwirken = .senat ∧ zustaendig .berufungMitwirken = .senat ∧
    zustaendig .curriculaRichtlinienStellungnahme = .senat ∧ zustaendig .curriculaErlassen = .senat ∧
    zustaendig .gradeUniversitaetslehrgaenge = .senat ∧ zustaendig .beschwerdegutachten = .senat ∧
    zustaendig .kollegialorganeEinsetzen = .senat ∧ zustaendig .richtlinienKollegialorgane = .senat ∧
    zustaendig .beschluesseGenehmigen = .senat ∧ zustaendig .zuordnungStellungnahme = .senat ∧
    zustaendig .arbeitskreisEinrichten = .senat ∧ zustaendig .schiedskommissionNominierenSenat = .senat := by decide

end AustrianLawLean.UG.Zustaendigkeiten
