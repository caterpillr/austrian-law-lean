import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.FristendeWerktag

/-!
# Forstgesetz 1975: Tragung der Kosten der Waldbrandbekämpfung (§ 41a)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, CC BY 4.0. Forstgesetz 1975 (ForstG), BGBl. Nr. 440/1975, Gesetzesnummer `10010371`:
§ 41a (`NOR40256571`), seit 1. Juli 2024.

## Geltungsbeginn

Die Fristenunterbrechung im Frühjahr 2020 berührt § 41a nicht: er gilt erst seit 2024.

§ 41a ist mit 1. Juli 2024 in Kraft getreten (§ 179 Abs 11 Z 2). Eine Übergangsbestimmung für frühere Brände enthält der Text nicht; die
Funktionen geben für ein Waldbrandereignis vor diesem Tag `none` (**Lesart**: die neue Kostentragung des Bundes gilt für Brände ab
Inkrafttreten; was für frühere Brände gilt, ist nicht modelliert).

Zitate:
* **§ 41a Abs 1 ForstG:** „Der Bund trägt die durch Waldbrandbekämpfungen entstandenen Kosten nach Maßgabe der Bestimmungen der folgenden
  Absätze.“
* **§ 41a Abs 2 ForstG:** „Die Waldbrandbekämpfungskosten der Feuerwehren oder der diese Kosten tragenden Gemeinden oder Betriebe
  (Kostenträger) werden durch die Zahlung eines Pauschaltarifs gemäß Abs. 4 oder einer Entschädigung gemäß Abs. 5 abgegolten.“
* **§ 41a Abs 3 ForstG:** „hinsichtlich der Größe der Brandfläche zwischen Kleinbränden (unter 0,3 Hektar), Mittelbränden (0,3 bis 3
  Hektar), und Großbränden (mehr als 3 Hektar, jedoch weniger als 30 Hektar),“ „hinsichtlich der Art der Brandbekämpfung zwischen normaler
  Brandbekämpfung (in flachem, gut erschlossenem Gelände) und erschwerter Brandbekämpfung (in unwegsamem, alpinem Schutzwaldgelände mit
  schwieriger Wasserversorgung und Hangneigung über 30°) und“ „hinsichtlich der Dauer der Brandbekämpfung zwischen Brandbekämpfungen bis zu
  24 Stunden, Brandbekämpfungen über 24 Stunden und solchen über 48 Stunden“
* **§ 41a Abs 5 ForstG:** „Bei Extrembränden (ab 30 Hektar) werden folgende Kosten abgegolten:“
* **§ 41a Abs 7 ForstG:** „Dieser Anspruch besteht nicht, insoweit die schädigende Maßnahme der Abwehr von Schäden vom Verpflichteten
  selbst oder von den mit ihm im selben Haushalt lebenden Personen diente oder diese Personen ein Verschulden am Entstehen des Waldbrandes
  trifft.“
* **§ 41a Abs 8 ForstG:** „Allfällige vermögensrechtliche Vorteile, die den Beteiligten nach den Abs. 6 und 7 durch die
  Waldbrandbekämpfung entstanden sind, sind auf die Höhe der Entschädigung anzurechnen.“
* **§ 41a Abs 9 ForstG:** „Ein Antrag auf Zahlung eines Pauschaltarifes nach Abs. 4 oder einer Entschädigung nach Abs. 5 bis 7 ist bei
  sonstigem Anspruchsverlust binnen sechs Monaten nach Ende der Waldbrandbekämpfungsmaßnahmen an den Bundesminister für Land- und
  Forstwirtschaft, Regionen und Wasserwirtschaft zu stellen.“
* **§ 41a Abs 11 ForstG:** „Der Antrag an den Landeshauptmann ist binnen eines Jahres ab der Mitteilung, dass keine gütliche Einigung
  erzielt wurde, zu stellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 31. Dezember 2026 auf der RIS-Webseite nach der Norm „ForstG 1975 §41a“: VwGH keine Treffer, OGH keine Treffer.

## Lesarten

