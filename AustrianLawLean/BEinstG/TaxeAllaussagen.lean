import AustrianLawLean.BEinstG.Beschaeftigungspflicht

/-!
# Ausgleichstaxe nach dem BEinstG: Aussagen für jede Betriebsgröße (§§ 1, 4, 5, 9 BEinstG)

Fassung: wie `BEinstG.Beschaeftigungspflicht` (RIS, geltende Fassung am 5. Dezember 2026; Gesetzesnummer
10008253; § 1 `NOR12116769`, § 4 `NOR40066768`, § 5 `NOR12096100`, § 7 `NOR12096102`, § 9
`NOR40124735`; Ausgleichstaxe 2026: BGBl. II Nr. 280/2025, `NOR40273186`; 2027: BGBl. II Nr. 360/2026).

`BEinstG.Beschaeftigungspflicht` rechnet die Taxe an einzelnen Betrieben vor (`example`) und beweist
nur wenige Aussagen über alle Betriebe. Dieses Modul beweist, was das Gesetz an den Stufengrenzen
(100 und 400 Dienstnehmer, § 9 Abs 2) und an der Pflichtgrenze (je 25 Dienstnehmer, § 1 Abs 1) für
**jede** Gesamtzahl hergibt. Die Definitionen bleiben unverändert.

Zitate (Wortlaut wie im Modul `BEinstG.Beschaeftigungspflicht`):
* **§ 1 Abs 1 Satz 1 BEinstG:** „Alle Dienstgeber, die im Bundesgebiet 25 oder mehr Dienstnehmer
  (§ 4 Abs. 1) beschäftigen, sind verpflichtet, auf je 25 Dienstnehmer mindestens einen begünstigten
  Behinderten (§ 2) einzustellen.“
* **§ 4 Abs 3 BEinstG:** „Für die Berechnung der Pflichtzahl sind von der gemäß Abs. 2 festgestellten
  Gesamtzahl der Dienstnehmer die beschäftigten begünstigten Behinderten (§ 2) und Inhaber von
  Amtsbescheinigungen oder Opferausweisen (§ 5 Abs. 3) nicht einzurechnen.“
* **§ 5 Abs 1 BEinstG:** „Auf die Pflichtzahl sind die beschäftigten und nach § 7 entlohnten
  begünstigten Behinderten, begünstigte Personen nach § 2 Abs. 3 und Dienstgeber anzurechnen, bei
  denen die Voraussetzungen des § 2 Abs. 1 zutreffen.“
* **§ 9 Abs 2 Satz 1 und 2 BEinstG:** „Die Ausgleichstaxe beträgt für jede einzelne Person, die zu
  beschäftigen wäre, ab 1. Jänner 2011 monatlich 226 Euro (Anm. 1) . Abweichend davon beträgt die
  Ausgleichstaxe für Dienstgeber, die 100 oder mehr Dienstnehmer beschäftigen, für jede Person, die zu
  beschäftigen wäre, ab 1. Jänner 2011 monatlich 316 Euro (Anm. 2) und für Dienstgeber, die 400 oder
  mehr Dienstnehmer beschäftigen, für jede Person, die zu beschäftigen wäre, ab 1. Jänner 2011
  monatlich 336 Euro (Anm. 3) .“

## Befunde

* **Pflichtzahl genau bestimmt (`pflichtzahl_grenzen`, `pflichtzahl_ab_eins_gdw`):** Die Pflichtzahl
  ist die einzige Zahl `p` mit `25 · p ≤ Gesamtzahl − beschäftigte Begünstigte < 25 · (p + 1)`; sie ist
  genau dann mindestens 1, wenn diese Differenz mindestens 25 beträgt (`pflicht_erst_ab_25` im Modul
  `BEinstG.Beschaeftigungspflicht` zeigt nur die eine Richtung, und nur für die Gesamtzahl).
* **Stufen genau an 100 und 400 (`stufe_gdw`):** Die Stufe der Taxe hängt nur von der Gesamtzahl ab;
  99 gehört zur ersten, 100 und 399 gehören zur zweiten, 400 zur dritten Stufe.
