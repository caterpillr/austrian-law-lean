import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Arzneiwaren-Einfuhr: Verwaltungsstrafe (§ 21 Abs 1 und 2 Arzneiwareneinfuhrgesetz 2010)

Fassung: Arzneiwareneinfuhrgesetz 2010, Gesetzesnummer 20006868, geltende Fassung am 31. Dezember 2026 (RIS): § 21 (`NOR40259244`).

Zitat (Wortlaut der Fassung): § 21 Abs 1 begeht eine Verwaltungsübertretung, „sofern die Tat nicht den Tatbestand einer in die Zuständigkeit der Gerichte
fallenden strafbaren Handlung bildet“, und „ist mit Geldstrafe bis zu 3 600 Euro, im Wiederholungsfall mit einer Geldstrafe bis zu 7 260 Euro zu bestrafen.“
§ 21 Abs 2: „Der Versuch ist strafbar.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Annahmen (Lesart)

* **Höchstbetrag, nicht Strafe:** Das Modell nennt den gesetzlichen Rahmen. Die Strafe im Einzelfall setzt die Behörde nach dem VStG fest; das Modell rechnet sie nicht.
* **Wiederholung** ist eine Rechtsfrage, die das Gesetz nicht näher erklärt. Sie kommt als Wertung herein; `offen` heißt: das Modell gibt keine Zahl.
* **Gerichtlich strafbar:** Die Verwaltungsübertretung entfällt, wenn die Tat eine gerichtlich strafbare Handlung ist. Ob das zutrifft, ist eine Eingabe.

## Befunde

* **Der Wiederholungsrahmen ist höher (`aweg_strafe_wiederholung_hoeher`):** 7 260 Euro gegenüber 3 600 Euro (Fassung des RIS).
* **Eine gerichtlich strafbare Tat ist keine Verwaltungsübertretung (`strafe_gerichtlich_keine_uebertretung`, ausgewiesen):** Das ist die Subsidiarität des Satzes 1.
* **Zwei Beträge:** § 7 Abs 1 des Arzneibuchgesetzes 2012 nennt für die Wiederholung 7 200 Euro, dieses Gesetz 7 260 Euro. Jedes Gesetz rechnet das Modell nach seinem Wortlaut (siehe `ArzneibuchG/Pflichten`).

## Nicht modelliert

* Die einzelnen Tatbestände des Abs 1 (Z 1 bis 7: Einfuhr ohne Bescheinigung, Verbringen ohne Meldung, Blutprodukte, Heilvorkommen, Aufzeichnungen, Behinderung der
  Kontrolle); das Modell kennt keinen Tatbestand.
* Der Versuch (Abs 2) ist strafbar, aber nicht gerechnet.
* Der Verfall (Abs 3): vorsätzliche Tat, und auch ohne verfolgbare Person möglich. Er ist eine Befugnis; das Modell rechnet ihn nicht.
* Die Fassung vor 1. Jänner 2024 und die Strafzumessung.

## Geltungsbeginn

Die Strafnorm gilt in der Fassung des RIS. § 21 Abs 1 Z 2 stammt aus BGBl. I Nr. 194/2023 (§ 26 Abs 9, Tag nach der Kundmachung; das Datum ist nicht gelesen). Der Strafrahmen des Eingangssatzes
ist in den Übergangsbestimmungen nicht genannt: ob er seit 2010 unverändert ist, ist nicht verglichen. `inGeltung` zeigt den Tag; die Ergebnisfunktionen rufen es nicht auf, Sachverhalte vor 2024 sind nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 21 Abs 1 und 2 AWEG (Verwaltungsstrafe 3 600 Euro, Wiederholung 7 260 Euro, subsidiär zu gerichtlichen Taten) | `aweg_strafe_wiederholung_hoeher`, `strafe_gerichtlich_keine_uebertretung`

namespace AustrianLawLean.AWEG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Der Tag, ab dem die Regeln dieses Moduls in der geprüften Fassung gelten (1. Jänner 2024). -/
def geltungsbeginn : Datum := ⟨2024, 1, 1⟩

/-- `ja` ab dem Geltungsbeginn. Davor kennt das Modell die frühere Fassung nicht und gibt `offen`, nie ein Ergebnis aus der neuen Fassung. -/
def inGeltung (tag : Datum) : Wertung :=
  if Datum.le geltungsbeginn tag then ja else offen

/-- Der Höchstbetrag der Geldstrafe in Cent (§ 21 Abs 1): 3 600 Euro, im Wiederholungsfall 7 260 Euro. `none`, wenn die Wiederholung offen ist. -/
def hoechstbetragCent : Wertung → Option Nat
  | .ja => some 726000
  | .nein => some 360000
  | .offen => none

/-- Nicht gerichtlich strafbar (Subsidiarität nach § 21 Abs 1 Satz 1). Ob einer der Tatbestände Z 1 bis 7 erfüllt ist, prüft das Modell nicht: `ja` heißt nur, dass die Tat nicht gerichtlich strafbar ist. -/
def nichtGerichtlich (gerichtlich : Wertung) : Wertung :=
  nicht gerichtlich

/-- Ausgewiesen: Der Wiederholungsrahmen liegt über dem Rahmen beim ersten Mal. -/
theorem aweg_strafe_wiederholung_hoeher : (hoechstbetragCent .ja).getD 0 > (hoechstbetragCent .nein).getD 0 := by
  decide

/-- Ausgewiesen: Eine gerichtlich strafbare Tat ist keine Verwaltungsübertretung. -/
theorem strafe_gerichtlich_keine_uebertretung : nichtGerichtlich .ja = .nein := rfl

/-- Beispiele: Ersttat ist 3 600 Euro, Wiederholung 7 260 Euro, offene Wiederholung ergibt keine Zahl. -/
example : hoechstbetragCent .nein = some 360000 ∧ hoechstbetragCent .ja = some 726000 ∧ hoechstbetragCent .offen = none := by
  decide

/-- Beispiele zur Subsidiarität: eine nicht gerichtlich strafbare Tat ist Verwaltungsübertretung; offen bleibt offen. -/
example : nichtGerichtlich .nein = .ja ∧ nichtGerichtlich .offen = .offen := by
  decide

example : inGeltung ⟨2023, 12, 31⟩ = .offen ∧ inGeltung ⟨2024, 1, 1⟩ = .ja := by
  decide

end AustrianLawLean.AWEG.Strafen
