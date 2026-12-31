import AustrianLawLean.LandesVergabe.Nachpruefung

/-!
# Landes-Vergaberechtsschutz: gemeinsamer Kern für Vertrag, Geldbuße und Widerruf in Wien, Oberösterreich, Tirol und Niederösterreich

Keine Rechtsauskunft. Siehe README.

Die vier Gesetze regeln nach einer Feststellung des Landesverwaltungsgerichts denselben Ablauf: Der Vertrag ist im
Oberschwellenbereich für nichtig zu erklären, im Unterschwellenbereich nur bei offenkundig unzulässiger Vorgangsweise, der
Auftraggeber kann beantragen, davon abzusehen, und in bestimmten Fällen ist eine Geldbuße zu verhängen. Die Unterschiede sind
Parameter (`Regeln`); welches Gesetz welchen Wert hat, steht mit Fundstelle in den Länder-Modulen. Unbestimmte Begriffe (zwingende
Gründe, offenkundig unzulässig, Interessenabwägung, Rückstellbarkeit, wesentlicher Einfluss) sind Eingaben als `Wertung`.

Die Hemmung von Fristen im Frühjahr 2020 (COVID-19) betrifft hier nur die Antragsfrist: `rechtzeitig` ist eine Eingabe und kommt aus
den Modulen `Fristen` der Länder, die für diese Zeit kein `nein` liefern. Dieser Baustein rechnet selbst keine Frist und trägt keine
Fassung; ab wann eine Regel gilt, prüfen die Länder-Module.

## Lesarten

* **Absehen und Aufhebung für die Zukunft:** Wo die Bestimmung über das Absehen die Aufhebung mit dem Zeitpunkt der Entscheidung
  nicht nennt und beides beantragt ist, ist die Folge `offen`.
* **Rückstellbarkeit neben Offenkundigkeit:** Die Regel über die teilweise Aufhebung setzt die Offenkundigkeit nach ihrem Wortlaut
  nicht voraus, steht aber neben der Regel über die Nichtigkeit im Unterschwellenbereich: Ist die Vorgangsweise nicht offenkundig
  unzulässig und die Leistung nicht rückstellbar, ist die Folge `offen`.
* **Geldbuße bei offenen Wertungen:** `geldbusse` rechnet alle Ausgänge durch. Sie ist `offen`, wenn die Ausgänge sich
  unterscheiden oder der Text den Fall nicht regelt (`busseEntschieden`). Ein Absehensantrag, dem nichts gegenübersteht
  (Unterschwellenbereich, nicht offenkundig unzulässig), macht die Geldbuße nicht sicher.
* **Geldbuße bei Aufhebung für die Zukunft:** Nennt die Bestimmung über die Geldbuße diesen Fall nicht (`geldbusseBeiZeitpunkt`
  falsch), bleibt er `offen`, außer das Gericht sieht ohnehin ab.
* **Aufhebung nach Zeitpunkt:** Ist sie beantragt, entscheidet das Gericht nach Abwägung („kann“): `ermessen`.

## Nicht modelliert

* Die Bemessung der Geldbuße (Schwere, Milderungsgründe) und ihre Verwendung.
* Die zivilrechtlichen Folgen der Nichtigerklärung oder Aufhebung.
-/

namespace AustrianLawLean.LandesVergabe.Vertragskern

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- Worin das Gericht den Rechtsverstoß sieht. -/
inductive Feststellung where
  /-- Zuschlag nicht an das beste oder billigste Angebot. -/
  | bestangebot
  /-- Vergabeverfahren rechtswidrig ohne vorherige Bekanntmachung durchgeführt. -/
  | ohneBekanntmachung
  /-- Zuschlag rechtswidrig ohne Mitteilung der Zuschlagsentscheidung erteilt. -/
  | ohneMitteilung
  /-- Zuschlag aus einer Rahmenvereinbarung oder einem dynamischen Beschaffungssystem rechtswidrig. -/
  | rahmen
  /-- Erklärung des Widerrufs rechtswidrig. -/
  | widerrufRechtswidrig
  /-- Widerruf ohne Mitteilung oder Bekanntmachung der Widerrufsentscheidung erklärt. -/
  | widerrufOhneMitteilung
  deriving DecidableEq, Repr