* **Jede Stufe ist teurer, jedes Jahr ist teurer (`satz_stufen_steigen`, `satz_jahre_steigen`):** In
  jedem der Jahre 2024 bis 2027 sind die drei Beträge echt aufsteigend, und jeder Betrag ist in jedem
  späteren dieser Jahre höher.
* **Ohne beschäftigte behinderte Personen wächst die Taxe mit der Betriebsgröße
  (`taxe_ohne_behinderte_form`, `taxe_ohne_behinderte_monoton`):** Ein Betrieb mit `g` Dienstnehmern
  ohne beschäftigte behinderte Personen (leere Liste `behinderte`) zahlt monatlich `100 · Satz(Stufe) · (g / 25)` Cent; mit mehr
  Dienstnehmern zahlt er in 2024 bis 2027 nie weniger, auch nicht an den Stufengrenzen.
* **Eine Einstellung kann die Taxe auch über die Stufengrenze hinweg nie erhöhen
  (`einstellung_ueber_stufengrenze`):** Wird ein weiterer begünstigter, nach § 7 entlohnter
  Dienstnehmer (kein Lehrling) eingestellt, wächst die Gesamtzahl um 1, die Pflichtzahl bleibt (der
  Neue wird nach § 4 Abs 3 abgezogen) und die Anrechnung steigt um mindestens 1. Das gilt auch,
  wenn der Betrieb dadurch von 99 auf 100 oder von 399 auf 400 Dienstnehmer wächst und der höhere
  Betrag der nächsten Stufe gilt: Vorher fehlen höchstens 3 bzw. 15 Personen, nachher höchstens 2 bzw. 14;
  das ist zu wenig, als dass der höhere Betrag das eingesparte Fehlen aufwöge (Rechenfolge der Modellannahmen 1, 2 und 5
  des Moduls `BEinstG.Beschaeftigungspflicht`; ein **Befund über das Modell**, keine Aussage des Gesetzes).
* **Die Voraussetzung „nach § 7 entlohnt“ trägt den Satz (`einstellung_nicht_entlohnt_erhoeht`):** Zählt
  der neue begünstigte Dienstnehmer nicht für die Anrechnung (`entlohnt := false`), kann die Taxe über der
  Stufengrenze steigen (2026, 99 Dienstnehmer ohne Begünstigte: 1 032 Euro; mit dem neuen Dienstnehmer
  100 Dienstnehmer, 3 fehlende Personen: 1 455 Euro im Monat).

**Annahmen:** wie im Modul `BEinstG.Beschaeftigungspflicht` (Annahmen 1 bis 5). Die Sätze über die
Beträge gelten nur für 2024 bis 2027 (für andere Jahre gibt das Modell keinen Betrag, `none`).

## Rechtsprechung

Keine eigene: Die Sätze folgen aus Wortlaut und Modellannahmen. VwGH 2013/11/0130 (siehe
`BEinstG.Beschaeftigungspflicht`) bestätigt die Zählung nach Köpfen, die hier vorausgesetzt wird.

## Nicht modelliert

Was `BEinstG.Beschaeftigungspflicht` auslässt (Opferfürsorge, Nachweis, Vorschreibung, Verordnungen
nach § 1 Abs 2); Jahre ab 2028.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BEinstG.TaxeAllaussagen

open AustrianLawLean.BEinstG.Beschaeftigungspflicht

/-! ## Pflichtzahl und Stufe -/

/-- § 1 Abs 1 mit § 4 Abs 3 (Lesart: Abrundung, Modellannahme 1): Die Pflichtzahl `p` erfüllt für jeden
    Betrieb `25 · p ≤ Gesamtzahl − Begünstigte < 25 · (p + 1)`. -/
theorem pflichtzahl_grenzen (b : Betrieb) :
    25 * b.pflichtzahl ≤ b.gesamt - zaehle b.behinderte ∧
    b.gesamt - zaehle b.behinderte < 25 * (b.pflichtzahl + 1) := by
  unfold Betrieb.pflichtzahl
  omega

/-- § 1 Abs 1 Satz 1 (Lesart: Abrundung, Modellannahme 1; bei genau 25 Dienstnehmern, darunter einem
    Begünstigten, ist die Pflichtzahl im Modell 0): Es gibt genau dann eine Pflicht (Pflichtzahl mindestens 1), wenn nach Abzug der
    beschäftigten Begünstigten (§ 4 Abs 3) mindestens 25 Dienstnehmer bleiben. -/
