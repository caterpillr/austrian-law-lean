import AustrianLawLean.UG.Kollegialorgane

/-!
# Universitätsrat (§ 21 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 21 (`NOR40269708`).

Zitate:
* **§ 21 UG:**
  * § 21 Abs 1 Z 3: „Erlassung der Bestimmungen für die Wahl der Rektorin oder des Rektors nach Einholung einer Stellungnahme des Senates, die dieser innerhalb von vier Wochen nach Vorlage abzugeben hat;“
  * § 21 Abs 1 Z 4: „Wahl der Rektorin oder des Rektors aus dem Dreiervorschlag des Senats innerhalb von vier Wochen ab Vorlage des Vorschlags;“
  * § 21 Abs 1 Z 14: „Zustimmung zum Budgetvoranschlag innerhalb von vier Wochen ab Vorlage durch das Rektorat; verweigert der Universitätsrat innerhalb von vier Wochen ab Vorlage die Zustimmung, hat das Rektorat unverzüglich einen neuen Budgetvoranschlag vorzulegen; stimmt der Universitätsrat nicht fristgerecht zu, gilt der Budgetvoranschlag als genehmigt;“
  * § 21 Abs 1 Z 15: „Stellungnahme zur Leistungsvereinbarung vor Abschluss durch die Rektorin oder den Rektor innerhalb von drei Wochen;“
  * § 21 Abs 3 Satz 1: „Der Universitätsrat besteht aus fünf, sieben oder neun Mitgliedern, die in verantwortungsvollen Positionen in der Gesellschaft, insbesondere der Wissenschaft, Kultur oder Wirtschaft, tätig sind oder waren und auf Grund ihrer hervorragenden Kenntnisse und Erfahrungen einen Beitrag zur Erreichung der Ziele und Aufgaben der Universität leisten können.“
  * § 21 Abs 3 Satz 2: „Über eine Änderung der Größe des Universitätsrats entscheidet der Senat mit Zweidrittelmehrheit.“
  * § 21 Abs 4: „Dem Universitätsrat dürfen Mitglieder der Bundesregierung, Staatssekretärinnen und Staatssekretäre, Mitglieder einer Landesregierung, Mitglieder des Nationalrats, des Bundesrats oder eines sonstigen allgemeinen Vertretungskörpers und Funktionäre einer politischen Partei sowie Personen nicht angehören, die eine dieser Funktionen in den letzten vier Jahren ausgeübt haben oder die an der betreffenden Universität in den letzten vier Jahren Mitglied des Rektorats waren.“
  * § 21 Abs 5 Satz 1: „Die Mitglieder des Universitätsrats dürfen keine Universitätsangehörigen gemäß §§ 125, 132 und 133, keine Arbeitnehmerinnen und Arbeitnehmer der Universität, keine Mitglieder oder Ersatzmitglieder der Schiedskommission der Universität, keine Mitglieder eines obersten Organs einer anderen Universität und keine Mitarbeiterinnen oder Mitarbeiter des für die Angelegenheiten der Universitäten zuständigen Bundesministeriums sein.“
  * § 21 Abs 5 Satz 2: „Die Mitgliedschaft in mehr als einem Universitätsrat ist unzulässig.“
  * § 21 Abs 5 Satz 3: „Geschäftsbeziehungen zwischen einem Mitglied des Universitätsrats und der Universität bedürfen der Genehmigung durch den Universitätsrat, die nur dann erteilt werden darf, wenn keine Befangenheit vorliegt.“
  * § 21 Abs 5 Satz 5: „Ein Mitglied eines Universitätsrats darf nicht in einem Weisungs- oder Kontrollverhältnis zu einem anderen Mitglied desselben Universitätsrats stehen.“
  * § 21 Abs 6 Satz 1: „(Anm.: Abs. 6a aufgehoben durch BGBl. I Nr. 21/2015)“
  * § 21 Abs 6 Z 1: „zwei, drei oder vier Mitglieder, die vom Senat gewählt werden;“
  * § 21 Abs 6 Z 2: „zwei, drei oder vier Mitglieder, die von der Bundesregierung auf Vorschlag der Bundesministerin oder des Bundesministers bestellt werden;“
  * § 21 Abs 6 Z 3: „ein weiteres Mitglied, das von den unter Z 1 und 2 genannten Mitgliedern einvernehmlich bestellt wird.“
  * § 21 Abs 6 Schlussteil Satz 1: „Der Senat und die Bundesregierung haben gleich viele Mitglieder zu bestellen, die Bestellung der Mitglieder gemäß Z 2 hat nach der Wahl der Mitglieder gemäß Z 1 zu erfolgen.“
  * § 21 Abs 6 Schlussteil Satz 2: „Die Bundesministerin oder der Bundesminister hat ihre oder seine Vorschläge für die von der Bundesregierung zu bestellenden Mitglieder zu begründen.“
  * § 21 Abs 6 Schlussteil Satz 3: „Vorschläge für die durch den Senat zu wählenden Mitglieder an den Senat sind ebenfalls zu begründen.“
  * § 21 Abs 7 Satz 1: „Kommt es bis zum 30. April des betreffenden Jahres zu keiner einvernehmlichen Bestellung des weiteren Mitglieds gemäß Abs. 6 Z 3, hat die Bundesministerin oder der Bundesminister eine angemessene Nachfrist zu setzen.“
  * § 21 Abs 7 Satz 2: „Verstreicht diese ergebnislos, ist dieses Mitglied des Universitätsrats vom Senat aus einem Dreiervorschlag des Präsidiums der Österreichischen Akademie der Wissenschaften auszuwählen.“
  * § 21 Abs 7 Satz 3: „Das Präsidium der Österreichischen Akademie der Wissenschaften hat den Dreiervorschlag binnen einem Monat nach Befassung durch die Bundesministerin oder den Bundesminister vorzulegen.“
  * § 21 Abs 8 Satz 1: „Die Funktionsperiode der Mitglieder beträgt fünf Jahre und beginnt mit dem 1. März des betreffenden Jahres.“
  * § 21 Abs 8 Satz 3: „Der Universitätsrat hat sich unverzüglich zu konstituieren und längstens bis 30. April des betreffenden Jahres das weitere Mitglied (Abs. 6 Z 3) zu bestellen.“
  * § 21 Abs 8 Satz 4: „Die Wahl der oder des Vorsitzenden hat bis zum 30. April des betreffenden Jahres zu erfolgen.“
  * § 21 Abs 8 Satz 5: „Eine Wiederwahl oder Wiederbestellung eines Mitgliedes ist zulässig, sofern nicht insgesamt eine Amtszeit von zehn Jahren überschritten wird.“
  * § 21 Abs 9: „Die oder der Vorsitzende des Universitätsrats wird vom Universitätsrat aus dem Kreis der Mitglieder mit einfacher Mehrheit gewählt.“
  * § 21 Abs 12 Satz 1: „Der Universitätsrat ist beschlussfähig, wenn wenigstens die Hälfte der gemäß Abs. 3 festgelegten Anzahl der Mitglieder persönlich anwesend ist.“
  * § 21 Abs 12 Satz 2: „Stimmübertragungen sind unzulässig.“
  * § 21 Abs 12 Satz 3: „Der Universitätsrat entscheidet mit Stimmenmehrheit, sofern in diesem Bundesgesetz nicht anderes bestimmt ist.“
  * § 21 Abs 12 Satz 4: „Dies gilt auch, wenn ein Mitglied oder mehrere Mitglieder vorzeitig aus dem Universitätsrat ausscheiden oder das neue Mitglied oder die neuen Mitglieder noch nicht gewählt oder bestellt wurden oder das zusätzliche Mitglied noch nicht bestellt worden ist.“
  * § 21 Abs 13 Satz 1: „Die Mitgliedschaft im Universitätsrat endet“
  * § 21 Abs 13 Z 1: „durch Ablauf der Funktionsperiode;“
  * § 21 Abs 13 Z 2: „durch Verzicht;“
  * § 21 Abs 13 Z 3: „durch Abberufung;“
  * § 21 Abs 13 Z 4: „durch Tod;“
  * § 21 Abs 13 Z 5: „durch Ablauf der zehnjährigen Amtszeit.“
  * § 21 Abs 14 Satz 1: „Die Bundesministerin oder der Bundesminister kann ein Mitglied des Universitätsrats wegen einer schweren Pflichtverletzung, einer strafgerichtlichen Verurteilung oder wegen mangelnder gesundheitlicher Eignung mit Bescheid von seiner Funktion abberufen.“
  * § 21 Abs 14 Satz 2: „Eine Abberufung setzt übereinstimmende Beschlüsse des Senats und des Rektorats voraus, die beide einer Zweidrittelmehrheit bedürfen.“
  * § 21 Abs 15 Satz 1: „Das Rektorat, die oder der Vorsitzende des Senats, die oder der Vorsitzende des Arbeitskreises für Gleichbehandlungsfragen und die oder der Vorsitzende der Hochschülerinnen- und Hochschülerschaft an der betreffenden Universität haben das Recht, in den Sitzungen des Universitätsrats zu Tagesordnungspunkten angehört zu werden, die ihren Aufgabenbereich betreffen.“
  * § 21 Abs 15 Satz 2: „Die Vorsitzenden der beiden Betriebsräte gemäß § 135 Abs. 3 sind einzuladen und haben jeweils das Recht, an den Sitzungen teilzunehmen, Anträge zu allen Tagesordnungspunkten zu stellen sowie zusätzliche Punkte auf die Tagesordnung setzen zu lassen, die mit der Ausübung ihrer Funktion als Betriebsrat im Rahmen ihrer innerbetrieblichen Interessenwahrnehmungskompetenz nach dem Arbeitsverfassungsgesetz (ArbVG), BGBl. Nr. 22/1974, unmittelbar in Zusammenhang stehen und in die Zuständigkeit des Universitätsrats fallen.“
  * § 21 Abs 15 Satz 3: „Sie sind bei diesen Punkten stimmberechtigt, wobei diesbezügliche Beschlüsse der Zweidrittelmehrheit der Anwesenden bedürfen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 21 Abs 4 und 5 ab der Funktionsperiode 1. März 2018 (§ 143 Abs 38; davor offen). § 21 Abs 1 Z 2 und 4 wurden 2024 und 2025 geändert; die Frist des Z 4 und die Aufgabenliste gelten in der heutigen Fassung. Die übrigen Sätze sind ohne Tag gerechnet.

