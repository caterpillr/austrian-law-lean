import AustrianLawLean.FSG.Vormerksystem

/-!
# Allaussagen zum Vormerksystem (Ergänzung zu `FSG/Vormerksystem.lean`)

Fassung: wie `FSG/Vormerksystem.lean` (RIS, geltende Fassung am 4. Dezember 2026; FSG § 30a `NOR40277414`, § 30b `NOR40277351`, § 7 `NOR40236370`, § 4 `NOR40277333`;
die Wortlaute stehen im Kopf von `FSG/Vormerksystem.lean`). Dieses Modul fügt **nur Sätze und Beispiele** hinzu und ändert keine Definition. `FSG/Vormerksystem.lean` prüft
einzelne Registerstände (`decide`) und beweist die Monotonie in der Liste der früheren Vormerkungen; hier stehen die Fensterregeln und die Vorrangordnung **für alle Monate
und alle Registerstände mit höchstens zwei früheren Delikten** (für längere Listen sind nur die allgemeinen Sätze zu Vorrang, Monotonie und Zeitverschiebung bewiesen; Beispiele mit drei früheren Delikten stehen bei `dritte_drei_fruehere`).

Wortlaut, auf den sich die Sätze beziehen: § 30a Abs 4 Satz 1 und 2 FSG („nur dann ein, wenn die die jeweiligen Rechtsfolgen auslösenden Delikte innerhalb von zwei Jahren begangen wurden.
Wurde innerhalb dieses zweijährigen Zeitraumes ein zweites Vormerkdelikt begangen, so verlängert sich der Zeitraum auf drei Jahre.“), § 30b Abs 1 Z 2 („anlässlich einer zweiten zu berücksichtigenden
Vormerkung (§ 30a Abs. 4)“), § 30b Abs 2 Z 2 und 3 („eine Nachschulung gemäß § 4 Abs. 3 angeordnet wird oder […] eine begleitende Maßnahme gemäß § 24 Abs. 3 angeordnet wird“) und § 7 Abs 3 Z 14 und 15
(„bereits zwei oder mehrere zu berücksichtigende Eintragungen […] vorgemerkt sind“; „obwohl gegenüber ihm zuvor bereits einmal […] eine besondere Maßnahme gemäß § 30b Abs. 1 angeordnet worden ist oder gemäß § 30b Abs. 2
von der Anordnung einer besonderen Maßnahme Abstand genommen wurde“).

Alle Sätze gelten unter den **Annahmen von `FSG/Vormerksystem.lean`**: Zeitpunkte sind ganze Monate, innerhalb von zwei (drei) Jahren heißt höchstens 24 (36) Monate später (**Lesart**, das Gesetz
rechnet in Jahren und Tagen), die Liste `fruehere` enthält nur zu berücksichtigende Vormerkungen, die zeitlich vor dem neuen Delikt liegen sollen (**eigene Annahme dieses Moduls**, das Modell prüft das nicht: ein „früheres“ Delikt
nach dem neuen wird von der Zwei-Jahres-Prüfung übergangen, siehe `fruehere_nach_neuem_ohne_wirkung`; die Drei-Jahres-Prüfung ist dafür nicht untersucht). Das Monatsraster ist eine Lesart: Der gleiche Monat zählt (`p ≤ t`), die Grenze `p + 24` ist inklusive. § 30b Abs 1 Z 2 hat den Zusatz „sofern wegen des ersten Deliktes nicht bereits eine Maßnahme gemäß Z 1 angeordnet wurde“; er steckt im Modell im Parameter `massnahmeBereits` (dann Z 15), nicht in einer eigenen Prüfung.

## Was bewiesen ist (Aussagen mit `∀`; Beispiele stehen bei den Sätzen und in den Fragen)

* **Zwei-Jahres-Fenster:** Ein früheres Delikt im Monat `p` löst für ein neues im Monat `t` die „zweite Vormerkung“ genau aus, wenn `p ≤ t ≤ p + 24` (`zweite_gdw`, scharf: `zweite_grenzen`).
  Mit einem früheren Delikt allein ergibt das genau dann eine besondere Maßnahme, sonst bleibt es bei der Vormerkung (`ein_fruehere_folge`).