theorem pflichtzahl_ab_eins_gdw (b : Betrieb) :
    1 ≤ b.pflichtzahl ↔ 25 ≤ b.gesamt - zaehle b.behinderte := by
  unfold Betrieb.pflichtzahl
  omega

/-- § 9 Abs 2 Satz 1 und 2: Stufen genau an den Grenzen 100 und 400 der Gesamtzahl. -/
theorem stufe_gdw (b : Betrieb) :
    (b.stufe = .bis99 ↔ b.gesamt ≤ 99) ∧
    (b.stufe = .von100 ↔ 100 ≤ b.gesamt ∧ b.gesamt ≤ 399) ∧
    (b.stufe = .ab400 ↔ 400 ≤ b.gesamt) := by
  unfold Betrieb.stufe
  split <;> (try split) <;> simp <;> omega

/-- Beispiel zu `stufe_gdw` und `pflichtzahl_grenzen`: 99, 100, 399, 400 Dienstnehmer ohne Begünstigte. -/
example :
    (⟨99, []⟩ : Betrieb).stufe = .bis99 ∧ (⟨100, []⟩ : Betrieb).stufe = .von100 ∧
    (⟨399, []⟩ : Betrieb).stufe = .von100 ∧ (⟨400, []⟩ : Betrieb).stufe = .ab400 ∧
    (⟨24, []⟩ : Betrieb).pflichtzahl = 0 ∧ (⟨25, []⟩ : Betrieb).pflichtzahl = 1 ∧
    (⟨49, []⟩ : Betrieb).pflichtzahl = 1 ∧ (⟨50, []⟩ : Betrieb).pflichtzahl = 2 := by
  decide

/-! ## Beträge der Jahre 2024 bis 2027 -/

/-- Für jedes der Jahre 2024 bis 2027 sind die drei Monatsbeträge bekannt und echt aufsteigend
    (Verallgemeinerung von `stufen_steigen`, das die vier Jahre einzeln aufzählt, über ein
    beliebiges Jahr dieses Bereichs). -/
theorem satz_stufen_steigen (jahr : Nat) (h1 : 2024 ≤ jahr) (h2 : jahr ≤ 2027) :
    ∃ a b c, satzEuro jahr .bis99 = some a ∧ satzEuro jahr .von100 = some b ∧
      satzEuro jahr .ab400 = some c ∧ a < b ∧ b < c := by
  obtain rfl | rfl | rfl | rfl : jahr = 2024 ∨ jahr = 2025 ∨ jahr = 2026 ∨ jahr = 2027 := by omega
  · exact ⟨320, 451, 477, rfl, rfl, rfl, by decide, by decide⟩
  · exact ⟨335, 472, 499, rfl, rfl, rfl, by decide, by decide⟩
  · exact ⟨344, 485, 512, rfl, rfl, rfl, by decide, by decide⟩
  · exact ⟨356, 501, 529, rfl, rfl, rfl, by decide, by decide⟩

