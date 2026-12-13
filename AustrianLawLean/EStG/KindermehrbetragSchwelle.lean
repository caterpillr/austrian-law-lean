import AustrianLawLean.EStG.Absetzbetraege

/-!
# Kindermehrbetrag (§ 33 Abs 7 EStG 1988): Schwelle nach Wortlaut und nach Verwaltungspraxis

Fassung: RIS, geltende Fassung am 3. Dezember 2026 (<https://ris.bka.gv.at/eli/bgbl/1988/400/P33/NOR40279893>, `NOR40279893`).

§ 33 Abs 7 EStG 1988 (Auszug): „Ergibt sich bei Steuerpflichtigen, die [...] nach Abs. 1 eine Einkommensteuer unter 700 Euro, gilt bei Vorhandensein eines
Kindes (§ 106 Abs. 1) Folgendes: Die Differenz zwischen 700 Euro und der Einkommensteuer nach Abs. 1 ist als Kindermehrbetrag zu erstatten, wenn
a) der Alleinverdiener- oder Alleinerzieherabsetzbetrag zusteht oder b) [...]. Dieser Betrag erhöht sich für jedes weitere Kind (§ 106 Abs. 1) um den
Betrag von 700 Euro.“

`Absetzbetraege.kindermehrbetragCent` rechnet mit der Schwelle „700 Euro je Kind“ (`t < 70000 * kinder`). Dieses Modul stellt daneben die
Lesart, die dem Wortlaut allein folgt (Schwelle 700 Euro für alle Kinderzahlen, nur der Betrag wächst), und beweist, wo beide
auseinandergehen. Es ändert keine Definition. Alle Beträge in Cent; `t` ist die Einkommensteuer nach Abs 1 (Tarifsteuer).

## Spannungen

### Bei mehreren Kindern: Wortlaut nennt nur eine Schwelle von 700 Euro, die Verwaltungspraxis gibt sie je Kind an
**Art:** Ergänzung

**Wortlaut:** § 33 Abs 7 EStG 1988: „Ergibt sich [...] nach Abs. 1 eine Einkommensteuer unter 700 Euro, gilt bei Vorhandensein eines Kindes (§ 106 Abs. 1) Folgendes: Die Differenz zwischen 700 Euro und der Einkommensteuer nach Abs. 1 ist als Kindermehrbetrag zu erstatten, wenn [...] Dieser Betrag erhöht sich für jedes weitere Kind (§ 106 Abs. 1) um den Betrag von 700 Euro.“ (`NOR40279893`)

