import AustrianLawLean.BPGG.Pflegegeld
import AustrianLawLean.BPGG.Anpassung

/-!
# Allaussagen zu den Pflegegeldstufen (Ergänzung zu `BPGG/Pflegegeld.lean`)

Fassung: wie `BPGG/Pflegegeld.lean` (RIS, geltende Fassung am 4. Dezember 2026; § 4 BPGG `NOR40168007`, § 5 `NOR40215950`; die Wortlaute stehen im Kopf
von `BPGG/Pflegegeld.lean`). Dieses Modul fügt **nur Sätze** hinzu und ändert keine Definition. `BPGG/Pflegegeld.lean` prüft die Stufengrenzen an einzelnen
Werten (`Pflegegeld.stufe_grenzen`) und beweist `Pflegegeld.stufe_monoton` nur für den Pflegebedarf bei sonst gleichen Merkmalen; hier stehen Aussagen **für alle Minutenwerte
und alle Merkmale**.

§ 4 Abs 2 BPGG (Auszug): „Stufe 1: für Personen, deren Pflegebedarf nach Abs. 1 durchschnittlich mehr als 65 Stunden monatlich beträgt; Stufe 2: […] mehr als 95
Stunden […]; Stufe 3: […] mehr als 120 Stunden […]; Stufe 4: […] mehr als 160 Stunden […]; Stufe 5: […] mehr als 180 Stunden monatlich beträgt, wenn ein
außergewöhnlicher Pflegeaufwand erforderlich ist; Stufe 6: […] mehr als 180 Stunden […], wenn 1. zeitlich unkoordinierbare Betreuungsmaßnahmen erforderlich sind […]
oder 2. die dauernde Anwesenheit einer Pflegeperson […] erforderlich ist […]; Stufe 7: […] mehr als 180 Stunden […], wenn 1. keine zielgerichteten Bewegungen der vier
Extremitäten mit funktioneller Umsetzung möglich sind oder 2. ein gleichzuachtender Zustand vorliegt.“

## Was bewiesen ist (Aussagen mit `∀`; Beispiele stehen bei den Sätzen)

* **Genaue Stundenbereiche der Stufen 1 bis 3 für jeden Minutenwert:** `stufe_s1_gdw`, `stufe_s2_gdw`, `stufe_s3_gdw` (jeweils „genau dann, wenn“ mit
  halboffenem Bereich in Minuten; die Grenze selbst gehört zur niedrigeren Stufe). Alle `stufe_s…_gdw` und `keine_stufe_gdw` sind **ausgewiesen**: Sie schreiben die verschachtelten
  `if` von `stufenNr` als Bereiche um (Entfaltung der Definition); Schlüsselsätze sind `stufe_ab_5_nur_ueber_180`, `stufe_monoton_alles` und `pflegegeld_monoton`.
* **Stufe 4 und höher:** `stufe_s4_gdw` (über 160 Stunden, und bis 180 Stunden immer, darüber nur ohne eines der Merkmale), `stufe_s5_gdw`, `stufe_s6_gdw`, `stufe_s7_gdw`
  (jeweils über 180 Stunden mit genau dem Merkmal, das nach der Rangfolge der Modelldefinition `ueber180` zählt). Stufe 5, 6 oder 7 gibt es nie bis einschließlich 180 Stunden
  (`stufe_ab_5_nur_ueber_180`), auch nicht mit Merkmal.
* **Keine Stufe nach § 4** ohne voraussichtlich sechsmonatigen Bedarf oder bis einschließlich 65 Stunden, und nur dann (`keine_stufe_gdw`; die übrigen
  Anspruchsvoraussetzungen, etwa der Personenkreis, sind nicht modelliert).
* **Merkmale und Bedarf wirken nie gegen den Anspruch:** Jedes zusätzlich zutreffende Merkmal und jede zusätzliche Minute senkt die Stufe nie
  (`stufe_monoton_alles`; verallgemeinert `Pflegegeld.stufe_monoton`, das die Merkmale festhält).
