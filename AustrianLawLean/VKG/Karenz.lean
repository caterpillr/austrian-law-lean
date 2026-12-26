import AustrianLawLean.MSchG.Mutterschutz

/-!
# Karenz und Karenzteilung der Eltern (§§ 2, 3, 4, 7 VKG, §§ 15, 15a MSchG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. Väter-Karenzgesetz § 2 (`NOR40255823`), § 3
(`NOR40255824`), § 4 (`NOR40255825`), § 7 (`NOR40052586`); dazu MSchG §§ 15, 15a (`NOR40255811`,
`NOR40255812`), importiert aus `MSchG.Mutterschutz`.

Zitate:
* **§ 2 Abs 1 Satz 1 VKG:** „Dem Arbeitnehmer ist auf sein Verlangen Karenz gegen Entfall des
  Arbeitsentgelts bis zum Ablauf des 22. Lebensmonats seines Kindes, sofern im Folgenden nicht anderes
  bestimmt ist, zu gewähren, wenn er mit dem Kind im gemeinsamen Haushalt lebt; eine gleichzeitige
  Inanspruchnahme von Karenz durch beide Elternteile ist ausgenommen im Falle des § 3 Abs. 2 nicht
  zulässig.“
* **§ 2 Abs 1a Satz 1 VKG:** „Abweichend von Abs. 1 hat der Arbeitnehmer Anspruch auf Karenz bis zur
  Vollendung des 24. Lebensmonats des Kindes, wenn er im Zeitpunkt der Meldung alleinerziehend ist.“
* **§ 2 Abs 2 VKG:** „Hat die Mutter einen Anspruch auf Karenz, beginnt die Karenz des Arbeitnehmers
  frühestens mit dem Ablauf eines Beschäftigungsverbotes der Mutter nach Geburt eines Kindes (§ 5 Abs. 1
  des Mutterschutzgesetzes 1979, BGBl. Nr. 221, […]).“
* **§ 2 Abs 4 VKG:** „Die Karenz muss mindestens zwei Monate betragen.“
* **§ 2 Abs 5 Satz 3 und 4 VKG:** „Hat die Mutter keinen Anspruch auf Karenz, kann der Arbeitnehmer Karenz
  auch zu einem späteren Zeitpunkt in Anspruch nehmen. In diesem Fall hat er seinem Arbeitgeber Beginn
  und Dauer der Karenz spätestens drei Monate vor dem Antritt der Karenz bekannt zu geben.“
* **§ 3 Abs 1 VKG:** „Die Karenz nach § 2 kann zweimal geteilt und abwechselnd mit der Mutter in Anspruch
  genommen werden. Teilen die Eltern die Karenz, so verlängert sich der Karenzanspruch bis zum Ablauf des
  24. Lebensmonats des Kindes. Ein Karenzteil muss mindestens zwei Monate betragen und beginnt zu dem in
  § 2 Abs. 2 oder 3 vorgesehenen Zeitpunkt oder im unmittelbaren Anschluss an die Karenz der Mutter.“
* **§ 3 Abs 2 VKG:** „Aus Anlass des erstmaligen Wechsels der Betreuungsperson kann der Arbeitnehmer
  gleichzeitig mit der Mutter Karenz in der Dauer von einem Monat in Anspruch nehmen, wobei die Karenz ein
  Monat vor dem im Abs. 1 oder § 4 Abs. 1 letzter Satz vorgesehenen Zeitpunkt endet bzw. zu enden hat.“
* **§ 4 Abs 1 VKG:** „Der Arbeitnehmer kann mit dem Arbeitgeber vereinbaren, dass er drei Monate seiner
  Karenz aufschiebt und bis zum Ablauf des siebenten Lebensjahres des Kindes verbraucht, sofern im
  Folgenden nicht anderes bestimmt ist. […] Aufgeschobene Karenz kann jedoch nur dann genommen werden,
  wenn die Karenz 1. nach § 2 Abs. 1 spätestens mit Ablauf des 19. Lebensmonats des Kindes, 2. nach § 2
  Abs. 1a und 5a sowie § 3 Abs. 1 spätestens mit Ablauf des 21. Lebensmonats des Kindes, oder 3. sofern
  auch die Mutter aufgeschobene Karenz in Anspruch nimmt, spätestens mit Ablauf des 18. Lebensmonates des
  Kindes geendet hat.“
