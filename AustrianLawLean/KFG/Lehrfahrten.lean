import AustrianLawLean.FSG.Mindestalter6

/-!
# Lehrfahrten von Lehrlingen zum Berufskraftfahrer (§ 122a KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 122a (`NOR40213201`).

* **Lehrlinge zum Berufskraftfahrer** dürfen ab dem 17. Geburtstag auf der Straße fahren, wenn sie die Theorieprüfung bestanden haben und eine Bewilligung (Lernfahrausweis) mithaben.
* **Immer mit Ausbildner:** ein Fahrlehrer oder ein Berufskraftfahrer mit eigener Bewilligung der Behörde.
* **Fahrzeug:** während der Grundausbildung nur ein Schulfahrzeug, danach auch ein Lkw des Betriebs. Vorne und hinten stehen „L“ und „Lehrfahrt“.
* **Alkohol:** höchstens 0,1 Promille, für beide.
* **Beginn:** Das KFG lässt die Theorie ab 16 zu, das Führerscheingesetz aber erst ab 16½. Es gilt die spätere Grenze.
* **L17 daneben:** Für das Auto kann auch ein Lehrling L17 wählen. Dann beginnt die Ausbildung in der Fahrschule samt Fahrten schon mit 15½ (§ 19 FSG, `FSG.Mindestalter6`).
* **Seit wann:** Die Fassung gilt seit 7. März 2019, davor ohne wesentlichen Unterschied (Vergleich mit dem 6. März 2019). § 6 Abs 5 FSG rechnet das Modell ab 1. März 2017.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): `KFG 1967 §122a` bei VwGH, OGH und VfGH keine Treffer.

## Zweifel

* **Welche Tafel:** Statt „Übungsfahrt“ ist das Wort „Lehrfahrt“ zu verwenden. Ob auch die Tafel für L17 genügt, die § 122 Abs 7 wahlweise erlaubt, ist offen.
* **Fahrstunden ab 17:** § 6 Abs 5 Z 1 FSG lässt „die Ausbildung“ ab 16½ beginnen, ohne Theorie und Praxis zu trennen. Dass es damit die 17 Jahre für die Praxis in Abs 7 verdrängt, sagt es nicht. Das Modell wendet beide Grenzen an.
* **Veraltete Verweise:** Abs 4 nennt § 110 Abs 1 lit a, die es seit 2013 nicht mehr gibt (Fehlerseite `kfg-122a-abs-4-verweis-110-abs-1-lit-a`). Abs 2 nennt die Fahrlehrerberechtigung „(§ 117)“, die seit 2024 in § 116 steht. Das Modell nimmt § 116.

## Nicht modelliert

* @nicht-modelliert 10011384/p122a/abs1/s1/satz1: Befristungen und Auflagen nach § 5 Abs 5 FSG.
* @nicht-modelliert 10011384/p122a/abs2/satz3: Wann ein Berufskraftfahrer „besonders geeignet“ ist.
* @nicht-modelliert 10011384/p122a/abs8: Anwendung auf Lehrlinge bei Behörden nach § 120.
* @nicht-modelliert 10011384/p122a/abs9/satz1: Verordnung.
* @nicht-modelliert 10011384/p122a/abs9/lita: Inhalt der Verordnung.
* @nicht-modelliert 10011384/p122a/abs9/litb: Inhalt der Verordnung.
* @nicht-modelliert 10011384/p122a/abs9/litc: Inhalt der Verordnung.
* @nicht-modelliert 10011384/p122a/abs9/s1: Schluss der Verordnungsermächtigung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 122a KFG: Lehrfahrten für Lehrlinge zum Berufskraftfahrer (ab 17, Theorieprüfung, Ausbildner, Fahrzeug, Tafel) | `lehrfahrt_ab_siebzehn`, `lehrfahrt_ausbildner`, `lehrfahrt_fahrzeug`

namespace AustrianLawLean.KFG.Lehrfahrten

open Grundlagen.Wertung (Wertung)
open Grundlagen (Datum)
open StVO.Alkohol (Messung uebersteigt)

