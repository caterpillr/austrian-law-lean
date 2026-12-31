import AustrianLawLean.UG.Kollegialorgane

/-!
# Senat: Größe, Sitze, Wahl, Beschlüsse, Kollegialorgane, Rektorswahl (§ 25 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 25 (`NOR40282507`).

Zitate:
* **§ 25 UG:**
  * § 25 Abs 1 Z 2: „Zustimmung zu dem vom Rektorat erstellten Entwurf des Entwicklungsplans innerhalb von zwei Monaten; stimmt der Senat nicht fristgerecht zu, ist der Entwicklungsplan dennoch an den Universitätsrat weiterzuleiten;“
  * § 25 Abs 1 Z 3: „Zustimmung zu dem vom Rektorat beschlossenen Entwurf des Organisationsplans innerhalb von zwei Monaten; stimmt der Senat nicht fristgerecht zu, ist der Organisationsplan dennoch an den Universitätsrat weiterzuleiten;“
  * § 25 Abs 1 Z 5 Satz 1: „Zustimmung zur Ausschreibung für die Funktion der Rektorin oder des Rektors innerhalb von zwei Wochen ab Vorlage durch den Universitätsrat; verweigert der Senat innerhalb von zwei Wochen die Zustimmung, hat der Universitätsrat unverzüglich einen neuen Ausschreibungstext vorzulegen; stimmt der Senat neuerlich fristgerecht nicht zu, so geht die Zuständigkeit zur Ausschreibung auf die Bundesministerin oder den Bundesminister über.“
  * § 25 Abs 1 Z 5 Satz 2: „Trifft der Senat innerhalb von zwei Wochen keine Entscheidung, ist die Ausschreibung dennoch durchzuführen;“
  * § 25 Abs 1 Z 5a Satz 1: „Erstellung eines Dreiervorschlages an den Universitätsrat für die Wahl der Rektorin oder des Rektors unter Berücksichtigung des Vorschlages der Findungskommission innerhalb von längstens vier Wochen ab Vorlage des Vorschlages.“
  * § 25 Abs 1 Z 5a Satz 2: „Weicht der Senat vom Vorschlag der Findungskommission ab, hat er dem Dreiervorschlag an den Universitätsrat eine schriftliche Begründung für seine Entscheidung anzuschließen.“
  * § 25 Abs 2 Satz 1: „Der Senat besteht aus achtzehn oder sechsundzwanzig Mitgliedern.“
  * § 25 Abs 2 Satz 2: „Über eine Änderung der Größe des Senats entscheidet der Senat mit Zweidrittelmehrheit.“
  * § 25 Abs 3: „Dem Senat gehören Vertreterinnen und Vertreter der Universitätsprofessorinnen und Universitätsprofessoren, einschließlich der Leiterinnen und Leiter von Organisationseinheiten mit Forschungs- und Lehraufgaben oder Aufgaben der Entwicklung und Erschließung der Künste und der Lehre der Kunst, die keine Universitätsprofessorinnen und Universitätsprofessoren sind, der im § 94 Abs. 2 Z 2 und Z 3 genannten Gruppen, des allgemeinen Universitätspersonals und der Studierenden an.“
  * § 25 Abs 3a Satz 1: „Die Anzahl der Vertreterinnen und Vertreter dieser Gruppen ist folgendermaßen festgelegt:“
  * § 25 Abs 3a Z 1 Satz 1: „gehören dem Senat achtzehn Mitglieder an:“
  * § 25 Abs 3a Z 1 Strich 1: „Neun Vertreterinnen und Vertreter der Universitätsprofessorinnen und Universitätsprofessoren einschließlich der Leiterinnen und Leiter von Organisationseinheiten mit Forschungs- und Lehraufgaben oder Aufgaben der Entwicklung und Erschließung der Künste und der Lehre der Kunst, die keine Universitätsprofessorinnen und Universitätsprofessoren sind;“
  * § 25 Abs 3a Z 1 Strich 2: „Vier Vertreterinnen und Vertreter der Gruppe der Universitätsdozentinnen und Universitätsdozenten sowie der wissenschaftlichen und künstlerischen Mitarbeiterinnen und Mitarbeiter im Forschungs-, Kunst- und Lehrbetrieb einschließlich der Ärztinnen und Ärzte in Facharztausbildung;“
  * § 25 Abs 3a Z 1 Strich 3: „Vier Vertreterinnen und Vertreter der Studierenden;“
  * § 25 Abs 3a Z 1 Strich 4: „Eine Vertreterin oder ein Vertreter des allgemeinen Universitätspersonals.“
  * § 25 Abs 3a Z 2 Satz 1: „gehören dem Senat sechsundzwanzig Mitglieder an:“
  * § 25 Abs 3a Z 2 Strich 1: „Dreizehn Vertreterinnen und Vertreter der Universitätsprofessorinnen und Universitätsprofessoren einschließlich der Leiterinnen und Leiter von Organisationseinheiten mit Forschungs- und Lehraufgaben oder Aufgaben der Entwicklung und Erschließung der Künste und der Lehre der Kunst, die keine Universitätsprofessorinnen und Universitätsprofessoren sind;“
  * § 25 Abs 3a Z 2 Strich 2: „Sechs Vertreterinnen und Vertreter der Gruppe der Universitätsdozentinnen und Universitätsdozenten sowie der wissenschaftlichen und künstlerischen Mitarbeiterinnen und Mitarbeiter im Forschungs-, Kunst- und Lehrbetrieb einschließlich der Ärztinnen und Ärzte in Facharztausbildung;“
  * § 25 Abs 3a Z 2 Strich 3: „Sechs Vertreterinnen und Vertreter der Studierenden;“
  * § 25 Abs 3a Z 2 Strich 4: „Eine Vertreterin oder ein Vertreter des allgemeinen Universitätspersonals.“
  * § 25 Abs 4 Satz 1: „(Anm.: Abs. 4a aufgehoben durch BGBl. I Nr. 21/2015)“
  * § 25 Abs 4 Z 1: „Die Vertreterinnen und Vertreter der Universitätsprofessorinnen und Universitätsprofessoren sind von allen Universitätsprofessorinnen und Universitätsprofessoren (§ 97) und den Leiterinnen und Leitern von Organisationseinheiten mit Forschungs- und Lehraufgaben oder Aufgaben der Entwicklung und Erschließung der Künste und der Lehre der Kunst, die keine Universitätsprofessorinnen und Universitätsprofessoren sind, zu wählen.“
  * § 25 Abs 4 Z 2 Satz 1: „Die Vertreterinnen und Vertreter der in den § 94 Abs. 2 Z 2 und 3 genannten Gruppen sind von allen Universitätsdozentinnen und Universitätsdozenten (§ 122 Abs. 3) sowie den wissenschaftlichen und künstlerischen Mitarbeiterinnen und Mitarbeitern im Forschungs-, Kunst- und Lehrbetrieb (§ 100) sowie den Ärztinnen und Ärzten in Facharztausbildung (§ 96) zu wählen.“
  * § 25 Abs 4 Z 2 Satz 2: „An den Universitäten gemäß § 6 Abs. 1 Z 1 bis 15 und 22 muss den Gewählten zumindest eine Person mit Lehrbefugnis (venia docendi) angehören.“
  * § 25 Abs 4 Z 3: „Die Vertreterinnen und Vertreter des allgemeinen Universitätspersonals sind von allen Angehörigen des allgemeinen Universitätspersonals zu wählen.“
  * § 25 Abs 4 Z 4: „Die Vertreterinnen und Vertreter der Studierenden sind zu entsenden (§ 32 Abs. 1 des Hochschülerinnen- und Hochschülerschaftsgesetzes 2014 – HSG 2014, BGBl. I Nr. 45/2014).“
  * § 25 Abs 4 Schlussteil Satz 1: „Die Wahlen gemäß Z 1, 2 und 3 können als Briefwahl durchgeführt werden.“
  * § 25 Abs 4 Schlussteil Satz 3: „Die Mitglieder gemäß Z 1 bis 3 dürfen für höchstens vier unmittelbar aufeinanderfolgende Funktionsperioden gewählt werden.“
  * § 25 Abs 5: „Die Funktionsperiode des Senats beträgt drei Jahre und beginnt mit dem 1. Oktober des betreffenden Jahres.“
  * § 25 Abs 6 Satz 1: „Der Senat ist beschlussfähig, wenn wenigstens die Hälfte der Mitglieder anwesend ist.“
  * § 25 Abs 6 Satz 2: „Er entscheidet mit Stimmenmehrheit, sofern in diesem Bundesgesetz nicht anderes bestimmt ist.“
  * § 25 Abs 7 Satz 1: „Vom Senat können zur Beratung oder Entscheidung einzelner seiner Aufgaben Kollegialorgane eingerichtet werden.“
  * § 25 Abs 8 Satz 1: „Für folgende Angelegenheiten sind entscheidungsbefugte Kollegialorgane einzusetzen:“
  * § 25 Abs 8 Z 1: „Habilitationsverfahren (§ 103),“
  * § 25 Abs 8 Z 2: „Berufungsverfahren (§ 98),“
  * § 25 Abs 8 Z 3 Satz 1: „Studienangelegenheiten gemäß § 25 Abs. 1 Z 10a.“
  * § 25 Abs 8 Z 3 Satz 2: „Für die Beschlussfassung über die Einsetzung eines Kollegialorgans gemäß Z 1 und 2 ist neben den sonstigen Beschlusserfordernissen eine Mehrheit der anwesenden Mitglieder der Gruppe gemäß Abs. 4 Z 1 einschließlich der sonstigen Mitglieder des Senats mit venia docendi erforderlich.“
  * § 25 Abs 9 Satz 1: „Die Zahl der Mitglieder der Kollegialorgane gemäß Abs. 8 darf die Hälfte der Zahl der Senatsmitglieder nicht überschreiten.“
  * § 25 Abs 9 Satz 2: „In den Kollegialorganen gemäß Abs. 8 Z 3 stellen die Studierenden mindestens ein Viertel der Mitglieder.“
  * § 25 Abs 10 Satz 1: „Die Kollegialorgane gemäß Abs. 7 und Abs. 8 Z 3 sind längstens für die Dauer der Funktionsperiode des Senats einzurichten.“
  * § 25 Abs 10 Satz 3: „Der Senat kann eine gemäß Abs. 7 erteilte Entscheidungsvollmacht jederzeit widerrufen.“
  * § 25 Abs 10 Satz 4: „Die Beschlüsse der Kollegialorgane gemäß Abs. 7 und Abs. 8 Z 3 bedürfen der Genehmigung des Senats.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 25 Abs 4 und Abs 1 Z 5a in der heutigen Fassung seit 1. Oktober 2021 (§ 143 Abs 61, 63). `einsetzungBeschlossen` rechnet ab 1. Mai 2024: die Fassung bis 28. Dezember 2026 (`NOR40261545`) unterscheidet sich von der heutigen (BGBl I 133/2026) nur durch einen Tippfehler. Die übrigen Sätze sind ohne Tag gerechnet; ältere Fassungen sind nicht verglichen.

