import AustrianLawLean.Grundlagen.Datum

/-!
# Wertsicherung der Beträge in § 13 Abs 6, § 14 Abs 7a und § 14d Abs 2 WGG

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 13 (`NOR40268883`), § 14 (`NOR40268884`), § 14d (`NOR40268885`).

Zitierte Absätze des § 39 WGG: Dokument `NOR40268886`, nur einzeln zitiert, nicht als Ganzes modelliert.

Zitate:
* **§ 13 Abs 6 WGG:**
  * § 13 Abs 6 Satz 2 WGG: „Der angeführte Betrag vermindert oder erhöht sich – erstmals am 1. April 2018 – jedes zweite Jahr in dem Maß, das sich aus der Veränderung des von der Bundesanstalt Statistik Österreich verlautbarten Jahresdurchschnittswerts des Verbraucherpreisindex 2010 des jeweiligen Vorjahrs gegenüber dem Durchschnittswert des Jahres 2015 ergibt.“
  * § 13 Abs 6 Satz 3 WGG: „Am 1. April 2024 kann sich der Betrag gegenüber dem letzten Änderungszeitpunkt um nicht mehr als fünf Prozent erhöhen.“
  * § 13 Abs 6 Satz 4 WGG: „Am 1. April 2026 vermindert oder erhöht sich der Betrag gegenüber dem letzten Änderungszeitpunkt in dem Maß, das sich aus der Veränderung des von der Bundesanstalt Statistik Österreich verlautbarten Jahresdurchschnittswerts des Verbraucherpreisindex 2010 des Vorjahres gegenüber dem Jahresdurchschnittswert des diesem vorangegangenen Jahres ergibt; gegenüber dem letzten Änderungszeitpunkt kann sich der Betrag jedoch um nicht mehr als fünf Prozent erhöhen.“
  * § 13 Abs 6 Satz 5 WGG: „Erstmals am 1. April 2027 und sodann jährlich vermindert oder erhöht sich der Betrag gegenüber dem jeweils letzten Änderungszeitpunkt in dem Maß, das sich aus der durchschnittlichen Veränderung des von der Bundesanstalt Statistik Österreich verlautbarten Jahresdurchschnittswerts des Verbraucherpreisindex 2010 in den drei dem Valorisierungszeitpunkt vorangegangenen Jahren ergibt.“
  * § 13 Abs 6 Satz 6 WGG: „Sofern die sich nach dem vorangegangenen Satz ermittelte Veränderung fünf Prozent übersteigt, ist der fünf Prozentpunkte übersteigende Teil nur zur Hälfte zu berücksichtigen.“
  * § 13 Abs 6 Satz 7 WGG: „Bei der Berechnung des neuen Betrages sind Beträge, die einen halben Cent nicht übersteigen, auf den nächst niedrigeren ganzen Cent abzurunden und Beträge, die einen halben Cent übersteigen, auf den nächst höheren ganzen Cent aufzurunden.“
  * § 13 Abs 6 Satz 8 WGG: „Der neue Betrag gilt jeweils ab dem 1. April des betreffenden Jahres.“