## Rechtsprechung

Gesucht im RIS am 31. Dezember 2026, Justiz (`UG 2002 §N`), Verwaltungsgerichtshof und Verfassungsgerichtshof (`UniversitätsG 2002 §N`). Gelesen sind Rechtssätze, nicht die Volltexte. 

* **OGH 9 ObA 113/20p**, RS0134287 (24. Februar 2021): Die Betriebsratsvorsitzenden sind zu **allen** Sitzungen einzuladen, nicht nur zu denen mit Bezug zu ihrer Funktion. In `betriebsratEinzuladen` gerechnet.
* **OGH 9 ObA 88/18h**, RS0132292 (27. September 2018): Die Mitwirkungsrechte nach § 21 Abs 15 sind bürgerlich-rechtliche Ansprüche vor den ordentlichen Gerichten. Der Rechtsweg ist nicht gerechnet.
* **VfGH B225/07**: Der Begriff der schweren Pflichtverletzung in § 21 Abs 14 ist hinreichend bestimmt; die Abberufung durch das Ministerium setzt Beschlüsse von Senat und Rektorat mit qualifizierter Mehrheit voraus (`abberufungZulaessig`).
* VwGH zu § 21: sieben Treffer, darunter 2011/10/0193 (siehe `UG.Senat`) und AW 2007/10/0007; nicht alle gelesen.

