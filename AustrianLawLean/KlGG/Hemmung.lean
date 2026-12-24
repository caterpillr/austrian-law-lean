import AustrianLawLean.KlGG.Pachtzins

/-!
# Kleingartengesetz: Hemmung der Verjährung bei anhängigem Pachtzinsverfahren (§ 5 Abs 4, § 11 Abs 6)

Quelle: RIS, Kleingartengesetz (KlGG), BGBl. Nr. 6/1959, Gesetzesnummer 10011324, CC BY 4.0.
Keine Rechtsauskunft. Siehe README.

**§ 5 Abs 4 Satz 2 KlGG** (NOR12146550): „Die Verjährung ist gehemmt, solange ein Verfahren zur Festsetzung der Höhe des
Pachtzinses anhängig ist.“ **§ 11 Abs 6 Satz 2 KlGG** (NOR12146556): „Die Verjährung ist gehemmt, solange ein Verfahren zur
Festsetzung der Höhe des Unterpachtzinses anhängig ist.“

## Geltungsbeginn

§§ 5 und 11 in der Fassung seit 22. März 1990. Die Regel über Verjährung und Hemmung stand schon seit 1959 wortgleich dort
(damals § 5 Abs 5 und § 11 Abs 7); die Funktionen brauchen darum keinen Stichtag.

## Rechtsprechung

Abfrage im RIS (Justiz, Norm ‚KlGG §5‘ 5 Treffer, ‚KlGG §11‘ 3, 24. 12. 2026): Die gelesenen Rechtssätze (darunter
**RS0117773**, 4 Ob 73/03v) entscheiden weder über Beginn noch über Ende der Hemmung.

## Lesarten

* COVID-Zeit: Reichte die Frist in die Zeit vom 22. März bis 30. April 2020 (§ 2 1. COVID-19-JuBG), wird aus `nein` ein
  `offen`, soweit 40 zusätzliche Tage reichen könnten (`covidOffen`). Ob und um wie viel sich die Frist verlängert, prüft das
  Modell nicht.

* Die Hemmung ist eine Fortlaufshemmung: Die noch offene Zeit läuft nach dem Verfahren weiter, das Ende rückt um die Tage, an
  denen das Verfahren anhängig war (ab der Leistung; auch um Tage nach dem rechnerischen Ende).
* Ob der erste und der letzte Tag der Anhängigkeit mitzählen, sagt der Text nicht: Das Modell rechnet beide Enden und gibt
  dazwischen `offen`.
* Beginnt das Verfahren erst nach dem rechnerischen Ende, aber noch vor dem nach § 903 ABGB oder Art 5 EuFrÜb verschobenen
  Ende, ist die Wirkung `offen`.

## Befunde

1. Läuft bei Ablauf der drei Jahre ein Festsetzungsverfahren, das innerhalb der Frist begonnen hat, verjährt der Anspruch an
   keinem Tag (`anhaengig_nie_verjaehrt`). Ein nach Ablauf begonnenes Verfahren ändert nichts (`spaetes_verfahren_wirkungslos`).
2. § 11 Abs 5 (Rückforderung überhöhter Ablöse, ein Jahr) nennt keine Hemmung; sie wird dort nicht angewendet (Lesart:
   Schweigen des Abs 5; `KlGG.Pachtzins.abloeseRueckforderbar`).

## Nicht modelliert

* Wann ein Verfahren anhängig wird und endet (Eingaben), und die allgemeinen Regeln der Hemmung und Unterbrechung des ABGB.
-/

-- Modultabelle: §§ 5 Abs 4 und 11 Abs 6 KlGG: Hemmung der Verjährung während eines Pachtzinsverfahrens | `anhaengig_nie_verjaehrt`, `spaetes_verfahren_wirkungslos`

namespace AustrianLawLean.KlGG.Hemmung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Ein Verfahren zur Festsetzung der Höhe des (Unter-)Pachtzinses: Beginn der Anhängigkeit und Ende (`none`: noch anhängig). -/
structure Verfahren where
  beginn : Datum
  ende : Option Datum
  deriving DecidableEq, Repr

/-- Das rechnerische Ende der drei Jahre als Tag. -/
def rechnerischesEnde (leistung : Datum) : Nat := (Datum.plusJahre leistung 3).toTag

/-- Tage der ganzen Anhängigkeit des Verfahrens (um sie rückt das Ende, auch wenn es erst nach dem rechnerischen Ende endet):
    `ende − beginn` Tage, also mit nur einem der beiden Randtage (`mitErstemUndLetztem = false`), oder einer mehr, also mit beiden
    (`true`). Ein vor der Leistung begonnenes Verfahren zählt erst ab der Leistung. -/
