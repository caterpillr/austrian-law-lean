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

**§ 130 Abs 9 Gem-VBG** (LSB40031494, letzter Satz): Für Dienstverhältnisse, die vor dem 1. Jänner 2016 begonnen haben, bleibt § 38 Abs 2
in der früheren Fassung mit der Maßgabe anwendbar, dass 36 Werktage spätestens ab dem Jahr mit dem
43. Geburtstag (bis 30. Juni) gebühren. Die bisherige Fassung (LSB40016139, in Kraft vom 1. Juni 2014 bis 31. Dezember 2015): „36 Werktage bei einem
Dienstalter von 25 Jahren“, erstmals in dem Jahr, in dem dieses bis zum 30. September vollendet wird.

## Geltungsbeginn

§ 38 seit 2016; §§ 39 und 43 in der laut RIS seit dem 16. Juli 2026 geltenden Fassung. Die
Funktionen zum Verfall nehmen den Tag der Frage als `stichtag`; für §§ 39 und 43 geben sie vor dem 16. Juli 2026 `none`,
das Jahresausmaß gibt es ab dem Urlaubsjahr 2016. Die Abs 1 bis 3 des § 43 sind erst in der Fassung seit dem 1. Jänner 2012
(LSB40013217, bis 15. Juli 2026) gelesen: Für Urlaubsjahre vor 2012 geben `verfallstag` und `verfallen` `none`.

## Lesarten

* **Anteil (Abs 3):** Kürzung nach Kalendertagen (Diensttage durch die Jahreslänge), aufgerundet auf ganze Werktage.
* **Fünftagewoche:** Das Ausmaß samt Erhöhung wird zusammen umgerechnet.
* **Mehrere Verschiebungen (§ 43 Abs 1 bis 3):** Trifft mehr als ein Grund zu, gilt der späteste Tag.
* **§ 129 Abs 5:** Ab 43 gelten 36 Werktage (§ 130 Abs 9). Wie die 32 Werktage zu den 36 nach 25 Jahren Dienstalter vor dem
  43. Lebensjahr stehen, sagt der Text nicht; das Modell gibt dort `none`.
* **43. Lebensjahr (§ 38 Abs 2):** Vollendet mit Ablauf des Tages vor dem 43. Geburtstag; wer am 1. Juli geboren ist, hat es
  also „bis spätestens 30. Juni“ vollendet.
* **Dienstalter:** Vollendet sind 25 Jahre mit Ablauf des Vortags des 25. Jahrestags des Beginns der für die Vorrückung
  maßgebenden Zeit.
* **§ 43 Abs 5 und früher verfallener Urlaub:** Die Abs 1 bis 3 lauteten in der Fassung davor gleich. Liegt der Verfallstag vor dem 16. Juli 2026, gab es Abs 5 noch nicht; ob der
  Urlaub ohne Hinwirken dennoch besteht (Unionsrecht), gibt das Modell als `offen` aus.

## Rechtsprechung

Abfrage (RIS, 25. 12. 2026), Entscheidungstexte der Justiz zu ‚Gemeinde-Vertragsbedienstetengesetz‘ und
‚Gemeindevertragsbedienstetengesetz‘ mit ‚Urlaub‘ (4 und 6 Treffer), ‚Urlaubsentschädigung‘ (2 und 3) und
‚Urlaubsersatzleistung‘ (3 und 1). Die Treffer betreffen auch Gesetze anderer Länder und wurden nur zum Teil gelesen; eine zu
den hier modellierten Bestimmungen wurde dabei nicht gefunden. Rechtssätze der Justiz, des VwGH und des VfGH zu ‚Urlaub‘:
keine Treffer. Zum Verfall ohne Hinwirken in der Steiermark und zur Rechtsprechung des EuGH siehe `StmkGVBG.Urlaub`.

## Befunde

* **Ohne Hinwirken kein Verfall (`sbg_ohne_hinwirken_kein_verfall`):** § 43 Abs 5 sagt ausdrücklich, was für Steiermark nur der
  Rechtsprechung des EuGH zu entnehmen ist (siehe `StmkGVBG.Urlaub`).
* **32 Werktage für Altverträge (`sbg_altfall_32`):** Wer vor Dezember 2006 eingetreten ist und die Dienstklasse erreicht hat,
  hat zwei Werktage mehr als die 30, solange weder das 43. Lebensjahr noch 25 Jahre Dienstalter erreicht sind.
* **Ohne Hinwirken kein Verfall nur für spätere Verfallstage:** Der Satz verlangt einen Verfallstag ab dem 16. Juli 2026.

