import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Sanktionengesetz 2024: Verwaltungsstrafen und Verjährung (§§ 17 und 18 SanktG)

Quelle: Sanktionengesetz 2024 (SanktG 2024), Gesetzesnummer 20012831, Gesamtfassung im RIS, Stand 2026-12-31.
Dokumentnummern: § 17 NOR40268368, § 18 NOR40268369.
Fassung: §§ 17 und 18 in der Fassung des FATF-Prüfungsanpassungsgesetzes 2024, BGBl. I Nr. 5/2025 (§ 23 Abs 3: ab 2026-01-01 für
§ 17 und § 18 Abs 5 bis 8). Für die Verjährung in § 17 Abs 5 und § 18 Abs 4 gilt nach dem Wortlaut der Stand der Gesamtfassung;
das Modul nimmt den Fassungsstichtag 2026-01-01 (`fassungsstichtag`). Davor gibt `inFassung` `none` zurück (nicht modelliert).

Die Strafhöhen sind in Euro-Cent angegeben, die Verjährung in Jahren und Tagen.

Annahmen:
* Die Verfolgungsfrist beginnt mit der Tat (Beendigung der Tat). Der Jahrestag zählt mit (wie in `Grundlagen.Strafenfenster`).
* Die Hemmungen (Verfahren vor dem Bundesverwaltungsgericht, § 31 Abs 2 Z 1 bis 4 VStG) sind eine Eingabe in Tagen (`hemmungTage`);
  das Modul kennt ihre Länge nicht. Die Frist ist daher nur eine Untergrenze.
* ‚gegen eine juristische Person verfolgbar‘ (§ 17 Abs 4 und 7, § 18 Abs 5) ist eine Tatsachen-Eingabe; die Führungs- oder Kontrollstellung
  prüft das Modul nicht.

Lesarten:
* § 18 Abs 2 („bis zu 5 000 000 Euro oder bis zu dem Zweifachen des aus der Pflichtverletzung gezogenen Nutzens“, NOR40268369) und § 17 Abs 8
  („5 000 000 Euro oder 10 vH des jährlichen Gesamtumsatzes“, NOR40268368): der Wortlaut sagt nicht, welche der beiden Obergrenzen gilt. Das Modul
  nennt sie als eigene Ausgänge und entscheidet nicht; die Rechnung des Umsatzes und des Nutzens ist nicht modelliert.
* § 17 Abs 8 nennt die schwere Pflichtverletzung nur für Abs 1 und 2 des § 18. Ob sie auch für § 18 Abs 1 (Erschleichen) bei einer
  juristischen Person gilt, ist eine Lesart. Das Modul nimmt sie an, im Wortlaut steht „bei Pflichtverletzungen gemäß § 18 Abs. 1 oder § 18 Abs. 2“.

## Geltungsbeginn

SanktG 2024 § 23 Abs 3: §§ 17 und 18 (und § 18 Abs 5 bis 8) in der Fassung BGBl. I Nr. 5/2025 gelten ab 2026-01-01. Taten davor sind nicht modelliert (`inFassung`: `none`). § 19 Abs 2 behält für Taten vor dem Inkrafttreten des Gesetzes das Sanktionengesetz 2010 vor.

Nicht modelliert: § 17 Abs 3 und § 18 Abs 3 (Versuch strafbar), § 18a (Veröffentlichung), § 17 Abs 6 (Zufluss an den Bund).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17 und 18 SanktG 2024 (Verwaltungsstrafen bis 150 000 und 5 000 000 Euro, Verjährung drei und fünf Jahre) | `beispielErschleichen`, `beispielVerfolgung`

namespace AustrianLawLean.SanktG.Verwaltungsstrafen

open AustrianLawLean.Grundlagen

/-- Fassungsstichtag für die Verwaltungsstrafen und die Verjährung (siehe Dateikopf). -/
def fassungsstichtag : Datum := ⟨2026, 1, 1⟩

