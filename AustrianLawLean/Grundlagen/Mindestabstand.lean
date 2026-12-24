import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Mindestabstand als Rechtsfolge

Ergebnistyp für Vorschriften, die einen Mindestabstand in Metern anordnen und Ausnahmen davon kennen. Er hält auseinander, was
`Option Nat` in einem Wert mischt: eine feste Zahl, eine Abweichung ohne Zahl, eine nicht anwendbare Regel, eine offene Frage und
eine nicht gelesene frühere Fassung. Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Mindestabstand als Rechtsfolge (feste Zahl, ohne Zahl, gilt nicht, offen) | `mindestabstand_genuegt_mono`, `mitBeeintraechtigung_zu_nah`

namespace AustrianLawLean.Grundlagen.Mindestabstand

open AustrianLawLean.Grundlagen.Wertung

/-- Was eine Abstandsvorschrift für einen Fall anordnet. -/
inductive Abstandsregel where
  /-- Mindestens so viele Meter. -/
  | mindestens (meter : Nat)
  /-- Die Vorschrift nennt für diesen Fall keine Mindestzahl (etwa ‚ein geringerer Abstand ist zulässig, wenn …‘). Beruht das auf einer
  Vereinbarung oder Zustimmung, setzt die Eingabe voraus, dass sie den geprüften Abstand deckt. -/
  | ohneMindestzahl
  /-- Diese Vorschrift gilt für den Fall nicht; ob anderes verbietet oder erlaubt, sagt sie nicht. -/
  | giltNicht
  /-- Das Ergebnis hängt an einer offenen Wertung, einem Bescheid oder einer offenen Lesart. -/
  | offen
  /-- Offen, aber jede Lesart verlangt mindestens `unten` und höchstens `oben` Meter. -/
  | offenZwischen (unten oben : Nat)
  /-- Stichtag vor der gelesenen Fassung. -/
  | nichtModelliert
  deriving DecidableEq

/-- Wo ein Wanderbienenstand zu einem bereits stehenden liegt: vor dessen Flugfront, seitlich oder dahinter. -/
inductive Richtung where
  | vorne
  | seitlich
  | dahinter
  deriving DecidableEq

/-- Genügt ein Abstand von `abstand` Metern Metern dieser Vorschrift? Die Grenze zählt mit (‚mindestens‘). `none`: die Vorschrift
beantwortet das nicht (gilt nicht, offen, nicht gelesen). Bei `offenZwischen` steht die Antwort unter `unten` und ab `oben` fest. `some true` heißt nur, dass diese Vorschrift nicht entgegensteht. -/
def genuegt : Abstandsregel → Nat → Option Bool
  | .mindestens m, abstand => some (decide (m ≤ abstand))
  | .ohneMindestzahl, _ => some true
  | .offenZwischen unten oben, abstand =>
    if oben ≤ abstand then some true else if abstand < unten then some false else none
  | _, _ => none

/-- Was bei einem Abstand genügt, genügt auch bei jedem größeren. -/
theorem mindestabstand_genuegt_mono (r : Abstandsregel) (a b : Nat) (h : genuegt r a = some true) (hab : a ≤ b) :
    genuegt r b = some true := by
  cases r with
  | mindestens m =>
    simp [genuegt] at h ⊢
    omega
  | ohneMindestzahl => rfl
  | giltNicht => simp [genuegt] at h
  | offen => simp [genuegt] at h
  | offenZwischen u o =>
    have ha : o ≤ a := by
      by_cases h1 : o ≤ a
      · exact h1
      · by_cases h2 : a < u <;> simp [genuegt, h1, h2] at h
    have hb : o ≤ b := by omega
    simp [genuegt, hb]
  | nichtModelliert => simp [genuegt] at h

/-- Anwendung von `mindestabstand_genuegt_mono`: Genügen 10 m, so genügen 12 m. -/
example : genuegt (.mindestens 10) 12 = some true :=
  mindestabstand_genuegt_mono _ 10 12 (by decide) (by decide)

/-- Zahlenabstand und Verbot der Beeinträchtigung zusammen (Wanderbienenstände in Vorarlberg und Oberösterreich): Zulässig nach
beiden ist nur, wer die Zahl einhält und nicht beeinträchtigt. Fehlt die Zahl, steht ‚nein‘ fest, auch bei offener Wertung.
`none` wie bei `genuegt`: Die Zahlenvorschrift beantwortet den Fall nicht. -/
def mitBeeintraechtigung (r : Abstandsregel) (abstand : Nat) (beeintraechtigt : Wertung.Wertung) : Option Wertung.Wertung :=
  (genuegt r abstand).map fun zahl =>
    Wertung.und (if zahl then .ja else .nein) (Wertung.nicht beeintraechtigt)

/-- Wird die Zahl unterschritten, ist das Ergebnis ‚nein‘, was immer die Wertung sagt. -/
theorem mitBeeintraechtigung_zu_nah (m abstand : Nat) (w : Wertung.Wertung) (h : abstand < m) :
    mitBeeintraechtigung (.mindestens m) abstand w = some .nein := by
  have : ¬ m ≤ abstand := by omega
  cases w <;> simp [mitBeeintraechtigung, genuegt, this, Wertung.und]

/-- Anwendung: 399 m bei 400 m Mindestabstand. -/
example : mitBeeintraechtigung (.mindestens 400) 399 .offen = some .nein :=
  mitBeeintraechtigung_zu_nah 400 399 .offen (by decide)

end AustrianLawLean.Grundlagen.Mindestabstand
