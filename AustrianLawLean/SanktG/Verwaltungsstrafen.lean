import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fassungsstichtag
import AustrianLawLean.Grundlagen.Wertung

/-!
# Sanktionengesetz 2024: Verwaltungsstrafen und Verjährung (§§ 17 und 18 SanktG)

Quelle: Sanktionengesetz 2024 (SanktG 2024), Gesetzesnummer 20012831, Gesamtfassung im RIS, Stand 2026-12-31.
Dokumentnummern: § 17 NOR40268368, § 18 NOR40268369.
Fassung: §§ 17 und 18 in der Fassung des FATF-Prüfungsanpassungsgesetzes 2024, BGBl. I Nr. 5/2025 (§ 23 Abs 3: ab 2026-01-01 für § 17 und § 18 Abs 5 bis 8).
VStG § 22 Abs 1 (NOR40147707): Verwaltungsstrafe nur, wenn die Tat keinen gerichtlichen Tatbestand bildet.

Die Strafhöhen sind in Euro-Cent angegeben, die Verjährung in Jahren und Tagen.

Annahmen:
* Die Verfolgungsfrist beginnt mit der Tat (Beendigung der Tat). Der Jahrestag zählt mit (wie in `Grundlagen.Strafenfenster`).
* Die Hemmungen gelten nach dem Wortlaut nur für die Strafbarkeitsfrist (§ 17 Abs 5 und § 18 Abs 4 Satz 2: „In die Frist für die
  Strafbarkeitsverjährung … nicht eingerechnet“), also für `strafbarkeitEnde` (Eingabe `hemmungTage`). Das Modul kennt ihre Länge nicht.
  Die Verfolgungsfrist ist ohne Hemmung gerechnet.
* ‚gegen eine juristische Person‘ (§ 17 Abs 4, § 18 Abs 7) ist eine Tatsachen-Eingabe; die Führungs- oder Kontrollstellung und die
  Zuständigkeit der Finanzmarktaufsicht prüft das Modul nicht.
* Ob die Tat einen gerichtlichen Tatbestand bildet (§ 16, § 16a, § 16b SanktG; VStG § 22 Abs 1), ist eine Tatsachen-Eingabe.
  Das SanktG bestimmt in §§ 17 und 18 nichts anderes (Lesart).

Lesarten:
* § 18 Abs 2 („bis zu 5 000 000 Euro oder bis zu dem Zweifachen des aus der Pflichtverletzung gezogenen Nutzens“, NOR40268369) und § 18 Abs 8
  („5 000 000 Euro oder 10 vH des jährlichen Gesamtumsatzes“, NOR40268369): der Wortlaut sagt nicht, welche der beiden Obergrenzen gilt. Das Modul
  nennt sie als eigene Ausgänge und entscheidet nicht; die Rechnung des Umsatzes und des Nutzens ist nicht modelliert.
* § 18 Abs 8 nennt „Pflichtverletzungen gemäß § 18 Abs. 1 oder § 18 Abs. 2“; die hohe Grenze gilt bei juristischen Personen deshalb auch für
  das Erschleichen.
* § 16g (‚Nach diesem Bundesgesetz ist nicht zu bestrafen‘) erfasst nach dem Wortlaut auch §§ 17 und 18. Die Ausnahme ist eine Wertung
  (`humanitaer`); bei `offen` bleibt die Obergrenze offen.

## Geltungsbeginn

§ 23 Abs 3: § 17 und § 18 Abs 5 bis 8 in der Fassung BGBl. I Nr. 5/2025 gelten ab 2026-01-01. § 18 Abs 1 bis 4 gelten nach § 23 Abs 2 schon seit
der Kundmachung des Gesetzes. Das Modul nimmt für beide Paragraphen den Stichtag 2026-01-01 (`fassungsstichtag`, strenger als nötig). Davor gibt
`inFassung` `none` zurück. `verfolgungEnde`, `strafbarkeitEnde` und `Verstoss.obergrenze` prüfen den Stichtag nicht selbst. § 19 Abs 2 behält für
Taten vor dem Inkrafttreten das Sanktionengesetz 2010 vor (nicht modelliert).

## Rechtsprechung

Keine Rechtsprechungssätze. Im RIS gesucht (31. 12. 2026): OGH zur Norm § 18 und VwGH zur Norm § 17 SanktG 2024 ohne Treffer. Nicht gesucht:
OGH zu § 17, VwGH zu § 18, Normsuche beim VfGH; Volltexttreffer zu „Sanktionengesetz“ betreffen andere Bestimmungen. Materialien nicht gelesen.

