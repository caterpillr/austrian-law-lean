import AustrianLawLean.ABGB.VerjaehrungKurzeFristen

/-!
# Rechte und Pflichten der eingetragenen Partner (§§ 8, 9, 11, 12 EPG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026. EPG § 8 (`NOR40168273`), § 9 (`NOR40112710`), § 11
(`NOR40112712`), § 12 (`NOR40112713`). Der Name (§ 7 EPG, `NOR40112708`) steht in `ABGB.Name` (`epgNamen`).
Eine zum 1. Jänner 2027 oder später kundgemachte Fassung dieser Paragraphen gibt es im RIS nicht.

Zitate:
* **§ 8 Abs 2 EPG:** „Die eingetragenen Partner sind einander zur umfassenden partnerschaftlichen
  Lebensgemeinschaft und Vertrauensbeziehung, besonders zum gemeinsamen Wohnen, zur anständigen Begegnung und
  zum Beistand, verpflichtet.“
* **§ 8 Abs 3 Satz 2 EPG:** „Von einer einvernehmlichen Gestaltung kann ein eingetragener Partner abgehen, wenn
  dem nicht ein wichtiges Anliegen des anderen entgegensteht oder, auch wenn ein solches Anliegen vorliegt,
  persönliche Gründe des einen Partners als gewichtiger anzusehen sind.“
* **§ 9 Abs 2 EPG:** „Verlangt ein eingetragener Partner aus gerechtfertigten Gründen die Verlegung der
  gemeinsamen Wohnung, so hat der andere diesem Verlangen zu entsprechen, es sei denn, er habe gerechtfertigte
  Gründe von zumindest gleichem Gewicht, nicht mitzuziehen.“
* **§ 9 Abs 3 EPG:** „Ein eingetragener Partner kann vorübergehend gesondert Wohnung nehmen, solange ihm ein
  Zusammenleben mit dem anderen, besonders wegen körperlicher Bedrohung, unzumutbar oder dies aus wichtigen
  persönlichen Gründen gerechtfertigt ist.“
* **§ 11 Abs 1 EPG:** „Ein eingetragener Partner hat im Erwerb des anderen mitzuwirken, soweit dies zumutbar, es
  nach den Lebensverhältnissen beider üblich und nichts anderes vereinbart ist.“
* **§ 11 Abs 2 Satz 1 EPG:** „Für die Mitwirkung besteht ein Anspruch auf angemessene Abgeltung.“
* **§ 11 Abs 3 Satz 2 EPG:** „Der Anspruch auf Abgeltung verjährt in sechs Jahren vom Ende des Monats, in dem die
  Leistung erbracht worden ist.“
* **§ 2 1. COVID-19-JuBG** (`NOR40221458`): „Die Zeit vom Inkrafttreten dieses Bundesgesetzes bis zum Ablauf des 30. April 2020 wird in die Zeit,
  in der bei einem Gericht eine Klage oder ein Antrag zu erheben oder eine Erklärung abzugeben ist, nicht eingerechnet.“
* **§ 11 Abs 4 EPG:** „Die Abs. 2 und 3 berühren nicht vertragliche Ansprüche aus einem Mit- oder Zusammenwirken
  im Erwerb. Solche Ansprüche schließen einen Anspruch nach Abs. 2 aus; bei einem Dienstverhältnis bleibt dem
  eingetragenen Partner jedoch der Anspruch nach Abs. 2 gewahrt, soweit dieser die Ansprüche aus dem
  Dienstverhältnis übersteigt.“
* **§ 1495 Satz 2 ABGB** (`NOR40193085`): „Das gilt nicht für die Ansprüche eines Ehegatten oder eines eingetragenen Partners auf Abgeltung der
  Mitwirkung im Erwerb des anderen Teils, doch wird die Verjährung so lange gehemmt, als zwischen den Ehegatten oder eingetragenen Partnern ein
  gerichtliches Verfahren zur Entscheidung über einen Anspruch auf Abgeltung anhängig ist und gehörig fortgesetzt wird.“
* **§ 12 Abs 1 EPG:** „Die eingetragenen Partner haben nach ihren Kräften und gemäß der Gestaltung ihrer
  Lebensgemeinschaft zur Deckung der ihren Lebensverhältnissen angemessenen Bedürfnisse gemeinsam
  beizutragen.“
