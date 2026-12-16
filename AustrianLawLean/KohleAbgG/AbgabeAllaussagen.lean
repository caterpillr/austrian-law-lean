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
  Rundung etwas verändert (Bemessungsgrundlage ist die gelieferte oder verbrauchte Menge in kg, § 5 Abs 1; der Kalendermonat als Zeitraum ist § 6 Abs 1 Satz 1).
* **Die Schwelle liegt bei 1 000 kg im Monat** (`zuEntrichten_abgabe_null_gdw`): Bei der **Lesart** der Bagatellgrenze je Kalendermonat (`Abgabe`,
  Annahme 4) ist die Abgabe eines Monats genau dann nicht zu entrichten, wenn weniger als 1 000 kg geliefert oder verbraucht wurden (999 kg
  sind 49,95 Euro, 1 000 kg sind 50 Euro).
* **Die Grenze nimmt nie mehr, als sie fallen lässt** (`zuEntrichten_le`, `zuEntrichten_monoton`, `Abgabe.zuEntrichten_null_oder_voll`): Der entrichtete Betrag
  ist nie größer als die Abgabe und wächst mit ihr; für beliebige Cent-Beträge fallen höchstens 4 999 Cent aus (`ausfall_hoechstens`), bei der Kohleabgabe
  höchstens 4 995 Cent (`ausfall_kohle_hoechstens`; die Abgabe ist ein Vielfaches von 5 Cent, die Schranke gilt bei 999 kg scharf).
* **Rechnerisch hilft Aufteilen auf Monate dem Schuldner** (`zuEntrichten_superadditiv`): Unter der Lesart je Kalendermonat ohne Jahresausgleich wird bei
  getrennten Beträgen in der Summe nie mehr entrichtet als bei einem zusammengefassten Betrag (Aussage über Cent-Beträge; ob § 6 Abs 2 den Rest im
  Jahresausgleich wieder erfasst, sagt der Wortlaut nicht, offen, `Abgabe`).
* **Ausfall im Jahr:** Unter derselben Lesart ohne Jahresausgleich fallen bei höchstens zwölf Monatsmengen höchstens 12 × 4 995 Cent aus
  (`ausfall_jahr_hoechstens`, 599,40 Euro); zwölf Monate zu je 999 kg (11 988 kg) erreichen das, ohne dass je etwas zu entrichten ist
  (`kg_ohne_zahlung_jahr`). Folge der Lesart, keine Aussage über die Rechtslage.

## Nicht modelliert

Wie in `Abgabe` (Erhebung, Jahresausgleich nach § 6 Abs 2, Vergütung); der Jahresausgleich ist ausdrücklich nicht gerechnet.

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
example : inCentGerundet (abgabe (600 + 450)) = 3000 + 2250 ∧ abgabe (600 + 450) = abgabe 600 + abgabe 450 := by decide

/-! ## Bagatellgrenze (§ 6 Abs 1 Satz 2, Lesart je Kalendermonat) -/

/-- Der entrichtete Betrag ist nie größer als die Abgabe. -/
theorem zuEntrichten_le (c : Nat) : zuEntrichten c ≤ c := by
  unfold zuEntrichten; split <;> omega

/-- Der entrichtete Betrag wächst mit der Abgabe (an der Schwelle springt er von 0 auf 5 000 Cent). -/
theorem zuEntrichten_monoton {a b : Nat} (h : a ≤ b) : zuEntrichten a ≤ zuEntrichten b := by
  unfold zuEntrichten; split <;> split <;> omega

/-- Beispiele zu `zuEntrichten_monoton`: 4 999 ≤ 5 000, also 0 ≤ 5 000; und gleicher Ausgang oberhalb der Schwelle. -/
example : zuEntrichten 4999 ≤ zuEntrichten 5000 ∧ zuEntrichten 5000 ≤ zuEntrichten 5001 :=
  ⟨zuEntrichten_monoton (by decide), zuEntrichten_monoton (by decide)⟩

/-- Beispiele zu `zuEntrichten_voll`: 1 000 und 1 001 kg voll, 999 kg nichts (Gegenseite). -/
example : zuEntrichten (inCentGerundet (abgabe 1000)) = 5 * 1000 ∧ zuEntrichten (inCentGerundet (abgabe 1001)) = 5 * 1001 ∧
    zuEntrichten (inCentGerundet (abgabe 999)) = 0 := by decide

/-- Beispiel: 0 kg, nichts zu entrichten. -/
example : zuEntrichten (inCentGerundet (abgabe 0)) = 0 := by decide

/-- Beispiele zu `zuEntrichten_le`: 4 999 Cent werden nicht entrichtet (0 ≤ 4 999), 5 000 Cent voll. -/
example : zuEntrichten 4999 ≤ 4999 ∧ zuEntrichten 5000 ≤ 5000 := by decide

/-- Ausfall: Was die Grenze nicht erhebt, ist höchstens 4 999 Cent. -/
theorem ausfall_hoechstens (c : Nat) : c - zuEntrichten c ≤ 4999 := by
  unfold zuEntrichten; split <;> omega

/-- Beispiele zu `ausfall_hoechstens`: bei 4 999 Cent fallen 4 999 aus, bei 5 000 Cent nichts. -/
example : 4999 - zuEntrichten 4999 = 4999 ∧ 5000 - zuEntrichten 5000 = 0 := by decide

