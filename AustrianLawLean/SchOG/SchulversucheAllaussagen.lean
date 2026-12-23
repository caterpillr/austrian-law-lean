import AustrianLawLean.SchOG.Schulversuche
import AustrianLawLean.SchOG.MindestzahlenAllaussagen

/-!
# Schulversuche: Aussagen für alle Eingaben (§ 7 SchOG)

Fassung: wie `AustrianLawLean.SchOG.Schulversuche` (RIS, geltende Fassung am 9. Dezember 2026; Gesetzesnummer 10009265;
§ 7 `NOR40264621`). Der Gesetzestext und die Zitate (Abs 1 Satz 2, Abs 3 Satz 2 und 3, Abs 7, Abs 8) stehen im Kopf von
`AustrianLawLean.SchOG.Schulversuche`; dieses Modul ändert keine Definition und fügt keinen Gesetzestext hinzu.

## Was hier steht

Das Ausgangsmodul prüft die Grenzen an einzelnen Zahlen (`dauer_grenze` für vier und fünf Schulstufen, `schulversuch_zustimmung_beide`
für 30 Schüler und 12 Lehrer, `klassenanteil_grenze` für 1000 Klassen). Hier stehen die Aussagen für **alle** Eingaben:

* **Höchstdauer (§ 7 Abs 3 Satz 2 und 3):** `dauerZulaessig_gdw` (die Dauer ist zulässig genau dann, wenn sie `2n + 2` nicht übersteigt oder
  verlängert wurde und `2n + 4` nicht übersteigt), `hoechstdauer_mono_schulstufen` (mehr Schulstufen erlauben nie weniger),
  `hoechstdauer_verlaengerung_hilft` (jede Dauer, die ohne Verlängerung zulässig ist, ist es auch mit ihr),
  `dauer_scharf` (die Höchstdauer selbst ist zulässig, ein Schuljahr mehr nicht, für jede Schulstufenzahl, mit und ohne Verlängerung).
* **Zustimmung (§ 7 Abs 7 Satz 1 und 2):** `zustimmung_gdw`, `zustimmung_mono_eb`, `zustimmung_mono_lehrer`, `zustimmung_scharf`
  (die kleinste genügende Zahl je Gruppe ist `(2 · gesamt + 2) / 3`, beidseitig, aus `zweiDrittel_scharf`),
  `zustimmung_ohne_schueler_nie` und `zustimmung_ohne_lehrer_nie` (Lesart des Ausgangsmoduls, siehe unten).
* **Fünf von hundert (§ 7 Abs 8):** `klassenanteil_gdw` (genau dann, wenn `20 · Versuchsklassen ≤ Klassen`), `klassenanteil_mono_klassen`,
  `klassenanteil_mono_versuchsklassen` (weniger Versuchsklassen schaden nie), `klassenanteil_scharf` (für jede Klassenzahl
  sind `Klassen / 20` Versuchsklassen zulässig und eine mehr nicht), `klassenanteil_null` (keine Versuchsklasse ist immer zulässig).
* **Hindernisse (§ 7 Abs 1, 3, 7, 8 zusammen):** `hindernisse_leer_gdw` (kein Hindernis genau dann, wenn alle vier Voraussetzungen
  erfüllt sind), je Hindernis die Kennzeichnung (`schulautonom_mem_gdw`, `dauerZuLang_mem_gdw`, `zustimmungFehlt_mem_gdw`,
  `klassenanteil_mem_gdw`), `hindernisse_laenge_hoechstens_vier` und die Monotonien `hindernisse_leer_kuerzere_dauer`,
  `hindernisse_leer_verlaengert`, `hindernisse_leer_mehr_zustimmung`.

Jeder Satz ist eine Aussage über das Modell (Lesart und Annahmen wie im Kopf von `AustrianLawLean.SchOG.Schulversuche`); die
Sätze über die Kennzeichnung (`…_gdw`, `…_mem_gdw`) sind als »ausgewiesen« gemeint: sie entfalten die Definition, tragen aber die
allgemeinen Folgerungen (Monotonie, scharfe Grenze), die daneben stehen. Kein Satz ist ein Rechtsprechungssatz; nach dem Kopf des
Ausgangsmoduls gibt es zu diesen Zahlen keine Entscheidung (die gefundenen Rechtssätze zu VwGH 2001/10/0121 betreffen die Dauer,
die Zustimmung und die Fünf-Prozent-Grenze nicht).

## Befunde

