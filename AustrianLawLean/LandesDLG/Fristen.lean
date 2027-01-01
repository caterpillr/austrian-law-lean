import AustrianLawLean.Grundlagen.Fristende

/-!
# Fristen der Landesdienstleistungsgesetze (Burgenland, Salzburg, Steiermark, Tirol)

Keine Rechtsauskunft. Siehe README.

Die vier Landesgesetze setzen die Dienstleistungsrichtlinie (2006/123/EG) weitgehend gleich um. Die gemeinsamen Rechenregeln stehen hier;
welches Gesetz welche Regel nennt, sagen die Fachmodule.

* **Werktage vor einer Maßnahme** („frühestens fünfzehn Werktage nach Absendung“, Bgld § 16 Abs 3, Slbg § 17 Abs 3, Stmk § 18 Abs 4,
  Tir § 17 Abs 3), in dringenden Fällen abweichend.
* **Beginn mit dem dritten Werktag** („Behördliche Entscheidungsfristen beginnen erst mit dem dritten Werktag nach der Einbringung“,
  Bgld § 2 Abs 4, Slbg § 3 Abs 4, Stmk § 5 Abs 4). Tirol hat diesen Satz nicht.
* **Drei Monate** Entscheidungsfrist, soweit die Verwaltungsvorschriften die Genehmigung kraft Gesetzes vorsehen und nichts anderes
  bestimmen (Bgld § 8, Slbg § 10, Tir § 10; die Steiermark regelt keine Dauer).
* **Vier Wochen**, um nach Zustellung der Bestätigung einen Bescheid zu begehren (Bgld § 8 Abs 4, Slbg § 10 Abs 4, Tir § 10 Abs 4).

## Geltungsbeginn

Die verwendeten Fassungen gelten spätestens seit 1. Jänner 2020 (Fundstellen in den Fachmodulen). Für Ereignisse vor dem 1. Jänner 2021
gibt es keine Fristenrechnung (`stichtag`): ältere Fassungen und die Fristenhemmung im Frühjahr 2020 sind nicht gerechnet. Dass ohne
Vorsehung der Verwaltungsvorschriften keine Genehmigung kraft Gesetzes eintritt (`fingiert`), prüft keine Tage.

## Lesarten

* **Werktag.** Kein Sonntag und kein gesetzlicher Feiertag (§ 7 Abs 2 ARG). Ob der Samstag zählt, sagen die Gesetze nicht: beide Lesarten
  werden gerechnet, und wo sie verschieden ausgehen, ist das Ergebnis `offen`. Karfreitag und 24. Dezember zählen als Werktage. Der
  fünfzehnte Werktag selbst ist schon zulässig.
* **Monate und Wochen (Anwendung).** Das Verfahren führt eine Verwaltungsbehörde; gerechnet wird nach § 32 Abs 2 AVG. Für den Antrag der
  Partei (vier Wochen) gilt die Verschiebung nach § 33 Abs 2 AVG (`fristendeAvg33`). Für die Entscheidungsfrist der Behörde ist offen, ob
  ein freier letzter Tag sie verlängert: zwischen dem rechnerischen und dem verschobenen Ende lautet das Ergebnis `offen`.
* **Dritter Werktag nach einer Verbesserung.** Wird der Antrag erst später mängelfrei, ist offen, ob auch die Verbesserung eine
  „Einbringung“ ist, nach der wieder bis zum dritten Werktag gewartet wird; wo das das Ergebnis ändert, ist es `offen`.
* **Tag der Entscheidung.** `e` ist der Tag, an dem der Bescheid erlassen, also zugestellt oder verkündet wird, nicht sein Datum.
* **Dritter Werktag als Beginn.** Die Dreimonatsfrist endet an dem Tag, der nach seiner Zahl dem Tag des Beginns entspricht.

## Befunde

* Ohne Dringlichkeit, und wenn kein anderer Unionsrechtsakt die Zusammenarbeit regelt, ist die Wartefrist vor Ablauf von fünfzehn
  Kalendertagen nie gewahrt, unter keiner Lesart des Werktags (`wartefrist_mindestens_15_tage`).
