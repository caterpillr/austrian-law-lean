import AustrianLawLean.FSG.Vormerksystem
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Vormerksystem: Zwei- und Dreijahresfenster in Tagen (§ 30a Abs 4 FSG; Vertiefung zu `FSG.Vormerksystem`)

Dieses Modul ergänzt `FSG.Vormerksystem` (Fassung, Dokumentnummern und Wortlaut dort; § 30a FSG `NOR40277414`, in dieser Fassung seit 1. September 2026, RIS-Text geprüft am 18. Dezember 2026) um die Frage, die dort
als Annahme (1) offen bleibt: Dort zählen Zeitpunkte in ganzen Monaten und ‚innerhalb von zwei (drei) Jahren‘ heißt ‚höchstens 24 (36) Monate später‘. Hier steht dieselbe Frist mit Kalendertagen
(`Grundlagen.Datum`) und mit dem Randfall, den der Text nicht ausdrücklich entscheidet. Die Sätze in `FSG.VormerksystemAllaussagen` bleiben im Monatsraster (‚bei genau 24 oder 36 Monaten ist das tagesgenau offen‘, dort unter ‚Nicht modelliert‘); dieses Modul rechnet den Rand aus. Das Modul ändert keine Definition von `FSG.Vormerksystem`.

Zitat (Wortlaut, § 30a Abs 4 Satz 1 und 2 FSG): „Die in den § 7 Abs. 3 Z 14 oder 15, § 25 Abs. 3 zweiter Satz oder § 30b genannten Rechtsfolgen treten nur dann ein, wenn die die jeweiligen
Rechtsfolgen auslösenden Delikte innerhalb von zwei Jahren begangen wurden. Wurde innerhalb dieses zweijährigen Zeitraumes ein zweites Vormerkdelikt begangen, so verlängert sich der Zeitraum auf drei Jahre.“

## Lesarten (der Text sagt dazu nichts Ausdrückliches)

* **Randtag.** Ob ein Delikt am Tag, an dem sich das erste Delikt zum zweiten Mal jährt, noch „innerhalb von zwei Jahren“ liegt, sagt der Text nicht. Lesart `bisJahrestag`: ja (Ende des Zeitraums ist der Jahrestag
  einschließlich); Lesart `vorJahrestag`: nein (der Zeitraum endet mit dem Vortag des Jahrestags). `binnenW` ist `ja`, wenn beide Lesarten bejahen, `nein`, wenn beide verneinen, sonst `offen`; das ist genau am Jahrestag der Fall
  (`binnenW_offen_gdw`). Rechtsprechung dazu: siehe „Rechtsprechung“ (Abfrage vom 18. Dezember 2026, kein Rechtssatz zur Rechnung).
* **Beginn des Zeitraums** ist das erste Delikt. Das übernimmt dieses Modul von `FSG.Vormerksystem` (`dritteImFenster`); § 30a Abs 4 sagt es nicht ausdrücklich. Eine Lesart, die den Zeitraum von einem anderen Delikt zählt, ist nicht modelliert.
* **Zählweise.** Der Jahrestag wird mit `Datum.plusJahre` gebildet (Klemmregel: der 29. Februar wird im Nicht-Schaltjahr zum 28. Februar). Ob die Klemmregel des § 902 Abs 2 ABGB hier gilt, ist eine Lesart. Ebenso eine Lesart des Moduls: Ein Jahrestag, der auf ein Wochenende oder
  einen Feiertag fällt, wird **nicht** verschoben (kein Verfahrensfristende, sondern der Zeitraum, in dem Delikte liegen müssen).

## Was bewiesen ist

