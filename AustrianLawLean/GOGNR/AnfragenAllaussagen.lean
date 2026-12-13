import AustrianLawLean.GOGNR.Anfragen

/-!
# Allaussagen zu Anfragen, Dringlicher Anfrage und Aktueller Stunde (Ergänzung zu `GOGNR/Anfragen.lean`)

Fassung: wie `GOGNR/Anfragen.lean` (RIS, Fassung vom 9. Dezember 2026, Geschäftsordnungsgesetz 1975, Gesetzesnummer 10000576;
§ 91 `NOR40166736`, § 92 `NOR12015940`, § 93 `NOR12015941`, § 97a `NOR12014663`). Dieses Modul fügt **nur Sätze** hinzu und ändert
keine Definition. Die Sätze in `GOGNR/Anfragen.lean` prüfen einzelne Werte (`decide`); hier stehen Aussagen **für alle Eingaben**,
wo nichts anderes dabeisteht. Wortlaut und Zitate stehen im Kopf von `GOGNR/Anfragen.lean`.

## Was bewiesen ist (jeweils mit `∀`; die Sätze haben Beispiele mit Daten oder Zahlen, reine Auflösungen von Definitionen sind als „ausgewiesen“ gekennzeichnet)

* **Fristende der Anfrage (§ 91 Abs 4):** `rechtzeitig` ist genau der Vergleich mit dem Fristende (`rechtzeitig_gdw`), ist für jeden
  Übergabetag am Fristende wahr und am Tag danach falsch (`beantwortung_letzter_tag`, ohne Voraussetzung an das Datum) und
  ist monoton in der Antwort: wer früher antwortet als eine rechtzeitige Antwort, ist ebenfalls rechtzeitig (`rechtzeitig_frueher`).
* **Debatte über die Beantwortung (§ 92 Abs 1, 2):** ohne fünf Verlangende oder bei schon verbrauchtem Verlangen des Klubs in der
  Sitzungswoche nie zulässig (`debatte_ohne_fuenf`, `debatte_klub_verbraucht`); der letzte zulässige Tag ist der Tag gleicher
  Benennung zwei Monate nach dem Einlangen, der Tag danach nicht mehr (`debatte_letzter_tag`); ein früheres Verlangen bleibt zulässig
  (`debatte_frueher`).
* **Dringliche Anfrage (§ 93 Abs 1 bis 3):** welcher Weg offen ist, entscheidet genau eine Bedingung (eine Konjunktion) je Weg
  (`weg_beschluss_gdw`, `weg_verlangen_gdw`, `weg_klub_gdw`), jeder Weg ist höchstens einmal genannt (`wege_ohne_doppelte`).
* **Zeitfenster der Begründung (§ 93 Abs 1):** `begruendungMoeglich` ist genau „frühestens drei Stunden nach Eingang, spätestens
  15 Uhr“ (`begruendung_gdw`); das Fenster ist genau dann nicht leer, wenn der Eingang höchstens um 12:00 Uhr liegt
  (`begruendung_fenster_gdw`), und es schrumpft mit späterem Eingang (`begruendung_spaeter_eingang`). Das ist die Lesart des Moduls
  `Anfragen` (beide Grenzen gelten zugleich), keine Aussage über das Gesetz darüber hinaus.
* **Redezeit (§ 93 Abs 5):** `redezeitZulaessig` ist genau „jeder höchstens zehn, zusammen höchstens 25 Minuten“
  (`redezeit_gdw`); mit einem Redner weniger bleibt sie zulässig (`redezeit_weniger_redner`); drei Redner mit je zehn Minuten
  sind nie zulässig, wer sonst noch spricht (`redezeit_drei_zehner`).
* **Aktuelle Stunde (§ 97a Abs 1):** je mehr Feiertage, desto weniger gezählte Zeit: Was bei einer Feiertagsmenge rechtzeitig
  verlangt ist, ist es auch bei jeder kleineren (`aktuelle_stunde_weniger_feiertage`); sind alle Tage Feiertage, ist nie ein Verlangen
  rechtzeitig (`aktuelle_stunde_nie_ohne_zaehltage`); ein Verlangen am Tag des Beginns genügt nie (`aktuelle_stunde_gleicher_tag`).

