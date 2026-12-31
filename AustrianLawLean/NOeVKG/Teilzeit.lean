import AustrianLawLean.NOeVKG.Karenzurlaub

/-!
# NÖ Vater-Karenzurlaubsgesetz 2000: Adoption, Teilzeitbeschäftigung und spätere Karenz (§§ 8, 11 bis 13)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, NÖ Vater-Karenzurlaubsgesetz 2000, Gesetzesnummer 20000467, Abruf am
28. Dezember 2026, Fassung am 29. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
Dokumentnummern: § 8 (`LNO40057685`), § 11 (`LNO40003195`), § 12 (`LNO40057689`), § 13 (`LNO40057690`). § 11 gilt seit
1. Jänner 2015, die übrigen seit 18. August 2021.

Zitate (Wortlaut der Fassung):
* **§ 8 Abs 2**: „Der Adoptiv- oder Pflegevater, der ein Kind nach Ablauf des 18. Lebensmonates jedoch vor Ablauf des siebenten
  Lebensjahres angenommen hat, hat gemäß den §§ 3 bis 7 Anspruch auf Karenzurlaub im Ausmaß von sechs Monaten.“
* **§ 11 Abs 3**: „Wenn nur im ersten Lebensjahr des Kindes Karenzurlaub in Anspruch genommen wird, hat der Bedienstete Anspruch auf
  Teilzeitbeschäftigung“
* **§ 11 Abs 4**: „verlängert oder verkürzt sich der Anspruch auf Teilzeitbeschäftigung gemäß Abs. 3 um jene Anzahl an Monaten, um die
  der in Anspruch genommene Karenzurlaub das erste Lebensjahr unter- oder überschreitet.“
* **§ 12 Abs 1**: „Der Adoptiv- oder Pflegevater hat Anspruch auf Teilzeitbeschäftigung im doppelten monatlichen Umfang des nicht in
  Anspruch genommenen Karenzurlaubes gemäß § 8.“

Zählweise (Annahmen, nicht im Wortlaut): Monate und Lebensmonate wie in `NOeVKG.Karenzurlaub.fristEnde`. Ein Kind hat den
18. Lebensmonat erst am Tag nach dem letzten Tag der Frist vollendet; der Ablauf des siebenten Lebensjahres ist der Tag vor dem
siebenten Geburtstag. Die COVID-19-Gesetze des Frühjahrs 2020 betreffen Fristen vor Behörden und Gerichten; die Meldefristen
hier sind an den Dienstgeber gerichtet.

Rechtsprechung: RIS-Abfragen (30. Dezember 2026) nach ‚Teilzeitbeschäftigung‘, ‚Karenzurlaub‘ und ‚Vater‘ bei VwGH und LVwG: kein
Treffer zum NÖ Vater-Karenzurlaubsgesetz.

## Geltungsbeginn

§§ 8, 12 und 13 stehen in der gerechneten Fassung seit 18. August 2021, § 11 seit 1. Jänner 2015. Die Vorfassungen bis 17. August 2021
(`LNO40003192`, `LNO40003196`, `LNO40003197`) nennen die Mutter statt des anderen Elternteils, § 8 verlangte bei der Pflege die
Absicht der Annahme an Kindes statt; Fristen und Zahlen sind gleich. Sie werden nicht gerechnet: `adoptivstufe`, `adoptivTeilzeitMonate` und `spaetereKarenzBis` geben für eine Übernahme
bzw. Geburt davor `none`; die übrigen Funktionen prüfen den 18. August 2021 nicht.

## Befunde

* **Adoption nach dem 18. Lebensmonat: sechs Monate Karenz** (`adoption_grenzen`): Wird ein am 1. März 2027 geborenes Kind am
  31. August 2028 übernommen, gelten die §§ 3 bis 7; am 1. September 2028 nur noch sechs Monate; ab dem 1. März 2034 nichts.
* **Teilzeit ohne Karenz bis zum vierten Geburtstag, gleichzeitig mit der Mutter nur bis zum zweiten** (`teilzeit_monate_beispiele`).

## Nicht modelliert

