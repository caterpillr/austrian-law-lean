import AustrianLawLean.LMSVG.Valorisierung

/-!
# Valorisierung der LMSVG-Gebühren: Aussagen für alle Eingaben (§ 62 Abs 2, § 64 Abs 4 und 6, § 66 Abs 2 LMSVG)

Fassung: wie `AustrianLawLean.LMSVG.Valorisierung` (RIS, geltende Fassung am 9. Dezember 2026 und die kundgemachte Fassung ab
1. Jänner 2027; Lebensmittelsicherheits- und Verbraucherschutzgesetz, Gesetzesnummer 20004546; die Dokumentnummern der Fassungen von
§ 62, § 64, § 66 und § 95 stehen im Kopf des Ausgangsmoduls). Der Wortlaut steht dort; dieses Modul ändert keine Definition, fügt
keinen Gesetzestext hinzu und rechnet mit denselben Annahmen und Lesarten (Annahmen 1 bis 7 des Ausgangsmoduls).

## Was hier steht

Das Ausgangsmodul prüft die Valorisierung an einzelnen Beträgen (87,50 Euro, Index 1000 auf 1033; Index 1020 gegen 1021). Hier
stehen die Aussagen für **alle** Beträge, Indexstände und Tage:

* **Rundung (kaufmännisch):** `runde_vielfaches` (das Ergebnis ist ein Vielfaches der Rundungseinheit), `runde_grenzen` (der Fehler gegen den
  genauen Quotienten beträgt höchstens eine halbe Einheit, nach unten ausschließlich, nach oben einschließlich: ab der Hälfte wird
  aufgerundet), `runde_mono`, `runde_vielfaches_fix` (ein Vielfaches der Einheit bleibt, wie es ist).
* **Schwelle „mehr als 2 %“:** `schwelle_prozent` (die Bedingung des Modells `51 · Basis < 50 · neu` ist genau „Index über der Basis und
  100 · Anstieg > 2 · Basis“), `valorisiere_ueber_schwelle` und `valorisiere_unter_schwelle` (beide Seiten für jeden Betrag und
  jede Basis ab 1), `valorisiere_fallender_index` (ein gleicher oder fallender Index ändert nie etwas).
* **Folgen der Lesart des Folgejahrs (Annahme 3):** `valorisiere_idempotent` (derselbe Index löst nie ein zweites Mal aus),
  `valorisiere_basis_wandert` (die Anpassung setzt den Basisindex auf den neuen Index, auch wenn der Betrag wegen der Rundung gleich
  bleibt: `basis_wandert_betrag_bleibt`), `folgejahr_ohne_anpassung_allgemein` (ohne Anpassung im ersten Jahr zählt das zweite Jahr gegen
  dieselbe Basis).
* **Betrag:** `valorisiert_betrag_nahe_am_exakten` (der neue Betrag liegt höchstens eine halbe Rundungseinheit neben
  `Betrag · neuer Index / Basis`), `valorisiert_nie_niedriger` (bei einem auf die Einheit gerundeten Ausgangsbetrag sinkt der Betrag nie),
  `valorisiert_mono_index` (ein höherer Index gibt keinen niedrigeren Betrag).
* **Fassungswechsel 2027:** `fassung_gdw` (die Fassung hängt nur am Jahr: bis 2026 zehn Cent, ab 2027 ein Cent, für jeden gültigen
  Tag), `rundung_fassungen_hoechstens_fuenf_cent` (der Unterschied zwischen beiden Fassungen ist bei gleichem Betrag und Index höchstens fünf Cent,
  und fünf Cent werden erreicht: `fassungen_fuenf_cent_erreicht`).
* **Geltung der Regel nach Jahren:** `regel_p62_nach_jahr`, `regel_p64_p66_nach_jahr` (für jeden Tag eines Jahres, nicht nur für die Stichtage des
  Ausgangsmoduls).
* **Bundestarif (§ 64 Abs 4):** `bundestarif_gdw`, `bundestarif_mono`, `bundestarif_ohne_zerlegung`, `bundestarif_genau_an_den_schwellen_nein`.

Jeder Satz ist eine Aussage über das Modell, nicht über das Gesetz selbst. Die Sätze mit `_gdw` und `schwelle_prozent` sind
teils ausgewiesen (sie entfalten eine Definition); die Aussagen über Rundung, Monotonie, Idempotenz und den Unterschied der Fassungen
sind es nicht. Es gibt nach dem Kopf des Ausgangsmoduls keinen Rechtssatz zu diesen Bestimmungen im RIS (VwGH und Justiz am 9. 12. 2026
abgefragt), daher kein Rechtsprechungssatz hier.

