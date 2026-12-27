import AustrianLawLean.FSG.Klassen
import AustrianLawLean.FSG.Stichtag

/-!
# Lkw und Bus (§ 20 FSG)

C, D und BE setzen B voraus, die übrigen Anhängerklassen die Zugklasse, D die Erste Hilfe. Ein im Ausland erteilter C- oder D-Führerschein endet nach dem Umzug spätestens nach fünf Jahren.

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0: § 20 (`NOR40277410`), § 3 (`NOR40277332`) FSG, Gesetzesnummer `10012723`. Die Regel für ausländische Führerscheine (Abs 5) gilt in dieser Form seit dem 1. September 2026
(§ 43 Abs 36); davor nur für Führerscheine aus anderen EWR-Staaten, mit spätestens fünf Jahren (Vorfassung `NOR40172247`, gelesen ab dem 1. Oktober 2015). Die Altersstufen (Abs 2 und 3) rechnet `FSG/Mindestalter`, die
0,1-Promille-Grenze für C und D (Abs 4) `StVO/Alkohol`.

§ 3 Abs 1a FSG (Satz 2): „Eine Lenkberechtigung für die Klassen BE, C1E, CE, D1E und/oder DE darf nur erteilt werden, wenn der Führerscheinwerber bereits im Besitz der Klassen B, C1, C, D1 und/oder D ist.“

§ 20 Abs 5 FSG: „Die Gültigkeit einer im Ausland erteilten Lenkberechtigung für die Klasse C(C1) oder D(D1) endet im Fall einer Verlegung des Wohnsitzes (§ 5 Abs. 1 Z 1) nach Österreich zu dem im Ausstellungsstaat
vorgesehenen Zeitpunkt, ist jedoch im Führerschein entweder kein Ende der Gültigkeit eingetragen oder eine länger als fünfjährige Gültigkeitsdauer, von der noch fünf Jahre oder mehr übrig sind, so endet die Gültigkeit der
Lenkberechtigung spätestens fünf Jahre nach Verlegung des Wohnsitzes (§ 5 Abs. 1 Z 1) nach Österreich.“

## Rechtsprechung

Abgefragt am 27. 12. 2026: VwGH zur Norm „FSG 1997 §20“ (2 Rechtssätze, beide zu Abs 4), LVwG zur selben Norm (11 Treffer, die hier genannten gelesen).

* LVwG Wien 12. 4. 2023, VGW-131/024/4073/2023 (ECLI:AT:LVWGWI:2023:VGW.131.024.4073.2023, Volltext), zu Abs 5 der Vorfassung: Die Gültigkeit einer im anderen EWR-Staat erteilten C-Berechtigung endet spätestens fünf Jahre
  nach der Verlegung des Wohnsitzes ex lege; ein Feststellungsbescheid nach § 23 Abs 1 passt darauf nicht.

## Annahmen

* Die ausländische Berechtigung wurde vor der Verlegung des Wohnsitzes erteilt; ‚fünf Jahre‘ sind der gleiche Monatstag fünf Jahre später.
* **Lesart:** Die Voraussetzungen der Fünfjahresgrenze ergeben in dieser Fallkonstellation immer den früheren der beiden Tage (Ende im Ausstellungsstaat, fünf Jahre nach dem Umzug).
* Abs 5 nennt C, C1, D und D1, nicht die Anhängerklassen; für CE und DE gibt das Modell keine Antwort.

## Nicht modelliert

* @nicht-modelliert 10012723/p20/abs1/satz3: Reihenfolge der Prüfungen bei gleichzeitigen Anträgen.
* @nicht-modelliert 10012723/p20/abs1/satz4: Prüfung schon ab dem Alter für C1 oder D1, Erteilung erst mit dem Alter der Klasse; die Alter rechnet `FSG/Mindestalter`.
* @nicht-modelliert 10012723/p20/abs2: Alter für C und CE, gerechnet in `FSG/Mindestalter`.
* @nicht-modelliert 10012723/p20/abs3/z1: D mit 21 bei den Voraussetzungen des Abs 2 Z 3 und 4, gerechnet in `FSG/Mindestalter`.
* @nicht-modelliert 10012723/p20/abs3/z2: D mit 21 mit Fahrerqualifizierungsnachweis, gerechnet in `FSG/Mindestalter`.
* @nicht-modelliert 10012723/p20/abs3/satz2: Alter für D mit 21, gerechnet in `FSG/Mindestalter`.
* @nicht-modelliert 10012723/p20/abs4: 0,1 Promille für C und D, gerechnet in `StVO/Alkohol`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 20 FSG (Lkw und Bus: Vorbesitz, Erste Hilfe, ausländische C und D) | `fsg_vorbesitz_faelle`, `fsg_auslands_cd_grenzen`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Lastwagen20

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.FSG.Klassen (Klasse)

/-- § 20 Abs 1 Satz 1 und 2 und § 3 Abs 1a: Ist der nötige Vorbesitz da? C, C1, D, D1 und BE verlangen B, die übrigen Anhängerklassen die Zugklasse (C1E auch mit C, D1E auch mit D). `besitz`: vorhandene Klassen.
    `none`: Die Funktion beantwortet die Klasse nicht. Die übrigen Voraussetzungen der Erteilung sind nicht geprüft.

