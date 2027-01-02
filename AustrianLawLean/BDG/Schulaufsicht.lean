import AustrianLawLean.Grundlagen.Datum

/-!
# Bundesbeamte: Schulqualitätsmanagement, Bildungsregion und Schulevaluation (§§ 225 bis 227b BDG 1979)

Fassung: Gesetzesnummer `10008470`. § 225 (`NOR40274191`), § 226 (`NOR40274192`), § 227 (`NOR40220044`), § 227a (`NOR40212024`),
§ 227b (`NOR40274193`).
RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Dienstrechtsgesetz 1979 (BDG 1979). Die Fassungsliste zum 1. September 2028
nennt für diese Paragrafen dieselben Dokumente; eine Novelle vom Dezember 2026 dazu zeigt sie nicht.
Personenkreis: Beamtinnen und Beamte des Bundes im Schulqualitätsmanagement und in der Schulevaluation (früher Schul- und
Fachinspektion); nicht Vertragsbedienstete, Landes- und Gemeindebeamte, Richterinnen und Richter.

Zitate:
* **§ 225 Abs 8 Satz 1 BDG:** „Kann eine Beamtin oder ein Beamter des Schulqualitätsmanagements ihre oder seine Funktion für die Dauer von mindestens drei Monaten vorübergehend nicht wahrnehmen, darf ohne Durchführung eines Ausschreibungsverfahrens eine Lehrperson vorläufig mit der Funktion Schulqualitätsmanagement betraut werden.“
* **§ 227 Abs 1 BDG:** „Die §§ 10 bis 12 sind auf das Dienstverhältnis der Beamtinnen und Beamten des Schulqualitätsmanagements nicht anzuwenden.“
* **§ 227b Abs 10 Satz 1 BDG:** „… dass an die Stelle der mindestens fünfjährigen erfolgreichen Lehr- und/oder Schulleitungspraxis eine mindestens zehnjährige entsprechende Praxis tritt …“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Nicht abgefragt.

## Annahmen und Lesarten

* „mindestens drei Monate“ und „mindestens einem Monat“ sind vorhergesehene Dauern in Monaten.
* § 226 Abs 4 nennt nur die erstmalige Besetzung; für spätere Besetzungen sagt der Absatz nichts.

## Nicht modelliert

* Die Ernennungserfordernisse der Anlage 1 Z 28 (`AustrianLawLean.BDG.Anlage1LehrDienst`) und die Verordnungen nach
  § 225 Abs 5 und 7 (nicht gelesen).
* Das Ausschreibungsgesetz 1989, soweit es hier nur verwiesen wird.

Mutationsprüfung (`tools/mutiere.py`): 47 gültige Mutanten, alle getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 225 bis 227b BDG (Schulqualitätsmanagement, Schulevaluation) | `bdg_sqm_keine_kuendigung_nach_10`, `bdg_evaluation_praxis_zehn_jahre`, `bdg_betrauung_sqm_ab_drei_monaten`

namespace AustrianLawLean.BDG.Schulaufsicht

open AustrianLawLean.Grundlagen

/-- Verwendung im Sinne der §§ 225 bis 227b. -/
inductive Bereich where
  /-- Schulqualitätsmanagement. -/
  | sqm
  /-- Leitung einer Bildungsregion. -/
  | bildungsregion
  /-- Schulevaluation. -/
  | evaluation
  /-- Andere Verwendung. -/
  | andere
  deriving DecidableEq, Repr

/-- Paragrafen des Allgemeinen Teils, die § 227 und § 227b Abs 7 ausschließen. -/
inductive Regel where
  /-- §§ 10 bis 12 (Kündigung, Definitivstellung). -/
  | p10bis12
  /-- § 50a. -/
  | p50a
  /-- § 78a. -/
  | p78a
  deriving DecidableEq, Repr

