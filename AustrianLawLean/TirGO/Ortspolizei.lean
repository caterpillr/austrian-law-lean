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
große Teile). Nicht auf die heutige Kundmachung im RIS übertragen. VfGH 26. 2. 2019, V 44/2018, ECLI:AT:VFGH:2019:V44.2018 (Gemeinde Gries am
Brenner, Betretungsverbot wegen Steinschlags, zur früheren Fassung des § 18): Eine daneben angedrohte Freiheitsstrafe hat in § 18 Abs 2 keine
Grundlage und war gesetzwidrig; die Geldstrafe bis 2 000 Euro ist durch Abs 2 gedeckt, und der Rechtssatz sagt, § 18 erklärt Übertretungen
ortspolizeilicher Verordnungen zu Verwaltungsübertretungen. LVwG-Entscheidungstexte zu §§ 18 und 60 sind nicht ausgewertet.

## Lesarten

* **§ 18 Abs 1 und 2.** Abs 2 bestraft jede Übertretung einer ortspolizeilichen Verordnung; Abs 1 gibt der Gemeinde das Recht, die
  Nichtbefolgung als Verwaltungsübertretung zu erklären. Ob die Strafe ohne diese Erklärung verhängt werden darf, ist `offen`.
* **§ 60 Abs 8, Aushangdauer.** `letzterTag` ist der letzte Tag, an dem das Schriftstück den ganzen Tag aushing. Wird der Tag des Anschlags
  nicht mitgezählt, ist das frühestens der vierzehnte Tag danach; am dreizehnten `offen` (er wäre der vierzehnte, wenn der Anschlagtag mitzählt).
* **§ 60 Abs 8, Störung.** Die neu laufende Frist beginnt mit dem Tag, an dem die Störung behoben ist (Eingabe); eine vor dem Anschlag behobene
  Störung ändert nichts. Vorausgesetzt ist, dass die Störung in die noch laufende Frist fiel; eine Störung nach Ablauf der zwei Wochen
  ist nicht als Eingabe vorgesehen.

## Befunde

* **Die Übertretung einer ortspolizeilichen Verordnung kostet höchstens 2 000 Euro, mit Organstrafverfügung fest 40 Euro; die 40 Euro liegen
  im Rahmen (`TirGO.Ortspolizei.organstrafe_unter_rahmen`).**

## Nicht modelliert

* § 18 Abs 1 im Übrigen: Ob ein Missstand vorliegt oder die Verordnung gegen Bundes- oder Landesrecht verstößt, ist die Eingabe
  `verordnungGueltig`.
* § 60 Abs 1 bis 4, 6 und 7; § 60 Abs 5 Satz 1 und 4 (Gemeindegebiet, Verordnungen nach § 54 mit sofortiger Wirkung); § 60a (Amtstafel);
  §§ 60c, 60e bis 60g (Angelobung, Befugnisse, Bestellung durch die Bezirkshauptmannschaft).
* § 60b Abs 4 und 5 (ärztliches Zeugnis, Befragung); § 60d Abs 3 und 5.
-/

-- Modultabelle: §§ 18 Abs 2 und 3, 60 Abs 5 und 8, 60b und 60d TirGO 2001 | `organstrafe_unter_rahmen`, `wirkung_erst_nach_kundmachung`, `verzicht_nicht_vor_einlangen`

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

/-- § 18 Abs 1 und 2: Ist eine verhängte Geldstrafe zulässig? Über 2 000 Euro nie. `verordnungGueltig`: Die Verordnung wehrt einen
    Missstand ab oder beseitigt ihn und verstößt nicht gegen Gesetze und Verordnungen des Bundes und des Landes (Abs 1); Wertung, das
    Modell prüft sie nicht. Ohne die Erklärung nach Abs 1 `offen` (Lesart, siehe Kopf). -/
def geldstrafeImRahmen (stichtag : Datum) (verordnungGueltig : Wertung) (alsUebertretungErklaert : Bool) (cent : Nat) : Option Wertung :=
  seit beginn18 stichtag
    (if hoechstStrafeCent < cent then .nein
     else verordnungGueltig.und (if alsUebertretungErklaert then .ja else .offen))