* Eine Verlängerung der Entscheidungsfrist hat im Gesetz keine bestimmte Dauer; eine sonst verspätete Entscheidung ist dann `offen`.

## Nicht modelliert

* Die Dauer einer Verlängerung („einmal angemessen“). Eine Verlängerung als `ja` ist eine wirksame: begründet und den Parteien vor
  Fristablauf mitgeteilt.
* Fristenhemmung im Frühjahr 2020 (vor dem Stichtag).
-/

-- Modultabelle: Fristen der Landesdienstleistungsgesetze: Werktage, drei Monate, vier Wochen (Bgld, Slbg, Stmk, Tir) | `wartefrist_mindestens_15_tage`

namespace AustrianLawLean.LandesDLG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33 rechtzeitigMitOderOhneVerschiebung)

/-- Erster Tag, für den das Modell ein Ergebnis ausgibt (Dateikopf, Geltungsbeginn). -/
def stichtag : Datum := ⟨2021, 1, 1⟩

/-- Werktag nach der Lesart `samstagZaehlt`; der Tag als Tageszahl (`Datum.toTag`). -/
def werktag (samstagZaehlt : Bool) (t : Nat) : Bool :=
  let d := Datum.ofTag t
  let w := Datum.wochentag d
  !(w == 6 || (w == 5 && !samstagZaehlt) || ARG.Feiertage.istFeiertag d)

/-- Der nächste Werktag nach `t`, höchstens `fuel` Tage weit gesucht. -/
def naechsterWerktag (samstagZaehlt : Bool) : Nat → Nat → Nat
  | 0, t => t
  | fuel + 1, t =>
    if werktag samstagZaehlt (t + 1) then t + 1 else naechsterWerktag samstagZaehlt fuel (t + 1)

/-- Der `k`-te Werktag nach `t`; `t` selbst zählt nicht mit. -/
def kterWerktag (samstagZaehlt : Bool) : Nat → Nat → Nat
  | 0, t => t
  | k + 1, t => naechsterWerktag samstagZaehlt 14 (kterWerktag samstagZaehlt k t)

/-- Der `k`-te Werktag nach dem Tag `e`. -/
def werktagNach (samstagZaehlt : Bool) (e : Datum) (k : Nat) : Datum :=
  Datum.ofTag (kterWerktag samstagZaehlt k e.toTag)

/-- Zwei Lesarten zusammengeführt: gleiches Ergebnis bleibt, sonst `offen`. -/
def kombiniere : Wertung → Wertung → Wertung
  | .ja, .ja => .ja
  | .nein, .nein => .nein
  | _, _ => .offen

/-- Beginn der Entscheidungsfrist: mit dem dritten Werktag nach der Einbringung (`dritter`) oder mit der Einbringung, jedenfalls nicht vor
dem Einlangen des mängelfreien Antrags (`mangelfrei`). -/
def beginnFrist (samstagZaehlt dritter : Bool) (einlangen mangelfrei : Datum) : Datum :=
  let b := if dritter then werktagNach samstagZaehlt einlangen 3 else einlangen
  if Datum.le b mangelfrei then mangelfrei else b

/-- Drei Monate ab dem Beginn (§ 32 Abs 2 AVG); ein freier letzter Tag führt bis zum nächsten Werktag zu `offen` (Dateikopf). -/
def dreiMonate (samstagZaehlt dritter : Bool) (einlangen mangelfrei e : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate (beginnFrist samstagZaehlt dritter einlangen mangelfrei) 3) e

/-- Dreimonatsfrist unter beiden Lesarten des Samstags, mit dem dritten Werktag sowohl nach dem ersten Einlangen als auch nach dem
mängelfreien Einlangen (Dateikopf) und, wenn offen ist, ob der dritte Werktag gilt (`dritter`), unter beiden Anfängen. -/
def dreiMonateLesarten (dritter : Wertung) (einlangen mangelfrei e : Datum) : Wertung :=
  let g (s d : Bool) := kombiniere (dreiMonate s d einlangen mangelfrei e) (dreiMonate s d mangelfrei mangelfrei e)
  let f (d : Bool) := kombiniere (g true d) (g false d)
  match dritter with
  | .ja => f true
  | .nein => f false
  | .offen => kombiniere (f true) (f false)