* **Drei-Jahres-Fenster:** Bei zwei früheren Delikten `a`, `b` gilt Z 14 genau dann, wenn das spätere der beiden höchstens 24 Monate nach dem früheren liegt und das neue Delikt nicht vor dem späteren und
  höchstens 36 Monate nach dem früheren (`dritte_zwei_gdw`; scharf: `dritte_grenzen`; nie bei mehr als 24 Monaten Abstand der beiden: `dritte_nie_bei_langem_abstand`). Bei weniger als zwei früheren Delikten gibt es nie Z 14 (`dritte_braucht_zwei`).
  **Grenze der Ordnung (Beispiel, kein ∀):** Z 14 kann gelten, ohne dass das Delikt eine „zweite Vormerkung“ im Zwei-Jahres-Fenster wäre (`z14_ohne_zweite`): Zwei Delikte im Monat 0, das dritte im Monat 36.
* **Z 15 hat im Modell kein Zeitfenster:** Es hängt nur an `massnahmeBereits` (Eingabe), auch bei leerer Liste und beliebigem Monat (`z15_ohne_fenster`); § 30a Abs 4 Satz 1 verlangt das Fenster auch für Z 15, das Modell schiebt es in die Eingabe.
* **Vorrang:** Z 14 setzt sich gegen alles durch, auch gegen eine angeordnete Nachschulung oder Tateinheit (`folge_z14_gdw`); Z 15 gilt genau, wenn kein Z 14 vorliegt und schon eine Maßnahme angeordnet oder davon
  Abstand genommen wurde (`folge_z15_gdw`); die reine Vormerkung genau dann, wenn nichts davon zutrifft (`folge_nur_vormerkung_gdw`); die besondere Maßnahme und der Abstand davon sind die beiden Ausgänge der Mitte (`folge_massnahme_gdw`).
* **Nachschulung und begleitende Maßnahme** ändern das Ergebnis nur dort, wo sonst eine besondere Maßnahme angeordnet würde, und dann in den Abstand (`nachschulung_aendert_nur_massnahme`, `begleitend_aendert_nur_massnahme`); nie bei Z 14 oder Z 15.
* **Tateinheit und frühere Maßnahme** machen die Folge nie milder (`tateinheit_nie_milder`, `massnahme_bereits_nie_milder`).
* **Zeitverschiebung:** Alle Monate um dasselbe `k` zu verschieben ändert die Folge nie (`folge_zeitverschiebung`): Das Modell rechnet nur mit Abständen, nicht mit dem Bezugspunkt.
* **Nach den Fenstern:** Liegt das neue Delikt jenseits aller Fenster (mehr als 24 Monate nach dem früheren bzw. mehr als 36 nach dem ersten von zwei), bleibt es bei der Vormerkung, solange keine Maßnahme angeordnet wurde und keine Tateinheit vorliegt
  (`nach_fenster_nur_vormerkung`).

## Rechtsprechung

Keine eigene. Die Abfrage und die Begründung stehen im Kopf von `FSG/Vormerksystem.lean` (keine eigene Rechtsprechung, das Modell setzt nur den Wortlaut um); die Sätze dieses Moduls sind Aussagen über das Modell, keine Rechtsprechungssätze.

## Befunde

Alle Befunde gelten für ganze Monate als Zeitpunkte und unter den Lesarten von `FSG/Vormerksystem.lean`.

* **Das dritte Fenster hängt am früheren der beiden Delikte, nicht am späteren** (`dritte_zwei_gdw`): Delikte in den Monaten 0 und 24 und ein neues im Monat 36 sind Z 14, im Monat 37 nicht mehr Z 14 (dort folgt die besondere Maßnahme, wenn das zweite Delikt höchstens 24 Monate zurückliegt, hier Monat 24: `dritte_drei_fruehere`); Delikte in den Monaten 12 und 24 und
  ein neues im Monat 48 ebenso (12 + 36), im Monat 49 nicht. Das Fenster beginnt nie neu mit dem zweiten Delikt.
