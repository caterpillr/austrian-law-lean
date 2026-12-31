import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kollegialorgane, Mehrheiten, Satzung, Frauenanteil und Organisationseinheiten (§§ 19 bis 20d UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 19 (`NOR40269707`), § 20 (`NOR40282506`), § 20a (`NOR40168199`), § 20b (`NOR40232315`), § 20c (`NOR40232316`), § 20d (`NOR40261546`).

Zitate:
* **§ 19 UG:**
  * § 19 Abs 1 Satz 1: „Jede Universität erlässt durch Verordnung (Satzung) die erforderlichen Ordnungsvorschriften im Rahmen der Gesetze und Verordnungen selbst.“
  * § 19 Abs 1 Satz 2: „Die Satzung ist vom Senat auf Vorschlag des Rektorats mit einfacher Mehrheit zu beschließen und zu ändern.“
  * § 19 Abs 3: „Wahlen sind geheim durchzuführen, das Wahlrecht ist persönlich und unmittelbar auszuüben.“
* **§ 20 UG:**
  * § 20 Abs 1: „Die obersten Organe der Universität sind der Universitätsrat, das Rektorat, die Rektorin oder der Rektor und der Senat.“
  * § 20 Abs 2: „Die Mitgliedschaft in mehr als einem der obersten Organe der Universität ist unzulässig.“
  * § 20 Abs 3 Satz 3: „Kommt eine zur Wahl, Entsendung oder Nominierung von Vertreterinnen und Vertretern in ein Kollegialorgan der Universität berufene Personengruppe dieser Verpflichtung nicht zeitgerecht nach, hat der Universitätsrat dieser Personengruppe eine einmalige Nachfrist zur Nachholung der Wahl, Entsendung oder Nominierung zu setzen.“
  * § 20 Abs 3 Satz 4: „Kommt der Senat seiner Verpflichtung zur Wahl der Mitglieder des Universitätsrats gemäß § 21 Abs. 6 Z 1 oder Abs. 7 nicht zeitgerecht nach, hat die Bundesministerin oder der Bundesminister dem Senat eine einmalige Nachfrist zur Nachholung der Wahl zu setzen.“
  * § 20 Abs 3 Satz 5: „Verstreicht diese Frist ergebnislos, gilt das Kollegialorgan auch ohne Vertreterinnen und Vertreter dieser Personengruppe als gesetzmäßig zusammengesetzt.“
  * § 20 Abs 3a Satz 1: „Die Nutzung von Mitteln der elektronischen Kommunikation für Sitzungen von Kollegialorganen ist zulässig.“
  * § 20 Abs 3a Satz 3: „Personen, die mit Mitteln der elektronischen Kommunikation an der Sitzung des Kollegialorgans teilnehmen, gelten als persönlich anwesend.“
  * § 20 Abs 4 Satz 1: „Das Rektorat hat nach Stellungnahme des Senats einen Organisationsplan zu erstellen, der der Genehmigung des Universitätsrats bedarf.“
  * § 20 Abs 5 Satz 1: „Zur Leiterin oder zum Leiter einer Organisationseinheit mit Forschungs- und Lehraufgaben oder Aufgaben der Entwicklung und Erschließung der Künste und der Lehre der Kunst ist vom Rektorat auf Vorschlag der Universitätsprofessorinnen und Universitätsprofessoren der betreffenden Organisationseinheit eine entsprechend qualifizierte Person mit einem aufrechten Dienstverhältnis zum Bund, die der Universität zur Dienstleistung zugewiesen ist, oder einem aufrechten Arbeitsverhältnis zur Universität zu bestellen.“
  * § 20 Abs 5a: „Die Leiterin oder der Leiter einer Organisationseinheit mit Forschungs- und Lehraufgaben oder Aufgaben der Entwicklung und Erschließung der Künste und der Lehre der Kunst kann vom Rektorat wegen einer schweren Pflichtverletzung, einer strafgerichtlichen Verurteilung, wegen mangelnder gesundheitlicher Eignung oder wegen eines begründeten Vertrauensverlustes von ihrer oder seiner Funktion durch Bescheid abberufen werden.“
* **§ 20a UG:**
  * § 20a Abs 1 Satz 1: „§ 20a gilt für alle gemäß diesem Bundesgesetz sowie durch den Organisationsplan und die Satzung der Universität eingerichteten Kollegialorgane, sofern in diesem Bundesgesetz nichts anderes bestimmt ist.“
  * § 20a Abs 1 Satz 2: „Prüfungskommissionen sind von der Anwendung dieser Bestimmung ausgenommen.“
  * § 20a Abs 2 Satz 1: „Jedem Kollegialorgan gemäß Abs. 1 haben mindestens 50 vH Frauen anzugehören.“
  * § 20a Abs 2 Satz 2: „Bei Kollegialorganen mit einer ungeraden Anzahl von Mitgliedern erfolgt die Berechnung, indem die Anzahl der Mitglieder rechnerisch um ein Mitglied zu reduzieren ist und der erforderliche Frauenanteil von dieser Anzahl zu bestimmen ist.“
  * § 20a Abs 4 Satz 1: „Die Erstellung der Liste der Kandidatinnen und Kandidaten als Teil der Wahlvorschläge für die zu wählenden Vertreterinnen und Vertreter der Gruppen gemäß § 25 Abs. 4 Z 1, 2 und 3 hat so zu erfolgen, dass mindestens 50 vH Frauen an wählbarer Stelle zu reihen sind.“
  * § 20a Abs 4 Satz 2: „Dies gilt auch für die zu wählenden Ersatzmitglieder. Abs. 2 zweiter Satz ist anzuwenden.“
  * § 20a Abs 4 Satz 3: „Erhebt der Arbeitskreis für Gleichbehandlungsfragen keine Einreden der Mangelhaftigkeit der Wahlvorschläge gemäß § 42 Abs. 8d, gilt der auf Grund dieser Wahlvorschläge gewählte Senat jedenfalls im Hinblick auf Abs. 2 als richtig zusammengesetzt.“
* **§ 20b UG:**
  * § 20b Abs 1 Satz 3: „Ein Abgehen vom Vorschlag des Arbeitskreises für Gleichbehandlungsfragen durch das Rektorat ist nur mit einer entsprechenden Begründung an den Arbeitskreis für Gleichbehandlungsfragen möglich.“
  * § 20b Abs 1 Satz 4: „Über den Frauenförderungsplan und der Gleichstellungsplan ist innerhalb von sechs Monaten ab Vorlage des Vorschlages des Rektorats vom Senat ein Beschluss zu fassen.“
* **§ 20c UG:**
  * § 20c Abs 2: „Zur Leiterin oder zum Leiter der interuniversitären Organisationseinheit mit Forschungs- und Lehraufgaben oder Aufgaben der Entwicklung und Erschließung der Künste und der Lehre der Kunst ist für eine Dauer von vier Jahren durch übereinstimmende Beschlüsse der Rektorate der beteiligten Universitäten auf Vorschlag der Universitätsprofessorinnen und Universitätsprofessoren der interuniversitären Organisationseinheit eine entsprechend qualifizierte Person mit einem aufrechten Dienstverhältnis zum Bund, die einer der beteiligten Universitäten zur Dienstleistung zugewiesen ist, oder mit einem aufrechten Arbeitsverhältnis zu einer der beteiligten Universitäten zu bestellen.“
  * § 20c Abs 4: „Die Leiterin oder der Leiter der interuniversitären Organisationseinheit kann durch übereinstimmende Beschlüsse der Rektorate der beteiligten Universitäten wegen einer schweren Pflichtverletzung, einer strafgerichtlichen Verurteilung, wegen mangelnder gesundheitlicher Eignung oder wegen eines begründeten Vertrauensverlustes von ihrer oder seiner Funktion mittels Bescheid jenes Rektorats, mit dem die Leiterin oder der Leiter in einem aufrechten Arbeitsverhältnis steht, abberufen werden.“
* **§ 20d UG:**
  * § 20d Abs 1 Satz 3: „Die Kooperationsvereinbarung bedarf der Genehmigung des Universitätsrats.“
  * § 20d Abs 2: „Zur Leiterin oder zum Leiter der interhochschulischen Organisationseinheit ist für eine Dauer von vier Jahren durch übereinstimmende Beschlüsse der Leitungen der beteiligten Universitäten und der entscheidungsbefugten Organe der beteiligten Hochschulen eine entsprechend qualifizierte Person mit einem aufrechten Arbeitsverhältnis zu einer der beteiligten Hochschulen zu bestellen.“
  * § 20d Abs 3: „Die Leiterin oder der Leiter der interhochschulischen Organisationseinheit kann durch übereinstimmende Beschlüsse der Rektorate der beteiligten Universitäten und der entscheidungsbefugten Organe der beteiligten Hochschulen wegen einer schweren Pflichtverletzung, einer strafgerichtlichen Verurteilung, wegen mangelnder gesundheitlicher Eignung oder wegen eines begründeten Vertrauensverlustes von ihrer oder seiner Funktion abberufen werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** Die Regeln zu § 20a gelten in der heutigen Fassung seit 14. Jänner 2015; § 20b Abs 1 seit 1. Oktober 2021 (dort mit Tag gerechnet). § 20 Abs 6a gilt seit 29. Dezember 2026 und ist nicht gerechnet. Die übrigen Funktionen haben keinen Tag, weil die gerechneten Sätze seit längerem gleich lauten; ältere Fälle sind nicht geprüft.

## Rechtsprechung

Gesucht im RIS am 31. Dezember 2026, Justiz (`UG 2002 §N`), Verwaltungsgerichtshof und Verfassungsgerichtshof (`UniversitätsG 2002 §N`). Von VfGH B803/2013 sind Leitsatz und Spruch im Volltext angesehen, sonst Rechtssätze. VwGH § 19 sechs Treffer, § 20b einer (nicht gelesen), §§ 20c und 20d keine.

* **VfGH G 359/02** (23. Jänner 2004): Antrag von Abgeordneten gegen Teile des UG, teils unzulässig; betrifft die Organisation insgesamt. Keine Funktion stützt sich darauf.
* **VfGH B803/2013** (12. März 2014, `ECLI:AT:VFGH:2014:B803.2013`, zu § 25 Abs 4a idF BGBl I 2009/81, damals 40 vH): Die Nichtzulassung eines Wahlvorschlags ohne Frauen für den Senat verletzt keine verfassungsgesetzlich gewährleisteten Rechte; keine Bedenken gegen die Quotenregelung angesichts der Unterrepräsentanz von Frauen und der „Öffnungsklausel“ (Verzicht des Arbeitskreises auf die Einrede). Die heutige Quote (§ 20a, 50 vH) war nicht Gegenstand.
* VwGH § 20: acht Treffer, § 20a: keiner; die Treffer zu § 20 sind nicht gelesen.

## Spannungen

Keine belegte Spannung.

## Befunde

* **Bei neun Mitgliedern genügen vier Frauen (`uni_frauenanteil`).**
* **Eine Person kann nicht zugleich im Senat und im Universitätsrat oder Rektorat sitzen (`uni_oberste_organe`).**

## Annahmen

* „Einfache Mehrheit“ und „Zweidrittelmehrheit“: Ob Enthaltungen als abgegebene Stimmen zählen, sagt das Gesetz nicht; wo die Lesarten auseinandergehen, offen.
* Wahlen, Anwesenheit und Unterlagen sind Eingaben. Ein Quorum rechnet `Abstimmung.beschluss` mit der Hälfte der Mitglieder (§ 21 Abs 12, § 25 Abs 6).
* § 20a Abs 4 Satz 3 wird als Fiktion auch für `frauenanteilGewahrt` angewendet: ohne Einrede gilt der gewählte Senat als richtig zusammengesetzt.

## Nicht modelliert

* @nicht-modelliert 20002128/p19/abs2: Inhalt der Satzung (Aufzählung der Regelungsgegenstände), ohne eigene Rechtsfolge für den Einzelnen.
* @nicht-modelliert 20002128/p19/abs2b: Ermächtigung zu Fremdsprachenregeln in der Satzung.
* @nicht-modelliert 20002128/p20/abs3/satz1: Weisungsfreiheit ohne eigene Rechtsfolge.
* @nicht-modelliert 20002128/p20/abs3/satz2: Wahl des Vorsitzes (Organisation); die Mehrheit rechnet `einfacheMehrheit`, das Quorum rechnen die Organmodule.
* @nicht-modelliert 20002128/p20/abs3a/satz2: Inhalt der Geschäftsordnung.
* @nicht-modelliert 20002128/p20/abs3a/satz4: Rahmenbedingungen in der Satzung.
* @nicht-modelliert 20002128/p20/abs4/satz2: Zielvorgabe für den Zuschnitt der Einheiten.
* @nicht-modelliert 20002128/p20/abs4/satz3: Ressourcenpflicht ohne Maß.
* @nicht-modelliert 20002128/p20/abs5/satz2: Zielvereinbarungen (Organisation).
* @nicht-modelliert 20002128/p20/abs5/satz3: Bedachtnahme auf die Freiheit der Wissenschaft.
* @nicht-modelliert 20002128/p20/abs5/satz4: Näheres in der Satzung.
* @nicht-modelliert 20002128/p20/abs6: Kundmachungspflicht und Liste des Mitteilungsblatts; die Wirkung der Kundmachung regelt der Paragraph nicht.
* @nicht-modelliert 20002128/p20/abs6a: Veröffentlichung auf der Website, ohne Rechtsfolge (seit 29. Dezember 2026).
* @nicht-modelliert 20002128/p20/abs7: Die Staatsbürgerschaft ist keine Voraussetzung; sie ist in keiner Funktion ein Merkmal.
* @nicht-modelliert 20002128/p20a/abs3: Beachtenspflicht für Senat und Bundesregierung; § 42 Abs 8b rechnet die Einrede.
* @nicht-modelliert 20002128/p20b/abs1/satz1: Einordnung in die Satzung.
* @nicht-modelliert 20002128/p20b/abs1/satz2: Vorschlagsrecht des Arbeitskreises (Organisation).
* @nicht-modelliert 20002128/p20b/abs2: Zweck und Inhalt der Pläne.
* @nicht-modelliert 20002128/p20c/abs1: Einrichtung durch Organisationspläne (Organisation).
* @nicht-modelliert 20002128/p20c/abs3: Bestellung zur Leitung mit Verwaltungsaufgaben verlangt nur Qualifikation; Ermessen.
* @nicht-modelliert 20002128/p20c/abs5: Inhalt der Organisationspläne.
* @nicht-modelliert 20002128/p20c/abs6: Inhalt der Vereinbarung.
* @nicht-modelliert 20002128/p20c/abs7: Verweis auf die Studienregeln.
* @nicht-modelliert 20002128/p20d/abs1/satz1: Einrichtung durch Satzungen (Organisation).
* @nicht-modelliert 20002128/p20d/abs1/satz2: Verweis auf § 7 Abs 3.
* @nicht-modelliert 20002128/p20d/abs1/satz4: Auflassung durch Satzungen.
* @nicht-modelliert 20002128/p20d/abs4: Inhalt der Vereinbarung.
* @nicht-modelliert 20002128/p20d/abs5: Ausnahme vom Förderverbot des PrivHG für Leistungen im Bundesinteresse.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 19–20d UG: Satzung, Wahlen, Mehrheiten, oberste Organe, Abberufung, Frauenanteil | `uni_mehrheiten`, `uni_oberste_organe`, `uni_frauenanteil`

set_option autoImplicit false

namespace AustrianLawLean.UG.Kollegialorgane

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- Abgegebene Stimmen eines Beschlusses. Wie Enthaltungen zählen, sagt das Gesetz nicht. -/
structure Stimmen where
  ja : Nat
  nein : Nat
  enthaltung : Nat
  deriving DecidableEq, Repr

/-- Einfache Mehrheit der abgegebenen Stimmen. Mehr Ja als Nein und Enthaltungen zusammen trägt jede Lesart, höchstens so viele
    Ja wie Nein keine; dazwischen offen. -/
def einfacheMehrheit (s : Stimmen) : Wertung :=
  if decide (s.nein + s.enthaltung < s.ja) then .ja else if decide (s.ja ≤ s.nein) then .nein else .offen

/-- Zweidrittelmehrheit der abgegebenen Stimmen: zwei Drittel aller Stimmen samt Enthaltungen tragen jede Lesart, weniger als
    zwei Drittel der Ja und Nein keine. -/
def zweidrittelMehrheit (s : Stimmen) : Wertung :=
  if decide (0 < s.ja ∧ 2 * (s.ja + s.nein + s.enthaltung) ≤ 3 * s.ja) then .ja
  else if decide (3 * s.ja < 2 * (s.ja + s.nein) ∨ s.ja = 0) then .nein else .offen

/-- Mehrheit aller Mitglieder: mehr als die Hälfte. -/
def mehrheitAller (ja mitglieder : Nat) : Bool := decide (mitglieder < 2 * ja ∧ ja ≤ mitglieder)

/-- Zweidrittel aller Mitglieder. -/
def zweidrittelAller (ja mitglieder : Nat) : Bool := decide (0 < mitglieder ∧ 2 * mitglieder ≤ 3 * ja ∧ ja ≤ mitglieder)

/-- Eine Abstimmung in einem Kollegialorgan: festgelegte Mitgliederzahl, Anwesende und abgegebene Stimmen. -/
structure Abstimmung where
  mitglieder : Nat
  anwesend : Nat
  stimmen : Stimmen
  deriving DecidableEq, Repr

/-- § 21 Abs 12 und § 25 Abs 6: beschlussfähig mit wenigstens der Hälfte der Mitglieder. -/
def quorumErreicht (mitglieder anwesend : Nat) : Bool := decide (mitglieder ≤ 2 * anwesend)

/-- Ein Beschluss mit Quorum: ohne Beschlussfähigkeit `nein`; mehr Anwesende als Mitglieder oder mehr Stimmen als Anwesende
    sind unmöglich (`offen`). -/
def Abstimmung.beschluss (a : Abstimmung) (mehrheit : Stimmen → Wertung) : Wertung :=
  if decide (a.mitglieder < a.anwesend) then .offen
  else if !quorumErreicht a.mitglieder a.anwesend then .nein
  else if decide (a.stimmen.ja + a.stimmen.nein + a.stimmen.enthaltung ≤ a.anwesend) then mehrheit a.stimmen else .offen

/-- Einfache Mehrheit mit Quorum. -/
def Abstimmung.einfach (a : Abstimmung) : Wertung := a.beschluss einfacheMehrheit

/-- Zweidrittelmehrheit mit Quorum. -/
def Abstimmung.zweidrittel (a : Abstimmung) : Wertung := a.beschluss zweidrittelMehrheit

/-- § 19 Abs 1: Die Satzung beschließt und ändert der Senat auf Vorschlag des Rektorats mit einfacher Mehrheit, wenn er
    beschlussfähig ist (§ 25 Abs 6). `nein` ohne Vorschlag des Rektorats.
    * @key 20002128/p19/abs1/satz1
    * @key 20002128/p19/abs1/satz2 -/
def satzungBeschlossen (vorschlagRektorat : Bool) (senat : Abstimmung) : Wertung :=
  if vorschlagRektorat then senat.einfach else .nein

/-- § 19 Abs 3: Wahlen sind geheim, das Wahlrecht wird persönlich und unmittelbar ausgeübt. Fehlt eines, ist die Wahl nicht
    so durchgeführt; alle drei belegen noch keine Gültigkeit.
    * @key 20002128/p19/abs3 -/
def wahlOrdnungsgemaess (geheim persoenlich unmittelbar : Bool) : Wertung :=
  if geheim && persoenlich && unmittelbar then .offen else .nein

/-- § 20 Abs 1: die obersten Organe. -/
inductive OberstesOrgan where
  | universitaetsrat
  | rektorat
  | rektor
  | senat
  deriving DecidableEq, Repr

/-- § 20 Abs 2: Darf eine Person beiden obersten Organen zugleich angehören? Die Rektorin oder der Rektor ist kraft § 22
    Abs 3 Mitglied des Rektorats; dieses Paar ist zulässig. Gleiche Organe sind keine zwei Mitgliedschaften (`offen`).
    * @key 20002128/p20/abs1
    * @key 20002128/p20/abs2 -/
def doppelmitgliedschaftZulaessig (a b : OberstesOrgan) : Wertung :=
  match a, b with
  | .rektorat, .rektor | .rektor, .rektorat => .ja
  | .universitaetsrat, .universitaetsrat | .rektorat, .rektorat | .rektor, .rektor | .senat, .senat => .offen
  | _, _ => .nein

/-- Wer nach § 20 Abs 3 eine einmalige Nachfrist setzt. -/
inductive Fristsetzer where
  | universitaetsrat
  | bundesministerium
  deriving DecidableEq, Repr

/-- § 20 Abs 3 Satz 3 und 4: Säumt eine Personengruppe, setzt der Universitätsrat die Nachfrist; säumt der Senat bei der Wahl
    seiner Universitätsratsmitglieder, setzt sie die Bundesministerin oder der Bundesminister.
    * @key 20002128/p20/abs3/satz3
    * @key 20002128/p20/abs3/satz4 -/
def nachfristSetzer (senatWaehltUniversitaetsrat : Bool) : Fristsetzer :=
  if senatWaehltUniversitaetsrat then .bundesministerium else .universitaetsrat

/-- § 20 Abs 3 Satz 5: Verstreicht die Nachfrist ergebnislos, gilt das Kollegialorgan auch ohne diese Gruppe als gesetzmäßig
    zusammengesetzt. Ohne gesetzte Nachfrist trägt der Satz nichts (`offen`).
    * @key 20002128/p20/abs3/satz5 -/
def ohneGruppeGesetzmaessig (nachfristGesetzt ergebnislos : Bool) : Wertung :=
  if nachfristGesetzt && ergebnislos then .ja else .offen

/-- § 20 Abs 3a: Mitglieder, die elektronisch teilnehmen, gelten als persönlich anwesend; die Nutzung ist zulässig.
    Ergebnis: Zahl der Anwesenden.
    * @key 20002128/p20/abs3a/satz1
    * @key 20002128/p20/abs3a/satz3 -/
def anwesend (imRaum elektronisch : Nat) : Nat := imRaum + elektronisch

/-- § 20 Abs 5a, § 20c Abs 4, § 20d Abs 3, § 32 Abs 1a: die Gründe einer Abberufung. -/
structure Abberufungsgrund where
  pflichtverletzung : Wertung
  verurteilung : Bool
  gesundheit : Wertung
  vertrauensverlust : Wertung
  deriving DecidableEq, Repr

/-- Liegt einer der Gründe vor? -/
def Abberufungsgrund.liegtVor (g : Abberufungsgrund) : Wertung :=
  oder g.pflichtverletzung (oder (ofBool g.verurteilung) (oder g.gesundheit g.vertrauensverlust))

/-- § 20 Abs 5a: Die Leitung einer Organisationseinheit mit Forschungs- und Lehraufgaben (ebenso der interuniversitären und
    interhochschulischen, § 20c Abs 4, § 20d Abs 3) kann aus diesen Gründen abberufen werden. Ohne Grund `offen`, nicht
    `nein`: ‚kann … wegen … abberufen werden‘ sagt nicht ausdrücklich ‚nur‘.
    * @key 20002128/p20/abs5a
    * @key 20002128/p20c/abs4
    * @key 20002128/p20d/abs3 -/
def leitungAbberufbar (g : Abberufungsgrund) : Wertung := if g.liegtVor == .ja then .ja else .offen

/-- § 20 Abs 5 Satz 1 und § 20c Abs 2: Bestellt wird nur, wer ein aufrechtes Arbeitsverhältnis oder ein zugewiesenes
    Dienstverhältnis zum Bund hat und entsprechend qualifiziert ist. Fehlt eines, `nein`; alles erfüllt ist noch keine
    Bestellung (`offen`).
    * @key 20002128/p20/abs5/satz1
    * @key 20002128/p20c/abs2 -/
def leitungBestellbar (verhaeltnisZurUniversitaet : Bool) (qualifiziert : Wertung) : Wertung :=
  if !verhaeltnisZurUniversitaet || qualifiziert == .nein then .nein else .offen

/-- § 20c Abs 2 und § 20d Abs 2: Die Leitung wird für vier Jahre bestellt. Wann die vier Jahre beginnen, sagt der Text nicht:
    `beginn` ist Eingabe. Ergebnis (Lesart): der Tag vor dem vierten Jahrestag.
    * @key 20002128/p20d/abs2 -/
def interLeitungEnde (beginn : Datum) : Datum := (beginn.plusJahre 4).vortag

/-- § 20 Abs 4 Satz 1: Der Organisationsplan braucht die Genehmigung des Universitätsrats.
    * @key 20002128/p20/abs4/satz1 -/
def organisationsplanWirksam (genehmigtUniversitaetsrat : Bool) : Wertung := if genehmigtUniversitaetsrat then .offen else .nein

/-- § 20d Abs 1 Satz 3: Die Kooperationsvereinbarung bedarf der Genehmigung des Universitätsrats.
    * @key 20002128/p20d/abs1/satz3 -/
def interhochschulischWirksam (genehmigtUniversitaetsrat : Bool) : Wertung := if genehmigtUniversitaetsrat then .offen else .nein

/-- § 20a Abs 2: Mindestzahl der Frauen; bei ungerader Mitgliederzahl wird sie um eines reduziert, dann die Hälfte. -/
def frauenMindestzahl (mitglieder : Nat) : Nat := mitglieder / 2

/-- Für welches Kollegialorgan der Frauenanteil gefragt ist. Beim Senat zählt, ob der Arbeitskreis eine Einrede erhoben hat
    (§ 20a Abs 4 Satz 3). -/
inductive Gremium where
  | pruefungskommission
  | senat (einredeErhoben : Bool)
  | sonstiges
  deriving DecidableEq, Repr

/-- § 20a Abs 1, 2 und 4 Satz 3: Genügt das Kollegialorgan dem Frauenanteil? Prüfungskommissionen sind ausgenommen (`ja`:
    nichts zu erfüllen). Der aufgrund der Wahlvorschläge gewählte Senat gilt ohne Einrede als richtig zusammengesetzt (`ja`).
    Ohne Mitglieder oder mit mehr Frauen als Mitgliedern `offen`.
    * @key 20002128/p20a/abs1/satz1
    * @key 20002128/p20a/abs1/satz2
    * @key 20002128/p20a/abs2/satz1
    * @key 20002128/p20a/abs2/satz2 -/
def frauenanteilGewahrt (g : Gremium) (mitglieder frauen : Nat) : Wertung :=
  if mitglieder == 0 || decide (mitglieder < frauen) then .offen
  else match g with
    | .pruefungskommission | .senat false => .ja
    | _ => ofBool (decide (frauenMindestzahl mitglieder ≤ frauen))

/-- § 20a Abs 4 Satz 1 und 2: Auf jeder Liste (auch der Ersatzmitglieder) sind mindestens 50 vH Frauen an wählbarer Stelle zu
    reihen, gerechnet wie bei Abs 2. Welche Plätze wählbar sind, bestimmt die Wahlordnung (Eingabe).
    * @key 20002128/p20a/abs4/satz1
    * @key 20002128/p20a/abs4/satz2 -/
def wahlvorschlagGenuegt (waehlbarePlaetze frauenDarunter : Nat) : Wertung :=
  if decide (waehlbarePlaetze < frauenDarunter) then .offen
  else ofBool (decide (frauenMindestzahl waehlbarePlaetze ≤ frauenDarunter))

/-- § 20a Abs 4 Satz 3: Ohne Einrede nach § 42 Abs 8d gilt der aufgrund der Vorschläge gewählte Senat im Hinblick auf Abs 2 als
    richtig zusammengesetzt; mit Einrede sagt der Satz nichts (`offen`).
    * @key 20002128/p20a/abs4/satz3 -/
def senatGiltRichtig (einredeErhoben : Bool) : Wertung := if einredeErhoben then .offen else .ja

/-- § 20b Abs 1 Satz 3: Das Rektorat darf vom Vorschlag des Arbeitskreises nur mit Begründung an den Arbeitskreis abgehen.
    * @key 20002128/p20b/abs1/satz3 -/
def abweichenVomFrauenplanZulaessig (begruendetAnArbeitskreis : Bool) : Wertung :=
  if begruendetAnArbeitskreis then .offen else .nein

/-- § 20b Abs 1 Satz 4: Der Senat beschließt innerhalb von sechs Monaten ab Vorlage des Vorschlags des Rektorats.
    Die Fassung gilt seit 1. Oktober 2021.
    * @key 20002128/p20b/abs1/satz4 -/
def frauenplanBeschlussRechtzeitig (vorlage tag : Datum) : Wertung :=
  if !(⟨2021, 10, 1⟩ : Datum).le vorlage || tag.lt vorlage then .offen
  else rechtzeitigMitOderOhneVerschiebung (vorlage.plusMonate 6) tag

/-- **Mehrheiten:** jede der beiden Lesarten an den Grenzen. -/
theorem uni_mehrheiten :
    einfacheMehrheit ⟨5, 4, 0⟩ = .ja ∧ einfacheMehrheit ⟨5, 5, 0⟩ = .nein ∧ einfacheMehrheit ⟨5, 4, 1⟩ = .offen ∧
    einfacheMehrheit ⟨6, 4, 1⟩ = .ja ∧ einfacheMehrheit ⟨4, 5, 0⟩ = .nein ∧
    zweidrittelMehrheit ⟨4, 2, 0⟩ = .ja ∧ zweidrittelMehrheit ⟨3, 2, 0⟩ = .nein ∧ zweidrittelMehrheit ⟨4, 2, 1⟩ = .offen ∧
    zweidrittelMehrheit ⟨0, 0, 0⟩ = .nein ∧ zweidrittelMehrheit ⟨0, 0, 1⟩ = .nein ∧
    mehrheitAller 10 18 = true ∧ mehrheitAller 9 18 = false ∧ mehrheitAller 19 18 = false ∧
    zweidrittelAller 12 18 = true ∧ zweidrittelAller 11 18 = false ∧ zweidrittelAller 19 18 = false ∧
    zweidrittelAller 0 0 = false ∧ zweidrittelMehrheit ⟨1, 0, 0⟩ = .ja ∧ mehrheitAller 3 3 = true ∧
    zweidrittelAller 1 1 = true ∧ zweidrittelAller 3 3 = true := by decide

/-- **Satzung, Wahlen und Gremien:** ohne Beschlussfähigkeit kein Beschluss. -/
theorem uni_satzung_wahlen :
    satzungBeschlossen true ⟨18, 18, ⟨10, 8, 0⟩⟩ = .ja ∧ satzungBeschlossen false ⟨18, 18, ⟨18, 0, 0⟩⟩ = .nein ∧
    satzungBeschlossen true ⟨18, 18, ⟨8, 10, 0⟩⟩ = .nein ∧ satzungBeschlossen true ⟨18, 8, ⟨8, 0, 0⟩⟩ = .nein ∧
    satzungBeschlossen true ⟨18, 9, ⟨5, 4, 0⟩⟩ = .ja ∧ satzungBeschlossen true ⟨18, 9, ⟨10, 0, 0⟩⟩ = .offen ∧
    satzungBeschlossen true ⟨18, 19, ⟨10, 0, 0⟩⟩ = .offen ∧ (Abstimmung.zweidrittel ⟨18, 18, ⟨12, 6, 0⟩⟩) = .ja ∧
    (Abstimmung.zweidrittel ⟨18, 18, ⟨10, 8, 0⟩⟩) = .nein ∧ satzungBeschlossen true ⟨18, 9, ⟨6, 3, 1⟩⟩ = .offen ∧
    quorumErreicht 7 4 = true ∧ quorumErreicht 7 3 = false ∧ quorumErreicht 6 3 = true ∧
    wahlOrdnungsgemaess true true true = .offen ∧ wahlOrdnungsgemaess false true true = .nein ∧
    wahlOrdnungsgemaess true false true = .nein ∧ wahlOrdnungsgemaess true true false = .nein ∧
    nachfristSetzer true = .bundesministerium ∧ nachfristSetzer false = .universitaetsrat ∧
    ohneGruppeGesetzmaessig true true = .ja ∧ ohneGruppeGesetzmaessig false true = .offen ∧ ohneGruppeGesetzmaessig true false = .offen ∧
    anwesend 7 2 = 9 := by decide

/-- **Keine Doppelmitgliedschaft in obersten Organen.** -/
theorem uni_oberste_organe :
    doppelmitgliedschaftZulaessig .senat .universitaetsrat = .nein ∧ doppelmitgliedschaftZulaessig .senat .rektorat = .nein ∧
    doppelmitgliedschaftZulaessig .universitaetsrat .rektor = .nein ∧ doppelmitgliedschaftZulaessig .rektorat .rektor = .ja ∧
    doppelmitgliedschaftZulaessig .rektor .rektorat = .ja ∧ doppelmitgliedschaftZulaessig .senat .senat = .offen ∧
    doppelmitgliedschaftZulaessig .rektor .rektor = .offen ∧ doppelmitgliedschaftZulaessig .rektorat .rektorat = .offen ∧
    doppelmitgliedschaftZulaessig .universitaetsrat .universitaetsrat = .offen := by decide

/-- **Leitungen der Organisationseinheiten.** -/
theorem uni_leitungen :
    leitungAbberufbar ⟨.ja, false, .nein, .nein⟩ = .ja ∧ leitungAbberufbar ⟨.nein, true, .nein, .nein⟩ = .ja ∧
    leitungAbberufbar ⟨.nein, false, .ja, .nein⟩ = .ja ∧ leitungAbberufbar ⟨.nein, false, .nein, .ja⟩ = .ja ∧
    leitungAbberufbar ⟨.nein, false, .nein, .nein⟩ = .offen ∧ leitungAbberufbar ⟨.offen, false, .nein, .nein⟩ = .offen ∧
    leitungBestellbar true .ja = .offen ∧ leitungBestellbar false .ja = .nein ∧ leitungBestellbar true .nein = .nein ∧
    interLeitungEnde ⟨2027, 3, 1⟩ = ⟨2031, 2, 28⟩ ∧
    organisationsplanWirksam false = .nein ∧ organisationsplanWirksam true = .offen ∧
    interhochschulischWirksam false = .nein ∧ interhochschulischWirksam true = .offen := by decide +kernel

/-- **Frauenanteil:** bei neun Mitgliedern genügen vier, bei zehn braucht es fünf. -/
theorem uni_frauenanteil :
    frauenanteilGewahrt .sonstiges 9 4 = .ja ∧ frauenanteilGewahrt .sonstiges 9 3 = .nein ∧ frauenanteilGewahrt .sonstiges 10 5 = .ja ∧
    frauenanteilGewahrt .sonstiges 10 4 = .nein ∧ frauenanteilGewahrt .pruefungskommission 9 0 = .ja ∧
    frauenanteilGewahrt .sonstiges 3 4 = .offen ∧ frauenanteilGewahrt .sonstiges 3 3 = .ja ∧ frauenanteilGewahrt .sonstiges 0 0 = .offen ∧
    frauenanteilGewahrt .sonstiges 1 0 = .ja ∧ frauenanteilGewahrt (.senat false) 18 0 = .ja ∧
    frauenanteilGewahrt (.senat true) 18 8 = .nein ∧ frauenanteilGewahrt (.senat true) 18 9 = .ja ∧
    wahlvorschlagGenuegt 7 3 = .ja ∧ wahlvorschlagGenuegt 7 2 = .nein ∧
    wahlvorschlagGenuegt 2 3 = .offen ∧ wahlvorschlagGenuegt 2 2 = .ja ∧
    senatGiltRichtig false = .ja ∧ senatGiltRichtig true = .offen := by decide

/-- **Senat ohne Einrede:** Was `senatGiltRichtig` sagt, sagt auch `frauenanteilGewahrt`. -/
theorem uni_senat_frauenanteil_einig (mitglieder frauen : Nat) (h0 : mitglieder ≠ 0) (h : frauen ≤ mitglieder) :
    frauenanteilGewahrt (.senat false) mitglieder frauen = senatGiltRichtig false := by
  have h1 : ¬ mitglieder < frauen := by omega
  simp [frauenanteilGewahrt, senatGiltRichtig, h0, h1]

/-- **Frauenförderungsplan:** sechs Monate für den Senat, Abweichen nur mit Begründung. -/
theorem uni_frauenplan :
    abweichenVomFrauenplanZulaessig false = .nein ∧ abweichenVomFrauenplanZulaessig true = .offen ∧
    frauenplanBeschlussRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .ja ∧ frauenplanBeschlussRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = .nein ∧
    frauenplanBeschlussRechtzeitig ⟨2021, 9, 30⟩ ⟨2021, 10, 1⟩ = .offen ∧ frauenplanBeschlussRechtzeitig ⟨2021, 10, 1⟩ ⟨2021, 10, 4⟩ = .ja ∧
    frauenplanBeschlussRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 2, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.UG.Kollegialorgane