* **Die Höchstdauer wächst mit den Schulstufen und die Verlängerung nimmt nie etwas weg (`hoechstdauer_mono_schulstufen`,
  `hoechstdauer_verlaengerung_hilft`, `dauer_scharf`):** für jede Zahl von Schulstufen ist `2n + 2` Schuljahre noch zulässig, ein Schuljahr
  mehr nicht, verlängert `2n + 4` und ein Schuljahr mehr nicht. (Die Zahl der Schulstufen ist wie im Ausgangsmodul eine Eingabe.)
* **Die Zustimmungsgrenze je Gruppe ist `(2 · gesamt + 2) / 3` (`zustimmung_scharf`):** bei 22 betroffenen Schülern genügen 15
  zustimmende Erziehungsberechtigte, 14 genügen nicht; zusammen mit den Lehrern gilt das für beide Gruppen unabhängig voneinander.
* **Fünf von hundert heißt ein Zwanzigstel der Klassen (`klassenanteil_gdw`, `klassenanteil_scharf`):** `100 · v ≤ 5 · k` und `20 · v ≤ k`
  sind dieselbe Bedingung; bei 39 Klassen ist höchstens eine Versuchsklasse zulässig (zwei wären 5,13 vH), bei 40 bis 59 Klassen
  zwei (`klassenanteil_grenzfaelle` prüft 39, 40 und 59; die allgemeine Formel ist `klassenanteil_scharf`, ab 60 drei).
  **Lesart nach den Materialien:** Abs 8 sagt „Die Anzahl der Klassen an öffentlichen und mit dem Öffentlichkeitsrecht ausgestatteten Schulen, an denen
  Schulversuche durchgeführt werden, darf 5 vH der Klassen an diesen Schulen im Bundesgebiet […] nicht übersteigen“. Der Satzbau lässt offen, ob die Klassen
  mit Schulversuch oder alle Klassen der Schulen mit Schulversuchen zählen; nach AB 1707 BlgNR XXV. GP zählen die Klassen mit Schulversuch (Kopf von
  `SchOG.Schulversuche`, dort auch die Zählung selbst). Die Bezugsmenge (Bundesgebiet oder Bundesland) ist, wie im Ausgangsmodul, eine Eingabe; die
  Klassenzahl ist die der ganzen Bezugsmenge, nicht die einer einzelnen Schule.
* **Kein Hindernis genau dann, wenn alle vier Voraussetzungen erfüllt sind (`hindernisse_leer_gdw`, ausgewiesen).** Das heißt nicht, dass der Schulversuch
  genehmigt ist (Genehmigung und Schulversuchsplan sind nicht modelliert).

**Lesart (Annahme des Ausgangsmoduls, hier als Satz sichtbar):** Das Modell verlangt für „mindestens zwei Drittel“ eine nichtleere
Gesamtheit (`SchOG.Mindestzahlen.zweiDrittel`); wo es keine Schüler oder keine Lehrer gibt, ist die Zustimmung nie erreicht
(`zustimmung_ohne_schueler_nie`). Der Wortlaut von Abs 7 sagt zur leeren Gesamtheit nichts; das ist eine **Lesart** des Modells, kein Satz des Gesetzes.

## Nicht modelliert

Wie im Ausgangsmodul: Schulversuchsplan, Genehmigung, Überführung in das Regelschulwesen, Anhörung des Schulforums, bei Privatschulen das Einvernehmen mit dem Schulerhalter (Abs 2; beim Klassenanteil zählen sie mit),
nachträgliche Heilung der Zustimmung. Berufsschulen (Abs 7 Satz 3: Zustimmung der Schüler statt der Erziehungsberechtigten) sind kein
eigener Fall; das Modell rechnet nach Annahme 4 des Ausgangsmoduls in beiden Fällen mit der Zahl der Zustimmenden.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 7 SchOG (Ergänzung zu `SchOG/Schulversuche.lean`; keine Rechtsprechung zu diesen Zahlen) | `dauer_scharf`, `hoechstdauer_verlaengerung_hilft`, `zustimmung_scharf`, `zustimmung_ohne_schueler_nie`, `klassenanteil_scharf`, `hindernisse_leer_gdw`, `hindernisse_leer_verlaengert`

namespace AustrianLawLean.SchOG.SchulversucheAllaussagen

open AustrianLawLean.SchOG.Schulversuche
open AustrianLawLean.SchOG.Mindestzahlen (zweiDrittel)
open AustrianLawLean.SchOG.MindestzahlenAllaussagen (zweiDrittel_iff zweiDrittel_mono zweiDrittel_scharf)

