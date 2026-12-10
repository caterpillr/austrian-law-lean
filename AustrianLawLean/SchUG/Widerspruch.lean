import AustrianLawLean.SchUG.Aufsteigen

/-!
# Widerspruch gegen schulische Entscheidungen (§§ 70, 71 SchUG)

Fassung: RIS, geltende Fassung am 10. Dezember 2026 (CC BY 4.0). Schulunterrichtsgesetz (Gesetzesnummer
10009600): § 70 (`NOR40264633`), § 71 (`NOR40256599`). § 71 hat ab 1. September 2027 eine schon
kundgemachte neue Fassung (`NOR40282002`, BGBl. I Nr. 105/2026, Inkrafttreten § 82 Abs 31 Z 3, `NOR40282004`): In Abs 7a
entfallen „erster Instanz“ (zweimal) und „wegen vorgetäuschter Leistungen“ (Abs 7a ist nicht modelliert). Alle übrigen
Absätze, auch die zitierten, sind wörtlich gleich; hier ist die geltende Fassung modelliert.

Zitate:
* **§ 70 Abs 1 lit j SchUG:** „Soweit zur Durchführung von Verfahren andere Organe als die Schulbehörden
  berufen sind, finden die allgemeinen Verfahrensbestimmungen des AVG keine Anwendung und sind in den
  nachstehend angeführten Angelegenheiten die Absätze 2 bis 4 anzuwenden: […] j) Fernbleiben von der
  Schule (§ 45) […]“
* **§ 71 Abs 1 SchUG:** „Gegen Entscheidungen in den Angelegenheiten des § 70 Abs. 1 ist Widerspruch an
  die zuständige Schulbehörde zulässig. Der Widerspruch ist schriftlich (in jeder technisch möglichen
  Form, nicht jedoch mit E-Mail) innerhalb von fünf Tagen bei der Schule, im Falle der
  Externistenprüfungen bei der Prüfungskommission, einzubringen.“
* **§ 71 Abs 2 lit c SchUG** (Auszug): „Gegen die Entscheidung, […] c) dass der Schüler aufgrund einer
  Entscheidung aa) gemäß § 20 Abs. 6, 8 und 10, bb) nach Ablegung von einer oder zwei
  Wiederholungsprüfungen, cc) nach Ablegung der Wiederholung der Semesterprüfung über einen
  Pflichtgegenstand, oder dd) nach Ablegung einer Ausgleichsprüfung über einen Pflichtgegenstand gemäß
  § 30 Abs. 1 bis 5 oder deren Wiederholung, jeweils in Verbindung mit § 25, zum Aufsteigen nicht
  berechtigt ist oder die letzte Stufe der besuchten Schulart nicht erfolgreich abgeschlossen hat, […]
  ist ein Widerspruch an die zuständige Schulbehörde zulässig.“
* **§ 71 Abs 2a SchUG:** „Mit Einbringen des Widerspruches tritt die (provisoriale) Entscheidung der
  Organe in den Angelegenheiten des § 70 Abs. 1 und des § 71 Abs. 2 außer Kraft. In diesen Fällen hat
  die zuständige Schulbehörde das Verwaltungsverfahren einzuleiten und die Entscheidung mit Bescheid zu
  treffen.“
* **§ 71 Abs 3 SchUG:** „Die Frist für die Einbringung des Widerspruchs beginnt im Falle der mündlichen
  Verkündung der Entscheidung mit dieser, im Falle der schriftlichen Ausfertigung der Entscheidung jedoch
  mit der Zustellung.“
* **§ 71 Abs 4 SchUG:** „Die zuständige Schulbehörde hat in den Fällen des Abs. 2, insoweit sich der
  Widerspruch auf behauptete unrichtige Beurteilungen mit „Nicht genügend“ stützt, diese zu überprüfen.
  Wenn die Unterlagen nicht zur Feststellung, daß eine auf „Nicht genügend“ lautende Beurteilung
  unrichtig oder richtig war, ausreichen, ist das Verfahren zu unterbrechen und der Widerspruchswerber zu
  einer kommissionellen Prüfung (Abs. 5) zuzulassen. Die Überprüfung der Beurteilungen bzw. die Zulassung
  zur kommissionellen Prüfung hat auch dann zu erfolgen, wenn deren Ergebnis keine Grundlage für eine
  Änderung der angefochtenen Entscheidung gibt.“
