import AustrianLawLean.VBG.Vertragsassistenten
import AustrianLawLean.VBG.SqmEntgelt

/-!
# Vertragsbedienstete in der Schulevaluation (§§ 58d, 58e VBG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Vertragsbedienstetengesetz 1948 (VBG, Gesetzesnummer `10008115`),
§ 58d (`NOR40274551`), § 58e (`NOR40220578`).

Ergänzend gelesen: § 48r Abs 4 VBG (`NOR40274540`), §§ 48v und 48x VBG (über `VBG.SqmEntgelt`).

Personenkreis: Vertragsbedienstete des Bundes in der Schulevaluation. Nicht Beamtinnen und Beamte, nicht Lehrpersonen an Schulen, nicht Landes-
und Gemeindebedienstete.

Zitate:
* **§ 58d Abs 3 Satz 1 VBG:** „Die Besetzung einer Planstelle in der Schulevaluation erfolgt vorerst durch eine sechsmonatige Dienstzuteilung.“
* **§ 58d Abs 7 VBG:** „Die Bestimmungen betreffend Dienstverhältnisse auf Probe sind auf Vertragsbedienstete in der Schulevaluation nicht
  anzuwenden. § 20 Abs. 1 Z 1 iVm § 50a BDG 1979 und § 29g sind auf die Dienstzeit der Vertragsbediensteten in der Schulevaluation nicht
  anzuwenden.“
* **§ 58d Abs 9 VBG:** „Die Voraussetzungen für die Verwendung in der Schulevaluation richten sich nach § 48r Abs. 4 mit der Maßgabe, dass an die
  Stelle der mindestens fünfjährigen erfolgreichen Lehr- und/oder Schulleitungspraxis eine mindestens zehnjährige entsprechende Praxis tritt und auch
  Zeiten in der Entlohnungsgruppe sqm anzurechnen sind. Zeiten der Aufsichtsführung über die dem Bundesministerium für Bildung direkt unterstehenden
  Schulen (Zentrallehranstalten) sind Zeiten in der Entlohnungsgruppe sqm gleichgestellt.“
* **§ 58e VBG:** „Für Vertragsbedienstete in der Schulevaluation sind die §§ 48v und 48x anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, „VBG §58d“ am 2. Jänner 2027: 0 Rechtssätze. § 58e nicht abgefragt.
Die Monatsentgelte gelten seit 1. Juli 2026; für frühere Tage keine Antwort. VwGH und VfGH nicht abgefragt, Entscheidungstexte nicht
durchsucht.

## Spannungen

* Keine aus Rechtsprechung oder Materialien erhoben.

## Befunde

* Für die Schulevaluation braucht es doppelt so viele Jahre Praxis wie für das Schulqualitätsmanagement (`vbg_sev_praxis_zehn_jahre`).

## Annahmen und Lesarten

* § 58d Abs 9: Zeiten in der Entlohnungsgruppe sqm und die Aufsichtszeiten an Zentrallehranstalten zählen zur Praxis dazu; Monate werden addiert.
* „Erfolgreiche“ Praxis ist eine Wertung.
* Ob das Dienstverhältnis auf Probe betreffende Bestimmungen im Einzelfall auch die Probezeit des § 4 Abs 3 VBG erfassen, entscheidet die Eingabe der
  Regel als Probebestimmung.

## Nicht modelliert

* @nicht-modelliert p58d/abs1: Anwendungsbereich des Abschnitts; er ist der Personenkreis dieses Moduls.
* @nicht-modelliert p58d/abs2/satz2: Anwendung des Ausschreibungsgesetzes 1989 mit Begutachtungskommission im Einzelfall; das AusG ist nicht formalisiert. Die Ausschreibung selbst ist Eingabe von `besetzung`.
* @nicht-modelliert p58d/abs4/satz2: Außenstelle außerhalb von Wien; Organisationsermessen.
* @nicht-modelliert p58d/abs6/satz2: Verordnungsermächtigung zu Umfang und Inhalt der Weiterbildung; die Verordnung ist nicht gelesen.

## Mutation

32 von 33 gültigen Mutanten getötet; der Überlebende ändert den Musterwert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 58d, 58e VBG (Schulevaluation: Besetzung, Dienstrecht, Entgelt, Voraussetzungen) | `vbg_sev_praxis_zehn_jahre`

namespace AustrianLawLean.VBG.Schulevaluation

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.VBG.Vertragsassistenten (Stelle)

