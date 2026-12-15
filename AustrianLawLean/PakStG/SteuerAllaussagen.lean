import AustrianLawLean.PakStG.Steuer

/-!
# Paketsteuer: Sätze für alle Eingaben (§§ 2 Abs 4, 3, 17 PakStG)

Dieses Modul ergänzt `PakStG.Steuer` um Aussagen, die dort nur an einzelnen Werten (`decide`) oder für einen Teil der Frage bewiesen sind. Der Wortlaut der Bestimmungen, ihre Dokumentnummern
(§ 2 `NOR40280307`, § 3 `NOR40280308`, § 17 `NOR40280322`, Fassung des Moduls `PakStG.Steuer` vom 7. Dezember 2026) und die Rechtsprechungsabfrage (keine Entscheidung) stehen im Kopf von `PakStG.Steuer`;
dieses Modul zitiert keinen neuen Wortlaut und verändert keine Definition. Es trifft keine Aussage über das, was das Gesetz nicht sagt.

## Was bewiesen ist

* **Wahl je Bestellung gegen je Paket (§ 3 Abs 2):** Die Steuer je Paket ist 2 Euro mal die Zahl aller zugestellten Pakete (`steuer_jePaket_eq`), die je Bestellung 2 Euro mal die Zahl der Bestellungen mit
  mindestens einem zugestellten Paket (`steuer_jeBestellung_eq`). Die Differenz ist genau 2 Euro mal die Zahl der Pakete, die über das erste Paket ihrer Bestellung hinausgehen (`steuer_ersparnis`, mit
  `steuer_jeBestellung_le` als Ungleichung für alle Listen). Beide Berechnungen führen genau dann zum selben Betrag, wenn keine Bestellung mehr als ein Paket umfasst (`steuer_gleich_gdw`).
  Eine Bestellung mit mehr als einem Paket macht die Wahl je Bestellung also stets billiger (`steuer_echt_billiger`).
* **Erklärungszeitraum (§ 3 Abs 2 Satz 2):** Die Steuer ist über Bestellungen additiv (`steuer_append`): Wird die Bestellliste an beliebiger Stelle geteilt, ist die Summe der Teile die Steuer des Ganzen,
  in beiden Berechnungen. Bestellungen ohne zugestelltes Paket ändern nichts (`steuer_null_bestellung`).
* **Schwelle (§ 2 Abs 4):** Die Eigenschaft „Versandhändler“ hängt für alle Beträge nur von der Summe aus eigenen und unterstützten Umsätzen ab, nicht von deren Aufteilung (`versandhaendler_nur_summe`), und
  ist genau dann gegeben, wenn Versandhandelsumsätze ausgeführt werden und die Summe die 100 Millionen Euro übersteigt (`versandhaendler_gdw`). Der Wechsel geschieht bei genau einem Cent (`versandhaendler_kipp`).
* **Anwendung (§ 17):** `anwendbar` ist monoton im Monat der Zahlungsannahme (`anwendbar_mono`) und für jeden Monat vor Oktober 2026 falsch (`anwendbar_vor_oktober`). Die Steuer einer Zustellung ist nie höher als die
  nach `steuer` berechnete (`steuerDerZustellung_le`), vor Oktober 2026 immer null (`steuerDerZustellung_vor_inkrafttreten`) und, wenn anwendbar und steuerbar, genau `steuer` (`steuerDerZustellung_eq`).

Zur Schwelle: Das Modell rechnet nur die Seite des Unterstützers einer Plattform (Umsätze, die ein Unternehmer durch eine elektronische Schnittstelle unterstützt, gelten als von ihm ausgeführt, § 2 Abs 4 Satz 2); ob sie beim Verkäufer entfallen, sagt der Wortlaut nicht.
Alle Sätze sind Sätze über das Modell: `steuer` bildet nur die Liste der zugestellten Pakete je Bestellung ab (Lesart des Moduls `PakStG.Steuer`); wie das Gesetz „Bestellung“ abgrenzt, regelt es nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.PakStG.SteuerAllaussagen

