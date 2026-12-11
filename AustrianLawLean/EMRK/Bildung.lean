import AustrianLawLean.Grundlagen.Wertung

/-!
# Recht auf Bildung und Elternrecht (Art 2 des 1. Zusatzprotokolls zur EMRK)

Art 2 des 1. ZP gibt ein Recht auf Bildung (Satz 1) und verpflichtet den Staat, bei seinen Aufgaben in Erziehung und Unterricht das Recht der Eltern
zu achten, Erziehung und Unterricht nach ihren religiösen und weltanschaulichen Überzeugungen sicherzustellen (Satz 2). Das Modul rechnet nur,
was die gelesenen Rechtssätze des VfGH tragen: dass der Staat die Überzeugungen der Eltern achten muss, aber nicht verpflichtet ist, in
staatlichen Bildungseinrichtungen eine Erziehung nach den besonderen Überzeugungen der Eltern zu gewährleisten, und dass Art 2 nicht die Möglichkeit
garantiert, die Schulpflicht durch häuslichen Unterricht zu erfüllen. Die Pflicht zur Achtung ist dabei kein Anspruch auf eine bestimmte Erziehung.

Fassung: RIS, 11. Dezember 2026, CC BY 4.0. Zusatzprotokoll zur Konvention zum Schutze der Menschenrechte und Grundfreiheiten, BGBl. Nr. 210/1958
(Gesetzesnummer 10000309), Art 2 (`NOR12016951`); der Verfassungsrang steht in § 0 (`NOR11000310`): „Das 1. Zusatzprotokoll ist gemäß BVG, BGBl. Nr. 59/1964, mit
Verfassungsrang ausgestattet.“

Zitate:
* **Art 2 1. ZP Satz 1:** „Das Recht auf Bildung darf niemandem verwehrt werden.“
* **Art 2 1. ZP Satz 2:** „Der Staat hat bei Ausübung der von ihm auf dem Gebiete der Erziehung und des Unterrichts übernommenen Aufgaben das Recht der
  Eltern zu achten, die Erziehung und den Unterricht entsprechend ihren eigenen religiösen und weltanschaulichen Überzeugungen sicherzustellen.“

Quelle der Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Alle Zitate sind aus dem RIS gelesen (Abfrage `ris.py judikatur "EMRK 1. ZP Art2" --gericht Vfgh`).

* **Pflicht zur Achtung, keine Pflicht zur besonderen Erziehung.** VfGH G287/09 (9. 3. 2011, ECLI:AT:VFGH:2011:G287.2009, Kreuz im Kindergarten): „Verpflichtung des Staates, religiöse und
  weltanschauliche Überzeugungen der Eltern zu respektieren; jedoch keine Verpflichtung, eine Erziehung gemäß den besonderen religiösen oder weltanschaulichen
  Überzeugungen der Eltern in staatlichen Bildungseinrichtungen zu gewährleisten; Indoktrinierungsverbot; Hinweis auf Rechtsprechung des EGMR.“
* **Häuslicher Unterricht.** VfGH G3494/2023 ua (25. 6. 2024, ECLI:AT:VFGH:2024:G3494.2023): „Art2 1. ZPEMRK garantiert nicht die Möglichkeit, die Schulpflicht durch häuslichen
  Unterricht zu erfüllen.“

## Befunde

* **Achtung der Überzeugungen (`achtungPflicht`):** Satz 2 verpflichtet den Staat, die Überzeugungen der Eltern zu achten (Wortlaut; G287/09). Das Modell setzt das als `ja`.
* **Besondere Erziehung (`pflichtBesondereErziehung`):** In einer **staatlichen** Bildungseinrichtung besteht nach G287/09 keine Pflicht, die Erziehung nach den besonderen Überzeugungen der Eltern
  zu gewährleisten (`nein`); für eine nichtstaatliche Einrichtung sagt der Rechtssatz nichts (`offen`). `nein` heißt nur, dass Art 2 Satz 2 diese Pflicht nicht begründet, nicht, dass der
  Staat die Erziehung dort verbieten oder beliebig gestalten darf („Indoktrinierungsverbot“ steht im Rechtssatz, sein Inhalt ist nicht modelliert).
