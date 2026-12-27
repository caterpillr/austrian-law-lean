import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Kinderbildungs- und -betreuungsgesetz 2019: Gruppen (§§ 14, 15 und 54)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20001503, abgerufen am 27. 12. 2026, CC BY 4.0. Dokumentnummern: § 14 LST40036576,
§ 15 LST40036577, § 54 LST40025131.

§ 14 Abs 2 lit. a: Kinderkrippen „14, wobei Kinder im Alter von 0 bis 2 Jahren mit dem Faktor 1,5 zu bewerten sind, eine
angefangene Zahl ist dabei auf die nächsthöhere aufzurunden“; lit. b: Kindergärten „ab dem Kinderbetreuungsjahr 2025/2026:
22“, „ab dem Kinderbetreuungsjahr 2028/2029: 21“, „ab dem Kinderbetreuungsjahr 2031/2032: 20“; davon abweichend können „bis
zu 25 Kinder eingeschrieben werden, sofern ein zusätzlicher Kinderbetreuer beschäftigt wird“ („ausgenommen bei
bescheidmäßiger Einschränkung“); lit. c: „Horte: 20“; lit. e: „Alterserweiterte Gruppen: 20, wobei Kinder im Alter von 18
Monaten bis zur Vollendung des 3. Lebensjahres doppelt zählen und nicht mehr als maximal drei Kinder dieser Altersstufe in
eine Gruppe eingeschrieben werden dürfen. Die Summe der Kinder im Alter von 18 Monaten bis zur Vollendung des dritten
Lebensjahres und der Volksschulkinder darf dabei sieben pro Gruppe nicht übersteigen. Eine Überschreitung dieser Zahl ist
hinsichtlich der Volksschulkinder in Zeiten der gesetzlichen Schulferien unter Einhaltung der Gruppenhöchstzahl zulässig.“

§ 14 Abs 9 (geringfügige Überschreitung in begründeten Fällen mit Zustimmung der Leitung): „Kinderkrippen: 15 errechnete
Kinder“; „Horte: 22 Kinder“; „Alterserweiterte Gruppen: 22 errechnete Kinder bzw. maximal vier Kinder unter drei Jahren oder
maximal acht Volksschulkinder, wenn maximal 20 errechnete Kinder eingeschrieben sind.“

§ 14 Abs 10 Z 1: In Kindergartengruppen kann die Höchstzahl 25 „um zwei Kinder pro Gruppe erhöht werden“.

§ 15 Abs 2 (Zusammenlegung im sechs Stunden übersteigenden Zeitraum): „Kinderkrippen: 8“ (mit Faktor 1,5),
„Kindergärten, Alterserweiterte Gruppen und Horte: 18“. Abs 4: Zusammenlegung in Ferien und an einzelnen Tagen „im
Gesamtausmaß von maximal zehn Tagen pro Betriebsjahr“.

§ 54 Abs 1: „In jeder Nachmittagsbetreuung dürfen höchstens 10 Kinder gleichzeitig betreut werden. Kinder unter drei Jahren
sind doppelt zu zählen.“ Abs 2: „Eine Kinderbetreuerin/ein Kinderbetreuer kann die Betreuung von bis zu fünf Kindern
übernehmen, ab dem sechsten Kind ist eine zusätzliche Kinderbetreuerin/ein zusätzlicher Kinderbetreuer einzusetzen.“

## Geltungsbeginn

§§ 14 und 15 sind in der modellierten Fassung seit 14. September 2026 in Kraft (§ 69a Abs 11 und 10; LGBl. Nr. 83/2026 und
15/2026); § 54 seit 14. September 2020. Für frühere Stichtage antworten die Funktionen `none`; die früheren Fassungen sind
nicht verglichen. Nach § 68c Abs 2 bleiben Ausnahmebewilligungen für 2026/27 aufrecht und anhängige Verfahren laufen nach
altem Recht weiter; beides ist nicht gerechnet.

## Lesarten

* **Alter „0 bis 2 Jahre“.** Ob Kinder bis zum zweiten oder bis zum dritten Geburtstag gemeint sind, sagt der Text nicht
  (vgl. die Altersstufe „im Alter von 18 Monaten bis zur Vollendung des 3. Lebensjahres“ in lit. e). Die Funktion nimmt die Zahl dieser
  Kinder als Eingabe.
