import AustrianLawLean.Grundlagen.Datum

/-!
# OÖ Landes-Vertragsbedienstetengesetz (OÖ LVBG): Jubiläumszuwendung (§ 28 Abs 2 bis 4)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000420, § 28 (`LOO40025405`, seit 27. 9. 2024; Vorfassung `LOO40022563`, 1. 8. 2021 bis 26. 9. 2024), Abruf vom 28. Dezember 2026.
Quelle aller Zitate: RIS, CC BY 4.0.

Zitate:
* **§ 28 Abs 2**: „nach jenem Teil des der Einstufung entsprechenden Monatsentgeltes und der Kinderbeihilfe zu bemessen, der dem
  durchschnittlichen Beschäftigungsausmaß im bisherigen Dienstverhältnis entspricht.“
* **§ 28 Abs 3**: „schließt die Zuerkennung einer Jubiläumszuwendung aus.“
* **§ 28 Abs 4**: „neun Jahre oder weniger, gebührt die Jubiläumszuwendung bei entsprechender Dienstleistung zum Auszahlungszeitpunkt
  aliquot gemäß nachstehender Tabelle“.

## Geltungsbeginn

Abs 2 bis 4 der Vorfassung stimmen mit der heutigen überein, soweit verglichen (Staffel Zeile für Zeile). `saetze` rechnet nach dem Tag
der Fälligkeit und gibt vor dem 1. August 2021 `none`; `bemessung` hat denselben Stichtag.

## Rechtsprechung

Abgefragt am 28. 12. 2026 im RIS nach der Norm (Justiz, VwGH, LVwG) zu § 28: je 0 Treffer. Nach Wortlaut in den Entscheidungstexten wurde nicht gesucht.

## Befunde

* **An jeder vollen Jahresgrenze zwischen eins und acht Jahren ist die Staffel doppeldeutig** („1 bis 2 Jahre“ und „bis 1 Jahr“ teilen
  den Endpunkt): Das Modell nennt dort beide Prozentsätze (`grenzen_doppelt`). Bei genau neun Jahren gibt es nur 10 %.
* **Je näher am Jubiläum der Beitritt liegt, desto mehr wird ausgezahlt**: von 10 % (über acht Jahre) bis 90 % (höchstens ein Jahr).

## Lesarten

* Der Zeitraum läuft vom Tag des Beitritts bis zu dem Tag, an dem die zeitlichen Voraussetzungen erfüllt sind; Jahre zählen als
  Kalenderjahrestage des Beitritts (`Datum.plusJahre`).
* „Beitritt“ umfasst die Pensionskassenregelung und die Einbringung in das Zeitwertkonto nach § 25c Abs 2a.
* Ob eine ‚entsprechende Dienstleistung‘ vorliegt, ist Voraussetzung (nicht berechnet).

## Nicht modelliert

* § 2 (ausgenommene Gruppen wie Lehrlinge, Kollektivvertragsbedienstete): vorausgesetzt ist eine Person, für die das Gesetz gilt und die nicht
  Verwaltungspraktikantin oder Verwaltungspraktikant ist (§ 72a Abs 3 nimmt §§ 15 bis 20, 28 und 30 bis 30d aus).

* § 28 Abs 1a (Nebengebühren der Landesbeamten), Abs 5 und 6 (Verweise auf das Oö. LGG), die Höhe der Jubiläumszuwendung nach dem
  Beamtenrecht. § 28 gilt nur, wenn das Oö. GG 2001 nicht anzuwenden ist.
-/

-- Modultabelle: § 28 Abs 2 bis 4 OÖ LVBG, Jubiläumszuwendung nach Pensionskassenbeitritt | `grenzen_doppelt`, `staffel_beispiele`

namespace AustrianLawLean.OoeLVBG.Jubilaeum

open AustrianLawLean.Grundlagen

/-- § 28 Abs 4: die Zeilen der Tabelle als (Untergrenze, Obergrenze in Jahren, Prozent); die unterste Zeile ‚bis 1 Jahr‘ beginnt bei 0. -/
def staffel : List (Nat × Nat × Nat) :=
  [(8, 9, 10), (7, 8, 20), (6, 7, 30), (5, 6, 40), (4, 5, 50), (3, 4, 60), (2, 3, 70), (1, 2, 80), (0, 1, 90)]

/-- § 28 Abs 4: passt der Zeitraum vom Beitritt bis zur Fälligkeit (in Tagen der Jahrestage) in die Zeile, beide Grenzen
    eingeschlossen? -/
def inZeile (beitritt faellig : Datum) (z : Nat × Nat × Nat) : Bool :=
  Datum.le (beitritt.plusJahre z.1) faellig && Datum.le faellig (beitritt.plusJahre z.2.1)

/-- § 28 Abs 3 und 4: die Prozentsätze, die der Text für diesen Zeitraum nennt: eine Liste, weil benachbarte Zeilen ihren Endpunkt
    teilen. Leer heißt: keine Zeile passt, also über neun Jahre (§ 28 Abs 3) oder Beitritt nach der Fälligkeit (nicht modelliert). -/