/-- Ein Lehrling. -/
structure Lehrling where
  /-- Er steht in einem Lehrverhältnis zur Ausbildung als Berufskraftfahrer. -/
  lehrverhaeltnis : Bool
  geburt : Datum
  /-- Geistig und körperlich reif. -/
  reif : Wertung
  /-- Gesundheitlich geeignet nach § 8 FSG. -/
  gesund : Wertung
  theoriepruefungBestanden : Bool
  /-- Es liegt ein Grund vor, aus dem ein Führerschein entzogen oder eingeschränkt würde (§ 24 FSG). -/
  entzugsgrund : Bool
  deriving DecidableEq, Repr

/-- § 122a Abs 1: Hat er am `tag` Anspruch auf die Bewilligung für Lehrfahrten? Fällt später etwas weg, ist sie zu entziehen oder einzuschränken.
    * @key 10011384/p122a/abs1/satz1
    * @key 10011384/p122a/abs1/z1
    * @key 10011384/p122a/abs1/z2/satz1
    * @key 10011384/p122a/abs1/z2/lita
    * @key 10011384/p122a/abs1/z2/litb
    * @key 10011384/p122a/abs1/z2/litc
    * @key 10011384/p122a/abs1/s1/satz3 -/
def bewilligungZusteht (l : Lehrling) (tag : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (l.lehrverhaeltnis && FSG.Mindestalter6.lehrfahrtAlterErfuellt l.geburt tag && l.theoriepruefungBestanden && !l.entzugsgrund))
    (Wertung.und l.reif l.gesund)

/-- § 122a Abs 7 mit § 6 Abs 5 Z 1 FSG: Darf die Ausbildung für Lehrfahrten in der Klasse B oder C am `tag` beginnen? L17 ist ein eigener Weg und hier nicht gemeint. Das KFG verlangt für die Theorie 16 und für die Praxis 17 Jahre, das FSG für beides mindestens 16½. Beide Grenzen gelten.
    * @key 10011384/p122a/abs7 -/
def ausbildungDarfBeginnen (praktisch : Bool) (geburt tag : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (Datum.vollendetAmAnfang geburt tag (if praktisch then 17 else 16))) (FSG.Mindestalter6.ausbildungAlterErfuellt geburt tag .B {} true)

/-- Wer mitfährt. -/
structure Ausbildner where
  fahrlehrer : Bool
  /-- Er hat eine schriftliche Bewilligung der Behörde als Ausbildner. -/
  bewilligung : Bool
  /-- Seine Lenkberechtigung ist entzogen. Dann erlischt die Bewilligung. -/
  fuehrerscheinEntzogen : Bool
  deriving DecidableEq, Repr

/-- § 122a Abs 2 Satz 1 und 2, Abs 3 Satz 4: Darf er den Lehrling begleiten? Eine Berechtigung als Fahrlehrer gilt hier als aufrecht.
    * @key 10011384/p122a/abs2/satz1
    * @key 10011384/p122a/abs2/satz2
    * @key 10011384/p122a/abs3/satz1
    * @key 10011384/p122a/abs3/satz4 -/
def darfBegleiten (a : Ausbildner) : Bool := (a.fahrlehrer || a.bewilligung) && !a.fuehrerscheinEntzogen

/-- § 122a Abs 3 Satz 3: Muss die Behörde die Bewilligung des Ausbildners entziehen oder einschränken? Auch dann, wenn er wegen eines Delikts nach § 7 Abs 3 FSG rechtskräftig bestraft wurde.
    * @key 10011384/p122a/abs3/satz3 -/
def ausbildnerbewilligungWeg (voraussetzungFehlt bestraftNachP7 : Bool) : Bool := voraussetzungFehlt || bestraftNachP7

/-- § 122a Abs 5 Satz 1 und 2: Ist das Fahrzeug erlaubt? Vor dem Ende der Grundausbildung nur ein Schulfahrzeug. Danach auch der eigene Lkw des Betriebs, wenn die Ausbildungseinrichtung die Grundkenntnisse bestätigt.
    * @key 10011384/p122a/abs5/satz1
    * @key 10011384/p122a/abs5/satz2 -/
def fahrzeugErlaubt (schulfahrzeug grundausbildungFertig bestaetigt : Bool) : Bool := schulfahrzeug || (grundausbildungFertig && bestaetigt)