* **§ 71 Abs 6 SchUG:** „Der dem Widerspruch stattgebenden oder diesen abweisenden Entscheidung ist die
  Beurteilung zugrunde zu legen, die die Behörde nach der Überprüfung bzw. die Prüfungskommission nach
  der Durchführung der Prüfung für richtig hält. Sofern diese Beurteilung nicht auf „Nicht genügend“
  lautet, ist ein Zeugnis auszustellen, das diese Beurteilung enthält.“
* **§ 71 Abs 9 SchUG:** „Gegen andere als in Abs. 1 und 2 genannte Entscheidungen von schulischen Organen
  ist ein Widerspruch an die zuständige Schulbehörde nicht zulässig.“
* **§ 9 Abs 6 Satz 2 SchPflG:** „Die Entscheidung des Klassenlehrers (Klassenvorstandes) bzw. des
  Schulleiters ist durch Widerspruch nicht anfechtbar.“ (Erlaubnis zum Fernbleiben für Schulpflichtige;
  `NOR40197109`.)
* **§ 20 Abs 6 Satz 2 SchUG:** siehe `SchUG/Aufsteigen.lean` (`NOR40247612`): Die Entscheidung über die
  Nichtberechtigung zum Aufsteigen ist „spätestens am folgenden Tag unter Angabe der Gründe und
  Beifügung einer Belehrung über die Widerspruchsmöglichkeit dem Schüler bekanntzugeben“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

* **VwGH Ra 2023/10/0437 (2024-02-12), Rechtssatz** (`ECLI:AT:VWGH:2024:RA2023100437.L01`): Ein
  Schüler, der nur zur Wiederholungsprüfung antritt und die Entscheidung der Klassenkonferenz am Ende
  des Unterrichtsjahres nach § 25 Abs 2 nicht mit Widerspruch bekämpft, muss sich „die
  Unabänderlichkeit der ersten Entscheidung der Klassenkonferenz samt Begründung entgegenhalten
  lassen“ (der VwGH nennt das „eine Art von "Teilrechtskraft"“). **Anwendung:** Wer im Juni genau ein
  „Nicht genügend“ hat und die Klassenkonferenz das Aufsteigen nach § 25 Abs 2 verneint, sollte schon
  diese Entscheidung bekämpfen und nicht nur auf die Wiederholungsprüfung setzen. Das Modell bildet
  diese Bindung nicht ab; in Fall 2.1 (zwei „Nicht genügend“ im Juni) stellt sich die Frage nicht,
  weil § 25 Abs 2 dort im Juni nicht greift.

## Befunde

* **Fünf Tage, schriftlich, nicht per E-Mail, bei der Schule (`zulaessigkeit_beispiele`):** Jede der drei
  Formvoraussetzungen und die Frist sind einzeln entscheidend. Die Frist läuft ab der mündlichen
  Verkündung, bei schriftlicher Ausfertigung ab der Zustellung (Abs 3, im Modell die Zahl der Tage).
* **Nicht jede Entscheidung ist anfechtbar (`erlaubnis_nicht_anfechtbar`):** Die Entscheidung über eine
  Erlaubnis zum Fernbleiben eines Schulpflichtigen ist nach § 9 Abs 6 SchPflG nicht anfechtbar, sonstige
  schulische Entscheidungen nach § 71 Abs 9 nicht.
* **Der Widerspruch hebt die Entscheidung auf Zeit auf (`provisorial_ausser_kraft`):** Mit dem
  Einbringen tritt die Entscheidung der Schule außer Kraft, die Schulbehörde entscheidet mit Bescheid.
* **Die Note entscheidet (`widerspruch_beispiele`):** Wird die „Nicht genügend“-Note bestätigt, bleibt die
  Entscheidung (`richtig_aendert_nichts`); wird sie auf eine positive Note berichtigt (durch Überprüfung
  oder kommissionelle Prüfung), ist ein Zeugnis auszustellen und das Aufsteigen neu zu prüfen: Aus zwei
  Fünfern, davon einem bestätigten, wird so eine Berechtigung nach § 25 Abs 2 oder, bei beiden
  berichtigten, der erfolgreiche Abschluss.

## Spannungen

### Wer nur die Wiederholungsprüfung ablegt, ist an die Entscheidung der Klassenkonferenz vom Juni gebunden
**Art:** Höchstgericht

**Wortlaut:** § 71 Abs 2 lit c SchUG: Gegen die Entscheidung, dass der Schüler aufgrund einer Entscheidung „bb) nach Ablegung von einer oder zwei Wiederholungsprüfungen“ zum Aufsteigen nicht berechtigt ist, „ist ein Widerspruch an die zuständige Schulbehörde zulässig“ (`NOR40256599`). Eine Einschränkung auf die Gründe der ersten Entscheidung steht nicht im Text.