* § 11 Abs 1 (günstigere Regelungen), Abs 2 erster Satz (das Ausmaß der Herabsetzung, mindestens zwei Fünftel: dieselbe Rechnung wie
  `NoeMSchLG.Mutterschutz.herabsetzungReicht`).
* § 11 Abs 4: Ob der Karenzurlaub auch nach dem ersten Lebensjahr in diesen Absatz fällt, obwohl Abs 3 nur die Karenz im ersten
  Lebensjahr nennt, sagt der Wortlaut nicht eindeutig; gerechnet ist die Lesart, dass Abs 4 die Dauer nach Abs 3 verschiebt.
* § 11 Abs 5 Satz 1: die einmalige Teilung mit der Mutter.
* § 11 Abs 6 Z 2 (Nachweis, dass die Mutter keinen Karenzurlaub nimmt) ist nur eine Eingabe in `meldungTeilzeitFruehestens`.
* § 12 Abs 2 (Zeitpunkte des Beginns), Abs 3 ‚unverzüglich‘ beim Beginn mit der Annahme, Abs 4 (Verweis auf § 11).
* § 14 (einmalige Bezüge), § 15, § 16: keine Rechnung.
-/

-- Modultabelle: §§ 8, 11 bis 13 NÖ VKUG (Adoption, Teilzeit, Meldung, spätere Karenz), keine Entscheidung | `adoption_grenzen`, `teilzeit_monate_beispiele`

namespace AustrianLawLean.NOeVKG.Teilzeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.NOeVKG.Karenzurlaub

/-- Geltungsbeginn der gerechneten Fassung der §§ 8, 12 und 13 NÖ VKUG (und der §§ 6, 15c, 15d, 15f bis 15h NÖ MSchLG). -/
def geltungsbeginnElternteil : Datum := ⟨2021, 8, 18⟩

/-! ## Adoptiv- und Pflegekind (§ 8; dieselbe Stufung in § 15c NÖ MSchLG) -/

/-- Welcher Anspruch auf Karenzurlaub bei einem angenommenen oder in Pflege genommenen Kind nach seinem Alter. -/
inductive Adoptivstufe where
  /-- Vor dem Ablauf des 18. Lebensmonates: wie bei der Geburt (§§ 3 bis 7). -/
  | wieBeiGeburt
  /-- Danach und vor dem Ablauf des siebenten Lebensjahres: sechs Monate. -/
  | sechsMonate
  /-- Ab dem siebenten Lebensjahr: kein Anspruch aus dieser Bestimmung. -/
  | keiner
  deriving DecidableEq, Repr

/-- § 8 Abs 1 und 2: Die Stufe nach dem Alter am Tag der Übernahme. `none` für eine Übernahme vor dem 18. August 2021 (Vorfassung
nicht gerechnet) und für eine Übernahme vor der Geburt. Kindschaft, Unentgeltlichkeit der Pflege und gemeinsamer Haushalt sind
nicht Teil dieser Funktion.

Lesart zu Abs 2: Der Satz nennt den „Adoptiv- oder Pflegevater“, sagt dann aber nur „angenommen hat“; das Modell liest die Pflege mit.

@key 20000467/p8/abs1
@key 20000467/p8/abs2 -/
def adoptivstufe (geburt uebernahme : Datum) : Option Adoptivstufe :=
  if Datum.lt uebernahme geltungsbeginnElternteil || Datum.lt uebernahme geburt then none
  else if Datum.le uebernahme (fristEnde geburt 18) then some .wieBeiGeburt
  else if Datum.le uebernahme (fristEnde geburt 84) then some .sechsMonate
  else some .keiner

theorem adoption_grenzen :
    adoptivstufe ⟨2027, 3, 1⟩ ⟨2028, 8, 31⟩ = some .wieBeiGeburt ∧
    adoptivstufe ⟨2027, 3, 1⟩ ⟨2028, 9, 1⟩ = some .sechsMonate ∧
    adoptivstufe ⟨2027, 3, 1⟩ ⟨2034, 2, 28⟩ = some .sechsMonate ∧
    adoptivstufe ⟨2027, 3, 1⟩ ⟨2034, 3, 1⟩ = some .keiner ∧
    adoptivstufe ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = none ∧
    adoptivstufe ⟨2020, 3, 1⟩ ⟨2021, 8, 17⟩ = none := by decide +kernel

