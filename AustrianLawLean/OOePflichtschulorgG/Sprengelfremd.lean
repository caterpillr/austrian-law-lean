import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Oö. Pflichtschulorganisationsgesetz 1992: sprengelfremder Schulbesuch (§ 47)

Keine Rechtsauskunft. Siehe README.

Fassung: § 47 (`LOO40019167`), Gesetzesnummer `10000353`.

Wortlaut aus dem RIS (Landesrecht Oberösterreich), Fassung `LOO40019167`, in Kraft seit 1. Jänner 2019, Stand der Abfrage
30. Dezember 2026. Frühere Fassungen sind nicht modelliert: Die Funktionen mit einem Stichtag geben davor `none`.

§ 47 Abs 1 lässt den Besuch „nur auf Grund einer spätestens zwei Monate vor dem beabsichtigten sprengelfremden Schulbesuch bei der
Bildungsdirektion zu beantragenden Bewilligung zulässig“ sein; Abs 2 lässt sie innerhalb einer Gemeinde entfallen; Abs 4 sagt, wann sie
„zu versagen“ ist, Abs 5, wann sie „versagt werden“ kann; Abs 6 gibt der Behörde zwei Monate.

## Lesarten (nicht im Wortlaut entschieden)

* **Bewilligung nötig (`bewilligungNoetig`).** Abs 1 nennt drei Ausnahmen: öffentliche Berufsschule, gültige Einigung der
  Gemeinden, Anwendung der Abs 2 und 3. Dazu kommen Abs 8 (Kinder aus anderen Bundesländern und vom Schulbesuch
  Ausgeschlossene: Abs 1 bis 6 gelten nicht). Wo Abs 2 anzuwenden ist und die Zustimmungen fehlen, entscheidet nach Abs 3 die
  Bildungsdirektion über Antrag; das zählt als Bewilligung (Abs 4 nennt ‚die Bewilligung nach Abs. 1 bzw. 3‘). Ob eine zwar
  erteilte, aber nicht bis zwei Monate vor dem Beginn mitgeteilte Zustimmung die Bildungsdirektion zuständig macht, sagt
  Abs 3 für den Antrag, nicht für die Bewilligungsfreiheit; das Modell folgt Abs 2.
* **Rückwärtsfrist.** Für den Antrag zählt das Modell nach `Fristfunktion.rueckwaertsBehoerde`: Ist der Tag zwei Monate vor dem
  Beginn ein Samstag, Sonntag oder Feiertag, ist die Antwort zwischen dem vorangehenden Werktag und diesem Tag `offen`; der
  nächste Werktag ist keine Lesart. Beginnt der Schulbesuch am letzten Tag eines Monats, ist auch zwischen gleicher Tageszahl
  und Monatsende `offen`.
* **Frühjahr 2020.** Fällt der berechnete Tag zwischen 22. März und 30. April 2020, ist eine Verspätung `offen`.
* **Abs 6.** Die zwei Monate zählen nach § 32 Abs 2 AVG vom späteren Tag aus Antragstag und drei Monaten vor dem
  Schulbesuch. Ob ein Ende an einem freien Tag auch für die Frist der Behörde rückt (§ 33 Abs 2 AVG), lässt das Modell offen
  (`GrundverkehrFrist.behoerdenfrist`).
* **Abs 6 am Monatsletzten.** Beginnt der Schulbesuch am letzten Tag eines Monats, werden beide Tage ‚drei Monate vor‘ gerechnet
  (gleiche Tageszahl und Monatsende); gehen die Ergebnisse auseinander, ist die Antwort `offen`.
* **Abs 5 Z 2 bei überwiegenden Vorteilen.** Überwiegen die Vorteile, ist Z 2 kein Versagungsgrund (VwGH 92/10/0362,
  übernommen in 2002/10/0149).

## Geltungsbeginn

§ 47 gilt in dieser Fassung seit 1. Jänner 2019 (Art. XI Abs 1 Z 4 der Novelle LGBl.Nr. 64/2018). Für anhängige Verfahren ordnen
die Übergangsbestimmungen früherer Novellen die alte Rechtslage an; vor dem 1. Jänner 2019 geben die Funktionen `none`.

