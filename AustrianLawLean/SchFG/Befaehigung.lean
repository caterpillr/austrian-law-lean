import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Schifferausweis und Aussetzung des Befähigungszeugnisses (Schifffahrtsgesetz 1997, SchFG)

Fassung: RIS, Gesamtfassung des Schifffahrtsgesetzes (Gesetzesnummer 10012703), Stand 21. Dezember 2026. Dokumentnummern
der Paragraphen (`NOR…`, RIS-Titelsuche): § 10 `NOR40104737` (gültig ab 26. März 2009), § 125 `NOR40240203` (gültig ab
17. Jänner 2022), Kopf § 0 `NOR40270522`. CC BY 4.0, Quelle: Rechtsinformationssystem des Bundes (RIS).

Zitate (Wortlaut RIS):
* **§ 10 Abs 3:** „Der Schifferausweis eines Fremden ist entsprechend der Dauer der Aufenthaltsberechtigung, längstens jedoch mit fünf Jahren zu befristen; innerhalb dieser Frist ist eine zweimalige Verlängerung zulässig.“
* **§ 125 Abs 2 (Schluss):** „ist die Gültigkeit des Befähigungszeugnisses für die Dauer von sechs Monaten, im ersten Wiederholungsfall innerhalb eines Beobachtungszeitraumes von fünf Jahren ab dem ersten Anlassfall für die Dauer von einem Jahr, im zweiten Wiederholungsfall innerhalb eines Beobachtungszeitraumes von fünf Jahren ab dem ersten Anlassfall für die Dauer von zwei Jahren, auszusetzen.“
  Die Anlässe der Z 1 (gewerbsmäßige Schifffahrt, 0,5 g/l Blutalkohol oder 0,25 mg/l Atemluft), Z 2 (nicht gewerbsmäßige Schifffahrt, 0,8 g/l oder 0,4 mg/l) und Z 3 (Verwaltungsübertretung nach § 42 Abs 2 Z 2a oder Z 3) sind nicht einzeln nachgebildet: jeder Anlass zählt gleich.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 beim VwGH: Rechtssätze und Entscheidungstexte zur Norm ‚SchFG‘ § 125 (keine Treffer) und zu
den Wörtern ‚Schifffahrtsgesetz‘ und ‚Befähigungszeugnis‘ gemeinsam (keine Treffer); zur Norm ‚SchFG‘ 16 Rechtssätze (alle gelesen,
keiner nennt § 10 oder § 125) und 10 Entscheidungstexte (nur die Liste; alle zu Entscheidungen aus diesen Rechtssätzen).
Andere Gerichte, auch die Landesverwaltungsgerichte: nicht abgefragt. **Keine Rechtsprechungssätze in diesem Modul.**

## Befunde

* **Der Schifferausweis eines Fremden ist höchstens auf fünf Jahre und höchstens auf die Dauer der Aufenthaltsberechtigung
  befristet (`schifferausweisFremde`):** Die Verlängerungen nach § 10 Abs 3 Satz 2 sind nicht modelliert.
* **Die Aussetzung dauert 6, 12 oder 24 Monate (`aussetzung_werte`).** Ab dem dritten Wiederholungsfall im Zeitraum sagt der
  Text nichts (`nichtGeregelt`).
* **Ob nach Ablauf der fünf Jahre ein neuer Zeitraum beginnt, sagt der Text nicht (`aussetzung_neubeginn_unterschied`):**
  Liest man ja, zählen spätere Wiederholungen ab dem ersten Anlass des neuen Zeitraumes; liest man nein, ist jeder Anlass
  nach den ersten fünf Jahren wieder einer mit sechs Monaten (`aussetzung_ohne_neubeginn_spaet`). Die Wertung `neubeginn` ist voreingestellt offen. Im ersten
  Zeitraum kommt es darauf nicht an (`aussetzung_erster_zeitraum`).

**Annahmen:** (1) Zeitpunkte sind ganze Monate; fünf Jahre sind 60 Monate, ein Anlass genau 60 Monate nach dem ersten liegt
noch im Zeitraum (Lesart). Ob sich ein Fristende verschiebt, ist nicht modelliert. (2) Die Person verfügt über ein Befähigungszeugnis für Schiffsführer, und jeder übergebene Monat ist
ein Anlass nach § 125 Abs 2. Als Wiederholungsfall zählt jeder weitere Anlass, auch nach einer anderen
Ziffer als der erste (Lesart: der Text verlangt nicht, dass die Anlässe gleichartig sind). Ob Anlässe vor dem 17. Jänner 2022
(Beginn der geltenden Fassung) mitzählen, ist nicht geprüft; das Modell setzt voraus, dass alle danach liegen. Die früheren Anlässe sind vollständig (nicht geprüft) und zeitlich geordnet; eine falsche Reihenfolge
ergibt `ungueltig`.

