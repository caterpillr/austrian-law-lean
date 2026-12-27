import AustrianLawLean.HebG.Pflichten

/-!
# Wahl des Gremialvorstands und des Präsidiums im Hebammengremium (§§ 48 und 49 HebG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. Bundesgesetz über den Hebammenberuf (Hebammengesetz – HebG),
BGBl. Nr. 310/1994, Gesetzesnummer `10010804`. Dokumentnummern: § 48 (`NOR40203569`), § 49 (`NOR12137423`).

Zitate (am 26. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 48 Abs 2 HebG:** „Auf hundert Wahlberechtigte entfällt ein Vorstandsmandat, doch hat jedes Bundesland mindestens ein
  Vorstandsmitglied zu entsenden. Auf Reste über fünfzig Wahlberechtigte innerhalb eines Bundeslandes entfällt gleichfalls ein
  Mandat.“
* **§ 49 Abs 1 HebG:** „Als gewählt gilt jene Person, die mehr als die Hälfte der abgegebenen gültigen Stimmen auf sich
  vereinigt.“
* **§ 49 Abs 3 HebG:** „Ergibt die Stichwahl zwischen den beiden Personen, die die meisten Stimmen auf sich vereinigt haben,
  Stimmengleichheit, entscheidet das Los.“
* **§ 49 Abs 6 HebG:** „Die Neuwahl hat binnen vier Wochen zu erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

## Geltungsbeginn

§ 48 in der gelesenen Fassung ab dem 25. Mai 2018 (die Fassung davor hatte den gleichen Abs 2, Stichprobe 2012, ist aber nicht
modelliert), § 49 ab dem 29. April 1994. Für frühere Tage geben die Funktionen mit Datum `none`; `mandate` und
`imErstenWahlgang` rechnen ohne Datum.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 beim OGH (Justiz), VwGH und LVwG zu ‚HebG 1994 §‘ 48 und 49: keine Treffer.

## Befunde

* Die Mandate werden je Bundesland gerechnet. Deshalb ergeben gleich viele Wahlberechtigte verschieden große Vorstände, je nach
  Verteilung auf die Länder (`vorstand_haengt_von_verteilung_ab`).
* Gerechnet wird mit den Zahlen des § 48 Abs 2. § 48 Abs 5 ermächtigt die Verordnung auch zur ‚Abänderung der Wahlzahl‘; die
  Verordnung ist nicht gelesen.

## Nicht modelliert

* § 48 Abs 1 (Wahlrechtsgrundsätze, Briefwahl, Dauer von fünf Jahren: der Beginn ist nicht genannt), Abs 3 und 4 (Wahlrecht im
  Land der Berufsausübung, Wählbarkeit), Abs 5 und 6 (Verordnung, Datenschutz), die Zuweisung der Mandate an die
  Wahlwerber nach dem Verhältniswahlrecht.
* § 49 Abs 4, 5 und 7 (Aufgaben, Verordnung), Abs 6 Satz 1 (Betrauung eines Vorstandsmitglieds bis zur Neuwahl).
* @nicht-modelliert 10010804/p48/abs1: Wahlrechtsgrundsätze; der Beginn der fünf Jahre ist nicht genannt.
* @nicht-modelliert 10010804/p48/abs3: Wahlrecht im Land der Berufsausübung: die Zahlen je Land sind Eingabe.
* @nicht-modelliert 10010804/p48/abs4: Wählbarkeit aller Wahlberechtigten.
* @nicht-modelliert 10010804/p48/abs5: Verordnungsermächtigung.
* @nicht-modelliert 10010804/p48/abs6: Datenschutz.
* @nicht-modelliert 10010804/p48/abs2/satz1: Grundsatz der Verhältniswahl; die Rechnung regeln die folgenden Sätze.
* @nicht-modelliert 10010804/p49/abs6/satz1: Nachwahl bei Ausscheiden; Voraussetzungen und Frist stehen im nächsten Satz.
* @nicht-modelliert 10010804/p49/abs4: Vertretung nach außen.
* @nicht-modelliert 10010804/p49/abs5: Vorsitz im Vorstand.
* @nicht-modelliert 10010804/p49/abs7: Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 48 und 49 HebG | `mandate_bei_51_rest`, `mandate_monoton`, `hoechstens_eine_gewaehlt`

namespace AustrianLawLean.HebG.Wahl

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.HebG.Pflichten (abStichtag)

/-! ## § 48 Abs 2: Mandate je Bundesland -/

/-- Je Land: ein Mandat auf hundert Wahlberechtigte, eines auf einen Rest über fünfzig, mindestens eines.
@key 10010804/p48/abs2/satz2
@key 10010804/p48/abs2/satz3 -/
def mandate (wahlberechtigte : Nat) : Nat :=
  max 1 (wahlberechtigte / 100 + if 50 < wahlberechtigte % 100 then 1 else 0)

theorem mandate_formel (n : Nat) : mandate n = max 1 ((n + 49) / 100) := by
  unfold mandate
  split <;> omega

theorem mandate_mindestens_eins (n : Nat) : 1 ≤ mandate n := by
  unfold mandate; omega

theorem mandate_monoton {a b : Nat} (h : a ≤ b) : mandate a ≤ mandate b := by
  rw [mandate_formel, mandate_formel]; omega

/-- Ein Rest von genau fünfzig zählt nicht. -/
theorem mandate_bei_50_rest (k : Nat) : mandate (100 * k + 50) = max 1 k := by
  rw [mandate_formel]; omega

/-- Ein Rest von einundfünfzig zählt. -/
theorem mandate_bei_51_rest (k : Nat) : mandate (100 * k + 51) = k + 1 := by
  rw [mandate_formel]; omega

/-- Ab 51 Wahlberechtigten liegt die Zahl im Band: höchstens 49 fehlen, höchstens 50 bleiben ohne Mandat. -/
theorem mandate_band (n : Nat) (h : 51 ≤ n) : 100 * mandate n ≤ n + 49 ∧ n ≤ 100 * mandate n + 50 := by
  rw [mandate_formel]; omega

example : mandate 1 = 1 := by decide
example : mandate 150 = 1 := by decide
example : mandate 151 = 2 := by decide
example : mandate 250 = 2 := mandate_bei_50_rest 2
example : mandate 251 = 3 := mandate_bei_51_rest 2
example : mandate 100 ≤ mandate 200 := mandate_monoton (by decide)
example : 1 ≤ mandate 0 := mandate_mindestens_eins 0
example : 100 * mandate 251 ≤ 251 + 49 := (mandate_band 251 (by decide)).1

/-- § 48 Abs 2: Größe des Vorstands bei den Wahlberechtigten je Bundesland (genau neun Zahlen, sonst `none`), für Tage ab dem
25. Mai 2018. -/
def vorstandGroesse (stichtag : Datum) (jeLand : List Nat) : Option Nat :=
  if jeLand.length = 9 then abStichtag ⟨2018, 5, 25⟩ stichtag (jeLand.map mandate).sum else none

/-- Jedes Land entsendet mindestens eines: Der Vorstand hat mindestens so viele Mitglieder wie Länder. -/
theorem vorstand_mindestens_laender (l : List Nat) : l.length ≤ (l.map mandate).sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
      have := mandate_mindestens_eins a
      simp only [List.map_cons, List.sum_cons, List.length_cons]; omega

/-- Gleiche Gesamtzahl, andere Verteilung, anderer Vorstand. -/
theorem vorstand_haengt_von_verteilung_ab :
    [150, 150].sum = [251, 49].sum ∧ (([150, 150] : List Nat).map mandate).sum = 2 ∧
      (([251, 49] : List Nat).map mandate).sum = 4 := by decide

example : vorstandGroesse ⟨2026, 12, 26⟩ [151, 40, 40, 40, 40, 40, 40, 40, 251] = some 12 := by decide +kernel
example : vorstandGroesse ⟨2018, 5, 24⟩ [151, 40, 40, 40, 40, 40, 40, 40, 251] = none := by decide +kernel
example : vorstandGroesse ⟨2018, 5, 25⟩ [151, 40, 40, 40, 40, 40, 40, 40, 251] = some 12 := by decide +kernel
example : vorstandGroesse ⟨2026, 12, 26⟩ [] = none ∧ vorstandGroesse ⟨2026, 12, 26⟩ [151] = none ∧
    vorstandGroesse ⟨2026, 12, 26⟩ [1, 1, 1, 1, 1, 1, 1, 1, 1, 1] = none := by decide +kernel
example : 2 ≤ (([251, 49] : List Nat).map mandate).sum := vorstand_mindestens_laender [251, 49]

/-! ## § 49: Präsidium -/

/-- § 49 Abs 1: mehr als die Hälfte der abgegebenen gültigen Stimmen.
@key 10010804/p49/abs1 -/
def imErstenWahlgang (stimmen gueltig : Nat) : Bool := decide (gueltig < 2 * stimmen)

theorem hoechstens_eine_gewaehlt (a b g : Nat) (h : a + b ≤ g) : ¬(imErstenWahlgang a g = true ∧ imErstenWahlgang b g = true) := by
  simp [imErstenWahlgang]; omega

example : imErstenWahlgang 5 9 = true := by decide
example : imErstenWahlgang 5 10 = false := by decide
example : ¬(imErstenWahlgang 6 10 = true ∧ imErstenWahlgang 4 10 = true) := hoechstens_eine_gewaehlt 6 4 10 (by decide)

/-- § 49 Abs 2: Kommt eine Person mit `stimmen` Stimmen in die Stichwahl? `alle` sind die Stimmen aller Kandidierenden.
`nein`: Jemand hat schon mehr als die Hälfte (dann gibt es keine Stichwahl) oder mindestens zwei haben mehr Stimmen. `ja`:
höchstens eine andere hat gleich viele oder mehr. Sonst entscheidet das Los (`offen`). *Annahme*: `alle` enthält alle gültigen
Stimmen. `none`: die Zahl kommt in `alle` nicht vor.
@key 10010804/p49/abs2 -/
def inStichwahl (stichtag : Datum) (alle : List Nat) (stimmen : Nat) : Option Wertung :=
  if ¬ stimmen ∈ alle then none
  else
    let mehr := alle.countP (fun x => decide (stimmen < x))
    let gleichAndere := alle.count stimmen - 1
    abStichtag ⟨1994, 4, 29⟩ stichtag
      (if alle.any (fun x => imErstenWahlgang x alle.sum) then .nein
       else if mehr + gleichAndere ≤ 1 then .ja else if 2 ≤ mehr then .nein else .offen)

example : inStichwahl ⟨2026, 12, 26⟩ [5, 3, 2] 3 = some .ja := by decide +kernel
example : inStichwahl ⟨2026, 12, 26⟩ [6, 3, 1] 3 = some .nein := by decide +kernel
example : inStichwahl ⟨2026, 12, 26⟩ [5, 3, 2] 2 = some .nein := by decide +kernel
example : inStichwahl ⟨2026, 12, 26⟩ [5, 3, 3] 3 = some .offen := by decide +kernel
example : inStichwahl ⟨2026, 12, 26⟩ [4, 4, 4] 4 = some .offen := by decide +kernel
example : inStichwahl ⟨2026, 12, 26⟩ [5, 3, 3] 5 = some .ja := by decide +kernel
example : inStichwahl ⟨2026, 12, 26⟩ [5, 3, 3] 4 = none := by decide +kernel

inductive Stichwahl where
  | erste | zweite | los
  deriving DecidableEq

/-- § 49 Abs 2 und 3: Wer mehr Stimmen hat, gewinnt; bei Gleichstand entscheidet das Los.
@key 10010804/p49/abs3 -/
def stichwahl (stichtag : Datum) (ersteStimmen zweiteStimmen : Nat) : Option Stichwahl :=
  abStichtag ⟨1994, 4, 29⟩ stichtag
    (if zweiteStimmen < ersteStimmen then .erste else if ersteStimmen < zweiteStimmen then .zweite else .los)

example : stichwahl ⟨2026, 12, 26⟩ 6 4 = some .erste := by decide +kernel
example : stichwahl ⟨2026, 12, 26⟩ 4 6 = some .zweite := by decide +kernel
example : stichwahl ⟨2026, 12, 26⟩ 5 5 = some .los := by decide +kernel

/-- § 49 Abs 6 Satz 2: Neuwahl binnen vier Wochen nach dem Ausscheiden. Ein Ende an einem freien Tag lässt das Modell offen
(*Lesart*).
@key 10010804/p49/abs6/satz2 -/
def neuwahlRechtzeitig (ausscheiden wahl : Datum) : Option Wertung :=
  if Datum.lt wahl ausscheiden then none
  else abStichtag ⟨1994, 4, 29⟩ ausscheiden
    (Fristende.rechtzeitigMitOderOhneVerschiebung (ausscheiden.plusTage 28) wahl)

example : neuwahlRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 30⟩ = some .ja := by decide +kernel
example : neuwahlRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ = some .nein := by decide +kernel
example : neuwahlRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 1⟩ = none := by decide +kernel

end AustrianLawLean.HebG.Wahl
