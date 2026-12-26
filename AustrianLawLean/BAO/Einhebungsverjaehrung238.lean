import AustrianLawLean.ABGB.VerjaehrungPfandDienstbarkeit
import AustrianLawLean.BAO.Fristen
import AustrianLawLean.BAO.Verjaehrung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Hemmung, Durchbrechung und Wiederaufleben bei der Verjährung (§§ 209 Abs 2, 209a Abs 3, 5, 6, 238 Abs 3 bis 6 BAO)

Fassung: RIS 26.12.2026, BAO (Gesetzesnummer `10003940`) § 209 (`NOR40178362`), § 209a (`NOR40205349`), § 238 (`NOR40246314`). CC BY 4.0.

Fassung: RIS 26.12.2026, ABGB (Gesetzesnummer `10001622`) § 1483 (`NOR12019229`). CC BY 4.0.

**§ 238 Abs 3:** „Die Verjährung ist gehemmt, solange a) die Einhebung oder zwangsweise Einbringung einer Abgabe innerhalb der letzten
sechs Monate der Verjährungsfrist wegen höherer Gewalt nicht möglich ist, oder b) die Einbringung auf Grund eines Aussetzungsantrages oder
einer Beschwerde gegen die Abweisung eines Aussetzungsantrages gemäß § 230 Abs. 2 oder 6 gehemmt ist, oder c) einer Revision gemäß § 30 des
Verwaltungsgerichtshofgesetzes 1985 – VwGG, BGBl. Nr. 10/1985, oder einer Beschwerde gemäß § 85 des Verfassungsgerichtshofgesetzes – VfGG,
BGBl. Nr. 85/1953, aufschiebende Wirkung zuerkannt ist.“

**§ 238 Abs 5:** „Wird ein Bescheid, mit dem eine Abgabenschuldigkeit gelöscht (§ 235) oder nachgesehen (§ 236) wird, innerhalb von drei
Jahren ab seiner Bekanntgabe (§ 97) abgeändert oder aufgehoben, so lebt dadurch der Abgabenanspruch wieder auf und beginnt die
Verjährungsfrist mit der Bekanntgabe des Abänderungs- oder Aufhebungsbescheides neu zu laufen.“

## Was das Modul rechnet

Das Ende der Festsetzungsverjährung bei höherer Gewalt (`festsetzungEndeMitHemmung`), die Bindung an den früheren Bescheid bei
Teilverjährung (`teilbetrag`), die Fälle, in denen die Verjährung nicht entgegensteht (`ersatzbescheidAbs5`, `ruecknahmeAbs6`), das Ende
der Einhebungsverjährung mit Hemmungen (`einhebungsEnde238`), Handpfand und bücherliche Eintragung (`einhebbarTrotzAblauf`,
`schutzDurchEintragung`) und das Wiederaufleben nach Löschung oder Nachsicht (`wiederaufleben`, `neuesEndeAbs5`). Die Fristdauern und die
Unterbrechungen stehen in `BAO.Verjaehrung`.

## Rechtsprechung

VwGH, abgefragt am 26. Dezember 2026 (Rechtssätze mit Text):
* **VwGH Ra 2019/16/0195** (ECLI:AT:VWGH:2021:RA2019160195.L06): »Aus der Bestimmung des § 230 Abs. 5 BAO, wonach bei Bewilligung einer
  Zahlungserleichterung nach § 212 leg. cit. während der Dauer des Zahlungsaufschubs Einbringungsmaßnahmen weder eingeleitet noch
  fortgesetzt werden dürfen, lässt sich keine Hemmung der Verjährungsfrist ableiten.«
* **VwGH Ra 2019/13/0010** (ECLI:AT:VWGH:2019:RA2019130010.L03): »Die Einhebungsverjährung ist gehemmt, solange die Einhebung der Abgabe
  ausgesetzt ist.«

## Befunde

