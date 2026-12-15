import AustrianLawLean.GOGNR.Fristen

/-!
# Die Sitzungsfrist des Nationalrats für alle Daten (Ergänzung zu `GOGNR/Fristen.lean`, § 46 Abs 6 und 7 GOG-NR)

Fassung: wie `GOGNR/Fristen.lean` (RIS, Fassung vom 9. Dezember 2026, GOG-NR, Gesetzesnummer 10000576; § 46 `NOR12015924`). Dieses Modul
fügt **nur Sätze** hinzu und ändert keine Definition. Es schließt die Lücke, die `GOGNR/FristenAllaussagen.lean` unter „Nicht modelliert“
nannte: eine Aussage über `sitzungSpaetestens` für alle Daten statt für einzelne Beispiele.

Wortlaut (§ 46 Abs 6 Satz 1, Abs 7; vollständig im Kopf von `GOGNR/Fristen.lean`): „Der Präsident ist innerhalb einer Tagung verpflichtet,
eine Sitzung einzuberufen, und zwar so, daß der Nationalrat innerhalb von acht Tagen – Samstage, Sonn- und Feiertage nicht eingerechnet –
zusammentritt, wenn dies unter Angabe eines Themas 20 Abgeordnete verlangen […]“; Abs 7: „Der Präsident ist innerhalb einer Tagung verpflichtet,
eine Sitzung innerhalb derselben Frist wie in Abs. 6 einzuberufen, wenn dies von einem Drittel der Abgeordneten oder der Bundesregierung
verlangt wird.“

**Lesart (wie in `Fristen`):** Der Tag des Verlangens zählt nicht mit; der achte Tag, der weder Samstag noch Sonntag noch Feiertag ist, ist der
letzte Tag. Das Gesetz sagt das nicht ausdrücklich; es ist die Lesart des Moduls `Fristen`, die hier nicht verändert, sondern untersucht wird.

## Was bewiesen ist (alle Sätze mit `∀`; Beispiele bei den Sätzen)

* **Zählung (`zaehlung`, `endtag_werktag`):** Für jeden Feiertagskalender, der nie ein Stück von zehn Tagen hintereinander ganz frei lässt
  (`Begrenzt`), liegen vom Tag nach dem Verlangen bis zum Endtag von `naechsterArbeitstag` bei `n` Schritten genau `n` Tage, die
  weder Samstag noch Sonntag noch Feiertag sind, den Endtag eingeschlossen, und für `n ≥ 1` ist der Endtag selbst so ein Tag (`endtag_werktag`; für `n = 0` ist er der Anfangstag). Beides zusammen
  heißt für `n = 8`, die Frist des § 46 Abs 6 und 7: der Endtag ist der achte Werktag.
* **Länge (`wachstum`):** Für jeden Kalender (auch ohne `Begrenzt`) liegt der Endtag mindestens `n` und höchstens `10 * n` Tage nach dem Verlangen.
* **Ohne Feiertage (`sitzung_ohne_feiertage`, `lauf_tabelle`):** Die Frist ist 10, 11 oder 12 Kalendertage lang, je nach Wochentag des Verlangens
  (Montag, Dienstag, Sonntag: 10; Samstag: 11; Mittwoch bis Freitag: 12), und endet an einem Werktag. Das Modell hat
  keinen Wochentag, an dem die Frist am Wochenende endet.
* **Voraussetzung (`begrenzt_wenn_keine_drei`, `begrenzt_ohne_feiertage`):** `Begrenzt` folgt daraus, dass nie drei Feiertage an drei
  aufeinanderfolgenden Tagen liegen (`KeineDrei`), also auch ohne Feiertage. Ohne diese Voraussetzung stimmt die Zählung nicht
  (`rueckfall_beispiel`).

## Rechtsprechung

Keine. Abfragen und Ergebnis stehen im Kopf von `GOGNR/Fristen.lean` (VfGH, 0 Treffer). Die Sätze dieses Moduls sind Aussagen über das Modell
(Rechnung mit Tageszahlen), keine Rechtsprechungssätze.

## Befunde

* **Die Frist des § 46 Abs 6 und 7 ist in Kalendertagen 10, 11 oder 12 lang, nie kürzer als 10** (`sitzung_ohne_feiertage`). Annahme: kein
  Feiertag im Zeitraum und die oben genannte Lesart (Tag des Verlangens zählt nicht mit). Mit Feiertagen kann sie länger werden
  (höchstens `10 * 8` Tage nach `wachstum`; die Schranke ist grob).
