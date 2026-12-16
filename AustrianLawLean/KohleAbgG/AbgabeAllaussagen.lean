import AustrianLawLean.KohleAbgG.Abgabe

/-!
# Kohleabgabe: Abgabe und Bagatellgrenze für alle Mengen (§ 5 Abs 1 und 2, § 6 Abs 1 und 2 KohleAbgG)

Fassung: wie `AustrianLawLean.KohleAbgG.Abgabe` (RIS, geltende Fassung vom 7. Dezember 2026, CC BY 4.0; § 5 `NOR40043730`,
§ 6 `NOR40258757`). Dieses Modul ändert keine Definition; es beweist für alle Mengen, was `Abgabe` an einzelnen Werten mit
`decide` prüft (`satz_konstant`, `bagatelle_monat`, Beispiel 2 000 kg und 500 kg).

Wortlaut (wie im Kopf von `Abgabe`): § 5 Abs 2: „Die Abgabe beträgt 0,05 Euro je kg.“ § 6 Abs 1 Satz 2: „Beträge unter 50 Euro sind
nicht zu entrichten.“ § 6 Abs 2: „Zum letzten Fälligkeitstag für jedes Kalenderjahr sind Abweichungen der selbst berechneten bzw.
entrichteten Beträge von der tatsächlichen Jahresabgabenschuld auszugleichen.“

## Befunde

* **Die Rundung nach § 204 BAO wirkt bei der Kohleabgabe nie** (`abgabe_cent`): Der Satz von 0,05 Euro je kg sind genau 5 Cent je kg;
  für jede Menge ist die Abgabe in Cent `5 * kg`, gerundet und ungerundet gleich (`abgabe_gerundet_gleich_abgerundet`). Das gilt für jede
  Menge, nicht nur für die Beispiele (anders als bei Erdgas und Strom, wo ein Satz auf Bruchteile eines Cents lauten kann).
* **Die Abgabe ist über Teilmengen additiv** (`abgabe_add`): Mehrere Lieferungen im selben Monat dürfen zusammengerechnet werden, ohne dass
  Rundung etwas verändert (Annahme: Bemessungsgrundlage ist die im Kalendermonat gelieferte oder verbrauchte Menge, § 6 Abs 1 Satz 1).
* **Die Schwelle liegt bei 1 000 kg im Monat** (`zuEntrichten_abgabe_null_gdw`): Bei der **Lesart** der Bagatellgrenze je Kalendermonat (`Abgabe`,
  Annahme 4) ist die Abgabe eines Monats genau dann nicht zu entrichten, wenn weniger als 1 000 kg geliefert oder verbraucht wurden (999 kg
  sind 49,95 Euro, 1 000 kg sind 50 Euro).
* **Die Grenze nimmt nie mehr, als sie fallen lässt** (`zuEntrichten_le`, `zuEntrichten_monoton`, `zuEntrichten_null_oder_voll`): Der entrichtete Betrag
  ist nie größer als die Abgabe, wächst mit ihr, und der Ausfall ist höchstens 4 999 Cent (`ausfall_hoechstens`).
* **Teilen hilft nur dem Abgabenschuldner** (`zuEntrichten_superadditiv`): Wer die Menge auf mehrere Kalendermonate verteilt, entrichtet in der Summe
  nie mehr als bei einer Zusammenfassung (unter der Lesart je Kalendermonat; der Wortlaut sagt nicht, ob § 6 Abs 2 den nicht entrichteten
  Betrag im Jahresausgleich wieder erfasst, offen, `Abgabe`).
* **Ausfall im Jahr:** Unter derselben Lesart ohne Jahresausgleich fallen höchstens zwölf Monatsbeträge zu je 4 999 Cent aus
  (`ausfall_jahr_hoechstens`, 599,88 Euro), das sind 11 988 kg im Jahr (`kg_ohne_zahlung_jahr`, 12 × 999). Das ist eine Folge der Lesart, keine
  Aussage über die Rechtslage.

## Nicht modelliert

Wie in `Abgabe` (Erhebung, Jahresausgleich nach § 6 Abs 2 und 3, Vergütung); der Jahresausgleich ist ausdrücklich nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KohleAbgG.AbgabeAllaussagen

open Energieabgaben.Gemeinsam
open KohleAbgG.Abgabe

/-! ## Satz und Rundung -/

/-- § 5 Abs 2: Die Abgabe in Cent ist für jede Menge genau `5 * kg` (0,05 Euro je kg sind 5 Cent je kg); die kaufmännische Rundung nach
    § 204 BAO ändert nichts. Satz über das Modell (Satz in Millicent, 1 Cent sind 1 000 Millicent). -/
theorem abgabe_cent (kg : Nat) : inCentGerundet (abgabe kg) = 5 * kg := by
  unfold inCentGerundet abgabe satz
  omega

/-- Beispiel zu `abgabe_cent`: 2 000 kg sind 10 000 Cent, 1 kg sind 5 Cent. -/
example : inCentGerundet (abgabe 2000) = 5 * 2000 ∧ inCentGerundet (abgabe 1) = 5 := by decide

/-- Gerundet und abgerundet ist bei der Kohleabgabe dasselbe, für jede Menge. -/
theorem abgabe_gerundet_gleich_abgerundet (kg : Nat) : inCentGerundet (abgabe kg) = inCentAbgerundet (abgabe kg) := by
  unfold inCentGerundet inCentAbgerundet abgabe satz
  omega

/-- Beispiel: 333 kg, 1 665 Cent in beiden Rechnungen. -/
example : inCentGerundet (abgabe 333) = 1665 ∧ inCentAbgerundet (abgabe 333) = 1665 := by decide