/-- **Bei einer gültigen Verordnung liegt die Organstrafe immer im Rahmen der höchstens verhängbaren Strafe.** -/
theorem organstrafe_unter_rahmen (s : Datum) (h : Datum.le beginn18 s = true) :
    geldstrafeImRahmen s .ja true organStrafeCent = some .ja := by
  simp [geldstrafeImRahmen, seit, h, organStrafeCent, hoechstStrafeCent, Wertung.und]

example : geldstrafeImRahmen ⟨2027, 1, 4⟩ .ja true organStrafeCent = some .ja := organstrafe_unter_rahmen _ (by decide)
example : geldstrafeImRahmen ⟨2027, 1, 4⟩ .ja true 200000 = some .ja ∧ geldstrafeImRahmen ⟨2027, 1, 4⟩ .ja true 200001 = some .nein ∧
    geldstrafeImRahmen ⟨2027, 1, 4⟩ .ja false 100 = some .offen ∧ geldstrafeImRahmen ⟨2027, 1, 4⟩ .ja false 200001 = some .nein ∧
    geldstrafeImRahmen ⟨2021, 11, 19⟩ .ja true 100 = none := by decide +kernel

/-- Ist die Verordnung ungültig, etwa weil sie gegen ein Gesetz verstößt, gibt es keine Strafe nach ihr; ist das ungeklärt, ist es offen. -/
example : geldstrafeImRahmen ⟨2027, 1, 4⟩ .nein true 100 = some .nein ∧ geldstrafeImRahmen ⟨2027, 1, 4⟩ .offen true 100 = some .offen ∧
    geldstrafeImRahmen ⟨2027, 1, 4⟩ .nein false 100 = some .nein := by decide +kernel

/-! ## § 60 Abs 5: Beginn der Wirkung -/

/-- § 60 Abs 5: Wirkt eine Verlautbarung am Tag `tag`? Ab dem Tag nach der Kundmachung, es sei denn, ein anderer Beginn ist ausdrücklich
    bestimmt. `none` vor dem 1. Juli 2025 (Kundmachung nach früherem Recht) und bei einem anderen Beginn vor dem Tag der Kundmachung für
    Tage bis einschließlich dieses Tages: Ob eine Verlautbarung zurückwirken darf, sagt Abs 5 nicht. -/
def wirksamAm (kundmachung tag : Datum) (andererBeginn : Option Datum) : Option Bool :=
  if Datum.lt kundmachung beginn60 then none
  else
    match andererBeginn with
    | some b => if Datum.lt b kundmachung && Datum.le tag kundmachung then none else some (Datum.le b tag)
    | none => some (Datum.lt kundmachung tag)

/-- **Am Tag der Kundmachung wirkt eine Verlautbarung ohne andere Bestimmung noch nicht.** -/
theorem wirkung_erst_nach_kundmachung (k : Datum) (h : Datum.le beginn60 k = true) :
    wirksamAm k k none = some false := by
  have h1 : Datum.lt k k = false := by simp [Datum.lt]
  have h2 : Datum.lt k beginn60 = false := by
    revert h
    simp [Datum.lt, Datum.le]
    omega
  simp [wirksamAm, h1, h2]

example : wirksamAm ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ none = some false := wirkung_erst_nach_kundmachung _ (by decide)
example : wirksamAm ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ none = some true ∧ wirksamAm ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ (some ⟨2027, 2, 1⟩) = some false ∧
    wirksamAm ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ (some ⟨2027, 2, 1⟩) = some true ∧ wirksamAm ⟨2025, 6, 30⟩ ⟨2025, 7, 2⟩ none = none ∧
    wirksamAm ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ (some ⟨2027, 1, 1⟩) = none ∧
    wirksamAm ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ (some ⟨2027, 1, 1⟩) = some true := by
  decide +kernel

/-! ## § 60 Abs 8: Aushang an der Amtstafel -/

/-- § 60 Abs 8: Beginn der Zweiwochenfrist: der Anschlag; nach einer späteren Störung der elektronischen Kundmachung der Tag ihrer Behebung.
    Annahme: Die Störung fiel in die noch laufende Frist. Eine erst nach deren Ablauf eingetretene Störung darf nicht angegeben werden. -/
def aushangBeginn (anschlag : Datum) (stoerungBehoben : Option Datum) : Datum :=
  match stoerungBehoben with
  | some d => if Datum.lt anschlag d then d else anschlag
  | none => anschlag