def hemmungsTage (leistung beginn ende : Datum) (mitErstemUndLetztem : Bool) : Nat :=
  ende.toTag - (max beginn.toTag leistung.toTag) + (if mitErstemUndLetztem then 1 else 0)

/-- Lief eine Frist zwischen dem 22. März und dem 30. April 2020 (Beginn `beginn` vor dem 30. April 2020 und letzter Tag
    `ende` ab 22. März 2020)? Dann kann sie sich nach § 2 1. COVID-19-JuBG um höchstens 40 Tage verlängert haben (vgl.
    `ABGB/VerjaehrungKurzeFristen.lean`); ob das für die Fristen des KlGG und des § 1097 ABGB gilt und um wie viel genau,
    prüft das Modell nicht. Für Daten vor 2000 sagt die Funktion nichts (`false`). -/
def imCovidZeitraum (beginn : Datum) (ende : Nat) : Bool :=
  2000 ≤ beginn.jahr && Datum.lt beginn ⟨2020, 4, 30⟩ && (⟨2020, 3, 22⟩ : Datum).toTag ≤ ende

/-- Macht aus einem `nein` ein `offen`, wenn die Frist in die COVID-Zeit reichte und auch 40 zusätzliche Tage den `stichtag`
    noch erfassen könnten. -/
def covidOffen (r : Fristende.Regel) (k : Fristende.Fristkalender) (beginn : Datum) (ende : Nat) (stichtag : Datum) :
    Wertung → Wertung
  | .nein => if imCovidZeitraum beginn ende && stichtag.toTag ≤ (r.ende k (ende + 40)).spaet then .offen else .nein
  | w => w

/-- § 5 Abs 4 Satz 1 und 2, § 11 Abs 6 Satz 1 und 2: Kann am `stichtag` noch zurückgefordert werden? `verfahren = none`: es
    gab kein Verfahren, dann wie `KlGG.Pachtzins.pachtzinsRueckforderbar`. Für Leistungen oder Verfahrensbeginn vor 2000
    rechnet das Modell nicht (`offen`): Die Tageszählung beginnt 2000. Reichte die Frist in die COVID-Zeit (`covidOffen`),
    wird aus `nein` ein `offen`. Lag der Verfahrensbeginn nach dem rechnerischen, aber noch vor dem verschobenen Ende, ist die
    Antwort `offen` nur bis zum um die Verfahrenstage verlängerten Ende.
    @key 10011324/p5/abs4/satz2, 10011324/p11/abs6/satz2 -/
def rueckforderbar (r : Fristende.Regel) (k : Fristende.Fristkalender) (leistung stichtag : Datum)
    (verfahren : Option Verfahren) : Wertung :=
  let ohne := Pachtzins.pachtzinsRueckforderbar r k leistung stichtag
  let e0 := rechnerischesEnde leistung
  let covid := fun (ende : Nat) => covidOffen r k leistung ende stichtag
  if leistung.jahr < 2000 then .offen
  else match verfahren with
  | none => covid (r.ende k e0).spaet ohne
  | some v =>
    if v.beginn.jahr < 2000 then .offen
    else if (r.ende k e0).spaet < v.beginn.toTag then covid (r.ende k e0).spaet ohne
    else if e0 < v.beginn.toTag then
      match v.ende with
        | none => if ohne = .ja then .ja else .offen
        | some e =>
          if e.toTag < v.beginn.toTag then .offen  -- unmögliche Eingabe
          else if ohne = .ja then .ja else
          let bis := (r.ende k (e0 + hemmungsTage leistung v.beginn e true)).spaet
          if stichtag.toTag ≤ bis then .offen else covid bis .nein
    else match v.ende with
      | none => .ja
      | some e =>
        if e.toTag < v.beginn.toTag then .offen  -- unmögliche Eingabe
        else if e.toTag < leistung.toTag then covid (r.ende k e0).spaet ohne
        else
          let frueh := (r.ende k (e0 + hemmungsTage leistung v.beginn e false)).frueh
          let spaet := (r.ende k (e0 + hemmungsTage leistung v.beginn e true)).spaet
          if stichtag.toTag ≤ frueh then .ja else if spaet < stichtag.toTag then covid spaet .nein else .offen

/-- Ohne Verfahren gilt die Frist ohne Hemmung. -/
theorem ohne_verfahren (r : Fristende.Regel) (k : Fristende.Fristkalender) (l s : Datum) (h : 2000 ≤ l.jahr)
    (hc : imCovidZeitraum l (r.ende k (rechnerischesEnde l)).spaet = false) :
    rueckforderbar r k l s none = Pachtzins.pachtzinsRueckforderbar r k l s := by
  cases hw : Pachtzins.pachtzinsRueckforderbar r k l s <;>
    simp [rueckforderbar, covidOffen, Nat.not_lt.mpr h, hc, hw]

