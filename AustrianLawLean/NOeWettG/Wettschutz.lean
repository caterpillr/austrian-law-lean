import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Wettgesetz: Wettkundenschutz und Bewilligung (§§ 4, 5, 8, 13, 15)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20001287, geltende Fassung am 29. Dezember 2026.
§ 4 (LNO40049309), § 5 (LNO40049310), § 8 (LNO40049313), § 13 (LNO40049318), § 15 (LNO40049320), alle ab 1. August 2020.

## Geltungsbeginn

Die genannten Fassungen gelten ab dem 1. August 2020. Jede Funktion nimmt den Stichtag und gibt davor `none`. Das Vorgängergesetz
(über die Tätigkeit der Totalisateure und Buchmacher) und § 31 sind nicht modelliert, außer § 31 Abs 6 (Mindestabstand).

Zitate (wörtlich, gekürzt mit …):
* **§ 4 Abs 1**: „Die Bewilligung ist für eine oder mehrere Betriebsstätten für die Dauer von längstens 10 Jahren zu erteilen.“
* **§ 4 Abs 2**: „… muss mehr als 100 m Gehweg (gemessen von der Mitte der Ein- und Ausgänge) betragen.“ Und: „Wettannahmestellen im Rahmen eines Tabakfachgeschäftes sind davon ausgenommen bzw. nicht zu berücksichtigen.“
* **§ 5 Abs 1 Z 3**: „… in der Höhe von € 150.000“ … „mit einer Gültigkeitsdauer von zumindest einem Jahr nachweist …“
* **§ 8 Abs 1 Z 1 und 2**: „Wetten mit Personen, die das 18. Lebensjahr noch nicht vollendet haben, 2. Wetten mit einem Wetteinsatz von mehr als € 500“ … „pro Wettabschluss …“
* **§ 8 Abs 2**: „Live-Wetten sind unzulässig; davon ausgenommen sind lediglich Wetten auf ein (numerisches) Zwischen- oder Endergebnis oder auf ein davon abgeleitetes Ergebnis oder darauf, welche Person bzw. welche Mannschaft als nächste ihren Wertungsstand verbessert …“
* **§ 13 Abs 2**: „Wetteinsätze an einem Wettterminal oder Wetteinsätze, die pro Wette den Betrag von € 100“ … „übersteigen, dürfen nur von Personen geleistet werden, die über eine gültige Wettkundenkarte …“
* **§ 15 Abs 1 Z 2 und 3**: „bei Wetteinsätzen als auch bei der Auszahlung von Wettgewinnen, die jeweils einen Geldbetrag von € 2.000“ … „übersteigen“ und „bei Geldtransfers im Sinne des Art. 3 Z 9 der Verordnung (EU) 2015/847 von mehr als € 1.000,--“.

## Lesarten

* **Bankgarantie.** „in der Höhe von € 150.000“ wird als Mindesthöhe gelesen. § 5 Abs 1 Z 3 verlangt außerdem die
  Garantie „eines in der Europäischen Union oder in einem nach dem Recht der Europäischen Union gleichgestellten Staates gelegenen
  Geldinstitutes“; ob das zutrifft, ist Eingabe.
* **Dauer.** „längstens 10 Jahren“ und „zumindest einem Jahr“ werden vom ersten Tag bis zum Jahrestag gerechnet. Ob der
  Jahrestag selbst noch bzw. erst der Vortag zählt, ist `offen`.
* **„darf nur“.** § 13 Abs 2 nennt eine notwendige Bedingung. Die Funktionen sagen deshalb, ob eine Regel entgegensteht oder
  eine Pflicht entsteht, nie, dass eine Wette erlaubt ist.

## Rechtsprechung

* Keine Entscheidung zu §§ 4, 5, 8, 13 oder 15 gefunden (Suche nach dem Gesetz ‚WettG NÖ 2020‘, Stand 29. Dezember 2026:
  Vwgh 0, Lvwg 2, Vfgh 0, Justiz 0).

## Befunde

* Am Schalter liegt die Kartenschwelle (100 Euro) unter dem Höchsteinsatz (500 Euro): Wer ohne Karte setzt, erreicht das
  Einsatzverbot nie (`ohne_karte_unter_hoechsteinsatz`).

## Nicht modelliert

* §§ 1 bis 3 (Geltungsbereich mit Ausnahmen, Verweise auf Bundesgesetze, Begriffsbestimmungen): Die Funktionen setzen voraus,
  dass eine Tätigkeit unter das Gesetz fällt.
* § 6 (Erlöschen der Bewilligung, etwa durch Zeitablauf, Verzicht, Tod oder Ablauf der Bankgarantie): nicht gerechnet.
* § 4 Abs 3 bis 10 (Bescheidinhalt, Anzeigen, Frist von sechs Wochen), § 5 Abs 1 Z 1, 2 und 4 bis 6, Abs 2 und 3
  (persönliche Voraussetzungen und Verlässlichkeit), § 8 Abs 1 Z 3 bis 9 (verbotene Gegenstände), § 13 Abs 1 und 3 bis 6
  (Ausweis, Karteninhalt, Sperren), § 15 Abs 1 Z 1, 4 und 5 und Abs 2.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 8, 13, 15, 31 NÖ Wettgesetz | `ohne_karte_unter_hoechsteinsatz`