* Die Grenze zwischen Mittel- und Großbrand: genau 3 Hektar ist ein Mittelbrand („0,3 bis 3 Hektar“), denn der Großbrand beginnt erst bei
  „mehr als 3 Hektar“. Genau 0,3 Hektar ist ein Mittelbrand („unter 0,3 Hektar“), genau 30 Hektar ein Extrembrand („ab 30 Hektar“).
* Gelände, das weder ganz als flach und gut erschlossen noch ganz als erschwert im Sinne der Z 2 beschrieben ist, regelt Abs 3 nicht;
  das Modell gibt dann `nichtGeregelt`.
* Die Sechsmonats- und die Jahresfrist rücken von einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag: nach § 33 Abs 2 AVG
  oder Art 5 EuFrÜb; offen bleibt nur, wo beide Regeln auseinandergehen (Karfreitag, 24. Dezember).

## Nicht modelliert

Die Höhe der Pauschaltarife (Verordnung nach Abs 4), die Höhe der Entschädigung nach Abs 5 und 6, die Angaben und Beilagen nach Abs 10,
die gemeinsame Antragstellung mehrerer Rechtsträger (Abs 9 letzter Satz), die Bescheidzuständigkeit nach Abs 11 außer der Jahresfrist und
die zivilrechtlichen Ansprüche des Bundes (Abs 12).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 41a ForstG (Größe und Art des Waldbrandes, Pauschaltarif oder Kostenabgeltung, Antragsfrist) | `klasse_zwischen_30_ha`, `antrag_nach_frist_nein`

namespace AustrianLawLean.ForstG.Waldbrandkosten

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 41a in der Fassung BGBl. I Nr. 144/2023: erster Tag (§ 179 Abs 11 Z 2). -/
def inKraft : Datum := ⟨2024, 7, 1⟩

/-! @nicht-modelliert 10010371/p41a/abs1: Kostentragung des Bundes als solche und Begriff des Waldbrandes; die Funktionen setzen ein solches Ereignis voraus. -/

/-! @nicht-modelliert 10010371/p41a/abs6: Umfang der Entschädigung für Dienst- und Sachleistungen: Höhe aus Nachweisen. -/

/-! @nicht-modelliert 10010371/p41a/abs10: Angaben und Beilagen des Antrags. -/

/-! @nicht-modelliert 10010371/p41a/abs12: Zivilrechtliche Ansprüche des Bundes. -/

/-! ## Größe, Art und Dauer (Abs 3 und 5) -/

/-- Die Größenklasse nach Abs 3 Z 1 und Abs 5. -/
inductive Klasse where
  | klein | mittel | gross | extrem
  deriving DecidableEq, Repr

/-- § 41a Abs 3 Z 1 und Abs 5: die Größenklasse der Brandfläche in Quadratmetern (1 Hektar = 10 000 m²).
    @key 10010371/p41a/abs3/z1
    @key 10010371/p41a/abs5 -/
def klasse (flaecheM2 : Nat) : Klasse :=
  if flaecheM2 < 3000 then .klein
  else if flaecheM2 ≤ 30000 then .mittel
  else if flaecheM2 < 300000 then .gross
  else .extrem

/-- Die Dauerstufe nach Abs 3 Z 3. -/
inductive Dauer where
  | bisEinTag | ueberEinTag | ueberZweiTage
  deriving DecidableEq, Repr

/-- § 41a Abs 3 Z 3: die Dauer der Brandbekämpfung in Minuten.
    @key 10010371/p41a/abs3/z3 -/
def dauer (minuten : Nat) : Dauer :=
  if minuten ≤ 24 * 60 then .bisEinTag
  else if minuten ≤ 48 * 60 then .ueberEinTag
  else .ueberZweiTage

/-- Art der Brandbekämpfung nach Abs 3 Z 2. -/
inductive Art where
  | normal | erschwert | nichtGeregelt | offen
  deriving DecidableEq, Repr

/-- Die Feststellungen zum Gelände. Eine `Wertung` ist offen, wenn sie nicht entschieden ist. -/
structure Gelaende where
  flach : Wertung := .offen
  gutErschlossen : Wertung := .offen
  unwegsamAlpinerSchutzwald : Wertung := .offen
  schwierigeWasserversorgung : Wertung := .offen
  hangneigungGrad : Nat

