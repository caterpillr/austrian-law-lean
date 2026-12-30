import AustrianLawLean.NOeVKG.Karenzurlaub

/-!
# NÖ Vater-Karenzurlaubsgesetz 2000: Adoption, Teilzeitbeschäftigung und spätere Karenz (§§ 8, 11 bis 13)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, NÖ Vater-Karenzurlaubsgesetz 2000, Gesetzesnummer 20000467, Abruf am
28. Dezember 2026, Fassung am 29. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.
Dokumentnummern: § 8 `LNO40057685` (seit 18. August 2021), § 11 `LNO40003195` (seit 1. Jänner 2015), § 12 `LNO40057689`
(seit 18. August 2021), § 13 `LNO40057690` (seit 18. August 2021).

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

Rechtsprechung: RIS-Abfragen (30. Dezember 2026) nach „Teilzeitbeschäftigung“, „Karenzurlaub“ und „Vater“ bei VwGH und LVwG: kein
Treffer zum NÖ Vater-Karenzurlaubsgesetz.

## Geltungsbeginn

§§ 8, 12 und 13 stehen in der gerechneten Fassung seit 18. August 2021, § 11 seit 1. Jänner 2015. Die Vorfassungen bis 17. August 2021
(`LNO40003192`, `LNO40003196`, `LNO40003197`) nennen die Mutter statt des anderen Elternteils, § 8 verlangte bei der Pflege die
Absicht der Annahme an Kindes statt; Fristen und Zahlen sind gleich. Sie werden nicht gerechnet: Für eine Übernahme, eine Geburt oder einen Antritt davor ist das Ergebnis `none`.

## Befunde

* **Adoption nach dem 18. Lebensmonat: sechs Monate Karenz** (`adoption_grenzen`): Wird ein am 1. März 2027 geborenes Kind am
  31. August 2028 übernommen, gelten die §§ 3 bis 7; am 1. September 2028 nur noch sechs Monate; ab dem 1. März 2034 nichts.
* **Teilzeit ohne Karenz bis zum vierten Geburtstag, gleichzeitig mit der Mutter nur bis zum zweiten** (`teilzeit_monate_beispiele`).

## Nicht modelliert

* § 11 Abs 1 (günstigere Regelungen), Abs 2 erster Satz (das Ausmaß der Herabsetzung, mindestens zwei Fünftel: dieselbe Rechnung wie
  `NoeMSchLG.Mutterschutz.herabsetzungReicht`).
* § 11 Abs 4: Ob der Karenzurlaub auch nach dem ersten Lebensjahr in diesen Absatz fällt, obwohl Abs 3 nur die Karenz im ersten
  Lebensjahr nennt, sagt der Wortlaut nicht eindeutig; gerechnet ist die Lesart, dass Abs 4 die Dauer nach Abs 3 verschiebt.
* § 11 Abs 6 Z 2 (Nachweis, dass die Mutter keinen Karenzurlaub nimmt) ist nur eine Eingabe in `meldungTeilzeitFruehestens`.
* § 12 Abs 2 (Zeitpunkte des Beginns) und Abs 3 erster Satz (Meldung): nicht gerechnet, der Verweis auf § 11 (Abs 4) bleibt Verweis.
* § 14 (einmalige Bezüge), § 15, § 16: keine Rechnung.
-/

-- Modultabelle: §§ 8, 11 bis 13 NÖ VKUG (Adoption, Teilzeit, spätere Karenz), keine Entscheidung | `adoption_grenzen`, `teilzeit_monate_beispiele`

namespace AustrianLawLean.NOeVKG.Teilzeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.NOeVKG.Karenzurlaub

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

@key 20000467/p8/abs1
@key 20000467/p8/abs2 -/
def adoptivstufe (geburt uebernahme : Datum) : Option Adoptivstufe :=
  if Datum.lt uebernahme ⟨2021, 8, 18⟩ || Datum.lt uebernahme geburt then none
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

/-! ## Dauer der Teilzeit (§ 11 Abs 2 bis 4) -/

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
Geburtstag verkürzt (`mutterVerkuerztMonate`, Abs 2 letzter Satz). `none` für unmögliche Eingaben: beides unter und über einem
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
Mutter keinen Karenzurlaub nimmt. Ob ein freier letzter Tag nach hinten rückt, bleibt offen: bis drei Tage nach dem rechnerischen
Ende `offen`, danach `nein`. Ohne Nachweis `nein`.

