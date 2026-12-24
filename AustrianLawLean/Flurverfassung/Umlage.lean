import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Flurverfassung.Fassung

/-!
# Flurverfassung: Umlage der gemeinsamen Kosten nach dem Wert der Grundabfindungen (gemeinsamer Baustein)

Keine Rechtsauskunft. Siehe README.

Gemeinsamer Baustein für die Umlage nach dem Wert der Grundabfindungen. Er ist nicht die ganze Kostenregel: Oö. § 17 Abs 1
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
* **Summe null (Lesart):** Haben alle Parteien den Wert null, ergibt die Umlage null.
* **Befreiungen nicht hier (Lesart):** Die Befreiung von Parteien mit geringem Vorteil (Kärnten § 20 Abs 2, Oö. § 16 Abs 2)
  und die Härteklausel (Kärnten § 115 Abs 3) sind Wertungen und stehen nicht in diesem Baustein.

## Rechtsprechung

Keine Entscheidung zur Umlage im Modell gefunden (Abfragen zu Kärnten: `KtnFLG/Verfahren.lean`; zum Oö. FLG ist keine eigene zu § 16 gemacht). Das Modell folgt dem Wortlaut.

## Befunde

* **Rest von einem Cent (`umlage_rest_beispiel`):** Zwei Parteien mit den Werten 1 und 2 tragen 100 000 Cent; die
  abgeschnittenen Anteile 33 333 und 66 666 Cent ergeben 99 999 Cent. Der Text regelt den Rest nicht.
* **Monoton (`umlage_monoton`):** Bei gleicher Summe steigt der Anteil einer Partei nicht, wenn ihr Wert nicht steigt.

## Nicht modelliert

* Die Abgrenzung der Kosten nach § 114 K-FLG und der Kostenbegriff der Länder (vgl. die einzelnen Gesetze).
* Vorschüsse nach einem vorläufigen Beitragsschlüssel (K-FLG § 115 Abs 2 Satz 2): nicht modelliert.
-/

-- Modultabelle: § 115 Abs 2 K-FLG und § 16 Abs 2 Oö. FLG (Umlage nach dem Wert der Grundabfindungen, gemeinsamer Baustein) | `umlage_rest_beispiel`, `umlage_monoton`

namespace AustrianLawLean.Flurverfassung.Umlage

/-- Umlage eines Kostenbetrags in Cent nach dem Verhältnis `wert / summe` der Grundabfindungen, abgeschnitten (Lesart,
siehe Dateikopf). Ist `summe = 0`, ist die Umlage `0`. -/
def umlageCent (kostenCent wert summe : Nat) : Nat :=
  if summe = 0 then 0 else kostenCent * wert / summe

/-- Umlage für einen Stichtag: nur, wenn die Fassung mit dem Datum `ab` (Zahl `JJJJMMTT`) gilt; sonst `none`
(Baustein `Flurverfassung.Fassung`). -/
def umlageAb (ab stichtag kostenCent wert summe : Nat) : Option Nat :=
  if AustrianLawLean.Flurverfassung.Fassung.fassungGilt ab stichtag then some (umlageCent kostenCent wert summe) else none

/-- Vor dem Datum der Fassung gibt es keine Umlage im Modell (`none`), auch bei gleichen Zahlen. -/
theorem umlageAb_vor : umlageAb 19790808 19780101 100000 1 3 = none := by
  decide

/-- Am Datum der Fassung (8. August 1979, Kärnten § 115) gilt die Umlage: 100 000 Cent mit Wert 1 von 3 ergeben 33 333 Cent. -/
theorem umlageAb_am : umlageAb 19790808 19790808 100000 1 3 = some 33333 := by
  decide

/-- Umlage mit Rest (Lesart): Werte 1 und 2 bei der Summe 3 und 100 000 Cent ergeben 33 333 und 66 666 Cent, zusammen
99 999 Cent. Der Cent Rest ist im Modell nicht verteilt. -/
theorem umlage_rest_beispiel :
    umlageCent 100000 1 3 = 33333 ∧ umlageCent 100000 2 3 = 66666 ∧
    umlageCent 100000 1 3 + umlageCent 100000 2 3 = 99999 := by
  decide

/-- Umlage ist nicht fallend in ihrem Wert: ist der Wert einer Partei höchstens so groß wie der einer anderen, ist ihr
Anteil bei gleicher Summe nicht größer. -/
theorem umlage_monoton (k w w' s : Nat) (h : w ≤ w') :
    umlageCent k w s ≤ umlageCent k w' s := by
  unfold umlageCent
  split
  · exact Nat.le_refl _
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left k h)

/-- Beispiel zu `umlage_monoton`: bei 100 000 Cent und Summe 3 steigt der Anteil von 33 333 auf 66 666, wenn der Wert von 1
auf 2 steigt. -/
example : umlageCent 100000 1 3 ≤ umlageCent 100000 2 3 :=
  umlage_monoton 100000 1 2 3 (by decide)

end AustrianLawLean.Flurverfassung.Umlage
