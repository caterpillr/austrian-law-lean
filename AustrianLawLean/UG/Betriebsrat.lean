import AustrianLawLean.UG.Angehoerige
import AustrianLawLean.UG.Universitaetsrat

/-!
# Betriebsrat an den Universitäten (§ 135 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 135 (`NOR40269700`).

Zitate:
* **§ 135 UG:**
  * § 135 Abs 1: „Für alle Arbeitnehmerinnen und Arbeitnehmer der Universität gilt das ArbVG.“
  * § 135 Abs 2: „Die Universität gilt als Betrieb im Sinne des § 34 ArbVG.“
  * § 135 Abs 3 Satz 1: „An jeder der in § 6 Abs. 1 Z 1 bis 22 genannten Universitäten ist je ein Betriebsrat für das wissenschaftliche und künstlerische sowie für das allgemeine Universitätspersonal nach den Bestimmungen der §§ 50 ff ArbVG zu wählen.“
  * § 135 Abs 3 Satz 2: „Die Ärztinnen und Ärzte gemäß § 94 Abs. 3 Z 5 sind zum Betriebsrat für das wissenschaftliche und künstlerische Personal aktiv und passiv wahlberechtigt.“
  * § 135 Abs 3 Satz 3: „Gemäß § 22a des Behinderteneinstellungsgesetzes (BEinstG), BGBl. Nr. 92/1970, sind Behindertenvertrauenspersonen zu wählen.“
  * § 135 Abs 4 Satz 1: „Der am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes an den Universitäten gemäß § 6 Abs. 1 Z 1 bis 3 und 7 bis 21 eingerichtete Dienststellenausschuss für die Universitätslehrer bleibt bis zum Ablauf der am Stichtag noch laufenden Funktionsperiode bestehen.“
  * § 135 Abs 4 Satz 2: „Ab dem Stichtag obliegt dem bestehenden Dienststellenausschuss für die Universitätslehrer die Funktion des Betriebsrats für das wissenschaftliche und künstlerische Personal im Sinne des ArbVG.“
  * § 135 Abs 5 Satz 1: „Der am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes an den Universitäten gemäß § 6 Abs. 1 Z 1 bis 3 und 7 bis 21 eingerichtete Dienststellenausschuss für die Bediensteten mit Ausnahme der Universitätslehrer bleibt bis zum Ablauf der am Stichtag noch laufenden Funktionsperiode bestehen.“
  * § 135 Abs 5 Satz 2: „Ab dem Stichtag obliegt dem bestehenden Dienststellenausschuss für die Bediensteten mit Ausnahme der Universitätslehrer die Funktion des Betriebsrats für das allgemeine Universitätspersonal im Sinne des ArbVG.“
  * § 135 Abs 6: „Die Dienststellenausschüsse für die Universitätslehrer und die Dienststellenausschüsse für die Bediensteten mit Ausnahme der Universitätslehrer an den Universitäten gemäß § 6 Abs. 1 Z 1 bis 3 haben ab dem Zeitpunkt des vollen Wirksamwerdens dieses Bundesgesetzes auch die Funktion des entsprechenden Dienststellenausschusses an der Medizinischen Universität desselben Standorts wahrzunehmen.“
  * § 135 Abs 7: „Die bestehenden Personalvertretungsorgane haben vor Ablauf ihrer Funktionsperiode für die rechtzeitige Ausschreibung von Betriebsratswahlen zu sorgen.“
  * § 135 Abs 8 Satz 1: „Im Übrigen gelten für die Universitäten die Bestimmungen des ArbVG mit folgender Maßgabe:“
  * § 135 Abs 8 Z 1: „Eine Unterteilung in Arbeiter- und Angestelltenbetriebsrat findet nicht statt.“
  * § 135 Abs 8 Z 2 Satz 1: „Für die zur Dienstleistung zugewiesenen Beamtinnen und Beamten hat der Betriebsrat gleichzeitig die Funktion des Dienststellenausschusses im Sinne des § 9 des Bundes-Personalvertretungsgesetzes, BGBl. Nr. 133/1967, wahrzunehmen.“
  * § 135 Abs 8 Z 2 Satz 2: „Die der Universität zugewiesenen Beamtinnen und Beamten gehören darüber hinaus weiterhin dem Wirkungsbereich des zuständigen Zentralausschusses beim Bundesministerium für Frauen, Wissenschaft und Forschung an.“
  * § 135 Abs 9: „Der beim Bundesministerium eingerichtete Zentralausschuss für die Universitätslehrer und der Zentralausschuss für die Bediensteten mit Ausnahme der Universitätslehrer bleiben bis zum Ende der am Tag vor dem vollen Wirksamwerden dieses Bundesgesetzes laufenden Funktionsperiode bestehen, § 23 Abs. 2 lit. a und c des Bundes-Personalvertretungsgesetzes sind nicht anzuwenden.“
  * § 135 Abs 10 Satz 1: „Die Vorsitzenden der beiden in Abs. 3 genannten Betriebsräte jeder Universität gemäß § 6 Abs. 1 sind berechtigt, bei Bedarf zum Zweck des Erfahrungs- und Meinungsaustausches über die beruflichen, wirtschaftlichen, sozialen, kulturellen und gesundheitlichen Interessen der von diesen Betriebsräten zu vertretenden Arbeitnehmerinnen bzw. Arbeitnehmer zu einer Konferenz der Vorsitzenden der Betriebsräte für das wissenschaftliche und künstlerische Universitätspersonal bzw. einer Konferenz der Vorsitzenden der Betriebsräte für das allgemeine Universitätspersonal zusammenzutreten.“
  * § 135 Abs 10 Satz 2: „Nähere Regelungen treffen die betreffenden Vorsitzenden jeweils durch eine Geschäftsordnung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 135 in der Fassung vom 31. Dezember 2026; Abs 1, 3 bis 5 und 8 seit 1. Oktober 2021 (§ 143 Abs 61), Abs 10 seit 1. Mai 2024 (§ 143 Abs 95 Z 1). Die Abs 4 bis 7 und 9 betreffen den Übergang von den Dienststellenausschüssen 2004. Das Arbeitsverfassungsgesetz gilt für alle Arbeitnehmerinnen und Arbeitnehmer; seine Regeln stehen in den Modulen unter `ArbVG`.