namespace AustrianLawLean.NOeWettG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der modellierten Fassung der §§ 4, 5, 8, 13 und 15. -/
def schutzAb : Datum := ⟨2020, 8, 1⟩

/-- § 8 Abs 1 Z 1 und 2: Verboten ist die Wette mit Personen unter 18 Jahren oder mit mehr als 500 Euro Einsatz je
    Wettabschluss. `alter` in vollendeten Jahren. `some false` heißt nur: diese zwei Verbote greifen nicht. -/
def verbotenAlterOderEinsatz (stichtag : Datum) (alter einsatzCent : Nat) : Option Bool :=
  if Datum.lt stichtag schutzAb then none else some (decide (alter < 18) || decide (50000 < einsatzCent))

/-- § 13 Abs 2: Braucht der Einsatz eine Wettkundenkarte? An einem Wettterminal immer, sonst über 100 Euro je Wette. -/
def karteNoetig (stichtag : Datum) (amTerminal : Bool) (einsatzCent : Nat) : Option Bool :=
  if Datum.lt stichtag schutzAb then none else some (amTerminal || decide (10000 < einsatzCent))

/-- Gegenstand einer Wette während eines laufenden Ereignisses (§ 8 Abs 2). -/
inductive LiveGegenstand where
  | zwischenOderEndergebnis
  | abgeleitetesErgebnis
  | naechsterWertungsstand
  | sonstiges
  deriving DecidableEq, Repr

/-- § 8 Abs 2: Ist die Wette als Live-Wette unzulässig? `some false` heißt nur das; die Verbote des Abs 1 bleiben. -/
def liveWetteUnzulaessig (stichtag : Datum) (g : LiveGegenstand) : Option Bool :=
  if Datum.lt stichtag schutzAb then none else some (decide (g = .sonstiges))

/-- § 15 Abs 1 Z 2: Lösen Einsatz oder Auszahlung die Sorgfaltspflichten aus (über 2 000 Euro)? `betragCent` ist bei
    zusammenhängenden Vorgängen deren Summe. `some false`: nur dieser Auslöser greift nicht. -/
def sorgfaltBetrag (stichtag : Datum) (betragCent : Nat) : Option Bool :=
  if Datum.lt stichtag schutzAb then none else some (decide (200000 < betragCent))

/-- § 15 Abs 1 Z 3: Löst ein Geldtransfer die Sorgfaltspflichten aus (mehr als 1 000 Euro)? `some false`: nur dieser Auslöser greift nicht. -/
def sorgfaltTransfer (stichtag : Datum) (betragCent : Nat) : Option Bool :=
  if Datum.lt stichtag schutzAb then none else some (decide (100000 < betragCent))

/-- § 4 Abs 1: Hält eine Bewilligung von `von` bis `ende` die Höchstdauer von 10 Jahren ein? `stichtag` ist der Tag der
    Erteilung. -/
def dauerZulaessig (stichtag von ende : Datum) : Option Wertung :=
  if Datum.lt stichtag schutzAb ∨ Datum.lt ende von then none
  else some (if Datum.lt ende (von.plusJahre 10) then .ja else if Datum.lt (von.plusJahre 10) ende then .nein else .offen)

/-- § 4 Abs 2 mit § 31 Abs 6: Steht der Mindestabstand (mehr als 100 m Gehweg zwischen Wettannahmestellen außerhalb des
    Veranstaltungsortes) nicht entgegen? `amVeranstaltungsort`: eine der beiden Wettannahmestellen liegt am Veranstaltungsort;
    `tabakfachgeschaeft`: eine der beiden liegt in einem Tabakfachgeschäft; `altbestand`: Die geprüfte Wettannahmestelle durfte
    beim Inkrafttreten nach dem alten Gesetz betrieben werden (Lesart: dann gilt der Abstand für sie nicht). -/
def abstandGewahrt (stichtag : Datum) (gehwegCm : Nat) (amVeranstaltungsort tabakfachgeschaeft altbestand : Bool) :
    Option Bool :=
  if Datum.lt stichtag schutzAb then none
  else some (amVeranstaltungsort || altbestand || tabakfachgeschaeft || decide (10000 < gehwegCm))

/-- § 5 Abs 1 Z 3: Reicht eine Bankgarantie (150 000 Euro, Gültigkeit von `von` bis `ende` zumindest ein Jahr)?
    Das Geldinstitut muss in der EU oder in einem nach EU-Recht gleichgestellten Staat liegen. -/