* **§ 14 Abs 7a WGG:**
  * § 14 Abs 7a Satz 2 WGG: „Der angeführte Betrag vermindert oder erhöht sich – erstmals am 1. April 2018 – jedes zweite Jahr in dem Maß, das sich aus der Veränderung des von der Bundesanstalt Statistik Österreich verlautbarten Jahresdurchschnittswerts des Verbraucherpreisindex 2010 des jeweiligen Vorjahrs gegenüber dem Durchschnittswert des Jahres 2015 ergibt.“
  * § 14 Abs 7a Satz 3 WGG: „Am 1. April 2024 kann sich der Betrag gegenüber dem letzten Änderungszeitpunkt um nicht mehr als fünf Prozent erhöhen.“
  * § 14 Abs 7a Satz 4 WGG: „Am 1. April 2026 vermindert oder erhöht sich der Betrag gegenüber dem letzten Änderungszeitpunkt in dem Maß, das sich aus der Veränderung des von der Bundesanstalt Statistik Österreich verlautbarten Jahresdurchschnittswerts des Verbraucherpreisindex 2010 des Vorjahres gegenüber dem Jahresdurchschnittswert des diesem vorangegangenen Jahres ergibt; gegenüber dem letzten Änderungszeitpunkt kann sich der Betrag jedoch um nicht mehr als fünf Prozent erhöhen.“
  * § 14 Abs 7a Satz 5 WGG: „Erstmals am 1. April 2027 und sodann jährlich vermindert oder erhöht sich der Betrag gegenüber dem jeweils letzten Änderungszeitpunkt in dem Maß, das sich aus der durchschnittlichen Veränderung des von der Bundesanstalt Statistik Österreich verlautbarten Jahresdurchschnittswerts des Verbraucherpreisindex 2010 in den drei dem Valorisierungszeitpunkt vorangegangenen Jahren ergibt.“
  * § 14 Abs 7a Satz 6 WGG: „Sofern die sich nach dem vorangegangenen Satz ermittelte Veränderung fünf Prozent übersteigt, ist der fünf Prozentpunkte übersteigende Teil nur zur Hälfte zu berücksichtigen.“
  * § 14 Abs 7a Satz 7 WGG: „Bei der Berechnung des neuen Betrages sind Beträge, die einen halben Cent nicht übersteigen, auf den nächst niedrigeren ganzen Cent abzurunden und Beträge, die einen halben Cent übersteigen, auf den nächst höheren ganzen Cent aufzurunden.“
  * § 14 Abs 7a Satz 8 WGG: „Der neue Betrag gilt jeweils ab dem 1. April des betreffenden Jahres.“
* **§ 14d Abs 2 WGG:**
  * § 14d Abs 2 Satz 4 WGG: „Die angeführten Beträge vermindern oder erhöhen sich – erstmals am 1. April 2018 – jedes zweite Jahr in dem Maß, das sich aus der Veränderung des von der Bundesanstalt Statistik Österreich verlautbarten Jahresdurchschnittswerts des Verbraucherpreisindex 2010 des jeweiligen Vorjahrs gegenüber dem Durchschnittswert des Jahres 2015 ergibt.“
  * § 14d Abs 2 Satz 5 WGG: „Am 1. April 2024 können sich die Beträge gegenüber dem letzten Änderungszeitpunkt um nicht mehr als fünf Prozent erhöhen.“
  * § 14d Abs 2 Satz 6 WGG: „Am 1. April 2026 vermindern oder erhöhen sich die Beträge gegenüber dem letzten Änderungszeitpunkt in dem Maß, das sich aus der Veränderung des von der Bundesanstalt Statistik Österreich verlautbarten Jahresdurchschnittswerts des Verbraucherpreisindex 2010 des Vorjahres gegenüber dem Jahresdurchschnittswert des diesem vorangegangenen Jahres ergibt; gegenüber dem letzten Änderungszeitpunkt können sich die Beträge jedoch um nicht mehr als fünf Prozent erhöhen.“
  * § 14d Abs 2 Satz 7 WGG: „Erstmals am 1. April 2027 und sodann jährlich vermindern oder erhöhen sich die Beträge gegenüber dem jeweils letzten Änderungszeitpunkt in dem Maß, das sich aus der durchschnittlichen Veränderung des von der Bundesanstalt Statistik Österreich verlautbarten Jahresdurchschnittswerts des Verbraucherpreisindex 2010 in den drei dem Valorisierungszeitpunkt vorangegangenen Jahren ergibt.“
  * § 14d Abs 2 Satz 8 WGG: „Sofern die sich nach dem vorangegangenen Satz ermittelte Veränderung fünf Prozent übersteigt, ist der fünf Prozentpunkte übersteigende Teil nur zur Hälfte zu berücksichtigen.“
  * § 14d Abs 2 Satz 9 WGG: „Bei der Berechnung der neuen Beiträge sind Beträge, die einen halben Cent nicht übersteigen, auf den nächst niedrigeren ganzen Cent abzurunden und Beträge, die einen halben Cent übersteigen, auf den nächst höheren ganzen Cent aufzurunden.“
  * § 14d Abs 2 Satz 10 WGG: „Die neuen Beträge gelten jeweils ab dem 1. April des betreffenden Jahres.“
