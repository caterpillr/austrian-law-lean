import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Baurechtsgesetz: Welche Fassung gilt für die Bestellung? (Art. III der Novelle 1990, §§ 2 und 3 der früheren Fassung)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, BauRG (Gesetzesnummer `10001732`): Art. 3 (`NOR12160263`); frühere Fassungen § 2 (`NOR12023173`) und § 3 (`NOR12023174`), beide in Kraft bis 30. Juni 1990.

Zitate:
* **Art. 3 Abs 1 (BGBl. Nr. 258/1990):** „Dieses Bundesgesetz tritt mit dem 1. Juli 1990 in Kraft.“
* **§ 2 BauRG alte Fassung (`NOR12023173`):** „Ein Baurecht kann nur an Grundstücken des Staates, eines Landes, Bezirkes, einer Gemeinde oder eines öffentlichen Fonds begründet werden. Kirchen, Pfründen, kirchliche Anstalten oder Gemeinschaften und gemeinnützige Anstalten oder Vereinigungen können an ihren Grundstücken ein Baurecht begründen, wenn im einzelnen Falle durch Anspruch der politischen Landesbehörde festgestellt ist, daß die Begründung dem öffentlichen Interesse entspricht.“
* **§ 3 BauRG alte Fassung (`NOR12023174`):** „Das Baurecht kann nicht auf weniger als dreißig und nicht auf mehr als achtzig Jahre bestellt werden. Besteht das Entgelt für die Bestellung des Baurechtes in wiederkehrenden Leistungen (Bauzins), so muß deren Ausmaß und Fälligkeit unabhängig von ungewissen künftigen Ereignissen bestimmt sein.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die §§ 1, 4 bis 6 und 9 haben vor und nach dem 1. Juli 1990 denselben Wortlaut (im RIS gelesen: `NOR12023172`, `NOR12023175` bis `NOR12023177`, `NOR12023180`); nur §§ 2, 3 und 13 und der § 6a unterscheiden sich.

## Rechtsprechung

Zum Zeitpunkt, der das Regime bestimmt, wurde keine Entscheidung gefunden (nicht gesondert abgefragt).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Das Gesetz knüpft die Dauergrenzen an das ‚Bestellen‘, die Entstehung an die Eintragung (§ 5 Abs 1). Art. III enthält keine Regel für die Dauer. Liegen Vertrag und Eintragung auf verschiedenen Seiten des 1. Juli 1990, ist offen, welche Fassung gilt.

## Befunde

* **Ein Baurecht von 1975 auf 50 Jahre war nach der alten Fassung zulässig, eines auf 20 Jahre nicht** (`alte_grenzen`, in `BauRG/Bestellung.lean` gerechnet): Die Dauergrenzen waren 30 bis 80 Jahre, heute 10 bis 100.
* **Vor dem 1. Juli 1990 durften nur bestimmte Eigentümer ein Baurecht begründen** (§ 2, `grundeigentuemerBefugt`).

## Nicht modelliert

* @nicht-modelliert art3/abs8: Vollziehungsklausel ohne Rechtsfolge für Private.
* Die Rückwirkung im Allgemeinen (§ 5 ABGB): Dass die Novelle auf ältere Bestellungen nicht zurückwirkt, ist die Lesart des Modells; Art. III ordnet für die Dauer nichts an.

**Annahmen:** ‚Bestellt‘ ist der Tag des Baurechtsvertrags, die Entstehung der Tag der Eintragung. Die Tage müssen gültige Kalendertage sein; die Funktionen prüfen das nicht.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. III BauRGNov 1990, §§ 2 und 3 BauRG alte Fassung | `regime_beispiele`, `unterRegime_offen`, `befugt_beispiele`

namespace AustrianLawLean.BauRG.Regime

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die beiden Fassungen: vor dem 1. Juli 1990 (`alt`) und seit diesem Tag (`neu`). -/
inductive Fassung where
  | alt
  | neu
  deriving DecidableEq, Repr

/-- Welche Fassung für eine Bestellung gilt. -/
inductive Regime where
  | alt
  | neu
  /-- Vertrag und Eintragung liegen auf verschiedenen Seiten des Stichtags, oder die Eintragung ist unbekannt und der Vertrag alt. -/
  | offen
  deriving DecidableEq, Repr

/-- Art. III Abs 1: „Dieses Bundesgesetz tritt mit dem 1. Juli 1990 in Kraft.“
    @key 10001732/art3/abs1 -/
def inkraft1990 : Datum := ⟨1990, 7, 1⟩

/-- **Die eine Funktion, die das Regime entscheidet.** `vertrag` ist der Tag der Bestellung, `eintragung` der Tag der bücherlichen
    Eintragung (§ 5 Abs 1; `none`: nicht bekannt). Beide vor dem 1. Juli 1990: alt. Beide ab diesem Tag: neu (auch ohne bekannte
    Eintragung, die nicht vor dem Vertrag liegen kann). Sonst offen (*Lesart:* Art. III regelt die Dauer nicht). -/
