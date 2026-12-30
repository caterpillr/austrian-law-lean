import AustrianLawLean.NoeMSchLG.Mutterschutz
import AustrianLawLean.NOeVKG.Teilzeit

/-!
# NÖ Mutterschutz-Landesgesetz: Dauer, Teilung, Meldung und Kündigungsschutz der Teilzeit (§§ 15f, 15g)

Keine Rechtsauskunft. Siehe README.

Annahme (§ 1, nicht geprüft): Die Bedienstete steht in einem Dienstverhältnis zum Land, zu einer Gemeinde oder einem
Gemeindeverband in Niederösterreich und ist nicht in einem Betrieb tätig; keine Ausnahme des § 1 Abs 3 greift.

Fassung: RIS, Landesrecht Niederösterreich, NÖ Mutterschutz-Landesgesetz, Gesetzesnummer 20000554, Abruf am 28. Dezember 2026,
Fassung am 29. Dezember 2026. Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Dokumentnummern:
§ 15f (`LNO40057644`), § 15g (`LNO40057645`), beide seit 18. August 2021.

Zitate (Wortlaut der Fassung):
* **§ 15f Abs 4**: „Die gemäß Abs. 3 Z 1 und 2 mögliche Dauer der Teilzeitarbeit verringert sich um die Anzahl der Monate in denen
  auch der andere Elternteil Teilzeitbeschäftigung in Anspruch nimmt.“
* **§ 15f Abs 5**: „Die gemäß Abs. 3 Z 2 mögliche Dauer der Teilzeitarbeit verlängert oder verkürzt sich um die Anzahl der Monate,
  in denen ein Elternteil vor Vollendung des ersten Lebensjahres des Kindes Karenzurlaub nicht oder über die Vollendung des ersten
  Lebensjahres hinaus Karenzurlaub in Anspruch nimmt.“
* **§ 15g Abs 1**: „Die Adoptiv- oder Pflegemutter hat Anspruch auf Teilzeitbeschäftigung im doppelten Ausmaß der Anzahl der nicht in
  Anspruch genommenen Monate eines Karenzurlaubes gemäß § 15c.“

Zählweise: Monate wie in `NOeVKG.Karenzurlaub.fristEnde`. Die Monate, die von der möglichen Dauer abgezogen oder dazugezählt
werden, verschieben das Ende (Lesart). Die COVID-19-Gesetze des Frühjahrs 2020 betreffen Fristen vor Behörden und Gerichten, nicht die Meldungen an den
Dienstgeber. Welche Monate ‚nicht in Anspruch genommen‘ sind, ob also auch die Monate des
Beschäftigungsverbotes nach der Geburt dazu zählen, sagt Abs 5 nicht; die Zahl ist eine Eingabe.

Rechtsprechung: RIS-Abfragen am 30. Dezember 2026 nach ‚NÖ Mutterschutz-Landesgesetz‘ (VwGH) und ‚MSchLG‘ (VwGH, LVwG, VfGH) sowie
‚Mutterschutz-Landesgesetz‘ (LVwG): Die Treffer betreffen den Geltungsbereich (§ 1) und eine Regelung über den Rückersatz von
Ausbildungskosten, keine der hier gerechneten Bestimmungen. Der VfGH wurde nach dem vollen Titel nicht abgefragt.

## Geltungsbeginn

§§ 15f und 15g stehen in der gerechneten Fassung seit 18. August 2021; die Vorfassungen bis 17. August 2021 (`LNO40003737`,
`LNO40003738`) nennen den Vater statt des anderen Elternteils, Fristen und Zahlen sind gleich. Die Funktionen über das Ende geben
davor `none`; Dauer, Teilung, Meldung und Kündigungsschutz kennen kein Datum.

## Befunde

* **Teilzeit des anderen Elternteils verkürzt den Anspruch Monat für Monat** (§ 15f Abs 4): ohne Karenz 48 Monate abzüglich der
  Monate des anderen (`teilzeit_dauer_beispiele`).
* **Ohne Verkürzung und Verlängerung ergibt sich das Ende, das schon `Mutterschutz.teilzeitEnde` rechnet**
  (`teilzeitEndeMit_ohne_anrechnung`).

## Nicht modelliert

* § 15f Abs 1 (günstigere Regelungen), Abs 8 (einmalige Bezüge).
* § 15f Abs 6 Satz 3 (ab wann die Teilzeit beginnen kann).
* § 15f Abs 7 Satz 1 Nachweis, dass der andere Elternteil keinen Karenzurlaub nimmt: nur als Eingabe.
* § 15g Abs 2 (Beginnzeitpunkte), Abs 3 ‚unverzüglich‘ beim Beginn mit der Annahme, Abs 4 (Verweis auf § 15f).
-/