open AustrianLawLean.PakStG.Steuer

/-! ## Hilfssätze über die Zahl der Bestellungen mit Zustellung -/

/-- Zahl der Bestellungen mit mindestens einem zugestellten Paket. -/
def anzahlBestellungen (pakete : List Nat) : Nat := (pakete.filter (fun n => 0 < n)).length

/-- Zahl der Pakete, die über das erste ihrer Bestellung hinausgehen (je Bestellung `n - 1`, bei `n = 0` null). -/
def zusatzPakete (pakete : List Nat) : Nat := (pakete.map (fun n => n - 1)).sum

theorem anzahl_cons (n : Nat) (l : List Nat) :
    anzahlBestellungen (n :: l) = (if 0 < n then 1 else 0) + anzahlBestellungen l := by
  unfold anzahlBestellungen
  by_cases h : 0 < n
  · simp [h]; omega
  · simp [h]

theorem summe_zerlegt (pakete : List Nat) : pakete.sum = anzahlBestellungen pakete + zusatzPakete pakete := by
  induction pakete with
  | nil => simp [anzahlBestellungen, zusatzPakete]
  | cons n l ih =>
    rw [anzahl_cons]
    unfold zusatzPakete at *
    simp only [List.sum_cons, List.map_cons] at *
    by_cases h : 0 < n <;> simp [h] <;> omega

/-! ## Wahl je Bestellung gegen je Paket (§ 3 Abs 2) -/

/-- Steuer je Paket: 2 Euro mal die Zahl aller zugestellten Pakete (reine Entfaltung, ausgewiesen). -/
theorem steuer_jePaket_eq (pakete : List Nat) : steuer .jePaket pakete = 200 * pakete.sum := rfl

/-- Steuer je Bestellung: 2 Euro mal die Zahl der Bestellungen mit Zustellung (reine Entfaltung, ausgewiesen). -/
theorem steuer_jeBestellung_eq (pakete : List Nat) : steuer .jeBestellung pakete = 200 * anzahlBestellungen pakete := rfl

/-- Die Ersparnis der Wahl je Bestellung ist genau 2 Euro mal die Zahl der Pakete über das erste je Bestellung hinaus. -/
theorem steuer_ersparnis (pakete : List Nat) :
    steuer .jePaket pakete = steuer .jeBestellung pakete + 200 * zusatzPakete pakete := by
  rw [steuer_jePaket_eq, steuer_jeBestellung_eq, summe_zerlegt]
  omega

/-- Die Wahl je Bestellung ist für alle Listen nie teurer (dieselbe Aussage wie `bestellung_hoechstens_paket`, hier aus `steuer_ersparnis` abgeleitet; die Differenz steht in `steuer_ersparnis`). -/
theorem steuer_jeBestellung_le (pakete : List Nat) : steuer .jeBestellung pakete ≤ steuer .jePaket pakete := by
  rw [steuer_ersparnis]; omega

theorem zusatz_eq_null_gdw (pakete : List Nat) : zusatzPakete pakete = 0 ↔ ∀ n ∈ pakete, n ≤ 1 := by
  induction pakete with
  | nil => simp [zusatzPakete]
  | cons n l ih =>
    unfold zusatzPakete at *
    simp only [List.map_cons, List.sum_cons, List.mem_cons, forall_eq_or_imp] at *
    rw [← ih]; omega

/-- Beide Berechnungen ergeben genau dann denselben Betrag, wenn keine Bestellung mehr als ein Paket umfasst. -/
theorem steuer_gleich_gdw (pakete : List Nat) :
    steuer .jeBestellung pakete = steuer .jePaket pakete ↔ ∀ n ∈ pakete, n ≤ 1 := by
  rw [← zusatz_eq_null_gdw, steuer_ersparnis pakete]; omega