## Nicht modelliert

* § 41 (Umrechnung in Stunden), § 42 (Verbrauch), § 44 (Vorgriff), § 45 (Erkrankung), § 46 (Unterbrechung).
* § 38 Abs 3 Satz 3 (Außerdienststellung und Familienhospiz: aliquote Kürzung) als eigene Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38, 39, 40, 43, 129 Abs 5, 130 Abs 9 Gem-VBG (Salzburg) | `sbg_urlaub_grenze`, `sbg_altfall_32`, `sbg_ohne_hinwirken_kein_verfall`

namespace AustrianLawLean.SbgGVBG.Urlaub

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Fassung von §§ 39 und 43 seit dem 16. Juli 2026. -/
def geltungsbeginn : Datum := ⟨2026, 7, 16⟩

/-- § 38 Abs 2: Kalenderjahr, ab dem 36 Werktage gebühren: das Lebensjahr ist mit Ablauf des Tages vor dem Geburtstag vollendet,
also „bis spätestens 30. Juni“ auch bei Geburt am 1. Juli. -/
def jahrMit36 (geburt : Datum) : Nat :=
  if geburt.monat ≤ 6 ∨ (geburt.monat = 7 ∧ geburt.tag = 1) then geburt.jahr + 43 else geburt.jahr + 44

/-- § 130 Abs 9: Beginn des Dienstverhältnisses. -/
inductive Eintritt where
  /-- Ab dem 1. Jänner 2016. -/
  | ab2016
  /-- Vor dem 1. Jänner 2016; `dienstalterSeit` ist der Beginn der für die Vorrückung maßgebenden Zeit. -/
  | vor2016 (dienstalterSeit : Datum)
  deriving DecidableEq, Repr

/-- § 38 Abs 2 in der Fassung vor 2016: erstes Jahr mit 36 Werktagen wegen 25 Jahren Dienstalter (vollendet bis 30. September,
sonst das folgende). -/
def jahrMit25Dienstjahren (dienstalterSeit : Datum) : Nat :=
  let d := Datum.vortag (Datum.plusJahre dienstalterSeit 25)
  if Datum.le d ⟨d.jahr, 9, 30⟩ then d.jahr else d.jahr + 1

/-- §§ 38 Abs 2, 129 Abs 5, 130 Abs 9: Ausmaß in Werktagen im Urlaubsjahr. `altfall`: Dienstbeginn vor dem 1. Dezember 2006 und
die Dienstklasse bzw. Erfahrungsstufe des § 129 Abs 5 ist erreicht. `none` vor 2016, bei `altfall` mit Eintritt ab 2016
(unmöglich) und in der offenen Lage (Altfall mit 25 Jahren Dienstalter unter 43). -/
def werktage (jahr : Nat) (geburt : Datum) (eintritt : Eintritt) (altfall : Bool) : Option Nat :=
  if jahr < 2016 then none
  else match eintritt with
    | .ab2016 => if altfall then none else some (if jahrMit36 geburt ≤ jahr then 36 else 30)
    | .vor2016 seit =>
      if jahrMit36 geburt ≤ jahr then some 36
      else if jahrMit25Dienstjahren seit ≤ jahr then (if altfall then none else some 36)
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

/-- § 40: Umrechnung eines ganzjährigen Ausmaßes von Werktagen in Arbeitstage bei Fünftagewoche (sechs Werktage sind fünf
Arbeitstage), aufgerundet. Für einen Anteil siehe `anteilArbeitstage`: § 40 Abs 2 schließt dort das Aufrunden auf Werktage
aus. -/
def arbeitstage (werktage : Nat) : Nat := (werktage * 5 + 5) / 6

/-- § 38 Abs 3 und 4: Ausmaß im Eintritts- oder Austrittsjahr, aufgerundet auf ganze Tage; `diensttage` höchstens
`jahrestage`. -/
def anteil (ausmass diensttage jahrestage : Nat) : Nat := (ausmass * min diensttage jahrestage + (jahrestage - 1)) / jahrestage

/-- § 38 Abs 3 mit § 40 Abs 2: Anteil bei Fünftagewoche in Arbeitstagen; es wird nur einmal aufgerundet. -/
def anteilArbeitstage (ausmass diensttage jahrestage : Nat) : Nat :=
  (ausmass * min diensttage jahrestage * 5 + (6 * jahrestage - 1)) / (6 * jahrestage)