* **Z 14 hat ein längeres Fenster als die zweite Vormerkung** (`z14_ohne_zweite`): Zwei frühere Delikte im Monat 0 und ein neues im Monat 36 sind Z 14, obwohl das neue Delikt vom einzelnen früheren (Monat 0) mehr als 24 Monate entfernt ist und
  allein nur eine Vormerkung wäre. Das ist eine **Lesart** von § 30a Abs 4 Satz 2 („Wurde innerhalb dieses zweijährigen Zeitraumes ein zweites Vormerkdelikt begangen, so verlängert sich der Zeitraum auf drei Jahre“): Der Zeitraum beginnt mit dem früheren der beiden Delikte; das sagt der Wortlaut nicht ausdrücklich.
* **Eine Nachschulung wirkt nur in der Mitte** (`nachschulung_aendert_nur_massnahme`): Bei Z 14 oder Z 15 und bei der reinen Vormerkung ändert sie nichts; § 30b Abs 2 Z 1 stellt Z 14 und 15 ausdrücklich voran.

## Nicht modelliert

Wie in `FSG/Vormerksystem.lean` (Liste der vorzumerkenden Delikte, Rechtskraft, Löschung, Wahl der besonderen Maßnahme, Entziehungsdauer). Zusätzlich: tagesgenaue Fristen (das Modell rechnet in ganzen Monaten);
die Reihenfolge der Einträge in `fruehere` spielt für die Sätze über ein oder zwei frühere Delikte keine Rolle (`dritte_zwei_gdw` ist symmetrisch in `a` und `b`), für längere Listen ist sie nicht untersucht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.FSG.VormerksystemAllaussagen

open AustrianLawLean.FSG.Vormerksystem

/-! ### Zwei-Jahres-Fenster (§ 30a Abs 4 Satz 1, § 30b Abs 1 Z 2) -/

/-- § 30a Abs 4 Satz 1, § 30b Abs 1 Z 2: Die zweite Vormerkung im Zwei-Jahres-Fenster liegt genau dann vor, wenn ein früheres Delikt im Monat `p` mit `p ≤ t ≤ p + 24` existiert
    (Lesart: „innerhalb von zwei Jahren“ als höchstens 24 Monate). Gilt für jedes Register und jeden Monat. -/
theorem zweite_gdw (r : Register) (t : Nat) :
    zweiteImFenster r t = true ↔ ∃ p ∈ r.fruehere, p ≤ t ∧ t ≤ p + 24 := by
  simp [zweiteImFenster, List.any_eq_true]

/-- Scharfe Grenzen des Zwei-Jahres-Fensters für jedes frühere Delikt `p`: Der Monat `p + 24` ist noch im Fenster, `p + 25` nicht; derselbe Monat `p` ist im Fenster, ein Monat davor nicht (das Delikt
    liegt dann vor dem „früheren“, siehe `fruehere_nach_neuem_ohne_wirkung`). -/
theorem zweite_grenzen (p : Nat) :
    zweiteImFenster { fruehere := [p] } (p + 24) = true ∧ zweiteImFenster { fruehere := [p] } (p + 25) = false ∧
    zweiteImFenster { fruehere := [p] } p = true ∧ (0 < p → zweiteImFenster { fruehere := [p] } (p - 1) = false) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [zweiteImFenster] <;> omega

example : zweiteImFenster { fruehere := [10] } 34 = true ∧ zweiteImFenster { fruehere := [10] } 35 = false := by decide

/-- Ein früheres Delikt `p` (nichts angeordnet, keine Tateinheit, keine Nachschulung): besondere Maßnahme genau dann, wenn `p ≤ t ≤ p + 24`, sonst bleibt es bei der Vormerkung
    (§ 30a Abs 1; § 30b Abs 1 Z 2 mit Abs 4). -/