**Rechtsprechung:** VwGH Ra 2023/10/0437, 12.2.2024 (`ECLI:AT:VWGH:2024:RA2023100437.L01`): Der VwGH hält an seiner Rechtsprechung fest, „dass sich ein Schüler, der ausschließlich den Weg der Wiederholungsprüfung beschritten hat, ohne die am Ende des Unterrichtsjahres ergangene Entscheidung der Klassenkonferenz, wonach er zum Aufsteigen in die nächste Schulstufe mangels Erfüllung der Voraussetzungen des § 25 Abs. 2 (dort: lit. c) SchUG 1986 nicht berechtigt sei, zu bekämpfen, die Unabänderlichkeit der ersten Entscheidung der Klassenkonferenz samt Begründung entgegenhalten lassen müsse (eine Art von "Teilrechtskraft").“ Im Fall hatte die Klassenkonferenz im Juni das Aufsteigen verneint (dort wegen § 25 Abs 2 lit a), der Schüler nur die Wiederholungsprüfung abgelegt (Note wieder „Nicht genügend“); das Gericht ging von einer „Verschweigung hinsichtlich des Nichtvorliegens der Voraussetzung“ aus.

**Modell:** Das Modell folgt dem Wortlaut: `aufsteigenNachWH` lässt die Klassenkonferenz nach der Wiederholungsprüfung mit dem Parameter `kNachher` neu feststellen, unabhängig davon, was sie im Juni (`kVorher`) festgestellt hat. Nach dem VwGH bliebe die Verneinung vom Juni in diesem Fall bindend. Lean: `spannung_teilrechtskraft_modell` (das Modell berechtigt, obwohl die Konferenz im Juni verneint hat und der Schüler nichts bekämpft hat).

**Annahmen:** (1) Tage der Frist sind ganze Tage ab Verkündung oder Zustellung; die Berechnung nach
dem AVG (Fristende an Sonn- und Feiertagen) ist nicht modelliert. (2) Das Ergebnis der Überprüfung
(Behörde oder Kommission) ist Eingabe: pädagogische Beurteilung ist nicht Sache des Modells.

## Nicht modelliert

* Die weiteren Fälle des § 71 Abs 2 (Aufnahmsprüfungen, Reifeprüfung, Ausgleichsprüfung …), die
  Abs 7a und 9 im Einzelnen, die Zuständigkeit der Schulbehörde und das Verfahren nach dem AVG
  (Bescheid, Beschwerde an das Bundesverwaltungsgericht).
* Die kommissionelle Prüfung selbst (Zusammensetzung, § 71 Abs 5); der Verfahrensablauf nach § 70
  Abs 2 bis 4 (Gehör, Ausfertigung, Belehrung).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SchUG.Widerspruch

open AustrianLawLean.SchUG.Aufsteigen

/-- Die Art der angefochtenen Entscheidung. -/
inductive Entscheidung where
  /-- § 71 Abs 2 lit c aa mit § 20 Abs 6: Die Klassenkonferenz verneint das Aufsteigen. -/
  | nichtAufsteigenKonferenz
  /-- § 71 Abs 2 lit c bb: Nach einer oder zwei Wiederholungsprüfungen besteht keine Berechtigung
      zum Aufsteigen. -/
  | nichtAufsteigenNachWH
  /-- § 70 Abs 1 lit j: Entscheidung über das Fernbleiben nach § 45 SchUG (nicht Schulpflichtige). -/
  | fernbleibenSchUG
  /-- Erlaubnis zum Fernbleiben Schulpflichtiger nach § 9 Abs 6 SchPflG. -/
  | fernbleibenErlaubnisSchulpflichtige
  /-- Andere Entscheidungen schulischer Organe (§ 71 Abs 9). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Gibt es gegen diese Entscheidung einen Widerspruch (§ 71 Abs 1 und 2, Abs 9; § 9 Abs 6 SchPflG)? -/
def anfechtbar : Entscheidung → Bool
  | .nichtAufsteigenKonferenz | .nichtAufsteigenNachWH | .fernbleibenSchUG => true
  | .fernbleibenErlaubnisSchulpflichtige | .sonstige => false

/-- Ein Widerspruch. -/
structure Widerspruch where
  /-- Tage seit der mündlichen Verkündung bzw. seit der Zustellung (§ 71 Abs 3). -/
  tage : Nat
  /-- Schriftlich eingebracht. -/
  schriftlich : Bool := true
  /-- Per E-Mail eingebracht (ausgeschlossen). -/
  perEMail : Bool := false
  /-- Bei der Schule eingebracht (§ 71 Abs 1). -/
  beiDerSchule : Bool := true
  deriving DecidableEq, Repr