/-- Die Feststellungen, an die die Regeln über den Vertrag anknüpfen. -/
def Feststellung.fuehrtZumVertrag : Feststellung → Bool
  | .ohneBekanntmachung | .ohneMitteilung | .rahmen => true
  | _ => false

/-- Die Unterschiede der vier Gesetze. -/
structure Regeln where
  /-- Gibt es die Aufhebung nur, soweit Leistungen noch ausständig oder rückstellbar sind? -/
  teilaufhebung : Bool
  /-- Erfasst das Absehen im Oberschwellenbereich auch die Aufhebung mit dem Zeitpunkt der Entscheidung? -/
  absehenOberDecktZeitpunkt : Bool
  /-- Ebenso im Unterschwellenbereich. -/
  absehenUnterDecktZeitpunkt : Bool
  /-- Keine Nichtigerklärung im Unterschwellenbereich bei einem Direktzuschlag ohne andere Beteiligte (Tirol). -/
  direktAusnahme : Bool
  /-- Ist nur im Oberschwellenbereich eine Geldbuße vorgesehen (Wien)? -/
  geldbusseNurOberschwelle : Bool
  /-- Ist eine Geldbuße auch nach einem verspäteten Antrag vorgesehen? -/
  geldbusseBeiVerspaetung : Bool
  /-- Nennt die Bestimmung über die Geldbuße auch die ausgesprochene Aufhebung mit dem Zeitpunkt der Entscheidung oder später? -/
  geldbusseBeiZeitpunkt : Bool
  /-- Gilt im Unterschwellenbereich die halbe Höchstgrenze (10 statt 20 Prozent)? -/
  halbeGrenzeUnterschwelle : Bool
  /-- Wird die Höchstgrenze bei nur teilweiser Aufhebung vom nicht aufgehobenen Teil gerechnet? -/
  grenzeVomRest : Bool
  deriving DecidableEq, Repr

/-- Die Tatsachen und Wertungen für die Entscheidung über den Vertrag. -/
structure Fall where
  art : Feststellung
  oberschwelle : Bool
  /-- Wurde der Antrag innerhalb der Frist eingebracht, von der die Folgen für den Vertrag abhängen? -/
  rechtzeitig : Wertung
  /-- Hat der Auftraggeber bei einem Verfahren ohne Bekanntmachung seine begründete Zuschlagsentscheidung zulässig bekannt gemacht
  und den Zuschlag erst nach zehn Tagen erteilt? -/
  freiwilligBekanntgemacht : Wertung
  /-- Direktzuschlag an einen Unternehmer, ohne dass andere am Verfahren beteiligt waren. -/
  direktOhneAndere : Bool
  /-- War die Vorgangsweise offenkundig unzulässig (nur Unterschwellenbereich)? -/
  offenkundig : Wertung
  /-- Hat der Auftraggeber beantragt, von der Nichtigerklärung bzw. Aufhebung abzusehen? -/
  absehenBeantragt : Bool
  /-- Rechtfertigen zwingende Gründe eines Allgemeininteresses den Vertrag (Oberschwellenbereich)? -/
  zwingendeGruende : Wertung
  /-- Überwiegt das Interesse des Auftraggebers an der Aufrechterhaltung das des Antragstellers (Unterschwellenbereich)? -/
  interesseAuftraggeber : Wertung
  /-- Kann die Leistung nicht mehr oder nur wertvermindert zurückgestellt werden? -/
  nichtRueckstellbar : Wertung
  /-- Hat der Auftraggeber die Aufhebung mit dem Zeitpunkt der Entscheidung oder später beantragt? -/
  zeitpunktBeantragt : Bool
  deriving DecidableEq, Repr