/-- Die Pflichtverletzung, die § 17 und § 18 SanktG bezeichnen. -/
inductive Pflichtverletzung where
  /-- § 17 Abs 1 und 2: Transaktion oder Dienstleistung entgegen einer Verordnung, einem Bescheid oder EU-Recht. -/
  | transaktion
  /-- § 18 Abs 1: Genehmigung durch unrichtige oder unvollständige Angaben erschlichen. -/
  | erschleichen
  /-- § 18 Abs 2: Anzeige-, Auskunfts-, Meldepflicht nicht vollständig oder fristgerecht erfüllt, oder vorsätzlich unrichtige Angaben. -/
  | pflichten
  deriving DecidableEq, Repr

/-- Die Obergrenzen der Geldstrafe. -/
inductive Obergrenze where
  /-- Bis zu 150 000 Euro (§ 17 Abs 1, 2, 4, 7 und 8, § 18 Abs 1 und 2). -/
  | bis150000
  /-- Bei natürlichen Personen schwerwiegend, wiederholt oder systematisch (§ 18 Abs 2): bis zu 5 000 000 Euro oder bis zum
  Zweifachen des Nutzens. Welche der beiden gilt, ist eine Lesart (siehe Dateikopf). -/
  | bis5000000OderZweifachesNutzen
  /-- Bei juristischen Personen schwerwiegend, wiederholt oder systematisch: bis zu 5 000 000 Euro oder 10 vH des jährlichen
  Gesamtumsatzes (§ 17 Abs 8). Die Umsatzgrenze ist nicht gerechnet. -/
  | bis5000000OderZehnProzentUmsatz
  deriving DecidableEq, Repr

/-- Der feste Euro-Betrag der Obergrenze in Cent, wenn er allein gilt. -/
def Obergrenze.festCent : Obergrenze → Option Nat
  | .bis150000 => some 15000000
  | .bis5000000OderZweifachesNutzen => none
  | .bis5000000OderZehnProzentUmsatz => none

/-- Tatsachen einer Verwaltungsübertretung nach § 17 oder § 18 SanktG. -/
structure Verstoss where
  art : Pflichtverletzung
  /-- Die Pflichtverletzung liegt vor. -/
  vorliegend : Bool
  /-- Schwerwiegend, wiederholt oder systematisch (§ 17 Abs 8, § 18 Abs 2 Satz 2). -/
  schwerwiegend : Bool
  /-- Die Geldstrafe richtet sich gegen eine juristische Person (§ 17 Abs 4 und 7 erfüllt). -/
  juristisch : Bool
  deriving DecidableEq, Repr

/-- Die Obergrenze der Geldstrafe, `none`, wenn die Pflichtverletzung nicht vorliegt. -/
def Verstoss.obergrenze (v : Verstoss) : Option Obergrenze :=
  if !v.vorliegend then none
  else if v.schwerwiegend && (decide (v.art = Pflichtverletzung.pflichten) || (decide (v.art = Pflichtverletzung.erschleichen) && v.juristisch)) then
    if v.juristisch then some .bis5000000OderZehnProzentUmsatz
    else some .bis5000000OderZweifachesNutzen
  else some .bis150000

/-- Verjährung: die Verfolgungsfrist beträgt drei Jahre (statt einem Jahr, § 31 Abs 1 VStG). -/
def verfolgungsJahre : Nat := 3

/-- Die Strafbarkeitsfrist beträgt fünf Jahre (statt drei Jahren, § 31 Abs 2 VStG). -/
def strafbarkeitsJahre : Nat := 5

/-- Frühestes Ende der Verfolgung, mit `hemmungTage` Tagen Hemmung (Verfahren vor dem Bundesverwaltungsgericht und § 31 Abs 2
Z 1 bis 4 VStG). Mit null Hemmungstagen ist es das Ende ohne jede Hemmung, also eine Untergrenze. -/
def verfolgungEnde (tat : Datum) (hemmungTage : Nat) : Datum :=
  (tat.plusJahre verfolgungsJahre).plusTage hemmungTage

