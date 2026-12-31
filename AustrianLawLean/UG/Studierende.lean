import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UG.Studium

/-!
# Begriffe, Studienjahr, Aufbewahrung, Rechte und Pflichten der Studierenden (§§ 51 bis 53, 59 UG)

Fassung: RIS, Universitätsgesetz 2002 (Gesetzesnummer `20002128`), geltende Fassung am 31. Dezember 2026.
§ 51 (`NOR40282510`), § 52 (`NOR40232337`), § 53 (`NOR40232338`), § 59 (`NOR40282511`).

Zitate:
* **§ 51 Abs 2 Z 2 UG:** „Ordentliche Studien sind die Diplomstudien, die Bachelorstudien, die Masterstudien, die
  Doktoratsstudien, die kombinierten Master- und Doktoratsstudien sowie die Erweiterungsstudien.“
* **§ 59 Abs 1 Z 12 UG:** „auf eine abweichende Prüfungsmethode, wenn die oder der Studierende eine Behinderung
  nachweist, die ihr oder ihm die Ablegung der Prüfung in der vorgeschriebenen Methode unmöglich macht, und der
  Inhalt und die Anforderungen der Prüfung durch eine abweichende Methode nicht beeinträchtigt werden;“
* **§ 59 Abs 1 Z 13 Satz 3 UG (Auszug):** „dem Antrag auf eine bestimmte Prüferin oder einen bestimmten Prüfer
  der Universität der Zulassung zum Studium, in dem die Prüfung abzulegen ist, jedenfalls zu entsprechen, sofern
  diese oder dieser zur Abhaltung der Prüfung berechtigt ist.“
* **§ 59 Abs 1 Z 14 UG:** „als wehrpflichtige Studierende, die zur Ableistung von Milizübungen gemäß § 21 des
  Wehrgesetzes, BGBl. I Nr. 146/2001, herangezogen werden, auf Freistellung von Anwesenheitspflichten in
  Lehrveranstaltungen in dem jeweils erforderlichen Ausmaß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltung

§ 59 Abs 1 Z 14 und die redaktionelle Änderung in § 51 Abs 2 Z 8 stammen aus BGBl. I Nr. 133/2026. Nach
§ 143 Abs 110 UG treten sie mit dem Tag nach der Kundmachung in Kraft, das RIS führt die Fassungen ab
29. Dezember 2026. Für die Freistellung bei Milizübungen davor gibt es die Ziffer nicht.

## Rechtsprechung

Zu § 51 Abs 1 nur der Rechtssatz (nicht im Volltext geprüft): RS0122418, »Da die Universitäten in
Studienangelegenheiten gemäß § 51 Abs 1 UG 2002 im Rahmen der Hoheitsverwaltung tätig werden, wird auch durch
die Zahlung der Studiengebühren kein privatrechtliches Rechtsverhältnis begründet.«

Im Volltext gelesen (Bundesverwaltungsgericht) zu § 59 Abs 1 Z 12:
* ECLI:AT:BVWG:2025:W227.2276155.1.00: die Behinderung muss die Ablegung »nicht nur bloß erschweren, sie muss sie vielmehr unmöglich machen. Der Antragsteller hat dabei medizinisch begründet darzulegen, wieso eine bestimmte Abweichung erforderlich ist.«
  Ein bloßes Ansuchen ohne medizinische Unterlagen genügt dort nicht.

VwGH, Volltextsuche ‚abweichende UND Prüfungsmethode‘ (31. Dezember 2026): acht Treffer, nicht gelesen.

## Annahmen

* Ob eine Behinderung unmöglich macht, die Prüfung in der vorgeschriebenen Methode abzulegen, und ob eine
  andere Methode die Anforderungen beeinträchtigt, ist eine Wertung.
* § 59 Abs 1 Z 12 gilt nach § 64a Abs 13 sinngemäß für die Studienberechtigungsprüfung.

## Nicht modelliert