-- Modultabelle: §§ 15f Abs 2 bis 7, 9, 10 und 15g Abs 1 NÖ MSchLG (Teilzeit), keine Entscheidung | `teilzeit_dauer_beispiele`, `teilzeitEndeMit_ohne_anrechnung`

namespace AustrianLawLean.NoeMSchLG.Teilzeit

open AustrianLawLean.Grundlagen
open AustrianLawLean.NOeVKG.Karenzurlaub
open AustrianLawLean.NOeVKG.Teilzeit

/-! ## Dauer (§ 15f Abs 3 bis 5)

@nicht-modelliert 20000554/p15f@LNO40057644/abs1: günstigere Regelungen bleiben unberührt; welche, ist Sache anderer Vorschriften.
@nicht-modelliert 20000554/p15f@LNO40057644/abs8: Höhe der einmaligen Bezüge, Besoldungsrecht.
-/

/-- § 15f Abs 3 bis 5: Bis zum Ablauf welchen Lebensmonates kann die Teilzeit dauern? Mit Karenz 36 Monate, ohne 48; abzüglich der
Monate, in denen auch der andere Elternteil Teilzeit nimmt (Abs 4; Lesart: alle Teilzeitmonate des anderen, nicht nur die gleichzeitigen); mit Karenz dazu die Monate vor dem ersten Geburtstag ohne
Karenz (`ohneKarenzImErstenJahr`) und abzüglich der Monate Karenz über den ersten Geburtstag hinaus (`ueberErstesJahr`, Abs 5).
`none` für unmögliche Eingaben: mehr als zwölf Monate auf einer Seite, beides zugleich, ohne Karenz eine Abs-5-Angabe, mehr
Teilzeitmonate des anderen als die Grundfrist.

@key 20000554/p15f@LNO40057644/abs3
@key 20000554/p15f@LNO40057644/abs4
@key 20000554/p15f@LNO40057644/abs5 -/
def dauerBisMonat (karenzGenommen : Bool) (andererTeilzeit ohneKarenzImErstenJahr ueberErstesJahr : Nat) : Option Nat :=
  let basis := if karenzGenommen then 36 else 48
  if basis < andererTeilzeit || 12 < ohneKarenzImErstenJahr || 12 < ueberErstesJahr
      || (0 < ohneKarenzImErstenJahr && 0 < ueberErstesJahr)
      || (!karenzGenommen && (0 < ohneKarenzImErstenJahr || 0 < ueberErstesJahr)) then none
  else some (basis - andererTeilzeit + ohneKarenzImErstenJahr - ueberErstesJahr)

theorem teilzeit_dauer_beispiele :
    dauerBisMonat false 0 0 0 = some 48 ∧ dauerBisMonat false 12 0 0 = some 36 ∧ dauerBisMonat true 0 0 0 = some 36 ∧
    dauerBisMonat true 6 0 0 = some 30 ∧ dauerBisMonat true 0 4 0 = some 40 ∧ dauerBisMonat true 0 0 6 = some 30 ∧
    dauerBisMonat true 37 0 0 = none ∧ dauerBisMonat false 0 1 0 = none ∧ dauerBisMonat true 0 1 1 = none := by decide +kernel

/-- Der letzte Tag der Teilzeit nach `dauerBisMonat`, `none` für Geburten vor dem 18. August 2021. -/
def teilzeitEndeMit (geburt : Datum) (karenzGenommen : Bool) (andererTeilzeit ohneKarenz ueber : Nat) : Option Datum :=
  match dauerBisMonat karenzGenommen andererTeilzeit ohneKarenz ueber with
  | none => none
  | some m => if Datum.lt geburt geltungsbeginnElternteil then none else some (fristEnde geburt m)

example : teilzeitEndeMit ⟨2027, 3, 1⟩ false 12 0 0 = some ⟨2030, 2, 28⟩ ∧
    teilzeitEndeMit ⟨2027, 3, 1⟩ true 0 4 0 = some ⟨2030, 6, 30⟩ ∧ teilzeitEndeMit ⟨2021, 8, 17⟩ true 0 0 0 = none := by
  decide +kernel

