import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Zeitliche Geltung der Novelle BGBl. I Nr. 147/2022 im UbG (§ 42 Abs 5 und 6)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UbG (Gesetzesnummer `10002936`): § 42 (`NOR40254154`).

Zitate:
* **§ 42 UbG:**
  * § 42 Abs 5 Z 2: „Die §§ 2, 4, 6, 8 bis 11, §§ 13 bis 16, §§ 32 bis 37a, §§ 40, 40a, 40c, 40d Abs. 1 bis 3 und 40e sind auf Unterbringungen, Beschränkungen und Behandlungen anzuwenden, die nach dem 30. Juni 2023 begonnen werden.“
  * § 42 Abs 5 Z 3: „Die §§ 12 bis 16a, §§ 18 bis 20, 22 bis 31, §§ 36a, 38, 38a und 40b, §§ 40d Abs. 4 sowie 40h sind auf Verfahren anzuwenden, die nach dem 30. Juni 2023 anhängig werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Wiedergegeben ist nur Abs 5 Z 2 und Z 3; die übrigen Teile des
§ 42 sind nicht in diesem Modul.

## Rechtsprechung

Nicht abgefragt.

## Spannungen

### Zwei Anknüpfungen für die §§ 13 bis 16 und 36a

Die §§ 13 bis 16 und § 36a stehen sowohl in § 42 Abs 5 Z 2 (Unterbringungen, Beschränkungen und Behandlungen, die nach dem 30. Juni 2023 begonnen
werden) als auch in Z 3 (Verfahren, die nach dem 30. Juni 2023 anhängig werden). Beginnt die Unterbringung vor dem Stichtag und wird ein
Verfahren danach anhängig (oder umgekehrt), sagt der Wortlaut nicht, welche Anknüpfung im Ganzen gilt. `regime` gibt in
diesem Fall `.offen`.

### § 16a nur beim Verfahren

`regime`: Z 2 nennt „§§ 13 bis 16“, Z 3 dagegen „§§ 12 bis 16a“. Das Recht auf eine Vertrauensperson (§ 16a) steht also nach dem Wortlaut
nur in Z 3, obwohl es nicht von einem Verfahren abhängt.

## Befunde

**Annahmen:**

* **§§ 6, 9, 11, 32a, 32b, 34, 34a, 35 und 36** knüpfen allein an den Beginn der Unterbringung, Beschränkung oder Behandlung an (Z 2),
  die **§§ 16a, 18, 22 bis 31** allein an das Anhängigwerden des Verfahrens (Z 3); die §§ 13 bis 16 und § 36a an beides (siehe Spannungen).
* **§ 1, § 17 und § 29a** hat die Novelle nicht geändert (§ 17 und § 29a stehen nicht in Z 2 und Z 3); für sie gibt dieses Modul keine Antwort.
  Ihre älteren Übergangsregeln prüfen die Module, die sie rechnen.
* Der Stichtag ist der 30. Juni 2023: „nach dem 30. Juni 2023“ heißt ab dem 1. Juli 2023.
* Die alte Fassung wird nicht modelliert: Vor der Novelle gibt keine Funktion eine Antwort.

## Nicht modelliert

* Die übrigen Absätze und Ziffern des § 42; die alte Fassung; § 25 Abs 3 und § 29 Abs 2 Satz 3 haben nach Abs 6 einen eigenen Beginn
  (14. Juli 2023), der in `UbG.Verfahren` geprüft wird.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 42 Abs 5 Z 2 und Z 3 UbG (Übergang der Novelle 2022) | `ubgGeltung_grenztage`, `ubgGeltung_vertretung_gemischt`, `ubgGeltung_unbekannt_offen`, `ubgGeltung_nichtAnwendbar_keine_antwort`, `ubgGeltung_weiche_beispiele`

namespace AustrianLawLean.UbG.Geltung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Welche der beiden Anknüpfungen des § 42 Abs 5 für eine Bestimmung gilt. -/
inductive Anknuepfung where
  /-- Z 2: Beginn der Unterbringung, Beschränkung oder Behandlung. -/
  | ereignis
  /-- Z 3: Anhängigwerden des Verfahrens. -/
  | verfahren
  /-- Z 2 und Z 3 (§§ 13 bis 16 und 36a). -/
  | beides
  deriving DecidableEq, Repr

/-- Die Tatsachen, an die § 42 Abs 5 anknüpft. `none` heißt: nicht bekannt. -/
structure Lage where
  /-- Beginn der Unterbringung, Beschränkung oder Behandlung (Z 2). -/
  beginn : Option Datum
  /-- Tag, an dem das Verfahren anhängig wurde (Z 3). -/
  anhaengig : Option Datum
  deriving DecidableEq, Repr