* **§ 39 Abs 32 WGG:** „Die mit 31. Dezember 2015 geltenden Regelungen über die Wertsicherung der Beträge in den §§ 13 Abs. 6, 14 Abs. 7a, 14d Abs. 2 und 39 Abs. 18 sind ab 1. Jänner 2016 nicht mehr anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die drei Paragraphen haben denselben Aufbau; das Modell hat die Regel einmal. § 39 Abs 39 und 40 ordnen für die Fassungen BGBl. I Nr. 176/2023 und Nr. 12/2025 an, dass sie für
alle Valorisierungen nach ihrem Inkrafttreten ungeachtet bisheriger vertraglicher Vereinbarungen gelten.

## Rechtsprechung

Abgefragt am 22. Dezember 2026: ‚WGG §13‘, ‚WGG §14‘ und ‚WGG §14d‘ (RIS Justiz, je erste 10 Treffer). Unter den gelesenen Rechtssätzen befasst sich keiner mit der Rechnung der
Wertsicherung. VwGH und VfGH nicht abgefragt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Ab 1. April 2027 gilt die ‚durchschnittliche Veränderung‘ in den drei vorangegangenen Jahren; ob arithmetisch oder geometrisch gemittelt, sagt der Text nicht. Die durchschnittliche Veränderung ist darum Eingabe.
* 2024 ‚kann sich der Betrag … um nicht mehr als fünf Prozent erhöhen‘; eine Begrenzung nach unten nennt der Satz nicht.
* Zwischen den Terminen (etwa 2019, 2021, 2023, 2025) nennt der Text keine Änderung; das Modell ändert dann nicht.

## Befunde

* **Termine (`regel_je_jahr`):** Zweijährlich 2018, 2020, 2022; 2024 und 2026 je mit Deckel; ab 2027 jährlich.
* **Rundung (`rundung_halber_cent`):** Ein Rest von genau einem halben Cent wird abgerundet, mehr aufgerundet.
* **Halbierung des Überschusses (`ueber_fuenf_haelftig`):** Ab 2027 zählt von der fünf Prozent übersteigenden Veränderung nur die Hälfte.

**Annahmen:** Beträge in Cent, Veränderungen in Hundertstel Prozent (500 = 5 vH), Verminderungen negativ (die Anpassung rechnet in ganzen Zahlen). Die Indexwerte und die Veränderungen sind Eingaben;
die veröffentlichten Beträge stehen in `WGG.Entgelt` (keine Rechtsnorm).

## Nicht modelliert