* **Geld folgt der Stufe:** Bei Beträgen, die nicht fallen (`Staffel`), zahlt eine höhere Stufe nie weniger (`betrag_mono_stufe`), bei der Treppe aus
  `Anpassung` (mindestens 10 Cent Abstand) jede höhere Stufe echt mehr (`betrag_streng_mono_stufe`). Daraus folgt für jede Anpassung, die die Treppe erhält: mehr Pflegebedarf
  und mehr Merkmale bringen nie weniger Pflegegeld (`pflegegeld_monoton`). Die Beträge 2026 fallen nie (`pflegegeld_2026_monoton`); dass sie sogar mit mindestens 10 Cent Abstand steigen, ist `Anpassung.treppe_grundbetraege`, angewandt im Beispiel nach `betrag_streng_mono_stufe`.

## Rechtsprechung

Keine eigene. Die Sätze sind Aussagen über das Modell (Rechnung in Minuten und Cent), keine Rechtsprechungssätze; zur Einstufung siehe die Rechtssätze im Kopf von
`BPGG/Pflegegeld.lean` (RS0109571, RS0126109).

## Befunde

* **Die Grenze „mehr als“ ist für jeden Minutenwert scharf** (`stufe_s1_gdw` bis `stufe_s3_gdw`; ausgewiesen: schreiben die Definition `Pflegegeld.stufe` als Bereiche um): 3900 Minuten (65 Stunden) sind noch keine Stufe, 3901 Stufe 1, bis
  einschließlich 5700 Minuten Stufe 1, und so weiter; jeder Minutenwert liegt in genau einem Bereich. Annahme: Der Pflegebedarf ist als ganze Minuten je Monat
  gegeben (Annahme von `BPGG/Pflegegeld.lean`); Bruchteile von Minuten kennt das Modell nicht.
* **Bei voraussichtlich sechsmonatigem Bedarf über 180 Stunden entscheidet nur das Merkmal:** Mit Bewegungsunfähigkeit ist es dann immer Stufe 7, auch bei gleichzeitig unkoordinierbarer Betreuung (`stufe_s7_gdw`); ohne den sechsmonatigen Bedarf gibt es nie eine Stufe (`keine_stufe_gdw`); beide ausgewiesen: Umschreibung der Definition, deren Rangfolge eine Modellwahl ist (siehe unten). Die Rangfolge
  7 vor 6 vor 5 vor 4 ist eine Eigenschaft der Modelldefinition `ueber180`; das Gesetz nennt für jede Stufe ihre Voraussetzungen (Wortlaut oben) und regelt den Fall, dass
  die Merkmale mehrerer Stufen zugleich zutreffen, nicht ausdrücklich. Die Lesart, dass die höchste Stufe gilt, deren Voraussetzungen vorliegen, liegt dem Modell zugrunde.
* **Wer bis 180 Stunden braucht, hat nach § 4 Abs 2 allein nie mehr als Stufe 4** (`stufe_ab_5_nur_ueber_180`), gleich welche Merkmale vorliegen. Das folgt aus dem Wortlaut „mehr als 180 Stunden“ in allen drei Stufen 5 bis 7.
  Höher führen kann die Mindesteinstufung nach § 4a (mindestens Stufe 5: Abs 3 bei Rollstuhlfahrern nach Abs 1 mit deutlichem Ausfall der oberen Extremitäten, Abs 6 bei Taubblinden).
* **Mehr Bedarf und mehr Merkmale bringen nie weniger Pflegegeld** (`pflegegeld_monoton`): Das gilt für beliebige Betragstabellen mit nicht fallenden Beträgen; „nicht weniger“, nicht „mehr“, denn bei gleichen Beträgen zweier Stufen bleibt das Geld gleich. Streng mehr gibt es bei der Treppe (`betrag_streng_mono_stufe`). Dass die Beträge der Jahre
  tatsächlich so gestaffelt sind, ist eine Tatsache der Verordnungen (hier 2026, `pflegegeld_2026_monoton`), im Gesetzestext § 5 Abs 1 aber nicht als Regel formuliert.

## Nicht modelliert

* Alles, was in `BPGG/Pflegegeld.lean` unter »Nicht modelliert« steht (Personenkreis, Hilfe und Erschwerniszuschlag in `BPGG/Einstufung.lean`, Anrechnung, Ruhen, Verfahren).
* Die Mindesteinstufungen des § 4a (Rollstuhl, Sehbehinderung, Blindheit, Taubblindheit): Alle Sätze hier gelten nur für die Einstufung nach § 4 Abs 2.
* Die Gleichung der Stufen mit den Stundenwerten der Einstufungsverordnung (Richtwerte); hier zählen nur die Minutenwerte des § 4 Abs 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5 BPGG (Allaussagen zu `BPGG/Pflegegeld.lean`) | `stufe_ab_5_nur_ueber_180`, `stufe_monoton_alles`, `pflegegeld_monoton`