/-! ## Höchstdauer (§ 7 Abs 3) -/

/-- Kennzeichnung (ausgewiesen: entfaltet `hoechstdauer`): Eine Dauer ist zulässig genau dann, wenn sie `2n + 2` nicht übersteigt
    oder der Schulversuch verlängert wurde und sie `2n + 4` nicht übersteigt. -/
theorem dauerZulaessig_gdw (n d : Nat) (v : Bool) :
    d ≤ hoechstdauer n v ↔ d ≤ 2 * n + 2 ∨ (v = true ∧ d ≤ 2 * n + 4) := by
  cases v <;> simp [hoechstdauer] <;> omega

/-- Befund (Monotonie): Mehr Schulstufen erlauben nie eine kürzere Höchstdauer. -/
theorem hoechstdauer_mono_schulstufen {n n' : Nat} (v : Bool) (h : n ≤ n') :
    hoechstdauer n v ≤ hoechstdauer n' v := by
  cases v <;> simp [hoechstdauer] <;> omega

/-- Befund: Die einmalige Verlängerung nimmt nie etwas weg: Jede Dauer, die ohne Verlängerung zulässig ist, ist es auch mit ihr. -/
theorem hoechstdauer_verlaengerung_hilft (n d : Nat) (h : d ≤ hoechstdauer n false) :
    d ≤ hoechstdauer n true := by
  simp [hoechstdauer] at *
  omega

/-- Ausgewiesen (entfaltet `hoechstdauer`; scharfe Grenze, beidseitig, für jede Zahl von Schulstufen): Ohne Verlängerung ist `2n + 2` Schuljahre zulässig, `2n + 3` nicht;
    mit ihr `2n + 4`, `2n + 5` nicht. -/
theorem dauer_scharf (n : Nat) :
    2 * n + 2 ≤ hoechstdauer n false ∧ ¬ (2 * n + 3 ≤ hoechstdauer n false) ∧
    2 * n + 4 ≤ hoechstdauer n true ∧ ¬ (2 * n + 5 ≤ hoechstdauer n true) := by
  simp [hoechstdauer]

/-- Beispiel zu `dauer_scharf` und `hoechstdauer_mono_schulstufen`: Mit sechs Schulstufen (eine Schule mit Unter- und Oberstufe, nur als
    Zahlenbeispiel) sind 14 Schuljahre zulässig, mit der Verlängerung 16; 15 ohne Verlängerung nicht. -/
example : hoechstdauer 6 false = 14 ∧ hoechstdauer 6 true = 16 ∧ ¬ (15 ≤ hoechstdauer 6 false) ∧
    hoechstdauer 4 false ≤ hoechstdauer 6 false := by decide

/-- Anwendung von `dauerZulaessig_gdw` auf Zahlen: Bei vier Schulstufen sind zwölf Schuljahre nur mit der Verlängerung zulässig. -/
example : 12 ≤ hoechstdauer 4 true ∧ ¬ (12 ≤ hoechstdauer 4 false) :=
  ⟨(dauerZulaessig_gdw 4 12 true).2 (Or.inr ⟨rfl, by decide⟩),
   fun h => by rcases (dauerZulaessig_gdw 4 12 false).1 h with h | ⟨h, _⟩ <;> simp_all⟩

/-! ## Zustimmung (§ 7 Abs 7) -/

/-- Kennzeichnung (ausgewiesen): Die Zustimmung ist erreicht genau dann, wenn beide Zweidrittelgrenzen erreicht sind. -/
theorem zustimmung_gdw (e s l n : Nat) :
    zustimmung e s l n = true ↔ zweiDrittel e s = true ∧ zweiDrittel l n = true := by
  simp [zustimmung, Bool.and_eq_true]

/-- Befund (Monotonie): Mehr zustimmende Erziehungsberechtigte schaden nie. -/
theorem zustimmung_mono_eb {e e' : Nat} (s l n : Nat) (h : e ≤ e') (hz : zustimmung e s l n = true) :
    zustimmung e' s l n = true := by
  rw [zustimmung_gdw] at hz ⊢
  exact ⟨zweiDrittel_mono s h hz.1, hz.2⟩

/-- Befund (Monotonie): Mehr zustimmende Lehrer schaden nie. -/
theorem zustimmung_mono_lehrer {l l' : Nat} (e s n : Nat) (h : l ≤ l') (hz : zustimmung e s l n = true) :
    zustimmung e s l' n = true := by
  rw [zustimmung_gdw] at hz ⊢
  exact ⟨hz.1, zweiDrittel_mono n h hz.2⟩