theorem ein_fruehere_folge (p t : Nat) :
    folge { fruehere := [p] } { monat := t } =
      if p ≤ t ∧ t ≤ p + 24 then .besondereMassnahme else .nurVormerkung := by
  unfold folge folgeAus
  have hz : zweiteImFenster { fruehere := [p] } t = decide (p ≤ t ∧ t ≤ p + 24) := by
    simp [zweiteImFenster]
  have h14 : dritteImFenster { fruehere := [p] } t = false := by
    simp [dritteImFenster, paare]
  simp only [h14, hz]
  by_cases h : p ≤ t ∧ t ≤ p + 24 <;> simp [h]

example : folge { fruehere := [0] } { monat := 24 } = .besondereMassnahme ∧ folge { fruehere := [0] } { monat := 25 } = .nurVormerkung := by decide

/-- Ein „früheres“ Delikt, das nach dem neuen liegt (`t < p`), löst das Zwei-Jahres-Fenster nie aus. **Grenze des Modells:** Die Liste `fruehere` setzt die zeitliche Reihenfolge voraus und prüft sie nicht;
    das Modell setzt sie voraus (Annahme (2) im Kopf von `FSG/Vormerksystem.lean`). -/
theorem fruehere_nach_neuem_ohne_wirkung (p t : Nat) (h : t < p) :
    zweiteImFenster { fruehere := [p] } t = false := by
  simp [zweiteImFenster]; omega

example : zweiteImFenster { fruehere := [10] } 5 = false := by decide

/-! ### Drei-Jahres-Fenster (§ 30a Abs 4 Satz 2, § 7 Abs 3 Z 14) -/

/-- Z 14 setzt zwei frühere Delikte voraus: Bei weniger als zwei Einträgen in `fruehere` gibt es nie Z 14 (§ 7 Abs 3 Z 14: „bereits zwei oder mehrere … Eintragungen“). -/
theorem dritte_braucht_zwei (r : Register) (t : Nat) (h : r.fruehere.length < 2) :
    dritteImFenster r t = false := by
  obtain ⟨l⟩ := r
  match l, h with
  | [], _ => simp [dritteImFenster, paare]
  | [_], _ => simp [dritteImFenster, paare]

example : dritteImFenster { fruehere := [0] } 12 = false ∧ dritteImFenster {} 12 = false := by decide

/-- Z 14 bei genau zwei früheren Delikten `a`, `b` (in beliebiger Reihenfolge): Das spätere liegt höchstens 24 Monate nach dem früheren (Zwei-Jahres-Fenster, in dem das zweite Delikt liegt),
    das neue Delikt nicht vor dem späteren und höchstens 36 Monate nach dem früheren (Verlängerung auf drei Jahre, § 30a Abs 4 Satz 2). -/
theorem dritte_zwei_gdw (a b t : Nat) :
    dritteImFenster { fruehere := [a, b] } t = true ↔
      max a b ≤ min a b + 24 ∧ max a b ≤ t ∧ t ≤ min a b + 36 := by
  simp [dritteImFenster, paare, and_assoc]

/-- Scharfe Grenzen des Drei-Jahres-Fensters (für jedes `a ≤ b ≤ a + 24`): Der Monat `a + 36` ist noch Z 14 (wenn `b ≤ a + 36`, hier immer), `a + 37` nicht mehr. -/
theorem dritte_grenzen (a b : Nat) (hab : a ≤ b) (hb : b ≤ a + 24) :
    dritteImFenster { fruehere := [a, b] } (a + 36) = true ∧ dritteImFenster { fruehere := [a, b] } (a + 37) = false := by
  refine ⟨?_, ?_⟩ <;> simp [dritteImFenster, paare] <;> omega

/-- Liegen die beiden früheren Delikte mehr als 24 Monate auseinander, gibt es nie Z 14, zu keinem Monat (das Zwei-Jahres-Fenster des zweiten Delikts fehlt, § 30a Abs 4 Satz 2). -/
theorem dritte_nie_bei_langem_abstand (a b t : Nat) (h : a + 24 < b) :
    dritteImFenster { fruehere := [a, b] } t = false := by
  simp [dritteImFenster, paare]; omega