* @nicht-modelliert 20002128/p51/abs1: Zuordnung zur Hoheitsverwaltung ohne eigene Rechtsfolge für Studierende.
* @nicht-modelliert 20002128/p51/abs2/satz1: Einleitung der Begriffsliste.
* @nicht-modelliert 20002128/p51/abs2/z3/satz1: Beschreibt das Ziel der Diplomstudien, kein Tatbestand.
* @nicht-modelliert 20002128/p51/abs2/z3/satz2: Verweis auf die Richtlinie 2005/36/EG, keine Voraussetzung für Studierende.
* @nicht-modelliert 20002128/p51/abs2/z4: Ziel und Aufbau der Bachelorstudien, kein Tatbestand.
* @nicht-modelliert 20002128/p51/abs2/z5: Ziel und Aufbau der Masterstudien, kein Tatbestand.
* @nicht-modelliert 20002128/p51/abs2/z5a: Zweck der Erweiterungsstudien.
* @nicht-modelliert 20002128/p51/abs2/z5b: Begriff des Unterrichtsfachs, Zuordnung durch Curricula.
* @nicht-modelliert 20002128/p51/abs2/z5c: Begriff der Spezialisierung, Inhalt durch Curricula.
* @nicht-modelliert 20002128/p51/abs2/z5d: Begriff des Fächerbündels im Lehramtsstudium, Aufbau durch Curricula.
* @nicht-modelliert 20002128/p51/abs2/z5e: Inhalt und Ziel der pädagogisch-praktischen Studien.
* @nicht-modelliert 20002128/p51/abs2/z5f: Studienform, Abstimmung mit Schulbehörden.
* @nicht-modelliert 20002128/p51/abs2/z6: Zweck der Studieneingangsphase, die Regeln stehen in § 66.
* @nicht-modelliert 20002128/p51/abs2/z7: Begriff der Bachelorarbeit.
* @nicht-modelliert 20002128/p51/abs2/z8: Begriff der Diplom- und Masterarbeit.
* @nicht-modelliert 20002128/p51/abs2/z9: Begriff der künstlerischen Diplom- und Masterarbeit.
* @nicht-modelliert 20002128/p51/abs2/z10: Bezeichnung der Bachelorgrade, Zusatz durch Curricula.
* @nicht-modelliert 20002128/p51/abs2/z11: Bezeichnung der Mastergrade, Zusatz durch Curricula.
* @nicht-modelliert 20002128/p51/abs2/z12: Ziel der Doktoratsstudien.
* @nicht-modelliert 20002128/p51/abs2/z12a: Ziel und Inhalt der künstlerischen Doktoratsstudien.
* @nicht-modelliert 20002128/p51/abs2/z12b: Ziel der kombinierten Studien.
* @nicht-modelliert 20002128/p51/abs2/z13: Begriff der Dissertation.
* @nicht-modelliert 20002128/p51/abs2/z13a: Begriff der künstlerischen Dissertation.
* @nicht-modelliert 20002128/p51/abs2/z14: Bezeichnung der Doktorgrade.
* @nicht-modelliert 20002128/p51/abs2/z14a: Begriff der Studienwerberin, ergibt sich aus dem Antrag.
* @nicht-modelliert 20002128/p51/abs2/z14b: Begriff der Studienanfängerin, ergibt sich aus der Zulassung.
* @nicht-modelliert 20002128/p51/abs2/z14c: Begriff der Studierenden, ergibt sich aus der Zulassung nach § 60.
* @nicht-modelliert 20002128/p51/abs2/z14d: Planungsgröße der Universitäten.
* @nicht-modelliert 20002128/p51/abs2/z14e: Beschreibende Aufzählung ohne Rechtsfolge in dieser Bestimmung.
* @nicht-modelliert 20002128/p51/abs2/z14f: Planungsgröße, Festlegung durch Verordnung nach § 71d.
* @nicht-modelliert 20002128/p51/abs2/z14g: Statistische Zuordnung nach ISCED, keine Rechtsfolge für Studierende.
* @nicht-modelliert 20002128/p51/abs2/z16: Begriff der allgemeinen Universitätsreife, Nachweis in § 64.
* @nicht-modelliert 20002128/p51/abs2/z17: Begriff der besonderen Universitätsreife, Nachweis in § 65.
* @nicht-modelliert 20002128/p51/abs2/z18: Begriff der Ergänzungsprüfung, Fälle in §§ 63 bis 65.
* @nicht-modelliert 20002128/p51/abs2/z19: Begriff der Zulassungsprüfung, Anwendung in § 63 Abs 1 Z 4 und 5.
* @nicht-modelliert 20002128/p51/abs2/z21: Zweck und Zulässigkeit der Universitätslehrgänge, Zulassung in §§ 56, 70.
* @nicht-modelliert 20002128/p51/abs2/z23: Bezeichnung der Bachelorgrade in Lehrgängen.
* @nicht-modelliert 20002128/p51/abs2/z23a: Bezeichnung der Mastergrade in Lehrgängen.
* @nicht-modelliert 20002128/p51/abs2/z24: Begriff des Curriculums, Inhalt durch Verordnung und Satzung.
* @nicht-modelliert 20002128/p51/abs2/z25: Begriff der Prüfungsordnung.
* @nicht-modelliert 20002128/p51/abs2/z26: Gemeinsame Studienprogramme, Gestaltung durch Vereinbarung.
* @nicht-modelliert 20002128/p51/abs2/z27: Gemeinsam eingerichtete Studien, Gestaltung durch Vereinbarung.
* @nicht-modelliert 20002128/p51/abs2/z28: Begriff der Nostrifizierung, Verfahren in § 90.
* @nicht-modelliert 20002128/p51/abs2/z29: Beschreibung des Qualifikationsprofils.
* @nicht-modelliert 20002128/p51/abs2/z34: Begriff der Lernergebnisse.
* @nicht-modelliert 20002128/p51/abs2/z35: Begriff des Bildungsniveaus.
* @nicht-modelliert 20002128/p51/abs2/z36: Begriff der Validierung, Anerkennung in § 78.
* @nicht-modelliert 20002128/p52/abs1/satz3: Ermächtigung des Senats zu den lehrveranstaltungsfreien Zeiten.
* @nicht-modelliert 20002128/p52/abs2: Ermächtigung des Senats zum Klinisch-Praktischen Jahr.
* @nicht-modelliert 20002128/p52/abs3: Ermächtigung des Senats zum Zahnmedizinisch-Klinischen Praktikum.
* @nicht-modelliert 20002128/p59/abs1/satz1: Grundsatz der Lernfreiheit, die Rechte folgen im Einzelnen.
* @nicht-modelliert 20002128/p59/abs1/satz2: Einleitung der Liste, sie ist nicht abschließend.
* @nicht-modelliert 20002128/p59/abs1/z1: Recht auf weitere Zulassungen, die Voraussetzungen stehen in §§ 60 bis 65.
* @nicht-modelliert 20002128/p59/abs1/z2: Wahlfreiheit nach Lehrangebot und Curriculum ohne eigenes Kriterium.
* @nicht-modelliert 20002128/p59/abs1/z4: Benützung nach Maßgabe der Benützungsordnungen.
* @nicht-modelliert 20002128/p59/abs1/z5: Vorschlagsrecht nach Maßgabe der universitären Regelungen.
* @nicht-modelliert 20002128/p59/abs1/z7: Einzige Voraussetzung ist die Zustimmung der Betreuung; eine Funktion gäbe nur die Eingabe zurück.
* @nicht-modelliert 20002128/p59/abs1/z8: Prüfungen nach Maßgabe der universitären Regelungen.
* @nicht-modelliert 20002128/p59/abs1/z9: Grad nach den Leistungen des Curriculums, Verleihung in § 87.
* @nicht-modelliert 20002128/p59/abs1/z10: Teilnahme am zugelassenen Universitätslehrgang.
* @nicht-modelliert 20002128/p59/abs1/z11: Besuch einzelner Lehrveranstaltungen nach den Anmeldungsvoraussetzungen.
* @nicht-modelliert 20002128/p59/abs1a: Verordnungsermächtigung (Personengruppenverordnung); die Zugehörigkeit ist in §§ 61 und 63 Eingabe.
* @nicht-modelliert 20002128/p59/abs2/satz1: Allgemeine Pflicht zum Studienfortschritt ohne Rechtsfolge in diesem Satz.
* @nicht-modelliert 20002128/p59/abs2/satz2: Einleitung der Pflichtenliste.
* @nicht-modelliert 20002128/p59/abs2/z1: Meldung von Namens- und Adressenänderungen „unverzüglich“, ohne eigene Folge; keine Frist in Tagen.
* @nicht-modelliert 20002128/p59/abs2/z2: Meldung der Fortsetzung, gerechnet bei § 62.
* @nicht-modelliert 20002128/p59/abs2/z3: „zeitgerecht“ ohne Frist und Folge.
* @nicht-modelliert 20002128/p59/abs2/z4: Fristen aus der Satzung.
* @nicht-modelliert 20002128/p59/abs3/satz2: Berücksichtigung „nach Möglichkeit“ durch die Universität.
* @nicht-modelliert 20002128/p59/abs4: Sollvorschrift nach Maßgabe der budgetären Möglichkeiten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51, 52, 53, 59 UG: Begriffe, Studienjahr, Aufbewahrung, abweichende Prüfungsmethode, Prüferwunsch, Milizübung | `ug_ordentlich_gdw`, `abweichende_methode_gdw`, `zweite_wiederholung_bindet`, `miliz_erst_ab_novelle`