**Lesarten und Grenzen dieser Sätze:** Die Fristenrechnung folgt der Klemmregel (`Grundlagen.Datum.plusMonate`, Lesart; das GOG-NR
enthält keine eigene Fristenregel). Die Hemmung nach § 107 ist bei § 91 und § 92 hier nicht angewandt. „Ohne Voraussetzung an das
Datum“ heißt: auch für ungültige Daten und Antworten vor der Übergabe, wo `rechtzeitig` trivial wahr ist. `debatteUeberBeantwortung`
prüft nur die Obergrenze (zwei Monate nach dem Einlangen), keine Untergrenze (Verlangen vor dem Einlangen); `debatte_frueher` ist
deshalb nur eine Aussage über die Obergrenze. Der Beschluss nach § 93 Abs 3 ist im Modul `Anfragen` eine Lesart (Antrag von fünf
Abgeordneten stets möglich), der Wortlaut von Abs 3 steht dort nicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GOGNR.Anfragen

open Grundlagen

/-! ## Hilfssätze zur Ordnung der Daten -/

/-- `Datum.le` ist reflexiv (für jedes Datum, auch ein ungültiges). -/
theorem le_refl' (d : Datum) : Datum.le d d = true := by
  simp [Datum.le]

/-- `Datum.le` ist transitiv (für jede drei Daten, aus der lexikographischen Definition). -/
theorem le_trans' (a b c : Datum) (h1 : Datum.le a b = true) (h2 : Datum.le b c = true) : Datum.le a c = true := by
  simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h1 h2 ⊢
  omega

/-- Der Folgetag liegt nie vor oder auf dem Tag selbst (ohne Voraussetzung an das Datum). -/
theorem le_folgetag_falsch (d : Datum) : Datum.le (Datum.folgetag d) d = false := by
  unfold Datum.folgetag
  split <;> try split
  all_goals simp [Datum.le]
  all_goals omega

/-! ## § 91: Unterschriften und Frist -/

/-- Die Prüfung der Unterschriften ist genau „mindestens fünf“ (nur Auflösung der Definition, ausgewiesen). -/
theorem anfrage_gdw (n : Nat) : anfrageGueltig n = true ↔ 5 ≤ n := by
  unfold anfrageGueltig unterschriften
  exact decide_eq_true_iff

/-- Mehr Unterschriften schaden nie. -/
theorem anfrage_mehr (n m : Nat) (h : n ≤ m) (hn : anfrageGueltig n = true) : anfrageGueltig m = true := by
  rw [anfrage_gdw] at *
  omega

example : anfrageGueltig 5 = true ∧ anfrageGueltig 183 = true := by decide

/-- `rechtzeitig` ist genau der Vergleich der Antwort mit dem Fristende (nur Auflösung der Definition, ausgewiesen). -/
theorem rechtzeitig_gdw (uebergabe antwort : Datum) :
    rechtzeitig uebergabe antwort = true ↔ Datum.le antwort (Datum.plusMonate uebergabe 2) = true := by
  rfl

/-- Wer früher antwortet als eine rechtzeitige Antwort, ist ebenfalls rechtzeitig. -/
theorem rechtzeitig_frueher (uebergabe a b : Datum) (hab : Datum.le a b = true)
    (hb : rechtzeitig uebergabe b = true) : rechtzeitig uebergabe a = true :=
  le_trans' a b _ hab hb

/-- Am Fristende (zwei Monate nach der Übergabe, Klemmregel) ist die Antwort für jeden Übergabetag rechtzeitig, am Tag danach
    für jeden Übergabetag verspätet. -/
theorem beantwortung_letzter_tag (uebergabe : Datum) :
    rechtzeitig uebergabe (beantwortungSpaetestens uebergabe) = true ∧
    rechtzeitig uebergabe (Datum.folgetag (beantwortungSpaetestens uebergabe)) = false := by
  refine ⟨le_refl' _, ?_⟩
  exact le_folgetag_falsch _

