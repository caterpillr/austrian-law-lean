import AustrianLawLean.GlBG.Tatbestaende

/-!
# Stellenausschreibung und Verwaltungsstrafe (§§ 9, 10, 23, 24 GlBG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Gleichbehandlungsgesetz (GlBG, Gesetzesnummer 20003395): § 9 (`NOR40151374`, in Kraft seit 1. 8. 2013), § 10 (`NOR40151394`, seit 1. 1. 2014), § 23 (`NOR40151380`, seit 1. 8. 2013), § 24 (`NOR40151395`, seit 1. 1. 2014). Eine künftige Fassung ist nicht kundgemacht.

Zitate:
* **§ 9 Abs 1 GlBG:** „Der/die Arbeitgeber/in oder private/r Arbeitsvermittler/in gemäß den §§ 2 ff des Arbeitsmarktförderungsgesetzes , BGBl. Nr. 31/1969, oder eine mit der Arbeitsvermittlung betraute juristische Person öffentlichen Rechts darf einen Arbeitsplatz weder öffentlich noch innerhalb des Betriebes (Unternehmens) nur für Männer oder nur für Frauen ausschreiben oder durch Dritte ausschreiben lassen, es sei denn, ein bestimmtes Geschlecht ist unverzichtbare Voraussetzung für die Ausübung der vorgesehenen Tätigkeit. Die Ausschreibung darf auch keine zusätzlichen Anmerkungen enthalten, die auf ein bestimmtes Geschlecht schließen lassen.“
* **§ 9 Abs 2 GlBG (Satz 1):** „[…] ist verpflichtet, in der Ausschreibung das für den ausgeschriebenen Arbeitsplatz geltende kollektivvertragliche oder das durch Gesetz oder andere Normen der kollektiven Rechtsgestaltung geltende Mindestentgelt anzugeben und auf die Bereitschaft zur Überzahlung hinzuweisen, wenn eine solche besteht.“
* **§ 10 Abs 1 GlBG:** „Wer als Arbeitsvermittler/in entgegen den Bestimmungen des § 9 Abs. 1 einen Arbeitsplatz nur für Männer oder Frauen ausschreibt, ist auf Antrag eines/einer Stellenwerbers/Stellenwerberin, des/der Anwalts/Anwältin für die Gleichbehandlung von Frauen und Männern in der Arbeitswelt oder des/der Regionalanwalts/Regionalanwältin von der Bezirksverwaltungsbehörde mit Geldstrafe bis 360 Euro zu bestrafen.“
* **§ 10 Abs 2 GlBG:** „Wer als Arbeitsvermittler/in entgegen den Bestimmungen des § 9 Abs. 2 in die Stellenausschreibung die in Abs. 2 angeführten Angaben nicht aufnimmt, ist auf Antrag […] beim ersten Verstoß von der Bezirksverwaltungsbehörde zu ermahnen und bei weiteren Verstößen mit Geldstrafe bis 360 Euro zu bestrafen.“
* **§ 10 Abs 3 GlBG:** „Wer als Arbeitgeber/in 1. entgegen den Bestimmungen des § 9 Abs. 1 einen Arbeitsplatz nur für Männer oder Frauen ausschreibt oder 2. entgegen den Bestimmungen des § 9 Abs. 2 in die Stellenausschreibung die in darin angeführten Angaben nicht aufnimmt, ist auf Antrag […] beim ersten Verstoß von der Bezirksverwaltungsbehörde zu ermahnen und bei weiteren Verstößen mit Geldstrafe bis 360 Euro zu bestrafen.“
* **§ 23 Abs 1 GlBG:** „[…] darf einen Arbeitsplatz weder öffentlich noch innerhalb des Betriebes (Unternehmens) in diskriminierender Weise ausschreiben oder durch Dritte ausschreiben lassen, es sei denn, das betreffende Merkmal stellt auf Grund der Art einer bestimmten beruflichen Tätigkeit oder der Bedingungen ihrer Ausübung eine wesentliche und entscheidende berufliche Anforderung dar, sofern es sich um einen rechtmäßigen Zweck und eine angemessene Anforderung handelt.“
* **§ 24 Abs 1 bis 3 GlBG:** wie § 10, mit § 23 statt § 9 und mit dem „Anwalts/Anwältin für die Gleichbehandlung ohne Unterschied der ethnischen Zugehörigkeit, der Religion oder der Weltanschauung, des Alters oder der sexuellen Orientierung in der Arbeitswelt“ als Antragsberechtigtem; der Wortlaut „ist auf Antrag“ und „beim ersten Verstoß von der Bezirksverwaltungsbehörde zu ermahnen und bei weiteren Verstößen mit Geldstrafe bis 360 Euro zu bestrafen“ ist derselbe (am Wortlaut verglichen).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 11. 12. 2026: `ris.py judikatur` zu den Normen §§ 9, 10, 23 und 24 GlBG (Justiz) lieferte keinen Rechtssatz, der die Strafbestimmungen oder die Ausschreibungsgebote behandelt; es gibt keinen Praxisfall hierzu. Zum Ausschreibungsgebot als Maßstab der Bewerbung siehe die Rechtsprechung in `GlBG.Tatbestaende`.

