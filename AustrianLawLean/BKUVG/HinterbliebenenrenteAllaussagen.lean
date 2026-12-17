import AustrianLawLean.BKUVG.Hinterbliebenenrente

/-!
# B-KUVG §§ 112, 115, 116: Höchstausmaß und verhältnismäßige Kürzung für beliebig viele Renten

Fassung: wie `AustrianLawLean.BKUVG.Hinterbliebenenrente` (RIS, geltende Fassung am 9. Dezember 2026; § 112 `NOR12095598`,
§ 115 `NOR12095601`, § 116 `NOR12095602`). Dieses Modul ändert keine Definition dort; es beweist, was `Hinterbliebenenrente`
nur für zwei Renten oder an Einzelwerten zeigt.

Wortlaut (aus dem Modul `Hinterbliebenenrente`, dort gegen das RIS geprüft):
* **§ 116:** „Alle Hinterbliebenenrenten dürfen zusammen 80. v. H. der Bemessungsgrundlage nicht übersteigen. Sie sind innerhalb des Höchstausmaßes verhältnismäßig zu kürzen.“
* **§ 115 Abs 2:** „Die Waisenrente beträgt für jedes einfach verwaiste Kind 20 v. H., für jedes doppelt verwaiste Kind 30 v. H. der Bemessungsgrundlage.“

## Befunde

* **Kürzung für beliebig viele Renten (`kuerzung_summe_hoechstens`):** Für jede Liste von Renten, deren Summe das Höchstausmaß übersteigt,
  ist die Summe der gekürzten Renten nicht höher als das Höchstausmaß. `Hinterbliebenenrente.kuerzung_innerhalb_hoechstausmass` zeigt das nur für zwei Renten.
* **Rundungsverlust scharf (`kuerzung_verlust_hoechstens`, `verlust_zwei_erreicht`, `verlust_drei_erreicht`):** Übersteigt die Summe von `n` Renten das Höchstausmaß, bleibt die Summe der
  gekürzten Renten um höchstens `n - 1` Cent unter dem Höchstausmaß. Das gilt unter der Lesart des Modells, dass jede gekürzte Rente auf Cent abgerundet wird
  (der Wortlaut „verhältnismäßig“ sagt nichts zur Rundung); die Schranke ist nur für zwei und drei Renten (mit Ein-Cent-Beträgen, ohne Bezug zu §§ 112, 115) als erreicht gezeigt, nicht für allgemeines `n`.
* **Kürzung ordnungstreu (`gekuerzt_mono`):** Eine höhere Rente bleibt auch nach der Kürzung nicht niedriger als eine geringere (Lesart der Abrundung).
* **Wann das Höchstausmaß greift (Annahme: keine Versehrtenrente als zweite Grenze, Renten ohne Zusatz nach den Grundsätzen der §§ 112, 115):**
  Eine Witwe (Grundrente) mit genau drei einfach verwaisten Kindern wird für jede Bemessungsgrundlage nie gekürzt (`witwe_drei_einfache_nie_gekuerzt`);
  eine Witwe mit erhöhter Rente und einem doppelt verwaisten Kind ebenso (`witwe_erhoeht_eine_doppelte_nie_gekuerzt`);
  mit zwei doppelt verwaisten Kindern wird ab einer Bemessungsgrundlage von 10 Cent gekürzt (`witwe_erhoeht_zwei_doppelte_gekuerzt`), mit vier einfach verwaisten Kindern ab 20 Cent (`witwe_vier_einfache_gekuerzt`).
  Die Schwelle der Kürzung ist im Modell die Summe der abgerundeten Einzelrenten, nicht die Summe der Prozentsätze.
* **Weitere Sätze:** `erhoeht_gdw_alter` (Altersgrenze 60/65 für jedes Alter, ausgewiesen: entfaltet die Definition; Beispiel `beispiel_altersgrenzen`), `beispiel_hoechstausmass_versehrtenrente` (§ 116 Satz 1), `beispiel_ueberschuss` (§ 111 Abs 3).
* **Höchstausmaß selbst (`hoechstausmass_hoechstens`, ausgewiesen: entfaltet `min`):** Es überschreitet für jede Bemessungsgrundlage nie 80 v. H.; mit Versehrtenrente auch nie diese (Satz 1 des § 116).