/-- Beispiele zu `rechtzeitig_frueher` und `beantwortung_letzter_tag`: Übergabe am 30. November 2026: Fristende 30. Jänner 2027,
    Antwort am 15. Jänner rechtzeitig, am 31. Jänner nicht. -/
example :
    beantwortungSpaetestens ⟨2026, 11, 30⟩ = ⟨2027, 1, 30⟩ ∧
    rechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 1, 15⟩ = true ∧ rechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 1, 30⟩ = true ∧
    rechtzeitig ⟨2026, 11, 30⟩ ⟨2027, 1, 31⟩ = false := by decide

/-! ## § 92: Debatte über die Beantwortung -/

/-- Ohne fünf Verlangende ist das Verlangen nie zulässig, wann auch immer es gestellt wird. -/
theorem debatte_ohne_fuenf (v k : Nat) (e h : Datum) (hv : v < 5) :
    debatteUeberBeantwortung v k e h = false := by
  have : anfrageGueltig v = false := by
    cases hg : anfrageGueltig v
    · rfl
    · rw [anfrage_gdw] at hg; omega
  simp [debatteUeberBeantwortung, this]

/-- Beispiel: Vier Verlangende am letzten zulässigen Tag: nicht zulässig. -/
example : debatteUeberBeantwortung 4 0 ⟨2026, 12, 30⟩ ⟨2027, 2, 28⟩ = false := by decide

/-- Hat der Klub in der Sitzungswoche schon ein Verlangen eingebracht, ist ein weiteres nie zulässig. -/
theorem debatte_klub_verbraucht (v k : Nat) (e h : Datum) (hk : 1 ≤ k) :
    debatteUeberBeantwortung v k e h = false := by
  have : decide (k = 0) = false := by simp; omega
  simp [debatteUeberBeantwortung, this]