/-- Eine Verlängerung (`ja` oder `offen`) macht eine sonst nicht rechtzeitige Entscheidung `offen`. -/
def verlaengerungWirkt : Wertung → Wertung → Wertung
  | .nein, r => r
  | _, .ja => .ja
  | _, _ => .offen

/-- Ist die Entscheidung am Tag `e` innerhalb der Dreimonatsfrist ergangen? `none`: Die Frist dieses Gesetzes gilt nicht (die
Verwaltungsvorschriften sehen keine Genehmigung kraft Gesetzes vor, `vorgesehen = nein`, oder bestimmen eine andere Frist), der Fall liegt
vor dem Stichtag, oder die Tage passen nicht zusammen. -/
def entscheidung (dritter vorgesehen andereFrist verlaengert : Wertung) (einlangen mangelfrei e : Datum) : Option Wertung :=
  if Datum.lt einlangen stichtag || Datum.lt mangelfrei einlangen || Datum.lt e einlangen then none else
  let r := verlaengerungWirkt verlaengert (dreiMonateLesarten dritter einlangen mangelfrei e)
  match vorgesehen, andereFrist with
  | .nein, _ => none
  | _, .ja => none
  | .ja, .nein => some r
  | .offen, .nein => some (if r == .ja then .ja else .offen)
  | _, _ => some .offen

/-- Gilt die Genehmigung kraft Gesetzes? Nur wenn die Verwaltungsvorschriften das vorsehen und die Entscheidung nicht rechtzeitig war.
`rechtzeitig` ist das Ergebnis von `entscheidung`. -/
def fingiert (vorgesehen : Wertung) (rechtzeitig : Option Wertung) : Option Wertung :=
  match vorgesehen, rechtzeitig with
  | .nein, _ => some .nein
  | _, none => none
  | _, some .ja => some .nein
  | .ja, some .nein => some .ja
  | _, some _ => some .offen

/-- Wird der Bescheid über die Genehmigung kraft Gesetzes am Tag `e` noch rechtzeitig begehrt (vier Wochen ab der Zustellung der
Bestätigung)? `e` ist der Tag des Einlangens oder der Übergabe an die Post (§ 33 Abs 3 AVG). -/
def begehren (zustellung e : Datum) : Option Wertung :=
  if Datum.lt zustellung stichtag || Datum.lt e zustellung then none else
  some (Wertung.ofBool (Datum.le e (fristendeAvg33 (Datum.plusTage zustellung 28))))

/-- Steht die Wartefrist einer Maßnahme am Tag `m` nicht entgegen (fünfzehn Werktage nach der Absendung `absendung`, in dringenden Fällen
abweichend)? Der Abschnitt gilt nicht, soweit in Umsetzung anderer Unionsrechtsakte eine Verwaltungszusammenarbeit vorgesehen ist
(`andereZusammenarbeit`: `ja` ergibt `none`, `offen` ergibt `offen`). Ein `ja` sagt nichts über die übrigen Voraussetzungen der Maßnahme
(Ersuchen, Antwort, Mitteilung). -/
def wartefrist (andereZusammenarbeit dringend : Wertung) (absendung m : Datum) : Option Wertung :=
  if Datum.lt absendung stichtag || Datum.lt m absendung then none else
  if andereZusammenarbeit == .ja then none else
  let r := kombiniere (Wertung.ofBool (decide (kterWerktag true 15 absendung.toTag ≤ m.toTag)))
    (Wertung.ofBool (decide (kterWerktag false 15 absendung.toTag ≤ m.toTag)))
  some (if andereZusammenarbeit == .offen then .offen else match dringend, r with
    | .ja, _ => .ja
    | .nein, r => r
    | .offen, .ja => .ja
    | .offen, _ => .offen)

/-! ## Sätze -/