/-- § 43 Abs 1 bis 3: frühester Tag, mit dessen Ablauf der Urlaub des Jahres `jahr` verfallen kann (ohne Abs 5).
`dienstlich`: Verbrauch aus dienstlichen Gründen nicht möglich; `karenzEnde`: Ende einer Karenz, bei deren Beginn der Urlaub
gebührte; `krankheitsEnde`: Ende einer längeren Verhinderung durch Unfall oder Krankheit, die den Verbrauch unmöglich machte.
`none` für Urlaubsjahre vor 2012 (siehe Geltungsbeginn). -/
def verfallstag (jahr : Nat) (dienstlich : Bool) (karenzEnde krankheitsEnde : Option Datum) : Option Datum :=
  if jahr < 2012 then none else
  let grund : Datum := ⟨jahr + (if dienstlich then 2 else 1), 12, 31⟩
  let spaeter := fun (a b : Datum) => if Datum.le a b then b else a
  let mitKarenz := match karenzEnde with
    | some k => spaeter grund (Datum.plusMonate k 18)
    | none => grund
  some <| match krankheitsEnde with
    | some k => spaeter mitKarenz (Datum.plusJahre k 1)
    | none => mitKarenz

/-- § 43 Abs 1 bis 5: Ist der Urlaub am `stichtag` verfallen? `hingewirkt` ist, ob der Dienstgeber rechtzeitig,
unmissverständlich und nachweislich auf den Verbrauch hingewirkt hat. Ohne Hinwirken `offen`, wenn der Verfallstag vor dem
16. Juli 2026 liegt. `none` vor dem Geltungsbeginn und für Urlaubsjahre vor 2012. -/
def verfallen (stichtag : Datum) (jahr : Nat) (dienstlich : Bool) (karenzEnde krankheitsEnde : Option Datum)
    (hingewirkt : Wertung) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else (verfallstag jahr dienstlich karenzEnde krankheitsEnde).map fun ende =>
    if Datum.le stichtag ende then .nein
    else if Datum.lt ende geltungsbeginn ∧ hingewirkt = .nein then .offen
    else hingewirkt

/-! ## Sätze -/

/-- Grenze beidseitig (§ 38 Abs 2): wer am 1. Juli 43 wird, hat das 43. Lebensjahr mit Ablauf des 30. Juni vollendet und damit
36 Werktage schon in diesem Jahr; wer am 2. Juli 43 wird, erst im nächsten. -/
theorem sbg_urlaub_grenze :
    werktage 2027 ⟨1984, 6, 30⟩ .ab2016 false = some 36 ∧ werktage 2027 ⟨1984, 7, 1⟩ .ab2016 false = some 36 ∧
    werktage 2027 ⟨1984, 7, 2⟩ .ab2016 false = some 30 ∧ werktage 2028 ⟨1984, 7, 2⟩ .ab2016 false = some 36 ∧
    werktage 2015 ⟨1960, 1, 1⟩ .ab2016 false = none := by
  decide

/-- § 130 Abs 9 mit der alten Staffel: 25 Jahre Dienstalter bis 30. September zählen im selben Jahr, danach erst im nächsten;
bei Eintritt ab 2016 zählt nur das Alter. -/
theorem sbg_dienstalter_grenze :
    werktage 2027 ⟨1987, 3, 1⟩ (.vor2016 ⟨2002, 10, 1⟩) false = some 36 ∧
    werktage 2027 ⟨1987, 3, 1⟩ (.vor2016 ⟨2002, 10, 2⟩) false = some 30 ∧
    werktage 2028 ⟨1987, 3, 1⟩ (.vor2016 ⟨2002, 10, 2⟩) false = some 36 ∧
    werktage 2027 ⟨1987, 3, 1⟩ .ab2016 false = some 30 := by
  decide +kernel

/-- § 129 Abs 5: Altfälle haben ohne 25 Jahre Dienstalter unter 43 32 Werktage statt 30, ab 43 36; mit 25 Jahren Dienstalter
unter 43 ist es offen. -/
theorem sbg_altfall_32 :
    werktage 2027 ⟨1990, 1, 1⟩ (.vor2016 ⟨2006, 1, 1⟩) true = some 32 ∧
    werktage 2027 ⟨1990, 1, 1⟩ (.vor2016 ⟨2006, 1, 1⟩) false = some 30 ∧
    werktage 2027 ⟨1970, 1, 1⟩ (.vor2016 ⟨1995, 1, 1⟩) true = some 36 ∧
    werktage 2027 ⟨1990, 1, 1⟩ (.vor2016 ⟨2000, 1, 1⟩) true = none ∧
    werktage 2027 ⟨1990, 1, 1⟩ .ab2016 true = none := by
  decide +kernel