namespace AustrianLawLean.BPGG.PflegegeldAllaussagen

open AustrianLawLean.BPGG.Pflegegeld
open AustrianLawLean.BPGG.Anpassung (Treppe treppe_grundbetraege)

/-- Hilfssatz: Die Stufennummer ist höchstens 7. -/
private theorem nr_le_sieben (p : Pflegebedarf) : stufenNr p ≤ 7 := by
  unfold stufenNr nrNachStunden ueber180
  repeat' split
  all_goals omega

/-- Hilfssatz: Die Stufe hat die Nummer der Stufennummer. -/
private theorem stufe_nr_eq (p : Pflegebedarf) : (stufe p).nr = stufenNr p := by
  have h := nr_le_sieben p
  unfold stufe
  generalize stufenNr p = n at *
  match n, h with
  | 0, _ => rfl
  | 1, _ => rfl
  | 2, _ => rfl
  | 3, _ => rfl
  | 4, _ => rfl
  | 5, _ => rfl
  | 6, _ => rfl
  | 7, _ => rfl

/-- Hilfssatz: Zwei Stufen mit gleicher Nummer sind gleich. -/
private theorem stufe_eq_von_nr (s t : Stufe) (h : s.nr = t.nr) : s = t := by
  cases s <;> cases t <;> simp_all [Stufe.nr]

/-- Hilfssatz: `stufe p = s` genau dann, wenn die Stufennummer die von `s` ist. -/
private theorem stufe_eq_gdw (p : Pflegebedarf) (s : Stufe) : stufe p = s ↔ stufenNr p = s.nr := by
  constructor
  · intro h; rw [← h, ← stufe_nr_eq]
  · intro h; exact stufe_eq_von_nr _ _ (by rw [stufe_nr_eq, h])

/-- Hilfssatz: Die Stundenstufe in Minuten. -/
private theorem nrN (m : Nat) :
    (nrNachStunden m = 0 ↔ m ≤ 3900) ∧ (nrNachStunden m = 1 ↔ 3900 < m ∧ m ≤ 5700) ∧
    (nrNachStunden m = 2 ↔ 5700 < m ∧ m ≤ 7200) ∧ (nrNachStunden m = 3 ↔ 7200 < m ∧ m ≤ 9600) ∧
    (nrNachStunden m = 4 ↔ 9600 < m) ∧ nrNachStunden m ≤ 4 := by
  unfold nrNachStunden stunden
  repeat' split
  all_goals omega

/-- Hilfssatz: Die Stufe über 180 Stunden nach den Merkmalen. -/
private theorem u180 (p : Pflegebedarf) :
    (ueber180 p = 7 ↔ p.bewegungsunfaehig = true) ∧
    (ueber180 p = 6 ↔ p.bewegungsunfaehig = false ∧ (p.unkoordinierbar = true ∨ p.dauerndeAnwesenheit = true)) ∧
    (ueber180 p = 5 ↔ p.bewegungsunfaehig = false ∧ p.unkoordinierbar = false ∧ p.dauerndeAnwesenheit = false ∧
      p.ausserordentlicherAufwand = true) ∧
    (ueber180 p = 4 ↔ p.bewegungsunfaehig = false ∧ p.unkoordinierbar = false ∧ p.dauerndeAnwesenheit = false ∧
      p.ausserordentlicherAufwand = false) ∧ 4 ≤ ueber180 p ∧ ueber180 p ≤ 7 := by
  unfold ueber180
  cases p.bewegungsunfaehig <;> cases p.unkoordinierbar <;> cases p.dauerndeAnwesenheit <;>
    cases p.ausserordentlicherAufwand <;> simp