## Rechtsprechung

Gesucht im RIS am 31. Dezember 2026, Justiz (`UG 2002 §N`), Verwaltungsgerichtshof und Verfassungsgerichtshof (`UniversitätsG 2002 §N`). VwGH 2011/10/0193 ist an den zitierten Stellen im Volltext gelesen. 

* **VwGH 2011/10/0193** (23. Oktober 2012, idF BGBl I 2009/81): Der Dreiervorschlag des Senats ist für den Universitätsrat bindend, der Vorschlag der Findungskommission für den Senat nicht. Passt zu `abweichenVomFindungsvorschlag`.
* VfGH zu § 25: sieben Treffer, VwGH: vier; sonst nicht gelesen.

## Spannungen

Keine belegte Spannung.

## Befunde

* **Von 26 Senatssitzen entfallen sechs auf die Studierenden, von 18 vier (`uni_senat_sitze`).**
* **Verweigert der Senat den Ausschreibungstext zweimal fristgerecht, ist das Ministerium zuständig; schweigt er zur ersten Vorlage, wird ausgeschrieben (`uni_senat_ausschreibung`).**

## Annahmen

* Beschlüsse, Anwesenheit und Zugehörigkeit zu den Gruppen sind Eingaben.
* Fristen am Wochenende: beide Lesarten, dazwischen offen.
* Die Kommissionen für Habilitation und Berufung sind vom Senat eingesetzt; ihre Größe rechnet Abs 9 Satz 1.