* **Häuslicher Unterricht (`schulpflichtDurchHausunterricht`):** Art 2 garantiert die Schulpflichterfüllung durch häuslichen Unterricht nicht (G3494/2023: `nein`). Der Satz sagt nichts darüber, ob
  der häusliche Unterricht anderweitig möglich oder verboten ist; die Regelung steht im Schulpflichtgesetz (`SchPflG/Schulpflicht.lean`) und in Art 17 Satz 3 StGG
  (`StGG/Unterricht.lean`, dort ebenso: nicht gewährleistet).

## Nicht modelliert

* Satz 1 (Recht auf Bildung: wann es „verwehrt“ ist, Einschränkungen, Zugang zu bestehenden Bildungseinrichtungen), die Rechtsprechung des EGMR (keine Rechtssätze gelesen) und der
  Vorbehalt Österreichs zum 1. ZP, der Art 1 (Eigentum) betrifft, nicht Art 2.
* Was „religiöse und weltanschauliche Überzeugungen“ sind, die Abwägung bei Konflikten der Eltern, das Religionsunterrichtsgesetz (`RUG/Religionsunterricht.lean`) und das Kopftuchverbot
  im Schulrecht (AP 196 Lauf B).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.EMRK.Bildung

open Grundlagen.Wertung

/-- Die Art der Bildungseinrichtung, soweit der Rechtssatz sie unterscheidet. -/
inductive Einrichtung where
  /-- Eine staatliche Bildungseinrichtung. -/
  | staatlich
  /-- Eine nichtstaatliche Bildungseinrichtung (etwa eine Privatschule). -/
  | nichtStaatlich
  deriving DecidableEq, Repr

/-- Art 2 Satz 2 1. ZP: Der Staat hat das Recht der Eltern zu achten, Erziehung und Unterricht nach ihren Überzeugungen sicherzustellen (Wortlaut; VfGH G287/09:
    „Verpflichtung des Staates, religiöse und weltanschauliche Überzeugungen der Eltern zu respektieren“). Setzung: `ja`. -/
def achtungPflicht : Wertung := .ja

/-- Ist der Staat verpflichtet, in der Einrichtung eine Erziehung gemäß den besonderen religiösen oder weltanschaulichen Überzeugungen der Eltern zu gewährleisten? In einer staatlichen
    Einrichtung `nein` (VfGH G287/09); für eine nichtstaatliche sagt der Rechtssatz nichts: `offen`. -/
def pflichtBesondereErziehung : Einrichtung → Wertung
  | .staatlich => .nein
  | .nichtStaatlich => .offen

/-- Garantiert Art 2 1. ZP die Möglichkeit, die Schulpflicht durch häuslichen Unterricht zu erfüllen? `nein` (VfGH G3494/2023 ua; Setzung nach dem Rechtssatz). -/
def schulpflichtDurchHausunterricht : Wertung := .nein

/-- Alle drei Ausgänge am Beispiel (Nicht-Leerheit): `ja`, `nein`, `offen`. -/
theorem bildung_ausgaenge :
    achtungPflicht = .ja ∧ pflichtBesondereErziehung .staatlich = .nein ∧ pflichtBesondereErziehung .nichtStaatlich = .offen ∧
    schulpflichtDurchHausunterricht = .nein := by
  decide

/-- Achtung ist keine Pflicht zur besonderen Erziehung: Auch wo der Staat die Überzeugungen achten muss (`ja`), besteht in staatlichen Einrichtungen keine Pflicht zur besonderen Erziehung (`nein`). -/
theorem achtung_ist_keine_besondere_erziehung :
    achtungPflicht = .ja ∧ pflichtBesondereErziehung .staatlich ≠ .ja := by
  decide

/-- Für eine nichtstaatliche Einrichtung ist nichts entschieden: nie `ja` aus diesem Rechtssatz. -/
theorem nichtstaatlich_nie_ja : pflichtBesondereErziehung .nichtStaatlich ≠ .ja := by decide

end AustrianLawLean.EMRK.Bildung