/-- § 227 Abs 1 und 2, § 227b Abs 7: Welche Regeln des Allgemeinen Teils sind für die Verwendung ausgeschlossen? Die Leitung einer
    Bildungsregion ist Teil des Schulqualitätsmanagements (§ 225 Abs 3, § 226 Abs 4) und hier wie dieses behandelt.
    @key p227/abs1 @key p227/abs2 @key p227b/abs7/satz1 @key p227b/abs7/satz2 -/
def ausgenommen : Bereich → List Regel
  | .sqm | .bildungsregion | .evaluation => [.p10bis12, .p50a, .p78a]
  | .andere => []

/-- Befund: Die Regeln über Probezeit und Kündigung (§§ 10 bis 12) gelten für das Schulqualitätsmanagement und die Schulevaluation nicht. -/
theorem bdg_sqm_keine_kuendigung_nach_10 :
    Regel.p10bis12 ∈ ausgenommen .sqm ∧ Regel.p10bis12 ∈ ausgenommen .evaluation ∧ Regel.p10bis12 ∉ ausgenommen .andere := by decide

example : ausgenommen .bildungsregion = [.p10bis12, .p50a, .p78a] ∧ ausgenommen .andere = [] := by decide

/-- § 225 Abs 2: Verwendungsgruppe des Schulqualitätsmanagements.
    @key p225/abs2 -/
def verwendungsgruppe : Bereich → Option String
  | .sqm => some "SQM"
  | _ => none

example : verwendungsgruppe .sqm = some "SQM" ∧ verwendungsgruppe .evaluation = none := by decide

/-- § 225 Abs 8 Satz 1 und § 226 Abs 3 Satz 1: Vorläufige Betrauung ohne Ausschreibung bei vorübergehender Verhinderung.
    `geeignet`: die betraute Person gehört zum genannten Kreis (Lehrperson; bei der Bildungsregion SQM, SI 1, SI 2 oder Fachinspektion).
    `none` für die Schulevaluation.
    @key p225/abs8/satz1 @key p226/abs3/satz1 -/
def vorlaeufigeBetrauung (b : Bereich) (verhinderungMonate : Nat) (geeignet : Bool) : Option Bool :=
  match b with
  | .sqm => some (geeignet && decide (3 ≤ verhinderungMonate))
  | .bildungsregion => some (geeignet && decide (1 ≤ verhinderungMonate))
  | .evaluation | .andere => none

/-- Befund: Für das Qualitätsmanagement erst ab drei Monaten Verhinderung, für die Leitung der Bildungsregion schon ab einem. -/
theorem bdg_betrauung_sqm_ab_drei_monaten :
    vorlaeufigeBetrauung .sqm 2 true = some false ∧ vorlaeufigeBetrauung .sqm 3 true = some true ∧
    vorlaeufigeBetrauung .bildungsregion 1 true = some true ∧ vorlaeufigeBetrauung .bildungsregion 0 true = some false := by decide

example : vorlaeufigeBetrauung .sqm 12 false = some false ∧ vorlaeufigeBetrauung .bildungsregion 12 false = some false ∧
    vorlaeufigeBetrauung .evaluation 12 true = none ∧ vorlaeufigeBetrauung .andere 12 true = none := by decide

/-- Zuständigkeit für die Betrauung. -/
inductive Zustaendig where
  | bildungsdirektion
  | bundesminister
  deriving DecidableEq, Repr

/-- § 225 Abs 8 Satz 2 und § 226 Abs 3 Satz 2: Bis zu einem Jahr insgesamt die Bildungsdirektion, darüber hinaus das Ministerium.
    @key p225/abs8/satz2 @key p226/abs3/satz2 -/
def betrauungZustaendig (gesamtMonate : Nat) : Zustaendig := if gesamtMonate ≤ 12 then .bildungsdirektion else .bundesminister

example : betrauungZustaendig 12 = .bildungsdirektion ∧ betrauungZustaendig 13 = .bundesminister := by decide

/-- § 226 Abs 2 Satz 1: Die Funktion Leitung einer Bildungsregion ist zunächst auf fünf Jahre wirksam; Tag, an dem die Frist endet
    (gleiche Benennung).
    @key p226/abs2/satz1 -/
