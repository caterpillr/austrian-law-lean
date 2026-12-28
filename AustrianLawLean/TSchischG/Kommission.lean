import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.TSchischG.Lehrgaenge

/-!
# Tiroler Schischulgesetz 1995: Prüfungskommissionen (§ 34)

Fassung: RIS, Landesrecht Tirol, geltende Fassung vom 28. Dezember 2026, Gesetz LGBl. Nr. 15/1995 (Gesetzesnummer 10000183).
Dokumentnummer: § 34 `LTI40044649` (gilt ab 30. Juli 2020).

* **§ 34 Abs 3 Satz 1 und 2 TSchischG:** „Die Prüfungen sind vor dem Vorsitzenden und drei weiteren Mitgliedern der Prüfungskommission
  abzulegen. Deren Einberufung zu den Prüfungen obliegt dem Vorsitzenden.“
* **§ 34 Abs 3 lit a bis d TSchischG:** „a) für die Abnahme der Schilehrer-Anwärterprüfungen, der Landesschilehrerprüfungen, der
  Diplomschilehrerprüfungen und der Eignungsprüfungen nach § 19 Abs. 4 und § 21 Abs. 4 Personen, die die Diplomschilehrerprüfung erfolgreich
  abgelegt haben;“ „b) für die Abnahme der Schiführerprüfungen und der Eignungsprüfungen nach § 23 Abs. 4 Personen, die die
  Diplomschilehrerprüfung und die Schiführerprüfung, gegebenenfalls im Bereich Snowboard, erfolgreich abgelegt haben;“ „c) für die Abnahme der
  Snowboardlehrer-Anwärterprüfungen, der Snowboardlehrerprüfungen, der Diplomschilehrerprüfung im Bereich Snowboard und der Eignungsprüfungen
  nach § 21 Abs. 4 im Bereich Snowboard und § 27 Abs. 4 Personen, die die Diplomschilehrerprüfung im Bereich Snowboard erfolgreich abgelegt
  haben;“ „d) für die Abnahme der Langlauflehrer-Anwärterprüfungen, der Langlauflehrerprüfungen, der Diplomlanglauflehrerprüfungen und der
  Eignungsprüfungen nach § 31 Abs. 4 und § 32a Abs. 4 Personen, die die Diplomlanglauflehrerprüfung erfolgreich abgelegt haben.“
* **§ 34 Abs 3 letzter Satz TSchischG:** „Die Prüfer nach lit. a bis d müssen weiters eine entsprechende, mindestens sechsmonatige Tätigkeit als
  Lehrkraft an einer inländischen Schischule oder an einer Sportanstalt des Bundes nachweisen.“
* **§ 34 Abs 4 Satz 1 und 5 TSchischG:** „Die Unternehmerprüfung ist vor einer Prüfungskommission abzulegen.“ „Eines der weiteren Mitglieder und
  sein(e) Ersatzmitglied(er) ist (sind) auf Vorschlag des Tiroler Schilehrerverbandes aus dem Kreis der Schischulinhaber zu bestellen.“
* **§ 34 Abs 5 Satz 2 bis 4 TSchischG:** „Die Landesregierung hat die Bestellung zu widerrufen, wenn das betreffende Mitglied seinen Pflichten
  als Mitglied der Prüfungskommission wiederholt nicht nachgekommen ist. Der Verzicht ist gegenüber der Landesregierung schriftlich zu
  erklären. Er wird mit dem Einlangen der Verzichtserklärung bei der Landesregierung unwiderruflich und, sofern in der Verzichtserklärung
  nicht ein späterer Zeitpunkt angegeben ist, wirksam.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die geltende Fassung gilt ab 30. Juli 2020; die zum 1. Jänner 2012 (`LTI40029412`) und 1. Jänner 2019 (`LTI40041913`) gelesenen Fassungen
unterscheiden sich in den Sätzen des Abs 3 nicht. Vor dem 1. Jänner 2012 antworten `befugtAm` und `kommissionRichtig` mit `offen`; `unternehmerkommissionRichtig`
(Abs 4, frühere Fassungen nicht verglichen) vor dem 30. Juli 2020.

## Rechtsprechung

