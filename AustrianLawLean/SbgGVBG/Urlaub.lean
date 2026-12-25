import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gemeinde-Vertragsbedienstetengesetz 2001 Salzburg (Gem-VBG): Erholungsurlaub (§§ 38 bis 43)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Salzburger Gemeinde-Vertragsbedienstetengesetz 2001 (Gesetzesnummer 20000153), Gesamtfassung vom
25. Dezember 2026.

**§ 38 Gem-VBG (LSB40017939, in Kraft seit 1. Jänner 2016).** Abs 2: „Das Urlaubsausmaß beträgt in jedem Kalenderjahr
30 Werktage. Ein Urlaubsausmaß von 36 Werktagen gebührt erstmals in jenem Jahr, in dem die oder der Vertragsbedienstete bis
spätestens 30. Juni das 43. Lebensjahr vollendet, ansonsten im nächst folgenden Jahr.“ Abs 3 kürzt bei Karenzurlaub, Karenz und
ungerechtfertigter Abwesenheit, sinngemäß auch „für das Jahr, in dem das Dienstverhältnis beginnt oder endet“. Abs 4: „Ergeben
sich bei der Ermittlung des Urlaubsausmaßes Teile von Tagen, sind sie auf ganze Tage aufzurunden.“

**§ 39 Gem-VBG (LSB40031448, in Kraft seit 16. Juli 2026).** Abs 1: Erhöhung „um zwei Werktage bzw 16 Stunden“ bei Renten,
Bescheid oder Gleichstellungsbescheinigung am 1. Juli. Abs 2: „bei einer Minderung der Erwerbsfähigkeit von mindestens 40 %
auf 4 Werktage bzw 32 Stunden und von mindestens 50 % auf 5 Werktage bzw 40 Stunden.“ Abs 3: Blinde um „fünf Werktage bzw
40 Stunden.“

**§ 40 Gem-VBG (LSB40022080, in Kraft seit 28. Dezember 2018).** Bei Fünftagewoche treten „an die Stelle von sechs Werktagen
fünf Arbeitstage“; Teile sind „auf ganze Arbeitstage aufzurunden.“

**§ 43 Gem-VBG (LSB40031449, in Kraft seit 16. Juli 2026).** Abs 1: Verfall, wenn der Urlaub nicht „bis zum 31. Dezember des dem
Urlaubsjahr folgenden Kalenderjahres verbraucht“ ist; aus dienstlichen Gründen erst „mit Ablauf des folgenden Kalenderjahres“.
Abs 2: Nach einer Karenz verfällt ein bei ihrem Beginn gebührender Urlaub „erst nach achtzehn Monaten ab Beendigung der
Karenz.“ Abs 3: Nach längerer Verhinderung durch Unfall oder Krankheit „erst nach einem Jahr ab Beendigung“ dieser. Abs 5:
„Der Verfall tritt nicht ein, wenn der Dienstgeber nicht rechtzeitig, unmissverständlich und nachweislich auf die
Inanspruchnahme des Erholungsurlaubes durch die oder den Bediensteten hingewirkt hat.“

**§ 129 Abs 5 Gem-VBG (LSB40017982):** Bei Dienstverhältnissen mit Beginn vor dem 1. Dezember 2006 beträgt das Urlaubsausmaß
ab der Dienstklasse V (Entlohnungsgruppe d ab Erfahrungsstufe 6 der Dienstklasse IV) 32 Werktage.

## Geltungsbeginn

§ 38 seit 2016; §§ 39 und 43 in der seit dem 16. Juli 2026 geltenden Fassung (§ 130 Abs 32 Gem-VBG; LGBl Nr 66/2026). Die
Funktionen zum Verfall nehmen den Tag der Frage als `stichtag`; für §§ 39 und 43 geben sie vor dem 16. Juli 2026 `none`,
das Jahresausmaß gibt es ab dem Urlaubsjahr 2016.

## Lesarten

