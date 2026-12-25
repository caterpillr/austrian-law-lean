import AustrianLawLean.AHG.Haftung
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020
import AustrianLawLean.ZPO.UebergangRegel

/-!
# Kartellgesetz 2005: Fristen im Frühjahr 2020 (§§ 1 und 6 1. COVID-19-JuBG), gemeinsame Bausteine

Fassung: RIS, Fassung vom 1. Mai 2020, CC BY 4.0. 1. COVID-19-Justiz-Begleitgesetz § 1 (`NOR40222702`), § 6 (`NOR40221462`) und § 12 (`NOR40221468`). Das Gesetz ist seit 1. Juli 2023 nicht mehr in Kraft.

* **§ 6 1. COVID-19-JuBG:** „Für Zusammenschlussanmeldungen (§ 9 KartG 2005), die vor dem 30. April 2020 bei der Bundeswettbewerbsbehörde einlangen, läuft die Frist für den Prüfungsantrag nach § 11 KartG 2005 ab dem 1. Mai 2020. Für Prüfungsanträge, die im Zeitpunkt des Inkrafttretens dieses Gesetzes beim Kartellgericht anhängig sind oder bis zum Ablauf des 30. April 2020 anhängig gemacht werden, läuft die Entscheidungsfrist nach § 14 KartG 2005 ab dem 1. Mai 2020.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Das Modul enthält nur, was mehrere Module des KartG brauchen: ob eine Frist neu beginnt (`beginntNeu`, dieselbe Regel wie `Grundlagen.GerichtsfristFruehjahr2020.unterbrochen`) und ab welchem Tag (`ersterMai2020`). Die Fristen selbst rechnen `KartG.Pruefverfahren` und `KartG.Gerichtsverfahren`. Die Hemmung nach § 2 des Gesetzes rechnet `AHG.Haftung.covidTage`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 und 6 1. COVID-19-JuBG (gemeinsame Bausteine der Fristen nach dem KartG im Frühjahr 2020) | `kartg_beginnt_neu`

namespace AustrianLawLean.KartG.Fruehjahr2020

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.ZPO.UebergangRegel (KalenderTag kt)
open AustrianLawLean.AHG.Haftung (covidBis)

/-- § 1 Abs 1 und § 6 1. COVID-19-JuBG: Beginnt eine Frist neu, die am Tag `ab` ausgelöst wurde und am Tag `ende` geendet hätte? Nur wenn sie am 22. März 2020 noch lief und spätestens am 30. April 2020 ausgelöst wurde. -/
def beginntNeu (ab ende : Tag) : Bool := AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020.unterbrochen ab ende

/-- Der Tag, von dem an eine unterbrochene Frist neu zählt. -/
def ersterMai2020 : KalenderTag := kt 2020 5 1

/-- Eine Frist, die am 21. März 2020 endete, blieb abgelaufen. Endete sie am 22. März, begann sie neu. Wurde sie erst am 1. Mai ausgelöst, lief sie ganz normal. Neu gezählt wird ab dem Tag nach dem 30. April. -/
theorem kartg_beginnt_neu :
    beginntNeu (tagNr 2020 2 22) (tagNr 2020 3 21) = false ∧ beginntNeu (tagNr 2020 2 22) (tagNr 2020 3 22) = true ∧ beginntNeu (tagNr 2020 4 30) (tagNr 2020 5 28) = true ∧ beginntNeu (tagNr 2020 5 1) (tagNr 2020 5 29) = false ∧ ersterMai2020.val.toTag = covidBis + 1 := by
  decide

end AustrianLawLean.KartG.Fruehjahr2020
