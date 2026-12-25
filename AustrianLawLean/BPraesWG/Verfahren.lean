import AustrianLawLean.BPraesWG.Ergebnis
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Bundespräsidentenwahl: Ausschreibung, Einspruch und Kundmachung (§§ 1, 16 und 22 BPräsWG)

Fassung: RIS, § 1 (`NOR40137005`), § 16 (`NOR12017071`) und § 22 (`NOR12007275`) des Bundespräsidentenwahlgesetzes
1971 (Gesetzesnummer 10000494), abgerufen am 25. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des
Bundes (RIS), CC BY 4.0. Keine Rechtsauskunft. Siehe README.

§ 1 Abs 1: „Die Verordnung hat den Wahltag zu enthalten, der von der Bundesregierung im Einvernehmen mit dem
Hauptausschuß des Nationalrates auf einen Sonntag oder einen gesetzlichen Feiertag festzusetzen ist. Die
Verordnung hat weiters den Tag zu bestimmen, der als Stichtag gilt. Dieser darf jedoch nicht vor dem Tag der
Wahlausschreibung liegen.“

§ 16 Abs 1: „Dem zustellungsbevollmächtigten Vertreter eines behördlich veröffentlichten Wahlvorschlags (§ 9)
steht es frei, gegen die ziffernmäßigen Ermittlungen einer Landeswahlbehörde innerhalb von achtundvierzig Stunden
nach der gemäß § 15 erfolgten Verlautbarung bei der Bundeswahlbehörde schriftlich Einspruch zu erheben.“

§ 16 Abs 2: „In den Einsprüchen ist hinreichend glaubhaft zu machen, warum und inwiefern die ziffernmäßigen
Ermittlungen der Landeswahlbehörde nicht den Bestimmungen dieses Bundesgesetzes entsprechen. Fehlt diese
Begründung, so kann der Einspruch ohne weitere Überprüfung abgewiesen werden.“

§ 16 Abs 3 und 4: Bei hinlänglich begründetem Einspruch überprüft die Bundeswahlbehörde; „Ergibt sich aus diesen
Schriftstücken die Unrichtigkeit der Ermittlung, so hat die Bundeswahlbehörde die Ermittlung richtigzustellen“;
andernfalls weist sie den Einspruch ab.

§ 22: „Wurde eine Wahlanfechtung (§ 21 Abs. 2) nicht eingebracht oder ihr vom Verfassungsgerichtshofe nicht
stattgegeben, so hat der Bundeskanzler nunmehr das Ergebnis der Wahl des Bundespräsidenten unverzüglich im
Bundesgesetzblatte kundzumachen.“

## Geltungsbeginn

§ 28 Abs 7 (`NOR40256589`): § 1 Abs 1 in der Fassung BGBl. I Nr. 12/2012 tritt mit 1. April 2012 in Kraft.
§ 28 Abs 1: § 16 Abs 1, 5 und 6 in der Fassung BGBl. I Nr. 159/1998 mit 1. Jänner 1999. `verordnungEntspricht`
gibt für eine Verordnung vor dem 1. April 2012 `none`. `einspruchsweg` und `kundzumachen` rechnen mit
Tageszahlen, die erst 2000 beginnen: Jeder Tag, den sie ausdrücken können, liegt nach dem 1. Jänner 1999; frühere
Verlautbarungen sind keine Eingabe.

## Rechtsprechung

Abgefragt (25. 12. 2026) mit `ris.py judikatur "BundespräsidentenwahlG 1971 §1" --gericht Vfgh` und `… §16`: je
0 Rechtssätze.

## Befunde

* Die Überprüfung nach § 16 Abs 3 setzt einen zulässigen und begründeten Einspruch voraus
  (`richtigstellung_auf_dem_weg`).

## Nicht modelliert