/-- Der Stichtag des § 42 Abs 5 Z 2 und Z 3. -/
def stichtag : Datum := ⟨2023, 6, 30⟩

/-- „nach dem 30. Juni 2023“: unbekannt bleibt offen. -/
def nachStichtag : Option Datum → Wertung
  | none => .offen
  | some d => Wertung.ofBool (Datum.lt stichtag d)

/-- § 42 Abs 5 Z 2 und Z 3 UbG: Ist die neue Fassung anzuwenden? `.offen` heißt, dass es mit den bekannten Tatsachen und nach dem Wortlaut
    nicht entschieden ist. -/
def regime : Anknuepfung → Lage → Wertung
  | .ereignis, l => nachStichtag l.beginn
  | .verfahren, l => nachStichtag l.anhaengig
  | .beides, l =>
    match nachStichtag l.beginn, nachStichtag l.anhaengig with
    | .ja, _ => .ja
    | .nein, .nein => .nein
    | _, _ => .offen

/-- Ergebnis einer Funktion, die nur die neue Fassung rechnet. -/
inductive Zeitlich (α : Type) where
  /-- Die neue Fassung ist anzuwenden, die Antwort ist `x`. -/
  | geprueft (x : α)
  /-- Die neue Fassung ist nicht anzuwenden; die alte ist nicht modelliert. -/
  | nichtNeueFassung
  /-- Ob die neue Fassung anzuwenden ist, ist offen. -/
  | uebergangOffen
  deriving DecidableEq, Repr

/-- Die eine Weiche: Die Antwort `x` gibt es nur, wenn die neue Fassung anzuwenden ist. -/
def anwenden {α : Type} (a : Anknuepfung) (l : Lage) (x : α) : Zeitlich α :=
  match regime a l with
  | .ja => .geprueft x
  | .nein => .nichtNeueFassung
  | .offen => .uebergangOffen

/-- Eine Lage, in der Unterbringung und Verfahren nach dem Stichtag beginnen (für Beispiele). -/
def neu : Lage := ⟨some ⟨2024, 3, 4⟩, some ⟨2024, 3, 5⟩⟩

/-- § 42 Abs 5 Z 2: Am 30. Juni 2023 begonnen ist noch nicht „nach dem 30. Juni 2023“, am 1. Juli 2023 schon. -/
theorem ubgGeltung_grenztage :
    regime .ereignis ⟨some ⟨2023, 6, 30⟩, none⟩ = .nein ∧ regime .ereignis ⟨some ⟨2023, 7, 1⟩, none⟩ = .ja ∧
    regime .verfahren ⟨none, some ⟨2023, 6, 30⟩⟩ = .nein ∧ regime .verfahren ⟨none, some ⟨2023, 7, 1⟩⟩ = .ja := by
  decide

/-- § 42 Abs 5 Z 2 und Z 3: Für die §§ 13 bis 16 und 36a ist eine vor dem Stichtag begonnene Unterbringung mit späterem Verfahren offen; eine danach
    begonnene ist neu. -/
theorem ubgGeltung_vertretung_gemischt :
    regime .beides ⟨some ⟨2023, 6, 20⟩, some ⟨2023, 7, 3⟩⟩ = .offen ∧ regime .beides ⟨some ⟨2023, 7, 3⟩, none⟩ = .ja ∧
    regime .beides ⟨some ⟨2023, 6, 20⟩, some ⟨2023, 6, 21⟩⟩ = .nein := by
  decide

/-- Ohne bekanntes Datum gibt es keine Antwort, weder ja noch nein. -/
theorem ubgGeltung_unbekannt_offen (a : Anknuepfung) : regime a ⟨none, none⟩ = .offen := by
  cases a <;> rfl

/-- § 42 Abs 5: Ist die neue Fassung nicht anzuwenden oder ist das offen, kommt die Antwort der neuen Fassung nicht heraus. -/
theorem ubgGeltung_nichtAnwendbar_keine_antwort {α : Type} (a : Anknuepfung) (l : Lage) (x : α) (h : regime a l ≠ .ja) :
    anwenden a l x ≠ .geprueft x := by
  cases hr : regime a l <;> simp_all [anwenden]

/-- Die drei Ergebnisse der Weiche, je nach Lage. -/
theorem ubgGeltung_weiche_beispiele :
    anwenden .ereignis ⟨some ⟨2023, 7, 1⟩, none⟩ true = .geprueft true ∧
    anwenden .ereignis ⟨some ⟨2023, 6, 30⟩, none⟩ true = .nichtNeueFassung ∧
    anwenden .ereignis ⟨none, none⟩ true = .uebergangOffen := by
  decide

end AustrianLawLean.UbG.Geltung