## Nicht modelliert

* @nicht-modelliert 20002128/p25/abs1/satz1: Einleitung der Aufgabenliste.
* @nicht-modelliert 20002128/p25/abs1/z1: Zuständigkeit; in `UG.Zustaendigkeiten`; der Beschluss ist `UG.Kollegialorgane.satzungBeschlossen`.
* @nicht-modelliert 20002128/p25/abs1/z6: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p25/abs1/z7: Mitwirkung an Abberufungen; die Mehrheiten rechnen `UG.Universitaetsrat` und `UG.Rektorat`.
* @nicht-modelliert 20002128/p25/abs1/z8: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p25/abs1/z9: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p25/abs1/z10: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p25/abs1/z10a: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p25/abs1/z11: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p25/abs1/z12: Gutachten im Beschwerdevorentscheidungsverfahren, siehe `UG.BehoerdenVerfahren`.
* @nicht-modelliert 20002128/p25/abs1/z14: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p25/abs1/z15: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p25/abs1/z16: Zuständigkeit; in `UG.Zustaendigkeiten`; die Genehmigung rechnet `beschlussWirksam`.
* @nicht-modelliert 20002128/p25/abs1/z17: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p25/abs1/z18: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p25/abs1/z19: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p25/abs1/z4: Größe und Wahl des Universitätsrats; in `UG.Universitaetsrat`.
* @nicht-modelliert 20002128/p25/abs1/z5a/satz3: Diskriminierungsverbot nach B-GlBG (Verweis).
* @nicht-modelliert 20002128/p25/abs4/s1/satz2: Näheres in der Wahlordnung.
* @nicht-modelliert 20002128/p25/abs7/satz2: Anmerkung zur Aufhebung.
* @nicht-modelliert 20002128/p25/abs9/satz3: Zusammensetzung nach der Relation im Senat, ohne Rundungsregel.
* @nicht-modelliert 20002128/p25/abs10/satz2: Bindung an die Richtlinien des Senats.
* @nicht-modelliert 20002128/p25/abs10/satz5: Anmerkung zur Aufhebung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 25 UG: Sitzverteilung, Wahl und Entsendung, Wiederwahl, Kollegialorgane, Fristen zur Rektorswahl | `uni_senat_sitze`, `uni_senat_wahl`, `uni_senat_kommissionen`, `uni_senat_ausschreibung`