/-- Lesart je Kalendermonat: Genau bei weniger als 1 000 kg ist die Abgabe des Monats nicht zu entrichten (0 kg eingeschlossen: dort ist nichts geschuldet). Beispiele unten. -/
theorem zuEntrichten_abgabe_null_gdw (kg : Nat) :
    zuEntrichten (inCentGerundet (abgabe kg)) = 0 ↔ kg < 1000 := by
  rw [abgabe_cent]
  unfold zuEntrichten
  split <;> omega

/-- Beispiele zu `zuEntrichten_abgabe_null_gdw`: 999 kg nicht, 1 000 kg zu entrichten (beidseitig der Schwelle). -/
example : zuEntrichten (inCentGerundet (abgabe 999)) = 0 ∧ zuEntrichten (inCentGerundet (abgabe 1000)) = 5000 := by decide

/-- Lesart je Kalendermonat: Ab 1 000 kg wird stets der volle Betrag `5 * kg` Cent entrichtet (die Aussage „nichts oder voll“ steht in
    `Abgabe.zuEntrichten_null_oder_voll`). -/
theorem zuEntrichten_voll (kg : Nat) (h : 1000 ≤ kg) : zuEntrichten (inCentGerundet (abgabe kg)) = 5 * kg := by
  rw [abgabe_cent]; unfold zuEntrichten; split <;> omega

/-- Rechnerische Aussage über Cent-Beträge unter der Lesart je Kalendermonat (ohne Jahresausgleich): Die Zusammenfassung zweier Beträge
    entrichtet nie weniger als beide einzeln. Dass das Gesetz eine Zusammenfassung mehrerer Monate vorsieht, sagt es nicht. -/
theorem zuEntrichten_superadditiv (a b : Nat) : zuEntrichten a + zuEntrichten b ≤ zuEntrichten (a + b) := by
  unfold zuEntrichten; split <;> split <;> split <;> omega

/-- Beispiel zu `zuEntrichten_superadditiv` mit echtem Unterschied: Zwei Monate zu je 3 000 Cent entrichten je 0, zusammen (6 000 Cent) wären es 6 000. -/
example : zuEntrichten 3000 + zuEntrichten 3000 = 0 ∧ zuEntrichten (3000 + 3000) = 6000 := by decide

/-- Für Kohle ist der Ausfall je Monat sogar höchstens 4 995 Cent (die Abgabe ist stets ein Vielfaches von 5 Cent; die Schranke ist bei
    999 kg erreicht). Lesart je Kalendermonat. -/
theorem ausfall_kohle_hoechstens (kg : Nat) :
    inCentGerundet (abgabe kg) - zuEntrichten (inCentGerundet (abgabe kg)) ≤ 4995 := by
  rw [abgabe_cent]; unfold zuEntrichten; split <;> omega

/-- Beispiele zu `ausfall_kohle_hoechstens`: bei 999 kg fallen 4 995 Cent aus (Schranke erreicht), bei 1 000 kg nichts. -/
example :
    inCentGerundet (abgabe 999) - zuEntrichten (inCentGerundet (abgabe 999)) = 4995 ∧
    inCentGerundet (abgabe 1000) - zuEntrichten (inCentGerundet (abgabe 1000)) = 0 := by decide

/-- Im Jahr (höchstens zwölf Monatsmengen in kg) fallen unter der Lesart je Kalendermonat und ohne Jahresausgleich höchstens
    12 × 4 995 Cent aus (59 940 Cent, 599,40 Euro). -/
theorem ausfall_jahr_hoechstens (m : List Nat) (h : m.length ≤ 12) :
    (m.map (fun kg => inCentGerundet (abgabe kg))).foldl (· + ·) 0 -
      (m.map (fun kg => zuEntrichten (inCentGerundet (abgabe kg)))).foldl (· + ·) 0 ≤ 12 * 4995 := by
  have key : ∀ (l : List Nat) (s t : Nat), t ≤ s →
      ((l.map (fun kg => inCentGerundet (abgabe kg))).foldl (· + ·) s) -
        ((l.map (fun kg => zuEntrichten (inCentGerundet (abgabe kg)))).foldl (· + ·) t) ≤ (s - t) + 4995 * l.length := by
    intro l
    induction l with
    | nil => intro s t ht; simp
    | cons x xs ih =>
      intro s t ht
      have h1 := zuEntrichten_le (inCentGerundet (abgabe x))
      have h2 := ausfall_kohle_hoechstens x
      have := ih (s + inCentGerundet (abgabe x)) (t + zuEntrichten (inCentGerundet (abgabe x))) (by omega)
      simp only [List.foldl, List.map, List.length]
      omega
  have := key m 0 0 (by omega)
  omega

/-- Beispiel zu `ausfall_jahr_hoechstens`, Schranke erreicht: Zwölf Monate zu je 999 kg (11 988 kg): in keinem Monat ist etwas zu entrichten,
    59 940 Cent fallen aus. Folge der Lesart, keine Aussage über die Rechtslage (der Jahresausgleich nach § 6 Abs 2 ist nicht gerechnet). -/
theorem kg_ohne_zahlung_jahr :
    12 * 999 = 11988 ∧
    ((List.replicate 12 999).map (fun kg => zuEntrichten (inCentGerundet (abgabe kg)))).foldl (· + ·) 0 = 0 ∧
    ((List.replicate 12 999).map (fun kg => inCentGerundet (abgabe kg))).foldl (· + ·) 0 = 12 * 4995 := by decide

end AustrianLawLean.KohleAbgG.AbgabeAllaussagen