* **Anteil (Abs 3):** Kürzung nach Kalendertagen (Diensttage durch die Jahreslänge), aufgerundet auf ganze Werktage.
* **Fünftagewoche:** Das Ausmaß samt Erhöhung wird zusammen umgerechnet.
* **Mehrere Verschiebungen (§ 43 Abs 1 bis 3):** Trifft mehr als ein Grund zu, gilt der späteste Tag.
* **§ 129 Abs 5 ab 43:** Die Übergangsregel nennt 32 Werktage „abweichend von § 38 Abs 2“; was ab dem 43. Lebensjahr gilt, sagt
  sie nicht, das Modell gibt dort `none`.

## Rechtsprechung

Abgefragt im RIS am 25. Dezember 2026: Rechtssätze (Justiz, VwGH, LVwG) zu den Suchworten ‚Gemeinde-Vertragsbedienstetengesetz
AND Urlaub‘: keine Treffer; Entscheidungstexte (Justiz) zu ‚Gemeinde-Vertragsbedienstetengesetz‘ und
‚Gemeindevertragsbedienstetengesetz‘ mit ‚Abfertigung‘, ‚Entgeltfortzahlung‘, ‚Urlaubsentschädigung‘ und
‚Urlaubsersatzleistung‘: keine Treffer. Zum Verfall siehe auch `StmkGVBG.Urlaub`: § 43 Abs 5 Gem-VBG setzt die dortige Rechtsprechung des EuGH um.

## Befunde

* **Ohne Hinwirken kein Verfall (`sbg_ohne_hinwirken_kein_verfall`):** § 43 Abs 5 sagt ausdrücklich, was für Steiermark nur der
  Rechtsprechung des EuGH zu entnehmen ist (siehe `StmkGVBG.Urlaub`).
* **32 Werktage für Altverträge (`sbg_altfall_32`):** Wer vor Dezember 2006 eingetreten ist und die Dienstklasse erreicht hat,
  hat unter 43 zwei Werktage mehr.

## Nicht modelliert

