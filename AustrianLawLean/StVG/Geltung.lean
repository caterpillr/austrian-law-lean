import AustrianLawLean.Grundlagen.Datum

/-!
# Strafvollzugsgesetz: welcher Wortlaut gilt an welchem Tag (§ 181 StVG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. Strafvollzugsgesetz (StVG), BGBl. Nr. 144/1969,
Gesetzesnummer `10002135`. Die Strafvollzugsnovelle 2026 (BGBl. I Nr. 91/2026, kundgemacht am 29. Oktober 2026) trat mit
1. November 2026 in Kraft (§ 181 Abs 34 StVG); eine Übergangsbestimmung zu ihr steht weder in § 181 noch im Bundesgesetzblatt.
Die Verfahrenshilfe nach § 17 Abs 2 Z 1 und 2 StVG gilt in der heutigen Fassung seit 1. Juli 2026 (BGBl. I Nr. 43/2026).

Diese Weiche ist die gemeinsame Antwort aller Module der §§ 1 bis 24 auf die Frage, welcher Wortlaut an einem Tag gilt. Sie
rechnet für jede Regel nur ab dem ältesten Stand, den das Paket gelesen hat.

| Regel | ältester gelesener Stand | Wechsel | Bestimmung |
|---|---|---|---|
| § 1 Z 5 (Strafzeit, Reihung) | 1. 1. 1975 | 1. 11. 2026 | § 181 Abs 34 |
| § 4 (Auslieferung) | 1. 3. 1988 | 1. 11. 2026 | § 181 Abs 34 |
| § 6 (Aufschub aus anderen Gründen) | 1. 3. 2023 | 1. 11. 2026 | § 181 Abs 32 und 34 |
| § 7 (Zuständigkeit, Verfahren) | 1. 1. 2008 | 1. 11. 2026 | § 181 Abs 34 |
| §§ 9, 10, 15a bis 15c (Anstalt, Daten) | 25. 5. 2018 | 1. 11. 2026 | § 181 Abs 34 |
| §§ 16, 17, 18b (Vollzugsgericht) | 1. 1. 2014 (§ 181 Abs 26 nennt bei § 16 nur den Abs 3) | 1. 11. 2026 | § 181 Abs 26 und 34 |
| § 18c (Vollzugssenate) | 1. 1. 2026 | 1. 11. 2026 | § 181 Abs 33 und 34 |
| § 22 (Ordnungen und Befehle) | 18. 6. 2009 | 1. 11. 2026 | § 181 Abs 34 |
| § 17 Abs 2 (Verfahrenshilfe) | 1. 1. 2014 | 1. 7. 2026 | BGBl. I Nr. 43/2026 |

**Annahme:** Maßgeblich ist der Tag, an dem entschieden oder gehandelt wird, weil die Novelle 2026 keine Übergangsbestimmung
enthält (Lesart). Wo ein Vorgang vor dem 1. November 2026 begonnen hat und nach ihm weiterläuft, entscheidet das Fachmodul
selbst und gibt „offen“ aus, wenn das Gesetz nichts sagt.

## Rechtsprechung

Zu den Übergangsfragen der Strafvollzugsnovelle 2026 wurde in der Vorbereitung und in diesem Paket keine Entscheidung gefunden;
abgefragt sind die Rechtssätze zu den einzelnen Paragraphen (siehe die Fachmodule).

## Spannungen

Keine.

## Befunde

* **Ohne Übergangsregel zählt der Tag (`stvgFassungGrenzen`):** Der 31. Oktober 2026 führt zum früheren, der 1. November 2026 zum neuen Wortlaut.
* **Vor dem ältesten gelesenen Stand gibt es keine Antwort (`stvgFassungVorAltemStandOhneAntwort`):** Die Weiche liefert dann nichts, statt den heutigen Text zu unterstellen.

## Nicht modelliert

* Die Übergangsbestimmungen der §§ 181, 181a und 182 für die übrigen Paragraphen: `StVG.Uebergang`; die Stichtage stehen in den jeweiligen Modulen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 24 StVG, Übergang (§ 181 StVG: Wortlaut vor und nach der Strafvollzugsnovelle 2026) | `stvgFassungGrenzen`, `stvgFassungVorAltemStandOhneAntwort`

namespace AustrianLawLean.StVG.Geltung

open AustrianLawLean.Grundlagen

/-- Inkrafttreten der Strafvollzugsnovelle 2026 (§ 181 Abs 34). -/
def novelle2026 : Datum := ⟨2026, 11, 1⟩

/-- Ältester gelesener Stand je Regel (Tabelle im Modulkopf). -/
def standP1 : Datum := ⟨1975, 1, 1⟩
def standP4 : Datum := ⟨1988, 3, 1⟩
def standP6 : Datum := ⟨2023, 3, 1⟩
def standP7 : Datum := ⟨2008, 1, 1⟩
def standP9 : Datum := ⟨2018, 5, 25⟩
def standP16 : Datum := ⟨2014, 1, 1⟩
def standP18c : Datum := ⟨2026, 1, 1⟩
def standP22 : Datum := ⟨2009, 6, 18⟩