/-- § 8 Abs 3: Der Karenzurlaub beginnt frühestens mit dem Tag der Annahme oder Übernahme (die im Absatz genannten späteren
Zeitpunkte liegen danach). `nein` für einen früheren Beginn; `ja` heißt nur, dass Abs 3 nicht entgegensteht.

@key 20000467/p8/abs3 -/
def adoptivKarenzBeginnMoeglich (uebernahme beginn : Datum) : Bool := Datum.le uebernahme beginn

example : adoptivKarenzBeginnMoeglich ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ = true ∧ adoptivKarenzBeginnMoeglich ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = false := by
  decide +kernel

/-! ## Dauer der Teilzeit (§ 11 Abs 2 bis 4)

@nicht-modelliert 20000467/p8/abs4: ‚unverzüglich‘ ist eine Wertung, die Folge der Versäumung Ermessen.
@nicht-modelliert 20000467/p8/abs5: Verweis auf die §§ 6 und 7 mit geänderter Bezeichnung; deren Rechnung steht in `NOeVKG.Karenzurlaub`.
@nicht-modelliert 20000467/p11/abs1: günstigere Regelungen bleiben unberührt; welche, ist Sache anderer Vorschriften.
-/

/-- Wie sich die Eltern die Teilzeit teilen. -/
inductive Teilzeitform where
  /-- Beide Elternteile gleichzeitig. -/
  | gleichzeitig
  /-- Nur der Bedienstete oder beide abwechselnd. -/
  | alleinOderAbwechselnd
  deriving DecidableEq, Repr

/-- § 11 Abs 2 bis 4: Bis zum Ablauf welchen Lebensmonates besteht der Anspruch auf Teilzeitbeschäftigung?
Ohne Karenzurlaub: 48 Monate, gleichzeitig mit der Mutter 24 (Abs 2). Mit Karenzurlaub: 36 Monate, gleichzeitig 24 (Abs 3),
verschoben um die Monate, um die der Karenzurlaub das erste Lebensjahr unterschreitet (`unterMonate`) oder überschreitet
(`ueberMonate`, Abs 4). Bei gleichzeitiger Teilzeit kommen die Monate dazu, um die die Mutter ihre Teilzeit vor dem zweiten
Geburtstag verkürzt (`mutterVerkuerztMonate`, Abs 2 letzter Satz; Lesart: nur im Fall der Gleichzeitigkeit, so auch der Verweis in
Abs 3 erster Strich). `none` für unmögliche Eingaben: beides unter und über einem
Jahr, mehr als zwölf Monate auf einer Seite, ein Unter- oder Überschreiten ohne Karenz, mehr als 24 Monate Verkürzung.

@key 20000467/p11/abs2
@key 20000467/p11/abs3
@key 20000467/p11/abs4 -/
def anspruchBisMonat (karenzGenommen : Bool) (form : Teilzeitform) (unterMonate ueberMonate mutterVerkuerztMonate : Nat) :
    Option Nat :=
  if 12 < unterMonate || 12 < ueberMonate || (0 < unterMonate && 0 < ueberMonate) || 24 < mutterVerkuerztMonate
      || (!karenzGenommen && (0 < unterMonate || 0 < ueberMonate)) then none
  else
    let extra := match form with
      | .gleichzeitig => mutterVerkuerztMonate
      | .alleinOderAbwechselnd => 0
    let basis := match karenzGenommen, form with
      | _, .gleichzeitig => 24
      | false, .alleinOderAbwechselnd => 48
      | true, .alleinOderAbwechselnd => 36
    some (basis + extra + unterMonate - ueberMonate)