namespace AustrianLawLean.UG.Studierende

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.UG.Studium (Semesterart)

/-! ## Begriffe (§ 51 Abs 2) -/

/-- § 51 Abs 2 Z 1: Ist die Einrichtung eine „anerkannte postsekundäre Bildungseinrichtung“?
    Semester ist der Umfang der längsten Studien, `zulassungVerlangtReife`: die Zulassung setzt die allgemeine
    Universitätsreife oder (bei künstlerischen Studien) die künstlerische Eignung voraus, `anerkanntImSitzstaat`:
    nach dem Recht des Sitzstaats als solche anerkannt.
    * @key 20002128/p51/abs2/z1 -/
def anerkanntePostsekundaer (semester : Nat) (zulassungVerlangtReife anerkanntImSitzstaat : Bool) : Bool :=
  decide (6 ≤ semester) && zulassungVerlangtReife && anerkanntImSitzstaat

/-- Die Studienarten des § 51 Abs 2. -/
inductive Studientyp where
  | diplom
  | bachelor
  | master
  | doktorat
  | kombiniert
  | erweiterung
  | universitaetslehrgang
  | einzelneLehrveranstaltungen
  | gleichwertigkeit
  deriving DecidableEq, Repr

/-- § 51 Abs 2 Z 2 und 20: Ordentlich sind Diplom-, Bachelor-, Master-, Doktorats-, kombinierte und
    Erweiterungsstudien; außerordentlich sind Universitätslehrgänge, einzelne Lehrveranstaltungen und Studien zur
    Gleichwertigkeit (§ 90 Abs 4).
    * @key 20002128/p51/abs2/z2
    * @key 20002128/p51/abs2/z20 -/