Abfragen im RIS am 28. Dezember 2026 im Normfeld ‚SchischulG Tir 1995‘ bei VwGH, VfGH, LVwG und Justiz: zu § 34 keine Treffer.

## Befunde

* **Ein Snowboard-Diplom ist für alpine Prüfungen eine offene Frage (`nur_snowboarddiplom_alpin_offen`):** Lit a nennt „die
  Diplomschilehrerprüfung“ ohne Bereich; die Snowboard-Variante (§ 22 Abs 1) ist eine Diplomschilehrerprüfung, lit c spricht sie aber gesondert
  an. Das Modell entscheidet nicht, ob sie für alpine Prüfungen genügt.
* **Sechs Monate Praxis braucht jeder Prüfer nach § 34 Abs 3 (`unter_sechs_monaten_nie`):** Auch eine bestandene Diplomprüfung ersetzt die Tätigkeit nicht.

## Nicht modelliert

* § 34 Abs 1, 2, 6 (Vorsitz als Bedienstete des Amtes, Bestellung und Amtsdauer von fünf Jahren, Kanzleiarbeiten), Ersatzmitglieder; Prüfer für die
  Ergänzungsprüfungen nach dem EU-Berufsangelegenheiten-Gesetz (lit a bis d nennt sie nicht).
* Ob die Tätigkeit „entsprechend“ ist (Eingabe in Monaten setzt voraus, dass sie es ist) und ob die Pflichten „wiederholt“ nicht erfüllt sind
  (Wertung).

* @nicht-modelliert 10000183/p34/abs1: Zusammensetzung der Kommission, Vorsitz beim Amt; die Zahl der Prüfenden rechnet Abs 3.
* @nicht-modelliert 10000183/p34/abs2: Bestellung für fünf Jahre durch die Landesregierung.
* @nicht-modelliert 10000183/p34/abs4/lita: Vorsitz durch einen Bediensteten des Amtes (Eingabe `vorsitzender`).
* @nicht-modelliert 10000183/p34/abs4/s1/satz1-2: Ersatzmitglieder.
* @nicht-modelliert 10000183/p34/abs6: Kanzleiarbeiten.
* @nicht-modelliert 10000183/p34/abs5/satz1-2: Ende des Amtes durch Widerruf oder Verzicht; Widerrufspflicht bei wiederholter Pflichtverletzung (Wertung ohne eigene Rechnung).
* @nicht-modelliert 10000183/p34/abs5/satz5: Bestellung eines Nachfolgers für die restliche Dauer.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 34 Tiroler Schischulgesetz 1995 | `unter_sechs_monaten_nie`, `nur_snowboarddiplom_alpin_offen`, `kommission_braucht_drei`, `unternehmerkommission_braucht_inhaber`

namespace AustrianLawLean.TSchischG.Kommission

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TSchischG.Lehrgaenge (Bereich)

/-- § 34 Abs 3: die Prüfungen, für die lit a bis d Prüfer nennen. -/
inductive Pruefung where
  /-- lit a: Schilehrer-Anwärter-, Landesschilehrer- und Diplomschilehrerprüfung, Eignungsprüfungen nach § 19 Abs 4 und § 21 Abs 4. -/
  | schilehrerAnwaerter
  | landesschilehrer
  | diplomschilehrer (b : Bereich)
  | eignung19
  | eignung21 (b : Bereich)
  /-- lit b. -/
  | schifuehrer (b : Bereich)
  | eignung23 (b : Bereich)
  /-- lit c. -/
  | snowboardAnwaerter
  | snowboardlehrer
  | eignung27
  /-- lit d. -/
  | langlaufAnwaerter
  | langlauflehrer
  | diplomlanglauf
  | eignung31
  | eignung32a
  deriving DecidableEq, Repr