/-- Hilfssatz: `stufenNr` in drei Fällen. -/
private theorem nr_faelle (p : Pflegebedarf) :
    (p.dauertSechsMonate = false → stufenNr p = 0) ∧
    (p.dauertSechsMonate = true → p.minutenMonat ≤ 10800 → stufenNr p = nrNachStunden p.minutenMonat) ∧
    (p.dauertSechsMonate = true → 10800 < p.minutenMonat → stufenNr p = ueber180 p) := by
  unfold stufenNr stunden
  refine ⟨fun h => by simp [h], fun h h2 => ?_, fun h h2 => ?_⟩
  · simp [h]; omega
  · simp [h]; omega

/-- Ausgewiesen (entfaltet die Definition `Pflegegeld.stufe` in Bereichsform): § 4 Abs 1 und 2 (Stufe 1): Für **jeden** Minutenwert gilt Stufe 1 genau dann, wenn der Bedarf voraussichtlich sechs Monate dauert und mehr als 65 und höchstens 95 Stunden (3900 bis 5700 Minuten, die untere Grenze ausgeschlossen) beträgt. -/
theorem stufe_s1_gdw (p : Pflegebedarf) :
    stufe p = .s1 ↔ p.dauertSechsMonate = true ∧ 3900 < p.minutenMonat ∧ p.minutenMonat ≤ 5700 := by
  rw [stufe_eq_gdw]
  simp only [Stufe.nr]
  rcases nr_faelle p with ⟨f0, f1, f2⟩
  have h2 := nrN p.minutenMonat
  have h3 := u180 p
  cases hd : p.dauertSechsMonate
  · simp [f0 hd]
  · by_cases hm : 10800 < p.minutenMonat
    · rw [f2 hd hm]
      have := h3.2.2.2.2.1; simp; omega
    · rw [f1 hd (by omega)]
      simp; omega

/-- Ausgewiesen (entfaltet die Definition `Pflegegeld.stufe` in Bereichsform): § 4 Abs 2 (Stufe 2): mehr als 95 und höchstens 120 Stunden (5700 bis 7200 Minuten). -/
theorem stufe_s2_gdw (p : Pflegebedarf) :
    stufe p = .s2 ↔ p.dauertSechsMonate = true ∧ 5700 < p.minutenMonat ∧ p.minutenMonat ≤ 7200 := by
  rw [stufe_eq_gdw]
  simp only [Stufe.nr]
  rcases nr_faelle p with ⟨f0, f1, f2⟩
  have h2 := nrN p.minutenMonat
  have h3 := u180 p
  cases hd : p.dauertSechsMonate
  · simp [f0 hd]
  · by_cases hm : 10800 < p.minutenMonat
    · rw [f2 hd hm]
      have := h3.2.2.2.2.1; simp; omega
    · rw [f1 hd (by omega)]
      simp; omega

/-- Ausgewiesen (entfaltet die Definition `Pflegegeld.stufe` in Bereichsform): § 4 Abs 2 (Stufe 3): mehr als 120 und höchstens 160 Stunden (7200 bis 9600 Minuten). -/
theorem stufe_s3_gdw (p : Pflegebedarf) :
    stufe p = .s3 ↔ p.dauertSechsMonate = true ∧ 7200 < p.minutenMonat ∧ p.minutenMonat ≤ 9600 := by
  rw [stufe_eq_gdw]
  simp only [Stufe.nr]
  rcases nr_faelle p with ⟨f0, f1, f2⟩
  have h2 := nrN p.minutenMonat
  have h3 := u180 p
  cases hd : p.dauertSechsMonate
  · simp [f0 hd]
  · by_cases hm : 10800 < p.minutenMonat
    · rw [f2 hd hm]
      have := h3.2.2.2.2.1; simp; omega
    · rw [f1 hd (by omega)]
      simp; omega