/-- Das Ergebnis der Prüfung der Zulässigkeit. -/
inductive Zulaessigkeit where
  | zulaessig
  /-- Gegen diese Entscheidung gibt es keinen Widerspruch. -/
  | nichtAnfechtbar
  /-- Die Frist von fünf Tagen ist abgelaufen. -/
  | verfristet
  /-- Form verfehlt: nicht schriftlich, per E-Mail oder nicht bei der Schule. -/
  | formfehler
  deriving DecidableEq, Repr

/-- § 71 Abs 1 und 3, § 70, § 9 Abs 6 SchPflG: Zulässigkeit eines Widerspruchs. -/
def zulaessigkeit (e : Entscheidung) (w : Widerspruch) : Zulaessigkeit :=
  if !anfechtbar e then .nichtAnfechtbar
  else if 5 < w.tage then .verfristet
  else if !(w.schriftlich && !w.perEMail && w.beiDerSchule) then .formfehler
  else .zulaessig

/-- Befund: Die Erlaubnis zum Fernbleiben für Schulpflichtige ist durch Widerspruch nie anfechtbar. -/
theorem erlaubnis_nicht_anfechtbar (w : Widerspruch) :
    zulaessigkeit .fernbleibenErlaubnisSchulpflichtige w = .nichtAnfechtbar := by
  simp [zulaessigkeit, anfechtbar]

/-- § 71 Abs 2a: Ist die Entscheidung der Schule noch in Kraft? Nicht mehr, sobald ein Widerspruch
    eingebracht ist. -/
def entscheidungInKraft (widerspruchEingebracht : Bool) : Bool := !widerspruchEingebracht

theorem provisorial_ausser_kraft : entscheidungInKraft true = false ∧ entscheidungInKraft false = true := by
  decide

/-- § 20 Abs 6 Satz 2: Die Entscheidung der Klassenkonferenz ist spätestens am folgenden Tag
    bekanntzugeben (Tage seit der Entscheidung). -/
def bekanntgabeRechtzeitig (tageNachEntscheidung : Nat) : Bool := decide (tageNachEntscheidung ≤ 1)

/-- Beispiele für alle vier Ausgänge der Zulässigkeit. -/
theorem zulaessigkeit_beispiele :
    zulaessigkeit .nichtAufsteigenKonferenz { tage := 5 } = .zulaessig ∧
    zulaessigkeit .nichtAufsteigenNachWH { tage := 0 } = .zulaessig ∧
    zulaessigkeit .nichtAufsteigenKonferenz { tage := 6 } = .verfristet ∧
    zulaessigkeit .nichtAufsteigenKonferenz { tage := 2, perEMail := true } = .formfehler ∧
    zulaessigkeit .nichtAufsteigenKonferenz { tage := 2, schriftlich := false } = .formfehler ∧
    zulaessigkeit .nichtAufsteigenKonferenz { tage := 2, beiDerSchule := false } = .formfehler ∧
    zulaessigkeit .fernbleibenSchUG { tage := 1 } = .zulaessig ∧
    zulaessigkeit .sonstige { tage := 1 } = .nichtAnfechtbar ∧
    bekanntgabeRechtzeitig 1 = true ∧ bekanntgabeRechtzeitig 2 = false := by
  decide

/-! ## Überprüfung der Note (§ 71 Abs 4 bis 6) -/

/-- Der Ausgang der Überprüfung der „Nicht genügend“-Note. -/
inductive Ausgang where
  /-- Die Behörde hält die Note für richtig (Abs 4, 6). -/
  | richtig
  /-- Die Behörde hält die Note nach Überprüfung der Unterlagen für unrichtig und eine andere Note für
      richtig. -/
  | berichtigt (neu : Note)
  /-- Die Unterlagen reichen nicht aus; die kommissionelle Prüfung (Abs 4, 5) ergibt die Note `neu`. -/
  | kommission (neu : Note)
  deriving DecidableEq, Repr

/-- § 71 Abs 6 Satz 1: Die zugrunde zu legende Beurteilung. -/
def Ausgang.note : Ausgang → Note
  | .richtig => .nichtGenuegend
  | .berichtigt n => n
  | .kommission n => n