def istOrdentlich : Studientyp → Bool
  | .universitaetslehrgang | .einzelneLehrveranstaltungen | .gleichwertigkeit => false
  | _ => true

/-- § 51 Abs 2 Z 15 und 22: Wer zu einem Studium dieses Typs zugelassen ist, ist ordentliche Studierende oder
    außerordentliche Studierende.
    * @key 20002128/p51/abs2/z15
    * @key 20002128/p51/abs2/z22 -/
def istOrdentlicheStudierende (zugelassen : List Studientyp) : Bool := zugelassen.any istOrdentlich

/-- § 51 Abs 2 Z 22: außerordentlich studiert, wer zu einem außerordentlichen Studium zugelassen ist. -/
def istAusserordentlicheStudierende (zugelassen : List Studientyp) : Bool :=
  zugelassen.any (fun t => !istOrdentlich t)

/-- § 51 Abs 2 Z 37: Fällt der Besuch unter die Kurzzeitmobilität? `ects` ist die Summe, `imProgramm`: er findet im
    Rahmen von Erasmus+, einer „European Universities“-Allianz oder als Microcredential statt.
    * @key 20002128/p51/abs2/z37 -/
def kurzzeitmobilitaet (ects : Nat) (imProgramm : Bool) : Bool := decide (ects ≤ 15) && imProgramm

/-! ## Studienjahr (§ 52) -/

/-- § 52 Abs 1: In welchem Semester liegt der Tag? Winter vom 1. Oktober bis Ende Februar, Sommer vom 1. März bis
    30. September.
    * @key 20002128/p52/abs1/satz2 -/
def semesterArt (d : Datum) : Semesterart :=
  if 3 ≤ d.monat ∧ d.monat ≤ 9 then .sommer else .winter

/-- § 52 Abs 1 Satz 1: Kalenderjahr, in dem das Studienjahr des Tages begonnen hat (1. Oktober).
    * @key 20002128/p52/abs1/satz1 -/