**Annahmen und Lesarten:** Abrundung der Einzelrenten (wie im Modul `Hinterbliebenenrente`); ‚verhältnismäßig‘ als Verhältnis der Rentenhöhen und die Versehrtenrente (Satz 1) als zusätzliche Grenze im selben Höchstausmaß (`min`) sind Festlegungen des Basismoduls, keine Anordnung des Gesetzes; § 116 gilt für alle Hinterbliebenenrenten, die abgebildeten sind nur ein Teil (Eltern- und Geschwisterrenten fehlen), ‚nie gekürzt‘ gilt deshalb nur für die abgebildeten Renten; die Bemessungsgrundlage ist Eingabe in Cent je Monat.
Die Sätze über die Schwellen betreffen nur die Renten nach §§ 112 und 115, nicht Elternrenten (§ 113) und Geschwisterrenten (§ 114), die das Modell nicht abbildet.

## Nicht modelliert

* Die Reihenfolge, in der mehrere Hinterbliebene nach § 116 zu kürzen sind, wenn der Wortlaut „verhältnismäßig“ einen anderen Verteilungsschlüssel zuließe, und die Verteilung des Rundungsrests.
* Elternrente und Geschwisterrente (§§ 113, 114).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 112, 115, 116 B-KUVG (Höchstausmaß und Kürzung für beliebig viele Renten, Rundungsverlust, Schwellen) | `kuerzung_summe_hoechstens`, `kuerzung_verlust_hoechstens`, `gekuerzt_mono`, `witwe_drei_einfache_nie_gekuerzt`

namespace AustrianLawLean.BKUVG.HinterbliebenenrenteAllaussagen

open AustrianLawLean.BKUVG.Hinterbliebenenrente

/-- Hilfssatz: Der abgerundete Anteil `x * h / s` und sein Rest ergeben zusammen `x * h`. -/
private theorem teilen (x h s : Nat) : s * (x * h / s) + x * h % s = x * h := Nat.div_add_mod _ _

/-- Hilfssatz: Summe der Anteile und Summe der Reste einer Liste (Summe der Renten `l.sum`, Nenner `s`). -/
private theorem summen (l : List Nat) (h s : Nat) :
    s * (l.map (fun x => x * h / s)).sum + (l.map (fun x => x * h % s)).sum = l.sum * h := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons]
    have := teilen a h s
    rw [Nat.add_mul, Nat.mul_add]
    omega

/-- Hilfssatz: Jeder Rest ist kleiner als der Nenner, die Summe der Reste also höchstens `n * (s - 1)`. -/
private theorem reste (l : List Nat) (s : Nat) (hs : 0 < s) (h : Nat) :
    (l.map (fun x => x * h % s)).sum ≤ l.length * (s - 1) := by
  induction l with
  | nil => simp
  | cons a t ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    have : a * h % s < s := Nat.mod_lt _ hs
    rw [Nat.succ_mul]
    omega

/-- § 116 Satz 2 und 3 (Lesart: Abrundung): Für jede Liste von Renten, deren Summe `s` das Höchstausmaß `hoechst` übersteigt, ist die
    Summe der gekürzten Renten nicht höher als `hoechst`. Das verallgemeinert `Hinterbliebenenrente.kuerzung_innerhalb_hoechstausmass` von zwei auf beliebig viele Renten. -/
theorem kuerzung_summe_hoechstens (l : List Nat) (hoechst : Nat) (hgr : hoechst < l.sum) :
    (l.map (gekuerzt hoechst l.sum)).sum ≤ hoechst := by
  have hs : 0 < l.sum := by omega
  have e := summen l hoechst l.sum
  have hk : (l.map (gekuerzt hoechst l.sum)) = l.map (fun x => x * hoechst / l.sum) := by
    apply List.map_congr_left
    intro x _
    unfold gekuerzt
    have : ¬ (l.sum ≤ hoechst) := by omega
    simp [this]
  rw [hk]
  generalize (l.map (fun x => x * hoechst / l.sum)).sum = q at *
  generalize (l.map (fun x => x * hoechst % l.sum)).sum = r at *
  have h3 : l.sum * q ≤ l.sum * hoechst := by
    calc l.sum * q ≤ l.sum * q + r := Nat.le_add_right _ _
      _ = l.sum * hoechst := e
  exact Nat.le_of_mul_le_mul_left h3 hs