## Befunde

Die Hemmung verlängert nach dem Wortlaut nur die Strafbarkeitsfrist, nicht die Verfolgungsfrist. Die Obergrenzen sind keine festen Beträge, sobald Nutzen oder Umsatz eine Rolle spielen.

## Nicht modelliert

§ 17 Abs 3 und § 18 Abs 3 (Versuch strafbar), § 18a (Veröffentlichung), § 18 Abs 5 (Zuständigkeit), § 18 Abs 6 (Zufluss an den Bund), § 29 StGB (Zusammenrechnung).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 17 und 18 SanktG 2024 (Verwaltungsstrafen bis 150 000 und 5 000 000 Euro, Verjährung drei und fünf Jahre) | `beispielErschleichen`, `beispielVerfolgung`

namespace AustrianLawLean.SanktG.Verwaltungsstrafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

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
  /-- Bis zu 150 000 Euro (§ 17 Abs 1, 2 und 4, § 18 Abs 1, 2 und 8). -/
  | bis150000
  /-- Bei natürlichen Personen schwerwiegend, wiederholt oder systematisch (§ 18 Abs 2): bis zu 5 000 000 Euro oder bis zum
  Zweifachen des Nutzens. Welche der beiden gilt, ist eine Lesart (siehe Dateikopf). -/
  | bis5000000OderZweifachesNutzen
  /-- Bei juristischen Personen schwerwiegend, wiederholt oder systematisch: bis zu 5 000 000 Euro oder 10 vH des jährlichen
  Gesamtumsatzes (§ 18 Abs 8). Die Umsatzgrenze ist nicht gerechnet. -/
  | bis5000000OderZehnProzentUmsatz
  /-- Die Tat bildet einen gerichtlichen Tatbestand: keine Verwaltungsstrafe (VStG § 22 Abs 1). -/
  | gerichtlichStrafbar
  /-- § 16g trifft zu: nach diesem Bundesgesetz nicht zu bestrafen. -/
  | nichtZuBestrafen
  /-- Ob § 16g zutrifft, ist offen. -/
  | offenHumanitaer
  deriving DecidableEq, Repr

/-- Der feste Euro-Betrag der Obergrenze in Cent, wenn er allein gilt. -/
def Obergrenze.festCent : Obergrenze → Option Nat
  | .bis150000 => some 15000000
  | .bis5000000OderZweifachesNutzen => none
  | .bis5000000OderZehnProzentUmsatz => none
  | .gerichtlichStrafbar => none
  | .nichtZuBestrafen => none
  | .offenHumanitaer => none

/-- Tatsachen einer Verwaltungsübertretung nach § 17 oder § 18 SanktG. -/
structure Verstoss where
  art : Pflichtverletzung
  /-- Die Pflichtverletzung liegt vor. -/
  vorliegend : Bool
  /-- Schwerwiegend, wiederholt oder systematisch (§ 18 Abs 2 Satz 2 und Abs 8). -/
  schwerwiegend : Bool
  /-- Die Geldstrafe richtet sich gegen eine juristische Person (§ 17 Abs 4 oder § 18 Abs 7 erfüllt). -/
  juristisch : Bool
  /-- Die Tat bildet einen gerichtlichen Tatbestand (VStG § 22 Abs 1). Pflichtfeld. -/
  gerichtlichStrafbar : Bool
  /-- § 16g: humanitäre Hilfe. Pflichtfeld. -/
  humanitaer : Wertung
  deriving DecidableEq, Repr

/-- Die Obergrenze der Geldstrafe, `none`, wenn die Pflichtverletzung nicht vorliegt. -/
def Verstoss.obergrenze (v : Verstoss) : Option Obergrenze :=
  if !v.vorliegend then none
  else if v.humanitaer = Wertung.ja then some .nichtZuBestrafen
  else if v.gerichtlichStrafbar then some .gerichtlichStrafbar
  else if v.humanitaer = Wertung.offen then some .offenHumanitaer
  else if v.schwerwiegend && (decide (v.art = Pflichtverletzung.pflichten) || (decide (v.art = Pflichtverletzung.erschleichen) && v.juristisch)) then
    if v.juristisch then some .bis5000000OderZehnProzentUmsatz
    else some .bis5000000OderZweifachesNutzen
  else some .bis150000

/-- Verjährung: die Verfolgungsfrist beträgt drei Jahre (statt einem Jahr, § 31 Abs 1 VStG). -/
def verfolgungsJahre : Nat := 3