/-- Grenze beidseitig (§ 39): 39 % Minderung 2 Werktage, 40 % 4, 50 % 5; vor dem 16. Juli 2026 keine Aussage. -/
theorem sbg_erhoehung_grenzen :
    erhoehungWerktage ⟨2027, 7, 1⟩ true 39 false = some 2 ∧ erhoehungWerktage ⟨2027, 7, 1⟩ true 40 false = some 4 ∧
    erhoehungWerktage ⟨2027, 7, 1⟩ true 50 false = some 5 ∧ erhoehungWerktage ⟨2027, 7, 1⟩ false 90 false = some 0 ∧
    erhoehungWerktage ⟨2027, 7, 1⟩ false 0 true = some 5 ∧ erhoehungWerktage ⟨2026, 7, 15⟩ true 50 false = none := by
  decide

/-- § 40: 30 Werktage sind 25 Arbeitstage, 36 sind 30, 32 sind aufgerundet 27. -/
theorem sbg_fuenftagewoche : arbeitstage 30 = 25 ∧ arbeitstage 36 = 30 ∧ arbeitstage 32 = 27 ∧ arbeitstage 38 = 32 := by
  decide

/-- § 40 Abs 2: 30 Werktage an 86 von 365 Tagen sind 5,89 und damit 6 Arbeitstage; doppeltes Aufrunden gäbe 7. -/
theorem sbg_anteil_einmal_runden : anteilArbeitstage 30 86 365 = 6 ∧ arbeitstage (anteil 30 86 365) = 7 := by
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
    verfallstag 2027 false none none = some ⟨2028, 12, 31⟩ ∧ verfallstag 2027 true none none = some ⟨2029, 12, 31⟩ ∧
    verfallstag 2027 false (some ⟨2028, 6, 30⟩) none = some ⟨2029, 12, 30⟩ ∧
    verfallstag 2027 false none (some ⟨2029, 3, 1⟩) = some ⟨2030, 3, 1⟩ ∧
    verfallstag 2027 false (some ⟨2027, 1, 1⟩) none = some ⟨2028, 12, 31⟩ := by
  decide

/-- Grenze beidseitig: Für das Urlaubsjahr 2011 sagt das Modell nichts, ab 2012 schon. -/
theorem sbg_verfall_urlaubsjahr_grenze :
    verfallstag 2011 false none none = none ∧ verfallstag 2012 false none none = some ⟨2013, 12, 31⟩ ∧
    verfallen ⟨2027, 1, 1⟩ 2011 false none none .ja = none ∧
    verfallen ⟨2027, 1, 1⟩ 2012 false none none .ja = some .ja := by
  decide

/-- § 43 Abs 5: Ohne Hinwirken ist ein Urlaub, dessen Verfallstag nicht vor dem 16. Juli 2026 liegt, nie verfallen. -/
theorem sbg_ohne_hinwirken_kein_verfall (stichtag : Datum) (jahr : Nat) (d : Bool) (k m : Option Datum) (ende : Datum)
    (h : Datum.lt stichtag geltungsbeginn = false) (he : verfallstag jahr d k m = some ende)
    (hv : Datum.lt ende geltungsbeginn = false) : verfallen stichtag jahr d k m .nein = some .nein := by
  simp only [verfallen, h, he, hv, Option.map]
  split <;> simp_all

/-- Beispiel: nach dem Verfallstag entscheidet das Hinwirken, am Verfallstag selbst noch nicht. -/
example :
    verfallen ⟨2029, 1, 1⟩ 2027 false none none .ja = some .ja ∧
    verfallen ⟨2029, 1, 1⟩ 2027 false none none .offen = some .offen ∧
    verfallen ⟨2029, 1, 1⟩ 2027 false none none .nein = some .nein ∧
    verfallen ⟨2028, 12, 31⟩ 2027 false none none .ja = some .nein ∧
    verfallen ⟨2026, 7, 15⟩ 2024 false none none .ja = none ∧
    verfallen ⟨2027, 1, 1⟩ 2024 false none none .nein = some .offen ∧
    verfallen ⟨2027, 1, 1⟩ 2024 false none none .ja = some .ja := by
  decide

/-- Beispiel: Anwendung des Satzes am 1. Jänner 2029. -/
example : verfallen ⟨2029, 1, 1⟩ 2027 false none none .nein = some .nein :=
  sbg_ohne_hinwirken_kein_verfall _ _ _ _ _ ⟨2028, 12, 31⟩ (by decide) (by decide) (by decide)

end AustrianLawLean.SbgGVBG.Urlaub