* **Sieben und die Überschreitung.** § 14 Abs 9 Z 4 erlaubt „maximal vier Kinder unter drei Jahren oder maximal acht
  Volksschulkinder“, sagt aber nicht, ob die Summe von höchstens sieben dabei weiter gilt. Acht Volksschulkinder ohne Kinder
  unter drei sind zulässig; wo die Summe die sieben übersteigt, obwohl sonst alles passt, antwortet das Modell `offen`.
* **„Summe … sieben“** (lit. e) zählt Köpfe; die Lesart, nach der die unter Dreijährigen auch hier doppelt zählen
  („dabei“), ist nicht gewählt: zehn ältere, zwei unter drei und vier Volksschulkinder sind zulässig (Summe 6, doppelt 8).
* **Bescheid.** Eine Einschränkung der Höchstzahl in der Errichtungsbewilligung (`bescheid`) ist die Grenze und schließt
  jede Überschreitung aus.
* **Zehn Kinder in § 54 und Betreuer.** Die Doppelzählung steht nur in Abs 1; Abs 2 zählt Köpfe.

## Rechtsprechung

Abgefragt am 27. 12. 2026: Norm ‚Kinderbildungs- und -betreuungsgesetz‘ (LVwG 2 Rechtssätze zum OÖ KBBG; VwGH, VfGH 0) und
‚StKBBG‘ (LVwG Steiermark 41.25-5860/2022 zu § 37 Abs 5, Besuchspflicht; VwGH, VfGH 0). Keine Entscheidung zu §§ 14, 15, 54.

## Befunde

* Zehn Krippenkinder im Alter von 0 bis 2 zählen als 15 und überschreiten die Grenze von 14.

## Nicht modelliert

* Abweichungen in Modellversuchen (§ 62) und die besonderen Regeln für Heilpädagogische Kindergärten und Horte.
* Für die Nachmittagsbetreuung gelten §§ 12, 14, 15, 19 und 20 nicht (§ 55 Abs 1); die Funktionen prüfen die
  Einrichtungsart nicht.
* § 14 Abs 2 lit. d (Kinderhäuser), f und g (Heilpädagogische Einrichtungen), Abs 3 bis 8 (Mindestzahlen), Abs 9 Z 3 und 5,
  Abs 11; die Errichtungsbewilligung mit eingeschränkten Höchstzahlen ist die Eingabe `bescheid`.
* § 14 Abs 10 Z 2 (Bewilligung der Landesregierung ohne zusätzlichen Betreuer), § 15 Abs 1 und 3.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 15 und 54 StKBBG 2019 (Steiermark): Höchstzahlen je Gruppenart mit Faktor 1,5 bzw. Doppelzählung, Kindergarten 22, 21, 20 nach Betreuungsjahr, Überschreitung, Sammelgruppen, Nachmittagsbetreuung | `stmk_krippe_grenzen`, `kiga_staffel`, `stmk_aeg_grenzen`

namespace AustrianLawLean.StmkKBBG.Gruppen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die modellierte Fassung der §§ 14 und 15 gilt ab dem 14. September 2026. -/
def ab2026 (stichtag : Datum) : Bool := Datum.le ⟨2026, 9, 14⟩ stichtag

/-- Der zweite Montag im September (Beginn des Betriebsjahres, § 10): `wochentag` 0 ist Montag. -/
def betriebsjahrBeginn (jahr : Nat) : Datum :=
  ⟨jahr, 9, 1 + (7 - Datum.wochentag ⟨jahr, 9, 1⟩) % 7 + 7⟩

/-- Die Gewichtung nach § 14 Abs 2 lit. a und § 17 Abs 3 lit. a: jedes Kind von 0 bis 2 Jahren zählt 1,5, eine angefangene
Zahl wird aufgerundet. -/
def krippenZahl (aeltere klein : Nat) : Nat := (2 * aeltere + 3 * klein + 1) / 2

