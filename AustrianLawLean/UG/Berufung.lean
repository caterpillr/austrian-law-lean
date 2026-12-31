import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Berufungsverfahren für Universitätsprofessorinnen und -professoren (§§ 98, 99, 99a UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 98 (`NOR40232382`), § 99 (`NOR40232383`), § 99a (`NOR40232384`).

Zitate:
* **§ 98 UG:**
  * § 98 Abs 1: „Die fachliche Widmung einer unbefristet oder länger als drei Jahre befristet zu besetzenden Stelle einer Universitätsprofessorin oder eines Universitätsprofessors ist im Entwicklungsplan festzulegen.“
  * § 98 Abs 2 Satz 1: „Jede Stelle ist vom Rektorat im In- und Ausland öffentlich auszuschreiben.“
  * § 98 Abs 2 Satz 2: „Bis zur Übermittlung der Bewerbungen an die Gutachterinnen und Gutachter gemäß Abs. 5 können in das Berufungsverfahren mit ihrer Zustimmung auch Wissenschafterinnen und Wissenschafter oder Künstlerinnen und Künstler, die sich nicht beworben haben, von der Berufungskommission oder von der Rektorin oder dem Rektor als Kandidatinnen und Kandidaten einbezogen werden.“
  * § 98 Abs 3 Satz 1: „Die im Senat vertretenen Universitätsprofessorinnen und Universitätsprofessoren haben auf Vorschlag der Universitätsprofessorinnen und Universitätsprofessoren des Fachbereichs mindestens zwei – davon mindestens eine externe oder einen externen – Gutachterinnen oder Gutachter zu bestellen.“
  * § 98 Abs 3 Satz 2: „Sie können diese Aufgabe aber auch an die Universitätsprofessorinnen und Universitätsprofessoren des Fachbereichs und des fachlich nahe stehenden Bereichs übertragen.“
  * § 98 Abs 3 Satz 3: „Die Rektorin oder der Rektor hat das Recht, eine weitere Gutachterin oder einen weiteren Gutachter zu bestellen.“
  * § 98 Abs 4 Satz 1: „Der Senat hat eine entscheidungsbevollmächtigte Berufungskommission einzusetzen.“
  * § 98 Abs 4 Satz 2: „Die Universitätsprofessorinnen und Universitätsprofessoren stellen mehr als die Hälfte der Mitglieder und die Studierenden mindestens ein Mitglied.“
  * § 98 Abs 4 Satz 3: „Der Berufungskommission können auch Angehörige anderer Universitäten oder postsekundärer Bildungseinrichtungen angehören.“
  * § 98 Abs 4a Satz 1: „Die Rektorin oder der Rektor kann mehrere Universitätsprofessorinnen und Universitätsprofessoren aus verschiedenen Fachbereichen oder Personen aus der Universitätsverwaltung mit der Begleitung von Berufungsverfahren beauftragen.“
  * § 98 Abs 4a Satz 2: „Jeweils eine oder einer dieser Universitätsprofessorinnen oder Universitätsprofessoren oder eine Person aus der Universitätsverwaltung (Berufungsbeauftragte oder Berufungsbeauftragter) ist berechtigt, in einem Berufungsverfahren der Berufungskommission als zusätzliches Mitglied ohne Stimmrecht anzugehören.“
  * § 98 Abs 4a Satz 3: „Die Berufungsbeauftragte oder der Berufungsbeauftragte erstellt einen Bericht über das Berufungsverfahren, der dem Besetzungsvorschlag der Berufungskommission an die Rektorin oder den Rektor anzuschließen ist.“
  * § 98 Abs 5 Satz 1: „Die Berufungskommission hat innerhalb eines Monats nach dem Ende der Bewerbungsfrist zu überprüfen, ob die vorliegenden Bewerbungen die Ausschreibungskriterien erfüllen und jene Bewerbungen, die die Ausschreibungskriterien offensichtlich nicht erfüllen, auszuscheiden.“
  * § 98 Abs 5 Satz 2: „Die übrigen Bewerbungen sind den Gutachterinnen und Gutachtern zu übermitteln, welche die Eignung der Bewerberinnen und Bewerber für die ausgeschriebene Stelle einer Universitätsprofessorin oder eines Universitätsprofessors zu beurteilen haben.“
  * § 98 Abs 6 Satz 1: „Die Rektorin oder der Rektor ist vor Weiterleitung darüber zu informieren, welche Bewerbungen an die Gutachterinnen und Gutachter weitergeleitet werden.“
  * § 98 Abs 6 Satz 2: „Sollte eine oder mehrere Bewerbungen nicht den Ausschreibungskriterien entsprechen, so ist die Berufungskommission darauf hinzuweisen.“
  * § 98 Abs 6 Satz 3: „Die Rektorin oder der Rektor hat allen geeigneten Kandidatinnen und Kandidaten Gelegenheit zu geben, sich in angemessener Weise zumindest dem Fachbereich und dem fachlich nahe stehenden Bereich zu präsentieren.“
  * § 98 Abs 7 Satz 1: „Die Berufungskommission erstellt innerhalb von sieben Monaten nach dem Ende der Bewerbungsfrist auf Grund der Gutachten und Stellungnahmen einen begründeten Besetzungsvorschlag, der die drei für die Besetzung der ausgeschriebenen Stelle am besten geeigneten Kandidatinnen und Kandidaten zu enthalten hat.“
  * § 98 Abs 7 Satz 2: „Ein Vorschlag mit weniger als drei Kandidatinnen und Kandidaten ist besonders zu begründen.“
  * § 98 Abs 8: „Die Rektorin oder der Rektor hat die Auswahlentscheidung aus dem Besetzungsvorschlag unter Berücksichtigung des Berichts der Berufungsbeauftragten oder des Berufungsbeauftragten zu treffen oder den Besetzungsvorschlag an die Berufungskommission zurückzuverweisen, wenn dieser nicht die am besten geeigneten Kandidatinnen und Kandidaten enthält.“
  * § 98 Abs 9 Satz 1: „Die Rektorin oder der Rektor hat ihre oder seine Auswahlentscheidung dem Arbeitskreis für Gleichbehandlungsfragen vor Aufnahme der Berufungsverhandlungen bekannt zu geben.“
  * § 98 Abs 9 Satz 2: „Der Arbeitskreis hat das Recht, innerhalb von drei Wochen Beschwerde zu erheben.“
  * § 98 Abs 9 Satz 3: „Über diese entscheidet die Schiedskommission mit Bescheid.“
  * § 98 Abs 10 Satz 1: „Weist die Schiedskommission die Beschwerde ab, kann die Rektorin oder der Rektor die Berufungsverhandlungen aufnehmen.“
  * § 98 Abs 10 Satz 2: „Gibt die Schiedskommission der Beschwerde statt, wird die Auswahlentscheidung unwirksam.“
  * § 98 Abs 10 Satz 3: „Eine neue Auswahlentscheidung ist unter Beachtung der von der Schiedskommission vertretenen Rechtsanschauung zu treffen.“
  * § 98 Abs 11: „Die Rektorin oder der Rektor führt die Berufungsverhandlungen und schließt mit der ausgewählten Kandidatin oder dem ausgewählten Kandidaten den Arbeitsvertrag.“
  * § 98 Abs 12 Satz 1: „Die Universitätsprofessorin oder der Universitätsprofessor erwirbt mit dem Abschluss des Arbeitsvertrages mit der Universität die Lehrbefugnis (venia docendi) für das Fach, für das sie oder er berufen ist.“
  * § 98 Abs 12 Satz 2: „Eine allenfalls früher erworbene Lehrbefugnis wird hievon nicht berührt.“
  * § 98 Abs 13: „Die Lehrbefugnis (venia docendi) einer Universitätsprofessorin oder eines Universitätsprofessors in einem zeitlich befristeten Arbeitsverhältnis erlischt mit dem Ende des Arbeitsverhältnisses.“
* **§ 99 UG:**
  * § 99 Abs 1 Satz 1: „Soll eine Universitätsprofessorin oder ein Universitätsprofessor für einen Zeitraum bis zu fünf Jahren aufgenommen werden, ist § 98 Abs. 1 und 3 bis 8 nicht anzuwenden.“
  * § 99 Abs 1 Satz 2: „Eine Verlängerung der Bestellung ist nur nach Durchführung eines Berufungsverfahrens gemäß § 98 zulässig.“
  * § 99 Abs 2: „Die Rektorin oder der Rektor hat die Kandidatin oder den Kandidaten für die zu besetzende Stelle auf Vorschlag oder nach Anhörung der Universitätsprofessorinnen und Universitätsprofessoren des fachlichen Bereichs der Universität auszuwählen, dem die Stelle zugeordnet ist.“
  * § 99 Abs 3 Satz 1: „Durch Verordnung des Rektorates, die der Genehmigung des Universitätsrats bedarf, kann einmalig eine Anzahl von Stellen für Universitätsprofessorinnen oder Universitätsprofessoren festgelegt werden, die für einen Zeitraum von bis zu sechs Jahren gewidmet sind und nur für Universitätsdozentinnen und Universitätsdozenten gemäß § 94 Abs. 2 Z 2 vorgesehen sind.“
  * § 99 Abs 3 Satz 2: „Die Anzahl darf bis zu 20 vH der Stellen gemäß § 122 Abs. 2 Z 4 umfassen.“
  * § 99 Abs 3 Satz 3: „§ 98 Abs. 1 bis 8 sind nicht anzuwenden.“
  * § 99 Abs 3 Satz 4: „Die Stellen sind im Mitteilungsblatt der Universität auszuschreiben.“
  * § 99 Abs 3 Satz 5: „Die Rektorin oder der Rektor hat die Stellen nach Durchführung eines Auswahlverfahrens, das internationalen kompetitiven Standards entspricht, zu besetzen.“
  * § 99 Abs 3 Satz 6: „Eine unbefristete Verlängerung der Bestellung durch die Rektorin oder den Rektor ist nur nach Durchführung einer Qualifikationsprüfung zulässig.“
  * § 99 Abs 3 Satz 7: „Inhalt der Qualifikationsprüfung ist die Qualität der wissenschaftlichen Leistungen sowie der Leistungen in der Lehre der letzten fünf Jahre.“
  * § 99 Abs 3 Satz 8: „Die Durchführung der Qualifikationsprüfung hat internationalen kompetitiven Standards zu entsprechen.“
  * § 99 Abs 3 Satz 9: „Der Antrag auf unbefristete Verlängerung kann nach dem vollendeten fünften Jahr gestellt werden.“
  * § 99 Abs 4 Satz 1: „Im Entwicklungsplan ist jeweils eine Anzahl von Stellen für Universitätsdozentinnen und Universitätsdozenten gemäß § 94 Abs. 2 Z 2 und für Assoziierte Professorinnen und Professoren festzulegen, die in jeweils einem vereinfachten Verfahren zu Universitätsprofessorinnen oder Universitätsprofessoren berufen werden können.“
  * § 99 Abs 4 Satz 2: „Auf diese Verfahren sind § 98 Abs. 1 bis 8 nicht anzuwenden.“
  * § 99 Abs 4 Satz 3: „Diese Stellen sind im Mitteilungsblatt der Universität auszuschreiben.“
  * § 99 Abs 4 Satz 4: „Die Rektorin oder der Rektor hat die Kandidatin oder den Kandidaten für die zu besetzende Stelle nach Anhörung der Universitätsprofessorinnen und Universitätsprofessoren des fachlichen Bereichs der Universität, dem die Stelle zugeordnet ist, sowie des Arbeitskreises für Gleichbehandlungsfragen auszuwählen.“
  * § 99 Abs 4 Satz 5: „Nähere Bestimmungen sind in der Satzung festzulegen.“
  * § 99 Abs 5 Satz 1: „Das Angebot des Abschlusses einer Qualifizierungsvereinbarung gemäß § 27 des gemäß § 108 Abs. 3 abgeschlossenen Kollektivvertrages, in der am 1. Oktober 2015 geltenden Fassung, setzt die Durchführung eines internationalen kompetitiven Standards entsprechenden Auswahlverfahrens voraus, insbesondere ist die Stelle international auszuschreiben.“
  * § 99 Abs 5 Satz 2: „Zum Ergebnis des Auswahlverfahrens sind die Universitätsprofessorinnen und Universitätsprofessoren des betreffenden Fachbereichs anzuhören.“
  * § 99 Abs 5 Satz 3: „Der Aspekt der Gleichstellung der Geschlechter ist entsprechend zu berücksichtigen.“
  * § 99 Abs 5 Satz 4: „§ 42 ist anzuwenden.“
  * § 99 Abs 6: „Jene Personen, die ein Auswahlverfahren gemäß Abs. 5 durchlaufen und die Qualifikation gemäß § 27 Abs. 5 des gemäß § 108 Abs. 3 abgeschlossenen Kollektivvertrages in der am 1. Oktober 2015 geltenden Fassung entsprechend der getroffenen Vereinbarung erreicht haben (Assoziierte Professorinnen und Professoren), gehören dem wissenschaftlichen und künstlerischen Universitätspersonal gemäß § 94 Abs. 2 Z 1 an.“
  * § 99 Abs 7 Satz 1: „Die gemäß Abs. 4 und 5 durchgeführten Verfahren sind im Abstand von fünf Jahren einer Evaluierung zu unterziehen.“
  * § 99 Abs 7 Satz 2: „Diese Evaluierung ist durch die Bundesministerin oder den Bundesminister zu veranlassen.“
* **§ 99a UG:**
  * § 99a Abs 1: „Im Entwicklungsplan kann eine Anzahl von höchstens 5 vH der Stellen für Universitätsprofessorinnen und Universitätsprofessoren gemäß § 98 ohne fachliche Widmung festgelegt werden, die im internationalen Wettbewerb um die besten Wissenschaftlerinnen und Wissenschaftler sowie Künstlerinnen und Künstler zwecks proaktiver Gewinnung wissenschaftlich bzw. künstlerisch herausragender Persönlichkeiten besetzt werden können.“
  * § 99a Abs 2 Satz 1: „§ 98 Abs. 1 bis 8 ist nicht anzuwenden.“
  * § 99a Abs 2 Satz 2: „Die Rektorin oder der Rektor hat mit der Kandidatin oder dem Kandidaten für die zu besetzende Stelle nach Anhörung der Universitätsprofessorinnen und Universitätsprofessoren des fachlichen Bereichs, dem die Stelle zugeordnet wird, Berufungsverhandlungen zu führen und einen zunächst auf höchstens fünf Jahre befristeten Arbeitsvertrag abzuschließen.“
  * § 99a Abs 2 Satz 3: „In sachlich gerechtfertigten Fällen kann auch sofort ein unbefristeter Arbeitsvertrag abgeschlossen werden.“
  * § 99a Abs 2 Satz 4: „Nähere Bestimmungen über die Besetzungen gemäß Abs. 1 und die Voraussetzungen für die Anhörung der Universitätsprofessorinnen und Universitätsprofessoren sind in der Satzung festzulegen.“
  * § 99a Abs 3 Satz 1: „Wurde ein befristeter Arbeitsvertrag abgeschlossen, so ist eine unbefristete Verlängerung durch die Rektorin oder den Rektor nur nach Durchführung einer Qualifikationsprüfung zulässig.“
  * § 99a Abs 3 Satz 2: „Inhalt der Qualifikationsprüfung ist die Qualität der wissenschaftlichen, wissenschaftlich-künstlerischen oder künstlerischen Leistungen, der Leistungen in der Lehre sowie der sonstigen Tätigkeiten.“
  * § 99a Abs 3 Satz 3: „Die Durchführung der Qualifikationsprüfung hat internationalen Standards zu entsprechen, wobei die näheren Bestimmungen dafür in der Satzung festzulegen sind.“
  * § 99a Abs 3 Satz 4: „Der Antrag auf unbefristete Verlängerung kann nach dem vollendeten vierten Jahr gestellt werden.“
  * § 99a Abs 3 Satz 5: „Der Arbeitskreis für Gleichbehandlungsfragen ist in das Verfahren einzubeziehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 98 Abs 4a bis 9, § 99 Abs 5 und § 99a in der heutigen Fassung seit 1. Oktober 2021 (§ 143 Abs 61); § 143 Abs 105 lässt für Personen mit Forschungsmittelpunkt in den USA vom 1. Juli 2025 bis 30. September 2026 Abweichungen zu (bei `stellenOhneWidmung` gerechnet). Die Funktionen mit Tag zu § 98 Abs 5, 7 und 9 rechnen ab 1. Oktober 2021.

## Rechtsprechung

Abgefragt am 31. Dezember 2026, Justiz, mit der Norm (erste zehn Treffer je Paragraf): § 98 (1 Treffer), § 99 (1 Treffer), § 99a (0 Treffer). VwGH und VfGH mit `UniversitätsG 2002 §98`, `§99` und `§99a` abgefragt; von den folgenden VwGH-Entscheidungen ist der Rechtssatz gelesen. VfGH zu § 98 (B803/2013 zur Frauenquote gehört zu §§ 42, 43; KI1/2017, KI3/2018, A22/2021 zu Zuständigkeit und Staatshaftung) trägt keine der Funktionen.

* OGH **RS0128623** (`ECLI:AT:OGH0002:2013:RS0128623`, 9ObA121/12b, im Volltext gelesen): »Die im öffentlichen Interesse gelegene Einsetzung der Berufungskommission durch den Senat iSd § 98 Abs 4 UG 2002 kann nicht als privatrechtliche Entscheidung der Universität angesehen werden.« Die ordentlichen Gerichte prüfen die Befangenheit der Kommission nicht.
* VwGH 14. 6. 2012, 2008/10/0093: Keine Bindung an die Reihung des Vorschlags, aber die Verpflichtung, die am besten geeignete Person zu wählen; bessere Eignung kann den Vorwurf der Geschlechtsdiskriminierung entkräften.
* VwGH Ro 2014/10/0038: Das gilt auch für die Aufnahme in den Besetzungsvorschlag.
* VwGH 12. 12. 2022, Ro 2021/10/0009: Für Auskunft über den Inhalt der Gutachten ist die Rektorin oder der Rektor zuständig.
* OGH **RS0130541** (`ECLI:AT:OGH0002:2015:RS0130541`, 1Ob194/15h): Keine Pflicht, eine Stelle nach § 99 Abs 3 überhaupt oder bis zu einem Zeitpunkt auszuschreiben (nur der Rechtssatz gelesen).

## Spannungen

Keine belegte Spannung.

## Befunde

* **Außerhalb des Vorschlags darf die Rektorin oder der Rektor nicht auswählen (`uni_dreiervorschlag`).**

## Annahmen

* Fristen ab Ende der Bewerbungsfrist bzw. Bekanntgabe; am Wochenende beide Lesarten.
* Rechte abgelehnter Bewerberinnen und Bewerber: Nach § 44 gilt das B-GlBG (Schadenersatz). Ansprüche und Fristen daraus sind hier nicht gerechnet.
* „Kann“ und Verfahrensschritte ohne Folge sind nicht gerechnet.

## Nicht modelliert

* @nicht-modelliert 20002128/p98/abs2/satz1: Ausschreibung im In- und Ausland, Pflicht ohne Rechtsfolge; die Ausschreibungsfrist steht in § 107.
* @nicht-modelliert 20002128/p98/abs3/satz2: Übertragung der Bestellung („kann“).
* @nicht-modelliert 20002128/p98/abs3/satz3: Recht der Rektorin auf ein weiteres Gutachten.
* @nicht-modelliert 20002128/p98/abs4/satz1: Einsetzung der Kommission (Organisation).
* @nicht-modelliert 20002128/p98/abs4/satz3: Auch Angehörige anderer Einrichtungen möglich.
* @nicht-modelliert 20002128/p98/abs4a: Berufungsbeauftragte ohne Stimmrecht (Organisation).
* @nicht-modelliert 20002128/p98/abs5/satz2: Weiterleitung an die Gutachter.
* @nicht-modelliert 20002128/p98/abs6: Information der Rektorin und Präsentation der Kandidaten ohne Rechtsfolge.
* @nicht-modelliert 20002128/p98/abs9/satz1: Bekanntgabe an den Arbeitskreis (Tag ist Eingabe).
* @nicht-modelliert 20002128/p98/abs9/satz3: Entscheidung durch Bescheid der Schiedskommission.
* @nicht-modelliert 20002128/p98/abs10/satz3: Neue Auswahl unter Beachtung der Rechtsansicht.
* @nicht-modelliert 20002128/p98/abs11: Vertragsabschluss durch die Rektorin.
* @nicht-modelliert 20002128/p98/abs12/satz2: Frühere Lehrbefugnis bleibt unberührt.
* @nicht-modelliert 20002128/p99/abs2: Auswahl nach Anhörung des Fachbereichs (Verfahrensschritt).
* @nicht-modelliert 20002128/p99/abs3/satz1: Einmalige Festlegung der Dozentenstellen durch Verordnung.
* @nicht-modelliert 20002128/p99/abs3/satz3: Ausschluss des § 98 (Verweis).
* @nicht-modelliert 20002128/p99/abs3/satz4: Ausschreibung im Mitteilungsblatt.
* @nicht-modelliert 20002128/p99/abs3/satz5: Auswahlverfahren nach internationalen Standards, unbestimmt.
* @nicht-modelliert 20002128/p99/abs3/satz7: Inhalt der Qualifikationsprüfung.
* @nicht-modelliert 20002128/p99/abs3/satz8: Maßstab der Qualifikationsprüfung.
* @nicht-modelliert 20002128/p99/abs4: Vereinfachtes Verfahren für Dozentinnen und assoziierte Professuren: Festlegung im Entwicklungsplan, Ausschreibung und Anhörungen; keine Schwellen.
* @nicht-modelliert 20002128/p99/abs5/satz2: Anhörung.
* @nicht-modelliert 20002128/p99/abs5/satz3: Berücksichtigung der Gleichstellung.
* @nicht-modelliert 20002128/p99/abs5/satz4: Verweis auf § 42.
* @nicht-modelliert 20002128/p99/abs7: Evaluierung der Verfahren.
* @nicht-modelliert 20002128/p99a/abs2/satz1: Ausschluss des § 98 (Verweis).
* @nicht-modelliert 20002128/p99a/abs2/satz4: Näheres in der Satzung.
* @nicht-modelliert 20002128/p99a/abs3/satz2: Inhalt der Qualifikationsprüfung.
* @nicht-modelliert 20002128/p99a/abs3/satz3: Maßstab in der Satzung.
* @nicht-modelliert 20002128/p99a/abs3/satz5: Einbeziehung des Arbeitskreises.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 98–99a UG: Berufung, Fristen, Dreiervorschlag, abgekürzte Verfahren; OGH RS0128623, RS0130541 | `uni_berufung_fristen`, `uni_dreiervorschlag`, `uni_verkuerzte_berufung`, `uni_berufung_99a`

set_option autoImplicit false

namespace AustrianLawLean.UG.Berufung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 143 Abs 61: § 98 Abs 4a bis 9 und § 99a in der heutigen Fassung seit 1. Oktober 2021. -/
def ab : Datum := ⟨2021, 10, 1⟩

/-- § 98 (die Funktionen zu § 98 gelten für dieses Verfahren; § 99 Abs 1, 3, 4 und § 99a schließen Teile aus).
    § 98 Abs 1: Die fachliche Widmung einer unbefristet oder länger als drei Jahre befristet zu besetzenden Stelle ist im
    Entwicklungsplan festzulegen. `monate = none`: unbefristet.
    * @key 20002128/p98/abs1 -/
def imEntwicklungsplanFestzulegen (monate : Option Nat) : Bool :=
  match monate with
  | none => true
  | some m => decide (36 < m)

/-- § 98 Abs 2 Satz 2: Wer sich nicht beworben hat, kann mit Zustimmung bis zur Übermittlung der Bewerbungen an die
    Gutachterinnen und Gutachter einbezogen werden. Ohne Zustimmung oder nach der Übermittlung trägt dieser Satz die
    Einbeziehung nicht (`nein`). `ja` heißt: zulässig, nicht: geschuldet. `uebermittelt`: Die Bewerbungen sind schon
    übermittelt.
    * @key 20002128/p98/abs2/satz2 -/
def einbeziehbar (zustimmung uebermittelt : Bool) : Wertung := if zustimmung && !uebermittelt then .ja else .nein

/-- § 98 Abs 3 Satz 1: mindestens zwei Gutachterinnen oder Gutachter, davon mindestens ein externer.
    * @key 20002128/p98/abs3/satz1 -/
def gutachterGenug (anzahl extern : Nat) : Bool := decide (2 ≤ anzahl) && decide (1 ≤ extern) && decide (extern ≤ anzahl)

/-- § 98 Abs 4 Satz 2 und § 103 Abs 7 Satz 2: Professorinnen und Professoren haben mehr als die Hälfte der Mitglieder,
    Studierende mindestens einen Sitz.
    * @key 20002128/p98/abs4/satz2
    * @key 20002128/p103/abs7/satz2 -/
def kommissionRichtig (mitglieder professoren studierende : Nat) : Bool :=
  decide (mitglieder < 2 * professoren) && decide (1 ≤ studierende) && decide (professoren + studierende ≤ mitglieder)

/-- § 98 Abs 5 Satz 1: Die Kommission prüft die Bewerbungen innerhalb eines Monats nach Ende der Bewerbungsfrist auf die
    Ausschreibungskriterien.
    * @key 20002128/p98/abs5/satz1 -/
def vorpruefungRechtzeitig (bewerbungsende tag : Datum) : Wertung :=
  if !ab.le bewerbungsende || tag.lt bewerbungsende then .offen
  else rechtzeitigMitOderOhneVerschiebung (bewerbungsende.plusMonate 1) tag

/-- § 98 Abs 5 Satz 1: Die Kommission hat Bewerbungen auszuscheiden, die die Ausschreibungskriterien nicht erfüllen und
    bei denen das offensichtlich ist. `kriterienNichtErfuellt`, `offensichtlich`.
    * @key 20002128/p98/abs5/satz1 -/
def auszuscheiden (kriterienNichtErfuellt offensichtlich : Wertung) : Wertung := und kriterienNichtErfuellt offensichtlich

/-- § 98 Abs 7 Satz 1: begründeter Dreiervorschlag innerhalb von sieben Monaten nach Ende der Bewerbungsfrist.
    * @key 20002128/p98/abs7/satz1 -/
def vorschlagRechtzeitig (bewerbungsende tag : Datum) : Wertung :=
  if !ab.le bewerbungsende || tag.lt bewerbungsende then .offen
  else rechtzeitigMitOderOhneVerschiebung (bewerbungsende.plusMonate 7) tag

/-- § 98 Abs 7: Ein Vorschlag mit drei Kandidaten ist der Regelfall; mit weniger braucht er eine besondere Begründung.
    Ein Vorschlag ohne Kandidaten ist nicht geregelt.
    * @key 20002128/p98/abs7/satz2 -/
def vorschlagOrdnungsgemaess (kandidaten : Nat) (besondereBegruendung : Bool) : Wertung :=
  if kandidaten == 3 then .ja
  else if kandidaten == 0 || decide (3 < kandidaten) then .offen
  else ofBool besondereBegruendung

/-- Wie die Rektorin oder der Rektor mit dem Vorschlag umgeht. -/
inductive Auswahl where
  /-- Jemand aus dem Vorschlag. -/
  | ausVorschlag
  /-- Jemand, der nicht im Vorschlag steht. -/
  | ausserhalb
  /-- Zurückverweisung an die Kommission. -/
  | zurueckverweisen
  deriving DecidableEq, Repr

/-- § 98 Abs 8: Auswahl aus dem Vorschlag, oder Zurückverweisung, wenn er nicht die am besten Geeigneten enthält.
    Die Reihung bindet nicht, gewählt wird die am besten geeignete Person (VwGH 2008/10/0093).
    * @key 20002128/p98/abs8 -/
def auswahlZulaessig (a : Auswahl) (vorschlagEnthaeltBeste : Wertung) : Wertung :=
  match a with
  | .ausVorschlag => .offen
  | .ausserhalb => .nein
  | .zurueckverweisen => vorschlagEnthaeltBeste.nicht

/-- § 98 Abs 9 Satz 2: Der Arbeitskreis kann gegen die Auswahlentscheidung binnen drei Wochen Beschwerde erheben.
    * @key 20002128/p98/abs9/satz2 -/
def arbeitskreisBeschwerdeRechtzeitig (bekanntgabe tag : Datum) : Wertung :=
  if !ab.le bekanntgabe || tag.lt bekanntgabe then .offen
  else rechtzeitigMitOderOhneVerschiebung (bekanntgabe.plusTage 21) tag

/-- Stand des Verfahrens vor der Schiedskommission. -/
inductive Entscheid where
  /-- Keine Beschwerde erhoben. -/
  | keine
  | anhaengig
  | abgewiesen
  | stattgegeben
  deriving DecidableEq, Repr

/-- § 98 Abs 10: Darf die Rektorin oder der Rektor die Berufungsverhandlungen aufnehmen? Nach Abweisung ja, nach Stattgeben
    ist die Auswahl unwirksam. Ohne Beschwerde oder während des Verfahrens sagt Abs 10 nichts (Vollzugssperre: § 42 Abs 9).
    * @key 20002128/p98/abs10/satz1
    * @key 20002128/p98/abs10/satz2 -/
def verhandlungenAufnehmen : Entscheid → Wertung
  | .abgewiesen => .ja
  | .stattgegeben => .nein
  | .keine | .anhaengig => .offen

/-- § 98 Abs 12 und 13: Lehrbefugnis für das Berufungsfach mit Abschluss des Arbeitsvertrags; bei befristetem Verhältnis
    erlischt sie mit dessen Ende. `vertrag`: Abschluss, `ende`: Ende bei Befristung.
    * @key 20002128/p98/abs12/satz1
    * @key 20002128/p98/abs13 -/
def lehrbefugnisProfessur (vertrag : Datum) (ende : Option Datum) (tag : Datum) : Wertung :=
  if tag.lt vertrag then .offen
  else match ende with
    | none => .ja
    | some e => if e.lt tag then .nein else .ja

/-- § 99 Abs 1: Für eine Aufnahme bis zu fünf Jahren gelten § 98 Abs 1 und 3 bis 8 nicht. Länger: dafür sagt Abs 1 nichts.
    * @key 20002128/p99/abs1/satz1 -/
def abgekuerztesVerfahren (monate : Nat) : Wertung := if decide (monate ≤ 60) then .ja else .offen

/-- § 99 Abs 1 Satz 2: Verlängern darf man nur nach einem Berufungsverfahren nach § 98.
    * @key 20002128/p99/abs1/satz2 -/
def verlaengerungOhne98Unzulaessig (verfahren98Durchgefuehrt : Bool) : Wertung := if verfahren98Durchgefuehrt then .offen else .ja

/-- § 99 Abs 3 Satz 2 und 6: höchstens 20 vH der Stellen nach § 122 Abs 2 Z 4 als Dozentenstellen; unbefristet nur nach
    Qualifikationsprüfung. `anzahl`: Stellen der Verordnung, `bezug`: Stellen nach § 122 Abs 2 Z 4.
    * @key 20002128/p99/abs3/satz2 -/
def dozentenstellenImRahmen (anzahl bezug : Nat) : Bool := decide (5 * anzahl ≤ bezug)

/-- § 99 Abs 3 Satz 6 und 9: Antrag auf unbefristete Verlängerung nach dem vollendeten fünften Jahr, Verlängerung nur nach
    Qualifikationsprüfung. `jahre`: vollendete Jahre der Bestellung.
    * @key 20002128/p99/abs3/satz6
    * @key 20002128/p99/abs3/satz9 -/
def antragUnbefristetMoeglich (jahre : Nat) : Wertung := if decide (5 ≤ jahre) then .ja else .nein

/-- § 99 Abs 5: Eine Qualifizierungsvereinbarung setzt ein Auswahlverfahren nach internationalen Standards voraus,
    insbesondere mit internationaler Ausschreibung.
    * @key 20002128/p99/abs5/satz1 -/
def qualifizierungsangebot (standards internationalAusgeschrieben : Wertung) : Wertung :=
  if standards == .nein || internationalAusgeschrieben == .nein then .nein else .offen

/-- § 99 Abs 6: Wer das Auswahlverfahren durchlaufen und die Qualifikation erreicht hat, gehört als assoziierte
    Professorin oder assoziierter Professor zu den Universitätsprofessoren.
    * @key 20002128/p99/abs6 -/
def assoziierteProfessur (auswahlverfahren qualifikationErreicht : Wertung) : Wertung := und auswahlverfahren qualifikationErreicht

/-- § 99a Abs 1 und § 143 Abs 105: Stellen ohne fachliche Widmung höchstens 5 vH; für Personen mit Forschungsmittelpunkt in
    den USA vom 1. Juli 2025 bis 30. September 2026 bis 10 vH. Rechnet ab dem 1. Oktober 2021.
    * @key 20002128/p99a/abs1 -/
def stellenOhneWidmung (tag : Datum) (usaPersonengruppe : Bool) (stellen professurstellen : Nat) : Wertung :=
  if !ab.le tag then .offen
  else
    let usa := usaPersonengruppe && (⟨2025, 7, 1⟩ : Datum).le tag && tag.le ⟨2026, 9, 30⟩
    ofBool (decide (stellen * (if usa then 10 else 20) ≤ professurstellen))

/-- § 99a Abs 2 Satz 2 und 3: zunächst höchstens fünf Jahre befristet; sofort unbefristet nur sachlich gerechtfertigt.
    * @key 20002128/p99a/abs2/satz2
    * @key 20002128/p99a/abs2/satz3 -/
def erstvertrag99a (monate : Option Nat) (sachlichGerechtfertigt : Wertung) : Wertung :=
  match monate with
  | some m => ofBool (decide (m ≤ 60))
  | none => sachlichGerechtfertigt

/-- § 99a Abs 3: unbefristete Verlängerung nur nach Qualifikationsprüfung, Antrag nach dem vollendeten vierten Jahr.
    * @key 20002128/p99a/abs3/satz1
    * @key 20002128/p99a/abs3/satz4 -/
def antrag99aMoeglich (jahre : Nat) : Wertung := if decide (4 ≤ jahre) then .ja else .nein

/-- **Entwicklungsplan und Verfahren.** -/
theorem uni_berufung_vorbereitung :
    imEntwicklungsplanFestzulegen none = true ∧ imEntwicklungsplanFestzulegen (some 37) = true ∧ imEntwicklungsplanFestzulegen (some 36) = false ∧
    einbeziehbar true false = .ja ∧ einbeziehbar false false = .nein ∧ einbeziehbar true true = .nein ∧
    gutachterGenug 2 1 = true ∧ gutachterGenug 1 1 = false ∧ gutachterGenug 2 0 = false ∧ gutachterGenug 2 3 = false ∧
    kommissionRichtig 7 4 1 = true ∧ kommissionRichtig 8 4 1 = false ∧ kommissionRichtig 7 4 0 = false ∧ kommissionRichtig 4 3 2 = false := by decide

/-- **Fristen der Berufungskommission.** -/
theorem uni_berufung_fristen :
    vorpruefungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧ vorpruefungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein ∧
    vorpruefungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen ∧
    vorschlagRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 10, 1⟩ = .ja ∧ vorschlagRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 10, 4⟩ = .nein ∧
    vorschlagRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen ∧
    arbeitskreisBeschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .ja ∧ arbeitskreisBeschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = .nein ∧
    arbeitskreisBeschwerdeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen ∧
    auszuscheiden .ja .ja = .ja ∧ auszuscheiden .ja .nein = .nein ∧ auszuscheiden .nein .ja = .nein ∧
    auszuscheiden .offen .ja = .offen ∧ auszuscheiden .ja .offen = .offen := by decide +kernel

/-- **Dreiervorschlag und Auswahl.** -/
theorem uni_dreiervorschlag :
    vorschlagOrdnungsgemaess 3 false = .ja ∧ vorschlagOrdnungsgemaess 2 false = .nein ∧ vorschlagOrdnungsgemaess 2 true = .ja ∧
    vorschlagOrdnungsgemaess 1 true = .ja ∧ vorschlagOrdnungsgemaess 0 true = .offen ∧ vorschlagOrdnungsgemaess 4 true = .offen ∧
    auswahlZulaessig .ausserhalb .ja = .nein ∧ auswahlZulaessig .ausVorschlag .ja = .offen ∧
    auswahlZulaessig .zurueckverweisen .nein = .ja ∧ auswahlZulaessig .zurueckverweisen .ja = .nein ∧
    verhandlungenAufnehmen .abgewiesen = .ja ∧ verhandlungenAufnehmen .stattgegeben = .nein ∧ verhandlungenAufnehmen .anhaengig = .offen ∧
    verhandlungenAufnehmen .keine = .offen := by decide

/-- **Lehrbefugnis der Professur** endet bei befristetem Vertrag mit dem Verhältnis. -/
theorem uni_professur_lehrbefugnis :
    lehrbefugnisProfessur ⟨2027, 3, 1⟩ none ⟨2040, 1, 1⟩ = .ja ∧ lehrbefugnisProfessur ⟨2027, 3, 1⟩ none ⟨2027, 2, 1⟩ = .offen ∧
    lehrbefugnisProfessur ⟨2027, 3, 1⟩ (some ⟨2030, 2, 28⟩) ⟨2030, 2, 28⟩ = .ja ∧
    lehrbefugnisProfessur ⟨2027, 3, 1⟩ (some ⟨2030, 2, 28⟩) ⟨2030, 3, 1⟩ = .nein := by decide

/-- **Verkürzte Verfahren.** -/
theorem uni_verkuerzte_berufung :
    abgekuerztesVerfahren 60 = .ja ∧ abgekuerztesVerfahren 61 = .offen ∧
    verlaengerungOhne98Unzulaessig false = .ja ∧ verlaengerungOhne98Unzulaessig true = .offen ∧
    dozentenstellenImRahmen 20 100 = true ∧ dozentenstellenImRahmen 21 100 = false ∧
    antragUnbefristetMoeglich 5 = .ja ∧ antragUnbefristetMoeglich 4 = .nein ∧
    qualifizierungsangebot .nein .ja = .nein ∧ qualifizierungsangebot .ja .nein = .nein ∧ qualifizierungsangebot .ja .ja = .offen ∧
    assoziierteProfessur .ja .ja = .ja ∧ assoziierteProfessur .ja .nein = .nein ∧ assoziierteProfessur .nein .ja = .nein := by decide

/-- **§ 99a:** 5 vH, befristet höchstens fünf Jahre, Antrag nach vier Jahren. -/
theorem uni_berufung_99a :
    stellenOhneWidmung ⟨2027, 1, 1⟩ false 5 100 = .ja ∧ stellenOhneWidmung ⟨2027, 1, 1⟩ false 6 100 = .nein ∧
    stellenOhneWidmung ⟨2027, 1, 1⟩ true 10 100 = .nein ∧ stellenOhneWidmung ⟨2026, 9, 30⟩ true 10 100 = .ja ∧
    stellenOhneWidmung ⟨2026, 9, 30⟩ true 11 100 = .nein ∧ stellenOhneWidmung ⟨2025, 6, 30⟩ true 10 100 = .nein ∧
    stellenOhneWidmung ⟨2025, 7, 1⟩ true 10 100 = .ja ∧ stellenOhneWidmung ⟨2026, 10, 1⟩ true 10 100 = .nein ∧
    stellenOhneWidmung ⟨2021, 9, 30⟩ false 1 100 = .offen ∧
    erstvertrag99a (some 60) .nein = .ja ∧ erstvertrag99a (some 61) .ja = .nein ∧ erstvertrag99a none .ja = .ja ∧ erstvertrag99a none .nein = .nein ∧
    antrag99aMoeglich 4 = .ja ∧ antrag99aMoeglich 3 = .nein := by decide +kernel

/-- **Vor dem 1. Oktober 2021** rechnen die Fristen nach § 98 Abs 5, 7 und 9 nicht. -/
theorem uni_berufung_fristen_vor_2021 :
    vorpruefungRechtzeitig ⟨2021, 9, 30⟩ ⟨2021, 10, 4⟩ = .offen ∧ vorpruefungRechtzeitig ⟨2021, 10, 1⟩ ⟨2021, 10, 4⟩ = .ja ∧
    vorschlagRechtzeitig ⟨2021, 9, 30⟩ ⟨2021, 10, 4⟩ = .offen ∧ vorschlagRechtzeitig ⟨2021, 10, 1⟩ ⟨2021, 10, 4⟩ = .ja ∧
    arbeitskreisBeschwerdeRechtzeitig ⟨2021, 9, 30⟩ ⟨2021, 10, 4⟩ = .offen ∧
    arbeitskreisBeschwerdeRechtzeitig ⟨2021, 10, 1⟩ ⟨2021, 10, 4⟩ = .ja := by decide +kernel

/-- **Grenzen:** alle Gutachter extern; Kommission ohne weitere Mitglieder; Stichtag; 19 Professuren tragen keine
    Stelle. -/
theorem uni_berufung_grenzen :
    gutachterGenug 2 2 = true ∧ kommissionRichtig 5 4 1 = true ∧ stellenOhneWidmung ⟨2021, 10, 1⟩ false 5 100 = .ja ∧
    stellenOhneWidmung ⟨2027, 1, 1⟩ false 1 19 = .nein := by decide +kernel

end AustrianLawLean.UG.Berufung