## Befunde

* **Eine Anpassung kann den Basisindex verschieben, ohne den Betrag zu ändern (`basis_wandert_betrag_bleibt`):** Bei einem Betrag von
  zehn Cent und einem Anstieg von 2,1 % rundet die Fassung bis 2026 auf zehn Cent zurück auf den alten Betrag; der Basisindex steht danach
  trotzdem auf dem neuen Stand (Lesart des Modells, Annahme 3 des Ausgangsmoduls; bei den tatsächlichen Beträgen der Gebührentarife
  tritt das praktisch nicht auf, es zeigt eine Eigenschaft des Modells).
* **Der Unterschied zwischen der Rundung bis 2026 und ab 2027 ist höchstens fünf Cent (`rundung_fassungen_hoechstens_fuenf_cent`; Lesart: kaufmännisch gerundet, Annahme 5 des Ausgangsmoduls)** und
  wird erreicht (`fassungen_fuenf_cent_erreicht`: 10,00 Euro, Index 1000 auf 1025: 10,30 Euro gegen 10,25 Euro).
* **Ein Betrag sinkt durch die Valorisierung nie, solange der Ausgangsbetrag schon ein Vielfaches der Rundungseinheit ist
  (`valorisiert_nie_niedriger`, `valorisiert_mono_index`).** Ohne diese Voraussetzung gilt es nicht: Ein Betrag von 14 Cent (kein Vielfaches von zehn Cent) wird bei
  einem Anstieg auf 1021 gegenüber 1000 auf 14,29 Cent angepasst und auf 10 Cent gerundet, also unter den Ausgangsbetrag (`unabgerundet_kann_sinken`). Das ist eine Folge der Rundungsregel
  des Modells (Annahme 5 des Ausgangsmoduls), kein Befund über tatsächliche Gebühren: Die kundgemachten Beträge sind nach dem Gesetz gerundet.

## Nicht modelliert

Wie im Ausgangsmodul: der Gebührentarif im Einzelnen, die tatsächlich kundgemachten Beträge, welcher Index an die Stelle des VPI 2010 tritt.
Neu nicht modelliert: eine Obergrenze der Valorisierung über mehrere Jahre und der Fall mehrerer Gebühren, die gemeinsam valorisiert werden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.LMSVG.ValorisierungAllaussagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.LMSVG.Valorisierung

/-! ## Kaufmännische Rundung -/

/-- Befund: Das Ergebnis der Rundung ist ein Vielfaches der Rundungseinheit (für jede Einheit). -/
theorem runde_vielfaches (n d u : Nat) : rundeKaufmaennisch n d u % u = 0 := by
  unfold rundeKaufmaennisch
  exact Nat.mul_mod_right _ _

/-- Befund (Äquivalenz zur kaufmännischen Rundung, beidseitig, für alle `n`, `d`, `u` ab 1): Mit `r` als Ergebnis gilt `n / d − u/2 < r ≤ n / d + u/2`,
    in ganzen Zahlen `2 · d · r ≤ 2 · n + u · d` und `2 · n < 2 · d · r + u · d`. Die Hälfte der Einheit (`n / d` genau in der Mitte zwischen zwei
    Vielfachen) wird aufgerundet: Die Obergrenze gilt mit Gleichheit, die Untergrenze strikt. -/
theorem runde_grenzen (n d u : Nat) (hd : 0 < d) (hu : 0 < u) :
    2 * d * rundeKaufmaennisch n d u ≤ 2 * n + u * d ∧ 2 * n < 2 * d * rundeKaufmaennisch n d u + u * d := by
  unfold rundeKaufmaennisch
  have e0 : 2 * u * d = 2 * (u * d) := Nat.mul_assoc 2 u d
  rw [e0]
  have hw : 0 < u * d := Nat.mul_pos hu hd
  have hb : 0 < 2 * (u * d) := by omega
  have h1 := Nat.div_mul_le_self (2 * n + u * d) (2 * (u * d))
  have h2 := Nat.lt_mul_div_succ (2 * n + u * d) hb
  generalize (2 * n + u * d) / (2 * (u * d)) = q at *
  have e : 2 * d * (u * q) = q * (2 * (u * d)) := by ac_rfl
  have e2 : 2 * (u * d) * (q + 1) = q * (2 * (u * d)) + 2 * (u * d) := by
    rw [Nat.mul_add, Nat.mul_one, Nat.mul_comm]
  rw [e]
  rw [e2] at h2
  generalize q * (2 * (u * d)) = a at *
  generalize u * d = w at *
  omega