/-- Die Befähigungen einer Person, die prüfen soll. -/
structure Pruefer where
  /-- Diplomschilehrerprüfung, alpiner Bereich. -/
  diplomAlpin : Bool
  /-- Diplomschilehrerprüfung im Bereich Snowboard. -/
  diplomSnowboard : Bool
  /-- Schiführerprüfung, alpiner Bereich. -/
  schifuehrerAlpin : Bool
  /-- Schiführerprüfung im Bereich Snowboard. -/
  schifuehrerSnowboard : Bool
  /-- Diplomlanglauflehrerprüfung. -/
  diplomLanglauf : Bool
  /-- Monate der entsprechenden (zur Prüfung passenden) Tätigkeit als Lehrkraft an inländischer Schischule oder Sportanstalt des
      Bundes (§ 34 Abs 3 Schlussteil: „entsprechende“). -/
  monate : Nat
  /-- Aus dem Kreis der Schischulinhaber auf Vorschlag des Verbandes bestellt (Abs 4). -/
  inhaberVorgeschlagen : Bool
  /-- Als Mitglied der Prüfungskommission bestellt (§ 34 Abs 2). -/
  bestellt : Bool
  deriving DecidableEq, Repr

/-- lit a bis d: Liegen die Prüfungen vor, die die lit für `p` verlangt? Wo nur eine Snowboard-Prüfung für eine alpine (oder unbestimmte)
    Abnahme vorliegt, `offen` (Wortlaut „die Diplomschilehrerprüfung“ ohne Bereich; offene Lesart). -/
def pruefungenPassen (p : Pruefung) (q : Pruefer) : Wertung :=
  let diplom : Wertung := if q.diplomAlpin then .ja else if q.diplomSnowboard then .offen else .nein
  let fuehrer : Wertung := if q.schifuehrerAlpin then .ja else if q.schifuehrerSnowboard then .offen else .nein
  match p with
  | .schilehrerAnwaerter | .landesschilehrer | .diplomschilehrer .alpin | .eignung19 | .eignung21 .alpin => diplom
  | .diplomschilehrer .snowboard | .eignung21 .snowboard | .snowboardAnwaerter | .snowboardlehrer | .eignung27 =>
    Wertung.ofBool q.diplomSnowboard
  | .schifuehrer .alpin | .eignung23 .alpin => Wertung.und diplom fuehrer
  | .schifuehrer .snowboard | .eignung23 .snowboard => Wertung.ofBool (q.diplomSnowboard && q.schifuehrerSnowboard)
  | .langlaufAnwaerter | .langlauflehrer | .diplomlanglauf | .eignung31 | .eignung32a => Wertung.ofBool q.diplomLanglauf

/-- § 34 Abs 3 letzter Satz: mindestens sechs Monate Tätigkeit. -/
def mindestmonate : Nat := 6

/-- Erfüllt `q` die Erfordernisse, um als bestelltes weiteres Mitglied die Prüfung `p` abzunehmen? Die Bestellung selbst prüfen
    `kommissionRichtig` und `unternehmerkommissionRichtig`.

    @key 10000183/p34/abs3 -/
def befugt (p : Pruefung) (q : Pruefer) : Wertung :=
  Wertung.und (pruefungenPassen p q) (Wertung.ofBool (decide (mindestmonate ≤ q.monate)))

/-- Beginn der gelesenen Fassungen. -/
def gelesenAb : Datum := ⟨2012, 1, 1⟩

/-- `befugt` am `stichtag`; vor dem 1. Jänner 2012 `offen`. -/
def befugtAm (p : Pruefung) (q : Pruefer) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag gelesenAb then .offen else befugt p q

/-- § 34 Abs 3 Satz 1: Vorsitzender und drei weitere, befugte Mitglieder. Die weiteren Mitglieder müssen bestellt sein (§ 34 Abs 2; Eingabe
    `bestellt`). Vor dem 1. Jänner 2012 `offen`.

    @key 10000183/p34/abs3/satz1 -/
def kommissionRichtig (vorsitzender : Bool) (p : Pruefung) (weitere : List Pruefer) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag gelesenAb then .offen else
  Wertung.und (Wertung.ofBool (vorsitzender && weitere.length == 3 && weitere.all (·.bestellt))) (weitere.foldr (fun q w => Wertung.und (befugt p q) w) .ja)