example : dritteImFenster { fruehere := [0, 26] } 30 = false ∧ dritteImFenster { fruehere := [0, 24] } 36 = true ∧ dritteImFenster { fruehere := [0, 24] } 37 = false ∧
    dritteImFenster { fruehere := [12, 24] } 48 = true ∧ dritteImFenster { fruehere := [12, 24] } 49 = false ∧
    dritteImFenster { fruehere := [0, 25] } 30 = false := by decide

/-- Grenze der Ordnung: Z 14 kann gelten, ohne dass das Delikt eine „zweite Vormerkung“ im Zwei-Jahres-Fenster wäre. Zwei frühere Delikte im Monat 0, ein neues im Monat 36:
    Z 14 (Drei-Jahres-Fenster, weil das zweite Delikt innerhalb der ersten zwei Jahre liegt), aber `zweiteImFenster` ist falsch. Die Eigenschaft, dass Z 14 die zweite Vormerkung impliziert, gilt im Modell **nicht**. -/
theorem z14_ohne_zweite :
    dritteImFenster { fruehere := [0, 0] } 36 = true ∧ zweiteImFenster { fruehere := [0, 0] } 36 = false ∧
    folge { fruehere := [0, 0] } { monat := 36 } = .bestimmteTatsacheZ14 := by
  decide

/-! ### Vorrang der Folgen (§ 30b Abs 2 Z 1, § 7 Abs 3 Z 14 und 15) -/

set_option synthInstance.maxSize 1024 in
/-- Hilfssatz über `folgeAus` für alle 32 Belegungen: Z 14 genau bei `z14`; Z 15 genau bei `¬z14 ∧ z15`; die reine Vormerkung genau, wenn alle vier Bedingungen fehlen; besondere Maßnahme und Abstand
    teilen sich die Mitte nach `abstand`. -/
private theorem folgeAus_gdw : ∀ z14 z15 tateinheit zweite abstand : Bool,
    (folgeAus z14 z15 tateinheit zweite abstand = .bestimmteTatsacheZ14 ↔ z14 = true) ∧
    (folgeAus z14 z15 tateinheit zweite abstand = .bestimmteTatsacheZ15 ↔ z14 = false ∧ z15 = true) ∧
    (folgeAus z14 z15 tateinheit zweite abstand = .nurVormerkung ↔
      z14 = false ∧ z15 = false ∧ tateinheit = false ∧ zweite = false) ∧
    (folgeAus z14 z15 tateinheit zweite abstand = .besondereMassnahme ↔
      z14 = false ∧ z15 = false ∧ (tateinheit = true ∨ zweite = true) ∧ abstand = false) ∧
    (folgeAus z14 z15 tateinheit zweite abstand = .abstandVonMassnahme ↔
      z14 = false ∧ z15 = false ∧ (tateinheit = true ∨ zweite = true) ∧ abstand = true) := by
  decide

set_option synthInstance.maxSize 1024 in
/-- Hilfssatz: Ein angeordneter Abstand (`abstand = true`) verwandelt nur die besondere Maßnahme in den Abstand, sonst ändert er nichts (für jeden Ausgangswert von `abstand`). -/
private theorem folgeAus_abstand : ∀ z14 z15 tateinheit zweite abstand : Bool,
    folgeAus z14 z15 tateinheit zweite true =
      if folgeAus z14 z15 tateinheit zweite abstand = .besondereMassnahme then .abstandVonMassnahme
      else folgeAus z14 z15 tateinheit zweite abstand := by
  decide

set_option synthInstance.maxSize 1024 in
/-- Hilfssatz: Der Rang wächst nie, wenn `tateinheit` zusätzlich erfüllt ist. -/
private theorem folgeAus_rang_mono_tateinheit : ∀ z14 z15 zweite abstand : Bool,
    (folgeAus z14 z15 false zweite abstand).rang ≤ (folgeAus z14 z15 true zweite abstand).rang := by
  decide

