import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-!
# Tiroler Gemeindeordnung 2001: ortspolizeiliche Verordnungen, Kundmachung und Aufsichtsorgane

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Tirol, Tiroler Gemeindeordnung 2001, Gesetzesnummer 20000101, Fassung vom 28. Dezember 2026, CC BY 4.0:
§ 18 (`LTI40046602`, seit 20. November 2021), § 60 (`LTI40056177`, seit 14. November 2026; am 30. Juni 2025 und davor `LTI40042524`, am
13. November 2026 `LTI40049774`), § 60b (`LTI40046618`), § 60d (`LTI40046620`), beide seit 20. November 2021.

Zitate:
* **§ 18 Abs 2:** „ist vom Bürgermeister mit einer Geldstrafe bis zu 2.000,- Euro zu bestrafen. Der Versuch ist strafbar.“
* **§ 18 Abs 3:** „Die Höhe der wegen Verstoßes gegen eine ortspolizeiliche Verordnung mit Organstrafverfügung einzuhebenden Geldstrafe wird mit
  40,- Euro festgelegt.“
* **§ 60 Abs 5:** „Die rechtsverbindliche Wirkung von Verlautbarungen der Gemeinde, insbesondere auch im Verordnungsblatt für die Gemeinde,
  beginnt, wenn in der Verlautbarung oder durch Gesetz nicht ausdrücklich anderes bestimmt ist, mit dem Ablauf des Tages der Kundmachung.“
* **§ 60 Abs 8:** „vom Bürgermeister für die Dauer von zwei Wochen unverzüglich an der Amtstafel der Gemeinde kundzumachen. Diese Frist beginnt
  erneut zu laufen, wenn im Fall einer Kundmachung in elektronischer Form (§ 60a Abs. 2 lit. b) infolge einer technischen Störung Dokumente
  nicht ersichtlich waren oder zur Abfrage nicht bereitgestanden sind.“
* **§ 60b Abs 1:** „Die Bestellung hat mit schriftlichem Bescheid auf die Dauer von fünf Jahren zu erfolgen. Wiederbestellungen sind zulässig.“
* **§ 60b Abs 2:** „a) die österreichische Staatsbürgerschaft besitzen, b) volljährig und im Hinblick auf ihre Aufgaben und Befugnisse
  entscheidungsfähig sowie verlässlich, körperlich und geistig geeignet sind,“ sowie Ausbildung (lit c) und Zustimmung (lit d).
* **§ 60b Abs 3:** „wegen einer vorsätzlichen, mit mehr als einjähriger Freiheitsstrafe bedrohten Handlung oder wegen einer strafbaren Handlung
  gegen fremdes Vermögen oder gegen die Sittlichkeit von einem Gericht verurteilt wurden, es sei denn, dass die Verurteilung getilgt ist oder
  der Beschränkung der Auskunft aus dem Strafregister nach den tilgungsrechtlichen Vorschriften unterliegt.“
* **§ 60d Abs 2 und 4:** „wenn a) mit Ausnahme der Volljährigkeit eine der im § 60b Abs. 2 lit. a und b genannten Voraussetzungen nachträglich
  weggefallen ist,“; „Er wird mit dem Einlangen der Verzichtserklärung beim Bürgermeister unwiderruflich und, sofern in der
  Verzichtserklärung nicht ein späterer Zeitpunkt angegeben ist, wirksam.“

## Geltungsbeginn

§ 18 Abs 2 ist ab 20. November 2021 gerechnet (die frühere Fassung, `LTI40041721`, hatte Abs 3 noch nicht), §§ 60b und 60d ab 20. November 2021.
§ 60 ist in den zwei Schritten gerechnet, die das Modell braucht: der Beginn der Wirkung mit Ablauf des Tages der Kundmachung steht seit
1. Juli 2025 in Abs 5 (davor `LTI40042524` Abs 3, mit dem Anschlag an der Amtstafel); die zweiwöchige Aushangfrist steht am 13. November
2026 in `LTI40049774` und seit 14. November 2026 in Abs 8. Für die Kundmachung nach Abs 5 antwortet das Modell vor dem 1. Juli 2025 mit
`none`, für den Aushang ebenso.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 in den Rechtssätzen (VwGH, VfGH, LVwG) zu ‚GdO Tir 2001‘ §§ 18, 60, 60b und 60d (zu §§ 60b und 60d kein Treffer). VwGH 13. 10. 2009, 2009/17/0020,
ECLI:AT:VWGH:2009:2009170020.X01, betrifft die frühere Fassung (Anschlag an der Amtstafel, Einsicht im Gemeindeamt nur für unzumutbar
große Teile). Nicht auf die heutige Kundmachung im RIS übertragen. LVwG-Entscheidungstexte zu §§ 18 und 60 sind nicht ausgewertet.