/-- Befund (Monotonie): Ein größerer Zähler gibt nie ein kleineres Ergebnis. -/
theorem runde_mono {n n' : Nat} (d u : Nat) (h : n ≤ n') :
    rundeKaufmaennisch n d u ≤ rundeKaufmaennisch n' d u := by
  unfold rundeKaufmaennisch
  exact Nat.mul_le_mul_left _ (Nat.div_le_div_right (by omega))

/-- Befund: Ein Betrag, der schon ein Vielfaches der Einheit ist, wird durch die Rundung nicht verändert: `n = d · (u · k)` gibt `u · k`. -/
theorem runde_vielfaches_fix (d u k : Nat) (hd : 0 < d) (hu : 0 < u) :
    rundeKaufmaennisch (d * (u * k)) d u = u * k := by
  unfold rundeKaufmaennisch
  have e0 : 2 * u * d = 2 * (u * d) := Nat.mul_assoc 2 u d
  rw [e0]
  have hw : 0 < u * d := Nat.mul_pos hu hd
  have e1 : k * (2 * (u * d)) = 2 * (d * (u * k)) := by ac_rfl
  have q : (2 * (d * (u * k)) + u * d) / (2 * (u * d)) = k := by
    apply Nat.div_eq_of_lt_le
    · omega
    · rw [Nat.add_mul, Nat.one_mul, e1]
      omega
  rw [q]

/-- Beispiele zur Rundung: 12,5 Cent (`125 / 10`) wird auf einen Cent aufgerundet (13), auf zehn Cent auf 10 (die nächste Zehnerstelle); 12,4 Cent auf 12 (bzw. 10);
    15 Cent (genau die Mitte zwischen 10 und 20) auf 20; 14,9 Cent auf 10; ein Vielfaches (30 Cent) bleibt. -/
example :
    rundeKaufmaennisch 125 10 1 = 13 ∧ rundeKaufmaennisch 124 10 1 = 12 ∧ rundeKaufmaennisch 124 10 10 = 10 ∧
    rundeKaufmaennisch 125 10 10 = 10 ∧ rundeKaufmaennisch 150 10 10 = 20 ∧ rundeKaufmaennisch 149 10 10 = 10 ∧
    rundeKaufmaennisch (10 * (10 * 3)) 10 10 = 30 := by
  decide

/-! ## Die Schwelle „mehr als 2 %“ -/

/-- Kennzeichnung (ausgewiesen, Prozentform): Die Bedingung des Modells `51 · Basis < 50 · neu` heißt genau: Der neue Index liegt über der Basis und der
    Anstieg ist mehr als 2 % der Basis (`100 · (neu − Basis) > 2 · Basis`). -/
theorem schwelle_prozent (b n : Nat) :
    51 * b < 50 * n ↔ b < n ∧ 2 * b < 100 * (n - b) := by
  omega

/-- Beispiel zu `schwelle_prozent`: Basis 1000, Index 1021 (2,1 %): ja; Index 1020 (genau 2 %): nein. -/
example : (51 * 1000 < 50 * 1021) ∧ ¬ (51 * 1000 < 50 * 1020) := by decide

/-- Befund (für jeden Betrag und jede Basis ab 1, Seite „mehr als 2 %“): Liegt der neue Index über der Schwelle, ist das Ergebnis
    der gerundete Betrag mal neuer Index durch Basis, mit dem neuen Index als Basis. -/
theorem valorisiere_ueber_schwelle (f : Fassung) (s : Stand) (n : Nat) (hb : 0 < s.basisIndex)
    (h : 51 * s.basisIndex < 50 * n) :
    valorisiere f s n = some ⟨rundeKaufmaennisch (s.betragCent * n) s.basisIndex (rundungseinheitCent f), n⟩ := by
  unfold valorisiere
  have : s.basisIndex ≠ 0 := by omega
  simp [this, h]

/-- Befund (für jeden Betrag und jede Basis ab 1, Seite „genau 2 % oder weniger“): Bei Anstieg bis einschließlich 2 % (und bei jedem fallenden Index)
    bleibt der Stand unverändert, auch der Basisindex. -/