set_option synthInstance.maxSize 1024 in
/-- Hilfssatz: Der Rang wächst nie, wenn `z15` zusätzlich erfüllt ist. -/
private theorem folgeAus_rang_mono_z15 : ∀ z14 tateinheit zweite abstand : Bool,
    (folgeAus z14 false tateinheit zweite abstand).rang ≤ (folgeAus z14 true tateinheit zweite abstand).rang := by
  decide

/-- Z 14 genau dann, wenn die Dritte-im-Fenster-Bedingung gilt; sie setzt sich gegen Z 15, Tateinheit und Nachschulung durch (§ 30b Abs 2 Z 1). -/
theorem folge_z14_gdw (r : Register) (d : NeuesDelikt) :
    folge r d = .bestimmteTatsacheZ14 ↔ dritteImFenster r d.monat = true :=
  (folgeAus_gdw _ _ _ _ _).1

/-- Z 15 genau dann, wenn kein Z 14 vorliegt und schon eine besondere Maßnahme angeordnet wurde oder davon Abstand genommen wurde (`massnahmeBereits`). -/
theorem folge_z15_gdw (r : Register) (d : NeuesDelikt) :
    folge r d = .bestimmteTatsacheZ15 ↔ dritteImFenster r d.monat = false ∧ r.massnahmeBereits = true :=
  (folgeAus_gdw _ _ _ _ _).2.1

/-- Die reine Vormerkung genau dann, wenn weder Z 14 noch Z 15 noch Tateinheit noch zweite Vormerkung vorliegt. -/
theorem folge_nur_vormerkung_gdw (r : Register) (d : NeuesDelikt) :
    folge r d = .nurVormerkung ↔
      dritteImFenster r d.monat = false ∧ r.massnahmeBereits = false ∧
      d.mehrereInTateinheit = false ∧ zweiteImFenster r d.monat = false :=
  (folgeAus_gdw _ _ _ _ _).2.2.1

/-- Die Mitte: Ohne Z 14 und Z 15 führt Tateinheit oder die zweite Vormerkung zu einer besonderen Maßnahme, außer es wird eine Nachschulung oder eine begleitende Maßnahme angeordnet; dann Abstand (§ 30b Abs 2 Z 2 und 3). -/
theorem folge_massnahme_gdw (r : Register) (d : NeuesDelikt) :
    (folge r d = .besondereMassnahme ↔
      dritteImFenster r d.monat = false ∧ r.massnahmeBereits = false ∧
      (d.mehrereInTateinheit = true ∨ zweiteImFenster r d.monat = true) ∧
      d.nachschulungAngeordnet = false ∧ d.begleitendeMassnahme = false) ∧
    (folge r d = .abstandVonMassnahme ↔
      dritteImFenster r d.monat = false ∧ r.massnahmeBereits = false ∧
      (d.mehrereInTateinheit = true ∨ zweiteImFenster r d.monat = true) ∧
      (d.nachschulungAngeordnet = true ∨ d.begleitendeMassnahme = true)) := by
  have h := folgeAus_gdw (dritteImFenster r d.monat) r.massnahmeBereits d.mehrereInTateinheit
    (zweiteImFenster r d.monat) (d.nachschulungAngeordnet || d.begleitendeMassnahme)
  simp only [Bool.or_eq_false_iff, Bool.or_eq_true] at h
  exact ⟨by simpa [folge, and_assoc] using h.2.2.2.1, by simpa [folge] using h.2.2.2.2⟩

example : folge { fruehere := [0], massnahmeBereits := true } { monat := 12, nachschulungAngeordnet := true } = .bestimmteTatsacheZ15 ∧
    folge { fruehere := [0, 5], massnahmeBereits := true } { monat := 12, nachschulungAngeordnet := true } = .bestimmteTatsacheZ14 ∧
    folge { fruehere := [0] } { monat := 12, nachschulungAngeordnet := true } = .abstandVonMassnahme ∧
    folge { fruehere := [0] } { monat := 12, begleitendeMassnahme := true } = .abstandVonMassnahme ∧
    folge { fruehere := [0] } { monat := 12 } = .besondereMassnahme ∧
    folge {} { monat := 12 } = .nurVormerkung := by decide