/-! ## Besetzung (§ 58d Abs 1 bis 4) -/

/-- § 58d Abs 2 Satz 1: Vor der Besetzung braucht es eine öffentliche Ausschreibung; ohne sie ist die Besetzung nicht ordnungsgemäß, mit ihr
    folgt daraus allein noch nichts. @key p58d/abs2/satz1 -/
def besetzung (oeffentlichAusgeschrieben : Bool) : Wertung := if oeffentlichAusgeschrieben then .offen else .nein

/-- Was im Monat `monat` nach Beginn gilt. -/
inductive Phase
  | dienstzuteilungMitAusbildung | danach
  deriving DecidableEq, Repr

/-- § 58d Abs 3: Zuerst sechs Monate Dienstzuteilung mit theoretischer und praktischer Ausbildung. `vergangen`: volle Monate seit Beginn.
    @key p58d/abs3/satz1 @key p58d/abs3/satz2 -/
def phase (vergangen : Nat) : Phase := if vergangen < 6 then .dienstzuteilungMitAusbildung else .danach

/-- § 58d Abs 4 Satz 1: Dienststelle ist die Zentralstelle. @key p58d/abs4/satz1 -/
def dienststelle : String := "Zentralstelle"

example : besetzung true = .offen ∧ besetzung false = .nein ∧
    phase 0 = .dienstzuteilungMitAusbildung ∧ phase 5 = .dienstzuteilungMitAusbildung ∧ phase 6 = .danach ∧
    dienststelle = "Zentralstelle" := by decide

/-! ## Aufgaben (§ 58d Abs 5 und 6) -/

/-- § 58d Abs 5 Satz 1: Bei der Vergabe der Qualitätsbeurteilung ist die Schulevaluation selbstständig und unabhängig; eine Weisung dazu gibt
    es nicht. Über andere Aufgaben sagt der Satz nichts. @key p58d/abs5/satz1 -/
def weisungsgebunden (qualitaetsbeurteilung : Bool) : Wertung := if qualitaetsbeurteilung then .nein else .offen

/-- § 58d Abs 5 Satz 2: Sind die Mindestqualitätsstandards (§ 5 Abs 2 BD-EG) unterschritten, ist umgehend die Schulaufsicht zu verständigen;
    sonst folgt aus dem Satz nichts. @key p58d/abs5/satz2 -/
def schulaufsichtVerstaendigen (standardsUnterschritten : Bool) : Wertung := if standardsUnterschritten then .ja else .offen

/-- § 58d Abs 6 Satz 1: Weiterbildung ist Pflicht. @key p58d/abs6/satz1 -/
def weiterbildungPflicht : Bool := true

example : weisungsgebunden true = .nein ∧ weisungsgebunden false = .offen ∧ schulaufsichtVerstaendigen true = .ja ∧
    schulaufsichtVerstaendigen false = .offen ∧ weiterbildungPflicht = true := by decide

/-! ## Dienstrecht (§ 58d Abs 7 und 8) -/

/-- Eine Regel, deren Anwendung § 58d Abs 7 ausschließen kann. -/
inductive Regel
  /-- Bestimmungen betreffend Dienstverhältnisse auf Probe. -/
  | probe
  /-- § 20 Abs 1 Z 1 VBG mit § 50a BDG. -/
  | herabsetzung20Abs1Z1
  | paragraf29g
  | andere
  deriving DecidableEq, Repr

/-- § 58d Abs 7: Ist die Regel auf Vertragsbedienstete in der Schulevaluation anzuwenden? Nein für die drei genannten; sonst sagt der Absatz
    nichts. @key p58d/abs7/satz1 @key p58d/abs7/satz2 -/
def anzuwenden : Regel → Wertung
  | .probe | .herabsetzung20Abs1Z1 | .paragraf29g => .nein
  | .andere => .offen

/-- § 58d Abs 8: Verwendungsbezeichnung. @key p58d/abs8 -/
def verwendungsbezeichnung (weiblich : Bool) : String := if weiblich then "Schulevaluatorin" else "Schulevaluator"

example : anzuwenden .probe = .nein ∧ anzuwenden .herabsetzung20Abs1Z1 = .nein ∧ anzuwenden .paragraf29g = .nein ∧ anzuwenden .andere = .offen ∧
    verwendungsbezeichnung true = "Schulevaluatorin" ∧ verwendungsbezeichnung false = "Schulevaluator" := by decide

