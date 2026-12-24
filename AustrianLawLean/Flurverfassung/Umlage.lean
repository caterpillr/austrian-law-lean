import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Flurverfassung.Fassung

/-!
# Flurverfassung: Umlage der gemeinsamen Kosten nach dem Wert der Grundabfindungen (gemeinsamer Baustein)

Keine Rechtsauskunft. Siehe README.

Gemeinsamer Baustein für den Anteil nach dem Wert der Grundabfindungen (in Kärnten an den Kosten in Cent, in Oberösterreich am
aufzubringenden Grund, etwa in m²). Er ist nicht die ganze Kostenregel: Oö. § 17 Abs 1
und K-FLG § 22 Abs 1 (Kosten der gemeinsamen Maßnahmen und Anlagen) nehmen den Vorteil hinzu, Bgld. § 41 Abs 1 (Waldzusammenlegung)
stellt nur auf ihn ab. Behandelt sind der Grund in Oberösterreich (§ 16 Abs 2) und die Kosten in Kärnten (§ 115 Abs 2). Auch
Bgld. FLG § 17 Abs 2 und § 104 Abs 1 und Vbg. § 15 Abs 2 knüpfen an Werte an; sie sind nicht angeschlossen; `umlageCent` ist nicht die Kostenregel Oberösterreichs. Der Wortlaut ist in jedem Gesetz eigens: K-FLG § 115 Abs 2 Satz 1 (Kärnten, `LKT12000664`): „Die Kosten sind,
wenn nicht anderes vereinbart worden ist, … auf die Parteien nach dem Verhältnis der Werte ihrer Grundabfindungen
umzulegen.“ Oö. FLG § 16 Abs 2 (`LOO12001983`): „Der Grund für gemeinsame Anlagen ist von den Parteien im Verhältnis der
Werte ihrer Grundabfindungen aufzubringen, soweit er durch vorhandene gemeinsame Anlagen nicht gedeckt ist.“

## Geltungsbeginn

Dieser Baustein hat keinen eigenen Geltungsbeginn; die Fassungsdaten (RIS „ab“) stehen in den Gesetzesmodulen, die ihn nutzen.
Die Funktion mit Stichtag (`umlageAb`) gibt für einen Stichtag vor dem übergebenen Datum `none`.

## Lesarten

* **Rundung nicht geregelt (Lesart):** Beide Gesetze sagen nichts über die Rundung. Das Modell rechnet ganzzahlig in Cent
  und schneidet ab; der Rest geht verloren.
* **Unmögliche Eingaben:** Ist die Summe der Werte null oder der Wert einer Partei größer als die Summe, gibt es kein
  Ergebnis (`none`).
* **Keine abweichende Vereinbarung (Annahme):** § 115 Abs 2 K-FLG gilt, „wenn nicht anderes vereinbart worden ist“. Das Modell
  setzt voraus, dass nichts anderes vereinbart ist.
* **Befreiungen nicht hier (Lesart):** Die Befreiung von Parteien mit geringem Vorteil (Kärnten § 20 Abs 2, Oö. § 16 Abs 2)
  und die Härteklausel (Kärnten § 115 Abs 3) sind Wertungen und stehen nicht in diesem Baustein.

## Rechtsprechung

Zu Oö. § 16 Abs 2: VwGH 23. 2. 2006, 2004/07/0147 (Erkenntnis gelesen). Der Beschwerdeführer wollte Grund nur in den Wertklassen
abtreten, die für die Anlagen verwendet werden. Der Rechtssatz, ECLI:AT:VWGH:2006:2004070147.X10: »vielmehr kommt es dabei auf eine in Wertpunkten - unabhängig von der Wertklasse - gemessene Grundaufbringung an.«
Das passt zum Modell: der Anteil richtet sich nach Werten. Zu Kärnten: keine Entscheidung zur Aufteilung nach § 115 Abs 2 gefunden
(Abfragen: `KtnFLG/Verfahren.lean`).

## Befunde

* **Rest von einem Cent (`umlage_rest_beispiel`):** Zwei Parteien mit den Werten 1 und 2 tragen 100 000 Cent; die
  abgeschnittenen Anteile 33 333 und 66 666 Cent ergeben 99 999 Cent. Der Text regelt den Rest nicht.
* **Monoton (`flurverfassung_umlage_monoton`):** Bei gleicher Summe ist der Anteil bei kleinerem oder gleichem Wert nicht größer.