/-- § 41a Abs 3 Z 2: erschwert nur, wenn das Gelände unwegsam und alpiner Schutzwald ist, die Wasserversorgung schwierig und die
    Hangneigung über 30° liegt; normal im flachen, gut erschlossenen Gelände.
    @key 10010371/p41a/abs3/z2 -/
def art (g : Gelaende) : Art :=
  let erschwert := Wertung.und (Wertung.und g.unwegsamAlpinerSchutzwald g.schwierigeWasserversorgung)
    (Wertung.ofBool (decide (30 < g.hangneigungGrad)))
  let normal := Wertung.und g.flach g.gutErschlossen
  match erschwert, normal with
  | .ja, _ => .erschwert
  | .nein, .ja => .normal
  | .nein, .nein => .nichtGeregelt
  | _, _ => .offen

/-! ## Die Abgeltung (Abs 2, 4 und 5) -/

/-- Womit die Bekämpfungskosten der Feuerwehr abgegolten werden. -/
inductive Abgeltung where
  | pauschaltarif (k : Klasse)
  | entschaedigungAbs5
  deriving DecidableEq, Repr

/-- § 41a Abs 2, 4 und 5: Pauschaltarif unter 30 Hektar, Kostenersatz nach Abs 5 ab 30 Hektar. `none` für Brände vor dem 1. Juli 2024.
    @key 10010371/p41a/abs2
    @key 10010371/p41a/abs4 -/
def abgeltung (brand : Datum) (flaecheM2 : Nat) : Option Abgeltung :=
  if Datum.lt brand inKraft then none
  else some (match klasse flaecheM2 with
    | .extrem => .entschaedigungAbs5
    | k => .pauschaltarif k)

/-! ## Entschädigung bei Eigentumseingriffen (Abs 7) -/

/-- § 41a Abs 7 Satz 2: Besteht der Anspruch auf Schadloshaltung? Ausgeschlossen, soweit die Maßnahme Schäden vom Verpflichteten oder
    seinem Haushalt abwehrte oder diese ein Verschulden am Brand trifft. `abwehrEigen = ja` heißt: ausschließlich dafür; bei nur
    teilweisem Eigenschutz entfällt der Anspruch nur insoweit (nicht gerechnet; Eingabe `offen`). Dienst- und Sachleistungen (Abs 6)
    trifft dieser Ausschluss nicht.
    @key 10010371/p41a/abs7 -/
def schadloshaltung (eingriffBehoerdlich abwehrEigen verschulden : Wertung) : Wertung :=
  Wertung.und eingriffBehoerdlich (Wertung.und (Wertung.nicht abwehrEigen) (Wertung.nicht verschulden))

/-- § 41a Abs 8: Die Vorteile aus der Bekämpfung werden auf die Entschädigung angerechnet (Cent); mehr als die Entschädigung wird nicht
    abgezogen (**Lesart**).
    @key 10010371/p41a/abs8 -/
def angerechnet (entschaedigungCent vorteilCent : Nat) : Nat := entschaedigungCent - vorteilCent

/-! ## Die Fristen (Abs 9 und 11) -/

/-- Rechnerisches Ende der Sechsmonatsfrist nach Abs 9 (§ 902 Abs 2 ABGB, § 32 Abs 2 AVG). -/
def antragsEnde (ende : Datum) : Datum := Datum.plusMonate ende 6

/-- Verfahrensfrist oder materielle Frist mit einer Handlung: § 33 Abs 2 AVG oder Art 5 EuFrÜb
    (`Grundlagen.Fristende.rechtzeitigAvgOderArt5`), beide lassen ein Ende am Samstag, Sonntag oder Feiertag auf den nächsten Werktag
    rücken; sie gehen nur am Karfreitag und am 24. Dezember auseinander. -/
def rechtzeitig (rechnerisch tag : Datum) : Wertung :=
  AustrianLawLean.Grundlagen.Fristende.rechtzeitigAvgOderArt5 rechnerisch tag