theorem valorisiere_unter_schwelle (f : Fassung) (s : Stand) (n : Nat) (hb : 0 < s.basisIndex)
    (h : 50 * n ≤ 51 * s.basisIndex) : valorisiere f s n = some s := by
  unfold valorisiere
  have : s.basisIndex ≠ 0 := by omega
  have h' : ¬ (51 * s.basisIndex < 50 * n) := by omega
  simp [this, h']

/-- Ein gleicher oder fallender Index ändert nie etwas (Sonderfall von `valorisiere_unter_schwelle`). -/
theorem valorisiere_fallender_index (f : Fassung) (s : Stand) (n : Nat) (hb : 0 < s.basisIndex)
    (h : n ≤ s.basisIndex) : valorisiere f s n = some s :=
  valorisiere_unter_schwelle f s n hb (by omega)

/-- Beispiele zu den drei Sätzen (Betrag 100,00 Euro, Basis 1000): Index 1021 ändert auf 102,10 Euro, Index 1020 und Index 900 nicht. -/
example :
    valorisiere .ab2027 ⟨10_000, 1000⟩ 1021 = some ⟨10_210, 1021⟩ ∧
    valorisiere .ab2027 ⟨10_000, 1000⟩ 1020 = some ⟨10_000, 1000⟩ ∧
    valorisiere .bis2026 ⟨10_000, 1000⟩ 900 = some ⟨10_000, 1000⟩ := by
  decide

/-! ## Folgen der Lesart des Folgejahrs -/

/-- Befund (Lesart, Annahme 3): Jeder Stand, den eine Valorisierung liefert, ändert sich bei demselben Index nicht noch einmal: Es gibt keine
    Doppelanpassung (für jeden Stand mit Basis ab 1). -/
theorem valorisiere_idempotent (f : Fassung) (s s' : Stand) (n : Nat) (hb : 0 < s.basisIndex)
    (h : valorisiere f s n = some s') : valorisiere f s' n = some s' := by
  by_cases hs : 51 * s.basisIndex < 50 * n
  · rw [valorisiere_ueber_schwelle f s n hb hs] at h
    have e := Option.some.inj h
    subst e
    exact valorisiere_unter_schwelle f _ n (by show 0 < n; omega) (by show 50 * n ≤ 51 * n; omega)
  · rw [valorisiere_unter_schwelle f s n hb (by omega)] at h
    have e := Option.some.inj h
    subst e
    exact valorisiere_unter_schwelle f _ n hb (by omega)

/-- Befund (Lesart, Annahme 3): Liegt der neue Index über der Schwelle (der Betrag kann dabei wegen der Rundung gleich bleiben, `basis_wandert_betrag_bleibt`), ist der neue Basisindex der neue Index (nicht der alte Stand). -/
theorem valorisiere_basis_wandert (f : Fassung) (s : Stand) (n : Nat) (hb : 0 < s.basisIndex)
    (h : 51 * s.basisIndex < 50 * n) : (valorisiere f s n).map (·.basisIndex) = some n := by
  rw [valorisiere_ueber_schwelle f s n hb h]
  rfl

/-- Gegenbeispiel zu „der Betrag ändert sich mit der Basis“ (Lesart): Zehn Cent bei einem Anstieg von 2,1 % bleiben zehn Cent (Rundung auf zehn Cent),
    der Basisindex steht danach auf 1021. -/
theorem basis_wandert_betrag_bleibt :
    valorisiere .bis2026 ⟨10, 1000⟩ 1021 = some ⟨10, 1021⟩ := by
  decide

/-- Befund (Lesart, Annahme 3, allgemein): Löst der Index des ersten Jahres nicht aus, rechnet das zweite Jahr gegen dieselbe Basis wie das erste
    (für jeden Stand mit Basis ab 1 und jede Indexfolge). -/
theorem folgejahr_ohne_anpassung_allgemein (f : Fassung) (s : Stand) (n1 n2 : Nat) (hb : 0 < s.basisIndex)
    (h : 50 * n1 ≤ 51 * s.basisIndex) :
    (valorisiere f s n1).bind (fun s' => valorisiere f s' n2) = valorisiere f s n2 := by
  rw [valorisiere_unter_schwelle f s n1 hb h]
  rfl

/-- Beispiel zu `folgejahr_ohne_anpassung_allgemein`: 1,5 % im ersten, 3 % im zweiten Jahr gegenüber der alten Basis: beides gibt 103,00 Euro. -/
example :
    (valorisiere .ab2027 ⟨10_000, 1000⟩ 1015).bind (fun s' => valorisiere .ab2027 s' 1030) =
      valorisiere .ab2027 ⟨10_000, 1000⟩ 1030 := by
  decide

/-! ## Der Betrag -/

/-- Fall einer Valorisierung: unverändert oder auf den neuen Index gerundet. -/
theorem valorisiere_faelle (f : Fassung) (s s' : Stand) (n : Nat) (hb : 0 < s.basisIndex)
    (h : valorisiere f s n = some s') :
    (s' = s ∧ 50 * n ≤ 51 * s.basisIndex) ∨
    (s' = ⟨rundeKaufmaennisch (s.betragCent * n) s.basisIndex (rundungseinheitCent f), n⟩ ∧
      51 * s.basisIndex < 50 * n) := by
  by_cases hs : 51 * s.basisIndex < 50 * n
  · rw [valorisiere_ueber_schwelle f s n hb hs] at h
    exact Or.inr ⟨(Option.some.inj h).symm, hs⟩
  · rw [valorisiere_unter_schwelle f s n hb (by omega)] at h
    exact Or.inl ⟨(Option.some.inj h).symm, by omega⟩

/-- Die Rundungseinheit ist 10 oder 1 (nie 0). -/
theorem rundungseinheit_pos (f : Fassung) : 0 < rundungseinheitCent f := by
  cases f <;> decide

/-- Befund (Äquivalenz zum Wortlaut „in dem Maß“, Lesart): Wird angepasst, liegt der neue Betrag höchstens eine halbe Rundungseinheit
    neben `Betrag · neuer Index / Basis` (in ganzen Zahlen: `2 · Basis · neuer Betrag ≤ 2 · Betrag · Index + Einheit · Basis` und
    `2 · Betrag · Index < 2 · Basis · neuer Betrag + Einheit · Basis`). -/
theorem valorisiert_betrag_nahe_am_exakten (f : Fassung) (s s' : Stand) (n : Nat) (hb : 0 < s.basisIndex)
    (h : valorisiere f s n = some s') (hs : 51 * s.basisIndex < 50 * n) :
    2 * s.basisIndex * s'.betragCent ≤ 2 * (s.betragCent * n) + rundungseinheitCent f * s.basisIndex ∧
    2 * (s.betragCent * n) < 2 * s.basisIndex * s'.betragCent + rundungseinheitCent f * s.basisIndex := by
  rw [valorisiere_ueber_schwelle f s n hb hs] at h
  have e := Option.some.inj h
  subst e
  exact runde_grenzen _ _ _ hb (rundungseinheit_pos f)

/-- Befund (für jeden Betrag, der schon ein Vielfaches der Rundungseinheit ist, und jede Basis ab 1): Die Valorisierung senkt den Betrag nie. -/
theorem valorisiert_nie_niedriger (f : Fassung) (s s' : Stand) (n : Nat) (hb : 0 < s.basisIndex)
    (hv : s.betragCent % rundungseinheitCent f = 0) (h : valorisiere f s n = some s') :
    s.betragCent ≤ s'.betragCent := by
  rcases valorisiere_faelle f s s' n hb h with ⟨e, _⟩ | ⟨e, hs⟩
  · subst e; exact Nat.le_refl _
  · subst e
    have hu := rundungseinheit_pos f
    obtain ⟨k, hk⟩ : ∃ k, s.betragCent = rundungseinheitCent f * k :=
      ⟨s.betragCent / rundungseinheitCent f, (Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero hv)).symm⟩
    show s.betragCent ≤ rundeKaufmaennisch (s.betragCent * n) s.basisIndex (rundungseinheitCent f)
    have h1 : rundeKaufmaennisch (s.basisIndex * (rundungseinheitCent f * k)) s.basisIndex (rundungseinheitCent f)
        = rundungseinheitCent f * k := runde_vielfaches_fix _ _ _ hb hu
    have h3 : s.basisIndex * (rundungseinheitCent f * k) ≤ s.betragCent * n := by
      rw [← hk]
      exact Nat.le_trans (Nat.mul_le_mul_right _ (by omega : s.basisIndex ≤ n)) (Nat.le_of_eq (Nat.mul_comm _ _))
    have h4 := runde_mono s.basisIndex (rundungseinheitCent f) h3
    rw [h1] at h4
    exact Nat.le_trans (Nat.le_of_eq hk) h4

/-- Befund (für jeden Betrag, der ein Vielfaches der Rundungseinheit ist): Ein höherer neuer Index gibt keinen niedrigeren Betrag (für gleichen Stand
    und gleiche Fassung). -/
theorem valorisiert_mono_index (f : Fassung) (s s1 s2 : Stand) (n n' : Nat) (hb : 0 < s.basisIndex)
    (hv : s.betragCent % rundungseinheitCent f = 0) (hn : n ≤ n')
    (h1 : valorisiere f s n = some s1) (h2 : valorisiere f s n' = some s2) :
    s1.betragCent ≤ s2.betragCent := by
  rcases valorisiere_faelle f s s1 n hb h1 with ⟨e1, _⟩ | ⟨e1, hs1⟩
  · subst e1; exact valorisiert_nie_niedriger f _ s2 n' hb hv h2
  · subst e1
    rcases valorisiere_faelle f s s2 n' hb h2 with ⟨e2, hs2⟩ | ⟨e2, _⟩
    · subst e2; omega
    · subst e2
      exact runde_mono _ _ (Nat.mul_le_mul_left _ hn)

/-- Beispiel zu `valorisiert_nie_niedriger` und `valorisiert_mono_index` (Betrag 87,50 Euro): Index 1033 gibt 90,40 Euro (bis 2026), Index 1050 gibt 91,90 Euro
    (8750 · 1050 / 1000 = 9187,5 Cent, gerundet auf 10 Cent: 9190). -/
example :
    (valorisiere .bis2026 ⟨8750, 1000⟩ 1033).map (·.betragCent) = some 9040 ∧
    (valorisiere .bis2026 ⟨8750, 1000⟩ 1050).map (·.betragCent) = some 9190 := by
  decide

/-- Gegenbeispiel: Ohne gerundeten Ausgangsbetrag kann die Anpassung den Betrag senken: 14 Cent (kein Vielfaches von 10) bei einem Anstieg auf 1021 ergeben 14,29,
    gerundet auf zehn Cent: 10 (Grenze der Aussage `valorisiert_nie_niedriger`). -/
theorem unabgerundet_kann_sinken :
    (valorisiere .bis2026 ⟨14, 1000⟩ 1021).map (·.betragCent) = some 10 := by
  decide

/-! ## Der Fassungswechsel 2027 -/

/-- Kennzeichnung (ausgewiesen, für jeden gültigen Tag): Die Fassung hängt nur am Jahr des Stichtags: ab 2027 ein Cent, davor zehn Cent. -/
theorem fassung_gdw (d : Datum) (hd : d.gueltig = true) : fassungAm d = .ab2027 ↔ 2027 ≤ d.jahr := by
  have h1 : 1 ≤ d.monat := by
    unfold Datum.gueltig at hd; simp at hd; omega
  have h2 : 1 ≤ d.tag := by
    unfold Datum.gueltig at hd; simp at hd; omega
  unfold fassungAm Datum.lt
  split <;> simp_all <;> omega

/-- Beispiel zu `fassung_gdw`: 31. Dezember 2026 und 1. Jänner 2027, ein Schalttag in einem anderen Jahr. -/
example : fassungAm ⟨2026, 12, 31⟩ = .bis2026 ∧ fassungAm ⟨2027, 1, 1⟩ = .ab2027 ∧ fassungAm ⟨2028, 2, 29⟩ = .ab2027 := by
  decide

/-- Befund (Lesart, Annahme 5 des Ausgangsmoduls: kaufmännisch runden; für jeden Betrag, jede Basis ab 1 und jeden Index): Wird in beiden Fassungen angepasst, unterscheiden sich die Beträge höchstens um
    fünf Cent; der Basisindex ist derselbe. -/
theorem rundung_fassungen_hoechstens_fuenf_cent (s a b : Stand) (n : Nat) (hb : 0 < s.basisIndex)
    (ha : valorisiere .bis2026 s n = some a) (hb' : valorisiere .ab2027 s n = some b) :
    a.basisIndex = b.basisIndex ∧ a.betragCent ≤ b.betragCent + 5 ∧ b.betragCent ≤ a.betragCent + 5 := by
  rcases valorisiere_faelle .bis2026 s a n hb ha with ⟨ea, _⟩ | ⟨ea, hs⟩
  · rcases valorisiere_faelle .ab2027 s b n hb hb' with ⟨eb, _⟩ | ⟨eb, hs'⟩
    · subst ea; subst eb; omega
    · omega
  · rcases valorisiere_faelle .ab2027 s b n hb hb' with ⟨eb, hs'⟩ | ⟨eb, _⟩
    · omega
    · subst ea; subst eb
      have hr10 := runde_grenzen (s.betragCent * n) s.basisIndex 10 hb (by decide)
      have hr1 := runde_grenzen (s.betragCent * n) s.basisIndex 1 hb (by decide)
      refine ⟨rfl, ?_, ?_⟩ <;> show _ ≤ _ + 5
      · show rundeKaufmaennisch (s.betragCent * n) s.basisIndex 10 ≤ rundeKaufmaennisch (s.betragCent * n) s.basisIndex 1 + 5
        by_cases hc : rundeKaufmaennisch (s.betragCent * n) s.basisIndex 10 ≤ rundeKaufmaennisch (s.betragCent * n) s.basisIndex 1 + 5
        · exact hc
        · exfalso
          have hk : rundeKaufmaennisch (s.betragCent * n) s.basisIndex 1 + 6 ≤ rundeKaufmaennisch (s.betragCent * n) s.basisIndex 10 := by omega
          have hm := Nat.mul_le_mul_left (2 * s.basisIndex) hk
          rw [Nat.mul_add] at hm
          generalize 2 * s.basisIndex * rundeKaufmaennisch (s.betragCent * n) s.basisIndex 10 = x at *
          generalize 2 * s.basisIndex * rundeKaufmaennisch (s.betragCent * n) s.basisIndex 1 = y at *
          omega
      · show rundeKaufmaennisch (s.betragCent * n) s.basisIndex 1 ≤ rundeKaufmaennisch (s.betragCent * n) s.basisIndex 10 + 5
        by_cases hc : rundeKaufmaennisch (s.betragCent * n) s.basisIndex 1 ≤ rundeKaufmaennisch (s.betragCent * n) s.basisIndex 10 + 5
        · exact hc
        · exfalso
          have hk : rundeKaufmaennisch (s.betragCent * n) s.basisIndex 10 + 6 ≤ rundeKaufmaennisch (s.betragCent * n) s.basisIndex 1 := by omega
          have hm := Nat.mul_le_mul_left (2 * s.basisIndex) hk
          rw [Nat.mul_add] at hm
          generalize 2 * s.basisIndex * rundeKaufmaennisch (s.betragCent * n) s.basisIndex 10 = x at *
          generalize 2 * s.basisIndex * rundeKaufmaennisch (s.betragCent * n) s.basisIndex 1 = y at *
          omega

/-- Beispiel: Die Schranke fünf Cent wird erreicht: 10,00 Euro, Index 1000 auf 1025: 10,30 Euro bis 2026 gegen 10,25 Euro ab 2027. -/
theorem fassungen_fuenf_cent_erreicht :
    (valorisiere .bis2026 ⟨1000, 1000⟩ 1025).map (·.betragCent) = some 1030 ∧
    (valorisiere .ab2027 ⟨1000, 1000⟩ 1025).map (·.betragCent) = some 1025 := by
  decide

/-! ## Geltung der Valorisierungsregel nach Jahren -/

/-- Befund (für jeden gültigen Tag, auch Schalttage): § 62 hat bis zum 31. 12. 2026 keine Regel (2018 bis 2026 jeder Tag), ab dem 1. 1. 2027 jeder Tag eine; vor dem Jahr 2017 ist die Fassung nicht modelliert (`none`), das Jahr 2017 selbst hat die Grenze am 25. April und bleibt hier außen vor. -/
theorem regel_p62_nach_jahr (d : Datum) (hm : 1 ≤ d.monat) (ht : 1 ≤ d.tag) :
    (2018 ≤ d.jahr → d.jahr ≤ 2026 → valorisierungsregel .paragraph62 d = some false) ∧
    (2027 ≤ d.jahr → valorisierungsregel .paragraph62 d = some true) ∧
    (d.jahr ≤ 2016 → valorisierungsregel .paragraph62 d = none) := by
  unfold valorisierungsregel Datum.lt
  refine ⟨?_, ?_, ?_⟩
  · intro h1 h2
    have a : ¬ d.jahr < 2017 := by omega
    have b : ¬ d.jahr = 2017 := by omega
    have c : d.jahr < 2027 := by omega
    simp [a, b, c]
  · intro h1
    have a : ¬ d.jahr < 2017 := by omega
    have b : ¬ d.jahr = 2017 := by omega
    by_cases hj : d.jahr = 2027
    · simp [hj]; omega
    · have c : ¬ d.jahr < 2027 := by omega
      simp [a, b, c, hj]
  · intro h
    have a : d.jahr < 2017 := by omega
    simp [a]

/-- Befund (für jeden gültigen Tag): Für § 64 und § 66 hat jeder Tag ab 2016 die Regel, jeder Tag der Jahre 2013 bis 2015 nicht; vor 2013 ist es nicht modelliert (`none`). -/
theorem regel_p64_p66_nach_jahr (g : Gebuehr) (hg : g ≠ .paragraph62) (d : Datum) (hm : 1 ≤ d.monat) (ht : 1 ≤ d.tag) :
    (2016 ≤ d.jahr → valorisierungsregel g d = some true) ∧
    (2013 ≤ d.jahr → d.jahr ≤ 2015 → valorisierungsregel g d = some false) ∧
    (d.jahr ≤ 2012 → valorisierungsregel g d = none) := by
  cases g with
  | paragraph62 => exact absurd rfl hg
  | paragraph64 | paragraph66 =>
    all_goals
      unfold valorisierungsregel Datum.lt
      refine ⟨fun h => ?_, fun h1 h2 => ?_, fun h => ?_⟩
      · have a : ¬ d.jahr < 2013 := by omega
        by_cases hj : d.jahr = 2016
        · simp [hj]; omega
        · have c : ¬ d.jahr < 2016 := by omega
          simp [c, hj] <;> omega
      · have a : ¬ d.jahr < 2013 := by omega
        have c : d.jahr < 2016 := by omega
        simp [c] <;> omega
      · have c : d.jahr < 2013 := by omega
        simp [c]

/-- Beispiele zu den beiden Sätzen: ein Schalttag (29. 2. 2024) und der letzte Tag vor der Änderung. -/
example :
    valorisierungsregel .paragraph62 ⟨2024, 2, 29⟩ = some false ∧ valorisierungsregel .paragraph62 ⟨2027, 7, 1⟩ = some true ∧
    valorisierungsregel .paragraph64 ⟨2015, 12, 31⟩ = some false ∧ valorisierungsregel .paragraph66 ⟨2016, 1, 1⟩ = some true ∧
    valorisierungsregel .paragraph66 ⟨2012, 6, 1⟩ = none ∧ valorisierungsregel .paragraph62 ⟨2016, 12, 31⟩ = none := by
  decide

/-! ## Bundestarif (§ 64 Abs 4) -/

/-- Kennzeichnung (ausgewiesen): Der Bundestarif gilt genau dann, wenn eine der vier Schwellen überschritten ist (die Zerlegungsschwelle nur bei einem
    Zerlegungsbetrieb). -/
theorem bundestarif_gdw (g f w : Nat) (z : Bool) (t : Nat) :
    bundestarif g f w z t = true ↔ 1000 < g ∨ 150_000 < f ∨ 250 < w ∨ (z = true ∧ 250 < t) := by
  simp [bundestarif, or_assoc]

/-- Befund (Monotonie in allen Mengen): Mit größeren Mengen (und demselben Betriebstyp) kommt ein Betrieb nie aus dem Bundestarif heraus. -/
theorem bundestarif_mono {g g' f f' w w' t t' : Nat} (z : Bool) (hg : g ≤ g') (hf : f ≤ f') (hw : w ≤ w') (ht : t ≤ t')
    (h : bundestarif g f w z t = true) : bundestarif g' f' w' z t' = true := by
  rw [bundestarif_gdw] at h ⊢
  rcases h with h | h | h | ⟨hz, h⟩
  · exact Or.inl (by omega)
  · exact Or.inr (Or.inl (by omega))
  · exact Or.inr (Or.inr (Or.inl (by omega)))
  · exact Or.inr (Or.inr (Or.inr ⟨hz, by omega⟩))

/-- Befund: Die Tonnen zerlegten Fleisches zählen nur bei einem Zerlegungsbetrieb: Bei `zerlegungsbetrieb = false` ändert sich der Ausgang nicht, was auch
    immer dort als Menge steht. -/
theorem bundestarif_ohne_zerlegung (g f w t t' : Nat) : bundestarif g f w false t = bundestarif g f w false t' := by
  simp [bundestarif]

/-- Befund (Seite „nicht überschritten“, für jeden Betriebstyp; die Seite „überschritten“ steht in `bundestarif_gdw`): Genau an den Schwellen (1000 Großvieheinheiten, 150 000 Stück Geflügel, 250 Tonnen Wildfleisch,
    250 Tonnen Zerlegung) gilt der Bundestarif nicht; jede Menge darunter ebenso. -/
theorem bundestarif_genau_an_den_schwellen_nein (g f w t : Nat) (z : Bool)
    (hg : g ≤ 1000) (hf : f ≤ 150_000) (hw : w ≤ 250) (ht : t ≤ 250) : bundestarif g f w z t = false := by
  cases h : bundestarif g f w z t
  · rfl
  · rw [bundestarif_gdw] at h
    rcases h with h | h | h | ⟨_, h⟩ <;> omega

/-- Beispiel: Ein Betrieb mit 800 Großvieheinheiten und 100 000 Stück Geflügel ist nicht im Bundestarif; mit 1001 Großvieheinheiten schon, und bleibt es
    bei mehr Geflügel. -/
example :
    bundestarif 800 100_000 0 false 0 = false ∧ bundestarif 1001 100_000 0 false 0 = true ∧
    bundestarif 1001 200_000 10 false 0 = true := by
  decide

end AustrianLawLean.LMSVG.ValorisierungAllaussagen