## Rechtsprechung

Abgefragt am 31. Dezember 2026, Justiz (‚UG §135‘ und ‚UG 2002 §135‘), VwGH und VfGH (‚UniversitätsG 2002 §135‘). Treffer nur bei Justiz: RS0130468 betrifft § 115 (Pensionskasse), nicht die Wahl und Zusammensetzung des Betriebsrats, und ist hier nicht verwendet.

## Spannungen

## Befunde

**Annahmen:** Die Gruppen folgen § 94 (`UG.Angehoerige`): wissenschaftliches und allgemeines Universitätspersonal.

## Nicht modelliert

* @nicht-modelliert 20002128/p135/abs3/satz3: Die Zahl der begünstigten Behinderten, ab der Behindertenvertrauenspersonen zu wählen sind, steht in § 22a Behinderteneinstellungsgesetz.
* @nicht-modelliert 20002128/p135/abs4/satz1: Fortbestand der Dienststellenausschüsse bis zum Ende der 2004 laufenden Periode, abgelaufen.
* @nicht-modelliert 20002128/p135/abs4/satz2: Betriebsratsfunktion bis dahin, abgelaufen.
* @nicht-modelliert 20002128/p135/abs5/satz1: Fortbestand, abgelaufen.
* @nicht-modelliert 20002128/p135/abs5/satz2: Betriebsratsfunktion, abgelaufen.
* @nicht-modelliert 20002128/p135/abs6: Mitbetreuung der Medizinischen Universitäten bis zu den ersten Wahlen, abgelaufen.
* @nicht-modelliert 20002128/p135/abs7: Pflicht zur Ausschreibung der ersten Betriebsratswahlen, erfüllt.
* @nicht-modelliert 20002128/p135/abs8/satz1: Einleitungssatz.
* @nicht-modelliert 20002128/p135/abs9: Zentralausschüsse bis zum Ende der 2004 laufenden Periode, abgelaufen.
* @nicht-modelliert 20002128/p135/abs10/satz2: Geschäftsordnung der Konferenz durch die Vorsitzenden (Organisation).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 135 UG: welcher Betriebsrat, wahlberechtigte Krankenanstaltsärzte, Dienststellenausschuss für Beamte, Konferenz der Vorsitzenden | `uni_betriebsrat_zuordnung`

set_option autoImplicit false

namespace AustrianLawLean.UG.Betriebsrat

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 135 Abs 1 und 2: Gilt das Arbeitsverfassungsgesetz, und zwar mit der Universität als Betrieb (§ 34 ArbVG)? Für die
    Arbeitnehmerinnen und Arbeitnehmer der Universität ja.
    * @key 20002128/p135/abs1
    * @key 20002128/p135/abs2 -/
