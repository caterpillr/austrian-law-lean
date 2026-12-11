import AustrianLawLean.NOeKGG.Besuch

/-!
# Verwaltungsstrafe gegen Eltern bei Verletzung der Kindergartenpflicht (§ 37 Abs 2, § 21 Abs 1 NÖ KG 2006)

Fassung: RIS, Landesrecht Niederösterreich, geltende Fassung am 5. Dezember 2026 (CC BY 4.0). NÖ
Kindergartengesetz 2006 (Gesetzesnummer 20000776): § 37 (`LNO40077890`, seit 1. September 2025),
§ 21 (`LNO40077874`, seit 1. September 2025). Das RIS führt keine amtliche Abkürzung; hier „NÖ KG
2006“. Spätere Fassungen sind mit `--datum 2028-09-02` nicht kundgemacht.

Zitate:
* **§ 37 Abs 2 NÖ KG 2006:** „Wer als Elternteil (Erziehungsberechtigter) gegen Verpflichtungen
  gemäß § 19a Abs. 1, 2, 5, 6 oder 8 oder § 21 Abs. 1 verstößt, begeht eine Verwaltungsübertretung
  und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu € 2.500,–, im Falle der
  Uneinbringlichkeit mit einer Ersatzfreiheitsstrafe bis zu sechs Wochen, zu bestrafen.“
* **§ 21 Abs 1 (Auszug):** „Die Eltern (Erziehungsberechtigten) übernehmen mit der Aufnahme ihres
  Kindes in den Kindergarten grundsätzliche Pflichten: - die Betreuungs- und Bildungsarbeit in
  Zusammenarbeit mit der Elementarpädagogin/dem Elementarpädagogen zu unterstützen, - eine möglichst
  enge Zusammenarbeit hinsichtlich der Bildung, Förderung und Betreuung der Kinder zu pflegen, -
  grundlegende Verhaltensregeln einzuhalten; diese sind insbesondere der respektvolle Umgang zwischen
  Eltern (Erziehungsberechtigten) und dem Kindergartenpersonal, - der Einladung der Kindergartenleitung
  bzw. der gruppenführenden Elementarpädagogin/des gruppenführenden Elementarpädagogen zu einem
  Elterngespräch verpflichtend nachzukommen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Der Wortlaut der
verwiesenen Absätze von § 19a steht in `NOeKGG/Pflichtjahr.lean` und `NOeKGG/Besuch.lean`.

## Rechtsprechung

Abgefragt am 5. Dezember 2026 beim VwGH (`"Kindergartengesetz"`, `"Kindergartengesetz §19a"`),
beim Lvwg (`"Kindergarten"`, `"Besuchspflicht Kindergarten"`) und beim VfGH (`"Kindergarten"`):
null Treffer (das Werkzeug kann nicht auf Niederösterreich einschränken). Keine Rechtsprechung
gefunden; alles hier ist Wortlaut.

## Befunde

* **Nur fünf Pflichten sind strafbewehrt (`nur_fuenf_absaetze_erfasst`):** § 37 Abs 2 nennt
  § 19a Abs 1, 2, 5, 6 und 8 sowie § 21 Abs 1. Nicht genannt sind die Ausnahmen (Abs 3), das
  Feststellungsverfahren (Abs 4), die Aufgaben im Pflichtjahr (Abs 7), Kinder mit Behinderung
  (Abs 9) und Abs 10.
* **Ohne Pflicht nur § 21 Abs 1 (`ohne_pflicht_nur_elternpflichten`):** Für ein Kind, das nicht nach
  § 19a Abs 1 besuchspflichtig ist, kann nur noch ein Verstoß gegen § 21 Abs 1 bestraft werden.
* **Alles Strafbare ist erfasst (`verletzt_ist_erfasst`):** Jede im Modell festgestellte Verletzung
  fällt unter § 37 Abs 2.
* **Höchstgrenze, keine Untergrenze:** Der Wortlaut nennt nur „bis zu € 2.500“ und sechs Wochen
  Ersatzfreiheitsstrafe, keinen Mindestbetrag (`hoechststrafe_cent`). Der Vergleich mit der
  Schulpflicht steht in `NOeKGG/Anschluss.lean`.

