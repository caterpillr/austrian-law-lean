import AustrianLawLean.BVG.Verfassungsgesetz

/-!
# Der Bundesrat im Gesetzgebungsverfahren (Art 42 und Art 44 Abs 2 B-VG)

Fassung: RIS, 4. Dezember 2026, CC BY 4.0. Bundes-Verfassungsgesetz Art 42 `NOR40094600`, Art 44
`NOR40045767`, Art 34 `NOR40045879`.

* **Art 42 Abs 2 B-VG:** „Ein Gesetzesbeschluss kann, soweit nicht verfassungsgesetzlich anderes
  bestimmt ist, nur dann beurkundet und kundgemacht werden, wenn der Bundesrat gegen diesen Beschluss
  keinen mit Gründen versehenen Einspruch erhoben hat.“
* **Art 42 Abs 3 B-VG:** „Dieser Einspruch muss dem Nationalrat binnen acht Wochen nach Einlangen des
  Gesetzesbeschlusses beim Bundesrat von dessen Vorsitzenden schriftlich übermittelt werden; er ist
  dem Bundeskanzler zur Kenntnis zu bringen.“
* **Art 42 Abs 4 B-VG:** „Wiederholt der Nationalrat seinen ursprünglichen Beschluss bei Anwesenheit
  von mindestens der Hälfte der Mitglieder, so ist dieser zu beurkunden und kundzumachen. Beschließt
  der Bundesrat, keinen Einspruch zu erheben, oder wird innerhalb der im Abs. 3 festgesetzten Frist
  kein mit Begründung versehener Einspruch erhoben, so ist der Gesetzesbeschluss zu beurkunden und
  kundzumachen.“
* **Art 42 Abs 5 B-VG** (Auszug): „Insoweit Gesetzesbeschlüsse des Nationalrates die Geschäftsordnung
  des Nationalrates, die Auflösung des Nationalrates, […] ein Bundesfinanzgesetz, […] oder die
  Genehmigung eines Bundesrechnungsabschlusses betreffen, steht dem Bundesrat keine Mitwirkung zu.“
* **Art 44 Abs 2 B-VG:** „Verfassungsgesetze oder in einfachen Gesetzen enthaltene
  Verfassungsbestimmungen, durch die die Zuständigkeit der Länder in Gesetzgebung oder Vollziehung
  eingeschränkt wird, bedürfen überdies der in Anwesenheit von mindestens der Hälfte der Mitglieder
  und mit einer Mehrheit von zwei Dritteln der abgegebenen Stimmen zu erteilenden Zustimmung des
  Bundesrates.“
* **Art 34 Abs 3 B-VG:** „Die Zahl der demnach von jedem Land zu entsendenden Mitglieder wird vom
  Bundespräsidenten nach jeder allgemeinen Volkszählung festgesetzt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

VfGH (abgefragt: `ris.py judikatur "B-VG Art42" --gericht Vfgh`): VfGH G212/03
(ECLI:AT:VFGH:2004:G212.2003, 13. 3. 2004), Leitsatz: „keine relevante Verletzung der Bestimmungen der
Geschäftsordnung des Bundesrates hinsichtlich der Behandlung von Gesetzesbeschlüssen des Nationalrates
im Bundesrat“. Das betrifft die Geschäftsordnung des Bundesrates, nicht das Modell. VfGH G270/01 ua
(ECLI:AT:VFGH:2002:G270.2001) nennt Art 42 Abs 5 und Art 44 Abs 3 B-VG unter den Normen (Bundesfinanzgesetz,
Verfügung über Bundesvermögen); eine Aussage über das Modell lässt sich daraus nicht ableiten.

## Befunde

* **Der Bundesrat kann ein einfaches Gesetz nicht endgültig verhindern
  (`einspruch_ist_nur_aufschiebend`):** Ein wirksamer Einspruch hält den Gesetzesbeschluss nur so
  lange auf, bis der Nationalrat bei Anwesenheit von mindestens der Hälfte der Mitglieder (92 von 183)
  seinen Beschluss wiederholt. Eine Zweidrittelmehrheit verlangt Art 42 Abs 4 dafür nicht.