/-- Ende der Strafbarkeit, mit `hemmungTage` Tagen Hemmung. -/
def strafbarkeitEnde (tat : Datum) (hemmungTage : Nat) : Datum :=
  (tat.plusJahre strafbarkeitsJahre).plusTage hemmungTage

/-- Der Obergrenzen-Befund ab dem Fassungsstichtag; davor `none`. -/
def inFassung (tatzeit : Datum) (v : Verstoss) : Option (Option Obergrenze) :=
  Fassungsstichtag.abStichtag fassungsstichtag tatzeit v.obergrenze

/-! ### Beispiele (Nicht-Leerheit) -/

/-- Erschleichen einer Genehmigung durch eine natürliche Person, nicht schwer. -/
def beispielErschleichen : Verstoss :=
  ⟨.erschleichen, true, false, false⟩

/-- Ein Tatbestand am 2. Juni 2026. -/
def beispielVerfolgung : Datum := ⟨2026, 6, 2⟩

example : beispielErschleichen.obergrenze = some .bis150000 := by decide
example : (Verstoss.mk .pflichten true true false).obergrenze = some .bis5000000OderZweifachesNutzen := by decide
example : (Verstoss.mk .pflichten true true true).obergrenze = some .bis5000000OderZehnProzentUmsatz := by decide
example : (Verstoss.mk .erschleichen true true false).obergrenze = some .bis150000 := by decide
example : (Verstoss.mk .erschleichen true true true).obergrenze = some .bis5000000OderZehnProzentUmsatz := by decide
example : (Verstoss.mk .transaktion false true true).obergrenze = none := by decide
example : verfolgungEnde beispielVerfolgung 0 = ⟨2029, 6, 2⟩ := by decide +kernel
example : strafbarkeitEnde beispielVerfolgung 0 = ⟨2031, 6, 2⟩ := by decide +kernel
example : inFassung ⟨2025, 12, 31⟩ beispielErschleichen = none := by decide

/-! ### Sätze -/

/-- Eine natürliche Person, die etwas erschleicht, trifft nie die Obergrenze für juristische Personen oder den Zweifachen-Nutzen-Ausgang
(§ 18 Abs 1 nennt keine schwere Obergrenze für natürliche Personen). -/
theorem erschleichen_natuerlich_bis150000 (v : Verstoss) (h1 : v.art = .erschleichen) (h2 : v.vorliegend = true)
    (h3 : v.juristisch = false) : v.obergrenze = some .bis150000 := by
  unfold Verstoss.obergrenze
  simp [h1, h2, h3]

/-- Die Obergrenze für juristische Personen bei einer schweren Pflichtverletzung ist die Umsatzgrenze, nicht die feste Summe. -/
theorem juristisch_schwer_umsatz (v : Verstoss) (h1 : v.art = .pflichten) (h2 : v.vorliegend = true)
    (h3 : v.schwerwiegend = true) (h4 : v.juristisch = true) :
    v.obergrenze = some .bis5000000OderZehnProzentUmsatz := by
  unfold Verstoss.obergrenze
  simp [h1, h2, h3, h4]

/-- Ohne Pflichtverletzung gibt es keine Obergrenze. -/
theorem nicht_vorliegend_keine_obergrenze (v : Verstoss) (h : v.vorliegend = false) :
    v.obergrenze = none := by
  unfold Verstoss.obergrenze
  simp [h]

/-- Die Verfolgungsfrist liegt vor der Strafbarkeitsfrist (drei Jahre vor fünf Jahren). -/
theorem verfolgung_vor_strafbarkeit : verfolgungsJahre < strafbarkeitsJahre := by
  decide

end AustrianLawLean.SanktG.Verwaltungsstrafen