def leitungBildungsregionEnde (wirksam : Datum) : Datum := wirksam.plusJahre 5

/-- § 226 Abs 4 Satz 1: Kommt eine Person für die erstmalige Besetzung in Betracht? `none`, wenn es nicht die erstmalige ist.
    @key p226/abs4/satz1 -/
def erstbesetzungBildungsregion (erstmalig si1OderSi2 betrauteSchulinspektion : Bool) : Option Bool :=
  if !erstmalig then none else some (si1OderSi2 || betrauteSchulinspektion)

example : leitungBildungsregionEnde ⟨2027, 9, 1⟩ = ⟨2032, 9, 1⟩ := by decide
example : erstbesetzungBildungsregion true true false = some true ∧
    erstbesetzungBildungsregion true false true = some true ∧ erstbesetzungBildungsregion true false false = some false ∧
    erstbesetzungBildungsregion false true true = none := by decide

/-- § 227b Abs 3: Die Besetzung beginnt mit einer Dienstzuteilung von sechs Monaten, in der die Ausbildung zu absolvieren ist; Ende nach
    gleicher Benennung.
    @key p227b/abs3/satz1 @key p227b/abs3/satz2 -/
def zuteilungEnde (beginn : Datum) : Datum := beginn.plusMonate 6

example : zuteilungEnde ⟨2027, 3, 1⟩ = ⟨2027, 9, 1⟩ := by decide

/-- § 227 Abs 3 und § 227b Abs 8: Eine Landeslehrperson, die vor dem 1. Jänner 2005 in ein öffentlich-rechtliches Dienstverhältnis zu einem
    Land aufgenommen wurde und seither ununterbrochen darin steht, ist mit ihrer Zustimmung auf eine Planstelle zu ernennen.
    @key p227/abs3 @key p227b/abs8 -/
def landeslehrpersonZuErnennen (aufnahme : Datum) (ununterbrochen zustimmung : Bool) : Bool :=
  aufnahme.lt ⟨2005, 1, 1⟩ && ununterbrochen && zustimmung

example : landeslehrpersonZuErnennen ⟨2004, 12, 31⟩ true true = true ∧ landeslehrpersonZuErnennen ⟨2005, 1, 1⟩ true true = false ∧
    landeslehrpersonZuErnennen ⟨2004, 12, 31⟩ false true = false ∧ landeslehrpersonZuErnennen ⟨2004, 12, 31⟩ true false = false := by decide

/-- § 227b Abs 10: Nötige Praxisjahre für die Schulevaluation: zehn statt fünf; Zeiten in SQM, SI 1 und SI 2 sowie in der Aufsicht über die
    Zentrallehranstalten zählen mit.
    @key p227b/abs10/satz1 @key p227b/abs10/satz2 -/
def evaluationPraxisErfuellt (lehrUndLeitungspraxisJahre aufsichtJahre : Nat) : Bool := decide (10 ≤ lehrUndLeitungspraxisJahre + aufsichtJahre)

/-- Befund: Für die Schulevaluation braucht es zehn Jahre. -/
theorem bdg_evaluation_praxis_zehn_jahre : evaluationPraxisErfuellt 9 0 = false ∧ evaluationPraxisErfuellt 10 0 = true ∧
    evaluationPraxisErfuellt 6 4 = true ∧ evaluationPraxisErfuellt 6 3 = false := by decide

/-- Amtstitel (§§ 227a, 227b Abs 9). -/
inductive Titeltraeger where
  | sqm
  /-- Mit Funktion Leitung einer Bildungsregion (mit Regionszusatz). -/
  | leitungRegion
  /-- Bestellte Schulinspektion nach dem Minderheiten-Schulgesetz. -/
  | minderheitenInspektion
  /-- Zur Landesschulinspektion nach § 32 Abs 3 des Kärntner Minderheiten-Schulgesetzes bestellt. -/
  | landesschulinspektion
  | evaluation
  deriving DecidableEq, Repr