@key 20000467/p11/abs6 -/
def meldungTeilzeitFruehestens (geburt tag : Datum) (nachweisKeinKarenz : Bool) : Wertung.Wertung :=
  if !nachweisKeinKarenz then .nein
  else if Datum.le tag (meldefristFruehesterBeginn geburt) then .ja
  else if Datum.le tag ((meldefristFruehesterBeginn geburt).plusTage 3) then .offen
  else .nein

example : meldungTeilzeitFruehestens ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ true = .ja ∧
    meldungTeilzeitFruehestens ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ true = .offen ∧
    meldungTeilzeitFruehestens ⟨2027, 3, 1⟩ ⟨2027, 4, 30⟩ true = .nein ∧
    meldungTeilzeitFruehestens ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ false = .nein := by decide +kernel

/-- § 11 Abs 6 Schlussteil: Im Anschluss an einen Karenzurlaub oder eine Teilzeit der Mutter spätestens drei Monate vor deren Ende.
Liegen zwischen dem Ende der Frist nach Abs 5 Z 1 oder 2 (`fristEndeAbs5`) und dem Beginn der beabsichtigten Teilzeit weniger als
drei Monate (Lesart: der Beginn liegt nicht nach dem letzten Tag der Dreimonatsfrist ab dem Tag nach dem Fristende), spätestens
acht Wochen nach der Geburt.

@key 20000467/p11/abs6 -/
def meldungTeilzeitAnschluss (geburt fristEndeAbs5 vorherEnde beginn tag : Datum) : Wertung.Wertung :=
  if Datum.le beginn (fristEnde (fristEndeAbs5.plusTage 1) 3) then
    Wertung.Wertung.ofBool (Datum.le tag (meldefristFruehesterBeginn geburt))
  else spaetestensMonateVor 3 vorherEnde tag

example : meldungTeilzeitAnschluss ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2028, 2, 29⟩ ⟨2028, 3, 1⟩ ⟨2027, 11, 29⟩ = .ja ∧
    meldungTeilzeitAnschluss ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2028, 2, 29⟩ ⟨2028, 3, 1⟩ ⟨2027, 12, 1⟩ = .nein ∧
    meldungTeilzeitAnschluss ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 5, 31⟩ ⟨2027, 6, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧
    meldungTeilzeitAnschluss ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ ⟨2027, 5, 31⟩ ⟨2027, 6, 1⟩ ⟨2027, 4, 27⟩ = .nein := by decide +kernel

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
  if Datum.lt uebernahme ⟨2021, 8, 18⟩ || 24 < nichtGenommeneMonate then none else some (2 * nichtGenommeneMonate)

example : adoptivTeilzeitMonate ⟨2027, 3, 1⟩ 4 = some 8 ∧ adoptivTeilzeitMonate ⟨2027, 3, 1⟩ 25 = none ∧
    adoptivTeilzeitMonate ⟨2021, 8, 17⟩ 4 = none := by decide +kernel

/-! ## Spätere Geltendmachung (§ 13 Abs 1) -/

/-- § 13 Abs 1: Lehnt der Dienstgeber des anderen Elternteils eine Teilzeit ab und nimmt der andere für diese Zeit keinen
Karenzurlaub, kann der Bedienstete längstens bis zum Ablauf des zweiten Lebensjahres Karenzurlaub nehmen. Der Wert ist der letzte
mögliche Tag, `none`, wenn eine Voraussetzung fehlt oder das Kind vor dem 18. August 2021 geboren wurde.

@key 20000467/p13/abs1 -/
def spaetereKarenzBis (geburt : Datum) (abgelehnt andererKeineKarenz : Bool) : Option Datum :=
  if abgelehnt && andererKeineKarenz && Datum.le ⟨2021, 8, 18⟩ geburt then some (fristEnde geburt 24) else none

example : spaetereKarenzBis ⟨2027, 3, 1⟩ true true = some ⟨2029, 2, 28⟩ ∧ spaetereKarenzBis ⟨2027, 3, 1⟩ false true = none ∧
    spaetereKarenzBis ⟨2027, 3, 1⟩ true false = none ∧ spaetereKarenzBis ⟨2021, 8, 17⟩ true true = none := by decide +kernel

end AustrianLawLean.NOeVKG.Teilzeit