* **Genau am Jahrestag ist das Fenster offen** (`binnenW_offen_gdw`), für beliebige Datumswerte und jede Zahl von Jahren.
* **Das Monatsmodell irrt nur am Rand** (`binnenW_monatsabstand`, gültige Daten, das zweite Delikt nicht vor dem ersten): Liegen zwei Delikte nicht genau `12 n` Kalendermonate auseinander (gezählt als `12 · Jahr + Monat`), entscheidet das Monatsmodell von `FSG.Vormerksystem`
  wie der Kalender (`ja`, wenn der Abstand kleiner, `nein`, wenn er größer ist). Genau bei 24 Monaten Abstand kann es falsch bejahen (`monatsmodell_zu_grosszuegig`: 15. 1. 2027 und 20. 1. 2029) oder offen sein (`monatsmodell_randtag_offen`).
* **Die dritte Tat für § 7 Abs 3 Z 14** (`z14W`, gültige Daten, das zweite Delikt nicht vor dem ersten): Ist der Kalender nicht `nein` (also `ja` oder `offen`), so bejaht `dritteImFenster` im Monatsmodell
  (`z14W_nicht_nein_dann_monatsmodell`); verneint das Monatsmodell, verneint der Kalender (`monatsmodell_nein_dann_z14W_nein`). Das Monatsmodell ist also nie strenger als der Kalender, aber am Rand großzügiger (`monatsmodell_z14_zu_grosszuegig`).

## Befunde

Die Befunde stehen unter „Was bewiesen ist“ (Vertiefung, keine neue Norm).

## Rechtsprechung

Abfrage im RIS (Webseite, Stichtag 18. Dezember 2026): VwGH, Norm „FSG § 30a“, Rechtssätze und Entscheidungstexte, 18 Treffer (8 Entscheidungen; zu 2009/11/0087 und 2013/11/0101 je nur der erste Rechtssatz gespeichert gelesen). Gelesen sind die Normzeilen und die Rechtssätze von Ro 2017/11/0010, Ro 2015/11/0012, 2009/11/0087, 2012/11/0014 und 2013/11/0101; sie betreffen § 109 Abs 1 lit g KFG, den Sicherheitsabstand (§ 30a Abs 2 Z 5), den gezogenen Anhänger (Abs 2 Z 12), den Mandatsbescheid und § 30b Abs 2. Kein gelesener Rechtssatz nennt § 30a Abs 4 oder äußert sich zur Rechnung von „innerhalb von zwei Jahren“ (Jahrestag, Beginn, Tatzeitpunkt). Nicht gelesen sind die Entscheidungstexte und die Beschlüsse Ra 2018/02/0001, Ra 2015/11/0069 und Ra 2015/11/0055. Die Sätze rechnen deshalb den Wortlaut des § 30a Abs 4 nach (`FSG.Vormerksystem` nennt keine Rechtsprechung).

## Nicht modelliert

* Alles, was `FSG.Vormerksystem` „Nicht modelliert“ nennt (welche Delikte, Rechtskraft, Eintragung, Löschung, Wahl der besonderen Maßnahme, Entziehungsdauer).
* § 30a Abs 4 Satz 3 und 4 (Delikte, die einer Entziehung zugrunde lagen, zählen nicht mehr) und die Fenster für § 25 Abs 3 Satz 2 und § 30b mit Kalendertagen; nur die Z 14-Kette (zwei Delikte binnen zwei, das dritte binnen drei Jahren) ist hier in Tagen gerechnet.
* Tateinheit (§ 30a Abs 3): zwei Delikte am selben Tag zählt `z14W` als zwei Delikte.
* Eine Verschiebung eines auf Wochenende oder Feiertag fallenden Jahrestags (§ 903 ABGB).
* Das Übergangsrecht zum FSG (§§ 41 und 43, nicht gelesen) und frühere Fassungen des § 30a. Alle Beispiele liegen deshalb nach dem 1. September 2026, dem Beginn der zitierten Fassung;
  ob und wie Delikte davor mitzählen, sagt das Modul nicht. Die Sätze rechnen für jedes gültige Datum, das ist keine Aussage über die zeitliche Geltung.
* Der Zeitpunkt der Deliktsetzung im Tagesverlauf; „begangen“ ist hier der Kalendertag (§ 30a Abs 1 Satz 4: die Eintragung „gilt ab dem Zeitpunkt der Deliktsetzung“).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 30a Abs 4 FSG (Zwei- und Dreijahresfenster in Kalendertagen) | `binnenW_monatsabstand`, `z14W_nicht_nein_dann_monatsmodell`, `monatsmodell_zu_grosszuegig`