* § 1 Abs 2 (Anschlag in den Gemeinden); das Einvernehmen mit dem Hauptausschuss ist eine Tatsache.
* § 15 (Verlautbarung der Landeswahlbehörden), § 16 Abs 5 und 6 (Feststellung der Bundeswahlbehörde).
* Die Anfechtung selbst (§ 21 Abs 2) steht in `BPraesWG/Ergebnis.lean`.
* Die 48 Stunden rechnet das Modell nach der Uhr (2880 Minuten); die Zeitumstellung bleibt außer Betracht. Ein
  Ende am Sonntag verschiebt sich nicht (§ 24 Abs 1 BPräsWG mit § 123 Abs 1 NRWO).
-/

-- Modultabelle: §§ 1, 16 und 22 BPräsWG (Wahltag und Stichtag, Einspruch gegen die Ermittlungen, Kundmachung) | `richtigstellung_auf_dem_weg`, `nach_anfechtungsfrist`

namespace AustrianLawLean.BPraesWG.Verfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.WertungSchnittstelle

/-! ## Wahlausschreibung (§ 1 Abs 1) -/

/-- § 1 Abs 1: Ein Wahltag ist ein Sonntag oder ein gesetzlicher Feiertag (Liste des § 7 Abs 2 ARG, Lesart). -/
def wahltagZulaessig (d : Datum) : Bool := ARG.Feiertage.istSonntag d || ARG.Feiertage.istFeiertag d

/-- § 1 Abs 1: Entspricht die Verordnung den Sätzen 2 bis 4? `stichtag` ist der in ihr bestimmte Tag. `none`, wenn
    sie vor dem 1. April 2012 erlassen wurde. -/
def verordnungEntspricht (ausschreibung wahltag stichtag : Datum) (einvernehmen : Bool) : Option Bool :=
  if ausschreibung.lt ⟨2012, 4, 1⟩ then none
  else some (wahltagZulaessig wahltag && einvernehmen && ausschreibung.le stichtag)

/-- **Satz (§ 1 Abs 1 Satz 4):** Liegt der Stichtag vor der Ausschreibung, entspricht die Verordnung nicht. -/
theorem stichtag_vor_ausschreibung (a w s : Datum) (e : Bool) (h : a.le s = false) :
    verordnungEntspricht a w s e ≠ some true := by
  unfold verordnungEntspricht
  split <;> simp [h]

example : wahltagZulaessig ⟨2028, 4, 23⟩ = true ∧ wahltagZulaessig ⟨2028, 4, 24⟩ = false ∧
    wahltagZulaessig ⟨2028, 10, 26⟩ = true := by decide

example : verordnungEntspricht ⟨2028, 2, 14⟩ ⟨2028, 4, 23⟩ ⟨2028, 2, 14⟩ true = some true ∧
    verordnungEntspricht ⟨2028, 2, 14⟩ ⟨2028, 4, 23⟩ ⟨2028, 2, 13⟩ true = some false ∧
    verordnungEntspricht ⟨2028, 2, 14⟩ ⟨2028, 4, 24⟩ ⟨2028, 2, 14⟩ true = some false ∧
    verordnungEntspricht ⟨2028, 2, 14⟩ ⟨2028, 4, 23⟩ ⟨2028, 2, 14⟩ false = some false ∧
    verordnungEntspricht ⟨2012, 3, 31⟩ ⟨2012, 4, 22⟩ ⟨2012, 3, 31⟩ true = none := by decide

example : verordnungEntspricht ⟨2028, 2, 14⟩ ⟨2028, 4, 23⟩ ⟨2028, 2, 13⟩ true ≠ some true :=
  stichtag_vor_ausschreibung _ _ _ _ (by decide)

example : verordnungEntspricht ⟨2012, 4, 1⟩ ⟨2012, 4, 22⟩ ⟨2012, 4, 1⟩ true = some true := by decide

/-! ## Einspruch gegen die Ermittlungen (§ 16) -/