/-- **§ 5 Abs 4 Satz 2:** Ist ein innerhalb der Frist begonnenes Verfahren noch anhängig, ist die Verjährung an keinem Tag
    eingetreten. -/
theorem anhaengig_nie_verjaehrt (r : Fristende.Regel) (k : Fristende.Fristkalender) (l s : Datum) (v : Verfahren)
    (hl : 2000 ≤ l.jahr) (hb : 2000 ≤ v.beginn.jahr) (h1 : v.beginn.toTag ≤ rechnerischesEnde l) (h2 : rechnerischesEnde l ≤ (r.ende k (rechnerischesEnde l)).spaet)
    (h3 : v.ende = none) : rueckforderbar r k l s (some v) = .ja := by
  have n1 : ¬ (r.ende k (rechnerischesEnde l)).spaet < v.beginn.toTag := Nat.not_lt.mpr (Nat.le_trans h1 h2)
  have n2 : ¬ rechnerischesEnde l < v.beginn.toTag := Nat.not_lt.mpr h1
  simp [rueckforderbar, Nat.not_lt.mpr hl, Nat.not_lt.mpr hb, n1, n2, h3]

/-- Ein erst nach dem verschobenen Ende begonnenes Verfahren ändert nichts. -/
theorem spaetes_verfahren_wirkungslos (r : Fristende.Regel) (k : Fristende.Fristkalender) (l s : Datum) (v : Verfahren)
    (hl : 2000 ≤ l.jahr) (hb : 2000 ≤ v.beginn.jahr) (h : (r.ende k (rechnerischesEnde l)).spaet < v.beginn.toTag)
    (hc : imCovidZeitraum l (r.ende k (rechnerischesEnde l)).spaet = false) :
    rueckforderbar r k l s (some v) = Pachtzins.pachtzinsRueckforderbar r k l s := by
  cases hw : Pachtzins.pachtzinsRueckforderbar r k l s <;>
    simp [rueckforderbar, covidOffen, Nat.not_lt.mpr hl, Nat.not_lt.mpr hb, h, hc, hw]

/-- Leistung am 10. Mai 2027, rechnerisches Ende 10. Mai 2030 (Freitag). Verfahren vom 1. März bis 30. März 2028 (29 oder 30
    Tage): Ende zwischen Samstag, 8. Juni 2030, das auf Dienstag, 11. Juni rückt (Pfingstmontag 10. Juni), und Sonntag,
    9. Juni, das ebenfalls auf den 11. Juni rückt. Ohne Verfahren wäre am 11. Juni verjährt; mit Verfahren noch nicht,
    am 12. Juni schon. Ein anhängiges Verfahren hält den Anspruch offen; ein nach Ablauf begonnenes nicht. -/
theorem klgg_hemmung_beispiel :
    let v : Verfahren := { beginn := ⟨2028, 3, 1⟩, ende := some ⟨2028, 3, 30⟩ }
    Pachtzins.pachtzinsRueckforderbar .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 10⟩ ⟨2030, 6, 11⟩ = .nein ∧
    rueckforderbar .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 10⟩ ⟨2030, 6, 11⟩ (some v) = .ja ∧
    rueckforderbar .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 10⟩ ⟨2030, 6, 12⟩ (some v) = .nein ∧
    rueckforderbar .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 10⟩ ⟨2035, 1, 1⟩
      (some { beginn := ⟨2029, 1, 1⟩, ende := none }) = .ja ∧
    rueckforderbar .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 10⟩ ⟨2035, 1, 1⟩
      (some { beginn := ⟨2030, 6, 1⟩, ende := none }) = .nein := by
  decide +kernel

/-- COVID-Zeit, Sperre vor 2000 und Verfahrensbeginn nach dem rechnerischen Ende: Leistung am 10. Mai 2017, die drei Jahre
    liefen im Frühjahr 2020, am 1. Juni 2020 ist die Antwort `offen`, 2021 `nein`. Eine Leistung am 31. Dezember 1999 rechnet
    das Modell nicht, eine am 1. Jänner 2000 schon. Ein Verfahren vom 11. bis 14. Mai 2030, das am Tag
    nach dem rechnerischen Ende beginnt, hilft 2035 nicht mehr. -/