set_option autoImplicit false

namespace AustrianLawLean.UG.Senat

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.UG.Kollegialorgane

/-- § 25 Abs 4 und Abs 1 Z 5a in der heutigen Fassung seit 1. Oktober 2021 (§ 143 Abs 61, 63). -/
def ab : Datum := ⟨2021, 10, 1⟩

/-- Die Gruppen im Senat (§ 25 Abs 3). -/
inductive SenatGruppe where
  | professoren
  | mittelbau
  | studierende
  | allgemeines
  deriving DecidableEq, Repr

/-- § 25 Abs 2 und 3a: Sitze je Gruppe in einem Senat mit 18 oder 26 Mitgliedern; andere Größen gibt es nicht.
    * @key 20002128/p25/abs2/satz1
    * @key 20002128/p25/abs3
    * @key 20002128/p25/abs3a/satz1
    * @key 20002128/p25/abs3a/z1/satz1
    * @key 20002128/p25/abs3a/z1/strich1
    * @key 20002128/p25/abs3a/z1/strich2
    * @key 20002128/p25/abs3a/z1/strich3
    * @key 20002128/p25/abs3a/z1/strich4
    * @key 20002128/p25/abs3a/z2/satz1
    * @key 20002128/p25/abs3a/z2/strich1
    * @key 20002128/p25/abs3a/z2/strich2
    * @key 20002128/p25/abs3a/z2/strich3
    * @key 20002128/p25/abs3a/z2/strich4 -/
def sitze (groesse : Nat) (g : SenatGruppe) : Option Nat :=
  if groesse == 18 then
    some (match g with | .professoren => 9 | .mittelbau => 4 | .studierende => 4 | .allgemeines => 1)
  else if groesse == 26 then
    some (match g with | .professoren => 13 | .mittelbau => 6 | .studierende => 6 | .allgemeines => 1)
  else none

/-- § 25 Abs 2 Satz 2: Die Größe des Senats ändert der Senat mit Zweidrittelmehrheit. § 25 Abs 1 Z 4 betrifft die Größe des
    Universitätsrats (`UG.Universitaetsrat.groesseGeaendert`), nicht die des Senats.
    * @key 20002128/p25/abs2/satz2 -/
def senatsgroesseGeaendert (neu : Nat) (senat : Abstimmung) : Wertung :=
  if neu == 18 || neu == 26 then senat.zweidrittel else .nein

/-- Wie ein Senatsmitglied ins Amt kommt (§ 25 Abs 4). -/
inductive Bestellweg where
  | wahl
  | entsendung
  deriving DecidableEq, Repr

/-- § 25 Abs 4 Z 1 bis 4: Professorinnen und Professoren, Mittelbau und allgemeines Personal wählen; die Vertretung der
    Studierenden wird nach § 32 Abs 1 HSG 2014 entsendet.
    * @key 20002128/p25/abs4/satz1
    * @key 20002128/p25/abs4/z1
    * @key 20002128/p25/abs4/z2/satz1
    * @key 20002128/p25/abs4/z3
    * @key 20002128/p25/abs4/z4 -/
def bestellweg : SenatGruppe → Bestellweg
  | .studierende => .entsendung
  | _ => .wahl

/-- § 25 Abs 4 Schlussteil Satz 1: Die Wahlen nach Z 1 bis 3 können als Briefwahl stattfinden; die Studierenden werden nicht
    gewählt.
    * @key 20002128/p25/abs4/s1/satz1 -/
def briefwahlZulaessig (g : SenatGruppe) : Wertung := if bestellweg g == .wahl then .ja else .offen

/-- § 25 Abs 4 Z 2 Satz 2: An den Universitäten nach § 6 Abs 1 Z 1 bis 15 und 22 muss unter den Gewählten des Mittelbaus
    mindestens eine Person mit Lehrbefugnis sein. `ziffer`: Ziffer der Universität in § 6 Abs 1.
    * @key 20002128/p25/abs4/z2/satz2 -/
def venaErfordernisErfuellt (ziffer gewaehlteMitVenia : Nat) : Wertung :=
  if decide ((1 ≤ ziffer ∧ ziffer ≤ 15) ∨ ziffer = 22) then ofBool (decide (1 ≤ gewaehlteMitVenia))
  else if decide (16 ≤ ziffer ∧ ziffer ≤ 21) then .ja else .offen