/-- Umfasst eine Bestellung mehr als ein Paket, ist die Wahl je Bestellung echt billiger. -/
theorem steuer_echt_billiger (pakete : List Nat) (h : ∃ n ∈ pakete, 1 < n) :
    steuer .jeBestellung pakete < steuer .jePaket pakete := by
  have h1 := steuer_jeBestellung_le pakete
  have h2 : steuer .jeBestellung pakete ≠ steuer .jePaket pakete := by
    intro e
    obtain ⟨n, hn, hn1⟩ := h
    have := (steuer_gleich_gdw pakete).1 e n hn
    omega
  omega

/-- Beispiel: Bestellungen mit 1, 3 und 2 Paketen: insgesamt drei Pakete über das erste ihrer Bestellung hinaus (0 + 2 + 1 = 3), also 6 Euro Ersparnis (12 Euro gegen 6 Euro);
    nur Einzelpaket-Bestellungen (auch mit einer Bestellung ohne Zustellung): keine Ersparnis. -/
example : zusatzPakete [1, 3, 2] = 3 ∧ steuer .jePaket [1, 3, 2] = steuer .jeBestellung [1, 3, 2] + 600 ∧
    zusatzPakete [1, 1, 1] = 0 ∧ steuer .jeBestellung [1, 0, 1] = steuer .jePaket [1, 0, 1] := by decide

example : steuer .jeBestellung [2, 1] < steuer .jePaket [2, 1] :=
  steuer_echt_billiger _ ⟨2, by simp, by omega⟩

/-! ## Erklärungszeitraum: Additivität -/

/-- Die Steuer ist in beiden Berechnungen über die Bestellliste additiv. -/
theorem steuer_append (b : Berechnung) (p q : List Nat) : steuer b (p ++ q) = steuer b p + steuer b q := by
  cases b
  · simp only [steuer, List.sum_append, Nat.mul_add]
  · simp only [steuer, List.filter_append, List.length_append, Nat.mul_add]

/-- Eine Bestellung ohne zugestelltes Paket ändert die Steuer nicht. -/
theorem steuer_null_bestellung (b : Berechnung) (p : List Nat) : steuer b (0 :: p) = steuer b p := by
  cases b <;> simp [steuer]

example : steuer .jePaket ([2, 1] ++ [3]) = steuer .jePaket [2, 1] + steuer .jePaket [3] ∧
    steuer .jeBestellung ([2, 1] ++ [3]) = 600 ∧ steuer .jeBestellung (0 :: [2]) = 200 := by decide

/-! ## Schwelle des Versandhändlers (§ 2 Abs 4) -/

/-- Für alle Beträge zählt nur die Summe aus eigenen und unterstützten Umsätzen, nicht die Aufteilung
    (das Modell rechnet nur die Seite des Unterstützers; ob die Umsätze beim Verkäufer entfallen, sagt der Wortlaut nicht, siehe `PakStG.Steuer`; der Satz sagt darüber nichts). -/
theorem versandhaendler_nur_summe (v : Bool) (e u : Nat) : versandhaendler v e u = versandhaendler v (e + u) 0 := by
  cases v <;> simp only [versandhaendler, umsatzFuerSchwelle, Nat.add_zero] <;> rfl

/-- Versandhändler genau dann, wenn Versandhandelsumsätze ausgeführt werden und die Summe 100 Millionen Euro überschreitet. -/
theorem versandhaendler_gdw (v : Bool) (e u : Nat) :
    versandhaendler v e u = true ↔ (v = true ∧ schwelleCent < e + u) := by
  cases v
  · simp [versandhaendler]
  · simp only [versandhaendler, umsatzFuerSchwelle, Bool.true_and]; exact ⟨fun h => ⟨trivial, of_decide_eq_true h⟩, fun h => decide_eq_true h.2⟩