/-- Eine Nachschulung (§ 30b Abs 2 Z 2) ändert die Folge nur dort, wo sonst eine besondere Maßnahme angeordnet würde, und dann in den Abstand von ihr; in allen anderen Fällen (Z 14, Z 15, reine Vormerkung) bleibt die Folge gleich. -/
theorem nachschulung_aendert_nur_massnahme (r : Register) (d : NeuesDelikt) :
    folge r { d with nachschulungAngeordnet := true } =
      if folge r d = .besondereMassnahme then .abstandVonMassnahme else folge r d := by
  unfold folge
  simp only [Bool.true_or]
  exact folgeAus_abstand _ _ _ _ _

/-- Dasselbe für die begleitende Maßnahme nach § 24 Abs 3 (§ 30b Abs 2 Z 3). -/
theorem begleitend_aendert_nur_massnahme (r : Register) (d : NeuesDelikt) :
    folge r { d with begleitendeMassnahme := true } =
      if folge r d = .besondereMassnahme then .abstandVonMassnahme else folge r d := by
  unfold folge
  simp only [Bool.or_true]
  exact folgeAus_abstand _ _ _ _ _

/-- Tateinheit (§ 30a Abs 3, § 30b Abs 1 Z 1) macht die Folge nie milder, gemessen nach `Folge.rang` (der Abstand und die Maßnahme stehen dort gleich). -/
theorem tateinheit_nie_milder (r : Register) (d : NeuesDelikt) :
    (folge r d).rang ≤ (folge r { d with mehrereInTateinheit := true }).rang := by
  obtain ⟨m, ti, n, b⟩ := d
  cases ti
  · unfold folge
    exact folgeAus_rang_mono_tateinheit _ _ _ _
  · exact Nat.le_refl _

/-- Eine schon angeordnete (oder unterlassene) besondere Maßnahme (`massnahmeBereits`, § 7 Abs 3 Z 15) macht die Folge nie milder, gemessen nach `Folge.rang`. -/
theorem massnahme_bereits_nie_milder (r : Register) (d : NeuesDelikt) :
    (folge r d).rang ≤ (folge { r with massnahmeBereits := true } d).rang := by
  obtain ⟨f, mb⟩ := r
  cases mb
  · unfold folge
    exact folgeAus_rang_mono_z15 _ _ _ _
  · exact Nat.le_refl _

example : (folge { fruehere := [0] } { monat := 30 }).rang = 0 ∧
    (folge { fruehere := [0] } { monat := 30, mehrereInTateinheit := true }).rang = 1 ∧
    (folge { fruehere := [0], massnahmeBereits := true } { monat := 30 }).rang = 2 := by decide

/-- Z 15 hat im Modell kein Zeitfenster: Mit `massnahmeBereits` und leerer Liste ist es zu jedem Monat Z 15 (**Grenze des Modells**, siehe Kopf). -/
theorem z15_ohne_fenster (t : Nat) :
    folge { massnahmeBereits := true } { monat := t } = .bestimmteTatsacheZ15 := by
  rw [folge_z15_gdw]
  exact ⟨dritte_braucht_zwei _ _ (by simp), rfl⟩

example : folge { massnahmeBereits := true } { monat := 1000 } = .bestimmteTatsacheZ15 := z15_ohne_fenster 1000

/-- Beispiele mit drei und zwei früheren Delikten, auch die Untergrenze (`t = max a b`) und der Monat davor sowie das Folge-Ergebnis zu `[0, 25]`. -/
theorem dritte_drei_fruehere :
    folge { fruehere := [0, 24, 30] } { monat := 36 } = .bestimmteTatsacheZ14 ∧
    folge { fruehere := [0, 24, 30] } { monat := 60 } = .bestimmteTatsacheZ14 ∧
    folge { fruehere := [0, 24, 30] } { monat := 61 } = .nurVormerkung ∧
    folge { fruehere := [0, 24] } { monat := 37 } = .besondereMassnahme ∧
    folge { fruehere := [0, 24] } { monat := 24 } = .bestimmteTatsacheZ14 ∧
    folge { fruehere := [0, 24] } { monat := 23 } = .besondereMassnahme ∧
    folge { fruehere := [0, 25] } { monat := 30 } = .besondereMassnahme ∧
    folge { fruehere := [10, 20] } { monat := 5 } = .nurVormerkung := by
  decide