/-- Die Strafbarkeitsfrist beträgt fünf Jahre (statt drei Jahren, § 31 Abs 2 VStG). -/
def strafbarkeitsJahre : Nat := 5

/-- Ende der Verfolgungsverjährung: drei Jahre ab der Tat (§ 17 Abs 5 und § 18 Abs 4 nennen für sie keine Hemmung). -/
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
  ⟨.erschleichen, true, false, false, false, .nein⟩

/-- Ein Tatbestand am 2. Juni 2026. -/
def beispielVerfolgung : Datum := ⟨2026, 6, 2⟩

example : beispielErschleichen.obergrenze = some .bis150000 := by decide
example : (Verstoss.mk .transaktion true false false false .nein).obergrenze = some .bis150000 := by decide
example : (Verstoss.mk .pflichten true true false false .nein).obergrenze = some .bis5000000OderZweifachesNutzen := by decide
example : (Verstoss.mk .pflichten true true true false .nein).obergrenze = some .bis5000000OderZehnProzentUmsatz := by decide
example : (Verstoss.mk .erschleichen true true false false .nein).obergrenze = some .bis150000 := by decide
example : (Verstoss.mk .erschleichen true true true false .nein).obergrenze = some .bis5000000OderZehnProzentUmsatz := by decide
example : (Verstoss.mk .transaktion false true true false .nein).obergrenze = none := by decide
example : (Verstoss.mk .transaktion true false false true .nein).obergrenze = some .gerichtlichStrafbar := by decide
example : (Verstoss.mk .transaktion true false false false .ja).obergrenze = some .nichtZuBestrafen := by decide
example : (Verstoss.mk .transaktion true false false false .offen).obergrenze = some .offenHumanitaer := by decide
example : verfolgungEnde beispielVerfolgung = ⟨2029, 6, 2⟩ := by decide +kernel
example : strafbarkeitEnde beispielVerfolgung 0 = ⟨2031, 6, 2⟩ := by decide +kernel
example : inFassung ⟨2025, 12, 31⟩ beispielErschleichen = none := by decide

/-! ### Sätze -/

/-- Eine natürliche Person, die etwas erschleicht, trifft nie die Obergrenze für juristische Personen oder den Zweifachen-Nutzen-Ausgang
(§ 18 Abs 1 nennt keine schwere Obergrenze für natürliche Personen). -/
theorem erschleichen_natuerlich_bis150000 (v : Verstoss) (h1 : v.art = .erschleichen) (h2 : v.vorliegend = true)
    (h3 : v.juristisch = false) (h4 : v.gerichtlichStrafbar = false) (h5 : v.humanitaer = .nein) :
    v.obergrenze = some .bis150000 := by
  unfold Verstoss.obergrenze
  simp [h1, h2, h3, h4, h5]

/-- Bei einer schweren Pflichtverletzung einer juristischen Person ist die Obergrenze entweder 5 000 000 Euro oder 10 vH des Umsatzes (§ 18 Abs 8); der Ausgang nennt beide, ohne eine der beiden zu wählen. -/
theorem juristisch_schwer_umsatz (v : Verstoss) (h1 : v.art = .pflichten) (h2 : v.vorliegend = true)
    (h3 : v.schwerwiegend = true) (h4 : v.juristisch = true) (h5 : v.gerichtlichStrafbar = false) (h6 : v.humanitaer = .nein) :
    v.obergrenze = some .bis5000000OderZehnProzentUmsatz := by
  unfold Verstoss.obergrenze
  simp [h1, h2, h3, h4, h5, h6]

/-- Ohne Pflichtverletzung gibt es keine Obergrenze. -/
theorem nicht_vorliegend_keine_obergrenze (v : Verstoss) (h : v.vorliegend = false) :
    v.obergrenze = none := by
  unfold Verstoss.obergrenze
  simp [h]

/-- Bildet die Tat einen gerichtlichen Tatbestand, gibt es in keinem Fall einen Strafrahmen der §§ 17 und 18. -/
theorem gerichtlich_keine_geldstrafe (v : Verstoss) (h1 : v.vorliegend = true) (h2 : v.gerichtlichStrafbar = true)
    (h3 : v.humanitaer ≠ .ja) : v.obergrenze = some .gerichtlichStrafbar := by
  unfold Verstoss.obergrenze
  simp [h1, h2, h3]

end AustrianLawLean.SanktG.Verwaltungsstrafen
