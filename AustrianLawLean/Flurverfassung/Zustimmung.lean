import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Flurverfassung.Fassung

/-!
# Flurverfassung: Zustimmungsquorum zur vorläufigen Übernahme (gemeinsamer Baustein)

Keine Rechtsauskunft. Siehe README.

Gemeinsamer Baustein für das Zustimmungsquorum zur vorläufigen Übernahme von Grundabfindungen. Der Wortlaut ist je Gesetz
eigens: Oö. FLG § 22 Abs 1 Z 6 („mindestens zwei Drittel der Parteien, die Grundabfindungen übernehmen sollen, … zugestimmt
haben; wer keine Erklärung abgibt, gilt als zustimmend.“, `LOO40014277`); Bgld. FLG § 26 Abs 1 lit e („mindestens zwei Drittel
der nach Köpfen gerechneten Parteien …; wer keine Erklärung abgibt, hat als zustimmend zu gelten.“, `LBG40015841`). Welche Zahl
als Partei bzw. Kopf zählt, bestimmt der Aufrufer.

## Geltungsbeginn

Dieser Baustein hat keinen eigenen Geltungsbeginn; die Fassungsdaten (RIS „ab“) stehen in den Gesetzesmodulen, die ihn nutzen.
Die Funktion mit Stichtag (`zustimmungAb`) gibt für einen Stichtag vor dem übergebenen Datum `offen`.

## Lesarten

* **Drittel-Zählung (Lesart):** `n = ja + nein + schweigend` ist die Zahl der Übernehmenden in der jeweiligen Zählung.
* **Schweigen zählt (Wortlaut):** Wer keine Erklärung abgibt, gilt als zustimmend; das ist kein Lesart-Punkt, sondern der Text.

## Befunde

* **Schweigen zählt als Zustimmung (`zustimmung_schweigen_zaehlt`):** Ein Ja und zwei Schweigende genügen bei drei Parteien,
  ein Ja und zwei Nein nicht.
* **Schweigen kippt nichts (`zustimmung_schweigen_monoton`):** Ein erfülltes Quorum bleibt erfüllt, wenn eine schweigende
  Partei hinzukommt.

## Nicht modelliert

* Die anderen Voraussetzungen der vorläufigen Übernahme (Oö. § 22 Abs 1 Z 1 bis 5, Bgld. § 26 Abs 1 lit a bis d).
-/

namespace AustrianLawLean.Flurverfassung.Zustimmung

/-- Zustimmungsquorum zur vorläufigen Übernahme (Lesart der Summe, siehe Dateikopf): mit `ja` zustimmend, `nein` ablehnend,
`schweigend` ohne Erklärung (gilt als zustimmend). Erfüllt, wenn `2 · n ≤ 3 · (ja + schweigend)` mit `n = ja + nein + schweigend`. -/
def zweiDrittelZustimmung (ja nein schweigend : Nat) : Bool :=
  decide (0 < ja + nein + schweigend ∧ 2 * (ja + nein + schweigend) ≤ 3 * (ja + schweigend))

/-- Zustimmungsquorum für einen Stichtag: das Ergebnis gilt nur für die Fassung ab dem Datum `ab`; davor `offen`. -/
def zustimmungAb (ab stichtag ja nein schweigend : Nat) : AustrianLawLean.Grundlagen.Wertung.Wertung :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung ab stichtag
    (AustrianLawLean.Grundlagen.Wertung.Wertung.ofBool (zweiDrittelZustimmung ja nein schweigend))

/-- Vor dem Datum der Fassung ist das Quorum offen, auch wenn es erfüllt wäre. -/
theorem zustimmungAb_vor : zustimmungAb 20140101 20131231 1 0 2 = .offen :=
  AustrianLawLean.Flurverfassung.Fassung.ausFassung_vor _

/-- Am Datum der Fassung gilt das Quorum. -/
theorem zustimmungAb_am : zustimmungAb 20140101 20140101 1 0 2 = .ja := by
  decide

/-- Zustimmung durch Schweigen (Wortlaut): drei Parteien, eine ausdrücklich zustimmend und zwei schweigend, genügen; eine
zustimmend und zwei ablehnend genügen nicht. Grenze bei drei: ein Ja, ein Nein und ein Schweigen genügen; ein Ja und ein Nein
genügen nicht. -/
theorem zustimmung_schweigen_zaehlt :
    zweiDrittelZustimmung 1 0 2 = true ∧ zweiDrittelZustimmung 1 2 0 = false ∧
    zweiDrittelZustimmung 1 1 1 = true ∧ zweiDrittelZustimmung 1 1 0 = false := by
  decide

/-- Ohne Parteien gibt es keine Zustimmung: 0 von 0 erfüllt das Quorum nicht. -/
theorem zustimmung_leer : zweiDrittelZustimmung 0 0 0 = false := by
  decide

/-- Eine schweigende Partei kippt das Quorum nicht: erfüllt bleibt erfüllt, wenn eine weitere schweigende Partei dazukommt.
Allgemein für alle Zahlen. -/
theorem zustimmung_schweigen_monoton (ja nein s : Nat)
    (h : zweiDrittelZustimmung ja nein s = true) :
    zweiDrittelZustimmung ja nein (s + 1) = true := by
  unfold zweiDrittelZustimmung at h ⊢
  simp only [decide_eq_true_eq] at h ⊢
  omega

/-- Beispiel zu `zustimmung_schweigen_monoton`: aus eins zu eins zu eins wird eins zu eins zu zwei, ebenfalls erfüllt. -/
example : zweiDrittelZustimmung 1 1 2 = true :=
  zustimmung_schweigen_monoton 1 1 1 (by decide)

/-- Ränder: eine Partei genügt allein; ein Nein und ein Schweigen genügen nicht, ein Nein und zwei Schweigende schon. -/
theorem zustimmung_raender :
    zweiDrittelZustimmung 1 0 0 = true ∧
    zweiDrittelZustimmung 3 0 0 = true ∧
    zweiDrittelZustimmung 0 1 1 = false ∧
    zweiDrittelZustimmung 0 1 2 = true ∧
    zustimmungAb 20140101 20140101 3 0 0 = .ja := by
  decide

end AustrianLawLean.Flurverfassung.Zustimmung