* **§ 7 Abs 1 Satz 1 bis 3 VKG:** „Der Arbeitnehmer, der Karenz nach den §§ 2, 3 oder 5 in Anspruch nimmt,
  darf weder gekündigt noch entlassen werden, sofern Abs. 3 nicht anderes bestimmt. Der Kündigungs- und
  Entlassungsschutz beginnt mit der Bekanntgabe, frühestens jedoch vier Monate vor Antritt einer Karenz,
  nicht jedoch vor Geburt des Kindes. Der Kündigungs- und Entlassungsschutz endet vier Wochen 1. nach dem
  Ende einer Karenz oder eines Karenzteiles, […]“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt wurde zu den Karenzbestimmungen keine eigene Rechtsprechung (Anfragen zu `MSchG` führen im RIS
auch zum Markenschutzgesetz, siehe `MSchG.Mutterschutz`; zum VKG ist nichts abgefragt). Das Modul setzt
nur den Wortlaut um.

## Befunde

* **Zwei Monate länger durch Teilung (`geteilt_hoechstens_24`, `allein_hoechstens_22`):** Ein zulässiger Plan
  endet spätestens mit dem 24. Lebensmonat; ein einziger Karenzteil (ohne Alleinerziehende) endet
  spätestens mit dem 22. Lebensmonat. Erst die Teilung (oder Alleinerziehen) bringt im Plan die 24; die Verlängerung
  nach § 2 Abs 5a VKG, wenn der andere Elternteil keinen Anspruch hat, kennt der Plan nicht.
* **Jeder Teil mindestens zwei Monate (`teile_mindestens_zwei_monate`):** In einem zulässigen Plan ist jeder
  Karenzteil mindestens zwei Monate lang.
* **Höchstens zwei Wechsel (`hoechstens_drei_teile`):** Ein zulässiger Plan hat höchstens drei Teile
  (zweimal geteilt).
* **Gleichzeitig nur ein Monat (`ueberlapp_nur_bei_wechsel`, `ueberlapp_hoechstens_23`):** Die
  gleichzeitige Karenz beider Eltern im Monat des ersten Wechsels ist nur bei mindestens zwei Teilen
  zulässig (`ueberlapp_nur_bei_wechsel`) und verkürzt das Karenzende um einen Monat: Ein zulässiger Plan
  mit gleichzeitiger Karenz endet spätestens mit dem 23. Lebensmonat (`ueberlapp_hoechstens_23`).

**Annahmen:** Der Plan zählt in Lebensmonaten des Kindes; „im Anschluss an das Beschäftigungsverbot“ heißt
im Modell Beginn frühestens nach dem 2. Lebensmonat (acht Wochen, § 5 Abs 1 MSchG); bei Früh-, Mehrlings-
und Kaiserschnittgeburt (zwölf Wochen) ist das ein Parameter `fruehesterBeginn`. Die Karenzteile folgen
unmittelbar aufeinander (§ 3 Abs 1 Satz 3), und die Eltern wechseln einander ab.

## Nicht modelliert

* Der Anspruch, wenn die Mutter keinen Anspruch hat (§ 2 Abs 3, 5a: spätere Inanspruchnahme und Verlängerung auf 24
  Lebensmonate, im Plan nicht geprüft; nur `MSchG.Mutterschutz.karenzEndeMitAbs3a`), die Karenz
  des Adoptiv- und Pflegevaters (§ 5), die Meldefristen im Einzelnen (nur die Dreimonatsfrist als
  Funktion), Beschäftigung während der Karenz (§ 7b), Anrechnung auf dienstzeitabhängige Ansprüche (§ 7c).
* Elternteilzeit des Vaters (§ 8 VKG): Voraussetzungen wortgleich der Mutter (§ 15h MSchG, siehe
  `MSchG.Mutterschutz.teilzeit`), aber hier nicht eigens formalisiert.