/-- § 116 Satz 3 (Lesart: Abrundung): Bei `n` Renten, deren Summe das Höchstausmaß übersteigt, bleibt die Summe der gekürzten Renten um
    höchstens `n - 1` Cent unter dem Höchstausmaß (der Wortlaut sagt nichts zur Rundung; die Schranke ist scharf: `verlust_zwei_erreicht`, `verlust_drei_erreicht`). -/
theorem kuerzung_verlust_hoechstens (l : List Nat) (hoechst : Nat) (hgr : hoechst < l.sum) :
    hoechst + 1 ≤ (l.map (gekuerzt hoechst l.sum)).sum + l.length := by
  have hs : 0 < l.sum := by omega
  have e := summen l hoechst l.sum
  have r := reste l l.sum hs hoechst
  have hk : (l.map (gekuerzt hoechst l.sum)) = l.map (fun x => x * hoechst / l.sum) := by
    apply List.map_congr_left
    intro x _
    unfold gekuerzt
    have : ¬ (l.sum ≤ hoechst) := by omega
    simp [this]
  rw [hk]
  generalize (l.map (fun x => x * hoechst / l.sum)).sum = q at *
  generalize (l.map (fun x => x * hoechst % l.sum)).sum = rr at *
  have hn : 0 < l.length := by
    cases l with
    | nil => simp at hs
    | cons a t => simp
  generalize l.sum = s at *
  generalize l.length = n at *
  -- s * q + rr = s * hoechst, rr ≤ n * (s - 1)  ⇒  q + n > hoechst
  obtain ⟨t, rfl⟩ : ∃ t, s = t + 1 := ⟨s - 1, by omega⟩
  simp only [Nat.add_sub_cancel] at r
  refine Nat.lt_of_not_ge ?_
  intro hq
  have h1 : (t + 1) * (q + n) ≤ (t + 1) * hoechst := Nat.mul_le_mul_left _ hq
  rw [Nat.mul_add] at h1
  have h2 : (t + 1) * n = n * t + n := by rw [Nat.add_mul, Nat.mul_comm t n, Nat.one_mul]
  omega

/-- Die Schranke `n - 1` ist für zwei Renten erreicht: Höchstausmaß 3 Cent, zwei Renten zu je 2 Cent: gekürzt je 1 Cent, Summe 2, also 1 Cent unter dem Höchstausmaß. -/
theorem verlust_zwei_erreicht :
    ([2, 2].map (gekuerzt 3 [2, 2].sum)).sum + 1 = 3 := by
  decide

/-- Die Schranke `n - 1` ist für drei Renten erreicht: Höchstausmaß 2 Cent, drei Renten zu je 1 Cent: gekürzt je 0 Cent, Summe 0, also 2 Cent unter dem Höchstausmaß. -/
theorem verlust_drei_erreicht :
    ([1, 1, 1].map (gekuerzt 2 [1, 1, 1].sum)).sum + 2 = 2 := by
  decide

/-- § 116 (Lesart: Abrundung): Eine höhere Rente bleibt auch nach der verhältnismäßigen Kürzung nicht niedriger als eine geringere. -/
theorem gekuerzt_mono (hoechst summe a b : Nat) (h : a ≤ b) : gekuerzt hoechst summe a ≤ gekuerzt hoechst summe b := by
  by_cases hc : summe ≤ hoechst
  · simp [gekuerzt, hc, h]
  · simp only [gekuerzt, hc, ite_false]
    exact Nat.div_le_div_right (Nat.mul_le_mul_right _ h)

/-- § 116 Satz 1 und 2: Das Höchstausmaß übersteigt für jede Bemessungsgrundlage nie 80 v. H.; mit Versehrtenrente `v` auch nie diese. -/
theorem hoechstausmass_hoechstens (bgl : Nat) (v : Option Nat) :
    hoechstausmass bgl v ≤ bgl * 80 / 100 ∧ ∀ w, v = some w → hoechstausmass bgl v ≤ w := by
  unfold hoechstausmass
  cases v with
  | none => exact ⟨Nat.le_refl _, by intro w hw; cases hw⟩
  | some x => exact ⟨Nat.min_le_left _ _, by intro w hw; cases hw; exact Nat.min_le_right _ _⟩

/-- Die Renten einer Witwe (Grundrente) und von drei einfach verwaisten Kindern. -/
def witweUndDreiEinfache (bgl : Nat) : List Nat :=
  [witwenrenteBasis bgl, waisenrente bgl false, waisenrente bgl false, waisenrente bgl false]