/-- Ausgewiesen (entfaltet die Definition `Pflegegeld.stufe` in Bereichsform): § 4 Abs 2 (Stufe 4): über 160 Stunden, und entweder höchstens 180 Stunden (dann gleich, welche Merkmale vorliegen) oder darüber ohne eines der Merkmale der Stufen 5 bis 7. -/
theorem stufe_s4_gdw (p : Pflegebedarf) :
    stufe p = .s4 ↔ p.dauertSechsMonate = true ∧ 9600 < p.minutenMonat ∧
      (p.minutenMonat ≤ 10800 ∨
        (p.bewegungsunfaehig = false ∧ p.unkoordinierbar = false ∧ p.dauerndeAnwesenheit = false ∧
          p.ausserordentlicherAufwand = false)) := by
  rw [stufe_eq_gdw]
  simp only [Stufe.nr]
  rcases nr_faelle p with ⟨f0, f1, f2⟩
  have h2 := nrN p.minutenMonat
  have h3 := u180 p
  cases hd : p.dauertSechsMonate
  · simp [f0 hd]
  · by_cases hm : 10800 < p.minutenMonat
    · rw [f2 hd hm]
      have h96 : 9600 < p.minutenMonat := by omega
      have h108 : ¬ p.minutenMonat ≤ 10800 := by omega
      rw [(u180 p).2.2.2.1]; simp [h96, h108]
    · rw [f1 hd (by omega)]
      simp; omega

/-- Ausgewiesen (entfaltet die Definition `Pflegegeld.stufe` in Bereichsform): § 4 Abs 2 (Stufe 5): über 180 Stunden mit außergewöhnlichem Pflegeaufwand und ohne eines der Merkmale der Stufen 6 und 7 (Rangfolge des Modells). -/
theorem stufe_s5_gdw (p : Pflegebedarf) :
    stufe p = .s5 ↔ p.dauertSechsMonate = true ∧ 10800 < p.minutenMonat ∧ p.ausserordentlicherAufwand = true ∧
      p.bewegungsunfaehig = false ∧ p.unkoordinierbar = false ∧ p.dauerndeAnwesenheit = false := by
  rw [stufe_eq_gdw]
  simp only [Stufe.nr]
  rcases nr_faelle p with ⟨f0, f1, f2⟩
  have h2 := nrN p.minutenMonat
  have h3 := u180 p
  cases hd : p.dauertSechsMonate
  · simp [f0 hd]
  · by_cases hm : 10800 < p.minutenMonat
    · rw [f2 hd hm]
      rw [(u180 p).2.2.1]; simp [hm]; grind
    · rw [f1 hd (by omega)]
      simp; omega

/-- Ausgewiesen (entfaltet die Definition `Pflegegeld.stufe` in Bereichsform): § 4 Abs 2 (Stufe 6): über 180 Stunden mit unkoordinierbarer Betreuung oder dauernder Anwesenheit, ohne Bewegungsunfähigkeit (Rangfolge des Modells). -/
theorem stufe_s6_gdw (p : Pflegebedarf) :
    stufe p = .s6 ↔ p.dauertSechsMonate = true ∧ 10800 < p.minutenMonat ∧ p.bewegungsunfaehig = false ∧
      (p.unkoordinierbar = true ∨ p.dauerndeAnwesenheit = true) := by
  rw [stufe_eq_gdw]
  simp only [Stufe.nr]
  rcases nr_faelle p with ⟨f0, f1, f2⟩
  have h2 := nrN p.minutenMonat
  have h3 := u180 p
  cases hd : p.dauertSechsMonate
  · simp [f0 hd]
  · by_cases hm : 10800 < p.minutenMonat
    · rw [f2 hd hm]
      rw [(u180 p).2.1]; simp [hm]
    · rw [f1 hd (by omega)]
      simp; omega

/-- Ausgewiesen (entfaltet die Definition `Pflegegeld.stufe` in Bereichsform): § 4 Abs 2 (Stufe 7): über 180 Stunden mit Bewegungsunfähigkeit, gleich welche anderen Merkmale vorliegen. -/
theorem stufe_s7_gdw (p : Pflegebedarf) :
    stufe p = .s7 ↔ p.dauertSechsMonate = true ∧ 10800 < p.minutenMonat ∧ p.bewegungsunfaehig = true := by
  rw [stufe_eq_gdw]
  simp only [Stufe.nr]
  rcases nr_faelle p with ⟨f0, f1, f2⟩
  have h2 := nrN p.minutenMonat
  have h3 := u180 p
  cases hd : p.dauertSechsMonate
  · simp [f0 hd]
  · by_cases hm : 10800 < p.minutenMonat
    · rw [f2 hd hm]
      rw [(u180 p).1]; simp [hm]
    · rw [f1 hd (by omega)]
      simp; omega