/-- § 14 Abs 2 lit. b: die Höchstzahl im Kindergarten am Stichtag: 22, ab Betreuungsjahr 2028/29 21, ab 2031/32 20;
`none` vor dem 14. September 2026. -/
def kindergartenHoechst (stichtag : Datum) : Option Nat :=
  if !ab2026 stichtag then none
  else some (if Datum.le (betriebsjahrBeginn 2031) stichtag then 20
    else if Datum.le (betriebsjahrBeginn 2028) stichtag then 21
    else 22)

/-- Darf ein Kindergarten `eingeschrieben` Kinder führen? Bis zur Höchstzahl ja; bis 25 mit zusätzlichem Kinderbetreuer
(`zusatz`); mit Zustimmung der Leitung in begründeten Fällen bei erhöhtem Bedarf und ohne Bedenken (`erhoeht`) bis 27
(Abs 10 Z 1: 25 und zwei). Eine Einschränkung im Errichtungsbescheid (`bescheid`) ist die Grenze. Bei einer bewilligten
Ausnahme (Abs 10 Z 2, § 68c Abs 2: `ausnahmeBewilligt`) kennt das Modell die Grenze nicht (`none`), ebenso vor dem 14.
September 2026. -/
def kindergartenZulaessig (stichtag : Datum) (eingeschrieben : Nat) (zusatz erhoeht : Bool) (bescheid : Option Nat)
    (ausnahmeBewilligt : Bool) : Option Bool :=
  if ausnahmeBewilligt then none else
  (kindergartenHoechst stichtag).map fun h =>
    match bescheid with
    | some g => decide (eingeschrieben ≤ min g h)
    | none => decide (eingeschrieben ≤ h) ||
        (zusatz && (decide (eingeschrieben ≤ 25) || (erhoeht && decide (eingeschrieben ≤ 27))))

/-- Kinderkrippe: höchstens 14 errechnete Kinder, in begründeten Fällen mit Zustimmung der Leitung bei erhöhtem Bedarf und
ohne Bedenken, insbesondere pädagogische und räumliche (`erhoeht`, § 14 Abs 9), 15; ein
Bescheid mit niedrigerer Zahl (`bescheid`) ist die Grenze. Bei einer bewilligten Ausnahme (§ 68c Abs 2:
`ausnahmeBewilligt`) kennt das Modell die Grenze nicht (`none`). -/
def krippeZulaessig (stichtag : Datum) (aeltere klein : Nat) (erhoeht : Bool) (bescheid : Option Nat)
    (ausnahmeBewilligt : Bool) : Option Bool :=
  if ausnahmeBewilligt || !ab2026 stichtag then none
  else some (decide (krippenZahl aeltere klein ≤
    match bescheid with | some g => min g 14 | none => if erhoeht then 15 else 14))

/-- Hort: höchstens 20 Kinder, in begründeten Fällen mit Zustimmung der Leitung bei erhöhtem Bedarf und ohne Bedenken,
insbesondere pädagogische und räumliche (`erhoeht`, § 14 Abs 9), 22; ein Bescheid mit niedrigerer Zahl (`bescheid`) ist die Grenze. Bei einer
bewilligten Ausnahme (§ 14 Abs 11, § 68c Abs 2: `ausnahmeBewilligt`) ist das Ergebnis `none`. -/
def hortZulaessig (stichtag : Datum) (kinder : Nat) (erhoeht : Bool) (bescheid : Option Nat)
    (ausnahmeBewilligt : Bool) : Option Bool :=
  if ausnahmeBewilligt || !ab2026 stichtag then none
  else some (decide (kinder ≤ match bescheid with | some g => min g 20 | none => if erhoeht then 22 else 20))