def prozente (beitritt faellig : Datum) : List Nat :=
  (staffel.filter (inZeile beitritt faellig)).map (fun z => z.2.2)

/-- § 28 Abs 3 und 4: die Zuwendung für die beigetretene Person. `none`: Oö. GG 2001 anzuwenden, Fälligkeit vor dem 1. 8. 2021 oder vor
    dem Beitritt; sonst die vom Text genannten Sätze (`[0]`: ausgeschlossen).
    @key 10000420/p28/abs3
    @key 10000420/p28/abs4
    @nicht-modelliert 10000420/p28/abs1: Geltung nur ohne Oö. GG 2001; als Eingabe `gg2001` geführt
    @nicht-modelliert 10000420/p28/abs1a: Verweis auf das Recht der Landesbeamten
    @nicht-modelliert 10000420/p28/abs5: Verweis auf § 17d Abs 1 Oö. LGG
    @nicht-modelliert 10000420/p28/abs6: Verweis auf § 24a Oö. LGG -/
def saetze (gg2001 : Bool) (beitritt faellig : Datum) : Option (List Nat) :=
  if gg2001 = true ∨ Datum.lt faellig ⟨2021, 8, 1⟩ = true ∨ Datum.lt faellig beitritt = true then none
  else
    let p := prozente beitritt faellig
    some (if p.isEmpty then [0] else p)

/-- § 28 Abs 2: die Bemessung für Teilzeitbeschäftigte nach dem durchschnittlichen Beschäftigungsausmaß in Prozent.
    `none`: über 100 Prozent, Stichtag vor dem 1. 8. 2021 oder Oö. GG 2001.
    @key 10000420/p28/abs2 -/
def bemessung (stichtag : Datum) (gg2001 : Bool) (monatsentgeltCent kinderbeihilfeCent : Nat) (ausmassProzent : Rat) : Option Rat :=
  if Datum.lt stichtag ⟨2021, 8, 1⟩ = true ∨ gg2001 = true ∨ 100 < ausmassProzent ∨ ausmassProzent < 0 then none
  else some ((monatsentgeltCent + kinderbeihilfeCent : Nat) * ausmassProzent / 100)

/-- § 28 Abs 4: an den vollen Jahren 1 bis 8 nennt die Tabelle zwei Sätze, bei genau neun Jahren nur 10 %, danach nichts. -/
theorem grenzen_doppelt :
    saetze false ⟨2022, 1, 1⟩ ⟨2023, 1, 1⟩ = some [80, 90] ∧ saetze false ⟨2022, 1, 1⟩ ⟨2024, 1, 1⟩ = some [70, 80] ∧
    saetze false ⟨2022, 1, 1⟩ ⟨2025, 1, 1⟩ = some [60, 70] ∧ saetze false ⟨2022, 1, 1⟩ ⟨2026, 1, 1⟩ = some [50, 60] ∧
    saetze false ⟨2022, 1, 1⟩ ⟨2027, 1, 1⟩ = some [40, 50] ∧ saetze false ⟨2022, 1, 1⟩ ⟨2028, 1, 1⟩ = some [30, 40] ∧
    saetze false ⟨2022, 1, 1⟩ ⟨2029, 1, 1⟩ = some [20, 30] ∧
    saetze false ⟨2022, 1, 1⟩ ⟨2030, 1, 1⟩ = some [10, 20] ∧ saetze false ⟨2022, 1, 1⟩ ⟨2031, 1, 1⟩ = some [10] ∧
    saetze false ⟨2022, 1, 1⟩ ⟨2031, 1, 2⟩ = some [0] := by decide +kernel

/-- § 28 Abs 2 bis 4: Sätze innerhalb der Zeilen, Geltung und Teilzeit. -/
theorem staffel_beispiele :
    saetze false ⟨2022, 1, 1⟩ ⟨2022, 1, 1⟩ = some [90] ∧ saetze false ⟨2022, 1, 1⟩ ⟨2022, 12, 31⟩ = some [90] ∧
    saetze false ⟨2022, 1, 1⟩ ⟨2023, 1, 2⟩ = some [80] ∧ saetze false ⟨2022, 1, 1⟩ ⟨2026, 6, 1⟩ = some [50] ∧
    saetze false ⟨2022, 1, 1⟩ ⟨2021, 12, 31⟩ = none ∧ saetze false ⟨2019, 1, 1⟩ ⟨2021, 7, 31⟩ = none ∧
    saetze true ⟨2022, 1, 1⟩ ⟨2023, 6, 1⟩ = none ∧
    bemessung ⟨2026, 1, 1⟩ false 300000 10000 50 = some 155000 ∧ bemessung ⟨2026, 1, 1⟩ false 300000 0 100 = some 300000 ∧
    bemessung ⟨2026, 1, 1⟩ false 300000 0 101 = none ∧ bemessung ⟨2021, 7, 31⟩ false 300000 0 100 = none ∧
    bemessung ⟨2026, 1, 1⟩ true 300000 0 100 = none := by decide +kernel

end AustrianLawLean.OoeLVBG.Jubilaeum