/-- Jeder Monatsbetrag ist in jedem späteren der Jahre 2024 bis 2027 echt höher. -/
theorem satz_jahre_steigen (j j' : Nat) (h1 : 2024 ≤ j) (h2 : j < j') (h3 : j' ≤ 2027)
    (s : Stufe) :
    ∃ a b, satzEuro j s = some a ∧ satzEuro j' s = some b ∧ a < b := by
  obtain rfl | rfl | rfl | rfl : j = 2024 ∨ j = 2025 ∨ j = 2026 ∨ j = 2027 := by omega
  all_goals obtain rfl | rfl | rfl | rfl : j' = 2024 ∨ j' = 2025 ∨ j' = 2026 ∨ j' = 2027 := by omega
  all_goals cases s
  all_goals first
    | omega
    | exact ⟨_, _, rfl, rfl, by decide⟩

/-- Beispiel zu `satz_jahre_steigen`: erste Stufe 2024 gegen 2027 (320 gegen 356 Euro). -/
example : satzEuro 2024 .bis99 = some 320 ∧ satzEuro 2027 .bis99 = some 356 ∧ 320 < 356 := by
  decide

/-! ## Taxe ohne begünstigte Beschäftigte -/

/-- Betrieb ohne beschäftigte behinderte Personen: Die Monatstaxe ist `100 · Satz · (g / 25)` Cent (alle
    Jahre; für Jahre ohne Betrag `none`). -/
theorem taxe_ohne_behinderte_form (jahr g : Nat) :
    taxeMonatCent jahr ⟨g, []⟩ = (satzEuro jahr (Betrieb.stufe ⟨g, []⟩)).map fun s => 100 * s * (g / 25) := by
  simp [taxeMonatCent, Betrieb.fehlend, Betrieb.pflichtzahl, zaehle, angerechnet]

/-- In den Jahren 2024 bis 2027 zahlt ein Betrieb ohne beschäftigte behinderte Personen (leere Liste) mit mehr Dienstnehmern
    nie weniger Taxe, auch nicht an den Grenzen 100 und 400. -/
theorem taxe_ohne_behinderte_monoton (jahr : Nat) (h1 : 2024 ≤ jahr) (h2 : jahr ≤ 2027)
    (g g' : Nat) (hg : g ≤ g') (n m : Nat) (hn : taxeMonatCent jahr ⟨g, []⟩ = some n)
    (hm : taxeMonatCent jahr ⟨g', []⟩ = some m) : n ≤ m := by
  rw [taxe_ohne_behinderte_form] at hn hm
  simp only [Betrieb.stufe] at hn hm
  obtain rfl | rfl | rfl | rfl : jahr = 2024 ∨ jahr = 2025 ∨ jahr = 2026 ∨ jahr = 2027 := by omega
  all_goals
    (by_cases a : 400 ≤ g <;> by_cases b : 100 ≤ g <;> by_cases c : 400 ≤ g' <;>
      by_cases d : 100 ≤ g' <;> simp [a, b, c, d, satzEuro] at hn hm <;> omega)

/-- Beispiel zu `taxe_ohne_behinderte_monoton` (2026): 99 Dienstnehmer 1 032 Euro, 100 Dienstnehmer 1 940
    Euro im Monat; auch 399 gegen 400: 7 275 gegen 8 192 Euro (Pflichtzahl 15 gegen 16). -/
example :
    taxeMonatCent 2026 ⟨99, []⟩ = some 103200 ∧ taxeMonatCent 2026 ⟨100, []⟩ = some 194000 ∧
    taxeMonatCent 2026 ⟨399, []⟩ = some 727500 ∧ taxeMonatCent 2026 ⟨400, []⟩ = some 819200 := by
  decide

/-! ## Einstellung über die Stufengrenze -/

/-- Hilfssatz: Ein begünstigter, nach § 7 entlohnter Beschäftigter wird mit mindestens 1 angerechnet
    (§ 5 Abs 1). -/
theorem anrechnung_mindestens_eins (x : Beschaeftigter) (hb : x.beguenstigt = true)
    (he : x.entlohnt = true) : 1 ≤ x.anrechnung := by
  simp only [Beschaeftigter.anrechnung, hb, he, Bool.and_self, ite_true]
  split <;> omega

/-- **Eine Einstellung erhöht die Taxe nie, auch über die Stufengrenze** (Modellbefund, Jahre 2024 bis 2027):
    Hat ein Betrieb `g` Dienstnehmer und stellt er einen weiteren begünstigten, nach § 7 entlohnten
    Dienstnehmer ein (kein Lehrling, daher nach § 4 Abs 1 und 2 in der Gesamtzahl und nach § 4 Abs 3 von ihr
    abzuziehen), wird die Monatstaxe nicht höher, auch wenn der Betrieb dadurch auf 100 oder 400
    Dienstnehmer wächst und der höhere Betrag der nächsten Stufe gilt. Das trägt die Rechnung der
    Annahmen 1, 2 und 5 des Moduls `BEinstG.Beschaeftigungspflicht`; es ist eine Aussage über das Modell. -/
theorem einstellung_ueber_stufengrenze (jahr : Nat) (h1 : 2024 ≤ jahr) (h2 : jahr ≤ 2027)
    (g : Nat) (l : List Beschaeftigter) (x : Beschaeftigter) (hb : x.beguenstigt = true)
    (he : x.entlohnt = true) (hl : x.lehrling = false) (n m : Nat)
    (hn : taxeMonatCent jahr ⟨g, l⟩ = some n)
    (hm : taxeMonatCent jahr ⟨g + 1, x :: l⟩ = some m) : m ≤ n := by
  have hx := anrechnung_mindestens_eins x hb he
  have hz : zaehle (x :: l) = zaehle l + 1 := by simp [zaehle, hb, hl]; omega
  have hp : Betrieb.pflichtzahl ⟨g + 1, x :: l⟩ = Betrieb.pflichtzahl ⟨g, l⟩ := by
    simp only [Betrieb.pflichtzahl, hz]
    congr 1
    omega
  have hf : Betrieb.fehlend ⟨g + 1, x :: l⟩ + 1 ≤ Betrieb.fehlend ⟨g, l⟩ ∨
      Betrieb.fehlend ⟨g, l⟩ = 0 ∧ Betrieb.fehlend ⟨g + 1, x :: l⟩ = 0 := by
    simp only [Betrieb.fehlend, hp, angerechnet]
    omega
  have hpz : Betrieb.pflichtzahl ⟨g, l⟩ ≤ g / 25 := by
    simp only [Betrieb.pflichtzahl]
    omega
  have hfp : Betrieb.fehlend ⟨g, l⟩ ≤ Betrieb.pflichtzahl ⟨g, l⟩ := by
    simp only [Betrieb.fehlend]
    omega
  unfold taxeMonatCent at hn hm
  simp only [Betrieb.stufe] at hn hm
  generalize Betrieb.fehlend ⟨g, l⟩ = f at *
  generalize Betrieb.fehlend ⟨g + 1, x :: l⟩ = f' at *
  obtain rfl | rfl | rfl | rfl : jahr = 2024 ∨ jahr = 2025 ∨ jahr = 2026 ∨ jahr = 2027 := by omega
  all_goals
    (by_cases a : 400 ≤ g <;> by_cases b : 100 ≤ g <;> by_cases c : 400 ≤ g + 1 <;>
      by_cases d : 100 ≤ g + 1 <;> simp [a, b, c, d, satzEuro] at hn hm <;> omega)

/-- Gegenstück: Zählt der neue begünstigte Dienstnehmer nicht für die Anrechnung (nicht nach § 7 entlohnt,
    § 5 Abs 1), kann dieselbe Einstellung die Monatstaxe über der Stufengrenze erhöhen: 2026, 99
    Dienstnehmer ohne Begünstigte (1 032 Euro) gegen 100 Dienstnehmer mit ihm (1 455 Euro). Die Voraussetzung
    `entlohnt` in `einstellung_ueber_stufengrenze` kann also nicht entfallen. -/
theorem einstellung_nicht_entlohnt_erhoeht :
    taxeMonatCent 2026 ⟨99, []⟩ = some 103200 ∧
    taxeMonatCent 2026
      ⟨100, [{ grad := 60, alter := 40, entlohnt := false }]⟩ = some 145500 ∧
    103200 < 145500 := by
  decide

/-- Beispiele zu `einstellung_ueber_stufengrenze` (2026, begünstigte Person mit 60 vH, 40 Jahre, entlohnt):
    von 99 auf 100 Dienstnehmer sinkt die Monatstaxe von 1 032 auf 970 Euro, von 399 auf 400 von 7 275 auf
    7 168 Euro; zum Vergleich steigt sie ohne begünstigte Person von 99 auf 100 Dienstnehmer auf 1 940 Euro
    (`taxe_ohne_behinderte_monoton`). -/
example :
    taxeMonatCent 2026 ⟨99, []⟩ = some 103200 ∧
    taxeMonatCent 2026 ⟨100, [{ grad := 60, alter := 40 }]⟩ = some 97000 ∧
    taxeMonatCent 2026 ⟨399, []⟩ = some 727500 ∧
    taxeMonatCent 2026 ⟨400, [{ grad := 60, alter := 40 }]⟩ = some 716800 ∧
    taxeMonatCent 2026 ⟨100, []⟩ = some 194000 := by
  decide

end AustrianLawLean.BEinstG.TaxeAllaussagen