theorem teilzeit_monate_beispiele :
    anspruchBisMonat false .alleinOderAbwechselnd 0 0 0 = some 48 ∧
    anspruchBisMonat false .gleichzeitig 0 0 0 = some 24 ∧
    anspruchBisMonat false .gleichzeitig 0 0 3 = some 27 ∧
    anspruchBisMonat true .alleinOderAbwechselnd 0 0 0 = some 36 ∧
    anspruchBisMonat true .alleinOderAbwechselnd 4 0 0 = some 40 ∧
    anspruchBisMonat true .alleinOderAbwechselnd 0 6 0 = some 30 ∧
    anspruchBisMonat true .gleichzeitig 0 0 0 = some 24 ∧
    anspruchBisMonat false .alleinOderAbwechselnd 2 0 0 = none ∧
    anspruchBisMonat true .alleinOderAbwechselnd 1 1 0 = none := by decide +kernel

/-- Der letzte Tag des Anspruchs: Ablauf des Lebensmonates aus `anspruchBisMonat`. `none` für Geburten vor dem 1. Jänner 2015. -/
def anspruchEnde (geburt : Datum) (bisMonat : Nat) : Option Datum :=
  if Datum.lt geburt ⟨2015, 1, 1⟩ then none else some (fristEnde geburt bisMonat)

example : anspruchEnde ⟨2027, 3, 1⟩ 48 = some ⟨2031, 2, 28⟩ ∧ anspruchEnde ⟨2027, 3, 1⟩ 24 = some ⟨2029, 2, 28⟩ ∧
    anspruchEnde ⟨2014, 12, 31⟩ 48 = none := by decide +kernel

/-! ## Beginn, Mindestdauer und Meldung (§ 11 Abs 5 und 6) -/

/-- § 11 Abs 5 Z 1 und 2: Die Teilzeit beginnt frühestens nach dem Beschäftigungsverbot der Mutter, ohne Anspruch der Mutter
acht bzw. zwölf Wochen nach der Geburt, mit der Verschiebung nach § 4 Abs 2 zweiter Satz. Das ist dieselbe Rechnung wie beim
Beginn des Karenzurlaubes (`fruehesterBeginn`).

@key 20000467/p11/abs5 -/
def fruehesterTeilzeitbeginn (g : Geburt) : Datum := fruehesterBeginn g

example : fruehesterTeilzeitbeginn geburtBeispiel = ⟨2027, 4, 27⟩ := by decide +kernel

/-- § 11 Abs 5 Satz 2: Die Teilzeit muss mindestens zwei Monate dauern (dieselbe Lesart wie beim Karenzurlaub).

@key 20000467/p11/abs5 -/
def mindestdauerTeilzeit (beginn ende : Datum) : Bool := dauerZweiMonateReicht beginn ende

example : mindestdauerTeilzeit ⟨2027, 5, 1⟩ ⟨2027, 6, 30⟩ = true ∧ mindestdauerTeilzeit ⟨2027, 5, 1⟩ ⟨2027, 6, 29⟩ = false := by
  decide +kernel

/-- § 11 Abs 6 erster Satz: Bei frühestmöglichem Beginn spätestens acht Wochen nach der Geburt und mit dem Nachweis, dass die
Mutter keinen Karenzurlaub nimmt. Ob und wie ein freier letzter Tag nach hinten rückt, hängt am Rahmen `r` (Eingabe, wie in
`meldefristEnde`): zwischen den Lesarten `offen`. Vor 2000 `offen` (Tageszählung). Ohne Nachweis `nein`.

@key 20000467/p11/abs6 -/
def meldungTeilzeitFruehestens (r : Fristende.Regel) (k : Fristende.Fristkalender) (geburt tag : Datum)
    (nachweisKeinKarenz : Bool) : Wertung.Wertung :=
  if !nachweisKeinKarenz then .nein
  else if tag.jahr < 2000 then .offen
  else match meldefristEnde r k geburt with
    | some e => e.rechtzeitig tag.toTag
    | none => .offen