/-- § 25 Abs 4 Schlussteil Satz 3: Professorinnen, Professoren, Mittelbau und allgemeines Personal dürfen für höchstens vier
    unmittelbar aufeinanderfolgende Perioden gewählt werden. `vorherige`: unmittelbar vorangegangene, ohne vor dem 1. Oktober
    2021 abgeschlossene (§ 143 Abs 63). Für Studierende steht hier keine Grenze (offen).
    * @key 20002128/p25/abs4/s1/satz3 -/
def wiederwahlZulaessig (g : SenatGruppe) (tag : Datum) (vorherige : Nat) : Wertung :=
  if !ab.le tag || g == .studierende then .offen else if decide (vorherige < 4) then .offen else .nein

/-- § 25 Abs 5: Die Funktionsperiode dauert drei Jahre ab 1. Oktober. Ergebnis: letzter Tag.
    * @key 20002128/p25/abs5 -/
def periodenEnde (jahr : Nat) : Datum := ⟨jahr + 3, 9, 30⟩

/-- § 25 Abs 6: beschlussfähig mit wenigstens der Hälfte der Mitglieder; Beschluss mit Stimmenmehrheit, wo nichts anderes
    bestimmt ist.
    * @key 20002128/p25/abs6/satz1 -/
def beschlussfaehig (mitglieder anwesend : Nat) : Bool := quorumErreicht mitglieder anwesend

/-- § 25 Abs 6 Satz 2.
    * @key 20002128/p25/abs6/satz2 -/
def beschluss (a : Abstimmung) : Wertung := a.einfach

/-- § 25 Abs 7 und 8: Kollegialorgane, die der Senat einsetzen kann oder muss. -/
inductive Angelegenheit where
  | habilitation
  | berufung
  | studien
  | sonstige
  deriving DecidableEq, Repr

/-- § 25 Abs 7 Satz 1 und Abs 8 Satz 1 und Z 1 bis 3: Für Habilitation, Berufung und Studienangelegenheiten sind
    entscheidungsbefugte Kollegialorgane einzusetzen, sonst kann der Senat welche einrichten.
    * @key 20002128/p25/abs7/satz1
    * @key 20002128/p25/abs8/satz1
    * @key 20002128/p25/abs8/z1
    * @key 20002128/p25/abs8/z2
    * @key 20002128/p25/abs8/z3/satz1 -/
def einsetzungPflicht : Angelegenheit → Wertung
  | .habilitation | .berufung | .studien => .ja
  | .sonstige => .offen

/-- § 25 Abs 8 letzter Satz: Die Einsetzung eines Kollegialorgans für Habilitation oder Berufung braucht zusätzlich die
    Mehrheit der anwesenden Mitglieder der Professorengruppe samt den sonstigen Senatsmitgliedern mit Lehrbefugnis. Gerechnet
    ab 1. Mai 2024: die Fassung bis 28. Dezember 2026 unterscheidet sich von der heutigen nur durch einen Tippfehler
    („Beschusserfordernissen“); ältere Fassungen sind nicht geprüft.
    * @key 20002128/p25/abs8/z3/satz2 -/
def einsetzungBeschlossen (a : Angelegenheit) (tag : Datum) (senat : Abstimmung) (anwesendeProfVenia jaProfVenia : Nat) : Wertung :=
  if tag.lt ⟨2024, 5, 1⟩ || decide (senat.anwesend < anwesendeProfVenia) then .offen
  else match a with
    | .habilitation | .berufung =>
      und senat.einfach (ofBool (decide (anwesendeProfVenia < 2 * jaProfVenia ∧ jaProfVenia ≤ anwesendeProfVenia)))
    | _ => senat.einfach

/-- § 25 Abs 9 Satz 1: Die Kollegialorgane nach Abs 8 haben höchstens halb so viele Mitglieder wie der Senat.
    * @key 20002128/p25/abs9/satz1 -/
def kommissionGroesseImRahmen (senatGroesse mitglieder : Nat) : Bool := decide (2 * mitglieder ≤ senatGroesse)

/-- § 25 Abs 9 Satz 2: Im Organ für Studienangelegenheiten stellen die Studierenden mindestens ein Viertel.
    * @key 20002128/p25/abs9/satz2 -/
def studierendenAnteilGenuegt (mitglieder studierende : Nat) : Bool := decide (mitglieder ≤ 4 * studierende ∧ studierende ≤ mitglieder)

/-- § 25 Abs 10 Satz 1: Die Kollegialorgane nach Abs 7 und Abs 8 Z 3 sind längstens für die Periode des Senats eingerichtet.
    * @key 20002128/p25/abs10/satz1 -/
def kommissionDauerImRahmen (ende senatsEnde : Datum) : Wertung := ofBool (ende.le senatsEnde)

/-- § 25 Abs 10 Satz 4: Die Beschlüsse dieser Organe (nicht der für Habilitation und Berufung) brauchen die Genehmigung des
    Senats. Die Genehmigung ist nur eine Voraussetzung: ohne sie `nein`, mit ihr `offen`.
    * @key 20002128/p25/abs10/satz4 -/