/-- Befund (Annahme: keine Versehrtenrente als zweite Grenze): Eine Witwe (Grundrente, 20 v. H.) mit drei einfach verwaisten Kindern (je 20 v. H.)
    wird für jede Bemessungsgrundlage nicht gekürzt: die Summe der abgerundeten Renten liegt im Höchstausmaß. -/
theorem witwe_drei_einfache_nie_gekuerzt (bgl : Nat) :
    (witweUndDreiEinfache bgl).sum ≤ hoechstausmass bgl none ∧
    ∀ x ∈ witweUndDreiEinfache bgl, gekuerzt (hoechstausmass bgl none) (witweUndDreiEinfache bgl).sum x = x := by
  have h : (witweUndDreiEinfache bgl).sum ≤ hoechstausmass bgl none := by
    simp [witweUndDreiEinfache, witwenrenteBasis, waisenrente, hoechstausmass]
    omega
  refine ⟨h, ?_⟩
  intro x _
  simp [gekuerzt, h]

/-- Befund (Annahme wie oben): Eine Witwe mit erhöhter Rente (40 v. H.) und ein doppelt verwaistes Kind (30 v. H.) werden für jede Bemessungsgrundlage nicht gekürzt. -/
theorem witwe_erhoeht_eine_doppelte_nie_gekuerzt (bgl : Nat) :
    bgl * 40 / 100 + waisenrente bgl true ≤ hoechstausmass bgl none := by
  simp [waisenrente, hoechstausmass]
  omega

/-- Befund (Annahme wie oben): Eine Witwe mit erhöhter Rente und zwei doppelt verwaiste Kinder (zusammen 100 v. H.) übersteigen das Höchstausmaß
    ab einer Bemessungsgrundlage von 10 Cent (darunter hängt es von der Abrundung ab: bei 7 und 8 Cent ja, sonst nein; ohne praktische Bedeutung, nur die Grenze des Satzes). -/
theorem witwe_erhoeht_zwei_doppelte_gekuerzt (bgl : Nat) (h : 10 ≤ bgl) :
    hoechstausmass bgl none < bgl * 40 / 100 + waisenrente bgl true + waisenrente bgl true := by
  simp only [waisenrente, hoechstausmass, ite_true]
  rcases Nat.lt_or_ge bgl 20 with hk | hg
  · have h' : bgl = 10 ∨ bgl = 11 ∨ bgl = 12 ∨ bgl = 13 ∨ bgl = 14 ∨ bgl = 15 ∨ bgl = 16 ∨ bgl = 17 ∨ bgl = 18 ∨ bgl = 19 := by omega
    rcases h' with h|h|h|h|h|h|h|h|h|h <;> subst h <;> decide
  · omega

/-- Befund (Annahme wie oben): Eine Witwe (Grundrente) und vier einfach verwaiste Kinder (zusammen 100 v. H.) übersteigen das Höchstausmaß für jede Bemessungsgrundlage ab 20 Cent (darunter nur teilweise, etwa bei 5, 6, 10 bis 12 und 15 bis 18 Cent, nicht bei 19). -/
theorem witwe_vier_einfache_gekuerzt (bgl : Nat) (h : 20 ≤ bgl) :
    hoechstausmass bgl none < witwenrenteBasis bgl + waisenrente bgl false + waisenrente bgl false + waisenrente bgl false + waisenrente bgl false := by
  simp [witwenrenteBasis, waisenrente, hoechstausmass]
  omega

/-- Grenzen beidseitig: 9 Cent noch keine Kürzung, 10 Cent Kürzung (Witwe erhöht, zwei doppelt Verwaiste); 19 Cent keine Kürzung, 20 Cent Kürzung (Witwe, vier einfach Verwaiste). -/
theorem beispiel_schwellen :
    (hoechstausmass 9 none < 9 * 40 / 100 + waisenrente 9 true + waisenrente 9 true) = False ∧
    (hoechstausmass 10 none < 10 * 40 / 100 + waisenrente 10 true + waisenrente 10 true) ∧
    (hoechstausmass 19 none < witwenrenteBasis 19 + 4 * waisenrente 19 false) = False ∧
    (hoechstausmass 20 none < witwenrenteBasis 20 + 4 * waisenrente 20 false) := by
  decide