/-- Was mit dem Vertrag geschieht. -/
inductive Folge where
  /-- Für absolut nichtig zu erklären. -/
  | nichtig
  /-- Nur soweit aufzuheben, als Leistungen noch ausständig oder rückstellbar sind. -/
  | teilweise
  /-- Von Nichtigerklärung und Aufhebung ist abzusehen; der Vertrag bleibt. -/
  | aufrecht
  /-- Unterschwellenbereich: keine Nichtigerklärung, weil die Vorgangsweise nicht offenkundig unzulässig war. -/
  | nichtOffenkundig
  /-- Tirol: keine Nichtigerklärung eines Direktzuschlags ohne andere Beteiligte im Unterschwellenbereich. -/
  | direktErteilt
  /-- Das Gericht entscheidet über die beantragte Aufhebung für die Zukunft nach Abwägung. -/
  | ermessen
  /-- Die Regeln über den Vertrag gelten nicht (verspäteter Antrag oder freiwillige Bekanntmachung mit Wartezeit). -/
  | regelnGeltenNicht
  /-- Diese Feststellung zieht nach dem Gesetz keine Entscheidung über den Vertrag nach sich. -/
  | nichtErfasst
  /-- Hängt an einer offenen Wertung. -/
  | offen
  deriving DecidableEq, Repr

/-- Ob die Ausnahme der freiwilligen Bekanntmachung für diesen Fall feststeht; sie gilt nur beim Verfahren ohne Bekanntmachung. -/
def bekanntmachungsAusnahme (f : Fall) : Wertung :=
  if f.art = .ohneBekanntmachung then f.freiwilligBekanntgemacht else .nein

/-- Rechtfertigt der Antrag des Auftraggebers das Absehen? Ohne Antrag `nein`. -/
def absehenWert (f : Fall) : Wertung :=
  if !f.absehenBeantragt then .nein else if f.oberschwelle then f.zwingendeGruende else f.interesseAuftraggeber

/-- Die Folge für den Vertrag, wenn die Regeln darüber anwendbar sind. -/
def folgeImRahmen (r : Regeln) (f : Fall) : Folge :=
  let absehen : Wertung := absehenWert f
  let deckt : Bool := if f.oberschwelle then r.absehenOberDecktZeitpunkt else r.absehenUnterDecktZeitpunkt
  let ohneNichtigkeit : Bool := r.direktAusnahme && !f.oberschwelle && f.art == .ohneBekanntmachung && f.direktOhneAndere
  let nichtsAufzuheben : Bool :=
    !f.oberschwelle && f.offenkundig == .nein && (!r.teilaufhebung || f.nichtRueckstellbar == .nein)
  match absehen with
  | .ja =>
    if f.zeitpunktBeantragt && !deckt then .offen else if nichtsAufzuheben && !f.zeitpunktBeantragt then .nichtOffenkundig
    else .aufrecht
  | .offen => .offen
  | .nein =>
    if f.zeitpunktBeantragt then .ermessen
    else if ohneNichtigkeit then
      (match r.teilaufhebung, f.nichtRueckstellbar with
       | true, .ja => .teilweise
       | true, .offen => .offen
       | _, _ => .direktErteilt)
    else if f.oberschwelle then
      (match r.teilaufhebung, f.nichtRueckstellbar with
       | false, _ => .nichtig
       | true, .ja => .teilweise
       | true, .nein => .nichtig
       | true, .offen => .offen)
    else
      (match r.teilaufhebung, f.offenkundig, f.nichtRueckstellbar with
       | false, .ja, _ => .nichtig
       | false, .nein, _ => .nichtOffenkundig
       | true, .ja, .ja => .teilweise
       | true, .ja, .nein => .nichtig
       | true, .nein, .nein => .nichtOffenkundig
       | _, _, _ => .offen)

/-- Die Folge für den Vertrag: Zuerst die feststehenden Ausschlüsse (verspätet, freiwillige Bekanntmachung), dann die offenen
Voraussetzungen, dann die Entscheidung selbst. -/
def folge (r : Regeln) (f : Fall) : Folge :=
  if !f.art.fuehrtZumVertrag then .nichtErfasst
  else if f.rechtzeitig = .nein ∨ bekanntmachungsAusnahme f = .ja then .regelnGeltenNicht
  else if f.rechtzeitig = .offen ∨ bekanntmachungsAusnahme f = .offen then .offen
  else folgeImRahmen r f

/-- Ist eine Geldbuße zu verhängen? -/
inductive Busse where
  | zuVerhaengen
  /-- Das Gesetz ordnet für diesen Fall keine Geldbuße an. -/
  | nichtAngeordnet
  | offen
  deriving DecidableEq, Repr