def beschlussWirksam (a : Angelegenheit) (senatGenehmigt : Bool) : Wertung :=
  match a with
  | .studien | .sonstige => if senatGenehmigt then .offen else .nein
  | .habilitation | .berufung => .offen

/-- § 25 Abs 10 Satz 3: Eine nach Abs 7 erteilte Entscheidungsvollmacht kann der Senat jederzeit widerrufen.
    * @key 20002128/p25/abs10/satz3 -/
def widerrufZulaessig (a : Angelegenheit) : Wertung :=
  match a with
  | .sonstige => .ja
  | _ => .offen

/-- Ergebnis der Zustimmung des Senats zur Ausschreibung (§ 25 Abs 1 Z 5). -/
inductive Ausschreibungsweg where
  | ausschreiben
  | neuerText
  | ministeriumZustaendig
  | offen
  deriving DecidableEq, Repr

/-- Entscheidung des Senats über einen Ausschreibungstext: Tag und Zustimmung. -/
structure Entscheidung where
  tag : Datum
  zustimmung : Bool
  deriving DecidableEq, Repr

/-- § 25 Abs 1 Z 5 Satz 1 und 2: zwei Wochen ab Vorlage. Stimmt er zu oder entscheidet er nicht, wird ausgeschrieben; verweigert
    er fristgerecht, legt der Universitätsrat neu vor; verweigert er neuerlich (`zweiteVorlage`), ist die Bundesministerin oder
    der Bundesminister zuständig. Schweigt er zur zweiten Vorlage oder verweigert er sie erst nach Fristablauf, ist offen, was
    gilt: Satz 2 verlangt die Ausschreibung, sagt aber nicht, mit welchem Text.
    * @key 20002128/p25/abs1/z5/satz1
    * @key 20002128/p25/abs1/z5/satz2 -/
def ausschreibungsZustimmung (vorlage heute : Datum) (e : Option Entscheidung) (zweiteVorlage : Bool) : Ausschreibungsweg :=
  if heute.lt vorlage then .offen
  else
    let inFrist (t : Datum) := rechtzeitigMitOderOhneVerschiebung (vorlage.plusTage 14) t
    match e with
    | some d =>
      if d.tag.lt vorlage || heute.lt d.tag then .offen
      else if d.zustimmung then .ausschreiben
      else match inFrist d.tag with
        | .ja => if zweiteVorlage then .ministeriumZustaendig else .neuerText
        | .nein => if zweiteVorlage then .offen else .ausschreiben
        | .offen => .offen
    | none => if inFrist heute == .nein && !zweiteVorlage then .ausschreiben else .offen

/-- § 25 Abs 1 Z 2 und 3: Zustimmung zum Entwurf des Entwicklungs- und des Organisationsplans innerhalb von zwei Monaten; ohne
    fristgerechte Zustimmung geht der Plan dennoch an den Universitätsrat. `ja`: weiterzuleiten.
    * @key 20002128/p25/abs1/z2
    * @key 20002128/p25/abs1/z3 -/
def planWeiterzuleiten (vorlage heute : Datum) (zugestimmt : Option Datum) : Wertung :=
  if heute.lt vorlage then .offen
  else match zugestimmt with
    | some t => if t.lt vorlage || heute.lt t then .offen else .ja
    | none => (rechtzeitigMitOderOhneVerschiebung (vorlage.plusMonate 2) heute).nicht

/-- § 25 Abs 1 Z 5a Satz 1: Dreiervorschlag an den Universitätsrat längstens vier Wochen ab Vorlage des Vorschlags der
    Findungskommission.
    * @key 20002128/p25/abs1/z5a/satz1 -/
def dreiervorschlagRechtzeitig (vorlage tag : Datum) : Wertung :=
  if !ab.le vorlage || tag.lt vorlage then .offen else rechtzeitigMitOderOhneVerschiebung (vorlage.plusTage 28) tag

/-- § 25 Abs 1 Z 5a Satz 2: Wer vom Vorschlag der Findungskommission abweicht, schließt eine schriftliche Begründung an. Ohne
    Abweichung sagt der Satz nichts.
    * @key 20002128/p25/abs1/z5a/satz2 -/
def abweichenVomFindungsvorschlag (abweichend schriftlichBegruendet : Bool) : Wertung :=
  if abweichend && !schriftlichBegruendet then .nein else .offen