/-- Alterserweiterte Gruppe mit `aeltere` Kindern ab drei ohne Volksschule, `unterDrei` (18 Monate bis drei Jahre,
doppelt) und `schueler` Volksschulkindern. Regel: höchstens 20 errechnete Kinder, höchstens drei unter drei, unter drei und
Volksschüler zusammen höchstens sieben (in den Ferien nicht für Volksschüler). In begründeten Fällen (`erhoeht`): 22
errechnete Kinder, oder, bei höchstens 20 errechneten, bis vier unter drei oder bis acht Volksschüler. `offen`, wo nur eine
Lesart zur Summe von sieben die Überschreitung trägt (Kopf). Bei einer bewilligten Ausnahme (§ 14 Abs 11, § 68c Abs 2:
`ausnahmeBewilligt`) `none`. -/
def aegZulaessig (stichtag : Datum) (aeltere unterDrei schueler : Nat) (ferien erhoeht : Bool) (bescheid : Option Nat)
    (ausnahmeBewilligt : Bool) : Option Wertung :=
  if ausnahmeBewilligt || !ab2026 stichtag then none else
  let errechnet := aeltere + 2 * unterDrei + schueler
  let regelSumme := ferien || decide (unterDrei + schueler ≤ 7)
  let imBescheid := match bescheid with | some g => decide (errechnet ≤ g) | none => true
  let regel := imBescheid && decide (errechnet ≤ 20) && decide (unterDrei ≤ 3) && regelSumme
  let frei := erhoeht && bescheid.isNone
  let sicher := frei &&
    ((decide (errechnet ≤ 22) && decide (unterDrei ≤ 3) && regelSumme) ||
      (decide (errechnet ≤ 20) && (decide (unterDrei ≤ 4) && regelSumme ||
        decide (unterDrei = 0) && decide (schueler ≤ 8))))
  let moeglich := frei && decide (errechnet ≤ 20) &&
    (decide (unterDrei ≤ 4) && decide (schueler ≤ 3) || decide (unterDrei = 4) && (ferien || decide (schueler ≤ 8)) ||
      decide (unterDrei ≤ 3) && decide (schueler ≤ 8))
  some (if regel || sicher then .ja else if moeglich then .offen else .nein)

/-- § 15 Abs 2: Höchstzahl einer zusammengelegten Gruppe (Kinderkrippe 8 errechnete, sonst 18 errechnete Kinder). `gewichtet`
ist die nach der jeweiligen Gewichtung errechnete Zahl. Geprüft wird nur die Zahl, nicht die Voraussetzungen des Abs 2
(Ganztagsgruppen am selben Standort, gleiche Einrichtungsart und Erhalterin, Zeit über sechs Stunden hinaus, nicht in
Heilpädagogischen Kindergärten und Kinderhäusern). -/
def sammelZulaessig (stichtag : Datum) (krippe : Bool) (gewichtet : Nat) : Option Bool :=
  if !ab2026 stichtag then none else some (decide (gewichtet ≤ if krippe then 8 else 18))

/-- § 15 Abs 4: Zusammenlegungen in Ferien und an einzelnen Tagen höchstens zehn Tage je Betriebsjahr. Geprüft wird nur die
Zahl der Tage, nicht der geringe Bedarf und nicht, welche Gruppen zusammengelegt werden. -/
def zusammenlegungsTage (stichtag : Datum) (tage : Nat) : Option Bool :=
  if !ab2026 stichtag then none else some (decide (tage ≤ 10))

/-- § 54: Nachmittagsbetreuung: höchstens zehn Kinder (unter drei doppelt). -/
def nachmittagZulaessig (stichtag : Datum) (aeltere unterDrei : Nat) : Option Bool :=
  if Datum.lt stichtag ⟨2020, 9, 14⟩ then none else some (decide (aeltere + 2 * unterDrei ≤ 10))