/-- § 60 Abs 8: Hat der Aushang die zwei Wochen erreicht, wenn `letzterTag` der letzte volle Aushangtag war? -/
def aushangErfuellt (anschlag letzterTag : Datum) (stoerungBehoben : Option Datum) : Option Wertung :=
  let b := aushangBeginn anschlag stoerungBehoben
  seit beginn60 anschlag
    (if b.toTag + 14 ≤ letzterTag.toTag then .ja else if letzterTag.toTag < b.toTag + 13 then .nein else .offen)

/-- **Eine vor dem Anschlag behobene Störung verkürzt die Frist nicht.** -/
theorem fruehere_stoerung_ohne_wirkung (a x s : Datum) (h : Datum.lt a s = false) :
    aushangErfuellt a x (some s) = aushangErfuellt a x none := by
  have hb : aushangBeginn a (some s) = aushangBeginn a none := by simp [aushangBeginn, h]
  unfold aushangErfuellt
  rw [hb]

example : aushangErfuellt ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ none = some .ja ∧ aushangErfuellt ⟨2027, 1, 4⟩ ⟨2027, 1, 17⟩ none = some .offen ∧
    aushangErfuellt ⟨2027, 1, 4⟩ ⟨2027, 1, 16⟩ none = some .nein ∧
    aushangErfuellt ⟨2027, 1, 4⟩ ⟨2027, 1, 18⟩ (some ⟨2027, 1, 8⟩) = some .nein ∧
    aushangErfuellt ⟨2027, 1, 4⟩ ⟨2027, 1, 22⟩ (some ⟨2027, 1, 8⟩) = some .ja ∧
    aushangErfuellt ⟨2027, 1, 10⟩ ⟨2027, 1, 15⟩ (some ⟨2027, 1, 1⟩) = some .nein ∧
    aushangErfuellt ⟨2025, 6, 30⟩ ⟨2025, 7, 30⟩ none = none := by decide +kernel

example : aushangErfuellt ⟨2027, 1, 10⟩ ⟨2027, 1, 24⟩ (some ⟨2027, 1, 1⟩) = aushangErfuellt ⟨2027, 1, 10⟩ ⟨2027, 1, 24⟩ none :=
  fruehere_stoerung_ohne_wirkung _ _ _ (by decide)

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
    körperliche und geistige Eignung, Ausbildung oder Gleichwertiges und Zustimmung. Ohne österreichische Staatsbürgerschaft `nein`,
    für Staatsangehörige eines anderen EU-Staats, des EWR oder der Schweiz (`euEwrSchweiz`) `offen`: Art 45 und 49 AEUV (mit der
    Ausnahme für die öffentliche Verwaltung) stehen dem Wortlaut womöglich entgegen. -/
def erstbestellbar (stichtag : Datum) (oesterreicher euEwrSchweiz volljaehrig : Bool) (entscheidungsfaehig verlaessl geeignet kenntnisse : Wertung)
    (zustimmt : Bool) : Option Wertung :=
  seit beginn18 stichtag
    (if volljaehrig && zustimmt then
       (if oesterreicher then Wertung.ja else if euEwrSchweiz then .offen else .nein).und
         (entscheidungsfaehig.und (verlaessl.und (geeignet.und kenntnisse)))
     else .nein)

example : erstbestellbar ⟨2027, 1, 4⟩ true false true .ja .ja .ja .ja true = some .ja ∧
    erstbestellbar ⟨2027, 1, 4⟩ false false true .ja .ja .ja .ja true = some .nein ∧
    erstbestellbar ⟨2027, 1, 4⟩ false true true .ja .ja .ja .ja true = some .offen ∧
    erstbestellbar ⟨2027, 1, 4⟩ false true true .ja .nein .ja .ja true = some .nein ∧
    erstbestellbar ⟨2027, 1, 4⟩ true false false .ja .ja .ja .ja true = some .nein ∧
    erstbestellbar ⟨2027, 1, 4⟩ true false true .ja .ja .ja .ja false = some .nein ∧
    erstbestellbar ⟨2027, 1, 4⟩ true false true .ja .nein .ja .ja true = some .nein ∧
    erstbestellbar ⟨2027, 1, 4⟩ true false true .ja .ja .ja .offen true = some .offen ∧
    erstbestellbar ⟨2021, 11, 19⟩ true false true .ja .ja .ja .ja true = none := by decide +kernel