* **Ohne Wiederholung hält der Einspruch (`ohne_beharrung_haelt_einspruch`).**
* **Der Einspruch hat Form und Frist (`einspruch_nach_frist_wirkungslos`,
  `einspruch_ohne_gruende_wirkungslos`):** Ein Einspruch ohne Gründe oder nach acht Wochen (im Modell
  56 Tage) verhindert nichts; der Gesetzesbeschluss ist zu beurkunden.
* **Art 42 Abs 5 nimmt zehn Gegenstände aus (`keine_mitwirkung_bei_ausnahmen`):** Bei ihnen steht dem
  Bundesrat kein Einspruchsrecht zu. Art 42 Abs 5 ist ein Ausnahmekatalog, kein Zustimmungsrecht.
* **Das Zustimmungsrecht des Art 44 Abs 2 ist ein echtes Veto (`zustimmung_ohne_zweidrittel_fehlt`):**
  Verfassungsbestimmungen, die Länderzuständigkeiten einschränken, brauchen die Zustimmung des
  Bundesrates mit Präsenz von mindestens der Hälfte und Zweidrittelmehrheit; hier gibt es keine
  Wiederholung durch den Nationalrat (siehe `Gesetzgebung.bundesrat_kann_laenderverfassung_verhindern`).
* **Dieselbe Regel wie im Nationalrat (`zweidrittel_wie_nationalrat`):** Art 44 Abs 2 verwendet die
  Regel des Art 44 Abs 1; mit der Mitgliederzahl des Nationalrates ist sie `Verfassungsgesetz.beschlossen`.
* **Die Mitgliederzahl des Bundesrates steht nicht im B-VG:** Art 34 Abs 2 und 3 bestimmen nur das
  Verhältnis und die Festsetzung durch den Bundespräsidenten nach jeder Volkszählung; `mitgliederBR`
  ist deshalb ein Parameter.

**Annahmen:** (1) Acht Wochen sind 56 Tage ab Einlangen; die genaue Fristberechnung und der Beginn
(unverzügliche Übermittlung nach Art 42 Abs 1) sind nicht modelliert. (2) Der Beharrungsbeschluss des
Nationalrates wird als Parameter `some anwesende` übergeben; seine Mehrheitserfordernisse (die des
ursprünglichen Beschlusses) sind in diesem Parameter enthalten und nicht modelliert.

## Nicht modelliert

* Die Geschäftsordnung des Bundesrates, Ausschüsse, Verlangen auf Volksabstimmung (siehe
  `Gesetzgebung`), Art 42a (Zustimmung der Länder), Art 42 Abs 2 „soweit nicht verfassungsgesetzlich
  anderes bestimmt ist“ (weitere Zustimmungsrechte, etwa Art 44 Abs 2).
* Das Zusammentreffen von Art 42 Abs 5 und Art 44 Abs 2: Das Modell wendet Abs 5 nur auf das
  Einspruchsrecht an (`keine_mitwirkung_bei_ausnahmen`), nicht auf das Zustimmungsrecht.
* Der Einspruch als Beschluss (Mehrheit im Bundesrat), Wirkung eines Einspruchs gegen einen
  Gesetzesbeschluss, der später zurückgezogen wird.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BVG.Bundesrat

open Verfassungsgesetz (mitglieder)

/-- Art 42 Abs 3: acht Wochen sind im Modell 56 Tage. -/
def einspruchsfristTage : Nat := 56

/-- Ein Einspruch des Bundesrates (Art 42 Abs 2 und 3). -/
structure Einspruch where
  /-- Tage zwischen dem Einlangen des Gesetzesbeschlusses beim Bundesrat und der Übermittlung des
      Einspruchs an den Nationalrat (Art 42 Abs 3). -/
  tageBisUebermittlung : Nat
  /-- „mit Gründen versehen“ (Art 42 Abs 2). -/
  mitGruenden : Bool