## Lesarten

* **§ 60 Abs 8, Aushangdauer.** Der Tag des Anschlags wird nicht mitgezählt: Abgenommen werden darf frühestens am vierzehnten Tag danach; am
  dreizehnten Tag danach `offen` (er wäre der vierzehnte, wenn der Anschlagtag mitzählt).
* **§ 60 Abs 8, Störung.** Die neu laufende Frist beginnt mit dem Tag, an dem die Störung behoben ist (Eingabe).

## Befunde

* **Eine ortspolizeiliche Verordnung der Gemeinde kann höchstens 2 000 Euro androhen; mit Organstrafverfügung sind es fest 40 Euro
  (`TirGO.Ortspolizei.organstrafe_unter_rahmen`).**

## Nicht modelliert

* § 18 Abs 1 im Übrigen: Ob ein Missstand vorliegt oder die Verordnung gegen Bundes- oder Landesrecht verstößt, ist Eingabe.
* § 60 Abs 1 bis 4, 6 und 7; § 60 Abs 5 Satz 1 und 4 (Gemeindegebiet, Verordnungen nach § 54 mit sofortiger Wirkung); § 60a (Amtstafel);
  §§ 60c, 60e bis 60g (Angelobung, Befugnisse, Bestellung durch die Bezirkshauptmannschaft).
* § 60b Abs 4 und 5 (ärztliches Zeugnis, Befragung); § 60d Abs 3 und 5.
-/

-- Modultabelle: §§ 18 Abs 2 und 3, 60 Abs 5 und 8, 60b und 60d TirGO 2001 | `organstrafe_unter_rahmen`, `wirkung_erst_nach_kundmachung`, `widerruf_volljaehrigkeit_zaehlt_nicht`

namespace AustrianLawLean.TirGO.Ortspolizei

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-- Beginn der modellierten Fassungen der §§ 18, 60b und 60d. -/
def beginn18 : Datum := ⟨2021, 11, 20⟩

/-- Beginn der Kundmachung der Verordnungen im Verordnungsblatt im RIS. -/
def beginn60 : Datum := ⟨2025, 7, 1⟩

/-! ## § 18: Strafen -/

/-- § 18 Abs 2: Höchstbetrag der Geldstrafe in Cent. -/
def hoechstStrafeCent : Nat := 200000

/-- § 18 Abs 3: Betrag der Organstrafverfügung in Cent. -/
def organStrafeCent : Nat := 4000

/-- § 18 Abs 2: Ist eine verhängte Geldstrafe im Rahmen? Voraussetzung ist, dass die Verordnung die Nichtbefolgung als Verwaltungsübertretung
    erklärt (Abs 1); sonst gibt es diese Strafe nicht. -/
def geldstrafeImRahmen (stichtag : Datum) (alsUebertretungErklaert : Bool) (cent : Nat) : Option Bool :=
  seit beginn18 stichtag (alsUebertretungErklaert && decide (cent ≤ hoechstStrafeCent))

/-- **Die Organstrafe liegt immer im Rahmen der höchstens verhängbaren Strafe.** -/
theorem organstrafe_unter_rahmen (s : Datum) (h : Datum.le beginn18 s = true) :
    geldstrafeImRahmen s true organStrafeCent = some true := by
  simp [geldstrafeImRahmen, seit, h, organStrafeCent, hoechstStrafeCent]