## Nicht modelliert

* Die Abgrenzung der Kosten nach § 114 K-FLG und der Kostenbegriff der Länder (vgl. die einzelnen Gesetze).
* Vorschüsse nach einem vorläufigen Beitragsschlüssel (K-FLG § 115 Abs 2 Satz 2): nicht modelliert.
-/

-- Modultabelle: § 115 Abs 2 K-FLG und § 16 Abs 2 Oö. FLG (Anteil nach dem Wert der Grundabfindungen: Kosten in Kärnten, Grund in Oberösterreich; gemeinsamer Baustein) | `umlage_rest_beispiel`, `flurverfassung_umlage_monoton`

namespace AustrianLawLean.Flurverfassung.Umlage

/-- Anteil einer Partei an `gesamt` (Kärnten: Kosten in Cent; Oö.: Grund, etwa in m²) nach dem Verhältnis `wert / summe` der
Grundabfindungen, abgeschnitten (Lesart, siehe Dateikopf). `none` bei `summe = 0` oder `wert > summe`. Eine abweichende
Vereinbarung (§ 115 Abs 2 K-FLG) ist als nicht getroffen angenommen. -/
def umlageCent (gesamt wert summe : Nat) : Option Nat :=
  if summe = 0 ∨ summe < wert then none else some (gesamt * wert / summe)

/-- Umlage für einen Stichtag: nur, wenn die Fassung mit dem Datum `ab` (Zahl `JJJJMMTT`) gilt; sonst `none`
(Baustein `Flurverfassung.Fassung`). -/
def umlageAb (ab stichtag gesamt wert summe : Nat) : Option Nat :=
  if AustrianLawLean.Flurverfassung.Fassung.fassungGilt ab stichtag then umlageCent gesamt wert summe else none

/-- Vor dem Datum der Fassung gibt es keine Umlage im Modell (`none`), auch bei gleichen Zahlen. -/
theorem umlageAb_vor : umlageAb 19790808 19790807 100000 1 3 = none := by
  decide

/-- Am Datum der Fassung (8. August 1979, Kärnten § 115) gilt die Umlage: 100 000 Cent mit Wert 1 von 3 ergeben 33 333 Cent. -/
theorem umlageAb_am : umlageAb 19790808 19790808 100000 1 3 = some 33333 := by
  decide

/-- Unmögliche Eingaben: Summe null oder ein Wert über der Summe ergeben kein Ergebnis; Wert gleich Summe ergibt alles. -/
theorem umlage_unmoeglich :
    umlageCent 100000 0 0 = none ∧ umlageCent 100000 5 3 = none ∧ umlageCent 100000 4 3 = none ∧
    umlageCent 100000 3 3 = some 100000 := by
  decide

/-- Umlage mit Rest (Lesart): Werte 1 und 2 bei der Summe 3 und 100 000 Cent ergeben 33 333 und 66 666 Cent, zusammen
99 999 Cent. Der Cent Rest ist im Modell nicht verteilt. -/
theorem umlage_rest_beispiel :
    umlageCent 100000 1 3 = some 33333 ∧ umlageCent 100000 2 3 = some 66666 ∧ 33333 + 66666 = 99999 := by
  decide

/-- Der Anteil ist nicht fallend im Wert: ist der Wert einer Partei höchstens so groß wie der einer anderen, ist ihr
Anteil bei gleicher Summe nicht größer. -/
theorem flurverfassung_umlage_monoton (k w w' s a b : Nat) (h : w ≤ w') (ha : umlageCent k w s = some a)
    (hb : umlageCent k w' s = some b) : a ≤ b := by
  unfold umlageCent at ha hb
  split at ha
  · cases ha
  split at hb
  · cases hb
  injection ha with ha
  injection hb with hb
  subst ha hb
  exact Nat.div_le_div_right (Nat.mul_le_mul_left k h)

/-- Beispiel zu `flurverfassung_umlage_monoton`: bei 100 000 Cent und Summe 3 steigt der Anteil von 33 333 auf 66 666, wenn der
Wert von 1 auf 2 steigt. -/
example : (33333 : Nat) ≤ 66666 :=
  flurverfassung_umlage_monoton 100000 1 2 3 33333 66666 (by decide) (by decide) (by decide)

end AustrianLawLean.Flurverfassung.Umlage