/-- Ausgewiesen (entfaltet die Definition `Pflegegeld.stufe` in Bereichsform): Keine Stufe genau dann, wenn der Bedarf nicht voraussichtlich sechs Monate dauert oder höchstens 65 Stunden (3900 Minuten) beträgt. -/
theorem keine_stufe_gdw (p : Pflegebedarf) :
    stufe p = .keine ↔ p.dauertSechsMonate = false ∨ p.minutenMonat ≤ 3900 := by
  rw [stufe_eq_gdw]
  simp only [Stufe.nr]
  rcases nr_faelle p with ⟨f0, f1, f2⟩
  have h2 := nrN p.minutenMonat
  have h3 := u180 p
  cases hd : p.dauertSechsMonate
  · simp [f0 hd]
  · by_cases hm : 10800 < p.minutenMonat
    · rw [f2 hd hm]
      simp; omega
    · rw [f1 hd (by omega)]
      simp; omega

/-- Die Stufen 5 bis 7 gibt es nur bei mehr als 180 Stunden (10 800 Minuten); bis einschließlich 180 Stunden ist es höchstens Stufe 4, auch mit allen Merkmalen. -/
theorem stufe_ab_5_nur_ueber_180 (p : Pflegebedarf) (h : 5 ≤ (stufe p).nr) :
    p.dauertSechsMonate = true ∧ 10800 < p.minutenMonat := by
  rw [stufe_nr_eq] at h
  rcases nr_faelle p with ⟨f0, f1, f2⟩
  have h2 := nrN p.minutenMonat
  cases hd : p.dauertSechsMonate
  · have := f0 hd; omega
  · refine ⟨rfl, ?_⟩
    by_cases hm : 10800 < p.minutenMonat
    · exact hm
    · have := f1 hd (by omega); omega