/-- Befund (scharfe Grenze, beidseitig, für beide Gruppen): Bei nichtleeren Gruppen genügen je `(2 · gesamt + 2) / 3` Zustimmende;
    eine Stimme weniger in einer der beiden Gruppen genügt nicht. -/
theorem zustimmung_scharf (s n : Nat) (hs : 0 < s) (hn : 0 < n) :
    zustimmung ((2 * s + 2) / 3) s ((2 * n + 2) / 3) n = true ∧
    zustimmung ((2 * s + 2) / 3 - 1) s ((2 * n + 2) / 3) n = false ∧
    zustimmung ((2 * s + 2) / 3) s ((2 * n + 2) / 3 - 1) n = false := by
  obtain ⟨a1, a2⟩ := zweiDrittel_scharf s hs
  obtain ⟨b1, b2⟩ := zweiDrittel_scharf n hn
  refine ⟨?_, ?_, ?_⟩ <;> simp [zustimmung, a1, a2, b1, b2]

/-- Lesart des Ausgangsmoduls als Satz: Gibt es keine (voraussichtlichen) Schüler, ist die Zustimmung nie erreicht; der Wortlaut
    sagt zur leeren Gesamtheit nichts. -/
theorem zustimmung_ohne_schueler_nie (e l n : Nat) : zustimmung e 0 l n = false := by
  simp [zustimmung, zweiDrittel]

/-- Lesart des Ausgangsmoduls als Satz: Dasselbe, wenn es keine (voraussichtlichen) Lehrer gibt. -/
theorem zustimmung_ohne_lehrer_nie (e s l : Nat) : zustimmung e s l 0 = false := by
  simp [zustimmung, zweiDrittel]

/-- Beispiel zu `zustimmung_scharf` (22 Schüler, 7 Lehrer: `(2 · 22 + 2) / 3 = 15`, `(2 · 7 + 2) / 3 = 5`). -/
example : zustimmung 15 22 5 7 = true ∧ zustimmung 14 22 5 7 = false ∧ zustimmung 15 22 4 7 = false := by decide

/-- Anwendung von `zustimmung_scharf` auf 22 Schüler und 7 Lehrer: dieselben drei Aussagen, aus dem allgemeinen Satz. -/
example : zustimmung 15 22 5 7 = true ∧ zustimmung 14 22 5 7 = false ∧ zustimmung 15 22 4 7 = false :=
  zustimmung_scharf 22 7 (by decide) (by decide)

/-- Beispiel zu `zustimmung_mono_eb` und `zustimmung_mono_lehrer`: von 15 auf 22 zustimmende Erziehungsberechtigte, von 5 auf 7 Lehrer. -/
example : zustimmung 22 22 7 7 = true :=
  zustimmung_mono_lehrer 22 22 7 (by decide : 5 ≤ 7) (zustimmung_mono_eb 22 5 7 (by decide : 15 ≤ 22) (by decide))

/-! ## Fünf von hundert (§ 7 Abs 8) -/

/-- Kennzeichnung (ausgewiesen): `100 · v ≤ 5 · k` ist `20 · v ≤ k`. -/
theorem klassenanteil_gdw (v k : Nat) : klassenanteilZulaessig v k = true ↔ 20 * v ≤ k := by
  simp [klassenanteilZulaessig]
  omega

/-- Befund (Monotonie in der Bezugsmenge): Mehr Klassen in der Bezugsmenge erlauben nie weniger Versuchsklassen. -/
theorem klassenanteil_mono_klassen {k k' : Nat} (v : Nat) (h : k ≤ k') (hz : klassenanteilZulaessig v k = true) :
    klassenanteilZulaessig v k' = true := by
  rw [klassenanteil_gdw] at hz ⊢
  omega

/-- Befund (Monotonie in den Versuchsklassen): Weniger Versuchsklassen schaden nie. -/
theorem klassenanteil_mono_versuchsklassen {v v' : Nat} (k : Nat) (h : v' ≤ v) (hz : klassenanteilZulaessig v k = true) :
    klassenanteilZulaessig v' k = true := by
  rw [klassenanteil_gdw] at hz ⊢
  omega

/-- Befund: Keine Versuchsklasse ist bei jeder Klassenzahl zulässig. -/
theorem klassenanteil_null (k : Nat) : klassenanteilZulaessig 0 k = true := by
  simp [klassenanteilZulaessig]