/-- Ohne Teilzeit des anderen und ohne Verschiebung nach Abs 5 rechnet das Modell dasselbe Ende wie `Mutterschutz.teilzeitEnde`. -/
theorem teilzeitEndeMit_ohne_anrechnung (geburt : Datum) (k : Bool) :
    teilzeitEndeMit geburt k 0 0 0 = Mutterschutz.teilzeitEnde geburt k := by
  cases k <;> rfl

/-- § 15f Abs 2: Die Herabsetzung um mindestens zwei Fünftel ist `Mutterschutz.herabsetzungReicht`.

@key 20000554/p15f@LNO40057644/abs2 -/
def teilzeitAusmassReicht (herabsetzung normalzeit : Nat) : Bool := Mutterschutz.herabsetzungReicht herabsetzung normalzeit

example : teilzeitAusmassReicht 16 40 = true ∧ teilzeitAusmassReicht 15 40 = false := by decide +kernel

/-! ## Teilung und Mindestdauer (§ 15f Abs 6) -/

/-- § 15f Abs 6 Satz 1 und 2: Die Teilzeit kann einmal mit dem anderen Elternteil geteilt werden und muss mindestens zwei Monate
dauern. Die Liste sind die Teile der Mutter in ganzen Monaten. Ein Teil: entscheidet die Mindestdauer. Zwei Teile der Mutter:
`offen` (Lesart zu den zwei Monaten: je Teil; ob ‚einmal geteilt‘ auch Mutter, Vater, Mutter meint, sagt der Wortlaut nicht); drei und mehr: `nein`.

@key 20000554/p15f@LNO40057644/abs6 -/
def teilungTeilzeit (teileMonate : List Nat) : Wertung.Wertung :=
  if teileMonate.isEmpty || teileMonate.any (fun m => m < 2) || 2 < teileMonate.length then .nein
  else if teileMonate.length = 1 then .ja
  else .offen

example : teilungTeilzeit [2] = .ja ∧ teilungTeilzeit [1] = .nein ∧ teilungTeilzeit [2, 3] = .offen ∧ teilungTeilzeit [2, 3, 4] = .nein ∧
    teilungTeilzeit [] = .nein := by decide +kernel

/-! ## Meldung (§ 15f Abs 7) -/

/-- § 15f Abs 7 Satz 1: Zum frühestmöglichen Zeitpunkt: bis zum Ende der Frist nach § 4 Abs 1 (`schutzfristEnde`, rechnerisches
Ende) samt dem Nachweis, dass der andere keine Karenz nimmt. Ob und wie ein freier letzter Tag nach hinten rückt, hängt am Rahmen
`r` (Eingabe): zwischen den Lesarten `offen`. Vor 2000 `offen` (Tageszählung).

@key 20000554/p15f@LNO40057644/abs7 -/
def meldungFruehestens (r : Fristende.Regel) (k : Fristende.Fristkalender) (schutzfristEnde tag : Datum)
    (nachweisKeineKarenz : Bool) : Wertung.Wertung :=
  if !nachweisKeineKarenz then .nein
  else if schutzfristEnde.jahr < 2000 || tag.jahr < 2000 then .offen
  else (r.ende k schutzfristEnde.toTag).rechtzeitig tag.toTag

/- Ende der Frist am Samstag, 1. Mai 2027: nach Art 5 EuFrÜb bis Montag, 3. Mai. -/
example : meldungFruehestens .art5 Fristende.kalender2026 ⟨2027, 5, 1⟩ ⟨2027, 5, 3⟩ true = .ja ∧
    meldungFruehestens .art5 Fristende.kalender2026 ⟨2027, 5, 1⟩ ⟨2027, 5, 4⟩ true = .nein ∧
    meldungFruehestens .art5 Fristende.kalender2026 ⟨2027, 4, 26⟩ ⟨2027, 4, 26⟩ true = .ja ∧
    meldungFruehestens .art5 Fristende.kalender2026 ⟨2027, 4, 26⟩ ⟨2027, 4, 27⟩ true = .nein ∧
    meldungFruehestens .art5 Fristende.kalender2026 ⟨2027, 4, 26⟩ ⟨2027, 4, 1⟩ false = .nein := by decide +kernel

/-- § 15f Abs 7 Satz 2: Im Anschluss an einen Karenzurlaub oder eine Teilzeit des anderen: spätestens drei Monate vor deren Ende,
bei einem Karenzurlaub von weniger als drei Monaten (`karenzBeginn` gesetzt) spätestens zwei Monate davor.