## Spannungen

Keine belegte Spannung.

## Befunde

* **Der Budgetvoranschlag gilt als genehmigt, wenn der Universitätsrat nicht in vier Wochen entscheidet (`uni_unirat_fristen`).**

## Annahmen

* Abs 4: Die vier Jahre werden vom Beginn der Funktionsperiode zurückgerechnet; der Gesetzestext nennt keinen Stichtag.
* Fristen am Wochenende: beide Lesarten, dazwischen offen.
* Vorschläge, Beschlüsse und Anwesenheit sind Eingaben.

## Nicht modelliert

* @nicht-modelliert 20002128/p21/abs1/satz1: Einleitung der Aufgabenliste; die Zuständigkeiten stehen in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p21/abs1/z1: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p21/abs1/z2: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p21/abs1/z5: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p21/abs1/z6: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p21/abs1/z6a: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p21/abs1/z7: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p21/abs1/z8: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p21/abs1/z9: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p21/abs1/z10: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p21/abs1/z11: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p21/abs1/z12: Zuständigkeit; in `UG.Zustaendigkeiten`; die Zustimmung rechnet `UG.Gebarung`.
* @nicht-modelliert 20002128/p21/abs1/z13: Berichtspflicht bei unbestimmten Anlässen, ohne Frist über „unverzüglich“ hinaus.
* @nicht-modelliert 20002128/p21/abs1/z16: Geschäftsordnung.
* @nicht-modelliert 20002128/p21/abs1/z17: Zuständigkeit; in `UG.Zustaendigkeiten`.
* @nicht-modelliert 20002128/p21/abs2: Informationsrechte und Auskunftspflicht ohne eigene Rechtsfolge im Gesetz.
* @nicht-modelliert 20002128/p21/abs5/satz4: Meldepflicht ohne Rechtsfolge im Gesetz.
* @nicht-modelliert 20002128/p21/abs8/satz2: Einladung zur ersten Sitzung (Organisation).
* @nicht-modelliert 20002128/p21/abs8/satz6: Nachbesetzung auf demselben Weg für den Rest der Periode (Verweis).
* @nicht-modelliert 20002128/p21/abs10: Sorgfaltspflicht ohne Maß.
* @nicht-modelliert 20002128/p21/abs11: Vergütung und Obergrenzen durch Verordnung (nicht gerechnet).
* @nicht-modelliert 20002128/p21/abs15/satz4: Übermittlung der Protokolle (Organisation).
* @nicht-modelliert 20002128/p21/abs16: Ressourcenpflicht ohne Maß.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 21 UG: Größe, Zusammensetzung, Unvereinbarkeiten, Periode, Beschlüsse, Abberufung, Fristen | `uni_unirat_groesse`, `uni_unirat_unvereinbar`, `uni_unirat_fristen`

set_option autoImplicit false

namespace AustrianLawLean.UG.Universitaetsrat

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.UG.Kollegialorgane

/-- § 21 Abs 4 und 5 gelten für die Universitätsräte der Funktionsperiode ab 1. März 2018 (§ 143 Abs 38). -/
def unvereinbarAb : Datum := ⟨2018, 3, 1⟩