* Entlassungsschutz im Einzelnen, Zustimmung des Gerichts (§ 7 Abs 3, verweist auf § 10 Abs 3 bis 7 MSchG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 4, 7 VKG (mit §§ 15, 15a MSchG) | `geteilt_hoechstens_24`, `allein_hoechstens_22`, `ueberlapp_hoechstens_23`, `teile_mindestens_zwei_monate`

namespace AustrianLawLean.VKG.Karenz

/-- Wer nimmt den Karenzteil? -/
inductive Elternteil where
  | mutter
  | vater
  deriving DecidableEq, Repr

/-- Ein Karenzplan der Eltern für ein Kind, in Lebensmonaten. Die Karenzteile folgen unmittelbar
    aufeinander und wechseln zwischen den Eltern ab (§ 3 Abs 1 VKG, § 15a Abs 1 MSchG). -/
structure Plan where
  /-- Wer den ersten Teil nimmt (Information; die Prüfung ist für beide Eltern gleich). -/
  erster : Elternteil
  /-- Der Beginn: Anzahl der vollen Lebensmonate des Kindes vor dem Beginn der Karenz. -/
  beginn : Nat
  /-- Die Längen der Karenzteile in Monaten, abwechselnd die Eltern. -/
  laengen : List Nat
  /-- Gleichzeitige Karenz im Monat des ersten Wechsels (§ 3 Abs 2 VKG, § 15a Abs 2 MSchG). -/
  ueberlapp : Bool := false
  /-- Einer der Elternteile ist alleinerziehend (§ 2 Abs 1a VKG, § 15 Abs 1a MSchG). -/
  alleinerziehend : Bool := false
  deriving DecidableEq, Repr

/-- Summe der Teile in Monaten. -/
def Plan.summe (p : Plan) : Nat := p.laengen.sum

/-- Das Ende der Karenz in Lebensmonaten: Beginn plus Summe, bei gleichzeitiger Karenz um den
    gemeinsamen Monat weniger. -/
def Plan.ende (p : Plan) : Nat := p.beginn + p.summe - (if p.ueberlapp then 1 else 0)

/-- Das späteste erlaubte Ende: 22 Lebensmonate bei nur einem Karenzteil, 24 bei Teilung oder
    Alleinerziehenden (§ 2 Abs 1 und 1a, § 3 Abs 1 VKG); bei gleichzeitiger Karenz ein Monat weniger
    (§ 3 Abs 2 VKG). -/
def Plan.hoechstesEnde (p : Plan) : Nat :=
  (if p.alleinerziehend || 2 ≤ p.laengen.length then 24 else 22) - (if p.ueberlapp then 1 else 0)

/-- Ergebnis der Prüfung eines Karenzplans. -/
inductive Pruefung where
  | zulaessig
  /-- Keine Karenzteile. -/
  | leer
  /-- Beginn vor dem frühesten Zeitpunkt (Ablauf des Beschäftigungsverbots, § 2 Abs 2 VKG). -/
  | zuFruehBeginn
  /-- Mehr als drei Teile, also mehr als zwei Wechsel (§ 3 Abs 1). -/
  | zuVieleTeile
  /-- Ein Karenzteil kürzer als zwei Monate (§ 2 Abs 4, § 3 Abs 1 VKG). -/
  | teilZuKurz
  /-- Gleichzeitige Karenz ohne Wechsel (§ 3 Abs 2). -/
  | ueberlappOhneWechsel
  /-- Das Karenzende liegt nach dem 22. bzw. 24. Lebensmonat. -/
  | zuLang
  deriving DecidableEq, Repr

/-- Prüfung eines Karenzplans nach § 2 und § 3 VKG und §§ 15, 15a MSchG; `fruehesterBeginn` ist der
    erste Lebensmonat nach dem Beschäftigungsverbot der Mutter (2 bei Normalgeburt). -/
def pruefung (fruehesterBeginn : Nat) (p : Plan) : Pruefung :=
  if p.laengen.length = 0 then .leer
  else if p.beginn < fruehesterBeginn then .zuFruehBeginn
  else if 3 < p.laengen.length then .zuVieleTeile
  else if p.laengen.any (fun l => decide (l < 2)) then .teilZuKurz
  else if p.ueberlapp && p.laengen.length < 2 then .ueberlappOhneWechsel
  else if p.hoechstesEnde < p.ende then .zuLang
  else .zulaessig

/-- Hilfssatz: Was „zulässig“ bedeutet, Bedingung für Bedingung. -/
theorem zulaessig_bedingungen (f : Nat) (p : Plan) (h : pruefung f p = .zulaessig) :
    p.laengen.length ≠ 0 ∧ ¬ p.beginn < f ∧ ¬ 3 < p.laengen.length ∧
    (p.laengen.any fun l => decide (l < 2)) = false ∧
    (p.ueberlapp = true → 2 ≤ p.laengen.length) ∧ ¬ p.hoechstesEnde < p.ende := by
  unfold pruefung at h
  repeat' split at h
  all_goals try (simp at h; done)
  rename_i h1 h2 h3 h4 h5 h6
  refine ⟨h1, h2, h3, by simpa using h4, ?_, h6⟩
  intro ho
  simp [ho] at h5
  omega

/-- Befund: Zulässig heißt immer auch höchstens 24 Monate (bei gleichzeitiger Karenz höchstens 23). -/
theorem geteilt_hoechstens_24 (f : Nat) (p : Plan) (h : pruefung f p = .zulaessig) : p.ende ≤ 24 := by
  have := (zulaessig_bedingungen f p h).2.2.2.2.2
  unfold Plan.hoechstesEnde Plan.ende at this
  unfold Plan.ende
  by_cases hu : p.ueberlapp = true <;> by_cases hl : (p.alleinerziehend || 2 ≤ p.laengen.length) = true <;>
    simp [hu, hl] at this ⊢ <;> omega

/-- Befund: Ein zulässiger Plan mit nur einem Karenzteil endet ohne Alleinerziehende spätestens mit dem
    22. Lebensmonat. -/
theorem allein_hoechstens_22 (f : Nat) (p : Plan) (h : pruefung f p = .zulaessig)
    (h1 : p.laengen.length = 1) (ha : p.alleinerziehend = false) : p.ende ≤ 22 := by
  have := (zulaessig_bedingungen f p h).2.2.2.2.2
  unfold Plan.hoechstesEnde Plan.ende at this
  unfold Plan.ende
  by_cases hu : p.ueberlapp = true <;> simp [hu, h1, ha] at this ⊢ <;> omega

/-- Befund: Jeder Karenzteil eines zulässigen Plans dauert mindestens zwei Monate. -/
theorem teile_mindestens_zwei_monate (f : Nat) (p : Plan) (h : pruefung f p = .zulaessig) :
    ∀ l ∈ p.laengen, 2 ≤ l := by
  intro l hl
  have := (zulaessig_bedingungen f p h).2.2.2.1
  by_cases hc : 2 ≤ l
  · exact hc
  · have h2 : (p.laengen.any fun l => decide (l < 2)) = true := by
      simp only [List.any_eq_true, decide_eq_true_eq]
      exact ⟨l, hl, by omega⟩
    simp [h2] at this

/-- Befund: Ein zulässiger Plan hat höchstens drei Teile (zweimal geteilt). -/
theorem hoechstens_drei_teile (f : Nat) (p : Plan) (h : pruefung f p = .zulaessig) :
    p.laengen.length ≤ 3 := by
  have := (zulaessig_bedingungen f p h).2.2.1
  omega

/-- Befund: Gleichzeitige Karenz ist in einem zulässigen Plan nur bei mindestens zwei Teilen möglich. -/
theorem ueberlapp_nur_bei_wechsel (f : Nat) (p : Plan) (h : pruefung f p = .zulaessig)
    (ho : p.ueberlapp = true) : 2 ≤ p.laengen.length :=
  (zulaessig_bedingungen f p h).2.2.2.2.1 ho

/-- Befund (§ 3 Abs 2 VKG, § 15a Abs 2 MSchG): Bei gleichzeitiger Karenz im Wechselmonat endet ein
    zulässiger Plan spätestens mit dem 23. Lebensmonat. -/
theorem ueberlapp_hoechstens_23 (f : Nat) (p : Plan) (h : pruefung f p = .zulaessig)
    (ho : p.ueberlapp = true) : p.ende ≤ 23 := by
  have h1 := (zulaessig_bedingungen f p h).2.2.2.2.2
  have h2 := ueberlapp_nur_bei_wechsel f p h ho
  unfold Plan.hoechstesEnde Plan.ende at h1
  unfold Plan.ende
  simp [ho, h2] at h1 ⊢
  omega

/-- Beispiele, alle Ausgänge: Beginn nach zwei Monaten, Mutter zehn und Vater zwölf Monate enden mit dem
    24. Lebensmonat und sind zulässig; die Mutter allein höchstens 20 Monate (Ende 22), als
    Alleinerziehende 22 (Ende 24); ein Teil von einem Monat ist zu kurz; vier Teile sind zu viele;
    bei gleichzeitiger Karenz im Wechselmonat endet das Ganze einen Monat früher. -/
example :
    pruefung 2 ⟨.mutter, 2, [10, 12], false, false⟩ = .zulaessig ∧
    pruefung 2 ⟨.mutter, 2, [20], false, false⟩ = .zulaessig ∧
    pruefung 2 ⟨.mutter, 2, [21], false, false⟩ = .zuLang ∧
    pruefung 2 ⟨.mutter, 2, [22], false, true⟩ = .zulaessig ∧
    pruefung 2 ⟨.mutter, 2, [10, 13], true, false⟩ = .zuLang ∧
    pruefung 2 ⟨.mutter, 2, [10, 12], true, false⟩ = .zulaessig ∧
    pruefung 2 ⟨.mutter, 2, [10, 1], false, false⟩ = .teilZuKurz ∧
    pruefung 2 ⟨.mutter, 2, [4, 4, 4, 4], false, false⟩ = .zuVieleTeile ∧
    pruefung 2 ⟨.mutter, 1, [10], false, false⟩ = .zuFruehBeginn ∧
    pruefung 2 ⟨.mutter, 2, [10], true, false⟩ = .ueberlappOhneWechsel ∧
    pruefung 2 ⟨.mutter, 2, [], false, false⟩ = .leer := by
  decide

/-- Aufgeschobene Karenz (§ 4 Abs 1 VKG, § 15b Abs 1 MSchG): Drei Monate dürfen aufgeschoben werden,
    wenn die Karenz spätestens mit Ablauf des 19. Lebensmonats (nur ein Elternteil) bzw. 21. (Teilung,
    Alleinerziehende oder kein Anspruch des anderen Elternteils, § 15 Abs 3a MSchG, § 2 Abs 5a VKG) bzw.
    18. Lebensmonats (beide Eltern schieben auf) endete. -/
def aufschiebenMoeglich (karenzEnde : Nat) (verlaengertAuf24 beideSchiebenAuf : Bool) : Bool :=
  decide (karenzEnde ≤ (if beideSchiebenAuf then 18 else if verlaengertAuf24 then 21 else 19))

example :
    aufschiebenMoeglich 19 false false = true ∧ aufschiebenMoeglich 20 false false = false ∧
    aufschiebenMoeglich 21 true false = true ∧ aufschiebenMoeglich 19 true true = false ∧
    aufschiebenMoeglich 18 true true = true := by
  decide

/-- Karenzmeldung (§ 2 Abs 5 VKG, bei späterem Antritt): spätestens drei Monate vor dem Antritt. -/
def meldungRechtzeitig (monateVorAntritt : Nat) : Bool := decide (3 ≤ monateVorAntritt)

/-- § 7 Abs 1 Satz 2 VKG: Der Kündigungs- und Entlassungsschutz beginnt mit der Bekanntgabe, frühestens
    jedoch vier Monate vor dem Antritt (hier: wie viele Monate vor Antritt der Schutz besteht, wenn die
    Bekanntgabe `bekanntgabeMonateVorAntritt` Monate vor Antritt erfolgt; „nicht vor Geburt“ nicht
    modelliert). -/
def schutzMonateVorAntritt (bekanntgabeMonateVorAntritt : Nat) : Nat := min 4 bekanntgabeMonateVorAntritt

/-- Befund: Der Kündigungsschutz vor Antritt der Karenz dauert nie länger als vier Monate. -/
theorem schutz_vor_antritt_hoechstens_vier (b : Nat) : schutzMonateVorAntritt b ≤ 4 := by
  unfold schutzMonateVorAntritt; omega

example : meldungRechtzeitig 3 = true ∧ meldungRechtzeitig 2 = false ∧
    schutzMonateVorAntritt 6 = 4 ∧ schutzMonateVorAntritt 2 = 2 := by decide

end AustrianLawLean.VKG.Karenz