/-- Ein Einspruch. `eingang` in Minuten (Tageszahl mal 1440 plus Uhrzeit). -/
structure Einspruch where
  /-- Vom zustellungsbevollmächtigten Vertreter eines veröffentlichten Wahlvorschlags. -/
  vomVertreter : Bool
  schriftlich : Bool
  /-- Gegen die ziffernmäßigen Ermittlungen einer Landeswahlbehörde. -/
  gegenZiffern : Bool
  eingang : Nat
  /-- § 16 Abs 2: hinreichend glaubhaft gemacht, warum und inwiefern. -/
  begruendet : Wertung
  deriving DecidableEq, Repr

/-- Wohin ein Einspruch führt. -/
inductive Ausgang where
  | unzulaessig
  /-- § 16 Abs 2 Satz 2: kann ohne weitere Überprüfung abgewiesen werden. -/
  | abweisungOhnePruefungMoeglich
  | richtigstellen
  | abweisen
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Ausgang := Verfeinerbar.flach .offen

/-- Die feststehenden Voraussetzungen des § 16 Abs 1. Die Frist läuft 48 Stunden ab der Verlautbarung (Ende
    eingeschlossen); ein Einspruch vor der Verlautbarung ist nicht „nach“ ihr (Lesart). -/
def zulaessig (verlautbarung : Nat) (e : Einspruch) : Bool :=
  e.vomVertreter && e.schriftlich && e.gegenZiffern && decide (verlautbarung ≤ e.eingang) &&
    decide (e.eingang ≤ verlautbarung + 48 * 60)

/-- § 16 Abs 1 bis 4. `unrichtig`: aus den Schriftstücken der Bundeswahlbehörde ergibt sich die Unrichtigkeit. -/
def einspruchsweg (verlautbarung : Nat) (e : Einspruch) (unrichtig : Wertung) : Ausgang :=
  if !zulaessig verlautbarung e then .unzulaessig
  else match e.begruendet with
    | .nein => .abweisungOhnePruefungMoeglich
    | .offen => .offen
    | .ja => match unrichtig with
      | .ja => .richtigstellen
      | .nein => .abweisen
      | .offen => .offen

/-- **Satz (§ 16 Abs 1 bis 3):** Auf dem Weg des Abs 3 ergibt das Modell eine Richtigstellung nur bei zulässigem,
    begründetem Einspruch und feststehender Unrichtigkeit. Ob die Bundeswahlbehörde einen unbegründeten Einspruch
    trotzdem prüfen und richtigstellen darf, ist damit nicht verneint (Abs 2: „kann … abgewiesen werden“). -/
theorem richtigstellung_auf_dem_weg (v : Nat) (e : Einspruch) (u : Wertung)
    (h : einspruchsweg v e u = .richtigstellen) :
    zulaessig v e = true ∧ e.begruendet = .ja ∧ u = .ja := by
  unfold einspruchsweg at h
  rcases hz : zulaessig v e <;> simp [hz] at h
  rcases hb : e.begruendet <;> simp [hb] at h
  cases u <;> simp at h
  exact ⟨rfl, rfl, rfl⟩

/-- Verlautbarung am Sonntag, 23. April 2028, 19.00 Uhr. -/
def beispielVerlautbarung : Nat := AVG.Fristen.tagNr 2028 4 23 * 1440 + 19 * 60

/-- Ein begründeter Einspruch, genau 48 Stunden nach der Verlautbarung. -/
def beispielEinspruch : Einspruch :=
  { vomVertreter := true, schriftlich := true, gegenZiffern := true,
    eingang := beispielVerlautbarung + 2880, begruendet := .ja }