/-- Gegenbeispiel zur Annahme „Grundrente“: Eine Witwe mit erhöhter Rente (40 v. H.) und drei einfach verwaiste Kinder (60 v. H.) übersteigen 80 v. H.
    bei 3 000 Euro (2 400 Euro Höchstausmaß, Summe 3 000 Euro). -/
theorem beispiel_erhoeht_drei_einfache :
    hoechstausmass 300000 none < 120000 + 3 * waisenrente 300000 false := by
  decide

/-! ## Beispiele (Bemessungsgrundlage 3 000 Euro = 300 000 Cent) -/

/-- Beispiel zu `witwe_drei_einfache_nie_gekuerzt`: vier Renten zu je 600 Euro, zusammen 2 400 Euro = Höchstausmaß; keine Kürzung. -/
theorem beispiel_drei_einfache :
    (witweUndDreiEinfache 300000).sum = 240000 ∧ hoechstausmass 300000 none = 240000 := by
  decide

/-- Beispiel zu `witwe_erhoeht_zwei_doppelte_gekuerzt` und `kuerzung_summe_hoechstens`: Witwe 1 200 Euro, zwei doppelt verwaiste Kinder je 900 Euro:
    Summe 3 000 Euro über 2 400 Euro; gekürzt 960, 720, 720 Euro, zusammen genau 2 400 Euro. -/
theorem beispiel_zwei_doppelte :
    [120000, 90000, 90000].sum = 300000 ∧
    ([120000, 90000, 90000].map (gekuerzt 240000 300000)) = [96000, 72000, 72000] ∧
    ([120000, 90000, 90000].map (gekuerzt 240000 300000)).sum = 240000 := by
  decide

/-- Beispiel zu `gekuerzt_mono`: 900 Euro bleiben nach der Kürzung unter 1 200 Euro (720 gegenüber 960 Euro). -/
theorem beispiel_mono : gekuerzt 240000 300000 90000 ≤ gekuerzt 240000 300000 120000 :=
  gekuerzt_mono _ _ _ _ (by decide)

/-- Beispiel zu `hoechstausmass_hoechstens`: Mit Versehrtenrente von 1 500 Euro ist das Höchstausmaß 1 500 Euro, nicht 2 400 Euro. -/
theorem beispiel_hoechstausmass : hoechstausmass 300000 (some 150000) ≤ 150000 :=
  (hoechstausmass_hoechstens 300000 (some 150000)).2 _ rfl

/-- § 112 Abs 2, Altersgrenze scharf (ohne Minderung der Erwerbsfähigkeit): Die erhöhte Rente gebührt der Witwe ab genau 60, dem Witwer ab genau 65 Jahren,
    nicht früher; für jedes Lebensalter. -/
theorem erhoeht_gdw_alter (h : Hinterbliebener) (alter : Nat) :
    erhoeht h alter false false = true ↔ (match h with | .witwe => 60 | .witwer => 65) ≤ alter := by
  cases h <;> simp only [erhoeht, altersgrenze, Bool.and_false, Bool.or_false] <;> exact decide_eq_true_iff

/-- Beispiel zu `erhoeht_gdw_alter`, beide Seiten der Grenzen: Witwe 59 Jahre nein, 60 ja; Witwer 64 nein, 65 ja. -/
theorem beispiel_altersgrenzen :
    erhoeht .witwe 59 false false = false ∧ erhoeht .witwe 60 false false = true ∧
    erhoeht .witwer 64 false false = false ∧ erhoeht .witwer 65 false false = true := by
  decide

/-- Beispiel (Höchstausmaß mit Versehrtenrente, beide Seiten): Ist die Versehrtenrente höher als 80 v. H. der Bemessungsgrundlage, gilt weiter die 80-v.-H.-Grenze
    (2 400 Euro); ist sie niedriger, gilt sie. -/
theorem beispiel_hoechstausmass_versehrtenrente :
    hoechstausmass 300000 (some 1000000) = 240000 ∧ hoechstausmass 300000 (some 239999) = 239999 ∧
    hoechstausmass 300000 (some 240001) = 240000 := by
  decide

/-- Beispiel (Bestattung, Überschuss): Kosten 1 000 Euro über dem Teilersatz von 800 Euro: kein Überschuss; Kosten 100 Euro: 700 Euro Überschuss. -/
theorem beispiel_ueberschuss :
    ueberschuss 80000 100000 = 0 ∧ ueberschuss 80000 10000 = 70000 := by
  decide

end AustrianLawLean.BKUVG.HinterbliebenenrenteAllaussagen