def studienjahr (d : Datum) : Nat := if 10 ≤ d.monat then d.jahr else d.jahr - 1

/-! ## Aufbewahrung (§ 53) -/

/-- Angaben zu einer Prüfung; § 53 nennt sechs. -/
inductive Angabe where
  | bezeichnungOderThema
  | ects
  | beurteilung
  | pruefer
  | datum
  | nameUndMatrikelnummer
  | andere
  deriving DecidableEq, Repr

/-- § 53: Gehört die Angabe zu den Prüfungsdaten, die mindestens 80 Jahre aufzubewahren sind?
    * @key 20002128/p53/t1/satz1
    * @key 20002128/p53/z1
    * @key 20002128/p53/z2
    * @key 20002128/p53/z3
    * @key 20002128/p53/z4
    * @key 20002128/p53/z5
    * @key 20002128/p53/z6 -/
def aufzubewahren : Angabe → Bool
  | .andere => false
  | _ => true

/-- § 53: Darf die Angabe nach `jahre` vollendeten Jahren weg? Vor 80 Jahren nein, danach sagt § 53 nichts
    (andere Vorschriften, offen). Für andere Angaben ebenfalls offen. -/
def loeschbar (a : Angabe) (jahre : Nat) : Wertung :=
  if aufzubewahren a && decide (jahre < 80) then .nein else .offen

/-! ## Rechte und Pflichten (§ 59) -/

/-- Wo das Lehrangebot genutzt werden soll. -/
inductive Ort where
  /-- Universität der Zulassung, neben einem ordentlichen Studium. -/
  | eigeneUniversitaet
  /-- Andere Universität (nur nach Maßgabe des § 63 Abs 9). -/
  | andereUniversitaet
  /-- Gemeinsam eingerichtetes Studium mit einer Pädagogischen Hochschule, an dieser. -/
  | hochschuleImGemeinsamenStudium
  deriving DecidableEq, Repr

/-- § 59 Abs 1 Z 3: Darf das Lehrangebot genutzt werden? Ja, wenn neben einem ordentlichen Studium die
    Anmeldungsvoraussetzungen des Curriculums erfüllt sind; an einer anderen Universität nur, wenn § 63 Abs 9
    eingehalten ist (`abs9Erfuellt`), sonst offen.
    * @key 20002128/p59/abs1/z3 -/
def lehrangebotNutzbar (ort : Ort) (ordentlichesStudium voraussetzungen abs9Erfuellt : Bool) : Wertung :=
  if ordentlichesStudium && voraussetzungen && (ort != .andereUniversitaet || abs9Erfuellt) then .ja else .offen

/-- § 59 Abs 1 Z 12: Besteht Anspruch auf eine abweichende Prüfungsmethode? `behinderung`: nachgewiesen,
    `unmoeglich`: sie macht die vorgeschriebene Methode unmöglich, `inhaltGewahrt`: Inhalt und Anforderungen
    bleiben gewahrt.
    * @key 20002128/p59/abs1/z12 -/
def anspruchAbweichendeMethode (behinderung : Bool) (unmoeglich inhaltGewahrt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool behinderung) (Wertung.und unmoeglich inhaltGewahrt)

/-- Was für den Antrag auf eine bestimmte Prüferin oder einen bestimmten Prüfer gilt. -/
inductive Pruefersache where
  | mussEntsprechen
  /-- Nur nach Möglichkeit zu berücksichtigen. -/
  | nachMoeglichkeit
  deriving DecidableEq, Repr

/-- § 59 Abs 1 Z 13: Bei der zweiten Wiederholung einer Prüfung oder der Wiederholung eines gekennzeichneten
    Praktikums muss dem Antrag entsprochen werden, wenn die Person berechtigt ist und zur Universität der Zulassung
    oder zu einer am gemeinsamen Studium beteiligten Einrichtung gehört. Sonst nach Möglichkeit.
    * @key 20002128/p59/abs1/z13/satz1
    * @key 20002128/p59/abs1/z13/satz2
    * @key 20002128/p59/abs1/z13/satz3
    * @key 20002128/p59/abs1/z13/satz4 -/
def prueferantrag (wiederholung : Nat) (praktikumWiederholung berechtigt vonDerEinrichtung : Bool) : Pruefersache :=
  if (wiederholung == 2 || praktikumWiederholung) && berechtigt && vonDerEinrichtung then .mussEntsprechen
  else .nachMoeglichkeit