example : einspruchsweg beispielVerlautbarung beispielEinspruch .ja = .richtigstellen ∧
    einspruchsweg beispielVerlautbarung beispielEinspruch .nein = .abweisen ∧
    einspruchsweg beispielVerlautbarung beispielEinspruch .offen = .offen ∧
    einspruchsweg beispielVerlautbarung { beispielEinspruch with eingang := beispielVerlautbarung + 2881 } .ja =
      .unzulaessig ∧
    einspruchsweg beispielVerlautbarung { beispielEinspruch with eingang := beispielVerlautbarung - 1 } .ja =
      .unzulaessig ∧
    einspruchsweg beispielVerlautbarung { beispielEinspruch with begruendet := .nein } .ja =
      .abweisungOhnePruefungMoeglich ∧
    einspruchsweg beispielVerlautbarung { beispielEinspruch with begruendet := .offen } .ja = .offen := by decide

example : einspruchsweg beispielVerlautbarung { beispielEinspruch with vomVertreter := false } .ja = .unzulaessig ∧
    einspruchsweg beispielVerlautbarung { beispielEinspruch with schriftlich := false } .ja = .unzulaessig ∧
    einspruchsweg beispielVerlautbarung { beispielEinspruch with gegenZiffern := false } .ja = .unzulaessig := by
  decide

example : zulaessig beispielVerlautbarung { beispielEinspruch with eingang := beispielVerlautbarung } = true := by
  decide

/-- **Satz:** Eine Entscheidung der offenen Wertung `unrichtig` ändert keinen entschiedenen Ausgang. -/
theorem einspruchsweg_monoton (v : Nat) (e : Einspruch) : Monoton (einspruchsweg v e) := by
  intro u u' h
  have h' : u = .offen ∨ u = u' := h
  rcases h' with h' | h'
  · subst h'
    change einspruchsweg v e .offen = .offen ∨ einspruchsweg v e .offen = einspruchsweg v e u'
    unfold einspruchsweg
    split
    · exact Or.inr rfl
    · cases e.begruendet <;> simp
  · subst h'; exact Or.inr rfl

example : beispielEinspruch.begruendet = .ja :=
  (richtigstellung_auf_dem_weg beispielVerlautbarung beispielEinspruch .ja (by decide)).2.1

/-! ## Kundmachung durch den Bundeskanzler (§ 22) -/

/-- Stand einer Wahlanfechtung nach § 21 Abs 2. -/
inductive Anfechtung where
  | keine
  | anhaengig
  /-- Der Verfassungsgerichtshof hat ihr nicht stattgegeben. -/
  | nichtStattgegeben
  | stattgegeben
  deriving DecidableEq, Repr

/-- § 22: Ist das Ergebnis jetzt kundzumachen? `verlautbarung` (die nach § 21 Abs 1) und `heute` als Tageszahl.
    Nach stattgegebener Anfechtung sagt § 22 nichts (`none`). Dass keine Anfechtung
    eingebracht wurde, steht erst nach Ablauf der Anfechtungsfrist fest (§ 21 Abs 2). -/
def kundzumachen (verlautbarung heute : Nat) : Anfechtung → Option Bool
  | .keine => some (decide (Ergebnis.anfechtungsfristEnde verlautbarung < heute))
  | .anhaengig => some false
  | .nichtStattgegeben => some true
  | .stattgegeben => none

/-- **Satz (§§ 21, 22):** Ohne Anfechtung ist ab dem achten Tag nach der Verlautbarung kundzumachen. -/
theorem nach_anfechtungsfrist (v h : Nat) : kundzumachen v h .keine = some true ↔ v + 8 ≤ h := by
  unfold kundzumachen Ergebnis.anfechtungsfristEnde
  rw [Option.some.injEq, decide_eq_true_iff]
  omega

example : kundzumachen 100 107 .keine = some false ∧ kundzumachen 100 108 .keine = some true ∧
    kundzumachen 100 200 .anhaengig = some false ∧ kundzumachen 100 101 .nichtStattgegeben = some true ∧
    kundzumachen 100 200 .stattgegeben = none := by decide

example : kundzumachen 100 108 .keine = some true := (nach_anfechtungsfrist 100 108).2 (by decide)

end AustrianLawLean.BPraesWG.Verfahren