/-- § 34 Abs 4: Kommission der Unternehmerprüfung: Vorsitzender, drei weitere Mitglieder, eines davon aus dem Kreis der Schischulinhaber
    auf Vorschlag des Verbandes. Die weiteren Mitglieder müssen bestellt sein (§ 34 Abs 2). Vor dem 30. Juli 2020 (geltende Fassung) `offen`.

    @key 10000183/p34/abs4/satz1-2
    @key 10000183/p34/abs4/litb
    @key 10000183/p34/abs4/s1/satz3 -/
def unternehmerkommissionRichtig (vorsitzender : Bool) (weitere : List Pruefer) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2020, 7, 30⟩ then .offen else
  Wertung.ofBool (vorsitzender && weitere.length == 3 && weitere.all (·.bestellt) && weitere.any (·.inhaberVorgeschlagen))

/-- § 34 Abs 5 Satz 4: Wirksamkeit des Verzichts: mit dem Einlangen, außer die Erklärung nennt einen späteren Zeitpunkt.

    @key 10000183/p34/abs5/satz3-4 -/
def verzichtWirksamAb (einlangen : Datum) (angegeben : Option Datum) : Datum :=
  match angegeben with
  | none => einlangen
  | some d => if Datum.lt einlangen d then d else einlangen

/-- **Satz (§ 34 Abs 3 letzter Satz):** Unter sechs Monaten Tätigkeit ist niemand befugt, gleichgültig, welche Prüfungen vorliegen. -/
theorem unter_sechs_monaten_nie (p : Pruefung) (q : Pruefer) (h : q.monate < 6) : befugt p q = .nein := by
  have hm : decide (mindestmonate ≤ q.monate) = false := decide_eq_false (by unfold mindestmonate; omega)
  unfold befugt
  rw [hm]
  cases pruefungenPassen p q <;> rfl

/-- Bestellter Musterprüfer mit nichts als den sechs Monaten. -/
def muster : Pruefer :=
  { diplomAlpin := false, diplomSnowboard := false, schifuehrerAlpin := false, schifuehrerSnowboard := false, diplomLanglauf := false,
    monate := 6, inhaberVorgeschlagen := false, bestellt := true }

/-- **Satz (offene Lesart, lit a):** Wer nur die Diplomschilehrerprüfung im Bereich Snowboard hat, ist für die alpine Anwärterprüfung offen,
    für die Snowboardlehrerprüfung befugt; mit der alpinen Prüfung ist es umgekehrt eindeutig: alpin ja, Snowboard nein. -/
theorem nur_snowboarddiplom_alpin_offen :
    befugt .schilehrerAnwaerter { muster with diplomSnowboard := true } = .offen ∧
    befugt .snowboardlehrer { muster with diplomSnowboard := true } = .ja ∧
    befugt .schilehrerAnwaerter { muster with diplomAlpin := true } = .ja ∧
    befugt .snowboardlehrer { muster with diplomAlpin := true } = .nein := by decide

/-- Beispiele für jede lit, beidseitig. -/
theorem lit_beispiele :
    befugt (.schifuehrer .alpin) { muster with diplomAlpin := true, schifuehrerAlpin := true } = .ja ∧
    befugt (.schifuehrer .alpin) { muster with diplomAlpin := true } = .nein ∧
    befugt (.schifuehrer .snowboard) { muster with diplomAlpin := true, schifuehrerAlpin := true } = .nein ∧
    befugt (.eignung23 .snowboard) { muster with diplomSnowboard := true, schifuehrerSnowboard := true } = .ja ∧
    befugt .diplomlanglauf { muster with diplomLanglauf := true } = .ja ∧
    befugt .langlaufAnwaerter { muster with diplomAlpin := true } = .nein ∧
    befugt (.eignung21 .snowboard) { muster with diplomSnowboard := true } = .ja ∧
    befugt .eignung19 { muster with diplomAlpin := true, monate := 5 } = .nein := by decide