/- Geburt am 6. März 2027: Der 56. Tag ist Samstag, der 1. Mai; nach Art 5 EuFrÜb ist Montag, der 3. Mai, noch rechtzeitig. -/
example : meldungTeilzeitFruehestens .art5 Fristende.kalender2026 ⟨2027, 3, 6⟩ ⟨2027, 5, 3⟩ true = .ja ∧
    meldungTeilzeitFruehestens .art5 Fristende.kalender2026 ⟨2027, 3, 6⟩ ⟨2027, 5, 4⟩ true = .nein ∧
    meldungTeilzeitFruehestens .art5 Fristende.kalender2026 ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ true = .ja ∧
    meldungTeilzeitFruehestens .art5 Fristende.kalender2026 ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ true = .nein ∧
    meldungTeilzeitFruehestens .art5 Fristende.kalender2026 ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ false = .nein := by decide +kernel

/-- § 11 Abs 6 Schlussteil: Im Anschluss an einen Karenzurlaub oder eine Teilzeit der Mutter spätestens drei Monate vor deren Ende.
Liegen zwischen dem Ende der Frist nach Abs 5 Z 1 oder 2 (`fristEndeAbs5`) und dem Beginn der beabsichtigten Teilzeit weniger als
drei Monate (Lesart: der Beginn liegt nicht nach dem letzten Tag der Dreimonatsfrist ab dem Tag nach dem Fristende), spätestens
acht Wochen nach der Geburt.

@key 20000467/p11/abs6 -/
def meldungTeilzeitAnschluss (r : Fristende.Regel) (k : Fristende.Fristkalender) (geburt fristEndeAbs5 vorherEnde beginn tag : Datum) :
    Wertung.Wertung :=
  if Datum.le beginn (fristEnde (fristEndeAbs5.plusTage 1) 3) then meldungTeilzeitFruehestens r k geburt tag true
  else spaetestensMonateVor 3 vorherEnde tag

example : meldungTeilzeitAnschluss .art5 Fristende.kalender2026 ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2028, 2, 29⟩ ⟨2028, 3, 1⟩ ⟨2027, 11, 29⟩ = .ja ∧
    meldungTeilzeitAnschluss .art5 Fristende.kalender2026 ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2028, 2, 29⟩ ⟨2028, 3, 1⟩ ⟨2027, 12, 1⟩ = .nein ∧
    meldungTeilzeitAnschluss .art5 Fristende.kalender2026 ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 5, 31⟩ ⟨2027, 6, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧
    meldungTeilzeitAnschluss .art5 Fristende.kalender2026 ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 5, 31⟩ ⟨2027, 6, 1⟩ ⟨2027, 4, 27⟩ = .nein := by
  decide +kernel

/-! ## Kündigungsschutz bei Teilzeit (§ 11 Abs 7) -/

/-- § 11 Abs 7: Der Schutz beginnt mit der Bekanntgabe, nicht vor der Geburt und frühestens vier Monate vor dem Antritt. Lesart:
vier Monate vor dem Antritt ist derselbe Tag vier Monate früher (Klemmregel).

@key 20000467/p11/abs7 -/
def teilzeitschutzBeginn (geburt bekanntgabe antritt : Datum) : Datum :=
  let a := schutzBeginn geburt bekanntgabe
  let b := monateVor 4 antritt
  if Datum.le a b then b else a

example : teilzeitschutzBeginn ⟨2027, 3, 1⟩ ⟨2027, 1, 1⟩ ⟨2028, 3, 1⟩ = ⟨2027, 11, 1⟩ ∧
    teilzeitschutzBeginn ⟨2027, 3, 1⟩ ⟨2027, 12, 1⟩ ⟨2028, 3, 1⟩ = ⟨2027, 12, 1⟩ ∧
    teilzeitschutzBeginn ⟨2027, 3, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 5, 1⟩ = ⟨2027, 3, 1⟩ := by decide +kernel

/-- § 11 Abs 7: Der Schutz endet vier Wochen nach dem Ende der Teilzeit (28 Tage).

@key 20000467/p11/abs7 -/
def teilzeitschutzEnde (teilzeitEndeTag : Datum) : Datum := schutzEnde teilzeitEndeTag

example : teilzeitschutzEnde ⟨2029, 2, 28⟩ = ⟨2029, 3, 28⟩ := by decide +kernel