example : geldstrafeImRahmen ⟨2027, 1, 4⟩ true organStrafeCent = some true := organstrafe_unter_rahmen _ (by decide)
example : geldstrafeImRahmen ⟨2027, 1, 4⟩ true 200000 = some true ∧ geldstrafeImRahmen ⟨2027, 1, 4⟩ true 200001 = some false ∧
    geldstrafeImRahmen ⟨2027, 1, 4⟩ false 100 = some false ∧ geldstrafeImRahmen ⟨2021, 11, 19⟩ true 100 = none := by decide +kernel

/-! ## § 60 Abs 5: Beginn der Wirkung -/

/-- § 60 Abs 5: Wirkt eine Verlautbarung am Tag `tag`? Ab dem Tag nach der Kundmachung, es sei denn, ein anderer Beginn ist ausdrücklich
    bestimmt. `none` vor dem 1. Juli 2025 (Kundmachung nach früherem Recht). -/
def wirksamAm (kundmachung tag : Datum) (andererBeginn : Option Datum) : Option Bool :=
  seit beginn60 kundmachung
    (match andererBeginn with
     | some b => Datum.le b tag
     | none => Datum.lt kundmachung tag)

/-- **Am Tag der Kundmachung wirkt eine Verlautbarung ohne andere Bestimmung noch nicht.** -/
theorem wirkung_erst_nach_kundmachung (k : Datum) (h : Datum.le beginn60 k = true) :
    wirksamAm k k none = some false := by
  have : Datum.lt k k = false := by simp [Datum.lt]
  simp [wirksamAm, seit, h, this]

example : wirksamAm ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ none = some false := wirkung_erst_nach_kundmachung _ (by decide)
example : wirksamAm ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ none = some true ∧ wirksamAm ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ (some ⟨2027, 2, 1⟩) = some false ∧
    wirksamAm ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ (some ⟨2027, 2, 1⟩) = some true ∧ wirksamAm ⟨2025, 6, 30⟩ ⟨2025, 7, 2⟩ none = none := by
  decide +kernel

/-! ## § 60 Abs 8: Aushang an der Amtstafel -/

/-- § 60 Abs 8: Beginn der Zweiwochenfrist: der Anschlag, nach einer Störung der elektronischen Kundmachung der Tag ihrer Behebung. -/
def aushangBeginn (anschlag : Datum) (stoerungBehoben : Option Datum) : Datum := stoerungBehoben.getD anschlag

/-- § 60 Abs 8: Hat der Aushang die zwei Wochen erreicht, wenn er am Tag `abgenommen` endet? -/
def aushangErfuellt (anschlag abgenommen : Datum) (stoerungBehoben : Option Datum) : Option Wertung :=
  let b := aushangBeginn anschlag stoerungBehoben
  seit beginn60 anschlag
    (if b.toTag + 14 ≤ abgenommen.toTag then .ja else if abgenommen.toTag < b.toTag + 13 then .nein else .offen)

/-- **Eine Störung verlängert nur:** Wer nach einer Störung die Frist erfüllt, hätte sie ohne die Störung auch erfüllt. -/
theorem stoerung_verlaengert (a x s : Datum) (hs : a.toTag ≤ s.toTag) (h : aushangErfuellt a x (some s) = some .ja) :
    aushangErfuellt a x none = some .ja := by
  unfold aushangErfuellt aushangBeginn seit at h ⊢
  simp only [Option.getD_some, Option.getD_none] at h ⊢
  split at h
  · simp only [Option.some.injEq] at h
    split at h
    · rw [ite_eq_left ‹_›, ite_eq_left (by omega)]
    · split at h <;> simp at h
  · simp at h

example : aushangErfuellt ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ none = some .ja ∧ aushangErfuellt ⟨2027, 1, 4⟩ ⟨2027, 1, 17⟩ none = some .offen ∧
    aushangErfuellt ⟨2027, 1, 4⟩ ⟨2027, 1, 16⟩ none = some .nein ∧
    aushangErfuellt ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ (some ⟨2027, 1, 8⟩) = some .nein ∧
    aushangErfuellt ⟨2027, 1, 4⟩ ⟨2027, 1, 22⟩ (some ⟨2027, 1, 8⟩) = some .ja ∧
    aushangErfuellt ⟨2025, 6, 30⟩ ⟨2025, 7, 30⟩ none = none := by decide +kernel