## Nicht modelliert

* Die Anlässe selbst (Alkoholgehalt, Verwaltungsübertretungen), die Unterscheidung nach gewerbsmäßiger und nicht
  gewerbsmäßiger Schifffahrt und die Verfahrensschritte (§ 125 Abs 4 bis 10).
* Die Aussetzung aus Gründen der Sicherheit (§ 125 Abs 1), die Aussetzung während einer Entziehung nach Eisenbahn-,
  Luftfahrt- oder Kraftfahrrecht (§ 125 Abs 3) und die Entziehung (§ 126).
* Die sinngemäße Geltung für ausländische und alte Befähigungsausweise (§ 126 Abs 6, § 156 Abs 4).
* Die zweimalige Verlängerung des Schifferausweises (§ 10 Abs 3 Satz 2) und die Befristung bei österreichischen
  Staatsbürgern nach dem Reisepass (§ 10 Abs 2), die Ausstellung nach § 10 Abs 1, 4 und 5.
* Übergang: Nach früheren Rechtsvorschriften ausgestellte Schifferausweise gelten bis zum Ablauf ihrer Gültigkeitsdauer weiter
  und dürfen nicht verlängert werden (§ 44); `schifferausweisFremde` betrifft nur Ausweise, die nach § 10 ausgestellt werden.
  Welche alten Befähigungsausweise weitergelten und wie lange, sagt § 156 (Abs 1, 3, 6 und 7).
* Geltungsbereich und Begriffsbestimmungen (§§ 1 und 2).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10 Abs 3, 125 Abs 2 SchFG | `aussetzung_erster_zeitraum`, `aussetzung_ohne_neubeginn_spaet`, `aussetzung_neubeginn_unterschied`

namespace AustrianLawLean.SchFG.Befaehigung

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.WertungSchnittstelle

/-- Dauer der Aufenthaltsberechtigung eines Fremden. -/
inductive Aufenthalt where
  | befristet (monate : Nat)
  | unbefristet
  deriving DecidableEq, Repr

/-- § 10 Abs 3 Satz 1 SchFG: Befristung des Schifferausweises eines Fremden in Monaten: entsprechend der Dauer der
Aufenthaltsberechtigung, längstens 60 (fünf Jahre). -/
def schifferausweisFremde : Aufenthalt → Nat
  | .befristet m => min m 60
  | .unbefristet => 60

/-- Ausgewiesen (entfaltet nur das Minimum): nie über fünf Jahre. -/
theorem schifferausweis_hoechstens_fuenf_jahre (a : Aufenthalt) : schifferausweisFremde a ≤ 60 := by
  cases a <;> simp [schifferausweisFremde] <;> omega

/-- Ausgewiesen: nie über die Dauer der Aufenthaltsberechtigung. -/
theorem schifferausweis_hoechstens_aufenthalt (m : Nat) : schifferausweisFremde (.befristet m) ≤ m := by
  simp only [schifferausweisFremde]; omega

/-- Beispiel zum Satz. -/
example : schifferausweisFremde (.befristet 36) ≤ 36 := schifferausweis_hoechstens_aufenthalt 36

/-- Beispiele auf beiden Seiten der Grenze. -/
example : schifferausweisFremde (.befristet 36) = 36 ∧ schifferausweisFremde (.befristet 60) = 60 ∧
    schifferausweisFremde (.befristet 84) = 60 ∧ schifferausweisFremde .unbefristet = 60 ∧
    schifferausweisFremde (.befristet 84) ≤ 60 := ⟨rfl, rfl, rfl, rfl, schifferausweis_hoechstens_fuenf_jahre _⟩

/-- Ergebnis zur Dauer der Aussetzung nach § 125 Abs 2 SchFG. -/
inductive Dauer where
  | monate (n : Nat)
  /-- Dritter oder späterer Wiederholungsfall im Zeitraum: nicht geregelt. -/
  | nichtGeregelt
  /-- Hängt daran, ob nach Ablauf des Zeitraumes ein neuer beginnt. -/
  | offen
  /-- Die Anlässe sind nicht zeitlich geordnet. -/
  | ungueltig
  deriving DecidableEq, Repr

instance : Verfeinerbar Dauer := Verfeinerbar.flach Dauer.offen

/-- Dauer zum wievielten Anlass im Zeitraum: sechs Monate, ein Jahr, zwei Jahre. -/
def stufe : Nat → Dauer
  | 1 => .monate 6
  | 2 => .monate 12
  | 3 => .monate 24
  | _ => .nichtGeregelt