/-! ## Teilzeit des Adoptiv- oder Pflegevaters (§ 12 Abs 1) -/

/-- § 12 Abs 1: Anspruch auf Teilzeit im doppelten Monatsumfang des nicht in Anspruch genommenen Karenzurlaubes nach § 8. `none`
für mehr als 24 nicht genommene Monate (der Karenzurlaub nach § 8 endet spätestens mit dem zweiten Lebensjahr bzw. dauert
sechs Monate) und für eine Übernahme vor dem 18. August 2021.

@key 20000467/p12/abs1 -/
def adoptivTeilzeitMonate (uebernahme : Datum) (nichtGenommeneMonate : Nat) : Option Nat :=
  if Datum.lt uebernahme geltungsbeginnElternteil || 24 < nichtGenommeneMonate then none else some (2 * nichtGenommeneMonate)

example : adoptivTeilzeitMonate ⟨2027, 3, 1⟩ 4 = some 8 ∧ adoptivTeilzeitMonate ⟨2027, 3, 1⟩ 25 = none ∧
    adoptivTeilzeitMonate ⟨2021, 8, 17⟩ 4 = none := by decide +kernel

/-- § 12 Abs 3: Im Anschluss an einen Karenzurlaub oder eine Teilzeit des anderen Elternteils spätestens drei Monate vor deren
Ende, bei kurzem Zeitraum nach der Frist des § 11 Abs 5 spätestens acht Wochen nach der Geburt: wortgleich mit § 11 Abs 6, daher
dieselbe Rechnung. Der Beginn unmittelbar mit der Annahme (‚unverzüglich‘) ist eine Wertung und nicht gerechnet.

@key 20000467/p12/abs3 -/
def meldungAdoptivAnschluss (r : Fristende.Regel) (k : Fristende.Fristkalender) (geburt fristEndeAbs5 vorherEnde beginn tag : Datum) :
    Wertung.Wertung :=
  meldungTeilzeitAnschluss r k geburt fristEndeAbs5 vorherEnde beginn tag

example : meldungAdoptivAnschluss .art5 Fristende.kalender2026 ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2028, 2, 29⟩ ⟨2028, 3, 1⟩ ⟨2027, 12, 1⟩ = .nein := by
  decide +kernel

/-! ## Spätere Geltendmachung (§ 13 Abs 1)

@nicht-modelliert 20000467/p12/abs2: nur die möglichen Zeitpunkte des Beginns, keine Frist und kein Betrag.
@nicht-modelliert 20000467/p12/abs4: ‚im Übrigen ist § 11 anzuwenden‘; Mindestdauer und Schutz von § 11 sind für das Adoptivkind nicht eigens geprüft.
@nicht-modelliert 20000467/p13/abs2: ‚unverzüglich‘ ist eine Wertung, der Nachweis Tatsache.
-/

/-- § 13 Abs 1: Lehnt der Dienstgeber des anderen Elternteils eine Teilzeit ab und nimmt der andere für diese Zeit keinen
Karenzurlaub, kann der Bedienstete längstens bis zum Ablauf des zweiten Lebensjahres Karenzurlaub nehmen. Der Wert ist der letzte
mögliche Tag, `none`, wenn eine Voraussetzung fehlt oder das Kind vor dem 18. August 2021 geboren wurde.

@key 20000467/p13/abs1 -/
def spaetereKarenzBis (geburt : Datum) (abgelehnt andererKeineKarenz : Bool) : Option Datum :=
  if abgelehnt && andererKeineKarenz && Datum.le geltungsbeginnElternteil geburt then some (fristEnde geburt 24) else none

example : spaetereKarenzBis ⟨2027, 3, 1⟩ true true = some ⟨2029, 2, 28⟩ ∧ spaetereKarenzBis ⟨2027, 3, 1⟩ false true = none ∧
    spaetereKarenzBis ⟨2027, 3, 1⟩ true false = none ∧ spaetereKarenzBis ⟨2021, 8, 17⟩ true true = none := by decide +kernel

end AustrianLawLean.NOeVKG.Teilzeit