@key 20000554/p15f@LNO40057644/abs7 -/
def meldungAnschluss (karenzBeginn : Option Datum) (vorherEnde tag : Datum) : Wertung.Wertung :=
  match karenzBeginn with
  | some b => spaetestensMonateVor (if Datum.le (fristEnde b 3) vorherEnde then 3 else 2) vorherEnde tag
  | none => spaetestensMonateVor 3 vorherEnde tag

example : meldungAnschluss none ⟨2027, 6, 1⟩ ⟨2027, 3, 1⟩ = .ja ∧ meldungAnschluss none ⟨2027, 6, 1⟩ ⟨2027, 3, 2⟩ = .nein ∧
    meldungAnschluss (some ⟨2027, 5, 1⟩) ⟨2027, 6, 1⟩ ⟨2027, 4, 1⟩ = .ja ∧
    meldungAnschluss (some ⟨2027, 5, 1⟩) ⟨2027, 6, 1⟩ ⟨2027, 4, 2⟩ = .nein := by decide +kernel

/-! ## Kündigungsschutz (§ 15f Abs 9 und 10) -/

/-- § 15f Abs 9: Beim Anschluss an eine Karenz oder an eine Teilzeit des anderen beginnt der Schutz mit der Bekanntgabe, frühestens
vier Monate vor dem Antritt.

@key 20000554/p15f@LNO40057644/abs9 -/
def teilzeitschutzBeginnMutter (bekanntgabe antritt : Datum) : Datum :=
  if Datum.le bekanntgabe (monateVor 4 antritt) then monateVor 4 antritt else bekanntgabe

example : teilzeitschutzBeginnMutter ⟨2027, 1, 1⟩ ⟨2028, 3, 1⟩ = ⟨2027, 11, 1⟩ ∧
    teilzeitschutzBeginnMutter ⟨2027, 12, 1⟩ ⟨2028, 3, 1⟩ = ⟨2027, 12, 1⟩ := by decide +kernel

/-- § 15f Abs 10: Ende vier Wochen nach dem Ende der Teilzeit.

@key 20000554/p15f@LNO40057644/abs10 -/
def teilzeitschutzEndeMutter (teilzeitEndeTag : Datum) : Datum := schutzEnde teilzeitEndeTag

example : teilzeitschutzEndeMutter ⟨2030, 2, 28⟩ = ⟨2030, 3, 28⟩ := by decide +kernel

/-! ## Adoptiv- und Pflegemutter (§ 15g Abs 1) -/

/-- § 15g Abs 1: Doppeltes Ausmaß der nicht genommenen Karenzmonate nach § 15c; dieselbe Rechnung wie § 12 Abs 1 NÖ VKUG.

@key 20000554/p15g@LNO40057645/abs1 -/
def adoptivmutterTeilzeitMonate (uebernahme : Datum) (nichtGenommeneMonate : Nat) : Option Nat :=
  adoptivTeilzeitMonate uebernahme nichtGenommeneMonate

example : adoptivmutterTeilzeitMonate ⟨2027, 3, 1⟩ 6 = some 12 ∧ adoptivmutterTeilzeitMonate ⟨2021, 8, 17⟩ 6 = none := by
  decide +kernel

/-! ## Meldung der Adoptiv- und Pflegemutter (§ 15g Abs 3) -/

/-- § 15g Abs 3: Im Anschluss an einen Karenzurlaub oder eine Teilzeit des anderen spätestens drei Monate, bei einem Karenzurlaub
unter drei Monaten spätestens zwei Monate vor dessen Ende: wortgleich mit § 15f Abs 7 Satz 2, daher dieselbe Rechnung. Der Beginn
mit der Annahme (‚unverzüglich‘) ist eine Wertung und nicht gerechnet.

@key 20000554/p15g@LNO40057645/abs3 -/
def meldungAdoptivmutterAnschluss (karenzBeginn : Option Datum) (vorherEnde tag : Datum) : Wertung.Wertung :=
  meldungAnschluss karenzBeginn vorherEnde tag

example : meldungAdoptivmutterAnschluss none ⟨2027, 6, 1⟩ ⟨2027, 3, 2⟩ = .nein := by decide +kernel

/-!
@nicht-modelliert 20000554/p15g@LNO40057645/abs2: nur die möglichen Zeitpunkte des Beginns, keine Frist und kein Betrag.
@nicht-modelliert 20000554/p15g@LNO40057645/abs4: ‚im Übrigen ist § 15f anzuwenden‘; Schutz und Teilung sind für das Adoptivkind nicht eigens geprüft.
-/

end AustrianLawLean.NoeMSchLG.Teilzeit
