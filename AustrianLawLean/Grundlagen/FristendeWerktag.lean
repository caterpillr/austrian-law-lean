import AustrianLawLean.Grundlagen.Fristende

/-!
# Der nächste Werktag in jedem Jahr (§ 33 Abs 2 AVG, § 84 Abs 1 Z 5 StPO)

Zwei Bausteine für Fachmodule, die ein Fristende als Tageszahl rechnen: `werktagAvg` (§ 33 Abs 2 AVG: Samstag, Sonntag, gesetzlicher Feiertag,
Karfreitag, 24. Dezember) und `werktagStPO` (§ 84 Abs 1 Z 5 StPO: Samstag, Sonntag, gesetzlicher Feiertag, Karfreitag). Die Feiertage kommen für
jedes Jahr aus § 7 Abs 2 ARG (`Grundlagen.Fristende.argKalender`), nicht aus einer Liste für 2026 und 2027 (Issue #935, teilweise). Der Wortlaut
beider Vorschriften steht in `AVG.Fristen` und in `GRBG.Beschwerde`. Die Regel `zpo126` (§ 126 Abs 2 ZPO) nennt dieselben Tage wie § 84 Abs 1 Z 5
StPO und wird hier dafür verwendet.

## Befunde

* **2026 und 2027 ändert sich nichts** (`werktagAvg_wie_liste`, `werktagStPO_wie_liste`): Für jeden rechnerischen Endtag vom 1. Jänner 2026 bis zum
  31. Dezember 2027 liefern die Bausteine denselben Tag wie die Listenkalender.
* **Der 24. Dezember ist nach dem AVG erst seit 1. März 2013 frei** (`heiligabendAvgFreiAb`, `werktagAvg_heiligabend_stichtag`): § 82 Abs 20 Z 1 AVG
  setzt § 33 Abs 2 in der Fassung BGBl. I Nr. 33/2013 „mit Ablauf des Monats der Kundmachung“ in Kraft; das Bundesgesetzblatt erschien am
  13. Februar 2013. Davor nannte § 33 Abs 2 (`NOR40095824`) „Samstag, Sonntag, gesetzlichen Feiertag oder den Karfreitag“. Ein Fristende am 24. Dezember
  2012 bleibt dort, eines am 24. Dezember 2013 rückt. Maßgebend ist im Modell der Tag, der selbst geprüft wird (der rechnerische Endtag und jeder Tag, auf den
  verschoben wird): Die Regel sagt, ob eine Frist an ihm enden kann, und § 82 Abs 20 AVG nennt keine eigene Übergangsregel für laufende Fristen (Lesart).
* **Seit März 2013 wie `fristendeAvg33`** (`werktagAvg_wie_fristendeAvg33`).
* **Außerhalb dieser Jahre fehlen mit der Liste die Feiertage** (`liste_kennt_2028_nicht`): Der 1. Mai 2028, ein Montag, bliebe mit der Liste das
  Fristende. Auch für Fristen vor 2026 kennt die Liste keinen Feiertag; die Bausteine rechnen ihn mit (25. Dezember 2025).

## Nicht modelliert

* Hemmungen und Unterbrechungen von Fristen durch Sondergesetze (etwa die COVID-19-Gesetze des Frühjahres 2020).
* Änderungen des § 7 Abs 2 ARG über die Zeit: Der heutige Feiertagskatalog gilt für jedes Jahr.
* Fassungen vor `NOR40095824` (§ 33 Abs 2 AVG) und frühere Fassungen von § 84 Abs 1 Z 5 StPO: Außer beim 24. Dezember im AVG gilt der heutige
  Wortlaut im Modell für jedes Jahr, auch für Fristen vor den herangezogenen Fassungen.
* Dass das Ergebnis in jedem Jahr wirklich ein Werktag ist (dass es also nie 14 freie Tage in Folge gibt), ist nicht allgemein bewiesen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Nächster Werktag nach § 33 Abs 2 AVG und § 84 Abs 1 Z 5 StPO für jedes Jahr | `werktagAvg_wie_liste`, `werktagStPO_wie_liste`, `werktagAvg_heiligabend_stichtag`, `liste_kennt_2028_nicht`

namespace AustrianLawLean.Grundlagen.Fristende

open AustrianLawLean.AVG.Fristen (Tag wtNr maxVerschiebung tagNr)

/-- Ab diesem Tag ist der 24. Dezember nach § 33 Abs 2 AVG frei: Ablauf des Monats der Kundmachung von BGBl. I Nr. 33/2013 (13. 2. 2013),
    § 82 Abs 20 Z 1 AVG. -/
def heiligabendAvgFreiAb : Tag := tagNr 2013 3 1

/-- Freie Tage nach § 33 Abs 2 AVG in der Fassung am Tag `u`: davor ohne den 24. Dezember (dieselben Tage wie § 126 Abs 2 ZPO). -/
private def freiAvg (u : Tag) : Bool :=
  (if u < heiligabendAvgFreiAb then Regel.zpo126 else Regel.avg33).frei (argKalender .offen) true u

/-- § 33 Abs 2 AVG: der rechnerische Endtag `t` selbst, wenn er nicht frei ist, sonst der nächste Werktag; der 24. Dezember ist erst ab
    `heiligabendAvgFreiAb` frei. -/
def werktagAvg (t : Tag) : Tag := verschiebeP freiAvg maxVerschiebung t

/-- § 84 Abs 1 Z 5 StPO: wie `werktagAvg`, aber der 24. Dezember ist kein freier Tag. -/
def werktagStPO (t : Tag) : Tag := Regel.zpo126.verschiebe (argKalender .offen) true t

/-- Das Ende liegt nie vor dem rechnerischen Endtag. -/
theorem werktagAvg_nie_frueher (t : Tag) : t ≤ werktagAvg t := verschiebeP_nie_frueher _ _ _

/-- Das Ende liegt nie vor dem rechnerischen Endtag. -/
theorem werktagStPO_nie_frueher (t : Tag) : t ≤ werktagStPO t := verschiebe_nie_frueher _ _ _ _

/-- Ein späterer rechnerischer Endtag führt nie zu einem früheren Fristende. -/
theorem werktagAvg_mono (a b : Tag) (h : a ≤ b) : werktagAvg a ≤ werktagAvg b := verschiebeP_mono _ _ a b h

/-- Ein späterer rechnerischer Endtag führt nie zu einem früheren Fristende. -/
theorem werktagStPO_mono (a b : Tag) (h : a ≤ b) : werktagStPO a ≤ werktagStPO b := verschiebeP_mono _ _ a b h

example : tagNr 2028 5 1 ≤ werktagAvg (tagNr 2028 5 1) ∧ werktagStPO (tagNr 2028 4 30) ≤ werktagStPO (tagNr 2028 5 1) :=
  ⟨werktagAvg_nie_frueher _, werktagStPO_mono _ _ (by decide)⟩

/-! ## Gleichheit mit `fristendeAvg33` -/

private theorem verschiebeP_gleich_ab (fr1 fr2 : Tag → Bool) (a : Nat) (h : ∀ t, a ≤ t → fr1 t = fr2 t) :
    ∀ (n t : Nat), a ≤ t → verschiebeP fr1 n t = verschiebeP fr2 n t := by
  intro n
  induction n with
  | zero => intro t _; rfl
  | succ n ih => intro t ht; simp only [verschiebeP, h t ht, ih (t + 1) (by omega)]

private theorem werktagAvg_ab_stichtag (t : Tag) (h : heiligabendAvgFreiAb ≤ t) :
    werktagAvg t = Regel.avg33.verschiebe (argKalender .offen) true t :=
  verschiebeP_gleich_ab freiAvg _ heiligabendAvgFreiAb
    (fun u hu => by simp only [freiAvg, Nat.not_lt.mpr hu, ↓reduceIte]) _ t h

/-- **Seit dem 1. März 2013 dieselbe Rechnung wie `fristendeAvg33`** (dort auf `Datum`, hier auf `Tag`). Für frühere Endtage kann `fristendeAvg33`
    abweichen: Es zählt den 24. Dezember in jedem Jahr als frei. -/
theorem werktagAvg_wie_fristendeAvg33 (d : Datum) (h : heiligabendAvgFreiAb ≤ d.toTag) :
    werktagAvg d.toTag = (fristendeAvg33 d).toTag := by
  rw [werktagAvg_ab_stichtag _ h, fristendeAvg33, Datum.toTag_ofTag]

/-- **Der Stichtag des 24. Dezember:** 2012 bleibt ein Fristende am Montag, 24. Dezember, stehen, auch eines am Samstag, 22. Dezember, endet dort;
    2013 rückt der Dienstag, 24. Dezember, auf Freitag, 27. Dezember. -/
theorem werktagAvg_heiligabend_stichtag :
    werktagAvg (tagNr 2012 12 24) = tagNr 2012 12 24 ∧ werktagAvg (tagNr 2012 12 22) = tagNr 2012 12 24 ∧
    werktagAvg (tagNr 2013 12 24) = tagNr 2013 12 27 ∧
    (fristendeAvg33 ⟨2012, 12, 24⟩).toTag = tagNr 2012 12 27 := by
  decide

/-! ## Gleichheit mit den Listenkalendern 2026 und 2027 -/

private theorem verschiebe_liste (k : AVG.Fristen.Kalender) : ∀ (n t : Nat),
    AVG.Fristen.verschiebe k n t = verschiebeP (AVG.Fristen.frei k) n t := by
  intro n
  induction n with
  | zero => intro t; rfl
  | succ n ih => intro t; simp only [AVG.Fristen.verschiebe, verschiebeP, ih]

private theorem verschiebeP_gleich_bis (fr1 fr2 : Tag → Bool) (a b : Nat)
    (h : ∀ t, a ≤ t → t ≤ b → fr1 t = fr2 t) (hb1 : fr1 b = false) :
    ∀ (n t : Nat), a ≤ t → t ≤ b → verschiebeP fr1 n t = verschiebeP fr2 n t := by
  intro n
  induction n with
  | zero => intro t _ _; rfl
  | succ n ih =>
    intro t ha hb
    have e := h t ha hb
    cases hf : fr1 t with
    | false => simp [verschiebeP, hf, ← e]
    | true =>
      have hne : t ≠ b := fun heq => by rw [heq, hb1] at hf; exact Bool.noConfusion hf
      have := ih (t + 1) (by omega) (by omega)
      simp [verschiebeP, hf, ← e, this]

private theorem jahr_2026_2027 (t : Nat) (h1 : tagNr 2026 1 1 ≤ t) (h2 : t ≤ tagNr 2027 12 31) :
    (Datum.ofTag t).jahr = 2026 ∨ (Datum.ofTag t).jahr = 2027 := by
  have h26 : tagNr 2026 1 1 = Datum.tageVorJahr 2026 := by decide
  have h28 : tagNr 2027 12 31 + 1 = Datum.tageVorJahr 2028 := by decide
  have ht1 : Datum.tageVorJahr 2026 ≤ t := by rw [← h26]; exact h1
  have ht2 : t < Datum.tageVorJahr 2028 := by rw [← h28]; exact Nat.lt_succ_of_le h2
  obtain ⟨hj2000, hlo, hhi⟩ := Datum.ofTagJahr_spec t
  have e : (Datum.ofTag t).jahr = Datum.ofTagJahr t := rfl
  rw [e]
  have h_lower : 2026 ≤ Datum.ofTagJahr t := by
    apply Classical.byContradiction
    intro h
    have := Datum.tageVorJahr_mono (a := Datum.ofTagJahr t + 1) (b := 2026) (by omega) (by omega)
    omega
  have h_upper : Datum.ofTagJahr t < 2028 := by
    apply Classical.byContradiction
    intro h
    have := Datum.tageVorJahr_mono (a := 2028) (b := Datum.ofTagJahr t) (by omega) (by omega)
    omega
  omega

/-- Karfreitag und 24. Dezember der beiden Jahre stehen in der Liste. -/
private theorem sondertag_in_liste (t : Tag) (h1 : tagNr 2026 1 1 ≤ t) (h2 : t ≤ tagNr 2027 12 31)
    (h : istKarfreitag t = true ∨ istHeiligerAbend t = true) : AVG.Fristen.kalender2026.freieTage.contains t = true := by
  have hj := jahr_2026_2027 t h1 h2
  cases h with
  | inl h =>
    have e : t + 2 = ARG.Feiertage.osterTag (Datum.ofTag t).jahr := by simpa [istKarfreitag] using h
    cases hj with
    | inl hj =>
      rw [hj] at e
      have : ARG.Feiertage.osterTag 2026 = tagNr 2026 4 3 + 2 := by decide
      have et : t = tagNr 2026 4 3 := Nat.add_right_cancel (e.trans this)
      rw [et]; decide
    | inr hj =>
      rw [hj] at e
      have : ARG.Feiertage.osterTag 2027 = tagNr 2027 3 26 + 2 := by decide
      have et : t = tagNr 2027 3 26 := Nat.add_right_cancel (e.trans this)
      rw [et]; decide
  | inr h =>
    have e : (Datum.ofTag t).monat = 12 ∧ (Datum.ofTag t).tag = 24 := by simpa [istHeiligerAbend] using h
    have et : t = Datum.toTag (Datum.ofTag t) := (Datum.toTag_ofTag t).symm
    have ed : Datum.ofTag t = ⟨(Datum.ofTag t).jahr, 12, 24⟩ := by rw [← e.1, ← e.2]
    rw [ed] at et
    cases hj with
    | inl hj => rw [hj] at et; rw [et]; decide
    | inr hj => rw [hj] at et; rw [et]; decide

private theorem frei_liste_avg (t : Tag) (h1 : tagNr 2026 1 1 ≤ t) (h2 : t ≤ tagNr 2027 12 31) :
    AVG.Fristen.frei AVG.Fristen.kalender2026 t = Regel.avg33.frei (kalender2026Mit .offen) true t := by
  have hs := sondertag_in_liste t h1 h2
  simp only [AVG.Fristen.frei, Regel.frei, kalender2026Mit, Bool.or_false]
  cases hk : istKarfreitag t <;> cases hh : istHeiligerAbend t <;> simp_all

private theorem avg_ohne_wertung (k : Fristkalender) (t : Tag) : Regel.avg33.verschiebe k false t = Regel.avg33.verschiebe k true t := rfl

private theorem zpo_ohne_wertung (k : Fristkalender) (t : Tag) : Regel.zpo126.verschiebe k false t = Regel.zpo126.verschiebe k true t := rfl

private theorem verschiebe_aus_ende (r : Regel) (t : Tag) (hr : ∀ k : Fristkalender, r.verschiebe k false t = r.verschiebe k true t)
    (h1 : tagNr 2026 1 1 ≤ t) (h2 : t ≤ tagNr 2027 12 31) :
    r.verschiebe (kalender2026Mit .offen) true t = r.verschiebe (argKalender .offen) true t := by
  have h := ende_kalender2026_eq_argKalender r .offen t h1 h2
  rw [ende_offen r _ t rfl, ende_offen r _ t rfl, hr, hr] at h
  simpa [Ende.aus] using h

/-- **§ 33 Abs 2 AVG, 2026 und 2027:** `werktagAvg` liefert für jeden rechnerischen Endtag dieser Jahre denselben Tag wie
    `AVG.Fristen.verschiebe` mit der Liste `kalender2026`. -/
theorem werktagAvg_wie_liste (t : Tag) (h1 : tagNr 2026 1 1 ≤ t) (h2 : t ≤ tagNr 2027 12 31) :
    werktagAvg t = AVG.Fristen.verschiebe AVG.Fristen.kalender2026 maxVerschiebung t := by
  have hA := verschiebe_aus_ende .avg33 t (fun k => avg_ohne_wertung k t) h1 h2
  have hs : heiligabendAvgFreiAb ≤ t := Nat.le_trans (by decide : heiligabendAvgFreiAb ≤ tagNr 2026 1 1) h1
  rw [werktagAvg_ab_stichtag t hs, ← hA, verschiebe_liste]
  exact (verschiebeP_gleich_bis _ _ (tagNr 2026 1 1) (tagNr 2027 12 31) (fun u a b => frei_liste_avg u a b)
    (by decide) _ t h1 h2).symm

example : werktagAvg (tagNr 2026 12 24) = AVG.Fristen.verschiebe AVG.Fristen.kalender2026 maxVerschiebung (tagNr 2026 12 24) :=
  werktagAvg_wie_liste _ (by decide) (by decide)

/-- Die Liste für die StPO: `kalender2026` ohne die beiden 24. Dezember. -/
private def listeStPO : AVG.Fristen.Kalender where
  freieTage := AVG.Fristen.kalender2026.freieTage.filter (fun t => t != tagNr 2026 12 24 && t != tagNr 2027 12 24)

private theorem heilig_gdw (t : Tag) (h1 : tagNr 2026 1 1 ≤ t) (h2 : t ≤ tagNr 2027 12 31) :
    (t != tagNr 2026 12 24 && t != tagNr 2027 12 24) = !istHeiligerAbend t := by
  cases hh : istHeiligerAbend t with
  | false =>
    have a : t ≠ tagNr 2026 12 24 := fun e => by
      rw [e] at hh; exact absurd hh (by decide)
    have b : t ≠ tagNr 2027 12 24 := fun e => by
      rw [e] at hh; exact absurd hh (by decide)
    simp [a, b]
  | true =>
    have e : (Datum.ofTag t).monat = 12 ∧ (Datum.ofTag t).tag = 24 := by simpa [istHeiligerAbend] using hh
    have et : t = Datum.toTag (Datum.ofTag t) := (Datum.toTag_ofTag t).symm
    have ed : Datum.ofTag t = ⟨(Datum.ofTag t).jahr, 12, 24⟩ := by rw [← e.1, ← e.2]
    rw [ed] at et
    cases jahr_2026_2027 t h1 h2 with
    | inl hj =>
      rw [hj] at et
      have : t = tagNr 2026 12 24 := et
      simp [this]
    | inr hj =>
      rw [hj] at et
      have : t = tagNr 2027 12 24 := et
      simp [this]

private theorem karfreitag_nicht_heilig (t : Tag) (h1 : tagNr 2026 1 1 ≤ t) (h2 : t ≤ tagNr 2027 12 31)
    (h : istKarfreitag t = true) : istHeiligerAbend t = false := by
  have e : t + 2 = ARG.Feiertage.osterTag (Datum.ofTag t).jahr := by simpa [istKarfreitag] using h
  cases jahr_2026_2027 t h1 h2 with
  | inl hj =>
    rw [hj] at e
    have : ARG.Feiertage.osterTag 2026 = tagNr 2026 4 3 + 2 := by decide
    have et : t = tagNr 2026 4 3 := Nat.add_right_cancel (e.trans this)
    rw [et]; decide
  | inr hj =>
    rw [hj] at e
    have : ARG.Feiertage.osterTag 2027 = tagNr 2027 3 26 + 2 := by decide
    have et : t = tagNr 2027 3 26 := Nat.add_right_cancel (e.trans this)
    rw [et]; decide

private theorem frei_liste_stpo (t : Tag) (h1 : tagNr 2026 1 1 ≤ t) (h2 : t ≤ tagNr 2027 12 31) :
    AVG.Fristen.frei listeStPO t = Regel.zpo126.frei (kalender2026Mit .offen) true t := by
  have hs := sondertag_in_liste t h1 h2
  have hc : listeStPO.freieTage.contains t =
      (AVG.Fristen.kalender2026.freieTage.contains t && !istHeiligerAbend t) := by
    rw [← heilig_gdw t h1 h2, Bool.eq_iff_iff]
    simp only [listeStPO, List.contains_iff_mem, List.mem_filter, Bool.and_eq_true]
  simp only [AVG.Fristen.frei, Regel.frei, kalender2026Mit, hc]
  cases hk : istKarfreitag t
  · simp
  · have a := hs (Or.inl hk)
    have b := karfreitag_nicht_heilig t h1 h2 hk
    rw [a, b]; simp

/-- **§ 84 Abs 1 Z 5 StPO, 2026 und 2027:** `werktagStPO` liefert für jeden rechnerischen Endtag dieser Jahre denselben Tag wie
    `AVG.Fristen.verschiebe` mit der Liste `kalender2026` ohne die beiden 24. Dezember. -/
theorem werktagStPO_wie_liste (t : Tag) (h1 : tagNr 2026 1 1 ≤ t) (h2 : t ≤ tagNr 2027 12 31) :
    werktagStPO t = AVG.Fristen.verschiebe
      { freieTage := AVG.Fristen.kalender2026.freieTage.filter (fun u => u != tagNr 2026 12 24 && u != tagNr 2027 12 24) }
      maxVerschiebung t := by
  have hA := verschiebe_aus_ende .zpo126 t (fun k => zpo_ohne_wertung k t) h1 h2
  rw [werktagStPO, ← hA, verschiebe_liste]
  exact (verschiebeP_gleich_bis (AVG.Fristen.frei listeStPO) _ (tagNr 2026 1 1) (tagNr 2027 12 31)
    (fun u a b => frei_liste_stpo u a b) (by decide) _ t h1 h2).symm

example : werktagStPO (tagNr 2026 12 24) = AVG.Fristen.verschiebe
    { freieTage := AVG.Fristen.kalender2026.freieTage.filter (fun u => u != tagNr 2026 12 24 && u != tagNr 2027 12 24) }
    maxVerschiebung (tagNr 2026 12 24) :=
  werktagStPO_wie_liste _ (by decide) (by decide)

/-- **Die Grenze der Liste:** Der 1. Mai 2028 ist ein Montag und Feiertag. Mit der Liste `kalender2026` bliebe er das Fristende,
    mit den Bausteinen rückt es auf den 2. Mai. Der 24. Dezember 2029, ein Montag, ist nach dem AVG frei, nach der StPO nicht. -/
theorem liste_kennt_2028_nicht :
    AVG.Fristen.verschiebe AVG.Fristen.kalender2026 maxVerschiebung (tagNr 2028 5 1) = tagNr 2028 5 1 ∧
    werktagAvg (tagNr 2028 5 1) = tagNr 2028 5 2 ∧ werktagStPO (tagNr 2028 5 1) = tagNr 2028 5 2 ∧
    werktagAvg (tagNr 2029 12 24) = tagNr 2029 12 27 ∧ werktagStPO (tagNr 2029 12 24) = tagNr 2029 12 24 ∧
    AVG.Fristen.verschiebe AVG.Fristen.kalender2026 maxVerschiebung (tagNr 2025 12 25) = tagNr 2025 12 25 ∧
    werktagAvg (tagNr 2025 12 25) = tagNr 2025 12 29 := by
  decide

end AustrianLawLean.Grundlagen.Fristende