/-- Ein früheres Verlangen bleibt zulässig, wenn (nur Obergrenze: `debatteUeberBeantwortung` kennt keine Untergrenze, siehe Kopf) das spätere zulässig war (bei gleichen übrigen Angaben). -/
theorem debatte_frueher (v k : Nat) (e h h' : Datum) (hh : Datum.le h h' = true)
    (hz : debatteUeberBeantwortung v k e h' = true) : debatteUeberBeantwortung v k e h = true := by
  simp only [debatteUeberBeantwortung, Bool.and_eq_true] at hz ⊢
  exact ⟨hz.1, le_trans' _ _ _ hh hz.2⟩

/-- Der letzte zulässige Tag ist für jedes Einlangen der Tag, der zwei Monate danach (Klemmregel) endet; der Tag danach ist
    verspätet (bei fünf Verlangenden und unverbrauchtem Verlangen des Klubs). -/
theorem debatte_letzter_tag (e : Datum) :
    debatteUeberBeantwortung 5 0 e (Datum.plusMonate e 2) = true ∧
    debatteUeberBeantwortung 5 0 e (Datum.folgetag (Datum.plusMonate e 2)) = false := by
  refine ⟨?_, ?_⟩
  · simp [debatteUeberBeantwortung, anfrageGueltig, unterschriften, le_refl']
  · have := le_folgetag_falsch (Datum.plusMonate e 2)
    simp [debatteUeberBeantwortung, this]

/-- Beispiel: Einlangen am 30. Dezember 2026: das letzte zulässige Verlangen ist am 28. Februar 2027, am 1. März ist es zu spät. -/
example :
    debatteUeberBeantwortung 5 0 ⟨2026, 12, 30⟩ ⟨2027, 2, 28⟩ = true ∧
    debatteUeberBeantwortung 5 0 ⟨2026, 12, 30⟩ ⟨2027, 3, 1⟩ = false := by decide

/-! ## § 93: Dringliche Anfrage -/

/-- Der Beschluss nach Abs 3 ist genau dann ein Weg, wenn mindestens fünf Abgeordnete unterzeichnen (unabhängig von allem anderen). -/
theorem weg_beschluss_gdw (u : Nat) (e k : Bool) (b : Nat) :
    Weg.beschluss ∈ dringlicheWeg u e k b ↔ 5 ≤ u := by
  unfold dringlicheWeg unterschriften
  by_cases h : u < 5 <;> cases e <;> cases k <;> simp [h] <;> omega

/-- Das Verlangen nach Abs 1 ist genau dann ein Weg, wenn mindestens fünf unterzeichnen und keiner im Jahr schon unterzeichnet hat. -/
theorem weg_verlangen_gdw (u : Nat) (e k : Bool) (b : Nat) :
    Weg.verlangen ∈ dringlicheWeg u e k b ↔ 5 ≤ u ∧ e = true := by
  unfold dringlicheWeg unterschriften
  by_cases h : u < 5 <;> cases e <;> cases k <;> simp [h] <;> omega

/-- Das Klubkontingent nach Abs 2 ist genau dann ein Weg, wenn mindestens fünf unterzeichnen, alle demselben Klub angehören und
    der Klub im Jahr noch keine vier Verlangen hatte. -/
theorem weg_klub_gdw (u : Nat) (e k : Bool) (b : Nat) :
    Weg.klubKontingent ∈ dringlicheWeg u e k b ↔ 5 ≤ u ∧ k = true ∧ b < 4 := by
  unfold dringlicheWeg unterschriften klubKontingent
  by_cases h : u < 5 <;> by_cases hb : b < 4 <;> cases e <;> cases k <;> simp [h, hb] <;> omega

/-- Kein Weg kommt zweimal vor (die Liste hat keine Doppelten). -/
theorem wege_ohne_doppelte (u : Nat) (e k : Bool) (b : Nat) : (dringlicheWeg u e k b).Nodup := by
  unfold dringlicheWeg
  by_cases h : u < unterschriften
  · simp [h]
  · cases e <;> cases k <;> by_cases hb : b < klubKontingent <;> simp [h, hb]

/-- Beispiel: Fünf Abgeordnete eines Klubs, keiner hat im Jahr unterzeichnet, der Klub hat drei Verlangen nach Abs 2 gebraucht:
    alle drei Wege; beim vierten Klubverlangen bleibt Abs 2 aus (`b = 4`). -/
example :
    Weg.klubKontingent ∈ dringlicheWeg 5 true true 3 ∧ Weg.klubKontingent ∉ dringlicheWeg 5 true true 4 ∧
    Weg.verlangen ∈ dringlicheWeg 5 true false 0 ∧ Weg.verlangen ∉ dringlicheWeg 5 false true 0 := by decide

/-- `begruendungMoeglich` ist genau „frühestens drei Stunden (180 Minuten) nach Eingang, spätestens 15 Uhr (900 Minuten)“. -/
theorem begruendung_gdw (eingang beginn : Nat) :
    begruendungMoeglich eingang beginn = true ↔ eingang + 180 ≤ beginn ∧ beginn ≤ 900 := by
  simp [begruendungMoeglich]

/-- Das Fenster der Begründung ist genau dann nicht leer, wenn der Eingang in die Tagesordnung spätestens um 12:00 Uhr (720
    Minuten) liegt; Lesart des Moduls `Anfragen` (beide Grenzen zugleich). -/
theorem begruendung_fenster_gdw (eingang : Nat) :
    (∃ beginn, begruendungMoeglich eingang beginn = true) ↔ eingang ≤ 720 := by
  constructor
  · rintro ⟨b, hb⟩
    rw [begruendung_gdw] at hb
    omega
  · intro h
    exact ⟨900, (begruendung_gdw _ _).2 ⟨by omega, by omega⟩⟩

/-- Ein späterer Eingang schrumpft das Fenster: Was bei dem späteren Eingang möglich ist, ist es auch bei dem früheren. -/
theorem begruendung_spaeter_eingang (e e' b : Nat) (h : e ≤ e') (hb : begruendungMoeglich e' b = true) :
    begruendungMoeglich e b = true := by
  rw [begruendung_gdw] at *
  omega

/-- Beispiel: Eingang um 11:59 Uhr (719): die Begründung ist von 14:59 Uhr bis 15:00 Uhr möglich, um 15:01 Uhr nicht; bei Eingang um
    12:01 Uhr (721) zu keiner Zeit. -/
example :
    begruendungMoeglich 719 899 = true ∧ begruendungMoeglich 719 900 = true ∧ begruendungMoeglich 719 901 = false ∧
    begruendungMoeglich 720 900 = true ∧ begruendungMoeglich 720 901 = false ∧
    begruendungMoeglich 721 901 = false ∧ begruendungMoeglich 721 900 = false := by decide

/-- Eine Hilfsgleichung: die Summe mit Anfangswert ist der Anfangswert plus die Summe. -/
theorem foldl_add_anfang (l : List Nat) (a : Nat) : l.foldl (· + ·) a = a + l.foldl (· + ·) 0 := by
  induction l generalizing a with
  | nil => simp
  | cons x xs ih => simp only [List.foldl_cons, Nat.zero_add]; rw [ih (a + x), ih x]; omega

/-- Die Redezeit ist genau dann zulässig, wenn jeder Redner höchstens zehn Minuten spricht und die Summe höchstens 25 beträgt
    (nur Auflösung der Definition, ausgewiesen). -/
theorem redezeit_gdw (r : List Nat) :
    redezeitZulaessig r = true ↔ (∀ x ∈ r, x ≤ 10) ∧ r.foldl (· + ·) 0 ≤ 25 := by
  simp [redezeitZulaessig]

/-- Ein Redner weniger: die Redezeit bleibt zulässig. -/
theorem redezeit_weniger_redner (x : Nat) (r : List Nat) (h : redezeitZulaessig (x :: r) = true) :
    redezeitZulaessig r = true := by
  rw [redezeit_gdw] at *
  obtain ⟨h1, h2⟩ := h
  refine ⟨fun y hy => h1 y (List.mem_cons_of_mem _ hy), ?_⟩
  simp only [List.foldl_cons, Nat.zero_add] at h2
  rw [foldl_add_anfang] at h2
  omega

/-- Drei Redner mit je zehn Minuten sind nie zulässig, wer auch immer sonst spricht: 30 Minuten übersteigen die 25 Minuten
    des Klubs. -/
theorem redezeit_drei_zehner (r : List Nat) : redezeitZulaessig (10 :: 10 :: 10 :: r) = false := by
  cases h : redezeitZulaessig (10 :: 10 :: 10 :: r)
  · rfl
  · rw [redezeit_gdw] at h
    obtain ⟨_, h2⟩ := h
    simp only [List.foldl_cons, Nat.zero_add] at h2
    rw [foldl_add_anfang] at h2
    omega

/-- Beispiele: [10, 10, 5] ist zulässig und [10, 10, 5, 1] nicht (26 Minuten); [10, 10, 10] mit beliebigem Rest nie. -/
example :
    redezeitZulaessig [10, 10, 5] = true ∧ redezeitZulaessig [10, 10, 5, 1] = false ∧
    redezeitZulaessig [10, 10, 10, 0] = false ∧ redezeitZulaessig [10, 5] = true := by decide

/-! ## § 97a: Aktuelle Stunde -/

/-- Mehr zählende Tage, mehr gezählte Minuten: Gilt `z₁ d → z₂ d` für jeden Tag, so zählt `z₂` mindestens so viele Minuten. -/
theorem gezaehlte_minuten_mono (z1 z2 : Datum → Bool) (hz : ∀ d, z1 d = true → z2 d = true) :
    ∀ (f : Nat) (d : Datum) (m : Nat) (bd : Datum) (bm : Nat),
      gezaehlteMinuten z1 f d m bd bm ≤ gezaehlteMinuten z2 f d m bd bm := by
  intro f
  induction f with
  | zero => intro d m bd bm; simp [gezaehlteMinuten]
  | succ f ih =>
    intro d m bd bm
    simp only [gezaehlteMinuten]
    by_cases hd : d = bd
    · simp only [hd, ite_true]
      cases h1 : z1 bd
      · simp
      · have := hz bd h1; simp [this]
    · simp only [hd, ite_false]
      have := ih (Datum.folgetag d) 0 bd bm
      cases h1 : z1 d
      · cases h2 : z2 d <;> simp <;> omega
      · have h2 := hz d h1
        simp [h2]
        omega

/-- Gibt es weniger Feiertage (`f` ist in `g` enthalten), zählen mehr Tage; was bei der größeren Feiertagsmenge `g` rechtzeitig
    verlangt ist, ist es auch bei `f`. -/
theorem aktuelle_stunde_weniger_feiertage (f g : Datum → Bool) (hfg : ∀ d, f d = true → g d = true) (u : Nat)
    (v b : Datum × Nat) (h : aktuelleStundeVerlangt g u v b = true) : aktuelleStundeVerlangt f u v b = true := by
  simp only [aktuelleStundeVerlangt, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨h.1, Nat.le_trans h.2 (gezaehlte_minuten_mono _ _ ?_ _ _ _ _ _)⟩
  intro d hd
  simp only [zaehlTag, Bool.not_eq_true', Bool.or_eq_false_iff] at hd ⊢
  have : f d = false := by
    cases hf : f d
    · rfl
    · have := hfg d hf; simp_all
  simp_all

/-- Ist jeder Tag ein Feiertag (Plausibilitätsprobe ohne praktischen Fall), wird kein Verlangen je rechtzeitig. -/
theorem aktuelle_stunde_nie_ohne_zaehltage (u : Nat) (v b : Datum × Nat) :
    aktuelleStundeVerlangt (fun _ => true) u v b = false := by
  have h0 : ∀ (f : Nat) (d : Datum) (m : Nat) (bd : Datum) (bm : Nat),
      gezaehlteMinuten (zaehlTag (fun _ => true)) f d m bd bm = 0 := by
    intro f
    induction f with
    | zero => intro d m bd bm; simp [gezaehlteMinuten]
    | succ f ih =>
      intro d m bd bm
      simp [gezaehlteMinuten, zaehlTag, ih]
  simp [aktuelleStundeVerlangt, h0]

/-- Beispiel: Wären alle Tage Feiertage, wäre das Verlangen vom 6. Dezember 2027 für den 9. Dezember 2027 nicht rechtzeitig. -/
example : aktuelleStundeVerlangt (fun _ => true) 5 (⟨2027, 12, 6⟩, 600) (⟨2027, 12, 9⟩, 600) = false := by
  exact aktuelle_stunde_nie_ohne_zaehltage _ _ _

/-- Ein Verlangen am Tag des Beginns der Plenarberatungen wahrt die Frist nie (höchstens ein Tag, also unter 2880 Minuten, wenn
    der Beginn innerhalb des Tages liegt, `bm < 1440`). -/
theorem aktuelle_stunde_gleicher_tag (feiertag : Datum → Bool) (u : Nat) (d : Datum) (m bm : Nat) (hbm : bm < 1440) :
    aktuelleStundeVerlangt feiertag u (d, m) (d, bm) = false := by
  have h : gezaehlteMinuten (zaehlTag feiertag) 400 d m d bm = if zaehlTag feiertag d = true then bm - m else 0 := by
    rw [show (400 : Nat) = 399 + 1 from rfl, gezaehlteMinuten.eq_2]
    simp
  have h2 : ¬ 2880 ≤ gezaehlteMinuten (zaehlTag feiertag) 400 d m d bm := by
    rw [h]; split <;> omega
  simp only [aktuelleStundeVerlangt, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  exact Or.inr h2

/-- Beispiele: Mit dem 8. Dezember als Feiertag wahrt das Verlangen am Montag, dem 6. Dezember 2027, 10:00 Uhr die Frist; mit
    mehr Feiertagen (zusätzlich der 7. Dezember) nicht mehr; am Beginntag selbst nie. -/
example :
    aktuelleStundeVerlangt achterDezember 5 (⟨2027, 12, 6⟩, 600) (⟨2027, 12, 9⟩, 600) = true ∧
    aktuelleStundeVerlangt (fun d => achterDezember d || (d.monat == 12 && d.tag == 7)) 5 (⟨2027, 12, 6⟩, 600)
      (⟨2027, 12, 9⟩, 600) = false ∧
    aktuelleStundeVerlangt achterDezember 5 (⟨2027, 12, 9⟩, 0) (⟨2027, 12, 9⟩, 600) = false := by
  decide +kernel

end AustrianLawLean.GOGNR.Anfragen