**Verwaltungspraxis (kein Gericht, nicht bindend):** Die Übersichtsseite „Steuerabsetzbeträge“ des BMF (https://www.bmf.gv.at/themen/steuern/arbeitnehmerveranlagung/steuertarif-steuerabsetzbetraege/uebersicht-steuerabsetzbetraege.html, Stand der Seite 1. Jänner 2026) nennt im Abschnitt Kindermehrbetrag für 2026: „Bei zwei Kindern 20.538 Euro (Einkommensteuer unter 1.400 Euro)“, „Bei drei Kindern 23.356 Euro (Einkommensteuer unter 2.100 Euro)“. Die Erhöhung um 700 Euro je weiteres Kind gilt dort also auch für die Schwelle. (Gelesen über einen Seitenabruf, nicht im RIS; die Randzahl der LStR 2002 zum Kindermehrbetrag, Rz 810a, wurde nicht im Wortlaut gelesen.)

**Modell:** `Absetzbetraege.kindermehrbetragCent` folgt der Verwaltungspraxis (Schwelle `70000 * kinder`). `kindermehrbetragWortlautCent` folgt dem Wortlaut allein. Bei zwei Kindern und 1 000 Euro Tarifsteuer ergibt die Praxis 400 Euro, der Wortlaut 0 Euro (`unterschied_beispiel`, `unterschied_gdw`).

## Befunde

* **Beide Lesarten stimmen unter 700 Euro Tarifsteuer und bei einem Kind überein (`gleich_unter_700`, `gleich_bei_einem_kind`)**, und die Praxis-Lesart gibt nie weniger
  als die Wortlaut-Lesart (`wortlaut_le_praxis`). Sie gehen genau bei mindestens zwei Kindern und einer Tarifsteuer von 700 Euro bis unter 700 Euro mal Kinderzahl
  auseinander (`unterschied_gdw`); dort ist der Wortlaut-Betrag null, der Praxis-Betrag positiv (`unterschied_werte`).
* **Praxis-Lesart: Steuer plus Kindermehrbetrag ergeben genau 700 Euro je Kind (`steuer_plus_mehrbetrag`)**, solange die Tarifsteuer unter der Schwelle liegt;
  der Betrag steigt mit steigender Tarifsteuer nie (`praxis_antiton`) und ist ab der Schwelle null (`praxis_null_ab_schwelle`).
  Annahme: Die Anspruchsvoraussetzungen (Abs 7 lit a oder b, Einkünfte) sind erfüllt (Parameter `berechtigt`).

## Nicht modelliert

Die Voraussetzungen des Abs 7 (Einkünfte an 30 Tagen, Alleinverdiener- oder Alleinerzieherabsetzbetrag, Partner nach lit b), die Zusammenrechnung
zwischenstaatlich steuerfreier Einkünfte und die Frage, welche Lesart ein Gericht wählen würde: Dazu wurde keine Entscheidung gefunden: Die RIS-Abfrage nach der Norm „EStG 1988 §33 Abs7“ beim VwGH und bei der Justiz ergab am 13. Dezember 2026 je 0 Treffer
(BFG-Entscheidungen zum Kindermehrbetrag betrafen die Einkünfte-Voraussetzung, nicht die Kinderzahl).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EStG.KindermehrbetragSchwelle

open Absetzbetraege

/-- Kindermehrbetrag in Cent nach dem Wortlaut des § 33 Abs 7 allein (Lesart): Schwelle „Einkommensteuer unter 700 Euro“ für jede Kinderzahl, Betrag
    „Differenz zwischen 700 Euro und der Einkommensteuer“, „erhöht sich für jedes weitere Kind (§ 106 Abs. 1) um den Betrag von 700 Euro“. -/
def kindermehrbetragWortlautCent (berechtigt : Bool) (kinder tarifSteuerCent : Nat) : Nat :=
  if berechtigt && 0 < kinder && tarifSteuerCent < 70000 then
    70000 * kinder - tarifSteuerCent
  else 0

/-- Unter 700 Euro Tarifsteuer stimmen beide Lesarten überein. -/
theorem gleich_unter_700 (b : Bool) (k t : Nat) (h : t < 70000) :
    kindermehrbetragWortlautCent b k t = kindermehrbetragCent b k t := by
  unfold kindermehrbetragWortlautCent kindermehrbetragCent
  cases b <;> simp
  by_cases hk : 0 < k
  · have : t < 70000 * k := by omega
    simp [hk, h, this]
  · simp [hk]

/-- Bei einem Kind stimmen beide Lesarten für jede Tarifsteuer überein. -/
theorem gleich_bei_einem_kind (b : Bool) (t : Nat) :
    kindermehrbetragWortlautCent b 1 t = kindermehrbetragCent b 1 t := by
  unfold kindermehrbetragWortlautCent kindermehrbetragCent
  cases b <;> simp

/-- Die Praxis-Lesart gibt nie weniger als die Wortlaut-Lesart. -/
theorem wortlaut_le_praxis (b : Bool) (k t : Nat) :
    kindermehrbetragWortlautCent b k t ≤ kindermehrbetragCent b k t := by
  unfold kindermehrbetragWortlautCent kindermehrbetragCent
  cases b <;> simp
  by_cases hk : 0 < k
  · by_cases h : t < 70000
    · have : t < 70000 * k := by omega
      simp [hk, h, this]
    · simp [h]
  · simp [hk]

/-- Die Lesarten gehen genau dort auseinander, wo mindestens zwei Kinder da sind und die Tarifsteuer zwischen 700 Euro (einschließlich)
    und 700 Euro mal Kinderzahl (ausschließlich) liegt (bei erfüllten Voraussetzungen); die Werte dort zeigt `unterschied_werte`. -/
theorem unterschied_gdw (k t : Nat) (hk : 0 < k) :
    kindermehrbetragWortlautCent true k t ≠ kindermehrbetragCent true k t ↔
      70000 ≤ t ∧ t < 70000 * k := by
  unfold kindermehrbetragWortlautCent kindermehrbetragCent
  simp only [Bool.true_and, hk, decide_true, Bool.and_true]
  by_cases h1 : t < 70000
  · have : t < 70000 * k := by omega
    simp [h1, this]
  · by_cases h2 : t < 70000 * k
    · simp [h1, h2]
      omega
    · simp [h1, h2]

/-- Im Unterschiedsbereich ist der Wortlaut-Betrag null und der Praxis-Betrag der Rest bis `70000 * k`. -/
theorem unterschied_werte (k t : Nat) (h1 : 70000 ≤ t) (h2 : t < 70000 * k) :
    kindermehrbetragWortlautCent true k t = 0 ∧
    kindermehrbetragCent true k t = 70000 * k - t ∧ 0 < 70000 * k - t := by
  have hk : 0 < k := by
    rcases Nat.eq_zero_or_pos k with h | h
    · subst h; omega
    · exact h
  unfold kindermehrbetragWortlautCent kindermehrbetragCent
  have : ¬ t < 70000 := by omega
  simp [hk, this, h2]
  omega

/-- Praxis-Lesart (bei erfüllten Voraussetzungen): Solange die Tarifsteuer unter der Schwelle liegt, ergeben Steuer und Kindermehrbetrag zusammen genau 700 Euro je Kind. -/
theorem steuer_plus_mehrbetrag (k t : Nat) (hk : 0 < k) (h : t < 70000 * k) :
    t + kindermehrbetragCent true k t = 70000 * k := by
  unfold kindermehrbetragCent
  simp [hk, h]
  omega

/-- Praxis-Lesart: Der Kindermehrbetrag steigt mit steigender Tarifsteuer nie. -/
theorem praxis_antiton (b : Bool) (k s t : Nat) (h : s ≤ t) :
    kindermehrbetragCent b k t ≤ kindermehrbetragCent b k s := by
  unfold kindermehrbetragCent
  split <;> split <;> first | omega | (simp_all; omega)

/-- Praxis-Lesart: Ab der Schwelle (700 Euro mal Kinderzahl) ist der Kindermehrbetrag null. -/
theorem praxis_null_ab_schwelle (b : Bool) (k t : Nat) (h : 70000 * k ≤ t) :
    kindermehrbetragCent b k t = 0 := by
  unfold kindermehrbetragCent
  split <;> omega

/-- Zwei Kinder, 1 000 Euro Tarifsteuer (bei erfüllten Voraussetzungen): Praxis 400 Euro, Wortlaut 0 Euro. -/
theorem unterschied_beispiel :
    kindermehrbetragCent true 2 100000 = 40000 ∧
    kindermehrbetragWortlautCent true 2 100000 = 0 := by decide

/-- Beide Seiten der Grenzen bei zwei Kindern: unter 700 Euro gleich, ab 700 Euro verschieden, 1 399,99 Euro: ein Cent (Praxis), ab 1 400 Euro null (beide). -/
theorem grenzen_zwei_kinder :
    kindermehrbetragCent true 2 69999 = 70001 ∧ kindermehrbetragWortlautCent true 2 69999 = 70001 ∧
    kindermehrbetragCent true 2 70000 = 70000 ∧ kindermehrbetragWortlautCent true 2 70000 = 0 ∧
    kindermehrbetragCent true 2 139999 = 1 ∧ kindermehrbetragWortlautCent true 2 139999 = 0 ∧
    kindermehrbetragCent true 2 140000 = 0 ∧ kindermehrbetragWortlautCent true 2 140000 = 0 := by decide

/-- Grenzen der Kinderzahl und der Voraussetzungen: ohne Kind kein Kindermehrbetrag, bei einem Kind beide Seiten der Schwelle, ohne erfüllte Voraussetzungen null. -/
theorem grenzen_kinder_und_berechtigt :
    kindermehrbetragWortlautCent true 0 0 = 0 ∧ kindermehrbetragCent true 0 0 = 0 ∧
    kindermehrbetragWortlautCent true 1 69999 = 1 ∧ kindermehrbetragCent true 1 69999 = 1 ∧
    kindermehrbetragWortlautCent true 1 70000 = 0 ∧ kindermehrbetragCent true 1 70000 = 0 ∧
    kindermehrbetragWortlautCent false 2 0 = 0 ∧ kindermehrbetragCent false 2 0 = 0 := by decide

/-- Drei Kinder, 1 500 Euro Tarifsteuer: Praxis 600 Euro (2 100 − 1 500), Wortlaut 0 Euro. -/
theorem unterschied_drei_kinder :
    kindermehrbetragCent true 3 150000 = 60000 ∧ kindermehrbetragWortlautCent true 3 150000 = 0 := by decide

end AustrianLawLean.EStG.KindermehrbetragSchwelle