/-- Der nächste Werktag liegt mindestens einen Tag später. -/
theorem naechsterWerktag_ge (s : Bool) : ∀ (fuel t : Nat), t + 1 ≤ naechsterWerktag s (fuel + 1) t := by
  intro fuel
  induction fuel with
  | zero =>
    intro t
    unfold naechsterWerktag
    split
    · exact Nat.le_refl _
    · exact Nat.le_refl _
  | succ n ih =>
    intro t
    unfold naechsterWerktag
    split
    · exact Nat.le_refl _
    · exact Nat.le_trans (Nat.le_succ _) (ih (t + 1))

/-- Der `k`-te Werktag liegt mindestens `k` Kalendertage später, unter beiden Lesarten des Samstags. -/
theorem kterWerktag_ge (s : Bool) (t : Nat) : ∀ k, t + k ≤ kterWerktag s k t
  | 0 => Nat.le_refl t
  | k + 1 => by
    have h := kterWerktag_ge s t k
    have h2 : kterWerktag s k t + 1 ≤ naechsterWerktag s 14 (kterWerktag s k t) := naechsterWerktag_ge s 13 _
    show t + (k + 1) ≤ naechsterWerktag s 14 (kterWerktag s k t)
    omega

/-- Ohne Dringlichkeit und ohne anderen Unionsrechtsakt ist die Wartefrist vor dem fünfzehnten Kalendertag nach der Absendung nie gewahrt. -/
theorem wartefrist_mindestens_15_tage (a m : Datum) (h1 : Datum.lt a stichtag = false) (h2 : Datum.lt m a = false)
    (h : m.toTag < a.toTag + 15) : wartefrist .nein .nein a m = some .nein := by
  have ht := kterWerktag_ge true a.toTag 15
  have hf := kterWerktag_ge false a.toTag 15
  unfold wartefrist
  generalize kterWerktag true 15 a.toTag = x at ht ⊢
  generalize kterWerktag false 15 a.toTag = y at hf ⊢
  generalize a.toTag = n at h ht hf
  generalize m.toTag = k at h ⊢
  have nt : ¬ x ≤ k := by omega
  have nf : ¬ y ≤ k := by omega
  simp [h1, h2, nt, nf, Wertung.ofBool, kombiniere]

/-- Ausgewiesen (entfaltet die Definition): Mit möglicher Verlängerung ist eine sonst nicht rechtzeitige Entscheidung `offen`, nie `nein`. -/
theorem verlaengerung_nie_nein (r : Wertung) (h : r ≠ .ja) : verlaengerungWirkt .ja r = .offen := by
  cases r <;> simp_all [verlaengerungWirkt]

/-- Ausgewiesen (entfaltet die Definition): Wo die Vorschriften keine Genehmigung kraft Gesetzes vorsehen, setzt dieses Gesetz auch keine Dreimonatsfrist. -/
theorem ohne_vorsehung_keine_frist (d a v : Wertung) (x y e : Datum) : entscheidung d .nein a v x y e = none := by
  simp only [entscheidung]
  split <;> rfl

/-- Beispiel: Der fünfzehnte Werktag nach Montag, 1. 2. 2027: ohne Samstag Montag, 22. 2., mit Samstag Donnerstag, 18. 2. -/
example : werktagNach false ⟨2027, 2, 1⟩ 15 = ⟨2027, 2, 22⟩ ∧ werktagNach true ⟨2027, 2, 1⟩ 15 = ⟨2027, 2, 18⟩ ∧
    wartefrist .nein .nein ⟨2027, 2, 1⟩ ⟨2027, 2, 17⟩ = some .nein ∧ wartefrist .nein .nein ⟨2027, 2, 1⟩ ⟨2027, 2, 18⟩ = some .offen ∧
    wartefrist .nein .nein ⟨2027, 2, 1⟩ ⟨2027, 2, 22⟩ = some .ja ∧ wartefrist .nein .ja ⟨2027, 2, 1⟩ ⟨2027, 2, 2⟩ = some .ja ∧
    wartefrist .nein .offen ⟨2027, 2, 1⟩ ⟨2027, 2, 2⟩ = some .offen ∧ wartefrist .nein .nein ⟨2020, 2, 1⟩ ⟨2020, 3, 2⟩ = none ∧
    wartefrist .ja .nein ⟨2027, 2, 1⟩ ⟨2027, 2, 22⟩ = none ∧ wartefrist .offen .nein ⟨2027, 2, 1⟩ ⟨2027, 2, 22⟩ = some .offen := by
  decide +kernel