* § 41 (Umrechnung in Stunden), § 42 (Verbrauch), § 44 (Vorgriff), § 45 (Erkrankung), § 46 (Unterbrechung).
* § 38 Abs 3 Satz 3 (Außerdienststellung und Familienhospiz: aliquote Kürzung) als eigene Eingabe.
* § 130 Abs 9 letzter Satz (Altfälle vor 2016: 36 Werktage ab dem Jahr mit dem 43. Geburtstag, entspricht dem Grundsatz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38, 39, 40, 43, 129 Abs 5 Gem-VBG (Salzburg) | `sbg_urlaub_grenze`, `sbg_altfall_32`, `sbg_ohne_hinwirken_kein_verfall`

namespace AustrianLawLean.SbgGVBG.Urlaub

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Fassung von §§ 39 und 43 seit dem 16. Juli 2026. -/
def geltungsbeginn : Datum := ⟨2026, 7, 16⟩

/-- § 38 Abs 2: Kalenderjahr, ab dem 36 Werktage gebühren: das Lebensjahr ist mit Ablauf des Tages vor dem Geburtstag vollendet,
also „bis spätestens 30. Juni“ auch bei Geburt am 1. Juli. -/
def jahrMit36 (geburt : Datum) : Nat :=
  if geburt.monat ≤ 6 ∨ (geburt.monat = 7 ∧ geburt.tag = 1) then geburt.jahr + 43 else geburt.jahr + 44

/-- §§ 38 Abs 2 und 129 Abs 5: Ausmaß in Werktagen im Urlaubsjahr. `altfall`: Dienstbeginn vor dem 1. Dezember 2006 und die
Dienstklasse bzw. Erfahrungsstufe des § 129 Abs 5 ist erreicht. `none` vor 2016 und in der offenen Lage (Altfall ab 43). -/
def werktage (jahr : Nat) (geburt : Datum) (altfall : Bool) : Option Nat :=
  if jahr < 2016 then none
  else if jahrMit36 geburt ≤ jahr then (if altfall then none else some 36)
  else some (if altfall then 32 else 30)

/-- § 39 Abs 1 bis 3: Erhöhung in Werktagen. `voraussetzung`: eine Voraussetzung des Abs 1 am 1. Juli; `mde` in vom Hundert.
`none` vor dem Geltungsbeginn. -/
def erhoehungWerktage (stichtag : Datum) (voraussetzung : Bool) (mde : Nat) (blind : Bool) : Option Nat :=
  if Datum.lt stichtag geltungsbeginn then none
  else some <|
    if blind then 5
    else if voraussetzung = false then 0
    else if 50 ≤ mde then 5
    else if 40 ≤ mde then 4
    else 2

/-- § 40: Umrechnung von Werktagen in Arbeitstage bei Fünftagewoche (sechs Werktage sind fünf Arbeitstage), aufgerundet. -/
def arbeitstage (werktage : Nat) : Nat := (werktage * 5 + 5) / 6

/-- § 38 Abs 3 und 4: Ausmaß im Eintritts- oder Austrittsjahr, aufgerundet auf ganze Tage; `diensttage` höchstens
`jahrestage`. -/
def anteil (ausmass diensttage jahrestage : Nat) : Nat := (ausmass * min diensttage jahrestage + (jahrestage - 1)) / jahrestage

/-- § 43 Abs 1 bis 3: frühester Tag, mit dessen Ablauf der Urlaub des Jahres `jahr` verfallen kann (ohne Abs 5).
`dienstlich`: Verbrauch aus dienstlichen Gründen nicht möglich; `karenzEnde`: Ende einer Karenz, bei deren Beginn der Urlaub
gebührte; `krankheitsEnde`: Ende einer längeren Verhinderung durch Unfall oder Krankheit, die den Verbrauch unmöglich machte. -/
def verfallstag (jahr : Nat) (dienstlich : Bool) (karenzEnde krankheitsEnde : Option Datum) : Datum :=
  let grund : Datum := ⟨jahr + (if dienstlich then 2 else 1), 12, 31⟩
  let spaeter := fun (a b : Datum) => if Datum.le a b then b else a
  let mitKarenz := match karenzEnde with
    | some k => spaeter grund (Datum.plusMonate k 18)
    | none => grund
  match krankheitsEnde with
  | some k => spaeter mitKarenz (Datum.plusJahre k 1)
  | none => mitKarenz

/-- § 43 Abs 1 bis 5: Ist der Urlaub am `stichtag` verfallen? `hingewirkt` ist, ob der Dienstgeber rechtzeitig,
unmissverständlich und nachweislich auf den Verbrauch hingewirkt hat. `none` vor dem Geltungsbeginn. -/
def verfallen (stichtag : Datum) (jahr : Nat) (dienstlich : Bool) (karenzEnde krankheitsEnde : Option Datum)
    (hingewirkt : Wertung) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else some <|
    if Datum.le stichtag (verfallstag jahr dienstlich karenzEnde krankheitsEnde) then .nein else hingewirkt

/-! ## Sätze -/

/-- Grenze beidseitig (§ 38 Abs 2): wer am 1. Juli 43 wird, hat das 43. Lebensjahr mit Ablauf des 30. Juni vollendet und damit
36 Werktage schon in diesem Jahr; wer am 2. Juli 43 wird, erst im nächsten. -/
theorem sbg_urlaub_grenze :
    werktage 2027 ⟨1984, 6, 30⟩ false = some 36 ∧ werktage 2027 ⟨1984, 7, 1⟩ false = some 36 ∧
    werktage 2027 ⟨1984, 7, 2⟩ false = some 30 ∧ werktage 2028 ⟨1984, 7, 2⟩ false = some 36 ∧
    werktage 2015 ⟨1960, 1, 1⟩ false = none := by
  decide

/-- § 129 Abs 5: Altfälle haben unter 43 32 Werktage statt 30; ab 43 ist offen, was gilt. -/
theorem sbg_altfall_32 :
    werktage 2027 ⟨1990, 1, 1⟩ true = some 32 ∧ werktage 2027 ⟨1990, 1, 1⟩ false = some 30 ∧
    werktage 2027 ⟨1970, 1, 1⟩ true = none := by
  decide

/-- Grenze beidseitig (§ 39): 39 % Minderung 2 Werktage, 40 % 4, 50 % 5; vor dem 16. Juli 2026 keine Aussage. -/
theorem sbg_erhoehung_grenzen :
    erhoehungWerktage ⟨2027, 7, 1⟩ true 39 false = some 2 ∧ erhoehungWerktage ⟨2027, 7, 1⟩ true 40 false = some 4 ∧
    erhoehungWerktage ⟨2027, 7, 1⟩ true 50 false = some 5 ∧ erhoehungWerktage ⟨2027, 7, 1⟩ false 90 false = some 0 ∧
    erhoehungWerktage ⟨2027, 7, 1⟩ false 0 true = some 5 ∧ erhoehungWerktage ⟨2026, 7, 15⟩ true 50 false = none := by
  decide

/-- § 40: 30 Werktage sind 25 Arbeitstage, 36 sind 30, 32 sind aufgerundet 27. -/
theorem sbg_fuenftagewoche : arbeitstage 30 = 25 ∧ arbeitstage 36 = 30 ∧ arbeitstage 32 = 27 ∧ arbeitstage 38 = 32 := by
  decide

/-- § 38 Abs 3 und 4: Das anteilige Ausmaß ist nie größer als das volle. -/
theorem sbg_anteil_hoechstens (a d j : Nat) (hj : 0 < j) : anteil a d j ≤ a := by
  unfold anteil
  have h : a * min d j ≤ a * j := Nat.mul_le_mul_left a (Nat.min_le_right _ _)
  apply Nat.le_of_lt_succ
  apply Nat.div_lt_of_lt_mul
  rw [Nat.mul_succ, Nat.mul_comm j a]
  omega

/-- Beispiel: Anwendung: 30 Werktage bei 181 von 365 Tagen sind höchstens 30, und zwar 15. -/
example : anteil 30 181 365 ≤ 30 ∧ anteil 30 181 365 = 15 := ⟨sbg_anteil_hoechstens 30 181 365 (by decide), by decide⟩

/-- Grenze beidseitig (§ 43 Abs 1 bis 3): Urlaub 2027: ohne Gründe 31. Dezember 2028, dienstlich 2029; nach Karenzende am
30. Juni 2028 18 Monate später (30. Dezember 2029); nach Krankheit bis 1. März 2029 ein Jahr später. -/
theorem sbg_verfallstag :
    verfallstag 2027 false none none = ⟨2028, 12, 31⟩ ∧ verfallstag 2027 true none none = ⟨2029, 12, 31⟩ ∧
    verfallstag 2027 false (some ⟨2028, 6, 30⟩) none = ⟨2029, 12, 30⟩ ∧
    verfallstag 2027 false none (some ⟨2029, 3, 1⟩) = ⟨2030, 3, 1⟩ ∧
    verfallstag 2027 false (some ⟨2027, 1, 1⟩) none = ⟨2028, 12, 31⟩ := by
  decide

/-- § 43 Abs 5: Ohne Hinwirken ist der Urlaub nie verfallen. -/
theorem sbg_ohne_hinwirken_kein_verfall (stichtag : Datum) (jahr : Nat) (d : Bool) (k m : Option Datum)
    (h : Datum.lt stichtag geltungsbeginn = false) : verfallen stichtag jahr d k m .nein = some .nein := by
  simp only [verfallen, h]
  split <;> simp_all

/-- Beispiel: nach dem Verfallstag entscheidet das Hinwirken, am Verfallstag selbst noch nicht. -/
example :
    verfallen ⟨2029, 1, 1⟩ 2027 false none none .ja = some .ja ∧
    verfallen ⟨2029, 1, 1⟩ 2027 false none none .offen = some .offen ∧
    verfallen ⟨2029, 1, 1⟩ 2027 false none none .nein = some .nein ∧
    verfallen ⟨2028, 12, 31⟩ 2027 false none none .ja = some .nein ∧
    verfallen ⟨2026, 7, 15⟩ 2024 false none none .ja = none := by
  decide

/-- Beispiel: Anwendung des Satzes am 1. Jänner 2029. -/
example : verfallen ⟨2029, 1, 1⟩ 2027 false none none .nein = some .nein :=
  sbg_ohne_hinwirken_kein_verfall _ _ _ _ _ (by decide)

end AustrianLawLean.SbgGVBG.Urlaub