/-- Welche Tafel vorne und hinten am Fahrzeug ist. -/
inductive Tafel where
  /-- »L« und dazu »Lehrfahrt«. -/
  | lUndLehrfahrt
  | lUndUebungsfahrt
  /-- Die Tafel für Ausbildungsfahrten (L17). Ob sie auch hier genügt, ist offen (siehe Zweifel). -/
  | ausbildungsfahrt
  | keine
  deriving DecidableEq, Repr

/-- § 122a Abs 5 Satz 3: Ist das Fahrzeug richtig gekennzeichnet?
    * @key 10011384/p122a/abs5/satz3 -/
def tafelRichtig (t : Tafel) : Wertung :=
  match t with
  | .lUndLehrfahrt => .ja
  | .ausbildungsfahrt => .offen
  | .lUndUebungsfahrt | .keine => .nein

/-- § 122a Abs 1 letzter Teil, Abs 3 Satz 2 und Abs 5 Satz 4: Dürfen die beiden so losfahren? Fahrzeug und Tafel passen, Lernfahrausweis und, wenn nötig, die Bewilligung des Ausbildners sind mit, und beide haben höchstens 0,1 Promille (für den Lehrling § 6 Abs 3 FSG).
    * @key 10011384/p122a/abs1/s1/satz2
    * @key 10011384/p122a/abs3/satz2
    * @key 10011384/p122a/abs5/satz4 -/
def losfahrenErlaubt (lernfahrausweisMit : Bool) (a : Ausbildner) (bewilligungMit : Bool) (lehrling ausbildner : Messung) (fahrzeugPasst : Bool) (tafel : Tafel) : Wertung :=
  Wertung.und (Wertung.ofBool (fahrzeugPasst && lernfahrausweisMit && darfBegleiten a && (a.fahrlehrer || bewilligungMit) && !uebersteigt lehrling .nullKommaEins && !uebersteigt ausbildner .nullKommaEins)) (tafelRichtig tafel)

/-- Wo die Grundausbildung stattfindet. -/
inductive Ort where
  | fahrschule
  /-- Im Betrieb, der von der Behörde dazu ermächtigt ist. `eigenerLehrling`: Der Lehrling gehört zum Betrieb. -/
  | ermaechtigterBetrieb (eigenerLehrling : Bool)
  | andererBetrieb
  deriving DecidableEq, Repr

/-- § 122a Abs 4: Dürfen Theorie und praktische Grundausbildung dort stattfinden?
    * @key 10011384/p122a/abs4/satz1
    * @key 10011384/p122a/abs4/satz2 -/
def grundausbildungErlaubt (o : Ort) : Bool :=
  match o with
  | .fahrschule => true
  | .ermaechtigterBetrieb e => e
  | .andererBetrieb => false

/-! ### Sätze -/

/-- Beispiel: Lehrling, geboren am 20. März 2010, Theorieprüfung bestanden. -/
def lehrling : Lehrling := ⟨true, ⟨2010, 3, 20⟩, .ja, .ja, true, false⟩

/-- **Lehrfahrten** gibt es ab dem 17. Geburtstag, mit bestandener Theorieprüfung und nur im Lehrverhältnis. -/
theorem lehrfahrt_ab_siebzehn :
    bewilligungZusteht lehrling ⟨2027, 3, 19⟩ = .nein ∧ bewilligungZusteht lehrling ⟨2027, 3, 20⟩ = .ja ∧ bewilligungZusteht { lehrling with theoriepruefungBestanden := false } ⟨2027, 3, 20⟩ = .nein ∧
    bewilligungZusteht { lehrling with lehrverhaeltnis := false } ⟨2027, 3, 20⟩ = .nein ∧ bewilligungZusteht { lehrling with entzugsgrund := true } ⟨2027, 3, 20⟩ = .nein ∧ bewilligungZusteht { lehrling with reif := .offen } ⟨2027, 3, 20⟩ = .offen ∧
    bewilligungZusteht { lehrling with gesund := .nein } ⟨2027, 3, 20⟩ = .nein := by decide

