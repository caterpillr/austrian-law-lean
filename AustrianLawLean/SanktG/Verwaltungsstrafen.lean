import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Sanktionengesetz 2024: Verwaltungsstrafen und Verjährung (§§ 17 und 18 SanktG)

Quelle: Sanktionengesetz 2024 (SanktG 2024), Gesetzesnummer 20012831, Gesamtfassung im RIS, Stand 2026-12-31.
Dokumentnummern: § 17 NOR40268368, § 18 NOR40268369.
Fassung: §§ 17 und 18 in der Fassung des FATF-Prüfungsanpassungsgesetzes 2024, BGBl. I Nr. 5/2025 (§ 23 Abs 3: ab 2026-01-01 für § 17).

Die Strafhöhen sind in Euro-Cent angegeben, die Verjährung in Jahren und Tagen.

Annahmen:
* Die Verfolgungsfrist beginnt mit der Tat (Beendigung der Tat). Der Jahrestag zählt mit (wie in `Grundlagen.Strafenfenster`).
* Die Hemmungen gelten nach dem Wortlaut nur für die Strafbarkeitsfrist (§ 17 Abs 5 und § 18 Abs 4 Satz 2: „In die Frist für die
  Strafbarkeitsverjährung … nicht eingerechnet“), also für `strafbarkeitEnde` (Eingabe `hemmungTage`). Das Modul kennt ihre Länge nicht.
  Die Verfolgungsfrist ist ohne Hemmung gerechnet, eine Untergrenze.
* ‚gegen eine juristische Person verfolgbar‘ (§ 17 Abs 4 und 7) ist eine Tatsachen-Eingabe; die Führungs- oder Kontrollstellung
  prüft das Modul nicht.

Lesarten:
* § 18 Abs 2 („bis zu 5 000 000 Euro oder bis zu dem Zweifachen des aus der Pflichtverletzung gezogenen Nutzens“, NOR40268369) und § 17 Abs 8
  („5 000 000 Euro oder 10 vH des jährlichen Gesamtumsatzes“, NOR40268368): der Wortlaut sagt nicht, welche der beiden Obergrenzen gilt. Das Modul
  nennt sie als eigene Ausgänge und entscheidet nicht; die Rechnung des Umsatzes und des Nutzens ist nicht modelliert.
* Die Umsatzgrenze gilt nach dem Wortlaut von § 17 Abs 8 auch für § 18 Abs 1 (Erschleichen) bei juristischen Personen („bei Pflichtverletzungen
  gemäß § 18 Abs. 1 oder § 18 Abs. 2“); das Modul folgt dem Wortlaut.
* § 16g (humanitäre Hilfe, ‚nach diesem Bundesgesetz ist nicht zu bestrafen‘) gilt nach dem Wortlaut auch für §§ 17 und 18. Das Modul wendet
  ihn hier nicht an: die Wertung der Ausnahme fehlt in diesen Funktionen (offener Punkt, siehe PR.md).

## Geltungsbeginn

§ 23 Abs 3: § 17 in der Fassung BGBl. I Nr. 5/2025 gilt ab 2026-01-01; § 23 Abs 3 nennt auch § 18 Abs 5 bis 8, die die Gesamtfassung nicht enthält (Lücke, in PR.md genannt). § 18 Abs 1 bis 4 gelten nach § 23 Abs 2 seit dem Inkrafttreten 2025-02-11. Das Modul nimmt für beide Paragraphen den Stichtag 2026-01-01 (`fassungsstichtag`, strenger als nötig). Davor gibt `inFassung` `none` zurück. `verfolgungEnde`, `strafbarkeitEnde` und `Verstoss.obergrenze` prüfen den Stichtag nicht selbst. § 19 Abs 2 behält für Taten vor dem Inkrafttreten das Sanktionengesetz 2010 vor (nicht modelliert).

## Rechtsprechung

Keine Rechtsprechungssätze in diesem Modul; die Abfrage liegt beim Leser (RIS-WANT Punkte 3 und 4). Ergebnis fehlt.

## Befunde

Die Verjährung der Verfolgung ist eine Untergrenze, solange Hemmungen unbekannt sind. Die Obergrenzen sind keine festen Beträge, sobald Nutzen oder Umsatz eine Rolle spielen.

## Nicht modelliert

§ 17 Abs 3 und § 18 Abs 3 (Versuch strafbar), § 18a (Veröffentlichung), § 17 Abs 6 (Zufluss an den Bund), § 16g (siehe oben), § 29 StGB (Zusammenrechnung).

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

/-- Frühestes Ende der Verfolgung: drei Jahre ab der Tat, ohne Hemmung (§ 17 Abs 5 nennt für die Verfolgung keine Hemmung). -/
def verfolgungEnde (tat : Datum) : Datum :=
  tat.plusJahre verfolgungsJahre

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
example : (Verstoss.mk .transaktion true false false).obergrenze = some .bis150000 := by decide
example : (Verstoss.mk .pflichten true true false).obergrenze = some .bis5000000OderZweifachesNutzen := by decide
example : (Verstoss.mk .pflichten true true true).obergrenze = some .bis5000000OderZehnProzentUmsatz := by decide
example : (Verstoss.mk .erschleichen true true false).obergrenze = some .bis150000 := by decide
example : (Verstoss.mk .erschleichen true true true).obergrenze = some .bis5000000OderZehnProzentUmsatz := by decide
example : (Verstoss.mk .transaktion false true true).obergrenze = none := by decide
example : verfolgungEnde beispielVerfolgung = ⟨2029, 6, 2⟩ := by decide +kernel
example : strafbarkeitEnde beispielVerfolgung 0 = ⟨2031, 6, 2⟩ := by decide +kernel
example : inFassung ⟨2025, 12, 31⟩ beispielErschleichen = none := by decide

/-! ### Sätze -/

/-- Eine natürliche Person, die etwas erschleicht, trifft nie die Obergrenze für juristische Personen oder den Zweifachen-Nutzen-Ausgang
(§ 18 Abs 1 nennt keine schwere Obergrenze für natürliche Personen). -/
theorem erschleichen_natuerlich_bis150000 (v : Verstoss) (h1 : v.art = .erschleichen) (h2 : v.vorliegend = true)
    (h3 : v.juristisch = false) : v.obergrenze = some .bis150000 := by
  unfold Verstoss.obergrenze
  simp [h1, h2, h3]

/-- Bei einer schweren Pflichtverletzung einer juristischen Person ist die Obergrenze die Summe von 5 000 000 Euro oder 10 vH des Umsatzes (§ 17 Abs 8); der Ausgang nennt beide, ohne eine der beiden zu wählen. -/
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