## Befunde

* **Ohne Antrag keine Strafe (`sanktion`):** Das Gesetz sagt jeweils „auf Antrag“; die Bezirksverwaltungsbehörde bestraft nicht von Amts wegen. Das heißt nicht, dass die Ausschreibung rechtmäßig wäre (`ohne_antrag_nicht_strafbar`).
* **Arbeitsvermittler und Arbeitgeber werden verschieden behandelt:** Der Arbeitsvermittler, der nur für Männer oder Frauen ausschreibt, wird gleich mit Geldstrafe bestraft (Abs 1); der Arbeitgeber wird beim ersten Verstoß ermahnt (Abs 3). Der Arbeitsvermittler wird bei der fehlenden Entgeltangabe ebenfalls zuerst ermahnt (Abs 2).
* **Obergrenze 360 Euro (`geldstrafe_grenzen`):** 360 Euro (36 000 Cent) sind der höchste zulässige Betrag, 360,01 Euro nicht mehr.
* **Beide Teile gleich:** § 24 stimmt mit § 10 in der Rechtsfolge überein (verglichen: Wortlaut); `sanktion` hat deshalb keinen Teil als Argument.
* **Ausnahme:** Nach § 9 Abs 1 ist die Ausschreibung nur für ein Geschlecht erlaubt, wenn das Geschlecht „unverzichtbare Voraussetzung“ ist; nach § 23 Abs 1, wenn das Merkmal eine „wesentliche und entscheidende berufliche Anforderung“ darstellt, ein rechtmäßiger Zweck und eine angemessene Anforderung. Die Wertung trifft der Aufrufer (`Wertung`); unentschieden bleibt `offen`.

**Annahmen:** Was „beim ersten Verstoß“ bedeutet (erster Verstoß überhaupt oder erster Verstoß je Verstoßart, etwa bei einem Verstoß gegen Abs 1 Z 1 und einem später gegen Z 2), sagt das Gesetz nicht; eine Rechtsprechung dazu wurde nicht gefunden. Das Modell nimmt als Eingabe `frueherer`: ob ein früherer Verstoß vorliegt (Wertung). Die Frage der Verjährung der Verwaltungsstrafe (§ 31 VStG) und das Verfahren sind nicht modelliert.

## Nicht modelliert

* Das Verwaltungsstrafverfahren (Parteistellung der Anwaltschaft: § 10 Abs 4 und § 24 Abs 4), die Verjährung (§ 31 VStG, im Modul `VStG.Verjaehrung`), die Strafbemessung unter der Obergrenze, die Zuständigkeit.
* Die Ausschreibung „durch Dritte“ und die Zurechnung zum Arbeitgeber; die „zusätzlichen Anmerkungen“ des § 9 Abs 1 Satz 2 im Einzelnen (Wertung `liegtVerstossVor`).
* Die Frage, ob das Mindestentgelt richtig angegeben ist, und der Hinweis auf die Überzahlung.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GlBG.Stellenausschreibung

open Grundlagen.Wertung

/-- Wer ausschreibt und bestraft werden soll: Arbeitgeber oder Arbeitsvermittler (private/r Arbeitsvermittler/in nach dem Arbeitsmarktförderungsgesetz oder juristische Person öffentlichen Rechts mit Arbeitsvermittlung). -/
inductive Taeter where
  | arbeitgeber
  | arbeitsvermittler
  deriving DecidableEq, Repr

