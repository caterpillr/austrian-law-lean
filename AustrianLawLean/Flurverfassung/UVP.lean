import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Flurverfassung.Fassung

/-!
# Flurverfassung: UVP-Pflicht eines Plans der gemeinsamen Maßnahmen und Anlagen (gemeinsamer Baustein)

Keine Rechtsauskunft. Siehe README.

Gemeinsamer Baustein der Zahlenschwellen in K-FLG § 20a Abs 2 lit a und lit b (Kärnten, `LKT40009031`, Fläche in „30 ha“ und „20 ha“)
und Bgld. FLG § 16a Abs 2 Z 1 und Z 2 (Burgenland, `LBG40007686`, „30 Hektar“ und „20 Hektar“). Die Lagen nach Schutzgebiet und
naturnahen Strukturelementen (K-FLG lit c, d; Bgld. Z 3 und Z 4) sind Wertungen und kommen als Parameter. Angeschlossen ist nur das Kärntner Modul; Burgenland, Vorarlberg und Oberösterreich nutzen den Baustein nicht. Nicht hier: die Änderung
oder Erweiterung eines Plans (Vbg. § 16a Abs 2 letzter Satz, `LVB40045101`); das ist nicht modelliert.

## Geltungsbeginn

Dieser Baustein hat keinen eigenen Geltungsbeginn; die Fassungsdaten (RIS „ab“) stehen in den Gesetzesmodulen, die ihn nutzen.
Die Funktion mit Stichtag (`uvpPflichtAb`) gibt für einen Stichtag vor dem übergebenen Datum `offen`.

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
  auf 2 001 Ar schon; ohne Höhenänderung zum Beispiel auch auf 5 000 Ar nichts.
* **Offene Lage bleibt offen (ausgewiesen, `uvp_offen`):** Zum Beispiel: Sind die Zahlenschwellen nicht erfüllt, lit c offen und
  lit d nein, ist die UVP-Pflicht offen und nicht „nein“.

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

/-- UVP-Pflicht für einen Stichtag: nur, wenn die Fassung mit den Schwellen (Datum `ab`, Zahl `JJJJMMTT`) gilt; davor `offen`
(Baustein `Flurverfassung.Fassung`). Datum der Schwellen: Kärnten 20140101. -/
def uvpPflichtAb (ab stichtag : Nat) (a b : Bool) (c d : Wertung) : Wertung :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung ab stichtag (uvpPflicht a b c d)

/-- Vor dem Datum der Fassung ist die UVP-Pflicht offen, auch wenn eine Schwelle erfüllt wäre. -/
theorem uvpPflichtAb_vor (a b : Bool) (c d : Wertung) :
    uvpPflichtAb 20140101 20131231 a b c d = .offen :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung_vor _

/-- Am Datum der Fassung gelten die Schwellen. -/
theorem uvpPflichtAb_am : uvpPflichtAb 20140101 20140101 true false .nein .nein = .ja := by
  decide

theorem uvp_grenze_30ha :
    uvpEntwaesserung 3000 = false ∧ uvpEntwaesserung 3001 = true := by
  decide

theorem uvp_gelaende_grenze :
    uvpGelaende true 2000 = false ∧ uvpGelaende true 2001 = true ∧ uvpGelaende false 5000 = false := by
  decide

theorem uvp_offen : uvpPflicht false false .offen .nein = .offen := by
  rfl

/-- Die Geländeschwelle allein genügt am Datum der Fassung. -/
theorem uvpPflichtAb_lit_b :
    uvpPflichtAb 20140101 20140101 false true .nein .nein = .ja := by
  decide

end AustrianLawLean.Flurverfassung.UVP