def arbvgGiltUniversitaetAlsBetrieb (arbeitnehmerDerUniversitaet : Bool) : Wertung :=
  if arbeitnehmerDerUniversitaet then .ja else .offen

/-- Welcher Betriebsrat? -/
inductive Organ where
  | wissenschaftlich
  | allgemein
  deriving DecidableEq, Repr

/-- § 135 Abs 3 Satz 1 und 2: Für welchen Betriebsrat ist die Person wahlberechtigt? Wissenschaftliches und künstlerisches
    Personal wählt den für das wissenschaftliche, allgemeines den für das allgemeine Personal. Ärztinnen und Ärzte zur
    ausschließlichen Aufgabenerfüllung in einer öffentlichen Krankenanstalt (§ 94 Abs 3 Z 5) wählen den wissenschaftlichen,
    obwohl sie zum allgemeinen Personal gehören. Wer in keine Gruppe des § 94 fällt, bleibt offen (`none`).
    * @key 20002128/p135/abs3/satz1
    * @key 20002128/p135/abs3/satz2 -/
def zustaendigerBetriebsrat (t : UG.Angehoerige.Taetigkeit) : Option Organ :=
  if t == .arztNurKrankenanstalt || UG.Angehoerige.wissenschaftlichesPersonal t == .ja then some .wissenschaftlich
  else if UG.Angehoerige.allgemeinesPersonal t == .ja then some .allgemein
  else none

/-- § 135 Abs 8 Z 1: Gibt es getrennte Betriebsräte für Arbeiter und Angestellte? Nein.
    * @key 20002128/p135/abs8/z1 -/
def arbeiterAngestelltenTrennung (universitaet : Bool) : Wertung := if universitaet then .nein else .offen

/-- § 135 Abs 8 Z 2: Für die zugewiesenen Beamtinnen und Beamten hat der Betriebsrat zugleich die Funktion des
    Dienststellenausschusses (§ 9 Bundes-Personalvertretungsgesetz); sie gehören außerdem weiter zum Zentralausschuss beim
    Ministerium.
    * @key 20002128/p135/abs8/z2/satz1
    * @key 20002128/p135/abs8/z2/satz2 -/
def personalvertretungDerBeamten (zurDienstleistungZugewiesen : Bool) : Wertung :=
  if zurDienstleistungZugewiesen then .ja else .offen

/-- § 135 Abs 10 Satz 1: Darf die oder der Vorsitzende bei Bedarf zu einer Konferenz der Vorsitzenden zusammentreten? Ja für
    die Vorsitzenden der beiden Betriebsräte nach Abs 3.
    * @key 20002128/p135/abs10/satz1 -/
def konferenzZulaessig (vorsitzNachAbs3 bedarf : Bool) : Wertung := if vorsitzNachAbs3 && bedarf then .ja else .offen

/-- **Wahl, Sonderfälle, Konferenz.** Die Vorsitzenden der Betriebsräte nach Abs 3 können auch Tagesordnungspunkte im
    Universitätsrat verlangen (§ 21 Abs 15, `UG.Universitaetsrat.betriebsratPunktVerlangbar`). -/
theorem uni_betriebsrat_zuordnung :
    arbvgGiltUniversitaetAlsBetrieb true = .ja ∧ arbvgGiltUniversitaetAlsBetrieb false = .offen ∧
    zustaendigerBetriebsrat .universitaetsprofessur = some .wissenschaftlich ∧
    zustaendigerBetriebsrat .dozentOderMitarbeiter = some .wissenschaftlich ∧
    zustaendigerBetriebsrat .arztInFacharztausbildung = some .wissenschaftlich ∧
    zustaendigerBetriebsrat .arztNurKrankenanstalt = some .wissenschaftlich ∧
    zustaendigerBetriebsrat .verwaltung = some .allgemein ∧ zustaendigerBetriebsrat .technik = some .allgemein ∧
    zustaendigerBetriebsrat .bibliothek = some .allgemein ∧ zustaendigerBetriebsrat .krankenpflege = some .allgemein ∧
    zustaendigerBetriebsrat .andere = none ∧ arbeiterAngestelltenTrennung true = .nein ∧
    arbeiterAngestelltenTrennung false = .offen ∧ personalvertretungDerBeamten true = .ja ∧
    personalvertretungDerBeamten false = .offen ∧ konferenzZulaessig true true = .ja ∧
    konferenzZulaessig true false = .offen ∧ konferenzZulaessig false true = .offen ∧
    UG.Universitaetsrat.betriebsratPunktVerlangbar true true true = .ja := by decide

end AustrianLawLean.UG.Betriebsrat