def regime (vertrag : Datum) (eintragung : Option Datum) : Regime :=
  match eintragung with
  | none => if Datum.lt vertrag inkraft1990 then .offen else .neu
  | some e =>
    if Datum.lt vertrag inkraft1990 && Datum.lt e inkraft1990 then .alt
    else if !Datum.lt vertrag inkraft1990 && !Datum.lt e inkraft1990 then .neu
    else .offen

/-- Wertet eine fassungsabhängige Prüfung im Regime aus. Ist das Regime offen, gilt das Ergebnis nur, wenn beide Fassungen dasselbe
    ergeben. -/
def unterRegime (r : Regime) (f : Fassung → Wertung) : Wertung :=
  match r with
  | .alt => f .alt
  | .neu => f .neu
  | .offen => if f .alt = f .neu then f .alt else .offen

/-- Die Grenzen der Dauer in Jahren (mindestens, höchstens) nach § 3 (Abs 1) der jeweiligen Fassung: alt 30 und 80, neu 10 und 100. -/
def dauerGrenzen : Fassung → Nat × Nat
  | .alt => (30, 80)
  | .neu => (10, 100)

/-- Der Eigentümer des Grundstücks, soweit § 2 der alten Fassung ihn unterscheidet. -/
inductive Grundeigentuemer where
  /-- Staat, Land, Bezirk, Gemeinde oder öffentlicher Fonds. -/
  | oeffentlich
  /-- Kirche, Pfründe, kirchliche Anstalt oder Gemeinschaft, gemeinnützige Anstalt oder Vereinigung; `festgestellt`: die politische
      Landesbehörde hat das öffentliche Interesse an der Begründung festgestellt. -/
  | kircheOderGemeinnuetzig (festgestellt : Bool)
  /-- Jeder andere, etwa eine Privatperson. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- § 2 der alten Fassung (`NOR12023173`): Darf dieser Eigentümer an seinem Grundstück ein Baurecht begründen? Heute gibt es
    § 2 nicht mehr, jeder Eigentümer kommt in Betracht.
    @key 10001732/p2/t1/satz2
    @key 10001732/p2/t1/satz3
    @nicht-modelliert 10001732/p2/t1/satz1: bloße Paragraphenbezeichnung im Text der alten Fassung, kein Regelungsgehalt. -/
def grundeigentuemerBefugt : Fassung → Grundeigentuemer → Bool
  | .neu, _ => true
  | .alt, .oeffentlich => true
  | .alt, .kircheOderGemeinnuetzig f => f
  | .alt, .sonstiger => false

/-! ## Sätze -/

/-- **Satz (beide Grenztage):** Am 30. Juni 1990 gilt das alte Recht, am 1. Juli 1990 das neue; liegen Vertrag und Eintragung auf
    verschiedenen Seiten oder ist die Eintragung bei einem alten Vertrag unbekannt, ist es offen. -/
theorem regime_beispiele :
    regime ⟨1990, 6, 30⟩ (some ⟨1990, 6, 30⟩) = .alt ∧ regime ⟨1990, 7, 1⟩ (some ⟨1990, 7, 1⟩) = .neu ∧
    regime ⟨1990, 6, 30⟩ (some ⟨1990, 7, 1⟩) = .offen ∧ regime ⟨1990, 7, 1⟩ (some ⟨1990, 6, 30⟩) = .offen ∧
    regime ⟨1990, 6, 30⟩ none = .offen ∧ regime ⟨1990, 7, 1⟩ none = .neu := by decide

/-- **Satz (offenes Regime):** Stimmen die Fassungen überein, ist das Ergebnis entschieden; weichen sie ab, offen. -/
theorem unterRegime_offen (f : Fassung → Wertung) :
    (f .alt = f .neu → unterRegime .offen f = f .neu) ∧ (f .alt ≠ f .neu → unterRegime .offen f = .offen) ∧
    unterRegime .alt f = f .alt ∧ unterRegime .neu f = f .neu := by
  refine ⟨fun h => ?_, fun h => ?_, rfl, rfl⟩
  · simp [unterRegime, h]
  · simp [unterRegime, h]

/-- **Satz (Dauergrenzen):** alt 30 und 80 Jahre, neu 10 und 100 Jahre. -/
theorem dauerGrenzen_werte : dauerGrenzen .alt = (30, 80) ∧ dauerGrenzen .neu = (10, 100) := by decide

/-- **Satz (§ 2 alt, alle Fälle):** Vor 1990 durften öffentliche Eigentümer immer, Kirchen und gemeinnützige nur mit Feststellung,
    andere nie; seit 1990 gibt es diese Schranke nicht. -/
theorem befugt_beispiele :
    grundeigentuemerBefugt .alt .oeffentlich = true ∧ grundeigentuemerBefugt .alt (.kircheOderGemeinnuetzig true) = true ∧
    grundeigentuemerBefugt .alt (.kircheOderGemeinnuetzig false) = false ∧ grundeigentuemerBefugt .alt .sonstiger = false ∧
    grundeigentuemerBefugt .neu .sonstiger = true ∧ grundeigentuemerBefugt .neu (.kircheOderGemeinnuetzig false) = true := by
  decide

end AustrianLawLean.BauRG.Regime