/-- **Satz (§ 34 Abs 3 Satz 1):** Richtig besetzt ist nur eine Kommission mit Vorsitzendem und genau drei weiteren Mitgliedern. -/
theorem kommission_braucht_drei (v : Bool) (p : Pruefung) (l : List Pruefer) (stichtag : Datum)
    (h : kommissionRichtig v p l stichtag = .ja) : v = true ∧ l.length = 3 := by
  have hs : Datum.lt stichtag gelesenAb = false := by
    cases hb : Datum.lt stichtag gelesenAb
    · rfl
    · simp [kommissionRichtig, hb] at h
  cases hv : (v && l.length == 3)
  · unfold kommissionRichtig at h
    rw [hs, hv] at h
    cases hf : l.foldr (fun q w => Wertung.und (befugt p q) w) .ja <;> rw [hf] at h <;> cases h
  · simp only [Bool.and_eq_true, beq_iff_eq] at hv
    exact hv

/-- **Satz (§ 34 Abs 4):** Ohne ein auf Vorschlag des Verbandes aus den Schischulinhabern bestelltes Mitglied ist die Unternehmerkommission
    nicht richtig besetzt. -/
theorem unternehmerkommission_braucht_inhaber (v : Bool) (l : List Pruefer) (h : ∀ q ∈ l, q.inhaberVorgeschlagen = false) :
    unternehmerkommissionRichtig v l ⟨2026, 1, 1⟩ = .nein := by
  have : l.any (·.inhaberVorgeschlagen) = false := by
    simpa [List.any_eq_false] using h
  simp [unternehmerkommissionRichtig, this]
  rfl

/-- Beispiele: drei befugte Mitglieder sind richtig, zwei oder vier nicht, ein unbefugtes macht die Besetzung falsch. -/
theorem pruefungskommission_beispiele :
    let g := { muster with diplomAlpin := true }
    kommissionRichtig true .landesschilehrer [g, g, g] ⟨2026, 1, 1⟩ = .ja ∧ kommissionRichtig true .landesschilehrer [g, g] ⟨2026, 1, 1⟩ = .nein ∧
    kommissionRichtig true .landesschilehrer [g, g, g, g] ⟨2026, 1, 1⟩ = .nein ∧ kommissionRichtig false .landesschilehrer [g, g, g] ⟨2026, 1, 1⟩ = .nein ∧
    kommissionRichtig true .landesschilehrer [g, g, muster] ⟨2026, 1, 1⟩ = .nein ∧
    kommissionRichtig true .landesschilehrer [g, g, { g with bestellt := false }] ⟨2026, 1, 1⟩ = .nein ∧
    unternehmerkommissionRichtig true [muster, { muster with bestellt := false }, { muster with inhaberVorgeschlagen := true }] ⟨2026, 1, 1⟩ = .nein ∧
    kommissionRichtig true .landesschilehrer [g, g, { muster with diplomSnowboard := true }] ⟨2026, 1, 1⟩ = .offen ∧
    unternehmerkommissionRichtig true [muster, muster, { muster with inhaberVorgeschlagen := true }] ⟨2026, 1, 1⟩ = .ja ∧
    unternehmerkommissionRichtig false [muster, muster, { muster with inhaberVorgeschlagen := true }] ⟨2026, 1, 1⟩ = .nein ∧
    unternehmerkommissionRichtig true [{ muster with inhaberVorgeschlagen := true }] ⟨2026, 1, 1⟩ = .nein ∧
    kommissionRichtig true .landesschilehrer [g, g, g] ⟨2011, 12, 31⟩ = .offen ∧
    unternehmerkommissionRichtig true [g, g, { muster with inhaberVorgeschlagen := true }] ⟨2020, 7, 29⟩ = .offen := by decide

/-- Beispiele (Verzicht, Stichtag). -/
theorem verzicht_und_stichtag :
    verzichtWirksamAb ⟨2026, 5, 4⟩ none = ⟨2026, 5, 4⟩ ∧ verzichtWirksamAb ⟨2026, 5, 4⟩ (some ⟨2026, 9, 1⟩) = ⟨2026, 9, 1⟩ ∧
    verzichtWirksamAb ⟨2026, 5, 4⟩ (some ⟨2026, 1, 1⟩) = ⟨2026, 5, 4⟩ ∧
    befugtAm .landesschilehrer { muster with diplomAlpin := true } ⟨2011, 12, 31⟩ = .offen ∧
    befugtAm .landesschilehrer { muster with diplomAlpin := true } ⟨2012, 1, 1⟩ = .ja := by decide

end AustrianLawLean.TSchischG.Kommission