* @key 10012723/p20/abs1/satz1
* @key 10012723/p20/abs1/satz2 -/
def vorbesitzErfuellt (angestrebt : Klasse) (besitz : List Klasse) : Option Bool :=
  match angestrebt with
  | .C | .C1 | .D | .D1 | .BE => some (besitz.contains .B)
  | .CE => some (besitz.contains .C)
  | .C1E => some (besitz.contains .C || besitz.contains .C1)
  | .DE => some (besitz.contains .D)
  | .D1E => some (besitz.contains .D || besitz.contains .D1)
  | _ => none

/-- § 20 Abs 3 Satz 1: D und DE nur mit Ausbildung in Erster Hilfe.

* @key 10012723/p20/abs3/satz1 -/
def ersteHilfeNoetig (k : Klasse) : Bool := k = .D || k = .DE

/-- Das Ende im ausländischen Führerschein. -/
def spaetestens (ausland : Option Datum) (verlegt : Datum) : Datum :=
  let fuenf := verlegt.plusJahre 5
  match ausland with
  | some e => if Datum.lt e fuenf then e else fuenf
  | none => fuenf

/-- § 20 Abs 5: Bis wann gilt die ausländische Berechtigung der Klasse C, C1, D oder D1 nach dem Umzug nach Österreich? `none`: keine Antwort (andere Klasse, vor dem 1. Oktober 2015, oder vor dem 1. September 2026 eine
    Berechtigung aus einem Nicht-EWR-Staat). `ewr`: aus einem anderen EWR-Staat erteilt.

* @key 10012723/p20/abs5 -/
def endeAuslandsberechtigung (k : Klasse) (ewr : Bool) (ausland : Option Datum) (verlegt tag : Datum) : Option Datum :=
  if !(k = .C || k = .C1 || k = .D || k = .D1) then none
  else if Datum.lt tag ⟨2015, 10, 1⟩ then none
  else if Datum.lt tag ⟨2026, 9, 1⟩ && !ewr then none
  else some (spaetestens ausland verlegt)

/-- B für C, D und BE, die Zugklasse für die übrigen Anhänger; andere Klassen ohne Antwort. -/
theorem fsg_vorbesitz_faelle :
    vorbesitzErfuellt .C [.B] = some true ∧ vorbesitzErfuellt .C [] = some false ∧ vorbesitzErfuellt .C1 [.B] = some true ∧ vorbesitzErfuellt .D [.C] = some false ∧
    vorbesitzErfuellt .D1 [.B] = some true ∧ vorbesitzErfuellt .BE [.B] = some true ∧ vorbesitzErfuellt .BE [] = some false ∧
    vorbesitzErfuellt .CE [.B, .C] = some true ∧ vorbesitzErfuellt .CE [.B, .C1] = some false ∧ vorbesitzErfuellt .C1E [.C1] = some true ∧
    vorbesitzErfuellt .C1E [.C] = some true ∧ vorbesitzErfuellt .C1E [.B] = some false ∧ vorbesitzErfuellt .DE [.D] = some true ∧ vorbesitzErfuellt .DE [.D1] = some false ∧
    vorbesitzErfuellt .D1E [.D1] = some true ∧ vorbesitzErfuellt .D1E [.D] = some true ∧ vorbesitzErfuellt .D1E [.B] = some false ∧
    vorbesitzErfuellt .B [] = none ∧ vorbesitzErfuellt .A [.B] = none ∧
    ersteHilfeNoetig .D = true ∧ ersteHilfeNoetig .DE = true ∧ ersteHilfeNoetig .C = false := by
  decide

/-- Fünf Jahre, wenn der ausländische Führerschein später oder gar nicht endet; sonst sein Datum. Vor dem 1. September 2026 nur für EWR-Führerscheine. -/
theorem fsg_auslands_cd_grenzen :
    let v : Datum := ⟨2026, 9, 10⟩
    let t : Datum := ⟨2026, 9, 10⟩
    endeAuslandsberechtigung .C false (some ⟨2040, 1, 1⟩) v t = some ⟨2031, 9, 10⟩ ∧ endeAuslandsberechtigung .C false none v t = some ⟨2031, 9, 10⟩ ∧
    endeAuslandsberechtigung .D true (some ⟨2028, 1, 1⟩) v t = some ⟨2028, 1, 1⟩ ∧ endeAuslandsberechtigung .C1 true (some ⟨2031, 9, 10⟩) v t = some ⟨2031, 9, 10⟩ ∧
    endeAuslandsberechtigung .CE false none v t = none ∧ endeAuslandsberechtigung .B false none v t = none ∧
    endeAuslandsberechtigung .C false none v ⟨2026, 8, 31⟩ = none ∧ endeAuslandsberechtigung .C false none v ⟨2026, 9, 1⟩ = some ⟨2031, 9, 10⟩ ∧
    endeAuslandsberechtigung .D1 true none ⟨2019, 1, 1⟩ ⟨2026, 8, 31⟩ = some ⟨2024, 1, 1⟩ ∧ endeAuslandsberechtigung .C true none v ⟨2015, 9, 30⟩ = none := by
  decide +kernel

/-- Am 1. Oktober 2015 beginnt die Antwort. -/
theorem fsg_auslands_cd_stichtag : endeAuslandsberechtigung .C true none ⟨2015, 10, 1⟩ ⟨2015, 10, 1⟩ = some ⟨2020, 10, 1⟩ := by
  decide +kernel

end AustrianLawLean.FSG.Lastwagen20