/-- § 59 Abs 1 Z 14, § 143 Abs 110: Ergebnis zur Freistellung wegen einer Milizübung. -/
inductive Freistellung where
  /-- Freistellung von Anwesenheitspflichten im erforderlichen Ausmaß. -/
  | imErforderlichenAusmass
  /-- Vor dem 29. Dezember 2026 gab es die Ziffer nicht. -/
  | zifferNochNichtInKraft
  /-- Nicht wehrpflichtig oder nicht herangezogen: Z 14 greift nicht. -/
  | nichtNachZ14
  deriving DecidableEq, Repr

/-- § 59 Abs 1 Z 14.
    * @key 20002128/p59/abs1/z14 -/
def milizFreistellung (tag : Datum) (wehrpflichtig herangezogen : Bool) : Freistellung :=
  if Datum.lt tag ⟨2026, 12, 29⟩ then .zifferNochNichtInKraft
  else if wehrpflichtig && herangezogen then .imErforderlichenAusmass
  else .nichtNachZ14

/-- Wissenschaftliche Arbeiten, von denen Pflichtexemplare abzuliefern sind. -/
inductive Arbeit where
  | diplomOderMaster
  | kuenstlerischeDiplomOderMaster
  | dissertation
  | kuenstlerischeDissertation
  deriving DecidableEq, Repr

/-- Empfänger der Pflichtexemplare. -/
inductive Empfaenger where
  | universitaetsbibliothek
  | nationalbibliothek
  deriving DecidableEq, Repr

/-- § 59 Abs 2 Z 5: Wohin ist anlässlich der Verleihung ein Exemplar (oder bei künstlerischen Arbeiten eine
    Dokumentation) abzuliefern? Dissertationen zusätzlich an die Österreichische Nationalbibliothek.
    * @key 20002128/p59/abs2/z5 -/
def ablieferung : Arbeit → List Empfaenger
  | .diplomOderMaster | .kuenstlerischeDiplomOderMaster => [.universitaetsbibliothek]
  | .dissertation | .kuenstlerischeDissertation => [.universitaetsbibliothek, .nationalbibliothek]

/-- § 59 Abs 3 Satz 1: Darf die oder der Studierende den besonderen Bedarf an Tageszeiten melden? Wer berufstätig
    ist oder Betreuungspflichten hat und deshalb nicht Vollzeit studiert, ja. Sonst sagt der Satz nichts. Schon
    beim Antrag auf Zulassung darf gemeldet werden (Satz 3).
    * @key 20002128/p59/abs3/satz1
    * @key 20002128/p59/abs3/satz3 -/
def bedarfsmeldung (berufstaetig betreuungspflichten vollzeit : Bool) : Wertung :=
  if (berufstaetig || betreuungspflichten) && !vollzeit then .ja else .offen

/-- § 59 Abs 5 Satz 2: Darf die Satzung für Entsendungen in Senats-Kollegialorgane nach § 25 Abs 8 Z 1 bis 3
    Kenntnisse in diesem Umfang verlangen? Höchstens 60 ECTS.
    * @key 20002128/p59/abs5 -/
def satzungsvorgabeZulaessig (ects : Nat) : Bool := decide (ects ≤ 60)

/-! ## Sätze und Beispiele -/

/-- **Ordentlich** ist ein Studium genau dann, wenn es kein Lehrgang, kein Besuch einzelner Lehrveranstaltungen
    und kein Gleichwertigkeitsstudium ist. -/
theorem ug_ordentlich_gdw (t : Studientyp) :
    istOrdentlich t = true ↔ t ≠ .universitaetslehrgang ∧ t ≠ .einzelneLehrveranstaltungen ∧ t ≠ .gleichwertigkeit := by
  cases t <;> simp [istOrdentlich]

example : istOrdentlicheStudierende [.universitaetslehrgang] = false ∧ istOrdentlicheStudierende [.master] = true ∧
    istAusserordentlicheStudierende [.master] = false ∧ istAusserordentlicheStudierende [.gleichwertigkeit] = true ∧
    anerkanntePostsekundaer 6 true true = true ∧ anerkanntePostsekundaer 5 true true = false ∧
    anerkanntePostsekundaer 6 false true = false ∧ anerkanntePostsekundaer 6 true false = false ∧
    kurzzeitmobilitaet 15 true = true ∧ kurzzeitmobilitaet 16 true = false ∧ kurzzeitmobilitaet 1 false = false := by
  decide

