import AustrianLawLean.Grundlagen.Wertung

/-!
# Flurverfassung: UVP-Pflicht eines Plans der gemeinsamen Maßnahmen und Anlagen (gemeinsamer Baustein)

Keine Rechtsauskunft. Siehe README.

Gemeinsamer Baustein der Schwellen in K-FLG § 20a Abs 2 lit a und lit b (Kärnten, `LKT40009031`) und Bgld. FLG § 16a Abs 2 Z 1
und Z 2 (Burgenland, `LBG40007686`). Beide Gesetze: „mit einer neuen Entwässerung von Kulturland von mehr als 30 Hektar“ und
„mit einer Veränderung des bisherigen Geländeniveaus im Ausmaß von mehr als einem Meter Höhe, sofern deren Flächensumme
20 Hektar überschreitet“. Die Lagen nach Schutzgebiet (K-FLG lit c, d; Bgld. Z 3) sind Wertungen und kommen als Parameter.

## Lesarten

* **Ar statt Hektar:** Die Flächen werden in Ar eingegeben (1 ha = 100 Ar), damit die Grenze exakt bei 3 000 Ar liegt.
* **Flächensumme (Lesart):** In lit b (Ktn) und Z 2 (Bgld) zählt die Fläche, bei der sich das Gelände um mehr als einen Meter
  verändert; das Modell übernimmt sie als Eingabe.
* **Wegbauten (Hinweis):** Terrainveränderungen bei Wegbauten zählen nicht; das Modell bekommt die Fläche schon ohne sie.

## Rechtsprechung

Keine Entscheidung zu diesen Schwellen im Modell eingetragen. Das Modell folgt dem Wortlaut.

## Befunde

* **Grenze 30 ha (`uvp_grenze_30ha`):** 3 000 Ar lösen die Pflicht nach der Entwässerungs-Schwelle nicht aus, 3 001 Ar schon.
* **Gelände nur mit Fläche (`uvp_gelaende_grenze`):** Eine Höhenänderung von mehr als einem Meter auf 2 000 Ar löst nichts aus,
  auf 2 001 Ar schon; ohne Höhenänderung nie.
* **Offene Lage bleibt offen (`uvp_offen`):** Sind die Zahlenschwellen nicht erfüllt und ist die Schutzgebiets-Wertung offen,
  ist die UVP-Pflicht offen und nicht „nein“.

## Nicht modelliert

* Die Schutzgebiete und die naturnahen Strukturelemente (Wertung).
* Verfahren, Fristen und Umweltverträglichkeitserklärung: nicht hier.
-/

namespace AustrianLawLean.Flurverfassung.UVP

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 20a Abs 2 lit a K-FLG bzw. § 16a Abs 2 Z 1 Bgld. FLG: neue Entwässerung von Kulturland von mehr als 30 ha.
Fläche in Ar: `3000 < ar`. -/
def uvpEntwaesserung (flaecheAr : Nat) : Bool :=
  decide (3000 < flaecheAr)

/-- § 20a Abs 2 lit b K-FLG bzw. § 16a Abs 2 Z 2 Bgld. FLG: Veränderung des Geländeniveaus von mehr als einem Meter Höhe,
sofern die Flächensumme 20 ha (2 000 Ar) überschreitet. `hoeheMehrAlsEinMeter` ist eine Tatsache. -/
def uvpGelaende (hoeheMehrAlsEinMeter : Bool) (flaecheAr : Nat) : Bool :=
  hoeheMehrAlsEinMeter && decide (2000 < flaecheAr)

/-- UVP-Pflicht nach den Zahlenschwellen und den Wertungen der übrigen Tatbestände (Schutzgebiet, Strukturelemente): ein
erfüllter Tatbestand ergibt `ja`, sonst bleibt eine offene Wertung `offen`. -/
def uvpPflicht (a b : Bool) (c d : Wertung) : Wertung :=
  Wertung.oder (Wertung.ofBool a) (Wertung.oder (Wertung.ofBool b) (Wertung.oder c d))

theorem uvp_grenze_30ha :
    uvpEntwaesserung 3000 = false ∧ uvpEntwaesserung 3001 = true := by
  decide

theorem uvp_gelaende_grenze :
    uvpGelaende true 2000 = false ∧ uvpGelaende true 2001 = true ∧ uvpGelaende false 5000 = false := by
  decide

theorem uvp_offen : uvpPflicht false false .offen .nein = .offen := by
  rfl

end AustrianLawLean.Flurverfassung.UVP