## Rechtsprechung

* VwGH 10. September 2026, Ro 2023/10/0004 (ECLI:AT:VWGH:2026:RO2023100004.J02): Im Verfahren nach Abs 3 sind »sämtliche
  Versagungsgründe des § 47 Abs. 4 und Abs. 5 Oö. POG 1992 anzuwenden«. Das Modell wendet sie in jedem Verfahren vor der
  Bildungsdirektion an.
* VwGH 28. Juni 2004, 2002/10/0149 (ECLI:AT:VWGH:2004:2002100149.X02): Ergibt die Abwägung, »daß die Vorteile für den Schüler
  die bei der Sprengelfestsetzung zu berücksichtigenden Interessen überwiegen, darf die Bewilligung nicht versagt werden«.

## Befunde

* **Wer einen Versagungsgrund nach Abs 4 erfüllt, bekommt keine Bewilligung**, auch wenn die Vorteile überwiegen
  (`abs4_geht_vor`, ausgewiesen: folgt unmittelbar aus der Definition).
* **Ein Schulwechsel mitten im Schuljahr** wird nur bei berücksichtigungswürdigen Umständen oder zum Besuch der nächstgelegenen
  Vorschulstufe nicht nach Z 3 versagt.
* **Für Berufsschulen und für Schülerinnen und Schüler aus anderen Bundesländern gilt Abs 1 bis 6 nicht so:** Es braucht die
  Zustimmung des Schulerhalters (Abs 7 und 8).

## Nicht modelliert

* Abs 2 Satz 2: Abs 4 Z 2 und 3 und Abs 5 Z 1 binden die Schulleitungen bei ihrer Zustimmung; `bewilligungsfreiNachAbs2` nimmt
  die Zustimmung als Tatsache.
* Praxisschulen sind vom Gesetz ausgenommen (§ 1 Abs 2).

* Abs 3b (Informationspflicht des Schulerhalters ohne Zahl), die Anhörung der Bildungsdirektion in Abs 7, das Verfahren.
* Die Folge eines verspäteten Antrags: Der Text nennt keine. `antragRechtzeitig` sagt nur, ob die Frist gewahrt ist.
* Der Gastschulbeitrag (§ 53 Abs 3 und 5).
-/

/-! ## Stellen ohne Modell

@nicht-modelliert 10000353/p47@LOO40019167/abs3b: Aufnahmeantrag beim Schulerhalter und dessen Information „so rechtzeitig“:
keine Frist in Zahlen; Folge: die Module sagen nicht, ob der Schulerhalter rechtzeitig informiert hat.
-/

-- Modultabelle: § 47 Oö. POG 1992: sprengelfremder Schulbesuch, Antragsfrist, Versagungsgründe, Entscheidungsfrist | `ooe_bewilligung_ausnahmen`, `vorteile_ueberwiegen_kein_ermessen`

namespace AustrianLawLean.OOePflichtschulorgG.Sprengelfremd

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Fassung `LOO40019167`. -/
def giltAb : Datum := ⟨2019, 1, 1⟩

/-- Die frühesten und spätesten Lesarten von „`n` Monate vor `d`“. -/
def monateVor (d : Datum) (n : Nat) : Datum × Datum :=
  let i := d.jahr * 12 + d.monat - 1 - n
  let j := i / 12
  let m := i % 12 + 1
  let frueh : Datum := ⟨j, m, min d.tag (Datum.tageImMonat j m)⟩
  (frueh, if d.tag = Datum.tageImMonat d.jahr d.monat then ⟨j, m, Datum.tageImMonat j m⟩ else frueh)

/-- Abs 1 (Antrag) und Abs 3 Satz 1 (Mitteilung der Schulleitung): Liegt der Tag `tag` zwei Monate vor dem Beginn oder früher?
    Für den Antrag nach Abs 3 selbst nennt der Text keine Frist.
    @key 10000353/p47@LOO40019167/abs3 -/