example :
    rueckforderbar .zivilrecht Pachtzins.beispielKalender ⟨2017, 5, 10⟩ ⟨2020, 6, 1⟩ none = .offen ∧
    rueckforderbar .zivilrecht Pachtzins.beispielKalender ⟨2017, 5, 10⟩ ⟨2021, 1, 1⟩ none = .nein ∧
    rueckforderbar .zivilrecht Pachtzins.beispielKalender ⟨1999, 12, 31⟩ ⟨2027, 1, 4⟩ none = .offen ∧
    rueckforderbar .zivilrecht Pachtzins.beispielKalender ⟨2000, 1, 1⟩ ⟨2027, 1, 4⟩ none = .nein ∧
    rueckforderbar .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 10⟩ ⟨2035, 1, 1⟩
      (some { beginn := ⟨2030, 5, 11⟩, ende := some ⟨2030, 5, 14⟩ }) = .nein := by
  decide +kernel

/-- Unmögliche Eingabe (Ende vor Beginn) bei einem Beginn zwischen rechnerischem und verschobenem Ende: Leistung am 11. Mai 2027,
    rechnerisches Ende am Samstag, 11. Mai 2030, Verfahrensbeginn am Sonntag, 12. Mai: `offen`, nie `nein`. -/
example : rueckforderbar .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 11⟩ ⟨2030, 6, 1⟩
    (some { beginn := ⟨2030, 5, 12⟩, ende := some ⟨2030, 5, 1⟩ }) = .offen := by decide +kernel

-- Verfahrensbeginn am Sonntag, 12. Mai 2030 (zwischen rechnerischem und verschobenem Ende): anhängig bis zum Ende der Frist
-- zurückzufordern, danach offen. Endet es am 31. Mai, ist bis dahin offen, danach verjährt; Ende am selben Tag ist möglich.
example :
    let l : Datum := ⟨2027, 5, 11⟩
    let am := fun (s : Datum) (e : Option Datum) =>
      rueckforderbar .zivilrecht Pachtzins.beispielKalender l s (some { beginn := ⟨2030, 5, 12⟩, ende := e })
    am ⟨2030, 5, 1⟩ none = .ja ∧ am ⟨2030, 6, 1⟩ none = .offen ∧
    am ⟨2030, 5, 1⟩ (some ⟨2030, 5, 31⟩) = .ja ∧ am ⟨2030, 5, 31⟩ (some ⟨2030, 5, 31⟩) = .offen ∧
    am ⟨2030, 6, 3⟩ (some ⟨2030, 5, 31⟩) = .nein ∧ am ⟨2031, 1, 2⟩ (some ⟨2030, 5, 12⟩) = .nein ∧
    am ⟨2030, 5, 14⟩ (some ⟨2030, 5, 14⟩) = .offen := by
  decide +kernel

-- Verfahren innerhalb der Frist, 1. bis 5. März 2028 (4 oder 5 Tage): am 14. Mai 2030 noch zurückzufordern, am 15. offen, am
-- 16. verjährt. Ende am Tag des Beginns oder am Tag der Leistung ist möglich; Beginn vor 2000 rechnet das Modell nicht.
example :
    let am := fun (s b e : Datum) =>
      rueckforderbar .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 10⟩ s (some { beginn := b, ende := some e })
    am ⟨2030, 5, 14⟩ ⟨2028, 3, 1⟩ ⟨2028, 3, 5⟩ = .ja ∧ am ⟨2030, 5, 15⟩ ⟨2028, 3, 1⟩ ⟨2028, 3, 5⟩ = .offen ∧
    am ⟨2030, 5, 16⟩ ⟨2028, 3, 1⟩ ⟨2028, 3, 5⟩ = .nein ∧ am ⟨2030, 5, 10⟩ ⟨2028, 3, 1⟩ ⟨2028, 3, 1⟩ = .ja ∧
    am ⟨2030, 5, 10⟩ ⟨2028, 3, 5⟩ ⟨2028, 3, 1⟩ = .offen ∧ am ⟨2030, 5, 13⟩ ⟨2027, 1, 1⟩ ⟨2027, 5, 10⟩ = .offen ∧
    am ⟨2030, 5, 10⟩ ⟨1999, 1, 1⟩ ⟨2028, 3, 1⟩ = .offen := by
  decide +kernel

/-- Verfahren, das schon vor der Leistung endete: keine Wirkung. -/
theorem verfahren_vor_leistung :
    rueckforderbar .zivilrecht Pachtzins.beispielKalender ⟨2027, 5, 10⟩ ⟨2030, 5, 11⟩
      (some { beginn := ⟨2026, 1, 1⟩, ende := some ⟨2027, 1, 1⟩ }) = .nein := by
  decide +kernel

end AustrianLawLean.KlGG.Hemmung