/-- Beispiel zu `wartefrist_mindestens_15_tage`: Absendung 1. 3. 2027, Maßnahme am 15. 3. 2027. -/
example : wartefrist .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .nein :=
  wartefrist_mindestens_15_tage _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Beispiel zu `verlaengerung_nie_nein` und `ohne_vorsehung_keine_frist`. -/
example : verlaengerungWirkt .ja .nein = .offen ∧
    entscheidung .nein .nein .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = none :=
  ⟨verlaengerung_nie_nein _ (by decide), ohne_vorsehung_keine_frist ..⟩

/-- Beispiel: Beginn am Freitag, 5. 3. 2027, drei Monate: Samstag, 5. 6. Bis dahin `ja`, am Sonntag und Montag `offen`, am Dienstag, 8. 6.,
`nein`. -/
example : entscheidung .nein .ja .nein .nein ⟨2027, 3, 5⟩ ⟨2027, 3, 5⟩ ⟨2027, 6, 5⟩ = some .ja ∧
    entscheidung .nein .ja .nein .nein ⟨2027, 3, 5⟩ ⟨2027, 3, 5⟩ ⟨2027, 6, 7⟩ = some .offen ∧
    entscheidung .nein .ja .nein .nein ⟨2027, 3, 5⟩ ⟨2027, 3, 5⟩ ⟨2027, 6, 8⟩ = some .nein ∧
    entscheidung .nein .offen .nein .nein ⟨2027, 3, 5⟩ ⟨2027, 3, 5⟩ ⟨2027, 6, 8⟩ = some .offen ∧
    entscheidung .nein .ja .ja .nein ⟨2027, 3, 5⟩ ⟨2027, 3, 5⟩ ⟨2027, 6, 5⟩ = none ∧
    entscheidung .nein .ja .nein .nein ⟨2027, 3, 5⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 4⟩ = none := by
  decide +kernel

/-- Beispiel: Antrag am 1. 3. 2027, mängelfrei erst am 1. 4. Mit dem dritten Werktag ist ein Bescheid am 5. 7. `offen` (je nachdem, ob
nach der Verbesserung wieder drei Werktage abzuwarten sind), ohne ihn `nein`. -/
example : entscheidung .ja .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 7, 5⟩ = some .offen ∧
    entscheidung .nein .ja .nein .nein ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ ⟨2027, 7, 5⟩ = some .nein := by
  decide +kernel

/-- Beispiel: Vier Wochen ab 24. 11. 2029 enden rechnerisch am Samstag, 22. 12.; der 24. 12. ist nach § 33 Abs 2 AVG frei, die Frist läuft
bis Donnerstag, 27. 12. -/
example : begehren ⟨2029, 11, 24⟩ ⟨2029, 12, 27⟩ = some .ja ∧ begehren ⟨2029, 11, 24⟩ ⟨2029, 12, 28⟩ = some .nein ∧
    begehren ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = none := by
  decide +kernel

/-- Beispiel: Ein Bescheid am Antragstag ist auch bei offener Vorsehung rechtzeitig, eine Genehmigung kraft Gesetzes tritt nicht ein. -/
example : entscheidung .nein .offen .nein .nein ⟨2027, 3, 5⟩ ⟨2027, 3, 5⟩ ⟨2027, 3, 5⟩ = some .ja := by decide +kernel

/-- Beispiel: Aus einer rechtzeitigen Entscheidung folgt keine Genehmigung kraft Gesetzes, aus einer verspäteten nur mit Vorsehung. -/
example : fingiert .ja (some .ja) = some .nein ∧ fingiert .ja (some .nein) = some .ja ∧ fingiert .nein none = some .nein ∧
    fingiert .offen (some .nein) = some .offen ∧ fingiert .ja (some .offen) = some .offen ∧ fingiert .ja none = none := by
  decide

end AustrianLawLean.LandesDLG.Fristen