/-- **Größe und Sitze.** -/
theorem uni_senat_sitze :
    sitze 18 .professoren = some 9 ∧ sitze 18 .mittelbau = some 4 ∧ sitze 18 .studierende = some 4 ∧ sitze 18 .allgemeines = some 1 ∧
    sitze 26 .professoren = some 13 ∧ sitze 26 .mittelbau = some 6 ∧ sitze 26 .studierende = some 6 ∧ sitze 26 .allgemeines = some 1 ∧
    sitze 20 .studierende = none ∧ senatsgroesseGeaendert 26 ⟨18, 18, ⟨12, 6, 0⟩⟩ = .ja ∧ senatsgroesseGeaendert 18 ⟨18, 18, ⟨11, 7, 0⟩⟩ = .nein ∧
    senatsgroesseGeaendert 20 ⟨18, 18, ⟨18, 0, 0⟩⟩ = .nein ∧ senatsgroesseGeaendert 18 ⟨26, 12, ⟨12, 0, 0⟩⟩ = .nein ∧
    senatsgroesseGeaendert 18 ⟨26, 26, ⟨12, 6, 0⟩⟩ = .ja ∧ senatsgroesseGeaendert 19 ⟨18, 18, ⟨18, 0, 0⟩⟩ = .nein ∧
    senatsgroesseGeaendert 17 ⟨18, 18, ⟨18, 0, 0⟩⟩ = .nein := by decide

/-- **Wahl und Entsendung.** -/
theorem uni_senat_wahl :
    bestellweg .studierende = .entsendung ∧ bestellweg .professoren = .wahl ∧ bestellweg .mittelbau = .wahl ∧
    bestellweg .allgemeines = .wahl ∧ briefwahlZulaessig .mittelbau = .ja ∧ briefwahlZulaessig .studierende = .offen ∧
    venaErfordernisErfuellt 1 0 = .nein ∧ venaErfordernisErfuellt 1 1 = .ja ∧ venaErfordernisErfuellt 15 0 = .nein ∧ venaErfordernisErfuellt 22 0 = .nein ∧
    venaErfordernisErfuellt 16 0 = .ja ∧ venaErfordernisErfuellt 21 0 = .ja ∧ venaErfordernisErfuellt 0 0 = .offen ∧ venaErfordernisErfuellt 23 0 = .offen ∧
    wiederwahlZulaessig .professoren ⟨2027, 1, 1⟩ 3 = .offen ∧ wiederwahlZulaessig .mittelbau ⟨2027, 1, 1⟩ 4 = .nein ∧
    wiederwahlZulaessig .studierende ⟨2027, 1, 1⟩ 9 = .offen ∧ wiederwahlZulaessig .allgemeines ⟨2021, 9, 30⟩ 0 = .offen ∧
    wiederwahlZulaessig .allgemeines ⟨2021, 10, 1⟩ 0 = .offen ∧ periodenEnde 2028 = ⟨2031, 9, 30⟩ ∧
    wiederwahlZulaessig .professoren ⟨2021, 10, 1⟩ 4 = .nein ∧ wiederwahlZulaessig .professoren ⟨2021, 9, 30⟩ 4 = .offen := by decide +kernel

/-- **Beschlüsse und Kollegialorgane.** -/
theorem uni_senat_beschluss :
    beschlussfaehig 26 13 = true ∧ beschlussfaehig 26 12 = false ∧ beschluss ⟨18, 9, ⟨5, 4, 0⟩⟩ = .ja ∧ beschluss ⟨18, 8, ⟨8, 0, 0⟩⟩ = .nein ∧
    beschluss ⟨18, 9, ⟨9, 1, 0⟩⟩ = .offen ∧ beschluss ⟨18, 10, ⟨4, 5, 0⟩⟩ = .nein ∧ beschluss ⟨18, 19, ⟨10, 0, 0⟩⟩ = .offen ∧
    einsetzungPflicht .berufung = .ja ∧ einsetzungPflicht .habilitation = .ja ∧ einsetzungPflicht .studien = .ja ∧
    einsetzungPflicht .sonstige = .offen ∧
    einsetzungBeschlossen .berufung ⟨2027, 1, 1⟩ ⟨18, 18, ⟨10, 5, 0⟩⟩ 8 5 = .ja ∧
    einsetzungBeschlossen .habilitation ⟨2027, 1, 1⟩ ⟨18, 18, ⟨10, 5, 0⟩⟩ 8 4 = .nein ∧
    einsetzungBeschlossen .berufung ⟨2027, 1, 1⟩ ⟨18, 18, ⟨4, 5, 0⟩⟩ 8 8 = .nein ∧
    einsetzungBeschlossen .berufung ⟨2027, 1, 1⟩ ⟨18, 18, ⟨10, 5, 0⟩⟩ 8 9 = .nein ∧
    einsetzungBeschlossen .studien ⟨2027, 1, 1⟩ ⟨18, 18, ⟨10, 5, 0⟩⟩ 8 0 = .ja ∧
    einsetzungBeschlossen .studien ⟨2027, 1, 1⟩ ⟨18, 8, ⟨8, 0, 0⟩⟩ 8 0 = .nein ∧
    einsetzungBeschlossen .berufung ⟨2024, 4, 30⟩ ⟨18, 18, ⟨10, 5, 0⟩⟩ 8 5 = .offen ∧
    einsetzungBeschlossen .berufung ⟨2024, 5, 1⟩ ⟨18, 18, ⟨10, 5, 0⟩⟩ 8 5 = .ja ∧
    einsetzungBeschlossen .berufung ⟨2027, 1, 1⟩ ⟨18, 9, ⟨9, 0, 0⟩⟩ 10 6 = .offen ∧
    einsetzungBeschlossen .berufung ⟨2027, 1, 1⟩ ⟨18, 9, ⟨9, 0, 0⟩⟩ 9 5 = .ja ∧
    beschluss ⟨18, 10, ⟨9, 1, 1⟩⟩ = .offen := by decide +kernel