/-- Die Abgabe ist über Teilmengen additiv (Millicent und Cent). -/
theorem abgabe_add (a b : Nat) :
    abgabe (a + b) = abgabe a + abgabe b ∧ inCentGerundet (abgabe (a + b)) = inCentGerundet (abgabe a) + inCentGerundet (abgabe b) := by
  refine ⟨?_, ?_⟩
  · unfold abgabe; exact Nat.add_mul a b satz
  · rw [abgabe_cent, abgabe_cent, abgabe_cent]; omega

/-- Beispiel zu `abgabe_add`: 600 kg und 450 kg sind zusammen 1 050 kg, 5 250 Cent. -/
example : inCentGerundet (abgabe (600 + 450)) = 3000 + 2250 := by decide

/-! ## Bagatellgrenze (§ 6 Abs 1 Satz 2, Lesart je Kalendermonat) -/

/-- Der entrichtete Betrag ist nie größer als die Abgabe. -/
theorem zuEntrichten_le (c : Nat) : zuEntrichten c ≤ c := by
  unfold zuEntrichten; split <;> omega

/-- Der entrichtete Betrag wächst mit der Abgabe (an der Schwelle springt er von 0 auf 5 000 Cent). -/
theorem zuEntrichten_monoton {a b : Nat} (h : a ≤ b) : zuEntrichten a ≤ zuEntrichten b := by
  unfold zuEntrichten; split <;> split <;> omega

/-- Beispiel zu `zuEntrichten_monoton`: 4 999 ≤ 5 000, also 0 ≤ 5 000. -/
example : zuEntrichten 4999 ≤ zuEntrichten 5000 := zuEntrichten_monoton (by decide)

/-- Ausfall: Was die Grenze nicht erhebt, ist höchstens 4 999 Cent. -/
theorem ausfall_hoechstens (c : Nat) : c - zuEntrichten c ≤ 4999 := by
  unfold zuEntrichten; split <;> omega

/-- Genau bei weniger als 1 000 kg ist die Abgabe des Monats nicht zu entrichten (0 kg eingeschlossen: dort ist nichts geschuldet). -/
theorem zuEntrichten_abgabe_null_gdw (kg : Nat) :
    zuEntrichten (inCentGerundet (abgabe kg)) = 0 ↔ kg < 1000 := by
  rw [abgabe_cent]
  unfold zuEntrichten
  split <;> omega

/-- Beispiele zu `zuEntrichten_abgabe_null_gdw`: 999 kg nicht, 1 000 kg zu entrichten (beidseitig der Schwelle). -/
example : zuEntrichten (inCentGerundet (abgabe 999)) = 0 ∧ zuEntrichten (inCentGerundet (abgabe 1000)) = 5000 := by decide

/-- Entweder nichts oder der volle Betrag wird entrichtet; ab 1 000 kg stets der volle Betrag. -/
theorem zuEntrichten_voll (kg : Nat) (h : 1000 ≤ kg) : zuEntrichten (inCentGerundet (abgabe kg)) = 5 * kg := by
  rw [abgabe_cent]; unfold zuEntrichten; split <;> omega

/-- Die Zusammenfassung zweier Beträge entrichtet nie weniger als beide einzeln (Teilen hilft nur dem Abgabenschuldner; Lesart je
    Kalendermonat, ohne Jahresausgleich). -/
theorem zuEntrichten_superadditiv (a b : Nat) : zuEntrichten a + zuEntrichten b ≤ zuEntrichten (a + b) := by
  unfold zuEntrichten; split <;> split <;> split <;> omega

/-- Beispiel zu `zuEntrichten_superadditiv` mit echtem Unterschied: Zwei Monate zu je 3 000 Cent entrichten je 0, zusammen (6 000 Cent) wären es 6 000. -/
example : zuEntrichten 3000 + zuEntrichten 3000 = 0 ∧ zuEntrichten (3000 + 3000) = 6000 := by decide

/-- Im Jahr (zwölf Monate) fallen unter dieser Lesart höchstens 12 × 4 999 Cent aus. -/
theorem ausfall_jahr_hoechstens (m : List Nat) (h : m.length ≤ 12) :
    m.foldl (· + ·) 0 - (m.map zuEntrichten).foldl (· + ·) 0 ≤ 12 * 4999 := by
  have key : ∀ (l : List Nat) (s t : Nat), t ≤ s →
      (l.foldl (· + ·) s) - ((l.map zuEntrichten).foldl (· + ·) t) ≤ (s - t) + 4999 * l.length := by
    intro l
    induction l with
    | nil => intro s t ht; simp
    | cons x xs ih =>
      intro s t ht
      have h1 := zuEntrichten_le x
      have h2 := ausfall_hoechstens x
      have := ih (s + x) (t + zuEntrichten x) (by omega)
      simp only [List.foldl, List.map, List.length]
      omega
  have := key m 0 0 (by omega)
  omega

/-- Beispiel: Zwölf Monate zu je 4 999 Cent: nichts wird entrichtet, 59 988 Cent (599,88 Euro) fallen aus, genau die Schranke. -/
example :
    (List.replicate 12 4999).foldl (· + ·) 0 - ((List.replicate 12 4999).map zuEntrichten).foldl (· + ·) 0 = 12 * 4999 := by
  decide

/-- Zwölf Monate zu je 999 kg ergeben 11 988 kg, ohne dass in einem Monat etwas zu entrichten ist (Lesart je Kalendermonat). -/
theorem kg_ohne_zahlung_jahr : 12 * 999 = 11988 ∧ zuEntrichten (inCentGerundet (abgabe 999)) = 0 := by decide

end AustrianLawLean.KohleAbgG.AbgabeAllaussagen