/-- Früherer oder heutiger Wortlaut. -/
inductive Fassung where
  /-- Wortlaut vor dem Wechsel. -/
  | alt
  /-- Wortlaut ab dem Wechsel. -/
  | neu
  deriving DecidableEq, Repr

/-- Welcher Wortlaut gilt am Tag `tag` für eine Regel, deren ältester gelesener Stand `aeltesterStand` ist und deren Wortlaut mit
    `wechsel` neu wurde? Vor dem ältesten Stand gibt es keine Antwort. -/
def fassungAb (aeltesterStand wechsel tag : Datum) : Option Fassung :=
  if Datum.lt tag aeltesterStand then none
  else if Datum.lt tag wechsel then some .alt
  else some .neu

/-- Die Weiche für die Regeln, die mit der Strafvollzugsnovelle 2026 neu gefasst wurden (§ 181 Abs 34). -/
def fassung (aeltesterStand tag : Datum) : Option Fassung := fassungAb aeltesterStand novelle2026 tag

/-- Die Tageszählung des Projekts (`Datum.toTag`) beginnt am 1. Jänner 2000; davor zählt sie falsch. -/
def tageszaehlungBeginn : Datum := ⟨2000, 1, 1⟩

/-- Liegen alle Daten nicht vor dem 1. Jänner 2000? Nur dann rechnet eine Funktion mit Tageszahlen; sonst gibt sie keine Antwort. -/
def tageRechenbar (daten : List Datum) : Bool := daten.all fun d => !Datum.lt d tageszaehlungBeginn

/-- Verfahrenshilfe nach § 17 Abs 2 Z 1 und 2 StVG: Der heutige Wortlaut gilt seit 1. Juli 2026. -/
def verfahrenshilfeAb : Datum := ⟨2026, 7, 1⟩

/-- Der Wechsel liegt am 1. November 2026: Der Vortag zählt noch zum früheren Wortlaut. -/
theorem stvgFassungGrenzen :
    fassung standP4 ⟨2026, 10, 31⟩ = some .alt ∧ fassung standP4 ⟨2026, 11, 1⟩ = some .neu
      ∧ fassungAb standP16 verfahrenshilfeAb ⟨2026, 6, 30⟩ = some .alt ∧ fassungAb standP16 verfahrenshilfeAb ⟨2026, 7, 1⟩ = some .neu := by
  decide

/-- Vor dem ältesten gelesenen Stand liefert die Weiche nichts. -/
theorem stvgFassungVorAltemStandOhneAntwort :
    fassung standP6 ⟨2023, 2, 28⟩ = none ∧ fassung standP6 ⟨2023, 3, 1⟩ = some .alt ∧ fassung standP18c ⟨2025, 12, 31⟩ = none := by
  decide

/-- Jeder älteste Stand ist der erste Tag mit Antwort: der Vortag liefert nichts, der Tag selbst den früheren Wortlaut. -/
theorem stvgStandGrenzen :
    fassung standP1 ⟨1974, 12, 31⟩ = none ∧ fassung standP1 ⟨1975, 1, 1⟩ = some .alt
      ∧ fassung standP4 ⟨1988, 2, 29⟩ = none ∧ fassung standP4 ⟨1988, 3, 1⟩ = some .alt
      ∧ fassung standP7 ⟨2007, 12, 31⟩ = none ∧ fassung standP7 ⟨2008, 1, 1⟩ = some .alt
      ∧ fassung standP9 ⟨2018, 5, 24⟩ = none ∧ fassung standP9 ⟨2018, 5, 25⟩ = some .alt
      ∧ fassung standP16 ⟨2013, 12, 31⟩ = none ∧ fassung standP16 ⟨2014, 1, 1⟩ = some .alt
      ∧ fassung standP18c ⟨2026, 1, 1⟩ = some .alt
      ∧ fassung standP22 ⟨2009, 6, 17⟩ = none ∧ fassung standP22 ⟨2009, 6, 18⟩ = some .alt := by
  decide

/-- Der erste Tag der Tageszählung ist rechenbar, der Vortag nicht; ein einziges frühes Datum genügt. -/
theorem stvgTageRechenbar :
    tageRechenbar [] = true ∧ tageRechenbar [⟨2000, 1, 1⟩] = true ∧ tageRechenbar [⟨1999, 12, 31⟩] = false
      ∧ tageRechenbar [⟨2026, 1, 1⟩, ⟨1999, 12, 31⟩] = false ∧ tageRechenbar [⟨1999, 12, 31⟩, ⟨2026, 1, 1⟩] = false := by decide

end AustrianLawLean.StVG.Geltung