/-- Die Geldbuße, wenn alle Wertungen entschieden sind und feststeht, ob das Gericht die Aufhebung mit dem Zeitpunkt der
Entscheidung ausspricht (`zeitpunktAusgesprochen`). `offen` bleibt, was der Text nicht regelt: verspätet trotz freiwilliger
Bekanntmachung, und Unterschwellenbereich ohne offenkundig unzulässige Vorgangsweise. -/
def busseEntschieden (r : Regeln) (f : Fall) (rechtzeitig bekannt absehen offenkundig nichtRueckstellbar : Wertung)
    (zeitpunktAusgesprochen : Bool) : Busse :=
  if rechtzeitig = .nein then
    if !r.geldbusseBeiVerspaetung then .nichtAngeordnet else if bekannt = .ja then .offen else .zuVerhaengen
  else if bekannt = .ja then .nichtAngeordnet
  else if r.direktAusnahme && !f.oberschwelle && f.art == .ohneBekanntmachung && f.direktOhneAndere then .zuVerhaengen
  else if zeitpunktAusgesprochen then
    (if r.geldbusseBeiZeitpunkt then .zuVerhaengen
     else if absehen == .ja && (if f.oberschwelle then r.absehenOberDecktZeitpunkt else r.absehenUnterDecktZeitpunkt) then .zuVerhaengen
     else .offen)
  else if !f.oberschwelle && offenkundig == .nein then .offen
  else if absehen == .ja || (r.teilaufhebung && nichtRueckstellbar == .ja) then .zuVerhaengen
  else .nichtAngeordnet

/-- Die Möglichkeiten, wie eine Wertung ausgehen kann. -/
def ausgaenge : Wertung → List Wertung
  | .offen => [.ja, .nein]
  | w => [w]

/-- Stimmen alle Möglichkeiten überein, gilt ihr Ergebnis, sonst `offen`. -/
def einig (l : List Busse) : Busse :=
  if l.all (· == .zuVerhaengen) then .zuVerhaengen else if l.all (· == .nichtAngeordnet) then .nichtAngeordnet else .offen

/-- Die Geldbuße: über alle Ausgänge der offenen Wertungen und der beantragten Aufhebung für die Zukunft. Sie ist auch dann zu
verhängen, wenn offen bleibt, was mit dem Vertrag geschieht, aber jeder Ausgang sie auslöst. Bei einem verspäteten Antrag setzt
sie die vom Gericht festgestellte Rechtswidrigkeit voraus (`art`). -/
def geldbusse (r : Regeln) (f : Fall) : Busse :=
  if !f.art.fuehrtZumVertrag then .nichtAngeordnet
  else if r.geldbusseNurOberschwelle && !f.oberschwelle then .nichtAngeordnet
  else einig <|
    (ausgaenge f.rechtzeitig).flatMap fun a =>
    (ausgaenge (bekanntmachungsAusnahme f)).flatMap fun b =>
    (ausgaenge (absehenWert f)).flatMap fun c =>
    (ausgaenge f.offenkundig).flatMap fun d =>
    (ausgaenge f.nichtRueckstellbar).flatMap fun e =>
    (if f.zeitpunktBeantragt then [true, false] else [false]).map fun z => busseEntschieden r f a b c d e z

/-- Höchstsatz der Geldbuße in Prozent. -/
def satz (r : Regeln) (oberschwelle : Bool) : Nat := if !oberschwelle && r.halbeGrenzeUnterschwelle then 10 else 20

/-- Die Summe in Cent, von der die Höchstgrenze gerechnet wird. `teilweiseAufgehoben`: Der Vertrag wurde nur teilweise, mit dem
Zeitpunkt der Entscheidung oder später aufgehoben. -/
def basis (r : Regeln) (gesamt nichtAufgehoben : Nat) (teilweiseAufgehoben : Bool) : Nat :=
  if r.grenzeVomRest && teilweiseAufgehoben then min nichtAufgehoben gesamt else gesamt

/-- Überschreitet eine Geldbuße von `betrag` Cent die Höchstgrenze nicht? Ob sie richtig bemessen ist, sagt das nicht. `none`: Für
diesen Bereich sieht das Gesetz keine Geldbuße vor. -/
def imHoechstmass (r : Regeln) (oberschwelle : Bool) (gesamt nichtAufgehoben : Nat) (teilweiseAufgehoben : Bool) (betrag : Nat) :
    Option Bool :=
  if r.geldbusseNurOberschwelle && !oberschwelle then none
  else some (decide (betrag * 100 ≤ satz r oberschwelle * basis r gesamt nichtAufgehoben teilweiseAufgehoben))