/-- § 54 Abs 2: Kinderbetreuer je Nachmittagsbetreuung: eine Person bis fünf Kinder, ab dem sechsten eine zusätzliche; mehr
als zehn Kinder sind nach Abs 1 nicht zulässig (`none`). -/
def nachmittagBetreuer (stichtag : Datum) (kinder : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2020, 9, 14⟩ || 10 < kinder then none else some (if kinder = 0 then 0 else if kinder ≤ 5 then 1 else 2)

/-! ## Grenzen und Beispiele -/

/-- Kinderkrippe: neun Kinder von 0 bis 2 sind 14 errechnete (13,5 aufgerundet), zehn sind 15; mit erhöhtem Bedarf passt
die 15, gegen einen Bescheid mit 12 nicht. -/
theorem stmk_krippe_grenzen :
    krippenZahl 0 9 = 14 ∧ krippenZahl 0 10 = 15 ∧ krippeZulaessig ⟨2026, 12, 27⟩ 0 9 false none false = some true ∧
    krippeZulaessig ⟨2026, 12, 27⟩ 0 10 false none false = some false ∧ krippeZulaessig ⟨2026, 12, 27⟩ 0 10 true none false = some true ∧
    krippeZulaessig ⟨2026, 12, 27⟩ 0 9 true (some 12) false = some false ∧ krippeZulaessig ⟨2026, 9, 13⟩ 0 1 false none false = none := by
  decide

/-- Zweiter Montag im September: 2026 der 14., 2028 der 11., 2031 der 8. -/
theorem betriebsjahr_beispiele :
    betriebsjahrBeginn 2026 = ⟨2026, 9, 14⟩ ∧ betriebsjahrBeginn 2028 = ⟨2028, 9, 11⟩ ∧
    betriebsjahrBeginn 2031 = ⟨2031, 9, 8⟩ := by
  decide +kernel

/-- Die Kindergartenhöchstzahl sinkt an den Grenzen der Betreuungsjahre: am Vortag noch alt, am Beginn neu. -/
theorem kiga_staffel :
    kindergartenHoechst ⟨2026, 9, 14⟩ = some 22 ∧ kindergartenHoechst ⟨2028, 9, 10⟩ = some 22 ∧
    kindergartenHoechst ⟨2028, 9, 11⟩ = some 21 ∧ kindergartenHoechst ⟨2031, 9, 7⟩ = some 21 ∧
    kindergartenHoechst ⟨2031, 9, 8⟩ = some 20 ∧ kindergartenHoechst ⟨2026, 9, 13⟩ = none := by
  decide +kernel

/-- Kindergarten: 22 ohne, 25 nur mit zusätzlichem Betreuer, 27 nur bei erhöhtem Bedarf, nie 28; ein Bescheid über 18 ist die
Grenze; bei bewilligter Ausnahme keine Aussage. -/
theorem kiga_zulaessig :
    kindergartenZulaessig ⟨2026, 12, 27⟩ 22 false false none false = some true ∧
    kindergartenZulaessig ⟨2026, 12, 27⟩ 23 false false none false = some false ∧
    kindergartenZulaessig ⟨2026, 12, 27⟩ 25 true false none false = some true ∧
    kindergartenZulaessig ⟨2026, 12, 27⟩ 26 true false none false = some false ∧
    kindergartenZulaessig ⟨2026, 12, 27⟩ 27 true true none false = some true ∧
    kindergartenZulaessig ⟨2026, 12, 27⟩ 28 true true none false = some false ∧
    kindergartenZulaessig ⟨2026, 12, 27⟩ 19 true true (some 18) false = some false ∧
    kindergartenZulaessig ⟨2029, 1, 1⟩ 22 false false none false = some false ∧
    kindergartenZulaessig ⟨2026, 12, 27⟩ 26 false false none true = none ∧
    kindergartenZulaessig ⟨2026, 9, 13⟩ 1 false false none false = none := by
  decide +kernel

/-- Alterserweiterte Gruppe: drei unter drei sind die Grenze; vier nur bei erhöhtem Bedarf; die Summe mit Volksschülern
höchstens sieben außer in den Ferien; 22 errechnete nur bei erhöhtem Bedarf. -/
theorem stmk_aeg_grenzen :
    aegZulaessig ⟨2026, 12, 27⟩ 14 3 0 false false none false = some .ja ∧
    aegZulaessig ⟨2026, 12, 27⟩ 12 4 0 false false none false = some .nein ∧
    aegZulaessig ⟨2026, 12, 27⟩ 12 4 0 false true none false = some .ja ∧
    aegZulaessig ⟨2026, 12, 27⟩ 10 2 4 false false none false = some .ja ∧
    aegZulaessig ⟨2026, 12, 27⟩ 10 2 6 false false none false = some .nein ∧
    aegZulaessig ⟨2026, 12, 27⟩ 10 2 6 true false none false = some .ja ∧
    aegZulaessig ⟨2026, 12, 27⟩ 12 0 8 false true none false = some .ja ∧
    aegZulaessig ⟨2026, 12, 27⟩ 10 2 6 false true none false = some .offen ∧
    aegZulaessig ⟨2026, 12, 27⟩ 6 4 4 false true none false = some .offen ∧
    aegZulaessig ⟨2026, 12, 27⟩ 3 4 9 false true none false = some .nein ∧
    aegZulaessig ⟨2026, 12, 27⟩ 12 0 9 false true none false = some .nein ∧
    aegZulaessig ⟨2026, 12, 27⟩ 16 3 0 false false none false = some .nein ∧
    aegZulaessig ⟨2026, 12, 27⟩ 16 3 0 false true none false = some .ja ∧
    aegZulaessig ⟨2026, 12, 27⟩ 16 3 0 false true (some 18) false = some .nein := by
  decide

/-- Hort 20 bzw. 22, Sammelgruppe 8 und 18, zehn Zusammenlegungstage, Nachmittagsbetreuung zehn errechnete Kinder. -/
theorem weitere_grenzen :
    hortZulaessig ⟨2026, 12, 27⟩ 20 false none false = some true ∧ hortZulaessig ⟨2026, 12, 27⟩ 21 false none false = some false ∧
    hortZulaessig ⟨2026, 12, 27⟩ 22 true none false = some true ∧ hortZulaessig ⟨2026, 12, 27⟩ 23 true none false = some false ∧
    sammelZulaessig ⟨2026, 12, 27⟩ true 8 = some true ∧ sammelZulaessig ⟨2026, 12, 27⟩ true 9 = some false ∧
    sammelZulaessig ⟨2026, 12, 27⟩ false 18 = some true ∧ sammelZulaessig ⟨2026, 12, 27⟩ false 19 = some false ∧
    zusammenlegungsTage ⟨2026, 12, 27⟩ 10 = some true ∧ zusammenlegungsTage ⟨2026, 12, 27⟩ 11 = some false ∧
    nachmittagZulaessig ⟨2026, 12, 27⟩ 6 2 = some true ∧ nachmittagZulaessig ⟨2026, 12, 27⟩ 7 2 = some false ∧
    nachmittagBetreuer ⟨2026, 12, 27⟩ 5 = some 1 ∧ nachmittagBetreuer ⟨2026, 12, 27⟩ 6 = some 2 ∧
    nachmittagBetreuer ⟨2026, 12, 27⟩ 11 = none ∧ nachmittagBetreuer ⟨2026, 12, 27⟩ 0 = some 0 := by
  decide

/-! ## Sätze -/

/-- Die Höchstzahl im Kindergarten liegt, wo sie angegeben ist, nie unter 20 und nie über 22. -/
theorem kiga_hoechst_bereich (s : Datum) (h : Nat) (e : kindergartenHoechst s = some h) : 20 ≤ h ∧ h ≤ 22 := by
  unfold kindergartenHoechst at e
  split at e
  · cases e
  · simp only [Option.some.injEq] at e
    subst e
    split
    · decide
    · split <;> decide

example : 20 ≤ 20 := (kiga_hoechst_bereich ⟨2040, 1, 1⟩ 20 (by decide +kernel)).1

/-- Mit mehr Kindern von 0 bis 2 wird die errechnete Zahl nie kleiner. -/
theorem krippe_monoton (a k k' : Nat) (h : k ≤ k') : krippenZahl a k ≤ krippenZahl a k' := by
  unfold krippenZahl
  omega

example : krippenZahl 2 3 ≤ krippenZahl 2 4 := krippe_monoton 2 3 4 (by decide)

/-- § 14 Abs 2: Ein Bescheid senkt die Höchstzahl nur; eine höhere Zahl im Bescheid hebt die gesetzliche nicht an. Mit
bewilligter Ausnahme sagt das Modell nichts. -/
theorem bescheid_hebt_nicht :
    kindergartenZulaessig ⟨2026, 12, 27⟩ 23 false false (some 25) false = some false ∧
    krippeZulaessig ⟨2026, 12, 27⟩ 0 10 false (some 20) false = some false ∧
    hortZulaessig ⟨2026, 12, 27⟩ 23 false (some 25) false = some false ∧
    krippeZulaessig ⟨2026, 12, 27⟩ 0 20 false none true = none ∧
    hortZulaessig ⟨2026, 12, 27⟩ 30 false none true = none ∧
    aegZulaessig ⟨2026, 12, 27⟩ 25 0 0 false false none true = none := by
  decide

end AustrianLawLean.StmkKBBG.Gruppen