* **Gerechnet** (`bao_zahlungserleichterung_hemmt_nicht`) — Eine bewilligte Zahlungserleichterung verlängert die Einhebungsverjährung
  nicht durch Hemmung; sie unterbricht sie nur.

**Annahmen:** Die Hemmungszeiträume liegen in zeitlicher Reihenfolge und überschneiden sich nicht. Ein Zeitraum, der erst nach dem (schon
verlängerten) Ende beginnt, hemmt nichts. Die Tage werden dem Fristende angehängt (ohne Verschieben auf einen Werktag). Bei Fristen in
Jahren ab einer Bekanntgabe ist ein Tag zwischen dem rechnerischen und dem nach § 108 Abs 3 BAO verschobenen Ende `offen`.

## Nicht modelliert

* § 238 Abs 1 Satz 2 (sinngemäße Anwendung des § 209a auf die Einhebung).
* Ob höhere Gewalt vorliegt und ob eine aufschiebende Wirkung zuerkannt ist (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 209 Abs 2, 209a Abs 3, 5, 6, 238 Abs 3 bis 6 BAO, Hemmung und Wiederaufleben | `bao_zahlungserleichterung_hemmt_nicht`

namespace AustrianLawLean.BAO.Einhebungsverjaehrung238

open AustrianLawLean.ABGB.VerjaehrungPfandDienstbarkeit (LesartPfand Pfandlage rest)
open AustrianLawLean.AVG.Fristen (Kalender kalender2026 Tag tagNr)
open AustrianLawLean.BAO.Fristen (rohEnde fristEnde)
open AustrianLawLean.BAO.Verjaehrung (Anspruch einhebungEnde einhebungSchritt)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Festsetzung (§§ 209 Abs 2, 209a) -/

/-- § 209 Abs 2: Die Verjährung ist gehemmt, solange die Geltendmachung innerhalb der letzten sechs Monate der Frist wegen höherer Gewalt
    nicht möglich ist. `hindernis`: Beginn und Ende der Unmöglichkeit. Gehemmt sind die Tage ab dem 1. Juli des Endjahres, wenn das
    Hindernis spätestens am 31. Dezember beginnt; die Grenze des § 209 Abs 3 bleibt. Ein Ende vor dem Beginn ergibt `none`.
    @key 10003940/p209/abs2 -/
def festsetzungEndeMitHemmung (a : Anspruch) (hindernis : Option (Datum × Datum)) : Option Tag :=
  let ende := tagNr a.relativesEndeJahr 12 31
  match hindernis with
  | none => some (min ende a.absoluteGrenze)
  | some (von, bis) =>
    if bis.lt von then none
    else
      let tage := if ende < von.toTag then 0 else bis.toTag + 1 - max von.toTag (tagNr a.relativesEndeJahr 7 1)
      some (min (ende + tage) a.absoluteGrenze)

/-- § 209a Abs 3: In einem an die Stelle eines früheren tretenden Bescheid darf für den verjährten Teil vom früheren Bescheid nicht
    abgewichen werden, sofern nicht Abs 1 oder 2 gilt. Das Ergebnis ist der Betrag dieses Teils.
    @key 10003940/p209a/abs3 -/
def teilbetrag (abs1oder2 verjaehrt : Bool) (frueherCent neuCent : Nat) : Nat :=
  if !abs1oder2 && verjaehrt then frueherCent else neuCent

/-- Ein Tag innerhalb von `n` Jahren ab `beginn`: bis zum rechnerischen Ende `ja`, bis zum verschobenen Ende (§ 108 Abs 3) `offen`,
    danach oder vor dem Beginn `nein`. -/
def innerhalbJahre (k : Kalender) (n : Nat) (beginn tag : Datum) : Wertung :=
  if tag.lt beginn then .nein
  else if tag.toTag ≤ rohEnde (.jahre n) beginn then .ja
  else if tag.toTag ≤ fristEnde k (.jahre n) beginn then .offen
  else .nein

/-- Was den aufgehobenen Bescheid beseitigt hat. -/
inductive Aufhebung where
  /-- Beschluss nach § 278, mit dem Tag der Bekanntgabe. -/
  | beschluss278 (bekanntgabe : Datum)
  /-- § 300, mit dem Ende der Frist nach § 300 Abs 1 lit b. -/
  | paragraph300 (fristende : Datum)
  deriving Repr

/-- § 209a Abs 5: Steht die Verjährung einem Erkenntnis nicht entgegen (`erkenntnisOffen`), so auch nicht dem Ersatzbescheid, wenn er
    binnen einem Jahr ab Bekanntgabe des Beschlusses oder in der Frist des § 300 Abs 1 lit b ergeht. `nein`: Abs 5 hilft nicht.
    @key 10003940/p209a/abs5 -/
def ersatzbescheidAbs5 (k : Kalender) (erkenntnisOffen : Bool) (a : Aufhebung) (ergeht : Datum) : Wertung :=
  if !erkenntnisOffen then .nein
  else match a with
    | .beschluss278 b => innerhalbJahre k 1 b ergeht
    | .paragraph300 e => Wertung.ofBool (decide (ergeht.toTag ≤ e.toTag))

/-- § 209a Abs 6: Wird Beschwerde oder Vorlageantrag nach der absoluten Verjährung zurückgenommen, steht die Verjährung der Festsetzung
    nicht entgegen, soweit die Abgabe hinterzogen ist und die Festsetzung binnen einem Jahr ab Zurücknahme erfolgt.
    @key 10003940/p209a/abs6 -/
def ruecknahmeAbs6 (k : Kalender) (a : Anspruch) (ruecknahme festsetzung : Datum) : Wertung :=
  if !a.hinterzogen || decide (ruecknahme.toTag ≤ a.absoluteGrenze) then .nein
  else innerhalbJahre k 1 ruecknahme festsetzung

/-! ## Einhebung (§ 238 Abs 3 bis 6) -/

/-- Ein Zeitraum, in dem die Einhebung behindert war. Beginn und Ende als Daten. -/
inductive Hindernis where
  /-- lit a: höhere Gewalt. -/
  | hoehereGewalt (von bis : Datum)
  /-- lit b: Hemmung nach § 230 Abs 2 oder 6 wegen eines Aussetzungsantrages oder der Beschwerde gegen seine Abweisung. -/
  | aussetzung (von bis : Datum)
  /-- lit c: aufschiebende Wirkung einer Revision oder Beschwerde an den VfGH. -/
  | aufschiebendeWirkung (von bis : Datum)
  /-- Eine andere Hemmung der Einbringung, etwa durch eine Zahlungserleichterung (§ 230 Abs 5). -/
  | sonstiges (von bis : Datum)
  deriving Repr

/-- Beginn und Ende. -/
def Hindernis.zeitraum : Hindernis → Datum × Datum
  | .hoehereGewalt v b | .aussetzung v b | .aufschiebendeWirkung v b | .sonstiges v b => (v, b)

/-- Die gehemmten Tage eines Hindernisses, angehängt an das bisherige Ende `cur`; `ab` ist der erste Tag der laufenden Frist, `gewaltAb`
    der erste Tag ihrer letzten sechs Monate. -/
def haenge (ab gewaltAb cur : Nat) (h : Hindernis) : Nat :=
  let v := h.zeitraum.1.toTag
  let b := h.zeitraum.2.toTag
  if cur < v then cur
  else match h with
    | .sonstiges _ _ => cur
    | .hoehereGewalt _ _ => cur + (b + 1 - max v gewaltAb)
    | _ => cur + (b + 1 - max v ab)

/-- § 238 Abs 1 bis 3 und 6: der letzte Tag der Einhebungsverjährung mit Unterbrechungen (Jahre) und Hemmungen, in zeitlicher Folge.
    Tage vor dem Neubeginn nach einer Unterbrechung zählen nicht. Ein Hindernis, das vor seinem Beginn endet, ergibt `none`. Gilt auch für
    die Ansprüche des § 207 Abs 4 (Abs 6).
    @key 10003940/p238/abs3/satz1, 10003940/p238/abs3/lita, 10003940/p238/abs3/litb, 10003940/p238/abs3/litc, 10003940/p238/abs6 -/
def einhebungsEnde238 (faelligJahr : Nat) (unterbrechungen : List Nat) (festsetzungEnde : Nat) (hindernisse : List Hindernis) :
    Option Tag :=
  if hindernisse.any (fun h => h.zeitraum.2.lt h.zeitraum.1) then none
  else
    let jahr := einhebungEnde faelligJahr unterbrechungen festsetzungEnde
    let ab := tagNr (einhebungSchritt unterbrechungen (unterbrechungen.length + 1) (faelligJahr + 5) - 4) 1 1
    some (hindernisse.foldl (haenge ab (tagNr jahr 7 1)) (tagNr jahr 12 31))

/-- Eine Zahlungserleichterung und andere nicht genannte Hemmungen der Einbringung hemmen die Verjährung nicht. -/
theorem bao_zahlungserleichterung_hemmt_nicht (j e : Nat) (u : List Nat) (v b : Datum) (h : b.lt v = false) :
    einhebungsEnde238 j u e [.sonstiges v b] = einhebungsEnde238 j u e [] := by
  simp [einhebungsEnde238, Hindernis.zeitraum, haenge, h]
  exact ite_self _

/-- § 238 Abs 4 Satz 1: Bei Sicherung durch Handpfand gilt § 1483 ABGB sinngemäß. Bis zum Fristende ist alles einhebbar, danach nur, was
    nach § 1483 bleibt (`lesart`: Wortlaut oder Rechtsprechung).
    @key 10003940/p238/abs4/satz1, 10001622/p1483/t1/satz1, 10001622/p1483/t1/satz2, 10001622/p1483/t1/satz3 -/
def einhebbarTrotzAblauf (lesart : LesartPfand) (ende heute : Tag) (p : Pfandlage) : Nat :=
  if heute ≤ ende then p.forderungCent else (rest lesart p).forderungBleibtCent

/-- § 238 Abs 4 Satz 2: Innerhalb von dreißig Jahren nach der bücherlichen Eintragung kann die seither eingetretene Verjährung gegen die
    gesicherte Forderung nicht eingewendet werden (`ja`); danach schützt diese Regel nicht.
    @key 10003940/p238/abs4/satz2 -/
def schutzDurchEintragung (k : Kalender) (eintragung geltendmachung : Datum) : Wertung :=
  innerhalbJahre k 30 eintragung geltendmachung

/-- § 238 Abs 5: Wird der Löschungs- oder Nachsichtsbescheid binnen drei Jahren ab Bekanntgabe abgeändert oder aufgehoben, lebt der
    Anspruch wieder auf.
    @key 10003940/p238/abs5 -/
def wiederaufleben (k : Kalender) (bekanntgabe aenderung : Datum) : Wertung := innerhalbJahre k 3 bekanntgabe aenderung

/-- § 238 Abs 5 Halbsatz 2: Die neue Frist läuft ab der Bekanntgabe des Änderungsbescheides (fünf Jahre, rechnerisch). -/
def neuesEndeAbs5 (aenderungBekanntgabe : Datum) : Tag := rohEnde (.jahre 5) aenderungBekanntgabe

/-! ## Beispiele -/

/-- § 209 Abs 2: Entstehung 2020, fünf Jahre, Ende 2025. Zehn Tage höhere Gewalt im Dezember schieben um zehn Tage; im Frühjahr nichts;
    ein Ende vor dem Beginn ist `none`; die absolute Grenze deckelt. -/
example :
    let a : Anspruch := { entstehung := ⟨2020, 12, 31⟩ }
    festsetzungEndeMitHemmung a none = some (tagNr 2025 12 31) ∧
    festsetzungEndeMitHemmung a (some (⟨2025, 12, 1⟩, ⟨2025, 12, 10⟩)) = some (tagNr 2026 1 10) ∧
    festsetzungEndeMitHemmung a (some (⟨2025, 6, 1⟩, ⟨2025, 6, 30⟩)) = some (tagNr 2025 12 31) ∧
    festsetzungEndeMitHemmung a (some (⟨2025, 6, 30⟩, ⟨2025, 7, 1⟩)) = some (tagNr 2026 1 1) ∧
    festsetzungEndeMitHemmung a (some (⟨2026, 1, 1⟩, ⟨2026, 1, 9⟩)) = some (tagNr 2025 12 31) ∧
    festsetzungEndeMitHemmung a (some (⟨2025, 12, 2⟩, ⟨2025, 12, 1⟩)) = none ∧
    festsetzungEndeMitHemmung a (some (⟨2025, 12, 1⟩, ⟨2035, 12, 10⟩)) = some a.absoluteGrenze := by
  decide +kernel

/-- § 209a Abs 3, 5 und 6. Beschluss am 10. März 2026 bekannt gegeben: ein Jahr. -/
example :
    teilbetrag false true 100 200 = 100 ∧ teilbetrag true true 100 200 = 200 ∧ teilbetrag false false 100 200 = 200 ∧
    ersatzbescheidAbs5 kalender2026 true (.beschluss278 ⟨2026, 3, 10⟩) ⟨2027, 3, 10⟩ = .ja ∧
    ersatzbescheidAbs5 kalender2026 true (.beschluss278 ⟨2026, 3, 10⟩) ⟨2027, 3, 11⟩ = .nein ∧
    ersatzbescheidAbs5 kalender2026 false (.beschluss278 ⟨2026, 3, 10⟩) ⟨2026, 4, 1⟩ = .nein ∧
    ersatzbescheidAbs5 kalender2026 true (.paragraph300 ⟨2026, 5, 1⟩) ⟨2026, 5, 1⟩ = .ja ∧
    ersatzbescheidAbs5 kalender2026 true (.paragraph300 ⟨2026, 5, 1⟩) ⟨2026, 5, 2⟩ = .nein ∧
    ruecknahmeAbs6 kalender2026 { entstehung := ⟨2010, 1, 1⟩, hinterzogen := true } ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ = .ja ∧
    ruecknahmeAbs6 kalender2026 { entstehung := ⟨2010, 1, 1⟩ } ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ = .nein ∧
    ruecknahmeAbs6 kalender2026 { entstehung := ⟨2020, 1, 1⟩, hinterzogen := true } ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ = .nein := by
  decide +kernel

/-- § 238 Abs 3: fällig 2020, Ende 2025. Aussetzung vom 1. bis 31. März 2025 schiebt um 31 Tage; höhere Gewalt zählt nur ab dem
    1. Juli; eine Zahlungserleichterung nicht; ein Zeitraum nach dem Ende nicht; vor dem Neubeginn nach einer Unterbrechung nicht. -/
example :
    einhebungsEnde238 2020 [] 2020 [] = some (tagNr 2025 12 31) ∧
    einhebungsEnde238 2020 [] 2020 [.aussetzung ⟨2025, 3, 1⟩ ⟨2025, 3, 31⟩] = some (tagNr 2026 1 31) ∧
    einhebungsEnde238 2020 [] 2020 [.aufschiebendeWirkung ⟨2025, 3, 1⟩ ⟨2025, 3, 31⟩] = some (tagNr 2026 1 31) ∧
    einhebungsEnde238 2020 [] 2020 [.hoehereGewalt ⟨2025, 6, 1⟩ ⟨2025, 7, 10⟩] = some (tagNr 2026 1 10) ∧
    einhebungsEnde238 2020 [] 2020 [.hoehereGewalt ⟨2025, 3, 1⟩ ⟨2025, 3, 31⟩] = some (tagNr 2025 12 31) ∧
    einhebungsEnde238 2020 [] 2020 [.sonstiges ⟨2025, 3, 1⟩ ⟨2025, 3, 31⟩] = some (tagNr 2025 12 31) ∧
    einhebungsEnde238 2020 [] 2020 [.aussetzung ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩] = some (tagNr 2025 12 31) ∧
    einhebungsEnde238 2020 [2023] 2020 [.aussetzung ⟨2022, 1, 1⟩ ⟨2022, 12, 31⟩] = some (tagNr 2028 12 31) ∧
    einhebungsEnde238 2020 [] 2020 [.aussetzung ⟨2025, 3, 2⟩ ⟨2025, 3, 1⟩] = none := by
  decide +kernel

/-- § 238 Abs 4 und 5: Handpfand, 30 Jahre ab Eintragung, drei Jahre ab Löschung und neue Frist. -/
example :
    einhebbarTrotzAblauf .wortlaut 100 100 ⟨true, 1000, 600⟩ = 1000 ∧ einhebbarTrotzAblauf .wortlaut 100 101 ⟨true, 1000, 600⟩ = 600 ∧
    einhebbarTrotzAblauf .rechtsprechung 100 101 ⟨true, 1000, 600⟩ = 0 ∧
    schutzDurchEintragung kalender2026 ⟨2000, 3, 10⟩ ⟨2030, 3, 10⟩ = .ja ∧
    schutzDurchEintragung kalender2026 ⟨2000, 3, 10⟩ ⟨2030, 3, 12⟩ = .nein ∧
    wiederaufleben kalender2026 ⟨2026, 3, 10⟩ ⟨2029, 3, 10⟩ = .ja ∧ wiederaufleben kalender2026 ⟨2026, 3, 10⟩ ⟨2029, 3, 13⟩ = .nein ∧
    wiederaufleben kalender2026 ⟨2026, 3, 10⟩ ⟨2026, 3, 9⟩ = .nein ∧ neuesEndeAbs5 ⟨2027, 3, 10⟩ = tagNr 2032 3 10 := by
  decide +kernel

/-- Ränder: Höhere Gewalt und Aussetzung am letzten Tag der Frist zählen; der verschobene letzte Tag (10. März 2030 ist ein Sonntag) ist
    offen; Zurücknahme erst nach der absoluten Grenze, Festsetzung binnen einem Jahr; vor dem Beginn der laufenden Frist zählt kein Tag. -/
example :
    festsetzungEndeMitHemmung { entstehung := ⟨2020, 12, 31⟩ } (some (⟨2025, 12, 31⟩, ⟨2025, 12, 31⟩)) = some (tagNr 2026 1 1) ∧
    schutzDurchEintragung kalender2026 ⟨2000, 3, 10⟩ ⟨2030, 3, 11⟩ = .offen ∧
    ruecknahmeAbs6 kalender2026 { entstehung := ⟨2010, 1, 1⟩, hinterzogen := true } ⟨2020, 1, 1⟩ ⟨2020, 1, 1⟩ = .nein ∧
    ruecknahmeAbs6 kalender2026 { entstehung := ⟨2010, 1, 1⟩, hinterzogen := true } ⟨2020, 1, 2⟩ ⟨2020, 1, 2⟩ = .ja ∧
    ruecknahmeAbs6 kalender2026 { entstehung := ⟨2010, 1, 1⟩, hinterzogen := true } ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ = .nein ∧
    einhebungsEnde238 2020 [] 2020 [.aussetzung ⟨2025, 12, 31⟩ ⟨2025, 12, 31⟩] = some (tagNr 2026 1 1) ∧
    einhebungsEnde238 2020 [] 2020 [.aussetzung ⟨2020, 12, 31⟩ ⟨2021, 1, 5⟩] = some (tagNr 2026 1 5) ∧
    einhebungsEnde238 2020 [2023] 2020 [.aussetzung ⟨2023, 12, 1⟩ ⟨2024, 1, 10⟩] = some (tagNr 2029 1 10) := by
  decide +kernel

end AustrianLawLean.BAO.Einhebungsverjaehrung238