/-- Die Voraussetzungen der Unwirksamerklärung des Widerrufs. `nurOhneMitteilung`: Das Gesetz sieht sie nur nach der Feststellung
eines Widerrufs ohne Mitteilung vor (Wien). `konzessionAuchOben`: In Konzessionsvergaben gilt sie nach einem rechtswidrigen
Widerruf auch im Oberschwellenbereich (Tirol). -/
def widerruf (nurOhneMitteilung konzessionAuchOben : Bool) (art : Feststellung) (oberschwelle konzession beantragt : Bool)
    (interesseBieterUeberwiegt : Wertung) : Wertung :=
  let erfasst : Bool :=
    match art with
    | .widerrufOhneMitteilung => true
    | .widerrufRechtswidrig => !nurOhneMitteilung && (!oberschwelle || (konzessionAuchOben && konzession))
    | _ => false
  if !erfasst || !beantragt then .nein else interesseBieterUeberwiegt

/-- Ein Muster für Beispiele: Oberschwelle, rechtzeitig, ohne Bekanntmachung, nichts beantragt, rückstellbar. -/
def musterfall : Fall :=
  { art := .ohneBekanntmachung, oberschwelle := true, rechtzeitig := .ja, freiwilligBekanntgemacht := .nein,
    direktOhneAndere := false, offenkundig := .nein, absehenBeantragt := false, zwingendeGruende := .nein,
    interesseAuftraggeber := .nein, nichtRueckstellbar := .nein, zeitpunktBeantragt := false }

/-- Ein verspäteter Antrag führt nie zur Nichtigerklärung oder Aufhebung. -/
theorem verspaetet_nie_nichtig (r : Regeln) (f : Fall) (h : f.rechtzeitig = .nein) :
    folge r f ≠ .nichtig ∧ folge r f ≠ .teilweise := by
  unfold folge
  split
  · exact ⟨by decide, by decide⟩
  · simp only [h, true_or, ↓reduceIte]; exact ⟨by decide, by decide⟩

/-- Die Nichtigerklärung trifft nie eine Feststellung, an die keine Vertragsfolge anknüpft. -/
theorem nichtig_nur_bei_vertragsfeststellung (r : Regeln) (f : Fall) (h : folge r f = .nichtig) :
    f.art.fuehrtZumVertrag = true := by
  unfold folge at h
  cases ha : f.art.fuehrtZumVertrag with
  | true => rfl
  | false => rw [ha] at h; simp at h

/-- Was feststeht, wenn die Regeln über den Vertrag zur Nichtigkeit führen. -/
theorem nichtig_voraussetzungen (r : Regeln) (f : Fall) (h : folgeImRahmen r f = .nichtig) :
    absehenWert f = .nein ∧ f.zeitpunktBeantragt = false ∧
    (r.direktAusnahme && !f.oberschwelle && f.art == .ohneBekanntmachung && f.direktOhneAndere) = false ∧
    (f.oberschwelle = true ∨ f.offenkundig = .ja) ∧ (r.teilaufhebung = false ∨ f.nichtRueckstellbar = .nein) := by
  have hf : ∀ (p : Prop) [Decidable p] (a b : Folge), a ≠ .nichtig → b ≠ .nichtig → (if p then a else b) ≠ .nichtig := by
    intro p _ a b ha hb; split <;> assumption
  unfold folgeImRahmen at h
  cases hw : absehenWert f with
  | offen => simp [hw] at h
  | ja =>
    simp only [hw] at h
    exact absurd h (hf _ _ _ (by decide) (hf _ _ _ (by decide) (by decide)))
  | nein =>
    cases hz : f.zeitpunktBeantragt with
    | true => simp [hw, hz] at h
    | false =>
      cases hd : (r.direktAusnahme && !f.oberschwelle && f.art == .ohneBekanntmachung && f.direktOhneAndere) with
      | true =>
        simp only [hw, hz, hd, Bool.false_eq_true, ↓reduceIte] at h
        cases ht : r.teilaufhebung <;> cases hn : f.nichtRueckstellbar <;> simp [ht, hn] at h
      | false =>
        simp only [hw, hz, hd, Bool.false_eq_true, ↓reduceIte] at h
        refine ⟨rfl, rfl, rfl, ?_⟩
        cases ho : f.oberschwelle <;> cases ht : r.teilaufhebung <;> cases hk : f.offenkundig <;>
          cases hn : f.nichtRueckstellbar <;> simp [ho, ht, hk, hn] at h ⊢