/-- Ein Einspruch ist wirksam, wenn er mit Gründen versehen ist und binnen acht Wochen übermittelt
    wurde (Art 42 Abs 2, 3 und 4 Satz 2). -/
def Einspruch.wirksam (e : Einspruch) : Bool :=
  e.mitGruenden && decide (e.tageBisUebermittlung ≤ einspruchsfristTage)

/-- Was der Bundesrat tut (Art 42 Abs 4 Satz 2). -/
inductive Haltung where
  /-- „Beschließt der Bundesrat, keinen Einspruch zu erheben“. -/
  | keinEinspruchBeschlossen
  /-- Der Bundesrat erhebt Einspruch (wirksam oder nicht, siehe `Einspruch.wirksam`). -/
  | einspruch (e : Einspruch)
  /-- Der Bundesrat tut nichts; die Frist läuft ab. -/
  | schweigt

/-- Art 42 Abs 5: die Gegenstände, bei denen dem Bundesrat „keine Mitwirkung“ zusteht. -/
inductive Ausnahme where
  /-- Die Geschäftsordnung des Nationalrates. -/
  | geschaeftsordnungNationalrat
  /-- Die Auflösung des Nationalrates. -/
  | aufloesungNationalrat
  /-- Ein Bundesgesetz mit näheren Bestimmungen über Bundesfinanzrahmengesetz, Bundesfinanzgesetz und
      die sonstige Haushaltsführung des Bundes. -/
  | haushaltsfuehrung
  /-- Ein Bundesfinanzrahmengesetz. -/
  | bundesfinanzrahmengesetz
  /-- Ein Bundesfinanzgesetz. -/
  | bundesfinanzgesetz
  /-- Eine vorläufige Vorsorge im Sinne von Art 51a Abs 4. -/
  | vorlaeufigeVorsorge
  /-- Eine Verfügung über Bundesvermögen. -/
  | verfuegungBundesvermoegen
  /-- Die Übernahme oder Umwandlung einer Haftung des Bundes. -/
  | haftungDesBundes
  /-- Das Eingehen oder die Umwandlung einer Finanzschuld des Bundes. -/
  | finanzschuldDesBundes
  /-- Die Genehmigung eines Bundesrechnungsabschlusses. -/
  | bundesrechnungsabschluss
  deriving DecidableEq, Repr

/-- Art 42 Abs 5: Hat der Beschluss einen dieser Gegenstände (`some`), steht dem Bundesrat keine
    Mitwirkung (kein Einspruch) zu. Ob der Beschluss „insoweit“ einen Ausnahmegegenstand betrifft, ist
    Parameter. -/
def einspruchsrecht (a : Option Ausnahme) : Bool := a.isNone

/-- Ausgang des Verfahrens vor dem Bundesrat nach Art 42. -/
inductive Ausgang where
  /-- Der Gesetzesbeschluss ist (im Hinblick auf Art 42) zu beurkunden und kundzumachen. -/
  | keinHindernis
  /-- Ein wirksamer Einspruch steht; ohne Wiederholungsbeschluss darf der Gesetzesbeschluss nicht
      beurkundet und kundgemacht werden (Art 42 Abs 2). Das ist nicht „endgültig abgelehnt“. -/
  | einspruchHindert
  deriving DecidableEq, Repr

/-- Art 42 Abs 2 bis 5. `ausnahme`: Gegenstand nach Abs 5 (`none`: keiner). `haltung`: Verhalten des
    Bundesrates. `beharrung`: `some a`, wenn der Nationalrat seinen Beschluss bei `a` Anwesenden
    wiederholt (Abs 4 Satz 1; die Mehrheit ist nicht modelliert), sonst `none`. -/