/-- § 227a und § 227b Abs 9: Amtstitel.
    @key p227a/abs1 @key p227a/abs2/satz1 @key p227a/abs2/satz2 @key p227b/abs9 -/
def amtstitel : Titeltraeger → String
  | .sqm => "Schulqualitätsmanagerin oder Schulqualitätsmanager"
  | .leitungRegion => "Leiterin oder Leiter der Bildungsregion"
  | .minderheitenInspektion => "Schulinspektorin oder Schulinspektor"
  | .landesschulinspektion => "Landesschulinspektorin oder Landesschulinspektor"
  | .evaluation => "Schulevaluatorin oder Schulevaluator"

example : amtstitel .sqm = "Schulqualitätsmanagerin oder Schulqualitätsmanager" ∧ amtstitel .leitungRegion = "Leiterin oder Leiter der Bildungsregion" ∧
    amtstitel .minderheitenInspektion = "Schulinspektorin oder Schulinspektor" ∧
    amtstitel .landesschulinspektion = "Landesschulinspektorin oder Landesschulinspektor" ∧
    amtstitel .evaluation = "Schulevaluatorin oder Schulevaluator" := by decide

/-! ## Nicht modellierte Stellen

@nicht-modelliert p225/abs1: Anwendungsbereich des Abschnitts
@nicht-modelliert p225/abs3/satz1: Ausschreibung durch das Bildungsministerium vor jeder Besetzung; die Regel hat keine Ausnahme und keine Rechnung
@nicht-modelliert p225/abs3/satz2: Berücksichtigung der Schularten in der Ausschreibung
@nicht-modelliert p225/abs3/satz3: Ausschreibungsgesetz 1989 mit Bildungsdirektion und Pädagogischem Dienst in der Begutachtungskommission
@nicht-modelliert p225/abs3/z1: Zusammensetzung der Begutachtungskommission
@nicht-modelliert p225/abs3/z2: Zusammensetzung der Begutachtungskommission
@nicht-modelliert p225/abs3/s1/satz1: Kann-Befugnis zur Prüfung durch die Dienstbehörde
@nicht-modelliert p225/abs3/s1/satz2: Zustimmung der Landeslehrperson zur Einholung der Information
@nicht-modelliert p225/abs3/s1/satz3: Zuständigkeit für die Auswahl
@nicht-modelliert p225/abs4: Dienststelle ist die Bildungsdirektion oder ihre Außenstelle
@nicht-modelliert p225/abs5: Aufgaben und Verordnungsermächtigung
@nicht-modelliert p225/abs6: Aufgaben nach dem Minderheiten-Schulgesetz
@nicht-modelliert p225/abs7: Weiterbildungspflicht; Umfang durch Verordnung (nicht gelesen)
@nicht-modelliert p226/abs1: Aufgaben der Leitung der Bildungsregion
@nicht-modelliert p226/abs2/satz2: sinngemäße Anwendung des § 207h Abs 3 mit der Weiterbildung nach § 225 Abs 7
@nicht-modelliert p226/abs4/satz2: Hinweis in der Ausschreibung
@nicht-modelliert p227/abs4: Bedachtnahme auf SI 1, SI 2, SQM und Schulevaluation bei Planstellen nach § 3, ohne Rechtsfolge
@nicht-modelliert p227b/abs1: Anwendungsbereich des Abschnitts
@nicht-modelliert p227b/abs2/satz1: öffentliche Ausschreibung vor jeder Besetzung, ohne Ausnahme und ohne Rechnung
@nicht-modelliert p227b/abs2/satz2: Ausschreibungsgesetz mit Begutachtungskommission im Einzelfall
@nicht-modelliert p227b/abs4: Dienststelle Zentralstelle und mögliche Außenstelle
@nicht-modelliert p227b/abs5: Unabhängigkeit bei der Qualitätsbeurteilung und Folgeprozess nach § 5 Abs 2 BD-EG
@nicht-modelliert p227b/abs6: Weiterbildungspflicht; Umfang durch Verordnung
-/

end AustrianLawLean.BDG.Schulaufsicht