def antragRechtzeitig (stichtag beginn tag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAb ∨ beginn.jahr < 2019 ∨ tag.jahr < 2000 then none
  else
    let (f, s) := monateVor beginn 2
    let r := fun d : Datum => Fristende.Fristfunktion.rueckwaertsBehoerde.ende (Fristende.argKalender .offen) d.toTag
    let lo := (r f).frueh
    let hi := (r s).spaet
    some <|
      if tag.toTag ≤ lo then .ja
      else if tag.toTag ≤ hi then .offen
      else if GrundverkehrFrist.beruehrt2020 f s then .offen
      else .nein

/-- Abs 7 und 8: Fälle, in denen die Zustimmung des Schulerhalters nötig ist und Abs 1 bis 6 nicht so gelten. -/
inductive Sonderfall where
  | berufsschule
  | anderesBundesland
  | ausgeschlossen
  | keiner
deriving DecidableEq, Repr

/-- Die Voraussetzungen des Abs 2 (Besuch ohne Bewilligung). `gleicheGemeindeOhneUeberschreitung` ist zugleich, ob die
    Abs 2 und 3 anzuwenden sind. -/
structure Abs2 where
  gleicheGemeindeOhneUeberschreitung : Bool
  schriftlichesGesuch : Bool
  aufnehmendeLeitungStimmtZu : Bool
  zustaendigeLeitungStimmtZu : Bool

/-- Abs 2: Ist der Besuch nach dieser Regel ohne Bewilligung möglich (Gesuch bei der aufnehmenden Schule, beide
    Schulleitungen stimmen zu, beide Schulen in derselben Gemeinde, Sprengel nicht darüber hinaus)? `false` sagt nur, dass
    Abs 2 nicht hilft, nicht dass eine Bewilligung nötig ist (siehe `bewilligungNoetig`).
    @key 10000353/p47@LOO40019167/abs2 -/
def bewilligungsfreiNachAbs2 (a : Abs2) : Bool :=
  a.gleicheGemeindeOhneUeberschreitung && a.schriftlichesGesuch && a.aufnehmendeLeitungStimmtZu &&
    a.zustaendigeLeitungStimmtZu

/-- Die Tatsachen zu den Ausnahmen von der Bewilligungspflicht. `einigung` ist das Ergebnis von `einigungGueltig`, wenn
    eine Einigung versucht wurde, sonst `.nein`. -/
structure Lage47 where
  sonderfall : Sonderfall
  einigung : Wertung
  abs2 : Abs2

/-- § 47 Abs 1 bis 3 und 8: Braucht es für den sprengelfremden Besuch eine Bewilligung der Bildungsdirektion? Nein bei
    öffentlichen Berufsschulen, Kindern aus anderen Bundesländern, vom Schulbesuch Ausgeschlossenen, gültiger Einigung oder
    wenn Abs 2 greift. Ist die Einigung noch nicht beurteilt, `offen`; sonst ja (nach Abs 1 oder nach Abs 3). Das Ergebnis
    `nein` heißt nicht, dass der Besuch ohne jede Zustimmung möglich ist (Abs 7 und 8, `erhalterZustimmungNoetig`).
    @key 10000353/p47@LOO40019167/abs1
    @key 10000353/p47@LOO40019167/abs8 -/
def bewilligungNoetig (l : Lage47) : Wertung :=
  if l.sonderfall ≠ .keiner ∨ l.einigung = .ja ∨ bewilligungsfreiNachAbs2 l.abs2 = true then .nein
  else if l.einigung = .offen then .offen
  else .ja

/-- Die Tatsachen und Wertungen des Abs 4 und 5. -/
structure Gruende where
  erhalterVerweigert : Bool
  /-- Kind mit sonderpädagogischem Förderbedarf, das statt einer Sonderschule eine allgemeine Schule außerhalb des Sprengels
      besuchen will, weil es im eigenen Sprengel nicht gleich gefördert werden kann (Ausnahme von Z 1). -/
  sonderfoerderAusnahme : Wertung := .offen
  mindestzahlUnterschritten : Wertung := .offen
  mitSchuljahresbeginn : Bool
  beruecksichtigungswuerdig : Wertung := .offen
  vorschulstufeNaechstgelegen : Wertung := .offen
  klassenteilung : Wertung := .offen
  vorteileUeberwiegen : Wertung := .offen

/-- Ausgang des Abs 4 und 5. -/
inductive Entscheidung where
  /-- Abs 4: Die Bewilligung ist zu versagen. -/
  | zuVersagen
  /-- Abs 5: Die Bewilligung kann versagt werden. -/
  | ermessen
  /-- Keiner der Gründe trifft zu. -/
  | keinGrund
  | offen
deriving DecidableEq, Repr

/-- Abs 4 Z 1 bis 3.
    @key 10000353/p47@LOO40019167/abs4 -/
def abs4 (g : Gruende) : Wertung :=
  let z1 := if g.erhalterVerweigert then g.sonderfoerderAusnahme.nicht else .nein
  let z3 := if g.mitSchuljahresbeginn then .nein
    else (g.beruecksichtigungswuerdig.oder g.vorschulstufeNaechstgelegen).nicht
  (z1.oder g.mindestzahlUnterschritten).oder z3

/-- Abs 5 Z 1 und 2.
    @key 10000353/p47@LOO40019167/abs5 -/
def abs5 (g : Gruende) : Wertung := g.klassenteilung.oder g.vorteileUeberwiegen.nicht

/-- Abs 4 und 5: Was folgt für die Bewilligung? Steht Abs 4 fest, geht er vor; steht fest, dass Abs 5 nicht greift,
    zählt nur noch Abs 4. Überwiegen die Vorteile, greift Z 2 nicht (VwGH 2002/10/0149). -/
def entscheidung (g : Gruende) : Entscheidung :=
  match abs4 g, abs5 g with
  | .ja, _ => .zuVersagen
  | .offen, _ => .offen
  | .nein, .ja => .ermessen
  | .nein, .nein => .keinGrund
  | .nein, .offen => .offen

/-- Abs 6: Der Tag, an dem die Entscheidungsfrist zu laufen beginnt: nicht früher als drei Monate vor dem Schulbesuch.
    Die frühere der beiden Lesarten von ‚drei Monate vor‘ bei Beginn am Monatsletzten (siehe `entscheidungsfristLaeuft`).
    @key 10000353/p47@LOO40019167/abs6 -/
def entscheidungsfristBeginn (beginn antrag : Datum) : Datum :=
  GrundverkehrFrist.spaeter antrag (monateVor beginn 3).1

/-- Abs 6: Läuft die Entscheidungsfrist am Tag `tag`? Vor ihrem Beginn läuft sie noch nicht. -/
def entscheidungsfristLaeuft (stichtag beginn antrag tag : Datum) : Option Wertung :=
  if Datum.lt stichtag giltAb ∨ beginn.jahr < 2019 ∨ antrag.jahr < 2000 ∨ tag.jahr < 2000 then none
  else
    let lauf := fun b : Datum =>
      if Datum.lt tag b then Wertung.nein else GrundverkehrFrist.behoerdenfrist b (Datum.plusMonate b 2) tag
    let frueh := lauf (entscheidungsfristBeginn beginn antrag)
    let spaet := lauf (GrundverkehrFrist.spaeter antrag (monateVor beginn 3).2)
    some (if frueh = spaet then frueh else .offen)

/-- Abs 7 und 8: Ist die Zustimmung des Erhalters der aufnehmenden Schule eine eigene Voraussetzung nach diesen Absätzen?
    Für vom Schulbesuch Ausgeschlossene sagt der Text das nicht (`none`). Im gewöhnlichen Fall (`keiner`) ebenfalls `none`:
    Dort ist die Bewilligung nach § 47 Abs 4 Z 1 zu versagen, wenn der Erhalter die Aufnahme verweigert (siehe `abs4`).
    @key 10000353/p47@LOO40019167/abs7 -/
def erhalterZustimmungNoetig : Sonderfall → Option Bool
  | .berufsschule => some true
  | .anderesBundesland => some true
  | .ausgeschlossen => none
  | .keiner => none

/-- Abs 3a: Ist eine Einigung über den sprengelfremden Besuch gültig?
    @key 10000353/p47@LOO40019167/abs3a -/
def einigungGueltig (keinHinderungsgrund : Wertung) (gastbeitragGeregelt leitungenGehoert : Bool) : Wertung :=
  if gastbeitragGeregelt && leitungenGehoert then keinHinderungsgrund else .nein

/-- Ein feststehender Grund nach Abs 4 geht den Wertungen des Abs 5 vor. Ausgewiesen: folgt unmittelbar aus der Definition. -/
theorem abs4_geht_vor (g : Gruende) (h : abs4 g = .ja) : entscheidung g = .zuVersagen := by
  unfold entscheidung; rw [h]

/-- Überwiegen die Vorteile und gibt es keine Klassenteilung, trägt Abs 5 nichts bei. -/
theorem vorteile_ueberwiegen_kein_ermessen (g : Gruende) (h4 : abs4 g = .nein) (hk : g.klassenteilung = .nein)
    (hv : g.vorteileUeberwiegen = .ja) : entscheidung g = .keinGrund := by
  have h5 : abs5 g = .nein := by unfold abs5; rw [hk, hv]; rfl
  unfold entscheidung; rw [h4, h5]

/-- Ein Fall ohne Versagungsgrund. -/
def musterOhneGrund : Gruende :=
  { erhalterVerweigert := false, mindestzahlUnterschritten := .nein, mitSchuljahresbeginn := true,
    klassenteilung := .nein, vorteileUeberwiegen := .ja }

example : entscheidung musterOhneGrund = .keinGrund :=
  vorteile_ueberwiegen_kein_ermessen _ (by decide) rfl rfl
example : entscheidung { musterOhneGrund with mindestzahlUnterschritten := .ja } = .zuVersagen :=
  abs4_geht_vor _ (by decide)
example : entscheidung { musterOhneGrund with vorteileUeberwiegen := .nein } = .ermessen ∧
    entscheidung { musterOhneGrund with klassenteilung := .ja } = .ermessen ∧
    entscheidung { musterOhneGrund with vorteileUeberwiegen := .offen } = .offen ∧
    entscheidung { musterOhneGrund with erhalterVerweigert := true, sonderfoerderAusnahme := .nein } = .zuVersagen ∧
    entscheidung { musterOhneGrund with erhalterVerweigert := true, sonderfoerderAusnahme := .ja } = .keinGrund ∧
    entscheidung { musterOhneGrund with erhalterVerweigert := true } = .offen ∧
    entscheidung { musterOhneGrund with
      mitSchuljahresbeginn := false, beruecksichtigungswuerdig := .nein, vorschulstufeNaechstgelegen := .nein }
      = .zuVersagen ∧
    entscheidung { musterOhneGrund with mitSchuljahresbeginn := false, beruecksichtigungswuerdig := .ja } = .keinGrund ∧
    entscheidung { musterOhneGrund with mitSchuljahresbeginn := false } = .offen := by decide

-- Besuch ab 6. September 2027 (Montag): zwei Monate davor ist der 6. Juli 2027, ein Dienstag.
example : antragRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 9, 6⟩ ⟨2027, 7, 6⟩ = some .ja := by decide +kernel
example : antragRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 9, 6⟩ ⟨2027, 7, 7⟩ = some .nein := by decide +kernel
-- Besuch ab 4. September 2027: zwei Monate davor ist Sonntag, der 4. Juli 2027; der vorangehende Werktag ist Freitag, der 2. Juli.
example : antragRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 9, 4⟩ ⟨2027, 7, 2⟩ = some .ja ∧
    antragRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 9, 4⟩ ⟨2027, 7, 3⟩ = some .offen ∧
    antragRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 9, 4⟩ ⟨2027, 7, 4⟩ = some .offen ∧
    antragRechtzeitig ⟨2027, 1, 1⟩ ⟨2027, 9, 4⟩ ⟨2027, 7, 5⟩ = some .nein := by decide +kernel
example : antragRechtzeitig ⟨2018, 12, 31⟩ ⟨2019, 9, 2⟩ ⟨2019, 6, 1⟩ = none := by decide +kernel
example : entscheidungsfristBeginn ⟨2027, 9, 6⟩ ⟨2027, 3, 1⟩ = ⟨2027, 6, 6⟩ ∧
    entscheidungsfristBeginn ⟨2027, 9, 6⟩ ⟨2027, 6, 15⟩ = ⟨2027, 6, 15⟩ := by decide +kernel
-- Beginn am Monatsletzten (30. Juni 2027): ‚drei Monate vor‘ ist der 30. oder der 31. März; am 30. März gehen die Lesarten auseinander.
example : entscheidungsfristLaeuft ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = some .offen ∧
    entscheidungsfristLaeuft ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = some .nein ∧
    entscheidungsfristLaeuft ⟨2027, 1, 1⟩ ⟨2027, 6, 30⟩ ⟨2027, 3, 1⟩ ⟨2027, 4, 15⟩ = some .ja := by decide +kernel
-- Beginn 15. Juni 2027, zwei Monate: der 15. August 2027 ist ein Sonntag und Feiertag; ob das Ende auf den 16. rückt, ist offen.
example : entscheidungsfristLaeuft ⟨2027, 1, 1⟩ ⟨2027, 9, 6⟩ ⟨2027, 6, 15⟩ ⟨2027, 8, 15⟩ = some .ja ∧
    entscheidungsfristLaeuft ⟨2027, 1, 1⟩ ⟨2027, 9, 6⟩ ⟨2027, 6, 15⟩ ⟨2027, 8, 16⟩ = some .offen ∧
    entscheidungsfristLaeuft ⟨2027, 1, 1⟩ ⟨2027, 9, 6⟩ ⟨2027, 6, 15⟩ ⟨2027, 8, 17⟩ = some .nein ∧
    entscheidungsfristLaeuft ⟨2027, 1, 1⟩ ⟨2027, 9, 6⟩ ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ = some .nein := by decide +kernel
example : bewilligungsfreiNachAbs2 ⟨true, true, true, true⟩ = true ∧ bewilligungsfreiNachAbs2 ⟨true, true, true, false⟩ = false ∧
    bewilligungsfreiNachAbs2 ⟨false, true, true, true⟩ = false ∧ bewilligungsfreiNachAbs2 ⟨true, false, true, true⟩ = false ∧
    bewilligungsfreiNachAbs2 ⟨true, true, false, true⟩ = false := by decide

/-- Eine Lage ohne jede Ausnahme: Wohnort und Schule in verschiedenen Gemeinden, keine Einigung, keine Berufsschule. -/
def muster47 : Lage47 := { sonderfall := .keiner, einigung := .nein, abs2 := ⟨false, false, false, false⟩ }

/-- Ohne Ausnahme braucht es die Bewilligung; jede der Ausnahmen des Abs 1 und 8 lässt sie entfallen, eine noch nicht
    beurteilte Einigung macht es offen. -/
theorem ooe_bewilligung_ausnahmen :
    bewilligungNoetig muster47 = .ja
    ∧ bewilligungNoetig { muster47 with sonderfall := .berufsschule } = .nein
    ∧ bewilligungNoetig { muster47 with sonderfall := .anderesBundesland } = .nein
    ∧ bewilligungNoetig { muster47 with sonderfall := .ausgeschlossen } = .nein
    ∧ bewilligungNoetig { muster47 with einigung := einigungGueltig .ja true true } = .nein
    ∧ bewilligungNoetig { muster47 with einigung := einigungGueltig .ja false true } = .ja
    ∧ bewilligungNoetig { muster47 with einigung := einigungGueltig .offen true true } = .offen
    ∧ bewilligungNoetig { muster47 with abs2 := ⟨true, true, true, true⟩ } = .nein
    ∧ bewilligungNoetig { muster47 with abs2 := ⟨true, true, true, false⟩ } = .ja := by decide
example : erhalterZustimmungNoetig .berufsschule = some true ∧ erhalterZustimmungNoetig .keiner = none ∧
    erhalterZustimmungNoetig .ausgeschlossen = none := by decide
example : einigungGueltig .ja true true = .ja ∧ einigungGueltig .ja false true = .nein ∧
    einigungGueltig .ja true false = .nein ∧ einigungGueltig .offen true true = .offen := by decide

end AustrianLawLean.OOePflichtschulorgG.Sprengelfremd