/-- **Beginn der Ausbildung:** Theorie ab 16½, Praxis ab 17. Die 16 Jahre aus dem KFG allein genügen nicht. -/
theorem lehrling_ausbildung_beginn :
    ausbildungDarfBeginnen false ⟨2010, 3, 20⟩ ⟨2026, 3, 20⟩ = .nein ∧ ausbildungDarfBeginnen false ⟨2010, 3, 20⟩ ⟨2026, 9, 19⟩ = .nein ∧ ausbildungDarfBeginnen false ⟨2010, 3, 20⟩ ⟨2026, 9, 20⟩ = .ja ∧
    ausbildungDarfBeginnen true ⟨2010, 3, 20⟩ ⟨2026, 9, 20⟩ = .nein ∧ ausbildungDarfBeginnen true ⟨2010, 3, 20⟩ ⟨2027, 3, 19⟩ = .nein ∧ ausbildungDarfBeginnen true ⟨2010, 3, 20⟩ ⟨2027, 3, 20⟩ = .ja := by decide

/-- **Ausbildner:** Fahrlehrer oder Berufskraftfahrer mit Bewilligung, nie ohne Führerschein. -/
theorem lehrfahrt_ausbildner :
    darfBegleiten ⟨true, false, false⟩ = true ∧ darfBegleiten ⟨false, true, false⟩ = true ∧ darfBegleiten ⟨false, false, false⟩ = false ∧ darfBegleiten ⟨false, true, true⟩ = false ∧
    ausbildnerbewilligungWeg false true = true ∧ ausbildnerbewilligungWeg true false = true ∧ ausbildnerbewilligungWeg false false = false := by decide

/-- **Fahrzeug:** zuerst nur Schulfahrzeuge, danach auch andere, wenn die Grundkenntnisse bestätigt sind. -/
theorem lehrfahrt_fahrzeug :
    fahrzeugErlaubt true false false = true ∧ fahrzeugErlaubt false true true = true ∧ fahrzeugErlaubt false true false = false ∧ fahrzeugErlaubt false false true = false ∧
    tafelRichtig .lUndLehrfahrt = .ja ∧ tafelRichtig .lUndUebungsfahrt = .nein ∧ tafelRichtig .keine = .nein ∧ tafelRichtig .ausbildungsfahrt = .offen := by decide

/-- **Losfahren:** Papiere mit, beide höchstens 0,1 Promille. -/
theorem lehrfahrt_losfahren :
    losfahrenErlaubt true ⟨false, true, false⟩ true (.blut 10) (.atemluft 5) true .lUndLehrfahrt = .ja ∧ losfahrenErlaubt true ⟨false, true, false⟩ false (.blut 0) (.blut 0) true .lUndLehrfahrt = .nein ∧ losfahrenErlaubt true ⟨true, false, false⟩ false (.blut 0) (.blut 0) true .lUndLehrfahrt = .ja ∧
    losfahrenErlaubt false ⟨true, false, false⟩ true (.blut 0) (.blut 0) true .lUndLehrfahrt = .nein ∧ losfahrenErlaubt true ⟨true, false, false⟩ true (.blut 11) (.blut 0) true .lUndLehrfahrt = .nein ∧ losfahrenErlaubt true ⟨true, false, false⟩ true (.blut 0) (.blut 11) true .lUndLehrfahrt = .nein ∧
    losfahrenErlaubt true ⟨false, false, false⟩ true (.blut 0) (.blut 0) true .lUndLehrfahrt = .nein ∧
    losfahrenErlaubt true ⟨true, false, false⟩ true (.blut 0) (.blut 0) false .lUndLehrfahrt = .nein ∧ losfahrenErlaubt true ⟨true, false, false⟩ true (.blut 0) (.blut 0) true .keine = .nein ∧ losfahrenErlaubt true ⟨true, false, false⟩ true (.blut 0) (.blut 0) true .ausbildungsfahrt = .offen := by decide

/-- **Grundausbildung:** in der Fahrschule oder im eigenen Betrieb mit Ermächtigung. -/
theorem lehrling_grundausbildung :
    grundausbildungErlaubt .fahrschule = true ∧ grundausbildungErlaubt (.ermaechtigterBetrieb true) = true ∧ grundausbildungErlaubt (.ermaechtigterBetrieb false) = false ∧ grundausbildungErlaubt .andererBetrieb = false := by decide

end AustrianLawLean.KFG.Lehrfahrten