namespace AustrianLawLean.FSG.VormerksystemFenster

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Lesarten des Randtags in § 30a Abs 4 („innerhalb von zwei Jahren“, Satz 2: „drei Jahre“). -/
inductive Lesart where
  /-- Der Jahrestag zählt noch zum Zeitraum. -/
  | bisJahrestag
  /-- Der Zeitraum endet mit dem Vortag des Jahrestags. -/
  | vorJahrestag
  deriving DecidableEq, Repr

/-- Monatsindex `12 · Jahr + Monat`, mit dem `FSG.Vormerksystem` die Zeitpunkte zählt (Annahme dieses Moduls für die Verbindung zum Monatsmodell). -/
def mindex (d : Datum) : Nat := 12 * d.jahr + d.monat

/-- § 30a Abs 4 Satz 1: Das Delikt `b` liegt nicht vor `a` und innerhalb von `n` Jahren nach dem ersten Delikt `a`, in der gewählten Lesart des Randtags. -/
def binnen (l : Lesart) (n : Nat) (a b : Datum) : Bool :=
  Datum.le a b &&
    match l with
    | .bisJahrestag => Datum.le b (Datum.plusJahre a n)
    | .vorJahrestag => Datum.lt b (Datum.plusJahre a n)

/-- Die Wertung beider Lesarten zusammen: `ja`, wenn beide bejahen, `nein`, wenn beide verneinen, sonst `offen`. -/
def binnenW (n : Nat) (a b : Datum) : Wertung :=
  if binnen .vorJahrestag n a b then ja
  else if binnen .bisJahrestag n a b then offen
  else nein

/-- Das Monatsmodell von `FSG.Vormerksystem` für zwei Delikte (`p.2 ≤ p.1 + 12 n`, in Monaten, die Tage bleiben unbeachtet). -/
def monatsmodell (n : Nat) (a b : Datum) : Bool :=
  mindex a ≤ mindex b && mindex b ≤ mindex a + 12 * n