example : semesterArt ⟨2026, 9, 30⟩ = .sommer ∧ semesterArt ⟨2026, 10, 1⟩ = .winter ∧
    semesterArt ⟨2027, 2, 28⟩ = .winter ∧ semesterArt ⟨2027, 3, 1⟩ = .sommer ∧
    studienjahr ⟨2026, 10, 1⟩ = 2026 ∧ studienjahr ⟨2027, 9, 30⟩ = 2026 ∧ studienjahr ⟨2027, 10, 1⟩ = 2027 := by
  decide

example : loeschbar .beurteilung 79 = .nein ∧ loeschbar .beurteilung 80 = .offen ∧ loeschbar .andere 1 = .offen ∧
    loeschbar .nameUndMatrikelnummer 0 = .nein := by decide

/-- **Abweichende Prüfungsmethode:** Der Anspruch steht genau dann fest, wenn die Behinderung nachgewiesen ist, sie
    die vorgeschriebene Methode unmöglich macht und die andere Methode Inhalt und Anforderungen wahrt. -/
theorem abweichende_methode_gdw (b : Bool) (u i : Wertung) :
    anspruchAbweichendeMethode b u i = .ja ↔ b = true ∧ u = .ja ∧ i = .ja := by
  cases b <;> cases u <;> cases i <;> decide

example : anspruchAbweichendeMethode true .ja .nein = .nein ∧ anspruchAbweichendeMethode true .offen .ja = .offen ∧
    anspruchAbweichendeMethode false .ja .ja = .nein := by decide

/-- **Prüferwunsch:** Bei der zweiten Wiederholung muss dem Antrag auf eine berechtigte Prüferin oder einen
    berechtigten Prüfer der Universität entsprochen werden; bei der ersten oder dritten nur nach Möglichkeit. -/
theorem zweite_wiederholung_bindet :
    prueferantrag 2 false true true = .mussEntsprechen ∧ prueferantrag 1 false true true = .nachMoeglichkeit ∧
    prueferantrag 3 false true true = .nachMoeglichkeit ∧ prueferantrag 2 false false true = .nachMoeglichkeit ∧
    prueferantrag 2 false true false = .nachMoeglichkeit ∧ prueferantrag 1 true true true = .mussEntsprechen := by
  decide

/-- **Milizübung:** Die Freistellung gibt es ab dem 29. Dezember 2026, nicht davor. -/
theorem miliz_erst_ab_novelle :
    milizFreistellung ⟨2026, 12, 28⟩ true true = .zifferNochNichtInKraft ∧
    milizFreistellung ⟨2026, 12, 29⟩ true true = .imErforderlichenAusmass ∧
    milizFreistellung ⟨2027, 3, 2⟩ false true = .nichtNachZ14 ∧
    milizFreistellung ⟨2027, 3, 2⟩ true false = .nichtNachZ14 := by decide

example : lehrangebotNutzbar .eigeneUniversitaet true true false = .ja ∧
    lehrangebotNutzbar .andereUniversitaet true true false = .offen ∧
    lehrangebotNutzbar .andereUniversitaet true true true = .ja ∧
    lehrangebotNutzbar .hochschuleImGemeinsamenStudium true true false = .ja ∧
    lehrangebotNutzbar .eigeneUniversitaet false true false = .offen ∧
    lehrangebotNutzbar .eigeneUniversitaet true false false = .offen := by decide

example : ablieferung .diplomOderMaster = [.universitaetsbibliothek] ∧
    ablieferung .kuenstlerischeDiplomOderMaster = [.universitaetsbibliothek] ∧
    ablieferung .dissertation = [.universitaetsbibliothek, .nationalbibliothek] ∧
    ablieferung .kuenstlerischeDissertation = [.universitaetsbibliothek, .nationalbibliothek] ∧
    bedarfsmeldung true false false = .ja ∧ bedarfsmeldung false true false = .ja ∧
    bedarfsmeldung true true true = .offen ∧ bedarfsmeldung false false false = .offen ∧
    satzungsvorgabeZulaessig 60 = true ∧ satzungsvorgabeZulaessig 61 = false := by decide

end AustrianLawLean.UG.Studierende