def ausgang (ausnahme : Option Ausnahme) (haltung : Haltung) (beharrung : Option Nat) : Ausgang :=
  if einspruchsrecht ausnahme = false then .keinHindernis
  else match haltung with
    | .einspruch e =>
      if e.wirksam then
        (match beharrung with
         | some a => if 2 * a ≥ mitglieder then .keinHindernis else .einspruchHindert
         | none => .einspruchHindert)
      else .keinHindernis
    | _ => .keinHindernis

/-- Der Einspruch ist nur aufschiebend: Wiederholt der Nationalrat seinen Beschluss bei Anwesenheit
    von mindestens der Hälfte der Mitglieder, ist der Gesetzesbeschluss zu beurkunden, gleich was der
    Bundesrat getan hat. (Im Modell gilt das für Beschlüsse, bei denen Art 42 Abs 4 maßgeblich ist; die
    Zustimmung nach Art 44 Abs 2 ist ein eigener Schritt, siehe `zustimmungErteilt`.) -/
theorem einspruch_ist_nur_aufschiebend (ausnahme : Option Ausnahme) (h : Haltung) (a : Nat)
    (ha : 2 * a ≥ mitglieder) : ausgang ausnahme h (some a) = .keinHindernis := by
  unfold ausgang
  split
  · rfl
  · cases h with
    | einspruch e => simp only []; split <;> simp
    | keinEinspruchBeschlossen => rfl
    | schweigt => rfl

/-- Ohne Wiederholungsbeschluss hält ein wirksamer Einspruch den Gesetzesbeschluss auf. -/
theorem ohne_beharrung_haelt_einspruch (e : Einspruch) (hw : e.wirksam = true) :
    ausgang none (.einspruch e) none = .einspruchHindert := by
  simp [ausgang, einspruchsrecht, hw]

/-- Bei zu wenigen Anwesenden (weniger als die Hälfte) bleibt der Einspruch bestehen. -/
theorem beharrung_zu_wenig_anwesend (e : Einspruch) (hw : e.wirksam = true) (a : Nat)
    (ha : 2 * a < mitglieder) : ausgang none (.einspruch e) (some a) = .einspruchHindert := by
  have : ¬ (2 * a ≥ mitglieder) := by omega
  simp [ausgang, einspruchsrecht, hw, this]

/-- Ein Einspruch nach Ablauf von acht Wochen (hier: mehr als 56 Tage) verhindert nichts. -/
theorem einspruch_nach_frist_wirkungslos (g : Bool) (t : Nat) (ht : 56 < t) (b : Option Nat) :
    ausgang none (.einspruch ⟨t, g⟩) b = .keinHindernis := by
  have : ¬ (t ≤ einspruchsfristTage) := by simp [einspruchsfristTage]; omega
  simp [ausgang, einspruchsrecht, Einspruch.wirksam, this]

/-- Ein Einspruch ohne Gründe verhindert nichts. -/
theorem einspruch_ohne_gruende_wirkungslos (t : Nat) (b : Option Nat) :
    ausgang none (.einspruch ⟨t, false⟩) b = .keinHindernis := by
  simp [ausgang, einspruchsrecht, Einspruch.wirksam]

/-- Art 42 Abs 5: Bei einem Ausnahmegegenstand hat auch ein fristgerechter, begründeter Einspruch
    keine Wirkung. -/
theorem keine_mitwirkung_bei_ausnahmen (a : Ausnahme) (e : Einspruch) (b : Option Nat) :
    ausgang (some a) (.einspruch e) b = .keinHindernis := by
  simp [ausgang, einspruchsrecht]

/-- Ein wirksamer Einspruch ohne Wiederholung (30 Tage, mit Gründen), mit Wiederholung bei 92
    Anwesenden, bei 91 Anwesenden, ohne Gründe, nach der Frist, bei Ausnahmegegenstand: jeder Ausgang
    ist erreichbar. -/
