import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Wiener Frühförderungsgesetz (WFfG): Besuchspflicht (§ 3 Abs 2)

Keine Rechtsauskunft. Siehe README.

Wortlaut aus dem RIS, Gesetzesnummer 20000262, Dokumentnummer LWI40013501 (§ 3; LGBl. Nr. 21/2010, zuletzt geändert durch
LGBl. Nr. 33/2019), abgerufen am 26. 12. 2026, CC BY 4.0. Gekürzte Stellen sind mit „[…]“ markiert.

§ 3 Abs 1: „Der Besuch der geeigneten elementaren Bildungseinrichtung hat während des gesamten verpflichtenden
Kindergartenjahres im Ausmaß von mindestens 20 Stunden an mindestens vier Tagen pro Woche zu erfolgen. […]“

§ 3 Abs 2: „Zum Besuch sind jene Kinder verpflichtet, die vor dem 1. September des jeweiligen Kalenderjahres das
5. Lebensjahr vollendet und ihren Hauptwohnsitz in Wien haben.“

§ 1, Dokumentnummer LWI40013499: „[…] sollen Kinder im letzten Jahr vor der Schulpflicht zum Besuch von geeigneten
elementaren Bildungseinrichtungen verpflichtet werden.“

## Rechtsprechung

Abgefragt am 26. 12. 2026 (Suchwort „Wiener Frühförderungsgesetz“, Entscheidungstexte): Vwgh 0 Treffer, Lvwg 5 Treffer, davon
4 des Verwaltungsgerichts Wien mit § 3 oder § 4 WFfG im Normfeld (ECLI:AT:LVWGWI:2019:VGW.001.046.11139.2019,
ECLI:AT:LVWGWI:2017:VGW.001.016.14798.2017, ECLI:AT:LVWGWI:2017:VGW.101.024.15757.2016,
ECLI:AT:LVWGWI:2016:VGW.001.027.11162.2015). Die Texte sind nicht ausgewertet.

## Lesart

* **Letztes Jahr vor der Schulpflicht.** § 3 Abs 2 nennt nur das Alter und den Wohnsitz. Nach § 1 und weil § 3 Abs 1 vom verpflichtenden
  Kindergartenjahr spricht, liest das Modell die Pflicht nur für Kinder, die noch nicht schulpflichtig sind (`schonSchulpflichtig`).
* **Vollendung „vor dem 1. September“, offen am 1. September.** Wie in `BgldKBBG/Besuchspflicht.lean`: Ein am 1. September
  geborenes Kind hat das 5. Lebensjahr nach der Ablaufregel mit Ablauf des 31. August vollendet, nach der Gegenlesart erst am
  Geburtstag.

## Nicht modelliert

Die Ausnahmen des § 4 (als Tatsache `ausgenommen` geführt), das Fernbleiben (§ 3 Abs 3), Anzeigefristen, Daten (§ 5) und
die Strafe (§ 7).
-/

-- Modultabelle: § 3 Abs 2 Wiener Frühförderungsgesetz: Besuchspflicht für Kinder, die vor dem 1. 9. fünf Jahre alt sind (Geburt am 1. 9. offen) | `wien_grenze_1_september`

namespace AustrianLawLean.WrFFG.Besuchspflicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Tatsachen für § 3 Abs 2. -/
structure Kind where
  /-- Hauptwohnsitz in Wien (§ 3 Abs 2). -/
  hauptwohnsitzWien : Bool
  /-- Geburtstag des Kindes. -/
  geburt : Datum
  /-- Das Kind ist schon schulpflichtig oder besucht vorzeitig die Schule (Lesart im Kopf; § 4 Abs 1 Z 1). -/
  schonSchulpflichtig : Bool
  /-- Eine Ausnahme nach § 4 Abs 1 Z 2 bis 6 liegt vor. -/
  ausgenommen : Bool

/-- § 3 Abs 2 für das Kalenderjahr `j`: Hauptwohnsitz in Wien, das 5. Lebensjahr vor dem 1. September `j` vollendet.
`offen`, wenn die beiden Zählweisen zur Vollendung auseinandergehen (Kopf, Lesart). -/
def pflichtig (k : Kind) (j : Nat) : Wertung :=
  if !k.hauptwohnsitzWien || k.schonSchulpflichtig || k.ausgenommen then .nein
  else
    let ablauf := Datum.vollendetBisAblauf k.geburt ⟨j, 8, 31⟩ 5
    let geburtstag := Datum.le (Datum.geburtstag k.geburt 5) ⟨j, 8, 31⟩
    if ablauf = geburtstag then (if ablauf then .ja else .nein) else .offen

/-- Muster: am 31. August 2020 geboren 2025 pflichtig; am 1. September 2020 geboren 2025 offen, 2026 pflichtig; am
2. September 2020 erst 2026. -/
theorem wien_grenze_1_september :
    pflichtig ⟨true, ⟨2020, 8, 31⟩, false, false⟩ 2025 = .ja ∧
    pflichtig ⟨true, ⟨2020, 9, 1⟩, false, false⟩ 2025 = .offen ∧
    pflichtig ⟨true, ⟨2020, 9, 1⟩, false, false⟩ 2026 = .ja ∧
    pflichtig ⟨true, ⟨2020, 9, 2⟩, false, false⟩ 2025 = .nein ∧
    pflichtig ⟨true, ⟨2020, 9, 2⟩, false, false⟩ 2026 = .ja := by
  decide

/-- Ohne Hauptwohnsitz in Wien, als Schulkind oder mit Ausnahme besteht keine Pflicht. -/
theorem wien_ohne_pflicht :
    pflichtig ⟨false, ⟨2020, 8, 31⟩, false, false⟩ 2025 = .nein ∧
    pflichtig ⟨true, ⟨2020, 8, 31⟩, true, false⟩ 2025 = .nein ∧
    pflichtig ⟨true, ⟨2020, 8, 31⟩, false, true⟩ 2025 = .nein := by
  decide

end AustrianLawLean.WrFFG.Besuchspflicht
