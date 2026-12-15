/-!
# Salzburger Fischereigesetz 2002: Fischen mit und ohne Karte, Jahresfischerkarte

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 15. Dezember 2026 (Abruf über den Leser, `RIS-WEB.md`), Gesetzesnummer
20000203, „Gesetz vom 3. Juli 2002 über die Regelung der Fischerei im Land Salzburg (Fischereigesetz 2002)“,
LGBl Nr 81/2002.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 15 Abs 1:** „Soweit Abs. 3 nicht anderes bestimmt, dürfen nur Fischereiausübungsberechtigte (§ 2 Z 6) fischen.“
* **§ 15 Abs 3 Z 1:** „Fischen ohne gültige Fischerkarte ist gestattet: 1. Minderjährigen bis zum vollendeten
  15. Lebensjahr, die sich in Begleitung eines entscheidungsfähigen volljährigen Fischereiausübungsberechtigten
  befinden;“
* **§ 16 Abs 3 lit a bis d:** „Eine Jahresfischerkarte darf nur für Personen ausgestellt werden, die a) das 12.
  Lebensjahr vollendet haben, b) die fischereifachliche Eignung besitzen, c) nach ihrem bisherigen Verhalten eine
  ordnungsgemäße Ausübung des Fischfanges gewährleisten und d) die Fischereiumlage (§ 43 Abs 2 Z 1) an den
  Landesfischereiverband nachweislich eingezahlt haben.“
* **§ 2 Z 6:** „Fischereiausübungsberechtigter: eine natürliche Person, die im Besitz einer gültigen Fischerkarte und
  der privatrechtlichen Erlaubnis des Bewirtschafters zum Fischen ist;“
* **§ 21 Abs 1:** Schonzeiten und Mindestlängen setzt der Landesfischereiverband durch Verordnung fest; die
  Verbote in § 21 Abs 3 („Während der Schonzeit dürfen die geschonten Wassertierarten nicht gefangen werden.“)
  stehen im Gesetz. Die Schonzeiten selbst sind hier nicht modelliert.

## Befunde

* **Kinder bis 15 fischen begleitet (`fischenSbg_begleitet`):** Bis zum vollendeten 15. Lebensjahr ist das Fischen
  ohne Karte erlaubt, wenn ein volljähriger Fischereiausübungsberechtigter begleitet. Das gilt unabhängig davon,
  ob das Kind eine Karte hat.
* **Ab 15 ohne Karte nicht erlaubt (`fischenSbg_ab_fuenfzehn`):** Ab dem 15. Geburtstag gibt es im Modell keinen
  Begleitfall; ohne eigene Karte ist das Fischen nicht erlaubt, soweit die übrigen Ausnahmen des § 15 Abs 3
  (Z 2 und Z 3) nicht modelliert sind.
* **Karte ab 12 (`jahresKarteAusstellbar_unter_zwoelf`):** Die Jahresfischerkarte gibt es nach § 16 Abs 3 lit a erst
  ab vollendetem 12. Lebensjahr. Die Gastfischerkarte ist hier nicht modelliert.
* **Fischereiausübungsberechtigter (§ 2 Z 6):** Das Gesetz verlangt Karte *und* privatrechtliche Erlaubnis des
  Bewirtschafters. Das Modell übernimmt diese Berechtigung als Tatsache (`berechtigt`).
* **Jahresfischerkarte (§ 16 Abs 3):** Alle vier Voraussetzungen lit a bis d sind als Tatsachen (`geeignet`,
  `verlaesslich`, `umlage`) und Alter eingegeben; das Modell prüft nicht, ob sie zutreffen.
-/

namespace AustrianLawLean.SbgFischG

/-- Fischen nach § 15: `begleitet` nach Abs 3 Z 1, `berechtigt` nach Abs 1 (Fischereiausübungsberechtigter, § 2 Z 6),
sonst `nichtErlaubt` (soweit das Modell die Ausnahmen Z 2 und Z 3 nicht kennt). -/
inductive Fischen where
  | begleitet
  | berechtigt
  | nichtErlaubt
  deriving DecidableEq, Repr