/-- Der Wechsel geschieht bei genau einem Cent (für einen Unternehmer, der Versandhandelsumsätze ausführt, `v = true`): für jede Aufteilung, deren Summe die Schwelle erreicht, ist es kein Versandhändler, mit einem Cent mehr schon. -/
theorem versandhaendler_kipp (e u : Nat) (h : e + u = schwelleCent) :
    versandhaendler true e u = false ∧ versandhaendler true (e + 1) u = true := by
  have := (versandhaendler_gdw true e u)
  have h2 := (versandhaendler_gdw true (e + 1) u)
  constructor
  · cases hv : versandhaendler true e u
    · rfl
    · have := this.1 hv; omega
  · exact h2.2 ⟨rfl, by omega⟩

example : versandhaendler true 4000000000 6000000000 = false ∧ versandhaendler true 4000000001 6000000000 = true ∧
    versandhaendler true 0 schwelleCent = false ∧ versandhaendler true 0 (schwelleCent + 1) = true ∧
    versandhaendler true 0 10000000000 = false ∧ versandhaendler true 0 10000000001 = true := by decide

/-! ## Anwendung ab Oktober 2026 (§ 17) -/

/-- `anwendbar` ist monoton im Monat der Zahlungsannahme. -/
theorem anwendbar_mono {m m' : Nat} (h : m ≤ m') : anwendbar m = true → anwendbar m' = true := by
  simp only [anwendbar, decide_eq_true_eq]; omega

/-- `anwendbar` genau ab Oktober 2026 (Monat der Zahlungsannahme `m` in der Zählung `Jahr * 100 + Monat`). -/
theorem anwendbar_gdw (m : Nat) : anwendbar m = true ↔ 202610 ≤ m := by
  unfold anwendbar Einfuhr.Zoll.monat
  constructor
  · intro h; have := of_decide_eq_true h; omega
  · intro h; exact decide_eq_true (by omega)

/-- Für jeden Monat vor Oktober 2026 (in der Zählung `Jahr * 100 + Monat`) ist das Gesetz nicht anwendbar. -/
theorem anwendbar_vor_oktober (m : Nat) (h : m < 202610) : anwendbar m = false := by
  have : ¬ (Einfuhr.Zoll.monat 2026 10 ≤ m) := by unfold Einfuhr.Zoll.monat; omega
  simp [anwendbar, this]

/-- Die Steuer einer Zustellung ist nie höher als `steuer`. -/
theorem steuerDerZustellung_le (m : Nat) (l : Lieferung) (b : Berechnung) (p : List Nat) :
    steuerDerZustellung m l b p ≤ steuer b p := by
  unfold steuerDerZustellung; split <;> omega

/-- Wurde die Zahlung vor Oktober 2026 angenommen (`m` ist der Monat der Zahlungsannahme, nicht der Zustellung), ist die Steuer der Zustellung null, gleich welche Lieferung. -/
theorem steuerDerZustellung_vor_inkrafttreten (m : Nat) (h : m < 202610) (l : Lieferung) (b : Berechnung) (p : List Nat) :
    steuerDerZustellung m l b p = 0 := by
  simp [steuerDerZustellung, anwendbar_vor_oktober m h]

/-- Ist das Gesetz anwendbar und die Lieferung steuerbar, ist die Steuer der Zustellung genau `steuer` (reine Entfaltung der Definition, ausgewiesen). -/
theorem steuerDerZustellung_eq (m : Nat) (l : Lieferung) (b : Berechnung) (p : List Nat)
    (ha : anwendbar m = true) (hs : steuerbar l = true) : steuerDerZustellung m l b p = steuer b p := by
  simp [steuerDerZustellung, ha, hs]

example : steuerDerZustellung 202610 beispielLieferung .jeBestellung [3, 1] = 400 ∧
    steuerDerZustellung 202609 beispielLieferung .jeBestellung [3, 1] = 0 ∧
    steuerDerZustellung 202610 { beispielLieferung with imInland := false } .jeBestellung [3, 1] = 0 := by decide

end AustrianLawLean.PakStG.SteuerAllaussagen