/-- Ein Schritt der Zählung mit Neubeginn: `(erster Monat des Zeitraumes, Zahl der Anlässe darin)`. -/
def schritt (s : Nat × Nat) (m : Nat) : Nat × Nat :=
  if m ≤ s.1 + 60 then (s.1, s.2 + 1) else (m, 1)

/-- Der wievielte Anlass im Zeitraum ist `jetzt`, wenn nach Ablauf von fünf Jahren ein neuer Zeitraum beginnt? -/
def nummerMitNeubeginn : List Nat → Nat → Nat
  | [], _ => 1
  | erster :: rest, jetzt => ((rest ++ [jetzt]).foldl schritt (erster, 1)).2

/-- Dasselbe ohne Neubeginn: Nur im Zeitraum ab dem allerersten Anlass gibt es Wiederholungsfälle. -/
def nummerOhneNeubeginn : List Nat → Nat → Nat
  | [], _ => 1
  | erster :: rest, jetzt =>
    if jetzt ≤ erster + 60 then ((erster :: rest).filter (fun m => decide (m ≤ erster + 60))).length + 1 else 1

/-- § 125 Abs 2 SchFG: Dauer der Aussetzung für den Anlass im Monat `jetzt` nach den Anlässen `fruehere`. `neubeginn`: Beginnt
nach Ablauf des Beobachtungszeitraumes mit dem nächsten Anlass ein neuer? Wo beide Lesarten dasselbe ergeben, steht es
auch bei offener Wertung fest. -/
def aussetzungDauer (fruehere : List Nat) (jetzt : Nat) (neubeginn : Wertung := .offen) : Dauer :=
  if ¬ (fruehere ++ [jetzt]).Pairwise (· ≤ ·) then .ungueltig
  else
    let mit_ := stufe (nummerMitNeubeginn fruehere jetzt)
    let ohne := stufe (nummerOhneNeubeginn fruehere jetzt)
    match neubeginn with
    | .ja => mit_
    | .nein => ohne
    | .offen => if mit_ = ohne then mit_ else .offen

/-- Entscheidet man die offene Wertung, ändert sich nichts Entschiedenes. -/
theorem aussetzung_monoton (fruehere : List Nat) (jetzt : Nat) : Monoton (fun w : Wertung => aussetzungDauer fruehere jetzt w) := by
  intro w w' h
  rcases h with h | h
  · subst h
    show aussetzungDauer fruehere jetzt .offen = .offen ∨
      aussetzungDauer fruehere jetzt .offen = aussetzungDauer fruehere jetzt w'
    unfold aussetzungDauer
    by_cases hg : (fruehere ++ [jetzt]).Pairwise (· ≤ ·)
    · by_cases he : stufe (nummerMitNeubeginn fruehere jetzt) = stufe (nummerOhneNeubeginn fruehere jetzt)
      · right; cases w' <;> simp [he]
      · left; simp [hg, he]
    · right; simp [hg]
  · subst h; exact Or.inr rfl

/-- Beispiel zum Satz: offene und entschiedene Wertung. -/
example := aussetzung_monoton [0, 70] 75 .offen .ja (Or.inl rfl)

/-- Die geregelten Dauern sind 6, 12 und 24 Monate (Fallunterscheidung über `stufe`). -/
theorem aussetzung_werte (fruehere : List Nat) (jetzt d : Nat) (w : Wertung)
    (h : aussetzungDauer fruehere jetzt w = .monate d) : d = 6 ∨ d = 12 ∨ d = 24 := by
  have key : ∀ n, stufe n = .monate d → d = 6 ∨ d = 12 ∨ d = 24 := by
    intro n hn
    unfold stufe at hn
    split at hn <;> simp at hn <;> omega
  unfold aussetzungDauer at h
  split at h
  · simp at h
  · cases w
    · exact key _ h
    · exact key _ h
    · dsimp only at h
      split at h
      · exact key _ h
      · simp at h

/-- Beispiel zum Satz. -/
example : aussetzungDauer [0] 10 .offen = .monate 12 ∧ ((12 : Nat) = 6 ∨ (12 : Nat) = 12 ∨ (12 : Nat) = 24) :=
  ⟨by decide, aussetzung_werte [0] 10 12 .offen (by decide)⟩

/-- Hilfssatz: Liegen alle Anlässe im Zeitraum ab `e`, wird nur weitergezählt. -/
theorem schritt_im_zeitraum (l : List Nat) (e n : Nat) (h : ∀ m ∈ l, m ≤ e + 60) :
    l.foldl schritt (e, n) = (e, n + l.length) := by
  induction l generalizing n with
  | nil => simp
  | cons a t ih =>
    have ha : a ≤ e + 60 := h a (by simp)
    have hs : schritt (e, n) a = (e, n + 1) := by simp [schritt, ha]
    rw [List.foldl_cons, hs, ih (n + 1) (fun m hm => h m (by simp [hm]))]
    simp only [List.length_cons, Prod.mk.injEq, true_and]
    omega