/-! ## Entgelt (§ 58e mit §§ 48v, 48x) -/

/-- § 58e mit § 48v Abs 1: Monatsentgelt in Cent wie im Schulqualitätsmanagement (`VBG.SqmEntgelt.monatsentgelt`); Vorrückung nach
    `VBG.SqmEntgelt.stufe`. @key p58e/t1 -/
def monatsentgelt (tag : Datum) (stufe : Nat) : Option Nat := AustrianLawLean.VBG.SqmEntgelt.monatsentgelt tag stufe

/-- § 58e mit § 48x Abs 1: Vergütung in Cent (abgerundet, aufgerundet); Anspruch, Ruhen und Teilzeit nach § 48x Abs 2 wie dort.
    @key p58e/t1 -/
def verguetung (entgeltCent : Nat) : Nat × Nat := AustrianLawLean.VBG.SqmEntgelt.verguetung entgeltCent

example : monatsentgelt ⟨2027, 1, 1⟩ 1 = some 727490 ∧ monatsentgelt ⟨2027, 1, 1⟩ 4 = none ∧ monatsentgelt ⟨2026, 6, 30⟩ 1 = none ∧
    verguetung 727490 = (25462, 25463) := by decide +kernel

/-! ## Voraussetzungen (§ 58d Abs 9) -/

/-- Angaben zu den Voraussetzungen für die Verwendung. -/
structure Person where
  /-- Monate Lehr- oder Schulleitungspraxis. -/
  praxisMonate : Nat
  /-- Monate in der Entlohnungsgruppe sqm. -/
  sqmMonate : Nat
  /-- Monate der Aufsichtsführung über Zentrallehranstalten. -/
  aufsichtZentrallehranstaltMonate : Nat
  /-- Die Praxis war erfolgreich. -/
  erfolgreich : Wertung
  /-- Die übrigen Erfordernisse des § 48r Abs 4 (Z 1 Ausbildung, Z 3 Minderheitenschulwesen). -/
  uebrigeErfordernisse : Wertung

/-- § 58d Abs 9: Praxis in Monaten, samt sqm-Zeiten und gleichgestellter Aufsichtsführung. @key p58d/abs9/satz2 -/
def praxisMonateGesamt (p : Person) : Nat := p.praxisMonate + p.sqmMonate + p.aufsichtZentrallehranstaltMonate

/-- § 58d Abs 9 Satz 1: Sind die Voraussetzungen erfüllt? Mindestens zehn Jahre erfolgreiche Praxis und die übrigen Erfordernisse des § 48r Abs 4.
    @key p58d/abs9/satz1 -/
def voraussetzungen (p : Person) : Wertung :=
  ((Wertung.ofBool (120 ≤ praxisMonateGesamt p)).und p.erfolgreich).und p.uebrigeErfordernisse

def personMuster : Person :=
  { praxisMonate := 120, sqmMonate := 0, aufsichtZentrallehranstaltMonate := 0, erfolgreich := .ja, uebrigeErfordernisse := .ja }

/-- § 58d Abs 9: Unter 120 Monaten Praxis fehlt eine Voraussetzung, auch wenn alles andere erfüllt ist. -/
theorem vbg_sev_praxis_zehn_jahre (p : Person) (h : praxisMonateGesamt p < 120) : voraussetzungen p = .nein := by
  have h1 : decide (120 ≤ praxisMonateGesamt p) = false := decide_eq_false (by omega)
  unfold voraussetzungen
  rw [h1]
  cases p.erfolgreich <;> cases p.uebrigeErfordernisse <;> rfl

example : voraussetzungen personMuster = .ja ∧ voraussetzungen { personMuster with praxisMonate := 119 } = .nein ∧
    voraussetzungen { personMuster with praxisMonate := 100, sqmMonate := 12, aufsichtZentrallehranstaltMonate := 8 } = .ja ∧
    voraussetzungen { personMuster with praxisMonate := 100, sqmMonate := 12, aufsichtZentrallehranstaltMonate := 7 } = .nein ∧
    voraussetzungen { personMuster with erfolgreich := .offen } = .offen ∧
    voraussetzungen { personMuster with uebrigeErfordernisse := .nein } = .nein ∧ voraussetzungen ⟨120, 0, 0, .ja, .ja⟩ = .ja := by decide

end AustrianLawLean.VBG.Schulevaluation