/-- **Kommissionen:** höchstens halb so groß wie der Senat, Studierende ein Viertel, Genehmigung durch den Senat. -/
theorem uni_senat_kommissionen :
    kommissionGroesseImRahmen 18 9 = true ∧ kommissionGroesseImRahmen 18 10 = false ∧ studierendenAnteilGenuegt 8 2 = true ∧
    studierendenAnteilGenuegt 9 2 = false ∧ studierendenAnteilGenuegt 3 4 = false ∧
    kommissionDauerImRahmen ⟨2028, 9, 30⟩ ⟨2028, 9, 30⟩ = .ja ∧ kommissionDauerImRahmen ⟨2028, 10, 1⟩ ⟨2028, 9, 30⟩ = .nein ∧
    beschlussWirksam .studien false = .nein ∧ beschlussWirksam .studien true = .offen ∧ beschlussWirksam .sonstige false = .nein ∧
    beschlussWirksam .berufung false = .offen ∧ widerrufZulaessig .sonstige = .ja ∧ widerrufZulaessig .studien = .offen ∧
    einsetzungBeschlossen .habilitation ⟨2027, 1, 1⟩ ⟨18, 18, ⟨10, 5, 0⟩⟩ 5 5 = .ja ∧ studierendenAnteilGenuegt 8 2 = true ∧
    studierendenAnteilGenuegt 4 4 = true := by decide

/-- **Ausschreibungstext:** zweimal Nein führt zum Ministerium; Schweigen nicht. -/
theorem uni_senat_ausschreibung :
    ausschreibungsZustimmung ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ none false = .ausschreiben ∧
    ausschreibungsZustimmung ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ none false = .offen ∧
    ausschreibungsZustimmung ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ (some ⟨⟨2027, 3, 10⟩, false⟩) false = .neuerText ∧
    ausschreibungsZustimmung ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ (some ⟨⟨2027, 3, 10⟩, false⟩) true = .ministeriumZustaendig ∧
    ausschreibungsZustimmung ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ (some ⟨⟨2027, 3, 16⟩, false⟩) true = .offen ∧
    ausschreibungsZustimmung ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ (some ⟨⟨2027, 3, 16⟩, false⟩) false = .ausschreiben ∧
    ausschreibungsZustimmung ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ none true = .offen ∧
    ausschreibungsZustimmung ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ (some ⟨⟨2027, 3, 4⟩, true⟩) false = .ausschreiben ∧
    ausschreibungsZustimmung ⟨2027, 3, 1⟩ ⟨2027, 3, 5⟩ (some ⟨⟨2027, 3, 6⟩, true⟩) false = .offen ∧
    ausschreibungsZustimmung ⟨2027, 3, 1⟩ ⟨2027, 3, 20⟩ (some ⟨⟨2027, 2, 1⟩, true⟩) false = .offen ∧
    ausschreibungsZustimmung ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ none false = .offen ∧
    planWeiterzuleiten ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ none = .nein ∧ planWeiterzuleiten ⟨2027, 3, 1⟩ ⟨2027, 5, 4⟩ none = .ja ∧
    planWeiterzuleiten ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ (some ⟨2027, 3, 5⟩) = .ja ∧ planWeiterzuleiten ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ none = .offen ∧
    planWeiterzuleiten ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ (some ⟨2027, 3, 11⟩) = .offen ∧
    planWeiterzuleiten ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ (some ⟨2027, 2, 28⟩) = .offen ∧
    dreiervorschlagRechtzeitig ⟨2027, 4, 5⟩ ⟨2027, 5, 3⟩ = .ja ∧ dreiervorschlagRechtzeitig ⟨2027, 4, 5⟩ ⟨2027, 5, 4⟩ = .nein ∧
    dreiervorschlagRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen ∧ dreiervorschlagRechtzeitig ⟨2021, 9, 30⟩ ⟨2021, 10, 1⟩ = .offen ∧
    abweichenVomFindungsvorschlag true false = .nein ∧ abweichenVomFindungsvorschlag true true = .offen ∧
    abweichenVomFindungsvorschlag false false = .offen ∧
    ausschreibungsZustimmung ⟨2027, 3, 3⟩ ⟨2027, 3, 17⟩ none false = .offen := by decide +kernel

end AustrianLawLean.UG.Senat