/-- § 21 Abs 3 Satz 1 und Abs 6: fünf, sieben oder neun Mitglieder.
    * @key 20002128/p21/abs3/satz1
    * @key 20002128/p21/abs6/satz1 -/
def groesseZulaessig (mitglieder : Nat) : Bool := mitglieder == 5 || mitglieder == 7 || mitglieder == 9

/-- § 21 Abs 3 Satz 2: Die Größe ändert der Senat mit Zweidrittelmehrheit.
    * @key 20002128/p21/abs3/satz2 -/
def groesseGeaendert (neu : Nat) (senat : Stimmen) : Wertung :=
  if groesseZulaessig neu then zweidrittelMehrheit senat else .nein

/-- § 21 Abs 6 und Schlussteil Satz 1: Senat und Bundesregierung bestellen gleich viele Mitglieder (je zwei, drei oder vier),
    dazu kommt ein weiteres; die Regierungsmitglieder nach den Senatsmitgliedern.
    * @key 20002128/p21/abs6/z1
    * @key 20002128/p21/abs6/z2
    * @key 20002128/p21/abs6/z3
    * @key 20002128/p21/abs6/s1/satz1 -/
def zusammensetzungZulaessig (vomSenat vonRegierung weitere : Nat) (regierungNachSenat : Bool) : Bool :=
  vomSenat == vonRegierung && decide (2 ≤ vomSenat ∧ vomSenat ≤ 4) && weitere == 1 && regierungNachSenat

/-- § 21 Abs 6 Schlussteil Satz 2 und 3: Vorschläge sind zu begründen.
    * @key 20002128/p21/abs6/s1/satz2
    * @key 20002128/p21/abs6/s1/satz3 -/
def vorschlagFormgerecht (begruendet : Bool) : Wertung := if begruendet then .offen else .nein

/-- Die Unvereinbarkeit nach § 21 Abs 4: eine politische Funktion (Regierung, Landesregierung, Nationalrat, Bundesrat oder
    anderer Vertretungskörper, Parteifunktion) oder eine Mitgliedschaft im Rektorat dieser Universität, jetzt oder früher. -/
inductive Vorfunktion where
  /-- Keine solche Funktion, weder jetzt noch früher. -/
  | keine
  /-- Die Funktion wird jetzt ausgeübt. -/
  | laufend
  /-- Letzter Tag der Ausübung. -/
  | beendet (ende : Datum)
  deriving DecidableEq, Repr

/-- § 21 Abs 4: Darf die Person dem Universitätsrat nicht angehören? Vier Jahre zählen zurück vom Beginn der Funktionsperiode
    (Lesart: der Text nennt keinen Stichtag; am Tag der genauen Vierjahresgrenze und dahinter offen). `laufend` gilt nur für die
    politische Funktion; die Mitgliedschaft im Rektorat erfasst Abs 4 rückwirkend vier Jahre.
    * @key 20002128/p21/abs4 -/
def ausgeschlossenDurchVorfunktion (v : Vorfunktion) (periodenBeginn : Datum) : Wertung :=
  if periodenBeginn.lt unvereinbarAb then .offen
  else match v with
    | .keine => .nein
    | .laufend => .ja
    | .beendet ende =>
      if periodenBeginn.le ende then .offen
      else if periodenBeginn.lt (ende.plusJahre 4) then .ja
      else if periodenBeginn == ende.plusJahre 4 then .offen else .nein

/-- § 21 Abs 5 Satz 1: die ausgeschlossenen Personengruppen. -/
structure Personengruppe where
  universitaetsangehoerige : Bool
  arbeitnehmerDerUniversitaet : Bool
  schiedskommission : Bool
  anderesObersteOrgan : Bool
  ministerium : Bool
  deriving DecidableEq, Repr

/-- § 21 Abs 5 Satz 1 und 2: Ausschluss wegen dieser Stellung oder einer Mitgliedschaft in einem zweiten Universitätsrat.
    Sonst sagt Abs 5 nichts (`offen`, weil Abs 4 und das Verbot des Weisungsverhältnisses bleiben).
    * @key 20002128/p21/abs5/satz1
    * @key 20002128/p21/abs5/satz2 -/
def ausgeschlossenNachAbs5 (p : Personengruppe) (zweiterUniversitaetsrat : Bool) : Wertung :=
  if p.universitaetsangehoerige || p.arbeitnehmerDerUniversitaet || p.schiedskommission || p.anderesObersteOrgan || p.ministerium
      || zweiterUniversitaetsrat then .ja else .offen

/-- § 21 Abs 5 Satz 3: Geschäftsbeziehungen mit der Universität brauchen die Genehmigung des Universitätsrats, die nur ohne
    Befangenheit erteilt werden darf.
    * @key 20002128/p21/abs5/satz3 -/
def geschaeftsbeziehungZulaessig (genehmigt : Bool) (befangen : Wertung) : Wertung :=
  if !genehmigt || befangen == .ja then .nein else if befangen == .nein then .ja else .offen