/-- § 41a Abs 9 Satz 1: Ist der Antrag am Tag `antrag` rechtzeitig, wenn die Bekämpfungsmaßnahmen am Tag `ende` endeten? `none` für
    Brände vor dem 1. Juli 2024 (`brand`).
    @key 10010371/p41a/abs9/satz1 -/
def antragRechtzeitig (brand ende antrag : Datum) : Option Wertung :=
  if Datum.lt brand inKraft then none
  else some (rechtzeitig (antragsEnde ende) antrag)

/-- § 41a Abs 11 Satz 2: Antrag an den Landeshauptmann binnen eines Jahres ab der Mitteilung. `none` für Mitteilungen vor dem
    1. Juli 2024.
    @key 10010371/p41a/abs11/satz2 -/
def lhAntragRechtzeitig (mitteilung antrag : Datum) : Option Wertung :=
  if Datum.lt mitteilung inKraft then none else some (rechtzeitig (Datum.plusJahre mitteilung 1) antrag)

/-- § 41a Abs 11 Satz 1 und 2: Kann der Anspruchsberechtigte den Landeshauptmann am Tag `heute` anrufen? Erst wenn sechs Monate nach
    Vorlage des Antrags keine gütliche Einigung zustande gekommen ist, und nach der Mitteilung darüber (`mitteilung`) nur ein Jahr lang.
    `none` für Vorlagen vor dem 1. Juli 2024.
    @key 10010371/p41a/abs11/satz1 -/
def anrufungMoeglich (vorlage heute : Datum) (einig : Wertung) (mitteilung : Option Datum) : Option Wertung :=
  if Datum.lt vorlage inKraft then none
  else if Datum.le heute (Datum.plusMonate vorlage 6) then some .nein
  else some (Wertung.und (Wertung.nicht einig) (match mitteilung with
    | some m => rechtzeitig (Datum.plusJahre m 1) heute
    | none => .ja))

/-- § 41a Abs 9: Wer den Antrag auf Pauschaltarif oder Entschädigung nach Abs 5 stellt. -/
inductive Feuerwehr where
  | freiwillige | beruf | betrieb
  deriving DecidableEq, Repr

/-- Antragsteller. -/
inductive Antragsteller where
  | feuerwehrOderGemeinde | gemeinde | betrieb
  deriving DecidableEq, Repr

/-- § 41a Abs 9 Z 1 bis 3.
    @key 10010371/p41a/abs9/z1
    @key 10010371/p41a/abs9/z2
    @key 10010371/p41a/abs9/z3 -/
def antragsteller : Feuerwehr → Antragsteller
  | .freiwillige => .feuerwehrOderGemeinde
  | .beruf => .gemeinde
  | .betrieb => .betrieb

/-! ## Sätze -/

/-- Ein Brand ist genau dann ein Extrembrand, wenn mindestens 30 Hektar brannten. -/
theorem klasse_extrem_gdw (a : Nat) : klasse a = .extrem ↔ 300000 ≤ a := by
  unfold klasse
  split
  · simp; omega
  · split
    · simp; omega
    · split <;> simp <;> omega

/-- Genau 3 Hektar sind noch ein Mittelbrand, ein Quadratmeter mehr ein Großbrand; 30 Hektar minus ein Quadratmeter sind noch ein
    Großbrand. -/
theorem klasse_zwischen_30_ha :
    klasse 2999 = .klein ∧ klasse 3000 = .mittel ∧ klasse 30000 = .mittel ∧ klasse 30001 = .gross ∧
      klasse 299999 = .gross ∧ klasse 300000 = .extrem := by decide

/-- Die Dauerstufen an den Grenzen von 24 und 48 Stunden. -/
theorem waldbrand_dauer_grenzen :
    dauer 1440 = .bisEinTag ∧ dauer 1441 = .ueberEinTag ∧ dauer 2880 = .ueberEinTag ∧ dauer 2881 = .ueberZweiTage := by decide

/-- 30° Hangneigung reichen nicht: Erschwert ist die Bekämpfung erst bei mehr als 30°. -/
theorem dreissig_grad_nie_erschwert (g : Gelaende) (h : g.hangneigungGrad ≤ 30) : art g ≠ .erschwert := by
  have : (Wertung.ofBool (decide (30 < g.hangneigungGrad))) = .nein := by
    simp [Wertung.ofBool, show ¬ 30 < g.hangneigungGrad from by omega]
  have h2 : ∀ w : Wertung, Wertung.und w .nein = .nein := by intro w; cases w <;> rfl
  unfold art
  simp only [this, h2]
  cases Wertung.und g.flach g.gutErschlossen <;> simp