/-- Befund (scharfe Grenze, beidseitig, für jede Klassenzahl): `Klassen / 20` Versuchsklassen sind zulässig, eine mehr nicht
    (ganzzahlige Division, abgerundet: 5 vH von 39 Klassen sind weniger als zwei Klassen). -/
theorem klassenanteil_scharf (k : Nat) :
    klassenanteilZulaessig (k / 20) k = true ∧ klassenanteilZulaessig (k / 20 + 1) k = false := by
  constructor
  · rw [klassenanteil_gdw]; omega
  · cases h : klassenanteilZulaessig (k / 20 + 1) k with
    | false => rfl
    | true => rw [klassenanteil_gdw] at h; omega

/-- Grenzbeispiele zu `klassenanteil_scharf`: bei 39 Klassen ist höchstens eine Versuchsklasse zulässig (39 / 20 = 1, zwei Klassen sind 5,13 vH),
    bei 40 Klassen sind es zwei (genau 5 vH), drei nicht; bei 59 Klassen weiterhin zwei, drei nicht. -/
theorem klassenanteil_grenzfaelle :
    klassenanteilZulaessig 1 39 = true ∧ klassenanteilZulaessig 2 39 = false ∧
    klassenanteilZulaessig 2 40 = true ∧ klassenanteilZulaessig 3 40 = false ∧
    klassenanteilZulaessig 2 59 = true ∧ klassenanteilZulaessig 3 59 = false := by decide

/-- Anwendung von `klassenanteil_mono_klassen`: Eine Versuchsklasse ist bei 20 Klassen zulässig (genau 5 vH), also auch bei 39. -/
example : klassenanteilZulaessig 1 39 = true :=
  klassenanteil_mono_klassen 1 (by decide : 20 ≤ 39) (by decide)

/-! ## Hindernisse (§ 7 Abs 1, 3, 7, 8) -/

/-- Kennzeichnung (ausgewiesen): `schulautonom` steht in der Liste genau dann, wenn die Angelegenheit schulautonom ist. -/
theorem schulautonom_mem_gdw (v : Schulversuch) :
    Hindernis.schulautonom ∈ hindernisse v ↔ v.schulautonomeAngelegenheit = true := by
  unfold hindernisse
  cases v.schulautonomeAngelegenheit <;> simp <;> split <;> simp

/-- Kennzeichnung (ausgewiesen): `dauerZuLang` steht in der Liste genau dann, wenn die Dauer die Höchstdauer übersteigt. -/
theorem dauerZuLang_mem_gdw (v : Schulversuch) :
    Hindernis.dauerZuLang ∈ hindernisse v ↔ hoechstdauer v.schulstufen v.verlaengert < v.dauer := by
  unfold hindernisse
  by_cases h : v.dauer ≤ hoechstdauer v.schulstufen v.verlaengert <;>
    cases hs : v.schulautonomeAngelegenheit <;> by_cases hz : zustimmung v.ebZustimmend v.schueler v.lehrerZustimmend v.lehrer = true <;>
    by_cases hk : klassenanteilZulaessig v.versuchsklassen v.klassen = true <;> simp_all <;> omega

/-- Kennzeichnung (ausgewiesen): `zustimmungFehlt` steht in der Liste genau dann, wenn die Zustimmung nicht erreicht ist. -/
theorem zustimmungFehlt_mem_gdw (v : Schulversuch) :
    Hindernis.zustimmungFehlt ∈ hindernisse v ↔
      zustimmung v.ebZustimmend v.schueler v.lehrerZustimmend v.lehrer = false := by
  unfold hindernisse
  by_cases h : v.dauer ≤ hoechstdauer v.schulstufen v.verlaengert <;>
    cases hs : v.schulautonomeAngelegenheit <;> cases hz : zustimmung v.ebZustimmend v.schueler v.lehrerZustimmend v.lehrer <;>
    by_cases hk : klassenanteilZulaessig v.versuchsklassen v.klassen = true <;> simp_all

/-- Kennzeichnung (ausgewiesen): `klassenanteilUeberschritten` steht in der Liste genau dann, wenn `20 · Versuchsklassen > Klassen`. -/
theorem klassenanteil_mem_gdw (v : Schulversuch) :
    Hindernis.klassenanteilUeberschritten ∈ hindernisse v ↔ v.klassen < 20 * v.versuchsklassen := by
  unfold hindernisse
  have := klassenanteil_gdw v.versuchsklassen v.klassen
  by_cases h : v.dauer ≤ hoechstdauer v.schulstufen v.verlaengert <;>
    cases hs : v.schulautonomeAngelegenheit <;> cases hz : zustimmung v.ebZustimmend v.schueler v.lehrerZustimmend v.lehrer <;>
    cases hk : klassenanteilZulaessig v.versuchsklassen v.klassen <;> simp_all <;> omega