example : aushangErfuellt ⟨2027, 1, 4⟩ ⟨2027, 1, 22⟩ none = some .ja :=
  stoerung_verlaengert ⟨2027, 1, 4⟩ ⟨2027, 1, 22⟩ ⟨2027, 1, 8⟩ (by decide +kernel) (by decide +kernel)

/-! ## §§ 60b und 60d: Aufsichtsorgane -/

/-- Eine gerichtliche Verurteilung für § 60b Abs 3. -/
structure Verurteilung where
  /-- Vorsätzliche Handlung, bedroht mit mehr als einjähriger Freiheitsstrafe. -/
  vorsatzMehrAlsEinJahr : Bool
  /-- Strafbare Handlung gegen fremdes Vermögen oder gegen die Sittlichkeit. -/
  vermoegenOderSittlichkeit : Bool
  getilgt : Bool
  auskunftBeschraenkt : Bool

/-- § 60b Abs 3: Macht diese Verurteilung unverlässlich? -/
def schaedlich (v : Verurteilung) : Bool :=
  (v.vorsatzMehrAlsEinJahr || v.vermoegenOderSittlichkeit) && !(v.getilgt || v.auskunftBeschraenkt)

/-- § 60b Abs 3: Verlässlichkeit: mit einer schädlichen Verurteilung nein, sonst bleibt die Wertung im Übrigen. -/
def verlaesslich (verurteilungen : List Verurteilung) (imUebrigen : Wertung) : Wertung :=
  if verurteilungen.any schaedlich then .nein else imUebrigen

/-- **Getilgte oder auskunftsbeschränkte Verurteilungen zählen nicht.** -/
theorem getilgt_unschaedlich (v : Verurteilung) (h : v.getilgt = true ∨ v.auskunftBeschraenkt = true) (w : Wertung) :
    verlaesslich [v] w = w := by
  have : schaedlich v = false := by
    rcases h with h | h <;> simp [schaedlich, h]
  simp [verlaesslich, this]

/-- Beispiel: Diebstahl (gegen fremdes Vermögen), nicht getilgt. -/
def beispielDiebstahl : Verurteilung :=
  { vorsatzMehrAlsEinJahr := false, vermoegenOderSittlichkeit := true, getilgt := false, auskunftBeschraenkt := false }

example : verlaesslich [{ beispielDiebstahl with getilgt := true }] .offen = .offen :=
  getilgt_unschaedlich _ (.inl rfl) _
example : verlaesslich [beispielDiebstahl] .ja = .nein ∧ verlaesslich [] .ja = .ja ∧
    verlaesslich [{ beispielDiebstahl with vermoegenOderSittlichkeit := false }] .ja = .ja := by decide

/-- § 60b Abs 2: Die Voraussetzungen der erstmaligen Bestellung: Staatsbürgerschaft, Volljährigkeit, Entscheidungsfähigkeit, Verlässlichkeit,
    körperliche und geistige Eignung, Ausbildung oder Gleichwertiges und Zustimmung. -/
def erstbestellbar (stichtag : Datum) (oesterreicher volljaehrig : Bool) (entscheidungsfaehig verlaessl geeignet kenntnisse : Wertung)
    (zustimmt : Bool) : Option Wertung :=
  seit beginn18 stichtag
    (if oesterreicher && volljaehrig && zustimmt then entscheidungsfaehig.und (verlaessl.und (geeignet.und kenntnisse)) else .nein)

example : erstbestellbar ⟨2027, 1, 4⟩ true true .ja .ja .ja .ja true = some .ja ∧
    erstbestellbar ⟨2027, 1, 4⟩ false true .ja .ja .ja .ja true = some .nein ∧
    erstbestellbar ⟨2027, 1, 4⟩ true false .ja .ja .ja .ja true = some .nein ∧
    erstbestellbar ⟨2027, 1, 4⟩ true true .ja .ja .ja .ja false = some .nein ∧
    erstbestellbar ⟨2027, 1, 4⟩ true true .ja .nein .ja .ja true = some .nein ∧
    erstbestellbar ⟨2027, 1, 4⟩ true true .ja .ja .ja .offen true = some .offen ∧
    erstbestellbar ⟨2021, 11, 19⟩ true true .ja .ja .ja .ja true = none := by decide +kernel