example : erstbestellbar ⟨2021, 11, 20⟩ true false true .ja .ja .ja .ja true = some .ja := by decide +kernel

/-- § 60d Abs 2: Muss der Bürgermeister die Bestellung widerrufen? Wegfall von Staatsbürgerschaft oder einem Merkmal der lit b (außer
    Volljährigkeit, deshalb keine Eingabe dafür), wiederholte Überschreitung oder Nichtausführung, unvereinbares Verhalten, oder die Unterstützung ist nicht mehr nötig. -/
def widerrufPflicht (stichtag : Datum) (voraussetzungWeggefallen wiederholtVerletzt unvereinbar unterstuetzungEntbehrlich : Wertung) :
    Option Wertung :=
  seit beginn18 stichtag
    (voraussetzungWeggefallen.oder (wiederholtVerletzt.oder (unvereinbar.oder unterstuetzungEntbehrlich)))

example : widerrufPflicht ⟨2027, 1, 4⟩ .nein .nein .nein .nein = some .nein ∧ widerrufPflicht ⟨2027, 1, 4⟩ .nein .nein .nein .ja = some .ja ∧
    widerrufPflicht ⟨2027, 1, 4⟩ .offen .nein .nein .nein = some .offen ∧ widerrufPflicht ⟨2027, 1, 4⟩ .offen .nein .ja .nein = some .ja := by decide +kernel

/-- § 60b Abs 1, § 60d Abs 1 lit d: Ist die Bestellung am Tag `tag` noch nicht durch Zeitablauf erloschen? Fünf Jahre ab der Bestellung; am
    fünften Jahrestag offen (Lesart). Tod, Widerruf und Verzicht (§ 60d Abs 1 lit a bis c) sind nicht geprüft. -/
def bestellungNichtAbgelaufen (bestellt tag : Datum) : Option Wertung :=
  seit beginn18 bestellt
    (if Datum.lt tag (bestellt.plusJahre 5) then .ja else if tag = bestellt.plusJahre 5 then .offen else .nein)

example : bestellungNichtAbgelaufen ⟨2027, 3, 1⟩ ⟨2032, 2, 29⟩ = some .ja ∧ bestellungNichtAbgelaufen ⟨2027, 3, 1⟩ ⟨2032, 3, 1⟩ = some .offen ∧
    bestellungNichtAbgelaufen ⟨2027, 3, 1⟩ ⟨2032, 3, 2⟩ = some .nein ∧ bestellungNichtAbgelaufen ⟨2021, 11, 19⟩ ⟨2022, 1, 1⟩ = none := by
  decide +kernel

/-- § 60d Abs 4: Wirkt der Verzicht am Tag `tag`? Mit Einlangen beim Bürgermeister, oder ab einem in der Erklärung genannten späteren Tag.
    `none` bei Einlangen vor dem 20. November 2021. -/
def verzichtWirkt (einlangen tag : Datum) (spaeter : Option Datum) : Option Bool :=
  seit beginn18 einlangen (Datum.le (spaeter.getD einlangen) tag && Datum.le einlangen tag)

/-- **Ein genannter späterer Zeitpunkt verschiebt die Wirkung, nie nach vorne:** vor dem Einlangen wirkt kein Verzicht. -/
theorem verzicht_nicht_vor_einlangen (e t : Datum) (sp : Option Datum) (hb : Datum.le beginn18 e = true) (h : Datum.lt t e = true) :
    verzichtWirkt e t sp = some false := by
  have h1 : Datum.le e t = false := by
    revert h
    simp [Datum.lt, Datum.le]
    omega
  simp [verzichtWirkt, seit, h1, hb]

example : verzichtWirkt ⟨2027, 1, 4⟩ ⟨2027, 1, 3⟩ (some ⟨2027, 1, 1⟩) = some false :=
  verzicht_nicht_vor_einlangen _ _ _ (by decide) (by decide)
example : verzichtWirkt ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ none = some true ∧ verzichtWirkt ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ (some ⟨2027, 2, 1⟩) = some false ∧
    verzichtWirkt ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ (some ⟨2027, 2, 1⟩) = some true ∧ verzichtWirkt ⟨2021, 11, 19⟩ ⟨2022, 1, 1⟩ none = none := by
  decide +kernel

end AustrianLawLean.TirGO.Ortspolizei