**Annahmen:** (1) Das Modell stellt die Verletzung fest, aus den Tatsachen des Aufrufers (Erfüllungsart,
Ausmaß, Fernbleiben, Anzeige). Ob verschuldet, wie hoch die Strafe im Rahmen ausfällt und ob mehrere
Verstöße zu einer oder mehreren Strafen führen, ist nicht modelliert. (2) Ein Verstoß gegen § 19a
Abs 1 liegt vor, wenn gar nicht erfüllt wird (`erfuellung = none`); Abs 5 nur beim Besuch eines
Kindergartens (nicht bei Tagesbetreuungseinrichtung oder häuslicher Erziehung). (3) Abs 6 und Abs 8
gelten nur für ein besuchspflichtiges Kind (Parameter `verpflichtet`, aus `Pflichtjahr.status`).

## Nicht modelliert

* Strafbemessung (VStG), Verschulden, Verjährung, Zuständigkeit (Bezirksverwaltungsbehörde),
  Ersatzfreiheitsstrafe über die Dauer hinaus, Mehrfachtäter.
* Ein Verstoß gegen Abs 2 für sich (die Erfüllung nach Abs 2 ist zugelassen, ein Verstoß dagegen
  etwa nach Vorschreibung mit Bescheid nach Abs 8 ist nicht abgebildet).
* Die Folge der Verpflichtungen des § 21 Abs 1 im Einzelnen (nur als ein Parameter).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOeKGG.Strafe

open Pflichtjahr Besuch

/-- Die in § 37 Abs 2 genannten oder nicht genannten Pflichten. -/
inductive Norm where
  /-- Absatz `n` des § 19a. -/
  | p19a (abs : Nat)
  /-- § 21 Abs 1. -/
  | p21Abs1
  deriving DecidableEq, Repr

/-- § 37 Abs 2: Strafbewehrt sind § 19a Abs 1, 2, 5, 6 und 8 sowie § 21 Abs 1. -/
def Norm.erfasst : Norm → Bool
  | .p19a n => n == 1 || n == 2 || n == 5 || n == 6 || n == 8
  | .p21Abs1 => true

/-- Höchstgrenze der Geldstrafe in Cent: „bis zu € 2.500“. -/
def hoechststrafeCent : Nat := 250000

/-- Ersatzfreiheitsstrafe: „bis zu sechs Wochen“. -/
def ersatzfreiheitsstrafeWochen : Nat := 6

/-- Die Tatsachen zum Verhalten der Eltern in einem Kindergartenjahr. -/
structure Eltern where
  /-- Wie die Pflicht erfüllt wird; `none` heißt gar nicht. -/
  erfuellung : Option Erfuellung := some .kindergarten
  /-- Besuchstage pro Woche (für Abs 5, nur beim Kindergarten). -/
  tage : Nat := 5
  /-- Besuchsstunden pro Woche (für Abs 5). -/
  stunden : Nat := 20
  /-- Anzeige bei häuslicher Erziehung (für Abs 8). -/
  haeuslich : Haeuslich := {}
  /-- Die Fehltage im Kindergartenjahr (für Abs 6). -/
  fernbleiben : List Fernbleiben := []
  /-- § 21 Abs 1: Eine der Elternpflichten wurde verletzt (Parameter). -/
  elternpflichtenVerletzt : Bool := false
  deriving DecidableEq, Repr

/-- Die verletzten Pflichten. `verpflichtet` heißt: Das Kind ist nach § 19a Abs 1 besuchspflichtig
    (`Pflichtjahr.status = .verpflichtet`). **Achtung:** Bei `Pflichtjahr.Status.ausnahmeOffen` (Gefährdung oder Störung nach Z 3 offen)
    steht die Pflicht nicht fest; dann darf der Aufrufer nicht `false` einsetzen, denn `false` hieße „keine Verletzung“ (`beurteile`
    kennt keinen Offen-Ausgang). -/
def verletzt (verpflichtet : Bool) (e : Eltern) : List Norm :=
  (if verpflichtet && e.erfuellung.isNone then [Norm.p19a 1] else []) ++
  (if verpflichtet && e.erfuellung == some .kindergarten && !ausmassErfuellt e.tage e.stunden
    then [Norm.p19a 5] else []) ++
  (if verpflichtet && e.fernbleiben.any verstoss then [Norm.p19a 6] else []) ++
  (if verpflichtet && e.erfuellung == some .haeuslichOderTagesmutter &&
      haeuslichLage e.haeuslich == .anzeigeFehlt then [Norm.p19a 8] else []) ++
  (if e.elternpflichtenVerletzt then [Norm.p21Abs1] else [])