* **§ 12 Abs 2 EPG:** „Wer den gemeinsamen Haushalt führt, leistet dadurch den Beitrag nach Abs. 1; bei dem
  dadurch entstehenden Anspruch auf Unterhalt sind eigene Einkünfte angemessen zu berücksichtigen. Dies gilt
  nach der Aufhebung des gemeinsamen Haushalts zugunsten des bisher Unterhaltsberechtigten weiter, sofern nicht
  die Geltendmachung des Unterhaltsanspruchs, besonders wegen der Gründe, die zur Aufhebung des gemeinsamen
  Haushalts geführt haben, ein Missbrauch des Rechts wäre. Ein Unterhaltsanspruch steht einem eingetragenen
  Partner auch zu, soweit er seinen Beitrag nach Abs. 1 nicht zu leisten vermag.“
* **§ 12 Abs 3 Satz 2 EPG:** „Auf den Unterhaltsanspruch an sich kann im Vorhinein nicht verzichtet werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "EPG §8"`, `"EPG §9"`, `"EPG §11"`, `"EPG §12"` (Justiz). Zu § 8 nur **OGH RS0129043**
(2Ob220/12k), die aber den inzwischen aufgehobenen Abs 4 betrifft (Normenangabe: „EPG idF AdRÄG 2013 §8 Abs4“) und
hier nicht verwendet wird; zu §§ 9, 11, 12 keine Treffer.

## Befunde

* **Mitwirkung im Erwerb braucht drei Dinge (`mitwirkung_genau_dann`):** Die Pflicht besteht nur, soweit die
  Mitwirkung zumutbar und nach den Lebensverhältnissen beider üblich ist und nichts anderes vereinbart wurde.
* **Vertrag und Abgeltung (`abgeltung_mit_dienstverhaeltnis_summe`, `abgeltung_ohne_dienstverhaeltnis_vertrag`):**
  Besteht ein vertraglicher Anspruch, schließt er den gesetzlichen Abgeltungsanspruch aus. Bei einem
  Dienstverhältnis bleibt der Anspruch nur, soweit er die Ansprüche aus dem Dienstverhältnis übersteigt: Der
  Partner erhält dann in Summe nie weniger als die angemessene Abgeltung.
* **Verjährung (`verjaehrt_beispiel`, `abgeltung_bis_zum_letzten_tag`):** Die sechs Jahre laufen ab dem Ende des Monats der Leistung (Lesart für
  das Fristende: `Datum.plusJahre`, siehe Annahmen). Am letzten Tag ist die Klage rechtzeitig, am Tag danach verjährt; ein freier letzter Tag
  rückt auf den nächsten Werktag. Lief die Frist am 22. März 2020, kommen bis zu 40 Tage dazu. Die Frist läuft auch während der Partnerschaft (§ 1495 Satz 2 ABGB). Ist eine Hemmung oder Unterbrechung
  behauptet, ist das Ergebnis nach dem Ende `offen` (`abgeltung_mit_hemmung_nie_verjaehrt`).
* **Unterhalt in drei Gründen (`unterhaltsgruende_beispiele`):** Der laufende Unterhalt kommt aus der
  Haushaltsführung, setzt sich nach Aufhebung des Haushalts fort, wenn die Geltendmachung kein Rechtsmissbrauch
  ist, und steht auch dem zu, der seinen Beitrag nicht leisten kann. Ein Verzicht im Vorhinein ist unwirksam
  (`verzicht_im_vorhinein_unwirksam`); ob ein späterer Verzicht wirksam ist, regelt der Satz nicht.

**Annahmen:** (1) Geld in Cent. (2) Die Verjährung nach § 11 Abs 3 endet nach **Lesart** am Tag, der dem letzten
Tag des Monats der Leistung sechs Jahre später entspricht (Frist nach Jahren wie § 902 Abs 2 ABGB); das EPG
ordnet das nicht an, Rechtsprechung dazu wurde nicht gefunden. Randfall: Eine Leistung im Februar 2022 hat das
Monatsende am 28. 2. 2022; der Februar 2028 dauert bis zum 29. Ob die Frist am 28. (`verjaehrungsEnde`, Tag mit derselben Zahl) oder
am 29. endet, sagt das Gesetz nicht; eine Klage am 29. 2. 2028 ist darum `offen`. Ein letzter Tag an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag (Sonntag und Feiertag: § 903 Satz 3 ABGB,
`NOR12018627`, für Verjährungsfristen OGH RS0017550; auch Samstag: Art 5 EuFrÜb, `NOR12010626`), am Karfreitag ist es `offen`; zu § 11 EPG selbst
ist keine Entscheidung gefunden. Eine Klage wahrt die Frist nur, wenn sie gehörig fortgesetzt wird und Erfolg hat (§ 1497 ABGB, `NOR12019245`); das
Modell setzt das voraus. Eine Klage vor der Leistung passt nicht zu den Eingaben: `offen`; ebenso eine Leistung vor
dem 1. 1. 2010, dem Inkrafttreten des § 11 EPG (BGBl. I Nr. 135/2009). (3) Zumutbarkeit, Üblichkeit, gerechtfertigte
Gründe, Unzumutbarkeit des Zusammenlebens, Rechtsmissbrauch und Unvermögen sind Wertungen und daher Parameter.

## Nicht modelliert

* Die Höhe des laufenden Unterhalts („nach ihren Kräften“, „eigene Einkünfte angemessen“): das Gesetz gibt keine
  Formel vor. Der Geldunterhalt auf Verlangen (§ 12 Abs 3 Satz 1), die Rechtsprechung zur Bemessung, der Unterhalt
  gemeinsamer Kinder (Verweis des § 43 Abs 1 Z 27 auf die kindschaftsrechtlichen Bestimmungen).
* Die Unterlassungs- und Vorkehrungspflicht bei der Wohnung (§ 9 Abs 1), das gerichtliche Verfahren über Verlegung
  und gesonderte Wohnungnahme (§ 9 Abs 4), die gesetzliche Vertretungsmacht für Geschäfte des täglichen Lebens
  (§ 10), § 8 Abs 1 (gleiche persönliche Rechte), § 8 Abs 3 Satz 1, § 11 Abs 3 Satz 1 (Übertragbarkeit und
  Vererbung des Abgeltungsanspruchs).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9, 11, 12 EPG (Gestaltung, gesonderte Wohnung, Mitwirkung im Erwerb mit Abgeltung in Cent und Verjährung, Unterhalt während der Partnerschaft) | `mitwirkung_genau_dann`, `abgeltung_mit_dienstverhaeltnis_summe`, `abgeltung_ohne_dienstverhaeltnis_vertrag`, `verjaehrt_beispiel`, `unterhaltsgruende_beispiele`, `verzicht_im_vorhinein_unwirksam`

namespace AustrianLawLean.EPG.Pflichten

open Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender argKalender)
open AustrianLawLean.ABGB.VerjaehrungKurzeFristen (ende1486a verjaehrt1486a abgeltung1486a_bis_zum_letzten_tag abgeltung1486a_mit_hemmung_nie_verjaehrt)

/-! ## Gestaltung der Lebensgemeinschaft und Wohnen (§§ 8, 9) -/

/-- § 8 Abs 3 Satz 2 EPG: Darf ein Partner von der einvernehmlichen Gestaltung abgehen?
    `anliegenDesAnderen`: ein wichtiges Anliegen des anderen steht entgegen; `eigeneGruendeGewichtiger`:
    die persönlichen Gründe des Abgehenden sind als gewichtiger anzusehen (Wertung, Parameter). -/
def darfAbgehen (anliegenDesAnderen eigeneGruendeGewichtiger : Bool) : Bool :=
  !anliegenDesAnderen || eigeneGruendeGewichtiger

/-- Befund: Steht ein wichtiges Anliegen des anderen entgegen und sind die eigenen Gründe nicht
    gewichtiger, darf er nicht abgehen. -/
theorem abgehen_nicht_bei_gewichtigem_anliegen :
    darfAbgehen true false = false ∧ darfAbgehen true true = true ∧ darfAbgehen false false = true := by
  decide

/-- § 9 Abs 2 EPG: Muss der andere der Verlegung der gemeinsamen Wohnung zustimmen, also mitziehen?
    `verlangenGerechtfertigt`: Verlangen aus gerechtfertigten Gründen; `gegengruendeGleichesGewicht`: der
    andere hat gerechtfertigte Gründe von zumindest gleichem Gewicht, nicht mitzuziehen. -/
def mussMitziehen (verlangenGerechtfertigt gegengruendeGleichesGewicht : Bool) : Bool :=
  verlangenGerechtfertigt && !gegengruendeGleichesGewicht

/-- § 9 Abs 3 EPG: Darf ein Partner vorübergehend gesondert Wohnung nehmen? `zusammenlebenUnzumutbar`:
    das Zusammenleben ist ihm unzumutbar (besonders wegen körperlicher Bedrohung);
    `wichtigePersoenlicheGruende`: es ist aus wichtigen persönlichen Gründen gerechtfertigt. -/
def darfGesondertWohnen (zusammenlebenUnzumutbar wichtigePersoenlicheGruende : Bool) : Bool :=
  zusammenlebenUnzumutbar || wichtigePersoenlicheGruende

/-- Beispiele: jeder Ausgang kommt vor. -/
example :
    mussMitziehen true false = true ∧ mussMitziehen true true = false ∧ mussMitziehen false false = false ∧
    darfGesondertWohnen true false = true ∧ darfGesondertWohnen false true = true ∧
    darfGesondertWohnen false false = false := by
  decide

/-! ## Mitwirkung im Erwerb (§ 11) -/

/-- § 11 Abs 1 EPG: Besteht die Pflicht zur Mitwirkung im Erwerb des anderen? -/
def mussMitwirken (zumutbar ueblich nichtsAnderesVereinbart : Bool) : Bool :=
  zumutbar && ueblich && nichtsAnderesVereinbart

/-- Befund: Die Mitwirkungspflicht besteht genau dann, wenn alle drei Voraussetzungen vorliegen. -/
theorem mitwirkung_genau_dann (z u v : Bool) :
    mussMitwirken z u v = true ↔ (z = true ∧ u = true ∧ v = true) := by
  simp [mussMitwirken, Bool.and_eq_true, and_assoc]

/-- § 11 Abs 2 und 4 EPG: Der Abgeltungsanspruch in Cent. `angemessen`: die angemessene Abgeltung nach
    Art und Dauer der Leistungen (Abs 2, Wertung); `vertraglich`: Betrag, den ein vertraglicher Anspruch
    aus dem Mit- oder Zusammenwirken im Erwerb gewährt (`none`: kein Vertrag); `dienstverhaeltnis`: der
    vertragliche Anspruch beruht auf einem Dienstverhältnis. Ohne Vertrag: die angemessene Abgeltung. Mit
    Vertrag: ausgeschlossen, außer bei einem Dienstverhältnis, dort nur der Betrag, der die Ansprüche aus
    dem Dienstverhältnis übersteigt. -/
def abgeltung (angemessen : Nat) (vertraglich : Option Nat) (dienstverhaeltnis : Bool) : Nat :=
  match vertraglich with
  | none => angemessen
  | some v => if dienstverhaeltnis then angemessen - v else 0

/-- Befund: Bei einem Dienstverhältnis erhält der Partner aus Dienstverhältnis und Abgeltung zusammen nie
    weniger als die angemessene Abgeltung, und genau diese, soweit der vertragliche Anspruch sie nicht
    übersteigt. -/
theorem abgeltung_mit_dienstverhaeltnis_summe (a v : Nat) :
    a ≤ v + abgeltung a (some v) true ∧ (v ≤ a → v + abgeltung a (some v) true = a) := by
  simp only [abgeltung, ite_true]
  omega

/-- Befund: Ohne Dienstverhältnis schließt ein vertraglicher Anspruch den gesetzlichen aus, auch wenn er
    niedriger ist als die angemessene Abgeltung. -/
theorem abgeltung_ohne_dienstverhaeltnis_vertrag (a v : Nat) : abgeltung a (some v) false = 0 := by
  simp [abgeltung]

/-- Beispiel in Cent: Angemessen sind 600,00 Euro; aus dem Dienstverhältnis stehen 250,00 Euro zu, es
    bleiben 350,00 Euro; liegt das Gehalt über der angemessenen Abgeltung (700,00 Euro), bleibt nichts; ohne
    Vertrag sind es 600,00 Euro; ein Werkvertrag über 250,00 Euro schließt den Anspruch aus. -/
example :
    abgeltung 60000 (some 25000) true = 35000 ∧ abgeltung 60000 (some 70000) true = 0 ∧
    abgeltung 60000 none false = 60000 ∧ abgeltung 60000 (some 25000) false = 0 := by
  decide

/-- § 11 Abs 3 Satz 2 EPG (Lesart für das Fristende, siehe Annahmen): Letzter Tag der Verjährungsfrist von
    sechs Jahren vom Ende des Monats, in dem die Leistung erbracht wurde. Gerechnet wie § 1486a ABGB, der für Ehegatten denselben Wortlaut hat. -/
def verjaehrungsEnde (leistung : Datum) : Datum :=
  ende1486a leistung

/-- § 11 Abs 3 Satz 2 EPG: Ist der Abgeltungsanspruch verjährt, wenn am Tag `klage` geklagt wird? Am letzten Tag `nein`; ein freier letzter Tag
    rückt auf den nächsten Werktag. Ist eine Hemmung oder Unterbrechung behauptet, ist es nach dem Ende `offen`; ebenso, wenn die Klage vor der
    Leistung liegt oder die Leistung vor dem 1. 1. 2010 (§ 11 EPG galt noch nicht). -/
def verjaehrt (k : Fristkalender) (leistung klage : Datum) (hemmungBehauptet : Bool) : Wertung :=
  if Datum.lt leistung ⟨2010, 1, 1⟩ then .offen else verjaehrt1486a k leistung klage hemmungBehauptet

/-- **Befund (§ 11 Abs 3 EPG):** Bis zum letzten Tag der sechs Jahre ist der Anspruch für eine Leistung ab 2010 nicht verjährt, für jeden Kalender. -/
theorem abgeltung_bis_zum_letzten_tag (k : Fristkalender) (leistung klage : Datum) (h : Bool) (hn : Datum.lt klage leistung = false)
    (hg : Datum.lt leistung ⟨2010, 1, 1⟩ = false) (hz : Datum.le klage (verjaehrungsEnde leistung) = true) :
    verjaehrt k leistung klage h = .nein := by
  have hj : 2000 ≤ leistung.jahr := by
    simp only [Datum.lt, Bool.or_eq_false_iff, decide_eq_false_iff_not] at hg
    omega
  simp only [verjaehrt, hg, Bool.false_eq_true, ite_false]
  exact abgeltung1486a_bis_zum_letzten_tag k leistung klage h hn hj hz

/-- Ist eine Hemmung oder Unterbrechung behauptet, ist der Anspruch im Modell nie sicher verjährt. -/
theorem abgeltung_mit_hemmung_nie_verjaehrt (k : Fristkalender) (leistung klage : Datum) : verjaehrt k leistung klage true ≠ .ja := by
  unfold verjaehrt
  split
  · simp
  · exact abgeltung1486a_mit_hemmung_nie_verjaehrt k leistung klage

/-- Beispiele. Leistung am 10. 3. 2022: Fristbeginn 31. 3. 2022, Ende am Freitag, 31. 3. 2028; an diesem Tag nicht verjährt, am 1. 4. verjährt, bei
    behaupteter Hemmung `offen`. Leistung im Dezember 2022, Ende am Sonntag, 31. 12. 2028: am Dienstag, 2. 1. 2029, nicht verjährt (Neujahr ist frei),
    am 3. 1. verjährt. Leistung im Februar 2026, Ende am Samstag, 28. 2. 2032: am Montag, 1. 3., nicht verjährt, am 2. 3. verjährt. Klage am Tag vor
    der Leistung: `offen`. Leistung im Februar 2022: Klage am Dienstag, 29. 2. 2028, `offen`, am 1. 3. verjährt. Leistung im März 2045, Ende am Karfreitag,
    31. 3. 2051: am Dienstag nach Ostern `offen`. Leistung im Mai 2014, rechnerisches Ende 31. 5. 2020: 40 Tage länger (§ 2 1. COVID-19-JuBG), am 10. 7.
    2020 nicht verjährt, am 11. 7. verjährt. Leistung am 31. 12. 2009 `offen`, am 1. 1. 2010 Ende am Sonntag, 31. 1. 2016, am 2. 2. verjährt. -/
theorem verjaehrt_beispiel :
    verjaehrungsEnde ⟨2022, 3, 10⟩ = ⟨2028, 3, 31⟩ ∧ verjaehrungsEnde ⟨2024, 2, 10⟩ = ⟨2030, 2, 28⟩ ∧
    verjaehrt (argKalender .offen) ⟨2022, 3, 10⟩ ⟨2028, 3, 31⟩ false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2022, 3, 10⟩ ⟨2028, 4, 1⟩ false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2022, 3, 10⟩ ⟨2028, 4, 1⟩ true = .offen ∧
    verjaehrt (argKalender .offen) ⟨2022, 12, 5⟩ ⟨2029, 1, 2⟩ false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2022, 12, 5⟩ ⟨2029, 1, 3⟩ false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2026, 2, 10⟩ ⟨2032, 3, 1⟩ false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2026, 2, 10⟩ ⟨2032, 3, 2⟩ false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2022, 3, 10⟩ ⟨2022, 3, 9⟩ false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2022, 3, 10⟩ ⟨2022, 3, 10⟩ false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2022, 2, 10⟩ ⟨2028, 2, 29⟩ false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2022, 2, 10⟩ ⟨2028, 3, 1⟩ false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2045, 3, 10⟩ ⟨2051, 4, 4⟩ false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2014, 5, 10⟩ ⟨2020, 7, 10⟩ false = .nein ∧
    verjaehrt (argKalender .offen) ⟨2014, 5, 10⟩ ⟨2020, 7, 11⟩ false = .ja ∧
    verjaehrt (argKalender .offen) ⟨2009, 12, 31⟩ ⟨2016, 2, 2⟩ false = .offen ∧
    verjaehrt (argKalender .offen) ⟨2010, 1, 1⟩ ⟨2016, 2, 2⟩ false = .ja := by
  decide +kernel

/-! ## Laufender Unterhalt (§ 12) -/

/-- Der Grund eines laufenden Unterhaltsanspruchs nach § 12 Abs 2 EPG. -/
inductive Unterhaltsgrund where
  /-- Der Berechtigte führt den gemeinsamen Haushalt (Abs 2 Satz 1). -/
  | haushaltsfuehrung
  /-- Der bisher Unterhaltsberechtigte behält den Anspruch nach Aufhebung des Haushalts (Abs 2 Satz 2). -/
  | nachAufhebungDesHaushalts
  /-- Der Berechtigte kann seinen Beitrag nach Abs 1 nicht leisten (Abs 2 Satz 3). -/
  | unvermoegen
  deriving DecidableEq, Repr

/-- § 12 Abs 2 EPG: Die Gründe, aus denen ein Unterhaltsanspruch besteht. `fuehrtHaushalt`: der Partner führt
    (bzw. führte bis zur Aufhebung) den gemeinsamen Haushalt; `haushaltAufgehoben`: der gemeinsame Haushalt
    ist aufgehoben; `rechtsmissbrauch`: die Geltendmachung wäre ein Missbrauch des Rechts;
    `beitragNichtMoeglich`: er vermag seinen Beitrag nach Abs 1 nicht zu leisten. Die Höhe regelt das Gesetz
    nicht (Nicht modelliert). -/
def unterhaltsgruende (fuehrtHaushalt haushaltAufgehoben rechtsmissbrauch beitragNichtMoeglich : Bool) :
    List Unterhaltsgrund :=
  (if fuehrtHaushalt && !haushaltAufgehoben then [Unterhaltsgrund.haushaltsfuehrung] else []) ++
  (if fuehrtHaushalt && haushaltAufgehoben && !rechtsmissbrauch then
    [Unterhaltsgrund.nachAufhebungDesHaushalts] else []) ++
  (if beitragNichtMoeglich then [Unterhaltsgrund.unvermoegen] else [])

/-- Beispiele: jeder Grund kommt vor; bei Rechtsmissbrauch nach Aufhebung des Haushalts bleibt kein Grund;
    wer den Haushalt führt und seinen Beitrag nicht leisten kann, hat zwei Gründe. -/
theorem unterhaltsgruende_beispiele :
    unterhaltsgruende true false false false = [.haushaltsfuehrung] ∧
    unterhaltsgruende true true false false = [.nachAufhebungDesHaushalts] ∧
    unterhaltsgruende true true true false = [] ∧
    unterhaltsgruende false false false true = [.unvermoegen] ∧
    unterhaltsgruende true false false true = [.haushaltsfuehrung, .unvermoegen] := by
  decide

/-- Befund: Wer den Haushalt nie geführt hat und seinen Beitrag leisten kann, hat keinen Anspruch aus § 12
    Abs 2 (ausgewiesen: entfaltet `unterhaltsgruende`). -/
theorem ohne_haushalt_und_ohne_unvermoegen_kein_grund (a r : Bool) :
    unterhaltsgruende false a r false = [] := by
  simp [unterhaltsgruende]

/-- § 12 Abs 3 Satz 2 EPG: Auf den Unterhaltsanspruch an sich kann im Vorhinein nicht verzichtet werden.
    `some false`: der Verzicht im Vorhinein ist unwirksam; `none`: der Satz regelt den Fall nicht. -/
def verzichtWirksam (imVorhinein : Bool) : Option Bool :=
  if imVorhinein then some false else none

/-- Befund: Ein Verzicht im Vorhinein ist unwirksam; für den späteren Verzicht sagt der Satz nichts
    (ausgewiesen: entfaltet `verzichtWirksam`). -/
theorem verzicht_im_vorhinein_unwirksam :
    verzichtWirksam true = some false ∧ verzichtWirksam false = none := by
  decide

end AustrianLawLean.EPG.Pflichten