/-- § 21 Abs 5 Satz 4 und 5: Interessenkonflikte sind unverzüglich zu melden; kein Weisungs- oder Kontrollverhältnis unter
    Mitgliedern.
    * @key 20002128/p21/abs5/satz5 -/
def weisungsverhaeltnisZulaessig (besteht : Bool) : Wertung := if besteht then .nein else .offen

/-- § 21 Abs 8 Satz 1: fünf Jahre ab dem 1. März. Ergebnis: letzter Tag der Periode, die am 1. März `jahr` beginnt.
    * @key 20002128/p21/abs8/satz1 -/
def periodenEnde (jahr : Nat) : Datum := (⟨jahr + 5, 3, 1⟩ : Datum).vortag

/-- § 21 Abs 8 Satz 3 und 4: weiteres Mitglied und Vorsitz bis längstens 30. April.
    * @key 20002128/p21/abs8/satz3
    * @key 20002128/p21/abs8/satz4 -/
def bisEndeApril (jahr : Nat) (tag : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung ⟨jahr, 4, 30⟩ tag

/-- § 21 Abs 8 Satz 5: Wiederwahl ist zulässig, sofern insgesamt nicht mehr als zehn Jahre Amtszeit werden. Der neue
    Zeitraum zählt mit. `ja`: diese Grenze steht nicht entgegen.
    * @key 20002128/p21/abs8/satz5
    * @key 20002128/p21/abs13/z5 -/
def amtszeitErlaubtWiederbestellung (bisherMonate neueMonate : Nat) : Wertung := ofBool (decide (bisherMonate + neueMonate ≤ 120))

/-- § 21 Abs 7: Kommt die einvernehmliche Bestellung bis 30. April nicht zustande und verstreicht die Nachfrist, wählt der
    Senat aus einem Dreiervorschlag des ÖAW-Präsidiums.
    * @key 20002128/p21/abs7/satz1
    * @key 20002128/p21/abs7/satz2 -/
def senatWaehltWeiteresMitglied (bisApril30Bestellt nachfristErgebnislos : Bool) : Wertung :=
  if bisApril30Bestellt then .nein else if nachfristErgebnislos then .ja else .offen

/-- § 21 Abs 7 Satz 3: Das ÖAW-Präsidium legt den Dreiervorschlag binnen eines Monats nach Befassung vor.
    * @key 20002128/p21/abs7/satz3 -/
def oeawVorschlagRechtzeitig (befassung tag : Datum) : Wertung :=
  if tag.lt befassung then .offen else rechtzeitigMitOderOhneVerschiebung (befassung.plusMonate 1) tag

/-- § 21 Abs 9: Der Vorsitz wird aus den Mitgliedern mit einfacher Mehrheit gewählt.
    * @key 20002128/p21/abs9 -/
def vorsitzGewaehlt (mitgliedDesRats : Bool) (s : Stimmen) : Wertung := if mitgliedDesRats then einfacheMehrheit s else .nein

/-- § 21 Abs 12: beschlussfähig, wenn wenigstens die Hälfte der festgelegten Mitgliederzahl anwesend ist (auch bei vakanten
    Sitzen, Satz 4); Stimmübertragungen zählen nicht. `festgelegt` ist die Zahl nach Abs 3.
    * @key 20002128/p21/abs12/satz1
    * @key 20002128/p21/abs12/satz2
    * @key 20002128/p21/abs12/satz4 -/
def beschlussfaehig (festgelegt persoenlichAnwesend : Nat) : Bool := decide (festgelegt ≤ 2 * persoenlichAnwesend)

/-- § 21 Abs 12 Satz 3: Beschluss mit Stimmenmehrheit der Anwesenden, wenn beschlussfähig.
    * @key 20002128/p21/abs12/satz3 -/
def beschluss (festgelegt persoenlichAnwesend : Nat) (s : Stimmen) : Wertung :=
  if beschlussfaehig festgelegt persoenlichAnwesend && decide (s.ja + s.nein + s.enthaltung ≤ persoenlichAnwesend) then einfacheMehrheit s
  else if beschlussfaehig festgelegt persoenlichAnwesend then .offen else .nein

/-- § 21 Abs 13: Gründe für das Ende der Mitgliedschaft. -/
inductive Endgrund where
  | ablaufPeriode
  | verzicht
  | abberufung
  | tod
  | zehnJahre
  deriving DecidableEq, Repr

/-- § 21 Abs 13: Endet die Mitgliedschaft? Ein Grund genügt.
    * @key 20002128/p21/abs13/satz1
    * @key 20002128/p21/abs13/z1
    * @key 20002128/p21/abs13/z2
    * @key 20002128/p21/abs13/z3
    * @key 20002128/p21/abs13/z4 -/
def mitgliedschaftEndet : List Endgrund → Wertung
  | [] => .offen
  | _ => .ja

/-- § 21 Abs 14: Die Bundesministerin oder der Bundesminister beruft mit Bescheid ab, bei schwerer Pflichtverletzung,
    strafgerichtlicher Verurteilung oder mangelnder gesundheitlicher Eignung (nicht: Vertrauensverlust) und mit
    übereinstimmenden Zweidrittelbeschlüssen von Senat und Rektorat. Ohne Grund trägt der Satz nichts (`offen`), ohne
    Beschlüsse ist die Abberufung ausgeschlossen.
    * @key 20002128/p21/abs14/satz1
    * @key 20002128/p21/abs14/satz2 -/
def abberufungZulaessig (pflichtverletzung : Wertung) (verurteilung : Bool) (gesundheit : Wertung) (senat rektorat : Stimmen) : Wertung :=
  if zweidrittelMehrheit senat == .nein || zweidrittelMehrheit rektorat == .nein then .nein
  else if oder pflichtverletzung (oder (ofBool verurteilung) gesundheit) == .ja
      && zweidrittelMehrheit senat == .ja && zweidrittelMehrheit rektorat == .ja then .ja
  else .offen

/-- § 21 Abs 15 Satz 2: Die Vorsitzenden der Betriebsräte sind zu den Sitzungen einzuladen und dürfen teilnehmen (nach OGH
    RS0134287 zu allen Sitzungen).
    * @key 20002128/p21/abs15/satz2 -/
def betriebsratEinzuladen (betriebsratsvorsitz : Bool) : Wertung := if betriebsratsvorsitz then .ja else .offen

/-- § 21 Abs 15 Satz 3: stimmberechtigt bei den eigenen Punkten (mit Zusammenhang zur Funktion und Zuständigkeit des Rats);
    Beschlüsse dazu brauchen zwei Drittel der Anwesenden.
    * @key 20002128/p21/abs15/satz3 -/
def betriebsratPunktBeschlossen (eigenerPunkt : Bool) (s : Stimmen) : Wertung := if eigenerPunkt then zweidrittelMehrheit s else .offen

/-- § 21 Abs 15 Satz 1: Wer hat das Recht, angehört zu werden? Rektorat, Vorsitz des Senats, Vorsitz des Arbeitskreises für
    Gleichbehandlungsfragen und Vorsitz der Hochschülerschaft an dieser Universität, je zu Punkten ihres Aufgabenbereichs.
    * @key 20002128/p21/abs15/satz1 -/
def angehoertWerden (berechtigt betrifftAufgabenbereich : Bool) : Wertung := if berechtigt && betrifftAufgabenbereich then .ja else .offen

/-- § 21 Abs 1 Z 3: Der Senat gibt seine Stellungnahme zu den Wahlbestimmungen innerhalb von vier Wochen ab Vorlage ab.
    * @key 20002128/p21/abs1/z3 -/
def senatStellungnahmeRechtzeitig (vorlage tag : Datum) : Wertung :=
  if tag.lt vorlage then .offen else rechtzeitigMitOderOhneVerschiebung (vorlage.plusTage 28) tag

/-- § 21 Abs 1 Z 4: Wahl der Rektorin oder des Rektors innerhalb von vier Wochen ab Vorlage des Dreiervorschlags.
    * @key 20002128/p21/abs1/z4 -/
def rektorswahlRechtzeitig (vorlage tag : Datum) : Wertung :=
  if tag.lt vorlage then .offen else rechtzeitigMitOderOhneVerschiebung (vorlage.plusTage 28) tag

/-- § 21 Abs 1 Z 15: Stellungnahme zur Leistungsvereinbarung innerhalb von drei Wochen.
    * @key 20002128/p21/abs1/z15 -/
def stellungnahmeLvRechtzeitig (vorlage tag : Datum) : Wertung :=
  if tag.lt vorlage then .offen else rechtzeitigMitOderOhneVerschiebung (vorlage.plusTage 21) tag

/-- Stand des Budgetvoranschlags nach § 21 Abs 1 Z 14. -/
inductive Budgetstand where
  /-- Gilt als genehmigt. -/
  | genehmigt
  /-- Nicht genehmigt; das Rektorat legt unverzüglich neu vor. -/
  | neuVorzulegen
  /-- Die Frist läuft noch oder ist am Wochenende unklar. -/
  | offen
  deriving DecidableEq, Repr

/-- § 21 Abs 1 Z 14: Der Universitätsrat stimmt dem Budgetvoranschlag innerhalb von vier Wochen ab Vorlage zu. Verweigert er
    fristgerecht, legt das Rektorat neu vor; stimmt er nicht fristgerecht zu, gilt der Voranschlag als genehmigt.
    `entscheidung`: Tag und Zustimmung.
    * @key 20002128/p21/abs1/z14 -/
def budgetStand (vorlage heute : Datum) (entscheidung : Option (Datum × Bool)) : Budgetstand :=
  if heute.lt vorlage then .offen
  else
    let inFrist (t : Datum) := rechtzeitigMitOderOhneVerschiebung (vorlage.plusTage 28) t
    match entscheidung with
    | some (t, zu) =>
      if t.lt vorlage || heute.lt t then .offen
      else if zu then .genehmigt
      else match inFrist t with
        | .ja => .neuVorzulegen
        | .nein => .genehmigt
        | .offen => .offen
    | none => if inFrist heute == .nein then .genehmigt else .offen

/-- **Größe und Zusammensetzung.** -/
theorem uni_unirat_groesse :
    groesseZulaessig 5 = true ∧ groesseZulaessig 7 = true ∧ groesseZulaessig 9 = true ∧ groesseZulaessig 6 = false ∧
    groesseZulaessig 11 = false ∧ groesseGeaendert 9 ⟨12, 6, 0⟩ = .ja ∧ groesseGeaendert 9 ⟨11, 7, 0⟩ = .nein ∧
    groesseGeaendert 8 ⟨18, 0, 0⟩ = .nein ∧ zusammensetzungZulaessig 2 2 1 true = true ∧ zusammensetzungZulaessig 4 4 1 true = true ∧
    zusammensetzungZulaessig 3 4 1 true = false ∧ zusammensetzungZulaessig 1 1 1 true = false ∧ zusammensetzungZulaessig 5 5 1 true = false ∧
    zusammensetzungZulaessig 2 2 2 true = false ∧ zusammensetzungZulaessig 2 2 0 true = false ∧
    zusammensetzungZulaessig 2 2 1 false = false ∧ vorschlagFormgerecht false = .nein ∧ vorschlagFormgerecht true = .offen := by decide

/-- **Unvereinbarkeiten.** -/
theorem uni_unirat_unvereinbar :
    ausgeschlossenDurchVorfunktion .laufend ⟨2028, 3, 1⟩ = .ja ∧ ausgeschlossenDurchVorfunktion .keine ⟨2028, 3, 1⟩ = .nein ∧
    ausgeschlossenDurchVorfunktion (.beendet ⟨2026, 3, 1⟩) ⟨2028, 3, 1⟩ = .ja ∧
    ausgeschlossenDurchVorfunktion (.beendet ⟨2024, 3, 2⟩) ⟨2028, 3, 1⟩ = .ja ∧
    ausgeschlossenDurchVorfunktion (.beendet ⟨2024, 3, 1⟩) ⟨2028, 3, 1⟩ = .offen ∧
    ausgeschlossenDurchVorfunktion (.beendet ⟨2024, 2, 29⟩) ⟨2028, 3, 1⟩ = .nein ∧
    ausgeschlossenDurchVorfunktion (.beendet ⟨2028, 3, 1⟩) ⟨2028, 3, 1⟩ = .offen ∧
    ausgeschlossenDurchVorfunktion .laufend ⟨2018, 3, 1⟩ = .ja ∧ ausgeschlossenDurchVorfunktion .laufend ⟨2018, 2, 28⟩ = .offen ∧
    ausgeschlossenNachAbs5 ⟨true, false, false, false, false⟩ false = .ja ∧ ausgeschlossenNachAbs5 ⟨false, true, false, false, false⟩ false = .ja ∧
    ausgeschlossenNachAbs5 ⟨false, false, true, false, false⟩ false = .ja ∧ ausgeschlossenNachAbs5 ⟨false, false, false, true, false⟩ false = .ja ∧
    ausgeschlossenNachAbs5 ⟨false, false, false, false, true⟩ false = .ja ∧ ausgeschlossenNachAbs5 ⟨false, false, false, false, false⟩ true = .ja ∧
    ausgeschlossenNachAbs5 ⟨false, false, false, false, false⟩ false = .offen ∧
    geschaeftsbeziehungZulaessig true .nein = .ja ∧ geschaeftsbeziehungZulaessig false .nein = .nein ∧
    geschaeftsbeziehungZulaessig true .ja = .nein ∧ geschaeftsbeziehungZulaessig true .offen = .offen ∧
    weisungsverhaeltnisZulaessig true = .nein ∧ weisungsverhaeltnisZulaessig false = .offen := by decide +kernel

/-- **Funktionsperiode, Amtszeit, weiteres Mitglied.** -/
theorem uni_unirat_periode :
    periodenEnde 2028 = ⟨2033, 2, 28⟩ ∧ bisEndeApril 2027 ⟨2027, 4, 30⟩ = .ja ∧ bisEndeApril 2027 ⟨2027, 5, 1⟩ = .nein ∧
    bisEndeApril 2027 ⟨2027, 5, 4⟩ = .nein ∧ bisEndeApril 2028 ⟨2028, 5, 1⟩ = .offen ∧ bisEndeApril 2028 ⟨2028, 5, 3⟩ = .nein ∧ amtszeitErlaubtWiederbestellung 60 60 = .ja ∧ amtszeitErlaubtWiederbestellung 61 60 = .nein ∧
    senatWaehltWeiteresMitglied true true = .nein ∧ senatWaehltWeiteresMitglied false true = .ja ∧
    senatWaehltWeiteresMitglied false false = .offen ∧ oeawVorschlagRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧
    oeawVorschlagRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 7, 2⟩ = .nein ∧ oeawVorschlagRechtzeitig ⟨2027, 6, 1⟩ ⟨2027, 5, 31⟩ = .offen ∧
    vorsitzGewaehlt true ⟨3, 2, 0⟩ = .ja ∧ vorsitzGewaehlt false ⟨5, 0, 0⟩ = .nein := by decide +kernel

/-- **Beschlüsse, Ende der Mitgliedschaft, Abberufung.** -/
theorem uni_unirat_beschluss :
    beschlussfaehig 7 4 = true ∧ beschlussfaehig 7 3 = false ∧ beschlussfaehig 6 3 = true ∧
    beschluss 7 4 ⟨3, 1, 0⟩ = .ja ∧ beschluss 7 3 ⟨3, 0, 0⟩ = .nein ∧ beschluss 7 4 ⟨4, 1, 0⟩ = .offen ∧ beschluss 7 4 ⟨1, 2, 1⟩ = .nein ∧ beschluss 7 4 ⟨2, 1, 2⟩ = .offen ∧
    mitgliedschaftEndet [] = .offen ∧ mitgliedschaftEndet [.tod] = .ja ∧ mitgliedschaftEndet [.verzicht, .zehnJahre] = .ja ∧
    abberufungZulaessig .ja false .nein ⟨12, 6, 0⟩ ⟨3, 0, 0⟩ = .ja ∧ abberufungZulaessig .nein true .nein ⟨12, 6, 0⟩ ⟨3, 0, 0⟩ = .ja ∧
    abberufungZulaessig .nein false .ja ⟨12, 6, 0⟩ ⟨3, 0, 0⟩ = .ja ∧ abberufungZulaessig .nein false .nein ⟨12, 6, 0⟩ ⟨3, 0, 0⟩ = .offen ∧
    abberufungZulaessig .ja true .ja ⟨11, 7, 0⟩ ⟨3, 0, 0⟩ = .nein ∧ abberufungZulaessig .ja true .ja ⟨18, 0, 0⟩ ⟨1, 2, 0⟩ = .nein ∧
    abberufungZulaessig .ja false .nein ⟨12, 3, 4⟩ ⟨3, 0, 0⟩ = .offen ∧ abberufungZulaessig .ja false .nein ⟨12, 6, 0⟩ ⟨2, 0, 2⟩ = .offen := by decide

/-- **Teilnahmerechte.** -/
theorem uni_unirat_teilnahme :
    betriebsratEinzuladen true = .ja ∧ betriebsratEinzuladen false = .offen ∧ betriebsratPunktBeschlossen true ⟨4, 2, 0⟩ = .ja ∧
    betriebsratPunktBeschlossen true ⟨3, 2, 0⟩ = .nein ∧ betriebsratPunktBeschlossen false ⟨5, 0, 0⟩ = .offen ∧
    angehoertWerden true true = .ja ∧ angehoertWerden true false = .offen ∧ angehoertWerden false true = .offen := by decide

/-- **Fristen des Universitätsrats.** -/
theorem uni_unirat_fristen :
    senatStellungnahmeRechtzeitig ⟨2027, 4, 5⟩ ⟨2027, 5, 3⟩ = .ja ∧ senatStellungnahmeRechtzeitig ⟨2027, 4, 5⟩ ⟨2027, 5, 4⟩ = .nein ∧
    senatStellungnahmeRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen ∧
    rektorswahlRechtzeitig ⟨2027, 4, 5⟩ ⟨2027, 5, 3⟩ = .ja ∧ rektorswahlRechtzeitig ⟨2027, 4, 5⟩ ⟨2027, 5, 4⟩ = .nein ∧
    rektorswahlRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen ∧
    stellungnahmeLvRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 22⟩ = .ja ∧ stellungnahmeLvRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 23⟩ = .nein ∧
    stellungnahmeLvRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen ∧
    budgetStand ⟨2027, 4, 5⟩ ⟨2027, 4, 10⟩ none = .offen ∧ budgetStand ⟨2027, 4, 5⟩ ⟨2027, 5, 4⟩ none = .genehmigt ∧
    budgetStand ⟨2027, 4, 5⟩ ⟨2027, 5, 3⟩ none = .offen ∧ budgetStand ⟨2027, 4, 5⟩ ⟨2027, 5, 10⟩ (some (⟨2027, 5, 3⟩, false)) = .neuVorzulegen ∧
    budgetStand ⟨2027, 4, 5⟩ ⟨2027, 5, 10⟩ (some (⟨2027, 5, 4⟩, false)) = .genehmigt ∧
    budgetStand ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ (some (⟨2027, 3, 5⟩, true)) = .genehmigt ∧
    budgetStand ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ (some (⟨2027, 3, 11⟩, true)) = .offen ∧
    budgetStand ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ (some (⟨2027, 2, 1⟩, true)) = .offen ∧
    budgetStand ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ none = .offen := by decide +kernel

end AustrianLawLean.UG.Universitaetsrat