/-- Das Ergebnis der Prüfung nach § 37 Abs 2. -/
inductive Ergebnis where
  /-- Keine der in § 37 Abs 2 genannten Pflichten ist verletzt. -/
  | keineVerletzung
  /-- Verwaltungsübertretung: Geldstrafe bis 2.500 Euro, Ersatzfreiheitsstrafe bis zu sechs Wochen;
      mit den verletzten Pflichten. -/
  | verwaltungsuebertretung (normen : List Norm)
  deriving DecidableEq, Repr

/-- § 37 Abs 2. -/
def beurteile (verpflichtet : Bool) (e : Eltern) : Ergebnis :=
  match verletzt verpflichtet e with
  | [] => .keineVerletzung
  | l => .verwaltungsuebertretung l

/-- Befund: Genau die Absätze 1, 2, 5, 6 und 8 des § 19a sind erfasst, die übrigen nicht. -/
theorem nur_fuenf_absaetze_erfasst :
    (Norm.p19a 1).erfasst = true ∧ (Norm.p19a 2).erfasst = true ∧ (Norm.p19a 5).erfasst = true ∧
    (Norm.p19a 6).erfasst = true ∧ (Norm.p19a 8).erfasst = true ∧ Norm.p21Abs1.erfasst = true ∧
    (Norm.p19a 3).erfasst = false ∧ (Norm.p19a 4).erfasst = false ∧
    (Norm.p19a 7).erfasst = false ∧ (Norm.p19a 9).erfasst = false ∧
    (Norm.p19a 10).erfasst = false := by
  decide

/-- Befund: Ohne Besuchspflicht kann nur ein Verstoß gegen § 21 Abs 1 festgestellt werden. -/
theorem ohne_pflicht_nur_elternpflichten (e : Eltern) :
    verletzt false e = if e.elternpflichtenVerletzt then [Norm.p21Abs1] else [] := by
  simp [verletzt]

/-- Befund: Jede im Modell festgestellte Verletzung fällt unter § 37 Abs 2. -/
theorem verletzt_ist_erfasst (v : Bool) (e : Eltern) :
    ∀ n ∈ verletzt v e, n.erfasst = true := by
  intro n hn
  unfold verletzt at hn
  simp only [List.mem_append] at hn
  rcases hn with ((((h | h) | h) | h) | h) <;> split at h <;> simp_all [Norm.erfasst]

/-- Befund: Eine Verwaltungsübertretung liegt genau dann vor, wenn eine Pflicht verletzt ist. -/
theorem uebertretung_gdw_verletzt (v : Bool) (e : Eltern) :
    beurteile v e ≠ .keineVerletzung ↔ verletzt v e ≠ [] := by
  unfold beurteile
  cases h : verletzt v e <;> simp

/-- Die Höchstgrenze in Euro. -/
theorem hoechststrafe_cent : hoechststrafeCent = 2500 * 100 := rfl

/-- Beispiele: Jeder Ausgang der Entscheidung und jede der vier Verletzungen aus § 19a wird
    erreicht. Ein Kind im Pflichtjahr: Normalfall ohne Verletzung, gar kein Besuch, nur drei Tage mit
    18 Stunden, sechs Wochen Urlaub, häusliche Erziehung ohne Anzeige, Elterngespräch verweigert; ein
    Kind ohne Besuchspflicht. -/
example :
    beurteile true {} = .keineVerletzung ∧
    beurteile true { erfuellung := none } = .verwaltungsuebertretung [.p19a 1] ∧
    beurteile true { tage := 3, stunden := 18 } = .verwaltungsuebertretung [.p19a 5] ∧
    beurteile true { fernbleiben := [{ grund := .urlaub, urlaubswochen := 6 }] }
      = .verwaltungsuebertretung [.p19a 6] ∧
    beurteile true { erfuellung := some .haeuslichOderTagesmutter }
      = .verwaltungsuebertretung [.p19a 8] ∧
    beurteile true { erfuellung := some .haeuslichOderTagesmutter, haeuslich := { anzeigeMonat := some 9 } }
      = .keineVerletzung ∧
    beurteile true { elternpflichtenVerletzt := true } = .verwaltungsuebertretung [.p21Abs1] ∧
    beurteile false { erfuellung := none } = .keineVerletzung ∧
    beurteile false { elternpflichtenVerletzt := true } = .verwaltungsuebertretung [.p21Abs1] ∧
    beurteile true { tage := 3, stunden := 18, elternpflichtenVerletzt := true }
      = .verwaltungsuebertretung [.p19a 5, .p21Abs1] := by
  decide

end AustrianLawLean.NOeKGG.Strafe