/-- § 15 Abs 1 und Abs 3 Z 1. `begleitet` (Tatsache): ein volljähriger Fischereiausübungsberechtigter begleitet;
`berechtigt` (Tatsache): Fischereiausübungsberechtigter nach § 2 Z 6 (Fischerkarte und Erlaubnis des Bewirtschafters).
Alter in vollendeten Jahren. -/
def fischenSbg (alter : Nat) (begleitet berechtigt : Bool) : Fischen :=
  if alter < 15 && begleitet then .begleitet
  else if berechtigt then .berechtigt
  else .nichtErlaubt

/-- § 15 Abs 3 Z 1: unter 15 mit Begleitung ist das Fischen gestattet. -/
theorem fischenSbg_begleitet (alter : Nat) (berechtigt : Bool) (h : alter < 15) :
    fischenSbg alter true berechtigt = .begleitet := by
  simp [fischenSbg, h]

/-- § 15: ab 15 gibt es im Modell keinen Begleitfall. -/
theorem fischenSbg_ab_fuenfzehn (alter : Nat) (berechtigt : Bool) (h : 15 ≤ alter) :
    fischenSbg alter true berechtigt ≠ .begleitet := by
  have h3 : ¬ alter < 15 := by omega
  cases berechtigt <;> simp [fischenSbg, h3]

/-- § 15 Abs 1: ab 15 ohne Berechtigung und ohne Begleitfall ist das Fischen nicht erlaubt. -/
theorem fischenSbg_ab_fuenfzehn_ohne_berechtigung (alter : Nat) (h : 15 ≤ alter) :
    fischenSbg alter false false = .nichtErlaubt := by
  have h3 : ¬ alter < 15 := by omega
  simp [fischenSbg, h3]

example : fischenSbg 13 true false = .begleitet := by decide
example : fischenSbg 16 false true = .berechtigt := by decide
example : fischenSbg 16 false false = .nichtErlaubt := by decide

/-- § 16 Abs 3 lit a bis d: Jahresfischerkarte nur ab vollendetem 12. Lebensjahr, mit fachlicher Eignung, nach bisherigem
Verhalten ordnungsgemäß und mit eingezahlter Fischereiumlage. Die drei letzten Parameter sind Tatsachen ohne Voreinstellung. -/
def jahresKarteAusstellbar (alter : Nat) (geeignet verlaesslich umlage : Bool) : Bool :=
  decide (12 ≤ alter) && geeignet && verlaesslich && umlage

/-- § 16 Abs 3 lit a: unter 12 wird keine Jahresfischerkarte ausgestellt. -/
theorem jahresKarteAusstellbar_unter_zwoelf (alter : Nat) (g v u : Bool) (h : alter < 12) :
    jahresKarteAusstellbar alter g v u = false := by
  have h3 : ¬ 12 ≤ alter := by omega
  simp [jahresKarteAusstellbar, h3]

/-- § 16 Abs 3 lit a: ab 12 mit allen übrigen Voraussetzungen wird die Karte ausgestellt. -/
theorem jahresKarteAusstellbar_ab_zwoelf (alter : Nat) (h : 12 ≤ alter) :
    jahresKarteAusstellbar alter true true true = true := by
  simp [jahresKarteAusstellbar, h]

/-- § 16 Abs 3 lit d: fehlt die Umlage, wird die Karte nicht ausgestellt. -/
theorem jahresKarteAusstellbar_ohne_umlage (alter : Nat) (g v : Bool) :
    jahresKarteAusstellbar alter g v false = false := by
  cases g <;> cases v <;> simp [jahresKarteAusstellbar]

example : jahresKarteAusstellbar 11 true true true = false := by decide
example : jahresKarteAusstellbar 12 true true true = true := by decide
example : jahresKarteAusstellbar 12 true true false = false := by decide

end AustrianLawLean.SbgFischG