/-- Hilfssatz: Aus `lt` folgt `le`. -/
theorem lt_le (a b : Datum) (h : Datum.lt a b = true) : Datum.le a b = true := by
  simp only [Datum.lt, Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢
  omega

/-- Hilfssatz: Der Jahrestag liegt im Monat `mindex a + 12 n`. -/
theorem mindex_plusJahre (a : Datum) (n : Nat) (ha : a.gueltig = true) :
    mindex (Datum.plusJahre a n) = mindex a + 12 * n := by
  have ha' := ha
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at ha'
  simp only [mindex, Datum.plusJahre, Datum.plusMonate]
  omega

/-- Hilfssatz: Monat des Jahrestags zwischen 1 und 12. -/
theorem plusJahre_monat (a : Datum) (n : Nat) : (Datum.plusJahre a n).monat = (a.monat - 1) % 12 + 1 := by
  simp only [Datum.plusJahre, Datum.plusMonate]
  omega

/-- **Hilfssatz:** `vorJahrestag` ist enger als `bisJahrestag`. -/
theorem binnen_vor_bis (n : Nat) (a b : Datum) (h : binnen .vorJahrestag n a b = true) :
    binnen .bisJahrestag n a b = true := by
  simp only [binnen, Bool.and_eq_true] at h ⊢
  exact ⟨h.1, lt_le _ _ h.2⟩

/-- **Genau am Jahrestag ist das Fenster offen:** Für beliebige Datumswerte ist `binnenW` genau dann `offen`, wenn das zweite Delikt
    nicht vor dem ersten liegt und genau auf dessen Jahrestag fällt (mit der Klemmregel für den 29. Februar, einer Lesart: `klemmung_unterschied`). -/
theorem binnenW_offen_gdw (n : Nat) (a b : Datum) :
    binnenW n a b = offen ↔ Datum.le a b = true ∧ b = Datum.plusJahre a n := by
  unfold binnenW binnen
  constructor
  · intro h
    by_cases h1 : (Datum.le a b && Datum.lt b (Datum.plusJahre a n)) = true
    · simp [h1] at h
    · by_cases h2 : (Datum.le a b && Datum.le b (Datum.plusJahre a n)) = true
      · simp only [Bool.and_eq_true] at h1 h2
        refine ⟨h2.1, ?_⟩
        have hl : Datum.lt b (Datum.plusJahre a n) = false := by
          cases hh : Datum.lt b (Datum.plusJahre a n)
          · rfl
          · exact absurd ⟨h2.1, hh⟩ h1
        have hle := h2.2
        generalize Datum.plusJahre a n = p at hl hle ⊢
        obtain ⟨bj, bm, bt⟩ := b
        obtain ⟨pj, pm, pt⟩ := p
        simp only [Datum.lt, Datum.le] at hl hle
        simp only [Datum.mk.injEq]
        revert hl hle
        simp only [Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq, Bool.or_eq_false_iff,
          Bool.and_eq_false_iff, decide_eq_false_iff_not, beq_eq_false_iff_ne, ne_eq]
        omega
      · simp [h1, h2] at h
  · rintro ⟨h1, rfl⟩
    have hl : Datum.lt (Datum.plusJahre a n) (Datum.plusJahre a n) = false := by
      simp [Datum.lt]
    have hle : Datum.le (Datum.plusJahre a n) (Datum.plusJahre a n) = true := by
      simp [Datum.le]
    simp [h1, hl, hle]

/-- **Hilfssatz:** Liegt `b` mehr als `12 n` Monate nach `a` (gezählt mit `mindex`), so liegt `b` hinter dem Jahrestag. -/
theorem lt_jahrestag_von (n : Nat) (a b : Datum) (ha : a.gueltig = true) (hb1 : 1 ≤ b.monat) (hb2 : b.monat ≤ 12)
    (h : mindex a + 12 * n < mindex b) : Datum.lt (Datum.plusJahre a n) b = true := by
  have h1 := mindex_plusJahre a n ha
  have h2 := plusJahre_monat a n
  apply Datum.lt_of_monatsindex _ _ (by omega) hb1 hb2
  simp only [mindex] at h h1 ⊢
  omega

/-- **Hilfssatz:** Liegt `b` weniger als `12 n` Monate nach `a`, so liegt `b` vor dem Jahrestag. -/
theorem lt_von_jahrestag (n : Nat) (a b : Datum) (ha : a.gueltig = true) (hb2 : b.monat ≤ 12)
    (h : mindex b < mindex a + 12 * n) : Datum.lt b (Datum.plusJahre a n) = true := by
  have h1 := mindex_plusJahre a n ha
  have h2 := plusJahre_monat a n
  apply Datum.lt_of_monatsindex _ _ hb2 (by omega) (by omega)
  simp only [mindex] at h h1 ⊢
  omega

/-- Hilfssatz: Aus `le a b` folgt der Monatsindex von `a` ist nicht größer als der von `b`. -/
theorem le_mindex (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true) (h : Datum.le a b = true) :
    mindex a ≤ mindex b := by
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at ha hb
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h
  simp only [mindex]
  omega

/-- **Höchstens zwölf mal `n` Monate Abstand:** Liegt `b` in einer der beiden Lesarten innerhalb von `n` Jahren nach `a` (beide gültig), so ist der Monatsabstand höchstens `12 n`. -/
theorem binnen_monatsabstand (l : Lesart) (n : Nat) (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (h : binnen l n a b = true) : mindex b ≤ mindex a + 12 * n := by
  have hb' := hb
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hb'
  refine Nat.le_of_not_lt (fun hc => ?_)
  have hlt := lt_jahrestag_von n a b ha hb'.1.1.1 hb'.1.1.2 (by omega)
  have hnle := Datum.le_eq_false_of_lt b (Datum.plusJahre a n) hlt
  have hnlt : Datum.lt b (Datum.plusJahre a n) = false := Datum.lt_eq_false_of_le _ _ (lt_le _ _ hlt)
  cases l <;> simp [binnen, hnle, hnlt] at h

/-- **Das Monatsmodell irrt nur am Rand:** Liegt das zweite Delikt nicht vor dem ersten (`le a b`) und beträgt der Abstand nicht genau `12 n` Kalendermonate, so ist `binnenW` `ja`
    (Abstand kleiner) oder `nein` (Abstand größer), und das Monatsmodell (`monatsmodell`) sagt dasselbe. -/
theorem binnenW_monatsabstand (n : Nat) (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (hle : Datum.le a b = true) (hrand : mindex b ≠ mindex a + 12 * n) :
    binnenW n a b = (if mindex b < mindex a + 12 * n then ja else nein) ∧
    monatsmodell n a b = decide (mindex b < mindex a + 12 * n) := by
  have hb' := hb
  simp only [Datum.gueltig, Bool.and_eq_true, decide_eq_true_eq] at hb'
  have hm := le_mindex a b ha hb hle
  by_cases hk : mindex b < mindex a + 12 * n
  · have h := lt_von_jahrestag n a b ha hb'.1.1.2 hk
    refine ⟨?_, ?_⟩
    · simp [binnenW, binnen, hle, h, hk]
    · simp only [monatsmodell]
      simp [hk]
      omega
  · have hlt := lt_jahrestag_von n a b ha hb'.1.1.1 hb'.1.1.2 (by omega)
    have hnle := Datum.le_eq_false_of_lt b (Datum.plusJahre a n) hlt
    have hnlt : Datum.lt b (Datum.plusJahre a n) = false := Datum.lt_eq_false_of_le _ _ (lt_le _ _ hlt)
    refine ⟨?_, ?_⟩
    · simp [binnenW, binnen, hle, hnle, hnlt, hk]
    · simp only [monatsmodell]
      simp [hk]
      omega

/-- Hilfssatz: Eine Wertung `binnenW` ist nur dann nicht `nein`, wenn die weitere Lesart `bisJahrestag` bejaht. -/
theorem binnenW_ne_nein (n : Nat) (a b : Datum) (h : binnenW n a b ≠ nein) : binnen .bisJahrestag n a b = true := by
  unfold binnenW at h
  by_cases h1 : binnen .vorJahrestag n a b = true
  · exact binnen_vor_bis n a b h1
  · by_cases h2 : binnen .bisJahrestag n a b = true
    · exact h2
    · simp [h1, h2] at h

/-- Hilfssatz: Ein `und`, das nicht `nein` ist, hat zwei Glieder, die nicht `nein` sind. -/
theorem und_ne_nein (x y : Wertung) (h : und x y ≠ nein) : x ≠ nein ∧ y ≠ nein := by
  cases x <;> cases y <;> simp [und] at h ⊢

/-- § 7 Abs 3 Z 14 mit § 30a Abs 4, in Kalendertagen: Das zweite Delikt `b` liegt binnen zwei Jahren, das dritte `c` binnen drei Jahren nach dem ersten `a`, und `c` nicht vor `b`
    (Lesart des Moduls `FSG.Vormerksystem` für den Beginn des Zeitraums; der Randtag ist offen). -/
def z14W (a b c : Datum) : Wertung :=
  und (binnenW 2 a b) (und (binnenW 3 a c) (ofBool (Datum.le b c)))

/-- **Das Monatsmodell lässt jede Kalender-Möglichkeit zu:** Ist `z14W` nicht `nein` (also `ja` oder `offen`), so ist `dritteImFenster` des Monatsmodells für die Register `[a, b]` (als Monatsindizes) und das dritte Delikt
    `c` wahr (gültige Daten, `a` nicht nach `b`). Das Monatsmodell ist also nie strenger als der Kalender; es ist am Rand großzügiger (`monatsmodell_z14_zu_grosszuegig`). -/
theorem z14W_nicht_nein_dann_monatsmodell (a b c : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (hc : c.gueltig = true) (hab : Datum.le a b = true) (h : z14W a b c ≠ nein) :
    Vormerksystem.dritteImFenster { fruehere := [mindex a, mindex b] } (mindex c) = true := by
  unfold z14W at h
  obtain ⟨h1, h2⟩ := und_ne_nein _ _ h
  obtain ⟨h3, h4⟩ := und_ne_nein _ _ h2
  have e1 := binnen_monatsabstand _ _ a b ha hb (binnenW_ne_nein _ _ _ h1)
  have e2 := binnen_monatsabstand _ _ a c ha hc (binnenW_ne_nein _ _ _ h3)
  have hbc : Datum.le b c = true := by
    cases hh : Datum.le b c
    · simp [hh, ofBool] at h4
    · rfl
  have m1 := le_mindex a b ha hb hab
  have m2 := le_mindex b c hb hc hbc
  simp only [Vormerksystem.dritteImFenster, Vormerksystem.paare, List.map, List.append_nil, List.any_cons, List.any_nil,
    Bool.or_false, Bool.and_eq_true, decide_eq_true_eq, Nat.min_eq_left m1, Nat.max_eq_right m1]
  omega

/-- Umkehrung zu `z14W_nicht_nein_dann_monatsmodell`: Verneint das Monatsmodell, verneint auch der Kalender. -/
theorem monatsmodell_nein_dann_z14W_nein (a b c : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (hc : c.gueltig = true) (hab : Datum.le a b = true)
    (h : Vormerksystem.dritteImFenster { fruehere := [mindex a, mindex b] } (mindex c) = false) :
    z14W a b c = nein := by
  refine Classical.byContradiction (fun hne => ?_)
  have := z14W_nicht_nein_dann_monatsmodell a b c ha hb hc hab hne
  rw [h] at this
  exact Bool.false_ne_true this

/-! ## Beispiele an den Rändern -/

/-- Der Jahrestag ist offen, der Tag davor `ja`, der Tag danach `nein` (erstes Delikt 15. 1. 2027, zwei Jahre). -/
example :
    binnenW 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 14⟩ = ja ∧
    binnenW 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 15⟩ = offen ∧
    binnenW 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 16⟩ = nein := by
  decide

/-- Der 29. Februar: Der zweite Jahrestag von 29. 2. 2028 ist (Klemmregel) der 28. 2. 2030, auch das ist offen. Der 1. 3. 2030 ist dann `nein`. -/
example : binnenW 2 ⟨2028, 2, 29⟩ ⟨2030, 2, 28⟩ = offen ∧ binnenW 2 ⟨2028, 2, 29⟩ ⟨2030, 3, 1⟩ = nein := by decide

/-- **29. Februar, Klemmregel des Moduls** (eine Lesart, `plusJahre`): Der 1. 3. 2030 ist `nein`, und der zweite Jahrestag ist
    nicht der 1. März. Die andere Lesart (‚Rollung auf den 1. März‘) wird hier nicht gerechnet. Ebenso der dritte Jahrestag. -/
theorem klemmung_unterschied :
    binnenW 2 ⟨2028, 2, 29⟩ ⟨2030, 3, 1⟩ = nein ∧ Datum.plusJahre ⟨2028, 2, 29⟩ 2 ≠ ⟨2030, 3, 1⟩ ∧
    binnenW 3 ⟨2028, 2, 29⟩ ⟨2031, 2, 28⟩ = offen := by decide

/-- Das zweite Delikt vor dem ersten ist nie innerhalb des Zeitraums. -/
example : binnenW 2 ⟨2027, 1, 15⟩ ⟨2027, 1, 14⟩ = nein := by decide

/-- **Das Monatsmodell bejaht, was der Kalender verneint:** 15. 1. 2027 und 20. 1. 2029 liegen genau 24 Kalendermonate auseinander, aber der zweite Jahrestag des ersten Delikts
    (15. 1. 2029) ist schon vorbei: `binnenW` ist `nein`, `monatsmodell` `true`. -/
theorem monatsmodell_zu_grosszuegig :
    binnenW 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 20⟩ = nein ∧ monatsmodell 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 20⟩ = true := by
  decide

/-- Bei 24 Monaten Abstand kann der Kalender auch offen sein oder bejahen: 15. 1. 2027 / 15. 1. 2029 (Randtag, offen) und 15. 1. 2027 / 10. 1. 2029 (`ja`); das Monatsmodell bejaht in beiden Beispielen (allgemein gilt das für jeden Abstand von genau `12 n` Monaten bei `mindex a ≤ mindex b`, nach der Definition von `monatsmodell`, hier nicht eigens als Satz). -/
theorem monatsmodell_randtag_offen :
    binnenW 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 15⟩ = offen ∧ monatsmodell 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 15⟩ = true ∧
    binnenW 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 10⟩ = ja ∧ monatsmodell 2 ⟨2027, 1, 15⟩ ⟨2029, 1, 10⟩ = true := by
  decide

/-- Beispiel zu `binnenW_monatsabstand`: 23 Monate Abstand (15. 1. 2027, 20. 12. 2028) ist `ja`, 25 Monate (15. 1. 2027, 2. 2. 2029) ist `nein`; beide Male gleich im Monatsmodell. -/
example :
    binnenW 2 ⟨2027, 1, 15⟩ ⟨2028, 12, 20⟩ = ja ∧ monatsmodell 2 ⟨2027, 1, 15⟩ ⟨2028, 12, 20⟩ = true ∧
    binnenW 2 ⟨2027, 1, 15⟩ ⟨2029, 2, 2⟩ = nein ∧ monatsmodell 2 ⟨2027, 1, 15⟩ ⟨2029, 2, 2⟩ = false := by
  decide

/-- **Z 14: das Monatsmodell nimmt eine bestimmte Tatsache an, die der Kalender verneint:** Delikte am 15. 1. 2027, 1. 2. 2027 und 20. 1. 2030: Das dritte liegt 36 Monate nach dem ersten, aber
    hinter dessen drittem Jahrestag (15. 1. 2030). `z14W` ist `nein`, `dritteImFenster` `true`. -/
theorem monatsmodell_z14_zu_grosszuegig :
    z14W ⟨2027, 1, 15⟩ ⟨2027, 2, 1⟩ ⟨2030, 1, 20⟩ = nein ∧
    Vormerksystem.dritteImFenster { fruehere := [mindex ⟨2027, 1, 15⟩, mindex ⟨2027, 2, 1⟩] } (mindex ⟨2030, 1, 20⟩) = true := by
  decide

/-- Beispiel: Dritte Tat innerhalb der Frist: 15. 1. 2027, 1. 2. 2027, 10. 1. 2030 ist `ja`; am Jahrestag (15. 1. 2030) `offen`. Das zweite Delikt darf bis zu zwei Jahre nach dem ersten liegen
    (15. 1. 2027, 1. 6. 2028, 10. 1. 2030: `ja`; zweites erst am 1. 2. 2029: `nein`, weil es mehr als zwei Jahre nach dem ersten liegt), und das dritte nicht vor dem zweiten
    (15. 1. 2027, 1. 2. 2028, 1. 1. 2028: `nein`). -/
example :
    z14W ⟨2027, 1, 15⟩ ⟨2027, 2, 1⟩ ⟨2030, 1, 10⟩ = ja ∧
    z14W ⟨2027, 1, 15⟩ ⟨2027, 2, 1⟩ ⟨2030, 1, 15⟩ = offen ∧
    z14W ⟨2027, 1, 15⟩ ⟨2028, 6, 1⟩ ⟨2030, 1, 10⟩ = ja ∧
    z14W ⟨2027, 1, 15⟩ ⟨2029, 2, 1⟩ ⟨2030, 1, 10⟩ = nein ∧
    z14W ⟨2027, 1, 15⟩ ⟨2028, 2, 1⟩ ⟨2028, 1, 1⟩ = nein := by
  decide

end AustrianLawLean.FSG.VormerksystemFenster