def garantieReicht (stichtag : Datum) (betragCent : Nat) (institutInEuOderGleichgestellt : Bool) (von ende : Datum) :
    Option Wertung :=
  if Datum.lt stichtag schutzAb ∨ Datum.lt ende von then none
  else some (if betragCent < 15000000 ∨ institutInEuOderGleichgestellt = false then .nein
    else if Datum.le (von.plusJahre 1) ende then .ja
    else if Datum.lt (ende.plusTage 1) (von.plusJahre 1) then .nein else .offen)

/-! ## Sätze und Beispiele -/

/-- Grenzen des Verbots: 17 Jahre verboten, 18 mit 500 Euro nicht, mit 500,01 Euro verboten; vor August 2020 keine Aussage. -/
example : verbotenAlterOderEinsatz ⟨2026, 12, 29⟩ 17 100 = some true ∧
    verbotenAlterOderEinsatz ⟨2026, 12, 29⟩ 18 50000 = some false ∧
    verbotenAlterOderEinsatz ⟨2026, 12, 29⟩ 18 50001 = some true ∧
    verbotenAlterOderEinsatz ⟨2020, 7, 31⟩ 17 100 = none := by decide

/-- Am Terminal braucht auch 1 Euro die Karte; am Schalter erst mehr als 100 Euro. -/
example : karteNoetig ⟨2026, 12, 29⟩ true 100 = some true ∧ karteNoetig ⟨2026, 12, 29⟩ false 10000 = some false ∧
    karteNoetig ⟨2026, 12, 29⟩ false 10001 = some true := by decide

example : liveWetteUnzulaessig ⟨2026, 12, 29⟩ .naechsterWertungsstand = some false ∧
    liveWetteUnzulaessig ⟨2026, 12, 29⟩ .sonstiges = some true := by decide

/-- Genau 2 000 Euro und genau 1 000 Euro lösen noch nichts aus. -/
example : sorgfaltBetrag ⟨2026, 12, 29⟩ 200000 = some false ∧ sorgfaltBetrag ⟨2026, 12, 29⟩ 200001 = some true ∧
    sorgfaltTransfer ⟨2026, 12, 29⟩ 100000 = some false ∧ sorgfaltTransfer ⟨2026, 12, 29⟩ 100001 = some true := by decide

example : dauerZulaessig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2036, 12, 31⟩ = some .ja ∧
    dauerZulaessig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2037, 1, 1⟩ = some .offen ∧
    dauerZulaessig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2037, 1, 2⟩ = some .nein := by decide

/-- Genau 100 m reichen nicht. -/
example : abstandGewahrt ⟨2026, 12, 29⟩ 10000 false false false = some false ∧
    abstandGewahrt ⟨2026, 12, 29⟩ 10001 false false false = some true ∧
    abstandGewahrt ⟨2026, 12, 29⟩ 5000 true false false = some true ∧
    abstandGewahrt ⟨2026, 12, 29⟩ 0 false true false = some true ∧
    abstandGewahrt ⟨2026, 12, 29⟩ 0 false false true = some true := by decide

/-- Dieselbe Garantie über 150 000 Euro: mit einer Bank in der EU ja, mit einer Bank außerhalb nein. -/
example : garantieReicht ⟨2027, 1, 1⟩ 15000000 true ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ = some .ja ∧
    garantieReicht ⟨2027, 1, 1⟩ 15000000 false ⟨2027, 1, 1⟩ ⟨2028, 1, 1⟩ = some .nein ∧
    garantieReicht ⟨2027, 1, 1⟩ 14999999 true ⟨2027, 1, 1⟩ ⟨2030, 1, 1⟩ = some .nein ∧
    garantieReicht ⟨2027, 1, 1⟩ 15000000 true ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ = some .offen ∧
    garantieReicht ⟨2027, 1, 1⟩ 15000000 true ⟨2027, 1, 1⟩ ⟨2027, 12, 30⟩ = some .nein := by decide

/-- Am 1. August 2020 gilt die Fassung schon; eine Garantie von nur einem Tag reicht nicht. -/
example : garantieReicht ⟨2020, 8, 1⟩ 15000000 true ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = some .nein := by decide

/-- Wer am Schalter ohne Karte setzt, liegt jedenfalls unter dem Verbotsbetrag von 500 Euro. -/
theorem ohne_karte_unter_hoechsteinsatz (s : Datum) (alter e : Nat) (ha : 18 ≤ alter)
    (h : karteNoetig s false e = some false) : verbotenAlterOderEinsatz s alter e = some false := by
  unfold karteNoetig at h
  unfold verbotenAlterOderEinsatz
  split at h
  · cases h
  · rename_i hs
    rw [ite_eq_right hs]
    simp only [Bool.false_or, Option.some.injEq, decide_eq_false_iff_not] at h
    simp only [Option.some.injEq, Bool.or_eq_false_iff, decide_eq_false_iff_not]
    omega

end AustrianLawLean.NOeWettG