/-- Die Art des Verstoßes: diskriminierende Ausschreibung (§ 9 Abs 1, § 23 Abs 1) oder fehlende Entgeltangabe (§ 9 Abs 2, § 23 Abs 2). -/
inductive Verstoss where
  | diskriminierendeAusschreibung
  | fehlendeEntgeltangabe
  deriving DecidableEq, Repr

/-- Warum nach den §§ 10 und 24 nicht gestraft wird. Das ist weder „erlaubt“ noch „rechtmäßig“: Der Verstoß kann andere Folgen haben. -/
inductive KeineStrafe where
  /-- Kein Verstoß gegen das Ausschreibungsgebot. -/
  | keinVerstoss
  /-- Die Ausnahme (§ 9 Abs 1 bzw. § 23 Abs 1) greift. -/
  | ausnahmeGreift
  /-- Es liegt kein Antrag eines Antragsberechtigten vor. -/
  | keinAntrag
  deriving DecidableEq, Repr

/-- Die Folge für den Täter. `ermahnung` ist keine Strafe, sondern die Folge des ersten Verstoßes (Abs 2 und 3). -/
inductive Sanktion where
  /-- Keine Strafe nach den §§ 10 und 24 (siehe `KeineStrafe`). -/
  | keine (grund : KeineStrafe)
  /-- Ermahnung durch die Bezirksverwaltungsbehörde (erster Verstoß). -/
  | ermahnung
  /-- Geldstrafe bis zu diesem Betrag in Cent (360 Euro). -/
  | geldstrafeBis (cent : Nat)
  /-- Nicht entschieden: Eine Wertung ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- 360 Euro in Cent: Obergrenze der Geldstrafe (§ 10 Abs 1 bis 3, § 24 Abs 1 bis 3). -/
def hoechststrafeCent : Nat := 36000

/-- Ist ein Strafbetrag (Cent) zulässig? Bis zur Obergrenze von 360 Euro. -/
def strafeZulaessig (cent : Nat) : Bool := decide (cent ≤ hoechststrafeCent)

/-- Ob der Verstoß vorliegt: Bei der diskriminierenden Ausschreibung liegt er vor, wenn die Ausschreibung gegen das Gebot verstößt (`liegtVerstossVor`) und die Ausnahme nicht greift
    (`ausnahme`); bei der fehlenden Entgeltangabe gibt es keine Ausnahme im Gesetz. -/
def verstossWertung (art : Verstoss) (liegtVerstossVor ausnahme : Wertung) : Wertung :=
  match art with
  | .diskriminierendeAusschreibung => Wertung.und liegtVerstossVor (Wertung.nicht ausnahme)
  | .fehlendeEntgeltangabe => liegtVerstossVor

/-- Die Sanktion nach § 10 und § 24: Zuerst der Verstoß (ohne Verstoß keine Strafe, mit greifender Ausnahme keine), dann der Antrag, dann die Stufe: Der Arbeitsvermittler wird bei der
    diskriminierenden Ausschreibung gleich bestraft (Geldstrafe bis 360 Euro); sonst wird beim ersten Verstoß ermahnt und bei weiteren bestraft (`frueherer`: liegt ein früherer Verstoß vor?). -/
def sanktion (taeter : Taeter) (art : Verstoss) (liegtVerstossVor ausnahme : Wertung) (antrag : Bool) (frueherer : Wertung) : Sanktion :=
  match verstossWertung art liegtVerstossVor ausnahme with
  | .nein =>
    if art = .diskriminierendeAusschreibung && ausnahme = .ja then .keine .ausnahmeGreift else .keine .keinVerstoss
  | .offen => .offen
  | .ja =>
    if antrag = false then .keine .keinAntrag
    else
      match taeter, art with
      | .arbeitsvermittler, .diskriminierendeAusschreibung => .geldstrafeBis hoechststrafeCent
      | _, _ =>
        match frueherer with
        | .nein => .ermahnung
        | .ja => .geldstrafeBis hoechststrafeCent
        | .offen => .offen

/-! ## Sätze -/