/-- Ein Vertrag, der für nichtig zu erklären ist, zieht keine Geldbuße nach sich (rechtzeitiger Antrag, keine freiwillige
Bekanntmachung). -/
theorem nichtig_keine_geldbusse (r : Regeln) (f : Fall) (h : folge r f = .nichtig) (hr : f.rechtzeitig = .ja)
    (hb : bekanntmachungsAusnahme f = .nein) : geldbusse r f = .nichtAngeordnet := by
  have ha := nichtig_nur_bei_vertragsfeststellung r f h
  have h' : folgeImRahmen r f = .nichtig := by
    unfold folge at h
    simpa [ha, hr, hb] using h
  obtain ⟨hw, hz, hd, hos, htn⟩ := nichtig_voraussetzungen r f h'
  unfold geldbusse
  rw [ha, hr, hb, hw, hz]
  unfold busseEntschieden
  rw [hd]
  cases ho : f.oberschwelle <;> cases ht : r.teilaufhebung <;> cases hk : f.offenkundig <;>
    cases hn : f.nichtRueckstellbar <;> simp_all [ausgaenge, einig]

/-- Sieht das Gesetz nach einem verspäteten Antrag keine Geldbuße vor, ist nie eine angeordnet, was immer sonst offen ist. -/
theorem verspaetet_ohne_anordnung (r : Regeln) (f : Fall) (hr : r.geldbusseBeiVerspaetung = false)
    (h : f.rechtzeitig = .nein) : geldbusse r f = .nichtAngeordnet := by
  unfold geldbusse
  rw [h]
  generalize bekanntmachungsAusnahme f = b, absehenWert f = c, f.offenkundig = d, f.nichtRueckstellbar = e
  split
  · rfl
  · split
    · rfl
    · cases b <;> cases c <;> cases d <;> cases e <;> cases f.zeitpunktBeantragt <;>
        simp [ausgaenge, einig, busseEntschieden, hr]

/-- Ohne Rechnung vom Rest kommt es für die Höchstgrenze auf den aufgehobenen Teil nicht an. -/
theorem basis_ohne_rest (r : Regeln) (h : r.grenzeVomRest = false) (gesamt rest : Nat) (t : Bool) :
    basis r gesamt rest t = gesamt := by
  simp [basis, h]

/-- Außer bei der Tiroler Regel für Konzessionen ist es für den Widerruf unerheblich, ob eine Konzession vorliegt. -/
theorem widerruf_konzession_unerheblich (nur : Bool) (art : Feststellung) (o b : Bool) (w : Wertung) :
    widerruf nur false art o true b w = widerruf nur false art o false b w := by
  cases art <;> simp [widerruf]

/-- Regeln für die Beispiele zu den allgemeinen Sätzen (mit teilweiser Aufhebung). -/
def musterregeln : Regeln :=
  { teilaufhebung := true, absehenOberDecktZeitpunkt := true, absehenUnterDecktZeitpunkt := true, direktAusnahme := false,
    geldbusseNurOberschwelle := false, geldbusseBeiVerspaetung := true, geldbusseBeiZeitpunkt := true, halbeGrenzeUnterschwelle := true, grenzeVomRest := false }

example : folge musterregeln { musterfall with rechtzeitig := .nein } ≠ .nichtig :=
  (verspaetet_nie_nichtig musterregeln _ rfl).1

example : musterfall.art.fuehrtZumVertrag = true := nichtig_nur_bei_vertragsfeststellung musterregeln musterfall (by decide)

example : geldbusse musterregeln musterfall = .nichtAngeordnet :=
  nichtig_keine_geldbusse musterregeln musterfall (by decide) (by decide) (by decide)

end AustrianLawLean.LandesVergabe.Vertragskern