/-! ### Zeitverschiebung und Ende der Fenster -/

/-- Alle Monate eines Registers um `k` verschoben. -/
def verschiebe (r : Register) (k : Nat) : Register :=
  { r with fruehere := r.fruehere.map (· + k) }

private theorem paare_map (k : Nat) : ∀ l : List Nat,
    paare (l.map (· + k)) = (paare l).map (fun p => (p.1 + k, p.2 + k))
  | [] => rfl
  | x :: xs => by
    simp only [List.map_cons, paare, paare_map k xs, List.map_append, List.map_map]
    congr 1
    apply List.map_congr_left
    intro y _
    simp only [Function.comp, Prod.mk.injEq]
    omega

/-- Die Fensterprüfungen hängen nur an Abständen: Alle Monate um `k` verschoben ändert `dritteImFenster` nicht. -/
theorem dritte_zeitverschiebung (r : Register) (t k : Nat) :
    dritteImFenster (verschiebe r k) (t + k) = dritteImFenster r t := by
  simp only [dritteImFenster, verschiebe, paare_map, List.any_map]
  congr 1
  funext p
  simp only [Function.comp]
  rw [Bool.eq_iff_iff]
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Dasselbe für `zweiteImFenster`. -/
theorem zweite_zeitverschiebung (r : Register) (t k : Nat) :
    zweiteImFenster (verschiebe r k) (t + k) = zweiteImFenster r t := by
  simp only [zweiteImFenster, verschiebe, List.any_map]
  congr 1
  funext p
  simp only [Function.comp]
  rw [Bool.eq_iff_iff]
  simp only [Bool.and_eq_true, decide_eq_true_eq]
  omega

/-- Zeitverschiebung: Verschiebt man alle früheren Delikte und das neue Delikt um dieselbe Zahl `k` von Monaten, bleibt die Folge gleich. -/
theorem folge_zeitverschiebung (r : Register) (d : NeuesDelikt) (k : Nat) :
    folge (verschiebe r k) { d with monat := d.monat + k } = folge r d := by
  unfold folge
  rw [dritte_zeitverschiebung, zweite_zeitverschiebung]
  rfl

example : folge (verschiebe { fruehere := [0, 23] } 100) { monat := 135 } = folge { fruehere := [0, 23] } { monat := 35 } ∧
    folge { fruehere := [100, 123] } { monat := 135 } = .bestimmteTatsacheZ14 := by decide

/-- Nach den Fenstern bleibt es bei der Vormerkung: Zwei frühere Delikte `a ≤ b ≤ a + 24`; liegt das neue mehr als 36 Monate nach `a` und mehr als 24 nach `b`, ist es (ohne angeordnete Maßnahme,
    ohne Tateinheit) nur eine Vormerkung (§ 30a Abs 1 und 4). -/
theorem nach_fenster_nur_vormerkung (a b t : Nat) (hab : a ≤ b) (hb : b ≤ a + 24) (h36 : a + 36 < t) (h24 : b + 24 < t) :
    folge { fruehere := [a, b] } { monat := t } = .nurVormerkung := by
  rw [folge_nur_vormerkung_gdw]
  refine ⟨?_, rfl, rfl, ?_⟩
  · simp [dritteImFenster, paare]; omega
  · simp [zweiteImFenster]; omega

example : folge { fruehere := [0, 23] } { monat := 48 } = .nurVormerkung ∧ folge { fruehere := [0, 12] } { monat := 37 } = .nurVormerkung ∧
    folge { fruehere := [0, 12] } { monat := 35 } = .bestimmteTatsacheZ14 := by decide

end AustrianLawLean.FSG.VormerksystemAllaussagen