/-- Beispiel zum Satz. -/
example : [5, 10].foldl schritt (0, 1) = (0, 3) :=
  schritt_im_zeitraum [5, 10] 0 1 (by decide)

/-- Liest man keinen Neubeginn, sind es für jeden Anlass nach den ersten fünf Jahren sechs Monate. -/
theorem aussetzung_ohne_neubeginn_spaet (erster : Nat) (rest : List Nat) (jetzt : Nat)
    (hg : (erster :: rest ++ [jetzt]).Pairwise (· ≤ ·)) (h : erster + 60 < jetzt) :
    aussetzungDauer (erster :: rest) jetzt .nein = .monate 6 := by
  have h2 : nummerOhneNeubeginn (erster :: rest) jetzt = 1 := by
    simp [nummerOhneNeubeginn, Nat.not_le.2 h]
  unfold aussetzungDauer
  simp only [hg, not_true_eq_false, h2, stufe, ↓reduceIte]

/-- Beispiel zum Satz. -/
example : aussetzungDauer [0, 70] 140 .nein = .monate 6 :=
  aussetzung_ohne_neubeginn_spaet 0 [70] 140 (by decide) (by omega)

/-- Liegt der Anlass noch im ersten Beobachtungszeitraum, kommt es auf den Neubeginn nicht an. -/
theorem aussetzung_erster_zeitraum (erster : Nat) (rest : List Nat) (jetzt : Nat) (w : Wertung)
    (hg : (erster :: rest ++ [jetzt]).Pairwise (· ≤ ·)) (h : jetzt ≤ erster + 60) :
    aussetzungDauer (erster :: rest) jetzt w = stufe (rest.length + 2) := by
  have hr : ∀ m ∈ rest, m ≤ jetzt := by
    intro m hm
    rw [List.cons_append, List.pairwise_cons, List.pairwise_append] at hg
    exact hg.2.2.2 m hm jetzt (by simp)
  have h1 : nummerMitNeubeginn (erster :: rest) jetzt = rest.length + 2 := by
    have := schritt_im_zeitraum (rest ++ [jetzt]) erster 1 (by
      intro m hm
      rcases List.mem_append.1 hm with hm | hm
      · exact Nat.le_trans (hr m hm) h
      · simp at hm; omega)
    simp only [nummerMitNeubeginn, this, List.length_append, List.length_singleton]
    omega
  have h2 : nummerOhneNeubeginn (erster :: rest) jetzt = rest.length + 2 := by
    have hf : (erster :: rest).filter (fun m => decide (m ≤ erster + 60)) = erster :: rest := by
      apply List.filter_eq_self.2
      intro m hm
      rcases List.mem_cons.1 hm with hm | hm
      · subst hm; simp
      · simpa using Nat.le_trans (hr m hm) h
    simp [nummerOhneNeubeginn, h, hf]
  unfold aussetzungDauer
  cases w <;> simp only [hg, not_true_eq_false, h1, h2, ↓reduceIte]

/-- Beispiel zum Satz: dritter Anlass im Zeitraum, zwei Jahre. -/
example : aussetzungDauer [0, 5] 10 .offen = .monate 24 :=
  aussetzung_erster_zeitraum 0 [5] 10 .offen (by decide) (by omega)

/-- Anlässe in den Monaten 0, 70 und 75: Mit Neubeginn ist 75 der erste Wiederholungsfall des neuen Zeitraumes (ein Jahr),
ohne Neubeginn gelten sechs Monate; bei offener Wertung offen. -/
theorem aussetzung_neubeginn_unterschied :
    aussetzungDauer [0, 70] 75 .ja = .monate 12 ∧ aussetzungDauer [0, 70] 75 .nein = .monate 6 ∧
    aussetzungDauer [0, 70] 75 = .offen := by
  decide

/-- Grenzen und alle Ausgänge: erster Anlass; 60. Monat noch im Zeitraum, 61. nicht; dritter Wiederholungsfall (vierter
Anlass) nicht geregelt; ungeordnete Eingabe. -/
example : aussetzungDauer [] 10 = .monate 6 ∧ aussetzungDauer [0] 60 = .monate 12 ∧ aussetzungDauer [0] 61 = .monate 6 ∧
    aussetzungDauer [0, 5, 8] 10 = .nichtGeregelt ∧ aussetzungDauer [70, 0] 75 = .ungueltig := by decide

end AustrianLawLean.SchFG.Befaehigung