/-- § 60d Abs 2: Muss der Bürgermeister die Bestellung widerrufen? Wegfall von Staatsbürgerschaft oder einem Merkmal der lit b (außer
    Volljährigkeit), wiederholte Überschreitung oder Nichtausführung, unvereinbares Verhalten, oder die Unterstützung ist nicht mehr nötig. -/
def widerrufPflicht (stichtag : Datum) (voraussetzungWeggefallen wiederholtVerletzt unvereinbar unterstuetzungEntbehrlich : Wertung) :
    Option Wertung :=
  seit beginn18 stichtag
    (voraussetzungWeggefallen.oder (wiederholtVerletzt.oder (unvereinbar.oder unterstuetzungEntbehrlich)))

/-- Welches Merkmal ist nachträglich weggefallen? Die Volljährigkeit ist ausgenommen (sie kann nicht wegfallen). -/
def merkmalWeggefallen (staatsbuergerschaftWeg _volljaehrigkeitWeg : Bool) (litBWeg : Wertung) : Wertung :=
  if staatsbuergerschaftWeg then .ja else litBWeg

/-- **Die Volljährigkeit spielt für den Widerruf keine Rolle.** -/
theorem widerruf_volljaehrigkeit_zaehlt_nicht (s v v' : Bool) (w : Wertung) :
    merkmalWeggefallen s v w = merkmalWeggefallen s v' w := by
  cases s <;> rfl

example : widerrufPflicht ⟨2027, 1, 4⟩ .nein .nein .nein .nein = some .nein ∧ widerrufPflicht ⟨2027, 1, 4⟩ .nein .nein .nein .ja = some .ja ∧
    widerrufPflicht ⟨2027, 1, 4⟩ .offen .nein .nein .nein = some .offen ∧ widerrufPflicht ⟨2027, 1, 4⟩ .offen .nein .ja .nein = some .ja ∧
    merkmalWeggefallen true false .nein = .ja ∧ merkmalWeggefallen false true .nein = .nein := by decide +kernel

/-- § 60b Abs 1, § 60d Abs 1 lit d: Besteht die Bestellung am Tag `tag` noch? Fünf Jahre ab der Bestellung; am fünften Jahrestag offen
    (Lesart). -/
def bestellungBesteht (bestellt tag : Datum) : Option Wertung :=
  seit beginn18 bestellt
    (if Datum.lt tag (bestellt.plusJahre 5) then .ja else if tag = bestellt.plusJahre 5 then .offen else .nein)

example : bestellungBesteht ⟨2027, 3, 1⟩ ⟨2032, 2, 29⟩ = some .ja ∧ bestellungBesteht ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ = some .offen ∧
    bestellungBesteht ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ = some .nein ∧ bestellungBesteht ⟨2021, 11, 19⟩ ⟨2022, 1, 1⟩ = none := by decide +kernel

/-- § 60d Abs 4: Wirkt der Verzicht am Tag `tag`? Mit Einlangen beim Bürgermeister, oder ab einem in der Erklärung genannten späteren Tag. -/
def verzichtWirkt (einlangen tag : Datum) (spaeter : Option Datum) : Bool :=
  Datum.le (spaeter.getD einlangen) tag && Datum.le einlangen tag

/-- **Ein genannter späterer Zeitpunkt verschiebt die Wirkung, nie nach vorne:** vor dem Einlangen wirkt kein Verzicht. -/
theorem verzicht_nicht_vor_einlangen (e t : Datum) (sp : Option Datum) (h : Datum.lt t e = true) : verzichtWirkt e t sp = false := by
  have : Datum.le e t = false := by
    revert h
    simp [Datum.lt, Datum.le]
    omega
  simp [verzichtWirkt, this]

example : verzichtWirkt ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ (some ⟨2027, 1, 1⟩) = false := verzicht_nicht_vor_einlangen _ _ _ (by decide)
example : verzichtWirkt ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ none = true ∧ verzichtWirkt ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ (some ⟨2027, 2, 1⟩) = false ∧
    verzichtWirkt ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ (some ⟨2027, 2, 1⟩) = true := by decide

end AustrianLawLean.TirGO.Ortspolizei