/-- Diente der Eingriff ganz dem eigenen Schutz, gibt es keine Schadloshaltung. -/
theorem abwehr_eigen_nein (e v : Wertung) : schadloshaltung e .ja v = .nein := by
  cases e <;> cases v <;> rfl

/-- Verschulden am Brand schließt die Schadloshaltung aus. -/
theorem verschulden_nein (e a : Wertung) : schadloshaltung e a .ja = .nein := by
  cases e <;> cases a <;> rfl

/-- Ab dem ersten Werktag nach dem Ende der sechs Monate ist der Antrag jedenfalls verspätet, der Anspruch verloren. -/
theorem antrag_nach_frist_nein :
    antragRechtzeitig ⟨2026, 7, 10⟩ ⟨2026, 7, 12⟩ ⟨2027, 1, 12⟩ = some .ja ∧
      antragRechtzeitig ⟨2026, 7, 10⟩ ⟨2026, 7, 12⟩ ⟨2027, 1, 13⟩ = some .nein := by decide +kernel +kernel

/-- Endet die Sechsmonatsfrist an einem Sonntag (14. Februar 2027), ist der Montag noch rechtzeitig und der Dienstag zu spät. -/
theorem antrag_ende_sonntag :
    antragRechtzeitig ⟨2026, 8, 1⟩ ⟨2026, 8, 14⟩ ⟨2027, 2, 15⟩ = some .ja ∧
      antragRechtzeitig ⟨2026, 8, 1⟩ ⟨2026, 8, 14⟩ ⟨2027, 2, 16⟩ = some .nein := by decide +kernel

/-- Ein Brand am 30. Juni 2024 fällt nicht unter § 41a, einer am 1. Juli 2024 schon. -/
theorem brand_vor_inkrafttreten :
    abgeltung ⟨2024, 6, 30⟩ 5000 = none ∧ abgeltung ⟨2024, 7, 1⟩ 5000 = some (.pauschaltarif .mittel) := by decide +kernel

/-- Den Landeshauptmann kann man erst nach Ablauf der sechs Monate anrufen. -/
theorem anrufung_erst_nach_sechs_monaten :
    anrufungMoeglich ⟨2026, 3, 1⟩ ⟨2026, 9, 1⟩ .nein none = some .nein ∧
      anrufungMoeglich ⟨2026, 3, 1⟩ ⟨2026, 9, 2⟩ .nein none = some .ja ∧
      anrufungMoeglich ⟨2026, 3, 1⟩ ⟨2030, 1, 1⟩ .nein (some ⟨2026, 10, 1⟩) = some .nein := by decide +kernel

example : klasse 150000 = .gross := by decide
example : abgeltung ⟨2026, 8, 1⟩ 500000 = some .entschaedigungAbs5 := by decide +kernel
example : lhAntragRechtzeitig ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ = some .ja ∧ lhAntragRechtzeitig ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ = some .nein := by decide +kernel
/-- Beispiel: unwegsamer alpiner Schutzwald, Hangneigung 31°. -/
def beispielSteil : Gelaende :=
  { flach := .nein, gutErschlossen := .nein, unwegsamAlpinerSchutzwald := .ja, schwierigeWasserversorgung := .ja,
    hangneigungGrad := 31 }

/-- Beispiel: flaches, gut erschlossenes Gelände. -/
def beispielFlach : Gelaende :=
  { flach := .ja, gutErschlossen := .ja, unwegsamAlpinerSchutzwald := .nein, schwierigeWasserversorgung := .nein,
    hangneigungGrad := 3 }

example : art beispielSteil = .erschwert := by decide
example : art beispielFlach = .normal := by decide
example : angerechnet 100000 30000 = 70000 := by decide
example : antragsteller .beruf = .gemeinde := rfl

end AustrianLawLean.ForstG.Waldbrandkosten