* Die Verlautbarung der Indexwerte durch die Bundesanstalt Statistik Österreich und die Veröffentlichung nach § 19a ERVO (siehe `WGG.Entgelt`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 13 Abs 6, § 14 Abs 7a, § 14d Abs 2 WGG (Wertsicherung) | `regel_je_jahr`, `rundung_halber_cent`, `ueber_fuenf_haelftig`, `deckel_greift_nicht_nach_unten`, `betrag_gilt_ab_april`

namespace AustrianLawLean.WGG.Wertsicherung

open AustrianLawLean.Grundlagen (Datum)

/-- Welche Rechnung am 1. April eines Jahres gilt. -/
inductive Regel where
  /-- Sätze 2 und 3 (bzw. 4 und 5 bei § 14d): Vergleich des Vorjahres mit dem Jahr 2015, 2024 mit Deckel. -/
  | gegen2015 (gedeckelt : Bool)
  /-- 2026: Vorjahr gegen das Jahr davor, mit Deckel. -/
  | vorjahr
  /-- Ab 2027: Durchschnitt der drei vorangegangenen Jahre, Überschuss über 5 vH zur Hälfte. -/
  | dreiJahre
  deriving DecidableEq, Repr

/-- § 13 Abs 6 Satz 2 bis 5, § 14 Abs 7a Satz 2 bis 5, § 14d Abs 2 Satz 4 bis 7: Welche Regel gilt am 1. April des Jahres? `none`:
    an diesem 1. April ändert sich nichts (oder das Modell rechnet die Zeit vor dem 1. April 2018 nicht).

    @key p13/abs6/satz2 p13/abs6/satz3 p13/abs6/satz4 p13/abs6/satz5 p14/abs7a/satz2 p14/abs7a/satz3 p14/abs7a/satz4 p14/abs7a/satz5
    @key p14d/abs2/satz4 p14d/abs2/satz5 p14d/abs2/satz6 p14d/abs2/satz7 p39/abs18/z2/satz2 p39/abs18/z2/satz3 p39/abs18/z2/satz4 p39/abs18/z2/satz5 -/
def regel (jahr : Nat) : Option Regel :=
  if jahr == 2018 || jahr == 2020 || jahr == 2022 then some (.gegen2015 false)
  else if jahr == 2024 then some (.gegen2015 true)
  else if jahr == 2026 then some .vorjahr
  else if 2027 ≤ jahr then some .dreiJahre
  else none

/-- § 13 Abs 6 Satz 6 (§ 14 Abs 7a Satz 6, § 14d Abs 2 Satz 8): Übersteigt die Veränderung 5 vH, zählt der fünf Prozentpunkte
    übersteigende Teil nur zur Hälfte (abgerundet in Hundertstel Prozent).

    @key p13/abs6/satz6 p14/abs7a/satz6 p14d/abs2/satz8 p39/abs18/z2/satz6 -/
def haelftigUeberFuenf (bp : Int) : Int := if 500 < bp then 500 + (bp - 500) / 2 else bp

/-- § 13 Abs 6 Satz 7 (§ 14 Abs 7a Satz 7, § 14d Abs 2 Satz 9): Runde `zaehler / nenner` Cent: ein Rest bis zu einem halben Cent
    wird ab-, ein größerer aufgerundet.

    @key p13/abs6/satz7 p14/abs7a/satz7 p14d/abs2/satz9 p39/abs18/z2/satz7 -/
def rundeCent (zaehler nenner : Nat) : Nat := zaehler / nenner + if nenner < 2 * (zaehler % nenner) then 1 else 0

/-- Der neue Betrag aus einem Betrag und einer Veränderung in Hundertstel Prozent (kaufmännische Rundung nach Satz 7). -/
def angepasst (betragCent : Nat) (bp : Int) : Nat := rundeCent (betragCent * (10000 + bp).toNat) 10000

/-- Die Eingaben einer Valorisierung: der zuletzt geltende Betrag, der ursprüngliche Betrag des Gesetzestextes, die
    Jahresdurchschnitte (in Hundertstel Punkten) und die durchschnittliche Veränderung der letzten drei Jahre. -/
structure Index where
  letzterCent : Nat
  ursprungCent : Nat
  jahr2015 : Nat
  vorjahr : Nat
  vorvorjahr : Nat
  dreiJahreBp : Int
  deriving DecidableEq, Repr

/-- Der Deckel „nicht mehr als fünf Prozent“ gegenüber dem letzten Betrag. -/
def gedeckelt (neu letzter : Nat) : Nat := min neu (rundeCent (letzter * 105) 100)

/-- Der neue Betrag zum 1. April nach der Regel des Jahres; ohne Änderungstermin `none`. Gerechnet ist gegen den Betrag des Gesetzestextes
    (2015-Vergleich) bzw. gegen den letzten Betrag (ab 2026).

    @key p13/abs6/satz2 p13/abs6/satz3 p13/abs6/satz4 p13/abs6/satz5 -/
def neuerBetrag (jahr : Nat) (x : Index) : Option Nat :=
  match regel jahr with
  | none => none
  | some (.gegen2015 deckel) =>
    if x.jahr2015 = 0 then none
    else
      let neu := rundeCent (x.ursprungCent * x.vorjahr) x.jahr2015
      some (if deckel then gedeckelt neu x.letzterCent else neu)
  | some .vorjahr =>
    if x.vorvorjahr = 0 then none
    else some (gedeckelt (rundeCent (x.letzterCent * x.vorjahr) x.vorvorjahr) x.letzterCent)
  | some .dreiJahre => some (angepasst x.letzterCent (haelftigUeberFuenf x.dreiJahreBp))

/-- § 13 Abs 6 Satz 8 (§ 14 Abs 7a Satz 8, § 14d Abs 2 Satz 10): Der neue Betrag gilt ab dem 1. April des Jahres.

    @key p13/abs6/satz8 p14/abs7a/satz8 p14d/abs2/satz10 p39/abs18/z2/satz8 -/
def giltAb (jahr : Nat) : Datum := ⟨jahr, 4, 1⟩

/-- Ist der am 1. April `jahr` geänderte Betrag am Tag `tag` schon wirksam? -/
def wirksamAm (jahr : Nat) (tag : Datum) : Bool := Datum.le (giltAb jahr) tag

theorem regel_je_jahr :
    regel 2017 = none ∧ regel 2018 = some (.gegen2015 false) ∧ regel 2019 = none ∧ regel 2022 = some (.gegen2015 false) ∧
    regel 2023 = none ∧ regel 2024 = some (.gegen2015 true) ∧ regel 2025 = none ∧ regel 2026 = some .vorjahr ∧
    regel 2027 = some .dreiJahre ∧ regel 2030 = some .dreiJahre := by decide

theorem rundung_halber_cent :
    rundeCent 205 10 = 20 ∧ rundeCent 206 10 = 21 ∧ rundeCent 204 10 = 20 ∧ rundeCent 200 10 = 20 ∧ rundeCent 215 10 = 21 := by decide

theorem ueber_fuenf_haelftig :
    haelftigUeberFuenf 500 = 500 ∧ haelftigUeberFuenf 700 = 600 ∧ haelftigUeberFuenf 501 = 500 ∧ haelftigUeberFuenf 300 = 300 ∧
    haelftigUeberFuenf (-200) = -200 := by decide

/-- Der Deckel von fünf Prozent begrenzt die Erhöhung, nie die Verminderung. -/
theorem deckel_greift_nicht_nach_unten (neu letzter : Nat) (h : neu ≤ letzter) : gedeckelt neu letzter = neu := by
  have : letzter ≤ rundeCent (letzter * 105) 100 := by
    unfold rundeCent
    have : letzter ≤ letzter * 105 / 100 := by omega
    split <;> omega
  unfold gedeckelt; omega

/-- Beispiele für jede Regel: 1,75 Euro bei 10 vH über 2015; 2024 gedeckelt; 2026 ungedeckelt darunter und gedeckelt; 2027 mit
    Halbierung (8 vH zählen als 6,5 vH). -/
theorem neuerBetrag_beispiele :
    neuerBetrag 2018 ⟨175, 175, 10000, 11000, 10500, 0⟩ = some 192 ∧
    neuerBetrag 2024 ⟨175, 175, 10000, 11000, 10500, 0⟩ = some 184 ∧
    neuerBetrag 2026 ⟨200, 175, 10000, 10300, 10000, 0⟩ = some 206 ∧
    neuerBetrag 2026 ⟨200, 175, 10000, 11000, 10000, 0⟩ = some 210 ∧
    neuerBetrag 2027 ⟨200, 175, 10000, 0, 0, 800⟩ = some 213 ∧
    neuerBetrag 2027 ⟨200, 175, 10000, 0, 0, -800⟩ = some 184 ∧
    neuerBetrag 2025 ⟨200, 175, 10000, 11000, 10000, 0⟩ = none ∧ neuerBetrag 2018 ⟨175, 175, 0, 11000, 10500, 0⟩ = none ∧
    neuerBetrag 2026 ⟨175, 175, 10000, 11000, 0, 0⟩ = none := by decide

theorem betrag_gilt_ab_april :
    wirksamAm 2026 ⟨2026, 3, 31⟩ = false ∧ wirksamAm 2026 ⟨2026, 4, 1⟩ = true ∧ wirksamAm 2027 ⟨2026, 12, 22⟩ = false := by decide

/-- Grenzwerte: 2020 ist Änderungstermin, 2021 nicht; ohne Veränderung bleibt ein Betrag gleich; der Stichtag ist der 1. April. -/
theorem wertsicherung_grenzen :
    regel 2020 = some (.gegen2015 false) ∧ regel 2021 = none ∧ angepasst 1000000 0 = 1000000 ∧ giltAb 2027 = ⟨2027, 4, 1⟩ := by
  decide

end AustrianLawLean.WGG.Wertsicherung