/-- Kennzeichnung (ausgewiesen): Kein Hindernis genau dann, wenn alle vier Voraussetzungen erfüllt sind: keine schulautonome Angelegenheit, Dauer im Rahmen,
    beide Zweidrittel-Mehrheiten, höchstens fünf vH der Klassen. Das ist nicht „genehmigt“ (Genehmigung nicht modelliert). -/
theorem hindernisse_leer_gdw (v : Schulversuch) :
    hindernisse v = [] ↔
      v.schulautonomeAngelegenheit = false ∧ v.dauer ≤ hoechstdauer v.schulstufen v.verlaengert ∧
      zustimmung v.ebZustimmend v.schueler v.lehrerZustimmend v.lehrer = true ∧ 20 * v.versuchsklassen ≤ v.klassen := by
  have hk := klassenanteil_gdw v.versuchsklassen v.klassen
  unfold hindernisse
  by_cases h : v.dauer ≤ hoechstdauer v.schulstufen v.verlaengert <;>
    cases hs : v.schulautonomeAngelegenheit <;> cases hz : zustimmung v.ebZustimmend v.schueler v.lehrerZustimmend v.lehrer <;>
    cases hk' : klassenanteilZulaessig v.versuchsklassen v.klassen <;> simp_all

/-- Kennzeichnung (ausgewiesen, Eigenschaft der Konstruktion): Es gibt höchstens vier Hindernisse. -/
theorem hindernisse_laenge_hoechstens_vier (v : Schulversuch) : (hindernisse v).length ≤ 4 := by
  unfold hindernisse
  simp only [List.length_append]
  split <;> split <;> split <;> split <;> simp

/-- Befund (Monotonie): Eine kürzere Dauer macht einen hindernisfreien Schulversuch nicht hinderlich. -/
theorem hindernisse_leer_kuerzere_dauer (v : Schulversuch) {d : Nat} (h : d ≤ v.dauer) (hv : hindernisse v = []) :
    hindernisse { v with dauer := d } = [] := by
  rw [hindernisse_leer_gdw] at hv ⊢
  obtain ⟨h1, h2, h3, h4⟩ := hv
  exact ⟨h1, Nat.le_trans h h2, h3, h4⟩

/-- Befund: Die Verlängerung macht einen hindernisfreien Schulversuch nicht hinderlich. -/
theorem hindernisse_leer_verlaengert (v : Schulversuch) (hv : hindernisse v = []) :
    hindernisse { v with verlaengert := true } = [] := by
  rw [hindernisse_leer_gdw] at hv ⊢
  obtain ⟨h1, h2, h3, h4⟩ := hv
  refine ⟨h1, ?_, h3, h4⟩
  cases hv' : v.verlaengert
  · rw [hv'] at h2
    exact hoechstdauer_verlaengerung_hilft _ _ h2
  · rw [hv'] at h2
    exact h2

/-- Befund: Mehr zustimmende Erziehungsberechtigte und Lehrer machen einen hindernisfreien Schulversuch nicht hinderlich. -/
theorem hindernisse_leer_mehr_zustimmung (v : Schulversuch) {e l : Nat} (he : v.ebZustimmend ≤ e) (hl : v.lehrerZustimmend ≤ l)
    (hv : hindernisse v = []) : hindernisse { v with ebZustimmend := e, lehrerZustimmend := l } = [] := by
  rw [hindernisse_leer_gdw] at hv ⊢
  obtain ⟨h1, h2, h3, h4⟩ := hv
  refine ⟨h1, h2, ?_, h4⟩
  exact zustimmung_mono_lehrer _ _ _ hl (zustimmung_mono_eb _ _ _ he h3)

/-- Beispiel zu den Monotonien: Das Beispiel des Ausgangsmoduls bleibt mit 25 statt 20 zustimmenden Erziehungsberechtigten, 10 statt 8
    Lehrern, kürzerer Dauer und Verlängerung hindernisfrei. -/
example : hindernisse { beispiel with ebZustimmend := 25, lehrerZustimmend := 10, dauer := 8, verlaengert := true } = [] := by decide

end AustrianLawLean.SchOG.SchulversucheAllaussagen