/-- § 71 Abs 6 Satz 2: Ein Zeugnis ist auszustellen, wenn die Beurteilung nicht „Nicht genügend“ lautet. -/
def Ausgang.zeugnisAusstellen (a : Ausgang) : Bool := a.note != .nichtGenuegend

/-- Das Zeugnis nach dem Widerspruch: Die „Nicht genügend“-Note des angefochtenen Gegenstands wird
    durch die Beurteilung nach Abs 6 ersetzt. -/
def ersetze (z : Zeugnis) (fach : String) (n : Note) : Zeugnis :=
  z.map fun g => if istNG g && g.name == fach then { g with note := some n } else g

/-- Aufsteigen nach der Entscheidung über den Widerspruch (§ 71 Abs 6 mit § 25): Das Zeugnis trägt die
    Beurteilung nach Abs 6; die Klassenkonferenz stellt gegebenenfalls (Abs 2 lit c) neu fest. -/
def nachWiderspruch (ctx : Kontext) (z : Zeugnis) (fach : String) (a : Ausgang) (konferenz : Bool) :
    Aufstieg :=
  aufsteigen ctx (ersetze z fach a.note) konferenz

/-- Befund: Wird die „Nicht genügend“-Note bestätigt, ändert sich am Zeugnis nichts. -/
theorem richtig_aendert_nichts (z : Zeugnis) (fach : String) : ersetze z fach Ausgang.richtig.note = z := by
  unfold ersetze Ausgang.note
  induction z with
  | nil => rfl
  | cons g gs ih =>
    simp only [List.map_cons, ih]
    by_cases h : istNG g && g.name == fach
    · have hg : g.note = some .nichtGenuegend := by
        simp only [Bool.and_eq_true, istNG, beq_iff_eq] at h
        exact h.1
      simp only [h, ite_true]
      cases g
      simp_all
    · simp [h]

/-- Befund: Eine bestätigte Note kann das Aufsteigen nicht verbessern (das Zeugnis bleibt gleich). -/
theorem bestaetigt_gleiches_ergebnis (ctx : Kontext) (z : Zeugnis) (fach : String) (k : Bool) :
    nachWiderspruch ctx z fach .richtig k = aufsteigen ctx z k := by
  unfold nachWiderspruch
  rw [richtig_aendert_nichts]

/-- Beispiele: Ein Zeugnis mit zwei „Nicht genügend“ (Mathematik, Latein) in einer AHS. Wird eine
    Note bestätigt, bleibt es bei der Nichtberechtigung; wird eine berichtigt, bleibt ein „Nicht
    genügend“ und die Klassenkonferenz entscheidet (§ 25 Abs 2); werden beide berichtigt, ist die
    Stufe erfolgreich; eine bestätigte, die andere nach kommissioneller Prüfung „Genügend“. -/
theorem widerspruch_beispiele :
    nachWiderspruch ahs zweiFuenfer "Mathematik" .richtig true = .nichtBerechtigt ∧
    nachWiderspruch ahs zweiFuenfer "Mathematik" (.berichtigt .genuegend) true
      = .berechtigtMitEinemNG ∧
    nachWiderspruch ahs zweiFuenfer "Mathematik" (.berichtigt .genuegend) false
      = .nichtBerechtigt ∧
    nachWiderspruch ahs (ersetze zweiFuenfer "Mathematik" .genuegend) "Latein" (.kommission .genuegend)
      false = .erfolgreich ∧
    nachWiderspruch ahs einFuenfer "Mathematik" (.kommission .gut) false = .erfolgreich ∧
    (Ausgang.richtig).zeugnisAusstellen = false ∧
    (Ausgang.kommission .genuegend).zeugnisAusstellen = true ∧
    (Ausgang.berichtigt .nichtGenuegend).zeugnisAusstellen = false := by
  decide

/-- Spannung (VwGH Ra 2023/10/0437): Mit einem „Nicht genügend“ verneint die Klassenkonferenz im Juni
    das Aufsteigen (`kVorher = false`), die Schülerin legt nur die Wiederholungsprüfung ab (wieder
    „Nicht genügend“). Das Modell lässt die Konferenz danach neu feststellen (`kNachher = true`) und
    berechtigt; nach der „Teilrechtskraft“ des VwGH bliebe es bei der Verneinung. -/
theorem spannung_teilrechtskraft_modell :
    aufsteigenNachWH ahs einFuenfer false true [("Mathematik", .nichtGenuegend)] =
      .berechtigtMitEinemNG ∧
    aufsteigen ahs einFuenfer false = .nichtBerechtigt := by
  decide

end AustrianLawLean.SchUG.Widerspruch