example :
    ausgang none (.einspruch ⟨30, true⟩) none = .einspruchHindert ∧
    ausgang none (.einspruch ⟨30, true⟩) (some 92) = .keinHindernis ∧
    ausgang none (.einspruch ⟨30, true⟩) (some 91) = .einspruchHindert ∧
    ausgang none (.einspruch ⟨30, false⟩) none = .keinHindernis ∧
    ausgang none (.einspruch ⟨57, true⟩) none = .keinHindernis ∧
    ausgang none (.einspruch ⟨56, true⟩) none = .einspruchHindert ∧
    ausgang none .keinEinspruchBeschlossen none = .keinHindernis ∧
    ausgang none .schweigt none = .keinHindernis ∧
    ausgang (some .bundesfinanzgesetz) (.einspruch ⟨30, true⟩) none = .keinHindernis := by
  decide

/-- Art 44 Abs 2: Präsenz von mindestens der Hälfte der Mitglieder (`m` Mitglieder) und Mehrheit von
    zwei Dritteln der abgegebenen Stimmen. Die Mitgliederzahl `m` des Bundesrates ist Parameter.
    Ohne eine Ja-Stimme ist nichts beschlossen (wie `Verfassungsgesetz.beschlossen`). Dass `m`
    größer als null ist und `anwesend ≤ m` gilt, setzt das Modell voraus und prüft es nicht (wie bei
    `Verfassungsgesetz.beschlossen`); mit `0 < ja` und `ja + nein ≤ anwesend` ist wenigstens ein
    Anwesender vorhanden. -/
def zweidrittelBeschluss (m anwesend ja nein : Nat) : Prop :=
  2 * anwesend ≥ m ∧ 0 < ja ∧ 3 * ja ≥ 2 * (ja + nein) ∧ ja + nein ≤ anwesend

instance (m a j n : Nat) : Decidable (zweidrittelBeschluss m a j n) := by
  unfold zweidrittelBeschluss; infer_instance

/-- Dieselbe Regel wie beim Nationalrat (Art 44 Abs 1), wenn `m` die Mitgliederzahl des Nationalrates
    ist. -/
theorem zweidrittel_wie_nationalrat (a j n : Nat) :
    zweidrittelBeschluss mitglieder a j n ↔ Verfassungsgesetz.beschlossen a j n := Iff.rfl

/-- Die Zustimmung des Bundesrates nach Art 44 Abs 2: `some (anwesend, ja, nein)` bei `m`
    Mitgliedern. Mindestens eine Ja-Stimme ist Modellannahme (ohne Ja-Stimme gibt es keine
    Zustimmung), `none`: der Bundesrat hat nicht abgestimmt. -/
def zustimmungErteilt (m : Nat) (z : Option (Nat × Nat × Nat)) : Bool :=
  match z with
  | none => false
  | some (a, j, n) => decide (zweidrittelBeschluss m a j n ∧ 0 < j)

/-- Ohne Zweidrittelmehrheit gibt es keine Zustimmung: Ist mehr als ein Drittel der abgegebenen
    Stimmen Nein, fehlt die Zustimmung, gleich wie viele anwesend sind. -/
theorem zustimmung_ohne_zweidrittel_fehlt (m a j n : Nat) (h : 3 * n > j + n) :
    zustimmungErteilt m (some (a, j, n)) = false := by
  simp only [zustimmungErteilt, zweidrittelBeschluss]
  have : ¬ (3 * j ≥ 2 * (j + n)) := by omega
  simp [this]

/-- Nichtleerheit: bei 50 Mitgliedern des Bundesrates (Parameter) genügt Präsenz 25 mit 20 zu 5;
    fehlt die Präsenz, die Mehrheit oder die Abstimmung, fehlt die Zustimmung. -/
example :
    zustimmungErteilt 50 (some (25, 20, 5)) = true ∧
    zustimmungErteilt 50 (some (24, 24, 0)) = false ∧
    zustimmungErteilt 50 (some (40, 26, 14)) = false ∧
    zustimmungErteilt 50 (some (40, 27, 13)) = true ∧
    zustimmungErteilt 50 none = false := by
  decide

end AustrianLawLean.BVG.Bundesrat