/-- Die Stufe wächst mit dem Pflegebedarf **und** mit jedem zusätzlich zutreffenden Merkmal; sie fällt nie. Verallgemeinert `Pflegegeld.stufe_monoton`, das die Merkmale festhält. -/
theorem stufe_monoton_alles (p q : Pflegebedarf) (h : p.minutenMonat ≤ q.minutenMonat)
    (h1 : p.dauertSechsMonate = true → q.dauertSechsMonate = true)
    (h2 : p.ausserordentlicherAufwand = true → q.ausserordentlicherAufwand = true)
    (h3 : p.unkoordinierbar = true → q.unkoordinierbar = true)
    (h4 : p.dauerndeAnwesenheit = true → q.dauerndeAnwesenheit = true)
    (h5 : p.bewegungsunfaehig = true → q.bewegungsunfaehig = true) :
    (stufe p).nr ≤ (stufe q).nr := by
  rw [stufe_nr_eq, stufe_nr_eq]
  rcases nr_faelle p with ⟨p0, p1, p2⟩
  rcases nr_faelle q with ⟨q0, q1, q2⟩
  have np := nrN p.minutenMonat
  have nq := nrN q.minutenMonat
  have up := u180 p
  have uq := u180 q
  have hu : ueber180 p ≤ ueber180 q := by
    unfold ueber180
    revert h2 h3 h4 h5
    cases p.bewegungsunfaehig <;> cases q.bewegungsunfaehig <;> cases p.unkoordinierbar <;>
      cases q.unkoordinierbar <;> cases p.dauerndeAnwesenheit <;> cases q.dauerndeAnwesenheit <;>
      cases p.ausserordentlicherAufwand <;> cases q.ausserordentlicherAufwand <;> simp
  have hn : nrNachStunden p.minutenMonat ≤ nrNachStunden q.minutenMonat := by
    unfold nrNachStunden stunden
    repeat' split
    all_goals omega
  cases hd : p.dauertSechsMonate
  · have := p0 hd; omega
  · have hd' := h1 hd
    by_cases hp : 10800 < p.minutenMonat
    · have hq : 10800 < q.minutenMonat := by omega
      rw [p2 hd hp, q2 hd' hq]; exact hu
    · rw [p1 hd (by omega)]
      by_cases hq : 10800 < q.minutenMonat
      · rw [q2 hd' hq]; omega
      · rw [q1 hd' (by omega)]; exact hn

/-- Beispiel zu `stufe_monoton_alles`: Von 100 Stunden ohne Merkmal (Stufe 2) zu 190 Stunden mit dauernder Anwesenheit (Stufe 6) steigt die Stufe, und `stufe_monoton_alles` gilt. -/
example : (stufe { minutenMonat := stunden 100 }).nr = 2 ∧
    (stufe { minutenMonat := stunden 190, dauerndeAnwesenheit := true }).nr = 6 ∧
    (stufe { minutenMonat := stunden 100 }).nr ≤
      (stufe { minutenMonat := stunden 190, dauerndeAnwesenheit := true }).nr := by
  decide

/-- Beispiele (Nicht-Leerheit und beide Seiten jeder Grenze) zu `stufe_s1_gdw` bis `stufe_s7_gdw`, `keine_stufe_gdw` und `stufe_ab_5_nur_ueber_180`: 3900 Minuten (65 Stunden) sind keine Stufe,
    3901 Stufe 1, 5700 noch Stufe 1, 5701 Stufe 2, 7200 Stufe 2, 7201 Stufe 3, 9600 Stufe 3, 9601 Stufe 4; 10 800 Minuten (180 Stunden) mit allen Merkmalen sind nur Stufe 4, 10 801 mit außergewöhnlichem
    Aufwand Stufe 5, mit dauernder Anwesenheit Stufe 6, mit Bewegungsunfähigkeit Stufe 7 (auch zusammen mit den anderen Merkmalen). -/
example :
    stufe { minutenMonat := 3900 } = .keine ∧ stufe { minutenMonat := 3901 } = .s1 ∧
    stufe { minutenMonat := 5700 } = .s1 ∧ stufe { minutenMonat := 5701 } = .s2 ∧
    stufe { minutenMonat := 7200 } = .s2 ∧ stufe { minutenMonat := 7201 } = .s3 ∧
    stufe { minutenMonat := 9600 } = .s3 ∧ stufe { minutenMonat := 9601 } = .s4 ∧
    stufe { minutenMonat := 10800, ausserordentlicherAufwand := true, unkoordinierbar := true,
            dauerndeAnwesenheit := true, bewegungsunfaehig := true } = .s4 ∧
    stufe { minutenMonat := 10801, ausserordentlicherAufwand := true } = .s5 ∧
    stufe { minutenMonat := 10801, ausserordentlicherAufwand := true, dauerndeAnwesenheit := true } = .s6 ∧
    stufe { minutenMonat := 10801, ausserordentlicherAufwand := true, unkoordinierbar := true,
            dauerndeAnwesenheit := true, bewegungsunfaehig := true } = .s7 ∧
    stufe { minutenMonat := 20000, dauertSechsMonate := false, bewegungsunfaehig := true } = .keine := by
  decide

/-- Die Beträge fallen nie von einer Stufe zur nächsten (Annahme der Sätze über das Geld). -/
def Staffel (b : Betraege) : Prop :=
  b.s1 ≤ b.s2 ∧ b.s2 ≤ b.s3 ∧ b.s3 ≤ b.s4 ∧ b.s4 ≤ b.s5 ∧ b.s5 ≤ b.s6 ∧ b.s6 ≤ b.s7

/-- Gleiche Beträge für alle Stufen sind eine Staffel (verlangt ist „nicht fallend“, nicht „steigend“); die Sätze über das Geld gelten dann mit „nicht weniger“, nicht „mehr“. -/
theorem staffel_gleiche_betraege (x : Nat) : Staffel ⟨x, x, x, x, x, x, x⟩ :=
  ⟨Nat.le_refl x, Nat.le_refl x, Nat.le_refl x, Nat.le_refl x, Nat.le_refl x, Nat.le_refl x⟩

/-- Eine Treppe (mindestens 10 Cent Abstand) ist eine Staffel. -/
theorem treppe_staffel {b : Betraege} (h : Treppe b) : Staffel b := by
  unfold Treppe at h
  unfold Staffel
  omega

/-- Bei nicht fallenden Beträgen zahlt eine Stufe mit höherer Nummer nie weniger (§ 5 Abs 1 BPGG); ohne Stufe zahlt das Modell 0. -/
theorem betrag_mono_stufe {b : Betraege} (h : Staffel b) (s t : Stufe) (hst : s.nr ≤ t.nr) :
    betrag b s ≤ betrag b t := by
  unfold Staffel at h
  cases s <;> cases t <;> simp_all [Stufe.nr, betrag] <;> omega

/-- Bei einer Treppe zahlt eine Stufe mit höherer Nummer echt mehr. -/
theorem betrag_streng_mono_stufe {b : Betraege} (h : Treppe b) (s t : Stufe) (hst : s.nr < t.nr) :
    betrag b s < betrag b t := by
  unfold Treppe at h
  cases s <;> cases t <;> simp_all [Stufe.nr, betrag] <;> omega

/-- Mehr Pflegebedarf und mehr Merkmale bringen bei nicht fallenden Beträgen nie weniger Pflegegeld, auch im Jahr (zwölfmal, § 5 Abs 1 Satz 1). -/
theorem pflegegeld_monoton {b : Betraege} (hb : Staffel b) (p q : Pflegebedarf)
    (h : p.minutenMonat ≤ q.minutenMonat)
    (h1 : p.dauertSechsMonate = true → q.dauertSechsMonate = true)
    (h2 : p.ausserordentlicherAufwand = true → q.ausserordentlicherAufwand = true)
    (h3 : p.unkoordinierbar = true → q.unkoordinierbar = true)
    (h4 : p.dauerndeAnwesenheit = true → q.dauerndeAnwesenheit = true)
    (h5 : p.bewegungsunfaehig = true → q.bewegungsunfaehig = true) :
    betrag b (stufe p) ≤ betrag b (stufe q) ∧ jahresbetrag b (stufe p) ≤ jahresbetrag b (stufe q) := by
  have h6 := betrag_mono_stufe hb (stufe p) (stufe q) (stufe_monoton_alles p q h h1 h2 h3 h4 h5)
  exact ⟨h6, by unfold jahresbetrag; omega⟩

/-- Die Beträge 2026 sind eine Staffel; also gilt `pflegegeld_monoton` für das Jahr 2026. -/
theorem pflegegeld_2026_monoton : Staffel betraege2026 := treppe_staffel treppe_grundbetraege.2

/-- Beispiele zu `betrag_mono_stufe` und `betrag_streng_mono_stufe` (Beträge 2026, die eine Treppe sind): Ohne Stufe 0 Cent; Stufe 3 zahlt weniger als Stufe 4. Zu `stufe_s4_gdw` (zweiter Zweig) und `stufe_s6_gdw`
    (Alternative Z 1): über 180 Stunden ohne Merkmal Stufe 4, mit unkoordinierbarer Betreuung Stufe 6. -/
example : betrag betraege2026 .keine = 0 ∧ betrag betraege2026 .keine ≤ betrag betraege2026 .s1 ∧
    betrag betraege2026 .s3 < betrag betraege2026 .s4 ∧
    stufe { minutenMonat := 10801 } = .s4 ∧ stufe { minutenMonat := 10801, unkoordinierbar := true } = .s6 := by
  decide

/-- Die strenge Aussage `betrag_streng_mono_stufe` für 2026, aus der Treppe der Beträge (`Anpassung.treppe_grundbetraege`). -/
example : betrag betraege2026 .s2 < betrag betraege2026 .s7 :=
  betrag_streng_mono_stufe treppe_grundbetraege.2 .s2 .s7 (by decide)

/-- Beispiel zu `pflegegeld_monoton` mit den Beträgen 2026, auch im Jahr (`Pflegegeld.jahresbetrag`): Wer mehr als 160 Stunden braucht (Stufe 4, 888,50 Euro), bekommt nicht weniger als wer 130 Stunden braucht (Stufe 3, 592,60 Euro);
    mit Bewegungsunfähigkeit über 180 Stunden (Stufe 7) sind es 2 214,80 Euro. -/
example : betrag betraege2026 (stufe { minutenMonat := stunden 130 }) = 59260 ∧
    betrag betraege2026 (stufe { minutenMonat := stunden 170 }) = 88850 ∧
    betrag betraege2026 (stufe { minutenMonat := stunden 190, bewegungsunfaehig := true }) = 221480 ∧
    jahresbetrag betraege2026 (stufe { minutenMonat := stunden 130 }) ≤
      jahresbetrag betraege2026 (stufe { minutenMonat := stunden 170 }) := by
  decide

end AustrianLawLean.BPGG.PflegegeldAllaussagen