* **Die Modellgrenze von zehn freien Tagen** (`naechsterArbeitstag` fällt bei zehn freien Tagen in Folge auf den nächsten Kalendertag zurück)
  **wird von keinem Kalender mit höchstens zwei Feiertagen in Folge berührt** (`begrenzt_wenn_keine_drei`). Der Satz sagt nichts über ein
  bestimmtes Jahr; ob ein Kalender `KeineDrei` erfüllt, ist jeweils zu prüfen (`feiertageBeispiel`: nur Daten im Oktober und November, die Zählung
  ist dort an einem Datum geprüft, `zaehlung_beispiel`).

## Nicht modelliert

* Die Zählung für `n = 8` mit einem echten Feiertagskalender (die Feiertage nach dem Feiertagsruhegesetz stehen in `ARG/Feiertage.lean`); der Satz
  `zaehlung` verlangt `Begrenzt` des jeweiligen Kalenders.
* „Innerhalb einer Tagung“ (§ 46 Abs 6): ob der Termin in die tagungsfreie Zeit fällt, ist keine Frage dieser Rechnung (§ 107 nennt § 46 nicht).
* Die Verlangensvoraussetzungen (20 Abgeordnete, einmal im Jahr, Drittel, Bundesregierung) stehen in `GOGNR/Minderheitsrechte.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GOGNR.SitzungAllaussagen

open Grundlagen Fristen

/-- Werktag im Sinn des § 46 Abs 6: weder Samstag noch Sonntag (`wochenende`) noch Feiertag (`f`). -/
def werktag (f : Datum → Bool) (d : Datum) : Bool := !(wochenende d || f d)

/-- Abstand in Kalendertagen, um den `naechsterArbeitstag` von einem Tag zum nächsten Werktag springt (dieselbe Suche
    wie in `naechsterArbeitstag`; Lesart: höchstens zehn Tage Abstand, sonst Rückfall auf einen Tag). -/
def schrittweite (f : Datum → Bool) (v : Datum) : Nat :=
  ((List.range 10).find? fun i => !(wochenende (Datum.plusTage v (i + 1)) || f (Datum.plusTage v (i + 1)))).getD 0 + 1

/-- Hilfssatz: ein Schritt von `naechsterArbeitstag` ist `plusTage` um die `schrittweite` (gilt per Definition). -/
theorem schritt (f : Datum → Bool) (ab : Datum) (n : Nat) :
    naechsterArbeitstag f ab (n + 1) =
      Datum.plusTage (naechsterArbeitstag f ab n) (schrittweite f (naechsterArbeitstag f ab n)) := rfl

/-- Voraussetzung an den Kalender: nach jedem Tag folgt innerhalb der nächsten zehn Tage ein Werktag (die Zehn-Tage-Grenze von
    `naechsterArbeitstag` wird nie erreicht). -/
def Begrenzt (f : Datum → Bool) : Prop :=
  ∀ d : Datum, ∃ i, i < 10 ∧ werktag f (Datum.plusTage d (i + 1)) = true

/-- Hilfssatz: jeder Schritt ist mindestens ein Tag lang. -/
theorem schrittweite_pos (f) (v) : 1 ≤ schrittweite f v := by unfold schrittweite; omega

/-- Hilfssatz: jeder Schritt ist höchstens zehn Tage lang. -/
theorem schrittweite_le (f) (v) : schrittweite f v ≤ 10 := by
  unfold schrittweite
  cases h : (List.range 10).find? fun i => !(wochenende (Datum.plusTage v (i + 1)) || f (Datum.plusTage v (i + 1))) with
  | none => simp
  | some i =>
    have := (List.find?_range_eq_some.mp h).2.1
    simp [List.mem_range] at this ⊢; omega

/-- Hilfssatz: unter `Begrenzt` ist der Tag am Ende des Schritts ein Werktag, und alle Tage davor (nach dem Anfangstag) sind keine. -/
theorem schrittweite_werktag (f) (hb : Begrenzt f) (v : Datum) :
    werktag f (Datum.plusTage v (schrittweite f v)) = true ∧
    ∀ j, 1 ≤ j → j < schrittweite f v → werktag f (Datum.plusTage v j) = false := by
  obtain ⟨i, hi, hw⟩ := hb v
  have hne : (List.range 10).find? (fun i => !(wochenende (Datum.plusTage v (i + 1)) || f (Datum.plusTage v (i + 1)))) ≠ none := by
    intro h
    rw [List.find?_eq_none] at h
    exact h i (List.mem_range.mpr hi) (by simpa [werktag] using hw)
  obtain ⟨i0, h0⟩ := Option.ne_none_iff_exists'.mp hne
  have h1 := List.find?_range_eq_some.mp h0
  unfold schrittweite
  rw [h0]
  simp only [Option.getD_some]
  refine ⟨by simpa [werktag] using h1.1, ?_⟩
  intro j hj1 hj2
  have := h1.2.2 (j - 1) (by omega)
  have e : j - 1 + 1 = j := by omega
  rw [e] at this
  simp only [werktag]
  revert this
  cases wochenende (Datum.plusTage v j) <;> cases f (Datum.plusTage v j) <;> simp


/-- Der Endtag nach `n` Schritten liegt für jeden Kalender mindestens `n` und höchstens `10 * n` Tage nach dem Anfangstag. -/
theorem wachstum (f : Datum → Bool) (ab : Datum) (n : Nat) :
    Datum.toTag ab + n ≤ Datum.toTag (naechsterArbeitstag f ab n) ∧
    Datum.toTag (naechsterArbeitstag f ab n) ≤ Datum.toTag ab + 10 * n := by
  induction n with
  | zero => simp [naechsterArbeitstag]
  | succ n ih =>
    rw [schritt, Datum.toTag_plusTage]
    have := schrittweite_pos f (naechsterArbeitstag f ab n)
    have := schrittweite_le f (naechsterArbeitstag f ab n)
    omega

/-- Zahl der Werktage unter den `m` Tagen nach `ab` (`ab` selbst zählt nicht mit). -/
def anzahl (f : Datum → Bool) (ab : Datum) : Nat → Nat
  | 0 => 0
  | m + 1 => anzahl f ab m + (if werktag f (Datum.plusTage ab (m + 1)) then 1 else 0)

/-- Hilfssatz: Folgen auf `D` Tage `s` Tage ohne Werktag, ändert sich die Zahl nicht. -/
theorem anzahl_stumm (f : Datum → Bool) (ab : Datum) (D : Nat) (s : Nat)
    (h : ∀ t, 1 ≤ t → t ≤ s → werktag f (Datum.plusTage ab (D + t)) = false) :
    anzahl f ab (D + s) = anzahl f ab D := by
  induction s with
  | zero => rfl
  | succ s ih =>
    have h1 := h (s + 1) (by omega) (by omega)
    have h2 : D + (s + 1) = (D + s) + 1 := by omega
    rw [h2, anzahl]
    have h3 : Datum.plusTage ab (D + s + 1) = Datum.plusTage ab (D + (s + 1)) := by rw [h2]
    rw [h3, h1]
    simp
    exact ih (fun t a b => h t a (by omega))

/-- Hilfssatz: zwei Verschiebungen um Tage sind eine Verschiebung um die Summe. -/
theorem plusTage_plusTage (v : Datum) (a b : Nat) :
    Datum.plusTage (Datum.plusTage v a) b = Datum.plusTage v (a + b) := by
  simp only [Datum.plusTage, Datum.toTag_ofTag, Nat.add_assoc]

/-- **Zählung (§ 46 Abs 6 und 7, Lesart):** Unter `Begrenzt` liegen zwischen `ab` (ausgeschlossen) und dem Endtag nach `n` Schritten genau `n`
    Werktage, den Endtag eingeschlossen. Dass der Endtag selbst ein Werktag ist, sagt `endtag_werktag`; beide Sätze zusammen: für `n = 8` ist der
    Endtag von `sitzungSpaetestens` der achte Werktag nach dem Verlangen. -/
theorem zaehlung (f : Datum → Bool) (hb : Begrenzt f) (ab : Datum) (n : Nat) :
    anzahl f ab (Datum.toTag (naechsterArbeitstag f ab n) - Datum.toTag ab) = n := by
  induction n with
  | zero => simp [naechsterArbeitstag, anzahl]
  | succ n ih =>
    have hs := schrittweite_werktag f hb (naechsterArbeitstag f ab n)
    have hp := schrittweite_pos f (naechsterArbeitstag f ab n)
    have hw := (wachstum f ab n).1
    have e1 : Datum.toTag (naechsterArbeitstag f ab (n + 1)) - Datum.toTag ab
        = (Datum.toTag (naechsterArbeitstag f ab n) - Datum.toTag ab) + schrittweite f (naechsterArbeitstag f ab n) := by
      rw [schritt, Datum.toTag_plusTage]; omega
    rw [e1]
    clear e1
    generalize naechsterArbeitstag f ab n = v at *
    generalize schrittweite f v = s at *
    have key : ∀ t, Datum.plusTage ab ((Datum.toTag v - Datum.toTag ab) + t) = Datum.plusTage v t := by
      intro t
      have e : Datum.toTag ab + (Datum.toTag v - Datum.toTag ab + t) = Datum.toTag v + t := by omega
      simp only [Datum.plusTage, e]
    obtain ⟨hlast, hmid⟩ := hs
    have : anzahl f ab ((Datum.toTag v - Datum.toTag ab) + (s - 1)) = anzahl f ab (Datum.toTag v - Datum.toTag ab) :=
      anzahl_stumm f ab _ _ (fun t a b => by rw [key]; exact hmid t a (by omega))
    have e2 : (Datum.toTag v - Datum.toTag ab) + s = ((Datum.toTag v - Datum.toTag ab) + (s - 1)) + 1 := by omega
    rw [e2, anzahl, this, ih]
    have e3 : Datum.plusTage ab ((Datum.toTag v - Datum.toTag ab) + (s - 1) + 1) = Datum.plusTage v s := by
      have e4 : (Datum.toTag v - Datum.toTag ab) + (s - 1) + 1 = (Datum.toTag v - Datum.toTag ab) + s := by omega
      rw [e4, key]
    rw [e3, hlast]; simp

/-- Unter `Begrenzt` ist der Endtag nach mindestens einem Schritt selbst ein Werktag (nicht Samstag, Sonntag, Feiertag). -/
theorem endtag_werktag (f : Datum → Bool) (hb : Begrenzt f) (ab : Datum) (n : Nat) (hn : 1 ≤ n) :
    werktag f (naechsterArbeitstag f ab n) = true := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  rw [schritt]
  exact (schrittweite_werktag f hb _).1



/-- Hilfssatz: der Wochentag des Tages `n` Tage später folgt aus dem Wochentag des Anfangstags. -/
theorem wochenende_plusTage (d : Datum) (n : Nat) :
    wochenende (Datum.plusTage d n) = decide (5 ≤ (Datum.wochentag d + n) % 7) := by
  simp only [wochenende, Datum.wochentag_plusTage]

/-- Ohne Feiertage ist `Begrenzt` erfüllt (Samstag und Sonntag lassen nie zehn Tage in Folge frei). -/
theorem begrenzt_ohne_feiertage : Begrenzt (fun _ => false) := by
  intro d
  have h : ∀ w, w < 7 → ∃ i, i < 10 ∧ ¬ (5 ≤ (w + (i + 1)) % 7) := by decide
  have hw : Datum.wochentag d < 7 := by unfold Datum.wochentag; omega
  obtain ⟨i, hi, hn⟩ := h _ hw
  exact ⟨i, hi, by simp [werktag, wochenende_plusTage, hn]⟩

/-- Ohne Feiertage: Länge des Schritts nach dem Wochentag des Anfangstags (0 Montag bis 6 Sonntag): Montag bis Donnerstag ein Tag, Freitag drei, Samstag zwei, Sonntag ein Tag. -/
def luecke (w : Nat) : Nat := if w < 4 then 1 else 7 - w

/-- Ohne Feiertage hängt die Schrittweite nur vom Wochentag ab (`luecke`). -/
theorem schrittweite_ohne_feiertage (v : Datum) :
    schrittweite (fun _ => false) v = luecke (Datum.wochentag v) := by
  have h : ∀ w, w < 7 → ((List.range 10).find? (fun i => !(decide (5 ≤ (w + (i + 1)) % 7) || false))).getD 0 + 1
      = luecke w := by
    unfold luecke; decide
  have hw : Datum.wochentag v < 7 := by unfold Datum.wochentag; omega
  have := h _ hw
  unfold schrittweite
  simp only [wochenende_plusTage]
  exact this

/-- Reiner Lauf über Wochentage: (Kalendertage seit Beginn, Wochentag) nach `n` Werktagen, ohne Feiertage. -/
def lauf (w : Nat) : Nat → Nat × Nat
  | 0 => (0, w)
  | n + 1 => ((lauf w n).1 + luecke (lauf w n).2, ((lauf w n).2 + luecke (lauf w n).2) % 7)

/-- Hilfssatz: der Lauf über Wochentage beschreibt `naechsterArbeitstag` ohne Feiertage (Tageszahl und Wochentag). -/
theorem lauf_richtig (v : Datum) (n : Nat) :
    Datum.toTag (naechsterArbeitstag (fun _ => false) v n) = Datum.toTag v + (lauf (Datum.wochentag v) n).1 ∧
    Datum.wochentag (naechsterArbeitstag (fun _ => false) v n) = (lauf (Datum.wochentag v) n).2 := by
  induction n with
  | zero => simp [naechsterArbeitstag, lauf]
  | succ n ih =>
    rw [schritt, schrittweite_ohne_feiertage, Datum.toTag_plusTage, Datum.wochentag_plusTage, ih.1, ih.2]
    refine ⟨?_, rfl⟩
    simp only [lauf]
    omega

/-- Die Tabelle für acht Werktage ohne Feiertage: je Wochentag des Verlangens (Montag bis Sonntag) die Kalendertage und der Wochentag des Endtags:
    Montag 10 Tage (Donnerstag), Dienstag 10 (Freitag), Mittwoch 12 (Montag), Donnerstag 12 (Dienstag), Freitag 12 (Mittwoch), Samstag 11 (Mittwoch),
    Sonntag 10 (Mittwoch). -/
theorem lauf_tabelle :
    (List.range 7).map (fun w => lauf w 8) = [(10, 3), (10, 4), (12, 0), (12, 1), (12, 2), (11, 2), (10, 2)] := by
  decide

/-- **Länge der Sitzungsfrist ohne Feiertage (Lesart, für jedes Datum):** `sitzungSpaetestens (fun _ => false) v` liegt 10 bis 12 Kalendertage nach `v`
    (genau `lauf (wochentag v) 8`) und fällt auf einen Werktag (Montag bis Freitag). -/
theorem sitzung_ohne_feiertage (v : Datum) :
    Datum.toTag (sitzungSpaetestens (fun _ => false) v) = Datum.toTag v + (lauf (Datum.wochentag v) 8).1 ∧
    10 ≤ (lauf (Datum.wochentag v) 8).1 ∧ (lauf (Datum.wochentag v) 8).1 ≤ 12 ∧
    Datum.wochentag (sitzungSpaetestens (fun _ => false) v) < 5 := by
  have h : ∀ w, w < 7 → 10 ≤ (lauf w 8).1 ∧ (lauf w 8).1 ≤ 12 ∧ (lauf w 8).2 < 5 := by decide
  have hw : Datum.wochentag v < 7 := by unfold Datum.wochentag; omega
  have := h _ hw
  have l := lauf_richtig v 8
  unfold sitzungSpaetestens
  exact ⟨l.1, this.1, this.2.1, by rw [l.2]; exact this.2.2⟩

/-- Der Kalender hat nie drei Feiertage an drei aufeinanderfolgenden Tagen. -/
def KeineDrei (f : Datum → Bool) : Prop :=
  ∀ d : Datum, ¬ (f d = true ∧ f (Datum.plusTage d 1) = true ∧ f (Datum.plusTage d 2) = true)

/-- Hat der Kalender nie drei Feiertage an drei aufeinanderfolgenden Tagen, ist `Begrenzt` erfüllt (zehn Tage in Folge enthalten drei
    aufeinanderfolgende Wochentage, und mindestens einer davon ist kein Feiertag). -/
theorem begrenzt_wenn_keine_drei (f : Datum → Bool) (h : KeineDrei f) : Begrenzt f := by
  intro d
  have hz : ∀ w, w < 7 → ∃ i, i < 8 ∧ (w + (i + 1)) % 7 < 5 ∧ (w + (i + 2)) % 7 < 5 ∧ (w + (i + 3)) % 7 < 5 := by
    decide
  have hw : Datum.wochentag d < 7 := by unfold Datum.wochentag; omega
  obtain ⟨i, hi, h1, h2, h3⟩ := hz _ hw
  by_cases a : werktag f (Datum.plusTage d (i + 1)) = true
  · exact ⟨i, by omega, a⟩
  by_cases b : werktag f (Datum.plusTage d (i + 2)) = true
  · exact ⟨i + 1, by omega, b⟩
  by_cases c : werktag f (Datum.plusTage d (i + 3)) = true
  · exact ⟨i + 2, by omega, c⟩
  exfalso
  have fa : f (Datum.plusTage d (i + 1)) = true := by
    revert a; simp only [werktag, wochenende_plusTage]
    have : ¬ (5 ≤ (Datum.wochentag d + (i + 1)) % 7) := by omega
    simp [this]
  have fb : f (Datum.plusTage d (i + 2)) = true := by
    revert b; simp only [werktag, wochenende_plusTage]
    have : ¬ (5 ≤ (Datum.wochentag d + (i + 2)) % 7) := by omega
    simp [this]
  have fc : f (Datum.plusTage d (i + 3)) = true := by
    revert c; simp only [werktag, wochenende_plusTage]
    have : ¬ (5 ≤ (Datum.wochentag d + (i + 3)) % 7) := by omega
    simp [this]
  apply h (Datum.plusTage d (i + 1))
  refine ⟨fa, ?_, ?_⟩
  · rw [plusTage_plusTage]; exact fb
  · rw [plusTage_plusTage]; exact fc


/-! ## Beispiele (Nicht-Leerheit und Grenzen) -/

/-- Ohne Feiertage: Verlangen am Montag, 25. Oktober 2027 (10 Tage, Donnerstag), am Samstag, 23. Oktober (11 Tage, Mittwoch), am Sonntag,
    24. Oktober (10 Tage, Mittwoch) und am Freitag, 22. Oktober 2027 (12 Tage, Mittwoch). -/
example :
    sitzungSpaetestens (fun _ => false) ⟨2027, 10, 25⟩ = ⟨2027, 11, 4⟩ ∧
    sitzungSpaetestens (fun _ => false) ⟨2027, 10, 23⟩ = ⟨2027, 11, 3⟩ ∧
    sitzungSpaetestens (fun _ => false) ⟨2027, 10, 24⟩ = ⟨2027, 11, 3⟩ ∧
    sitzungSpaetestens (fun _ => false) ⟨2027, 10, 22⟩ = ⟨2027, 11, 3⟩ := by
  decide +kernel

/-- Mit den Feiertagen des Beispiels (26. Oktober, 1. November): Verlangen am Freitag, 22. Oktober 2027; der Endtag ist Freitag, der 5. November
    (14 Tage), und unter den 14 Tagen nach dem Verlangen sind genau acht Werktage (die Zählung von `zaehlung`, hier an einem Datum
    nachgerechnet, ohne `Begrenzt` des Kalenders zu zeigen). -/
theorem zaehlung_beispiel :
    sitzungSpaetestens feiertageBeispiel ⟨2027, 10, 22⟩ = ⟨2027, 11, 5⟩ ∧
    anzahl feiertageBeispiel ⟨2027, 10, 22⟩ 14 = 8 ∧
    werktag feiertageBeispiel ⟨2027, 11, 5⟩ = true := by
  decide +kernel

/-- Gegenbeispiel zur Voraussetzung: Ist jeder Tag frei, fällt `naechsterArbeitstag` auf den nächsten Kalendertag zurück; der Endtag nach einem Schritt
    ist dann kein Werktag, und die Zählung stimmt nicht (nach einem Schritt null Werktage statt einer). `Begrenzt` ist dort verletzt. -/
theorem rueckfall_beispiel :
    ¬ Begrenzt (fun _ => true) ∧
    werktag (fun _ => true) (naechsterArbeitstag (fun _ => true) ⟨2027, 10, 22⟩ 1) = false ∧
    anzahl (fun _ => true) ⟨2027, 10, 22⟩ 1 = 0 := by
  refine ⟨?_, by decide +kernel, by decide +kernel⟩
  intro h
  obtain ⟨i, _, hi⟩ := h ⟨2027, 10, 22⟩
  simp [werktag] at hi

end AustrianLawLean.GOGNR.SitzungAllaussagen