/-- **Ohne Antrag keine Strafe:** Auch bei einem sicheren Verstoß bestraft die Behörde ohne Antrag nicht (und das sagt nichts über die Rechtmäßigkeit der Ausschreibung). -/
theorem ohne_antrag_nicht_strafbar (t : Taeter) (a : Verstoss) (f : Wertung) :
    sanktion t a .ja .nein false f = .keine .keinAntrag := by
  cases t <;> cases a <;> cases f <;> rfl

/-- Der Arbeitsvermittler bei der diskriminierenden Ausschreibung wird mit Antrag gleich bestraft (§ 10 Abs 1, § 24 Abs 1); ob ein früherer Verstoß vorliegt, ist ohne Belang. -/
theorem arbeitsvermittler_gleich_geldstrafe (f : Wertung) :
    sanktion .arbeitsvermittler .diskriminierendeAusschreibung .ja .nein true f = .geldstrafeBis 36000 := by
  cases f <;> rfl

/-- **Alle Ausgänge für den Arbeitgeber** (§ 10 Abs 3, § 24 Abs 3): kein Verstoß, Ausnahme, kein Antrag, Ermahnung beim ersten Verstoß, Geldstrafe bei weiteren, offen. -/
theorem arbeitgeber_ausgaenge :
    sanktion .arbeitgeber .diskriminierendeAusschreibung .nein .nein true .nein = .keine .keinVerstoss ∧
    sanktion .arbeitgeber .diskriminierendeAusschreibung .ja .ja true .nein = .keine .ausnahmeGreift ∧
    sanktion .arbeitgeber .diskriminierendeAusschreibung .ja .nein false .nein = .keine .keinAntrag ∧
    sanktion .arbeitgeber .diskriminierendeAusschreibung .ja .nein true .nein = .ermahnung ∧
    sanktion .arbeitgeber .diskriminierendeAusschreibung .ja .nein true .ja = .geldstrafeBis 36000 ∧
    sanktion .arbeitgeber .diskriminierendeAusschreibung .ja .nein true .offen = .offen ∧
    sanktion .arbeitgeber .diskriminierendeAusschreibung .offen .nein true .nein = .offen ∧
    sanktion .arbeitgeber .diskriminierendeAusschreibung .ja .offen true .nein = .offen := by
  decide

/-- Die fehlende Entgeltangabe: Ermahnung beim ersten Verstoß, bei weiteren Geldstrafe; für Arbeitgeber (Abs 3 Z 2) und Arbeitsvermittler (Abs 2) gleich. Die Ausnahme der Ausschreibung gilt hier nicht. -/
theorem entgeltangabe_gleich_fuer_beide :
    sanktion .arbeitgeber .fehlendeEntgeltangabe .ja .ja true .nein = .ermahnung ∧
    sanktion .arbeitsvermittler .fehlendeEntgeltangabe .ja .ja true .nein = .ermahnung ∧
    sanktion .arbeitgeber .fehlendeEntgeltangabe .ja .nein true .ja = .geldstrafeBis 36000 ∧
    sanktion .arbeitsvermittler .fehlendeEntgeltangabe .ja .nein true .ja = .geldstrafeBis 36000 := by
  decide

/-- **Grenzen beidseitig:** 360 Euro sind zulässig, 360,01 Euro nicht. -/
theorem geldstrafe_grenzen : strafeZulaessig 36000 = true ∧ strafeZulaessig 36001 = false := by
  decide

/-- Eine Strafe verlangt immer einen Verstoß, der feststeht: Bei `geldstrafeBis` oder `ermahnung` ist der Verstoß `ja` und ein Antrag gestellt. -/
theorem strafe_verlangt_verstoss_und_antrag (t : Taeter) (a : Verstoss) (v e : Wertung) (an : Bool) (f : Wertung)
    (h : sanktion t a v e an f = .ermahnung ∨ ∃ c, sanktion t a v e an f = .geldstrafeBis c) :
    verstossWertung a v e = .ja ∧ an = true := by
  unfold sanktion at h
  cases hv : verstossWertung a v e with
  | nein => simp only [hv] at h; split at h <;> simp at h
  | offen => simp only [hv] at h; simp at h
  | ja =>
    refine ⟨rfl, ?_⟩
    simp only [hv] at h
    cases an
    · simp at h
    · rfl

end AustrianLawLean.GlBG.Stellenausschreibung
