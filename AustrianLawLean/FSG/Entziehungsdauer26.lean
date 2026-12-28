import AustrianLawLean.FSG.Vormerksystem
import AustrianLawLean.StVO.Alkohol
import AustrianLawLean.Grundlagen.Fassungsstichtag

/-!
# Entziehung der Lenkberechtigung: erstmalig oder wiederholt, Verfahren und Verweigerung (§ 26 FSG)

Fassung: RIS, geltende Fassung am 28. Dezember 2026. FSG (Gesetzesnummer `10012723`): § 26 (`NOR40277412`),
§ 41 (`NOR40277419`).

Zitate:
* **§ 26 Abs 5 FSG:** „Eine Übertretung gemäß Abs. 1 oder 2 gilt als erstmalig, wenn eine vorher begangene
  Übertretung der gleichen Art zum Zeitpunkt der Begehung bereits länger als fünf Jahre zurückliegt.“
* **§ 26 Abs 2a Satz 2 FSG:** „Eine nach Ablauf von vier Jahren seit der letzten Übertretung begangene
  derartige Übertretung gilt als erstmalig begangen.“ (Gleichlautend § 26 Abs 3 Schlussteil.)
* **§ 41 Abs 14 Satz 2 FSG:** „Für Delikte, die vor dem 1. September 2021 begangen wurden, ist für die
  Fristberechnung zur Beurteilung der Frage, ob ein Delikt erstmalig begangen ist (§ 24 Abs. 3 Z 2, § 26
  Abs. 2a zweiter Satz und § 26 Abs. 3 zweiter und dritter Satz) die bis 1. September 2021 geltende Frist
  von zwei Jahren anzuwenden.“
* **§ 26 Abs 4 FSG:** „Eine Entziehung gemäß Abs. 3 darf erst ausgesprochen werden, wenn das
  Strafverfahren in erster Instanz durch Strafbescheid abgeschlossen ist. Bei erstmaligen Entziehungen
  gemäß Abs. 3 darf die Behörde keine begleitenden Maßnahmen anordnen, es sei denn, die Übertretung
  erfolgte durch einen Probeführerscheinbesitzer.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* **Jahrestag.** ‚Länger als fünf Jahre‘ und ‚nach Ablauf von vier Jahren‘: Am Jahrestag der früheren Tat
  ist die Frist noch nicht überschritten, die neue Tat ist dort also nicht erstmalig. Der Jahrestag wird mit
  `Datum.plusJahre` gebildet (29. Februar wird zum 28. Februar).
* **Übergang 2021.** Ob § 41 Abs 14 Satz 2 schon gilt, wenn nur die frühere Tat vor dem 1. September 2021
  liegt und die neue danach, sagt der Satz nicht deutlich; in diesem Fall ist eine frühere Tat, die mehr als
  zwei, aber höchstens vier Jahre zurückliegt, `offen`. Für neue Taten vor dem 1. September 2021 gilt das
  alte Recht, das nicht gelesen ist (`offen`).
* **Gelesene Fassung.** `vorgeschichte`, `fuenfJahreZurueck` und `entziehungBeiVerweigerung` antworten erst
  für Taten ab dem 1. September 2026 (`NOR40277412`); davor `none`. `StVO.Alkohol.entziehungsdauer` selbst
  nimmt keinen Tag und setzt diese Fassung voraus.
* **Nachweis nach einer Vortat mit 1,2 Promille.** ‚Erstmalig‘ steht in § 26 Abs 2 Z 1 (Abs 5: ‚Übertretung
  der gleichen Art‘); nach einer Tat nach § 99 Abs 1a gilt Z 5. Die Ausnahme des VwGH ist für die erstmalige
  Begehung nach § 99 Abs 1 lit b ausgesprochen. Ob der Nachweis auch nach einer Tat nach Abs 1a hilft, ist
  `offen`. Eine Vortat nach Abs 1b ist in den Z 1 bis 7 für eine neue Tat nach Abs 1 nicht genannt: Es bleibt
  Z 1 und damit die Ausnahme (**Lesart**).

## Rechtsprechung

* **VwGH Ra 2025/11/0140** (28. Juli 2026, `ECLI:AT:VWGH:2026:RA2025110140.L01`, Zurückweisungsbeschluss):
  Bei erstmaliger Verweigerung nach § 99 Abs 1 lit b StVO macht »auch hier ein positiver Nachweis, nicht durch
  Alkohol beeinträchtigt gewesen zu sein, eine Entziehung der Lenkberechtigung unzulässig«
  (`entziehungBeiVerweigerung`). Der Satz gibt VwGH 2003/11/0142 wieder und trug den Beschluss nicht (**obiter**):
  Ein Nachweis lag nicht vor, die Revision wurde zurückgewiesen. Die Strafe nach § 99 Abs 1 lit b hängt vom
  Nachweis nicht ab (Rz 8 des Beschlusses).
* **VwGH Ra 2026/01/0044** (16. April 2026, `ECLI:AT:VWGH:2026:RA2026010044.L02`): Die Entziehung nach
  § 26 Abs 2a setzt keine Bestrafung voraus; § 26 Abs 4 Satz 1 betrifft nur Abs 3.
* **VwGH Ro 2025/11/0004** (7. April 2026, `ECLI:AT:VWGH:2026:RO2025110004.J02`, Beschluss, Punkt 4.1.2):
  Die Entziehung nach § 26 ist unabhängig davon auszusprechen, ob der Lenker noch als verkehrsunzuverlässig
  anzusehen ist; siehe `FSG/Entziehung.lean`.

## Spannungen

### Verweigerung des Alkotests: Ein Nachweis der Nüchternheit verhindert die Entziehung
**Art:** Einschränkung

**Wortlaut:** § 26 Abs 2 Z 1 FSG: „erstmalig ein Delikt gemäß § 99 Abs. 1 StVO 1960 begangen, so ist die
Lenkberechtigung auf die Dauer von mindestens sechs Monaten zu entziehen,“. § 99 Abs 1 lit b StVO ist die
Verweigerung.

**Rechtsprechung:** VwGH Ra 2025/11/0140, `ECLI:AT:VWGH:2026:RA2025110140.L01`: bei erstmaliger
Verweigerung macht »auch hier ein positiver Nachweis, nicht durch Alkohol beeinträchtigt gewesen zu sein,
eine Entziehung der Lenkberechtigung unzulässig«; ob der Lenker für das Fehlen des Nachweises etwas kann,
ist nach demselben Rechtssatz ohne Bedeutung.

**Modell:** `FSG.Entziehungsdauer26.entziehungBeiVerweigerung` folgt dem VwGH; nach dem Wortlaut allein bliebe
es bei mindestens sechs Monaten (`fsg_verweigerung_wortlaut_und_rechtsprechung`).

## Befunde

* Eine frühere Tat nach § 99 Abs 1 bis 1b StVO zählt fünf Jahre, auch noch am fünften Jahrestag
  (`fsg_fuenf_jahre_grenztag`); Geschwindigkeit und die Übertretungen des § 7 Abs 3 Z 3 zählen vier Jahre
  (`fsg_vier_jahre_grenztag`).
* Den Alkotest zu verweigern hilft auch dem Nüchternen nicht gegen die Strafe; beim ersten Mal und mit Nachweis
  bleibt nur der Führerschein (`fsg_verweigerung_wortlaut_und_rechtsprechung`).

## Nicht modelliert

* @nicht-modelliert 10012723/p26/abs6: Verordnung für wissenschaftliche Untersuchungen mit befristeten Ausnahmen.
* Ob ein Nachweis positiv erbracht ist und die Übertretungen selbst (Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 26 Abs 2a, 4 und 5 FSG (erstmalig oder wiederholt, Verfahren, Verweigerung), § 41 Abs 14 Satz 2 FSG | `fsg_fuenf_jahre_grenztag`, `fsg_vier_jahre_grenztag`, `fsg_verweigerung_wortlaut_und_rechtsprechung`, `fsg_verweigerung_nach_abs1a`

set_option autoImplicit false

namespace AustrianLawLean.FSG.Entziehungsdauer26

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FSG.Entziehung (EntziehungsDauer)
open AustrianLawLean.StVO.Alkohol (Delikt Vorgeschichte Begleitumstaende entziehungsdauer nurAbs2a)
open AustrianLawLean.FSG.Vormerksystem (binnen)
open AustrianLawLean.Grundlagen.Fassungsstichtag (abStichtag)

/-- Beginn der gelesenen Fassung des § 26 (`NOR40277412`). -/
def fassung26Ab : Datum := ⟨2026, 9, 1⟩

/-! ## Erstmalig oder wiederholt (§ 26 Abs 5, Abs 2a, Abs 3, § 41 Abs 14) -/

/-- Eine frühere Übertretung nach § 99 Abs 1 bis 1b StVO mit dem Tag der Begehung. -/
structure Vortat where
  delikt : Delikt
  tag : Datum
  deriving DecidableEq, Repr

/-- Die früheren Taten, die bei einer neuen Tat am Tag `neu` noch zählen: höchstens fünf Jahre zurück.
    Vor der gelesenen Fassung `none`.
@key 10012723/p26/abs5 -/
def fuenfJahreZurueck (neu : Datum) (vortaten : List Vortat) : Option (List Delikt) :=
  abStichtag fassung26Ab neu
    ((vortaten.filter fun v => binnen .bisJahrestag 5 v.tag neu).map Vortat.delikt)

/-- Die Vorgeschichte für `StVO.Alkohol.entziehungsdauer` aus den Tattagen. `andereZ1oderZ2`: eine
    frühere andere Übertretung nach § 7 Abs 3 Z 1 und 2 (ohne Frist im Wortlaut). -/
def vorgeschichte (neu : Datum) (vortaten : List Vortat) (andereZ1oderZ2 : Bool) : Option Vorgeschichte :=
  (fuenfJahreZurueck neu vortaten).map fun d =>
    { fruehereDelikteBinnenFuenfJahren := d, fruehereUebertretungZ1oderZ2 := andereZ1oderZ2 }

/-- § 41 Abs 14: Das geltende Recht der Vierjahresfrist gilt für Taten ab diesem Tag. -/
def vierJahreAb : Datum := ⟨2021, 9, 1⟩

/-- Zählt eine frühere Tat vom Tag `frueher` bei einer neuen Tat am Tag `neu` für die Wiederholung nach
    § 26 Abs 2a Satz 2 und Abs 3 (nicht mehr erstmalig)? `ja`/`nein`, sonst `offen` (alte Rechtslage oder
    Übergang). Liegt die frühere Tat nach der neuen, ist die Antwort `nein`.
@key 10012723/p26/abs2a/satz2
@key 10012723/p26/abs3/s1/satz3
@key 10012723/p41/abs14/satz2 -/
def zaehltVierJahre (frueher neu : Datum) : Wertung :=
  if neu.lt vierJahreAb then .offen
  else if !(binnen .bisJahrestag 4 frueher neu) then .nein
  else if frueher.lt vierJahreAb && !(binnen .bisJahrestag 2 frueher neu) then .offen
  else .ja

/-- Am fünften Jahrestag zählt die frühere Tat noch, am Tag danach nicht mehr. Vor der gelesenen
    Fassung rechnet das Modell nicht. -/
theorem fsg_fuenf_jahre_grenztag :
    fuenfJahreZurueck ⟨2029, 3, 10⟩ [⟨.abs1, ⟨2024, 3, 10⟩⟩] = some [.abs1] ∧
    fuenfJahreZurueck ⟨2029, 3, 11⟩ [⟨.abs1, ⟨2024, 3, 10⟩⟩] = some [] ∧
    fuenfJahreZurueck ⟨2026, 8, 31⟩ [] = none ∧
    fuenfJahreZurueck ⟨2026, 9, 1⟩ [] = some [] ∧
    (vorgeschichte ⟨2029, 3, 10⟩ [⟨.abs1, ⟨2024, 3, 10⟩⟩] false).map (entziehungsdauer .abs1 · {})
      = some (.mindestens 12) ∧
    (vorgeschichte ⟨2029, 3, 11⟩ [⟨.abs1, ⟨2024, 3, 10⟩⟩] false).map (entziehungsdauer .abs1 · {})
      = some (.mindestens 6) := by decide

/-- Vier Jahre: am Jahrestag zählt die Tat, am Tag danach nicht; liegt nur die frühere Tat vor dem
    1. September 2021 und mehr als zwei Jahre zurück, ist es offen; neue Taten vor diesem Tag sind offen. -/
theorem fsg_vier_jahre_grenztag :
    zaehltVierJahre ⟨2023, 5, 1⟩ ⟨2027, 5, 1⟩ = .ja ∧
    zaehltVierJahre ⟨2023, 5, 1⟩ ⟨2027, 5, 2⟩ = .nein ∧
    zaehltVierJahre ⟨2020, 5, 1⟩ ⟨2022, 5, 1⟩ = .ja ∧
    zaehltVierJahre ⟨2020, 5, 1⟩ ⟨2022, 5, 2⟩ = .offen ∧
    zaehltVierJahre ⟨2020, 5, 1⟩ ⟨2024, 5, 2⟩ = .nein ∧
    zaehltVierJahre ⟨2020, 5, 1⟩ ⟨2021, 8, 31⟩ = .offen := by decide

/-! ## Verfahren bei Geschwindigkeit (§ 26 Abs 4) -/

/-- Darf eine Entziehung nach § 26 Abs 3 schon ausgesprochen werden? Ohne Strafbescheid erster Instanz
    nein; mit ihm ist nur diese Voraussetzung erfüllt (`offen`).
@key 10012723/p26/abs4/satz1 -/
def abs3EntziehungErlaubt (strafbescheidErsterInstanz : Bool) : Wertung :=
  if strafbescheidErsterInstanz then .offen else .nein

/-- Darf die Behörde bei einer Entziehung nach Abs 3 eine begleitende Maßnahme anordnen? Bei der
    erstmaligen Entziehung nur, wenn ein Probeführerscheinbesitzer die Tat begangen hat.
@key 10012723/p26/abs4/satz2 -/
def begleitendeMassnahmeBeiAbs3Erlaubt (erstmaligeEntziehung probefuehrerschein : Bool) : Wertung :=
  if erstmaligeEntziehung && !probefuehrerschein then .nein else .offen

/-- Ohne Strafbescheid keine Entziehung nach Abs 3, beim ersten Mal ohne Probeführerschein keine
    begleitende Maßnahme. -/
theorem fsg_abs4_sperren :
    abs3EntziehungErlaubt false = .nein ∧ abs3EntziehungErlaubt true = .offen ∧
    begleitendeMassnahmeBeiAbs3Erlaubt true false = .nein ∧
    begleitendeMassnahmeBeiAbs3Erlaubt true true = .offen ∧
    begleitendeMassnahmeBeiAbs3Erlaubt false false = .offen := by decide

/-! ## Verweigerung der Untersuchung -/

/-- Ergebnis bei Verweigerung nach § 99 Abs 1 lit b StVO. -/
inductive Verweigerungsfolge where
  /-- Entziehung mit der Dauer nach § 26. -/
  | entziehung (dauer : EntziehungsDauer)
  /-- Eine Entziehung wegen der Verweigerung ist unzulässig (VwGH Ra 2025/11/0140). -/
  | unzulaessigNachVwGH
  /-- Ob der Nachweis hilft, ist offen; ohne ihn gilt die Dauer `sonst`. -/
  | offen (sonst : EntziehungsDauer)
  deriving DecidableEq, Repr

/-- Verweigerung des Alkotests (§ 99 Abs 1 lit b StVO) am Tag `tat`: Mit dem positiven Nachweis, nicht durch
    Alkohol beeinträchtigt gewesen zu sein, ist die Entziehung beim ersten Mal unzulässig (keine frühere
    Tat nach Abs 1 oder 1a binnen fünf Jahren), es sei denn, § 26 Abs 2a greift selbst. Nach einer Tat nach
    Abs 1a, aber keiner nach Abs 1, ist offen, ob er hilft (sonst Z 5). Ohne Nachweis und nach einer Tat
    nach Abs 1 gilt die Dauer wie für jede Tat nach § 99 Abs 1. Vor der gelesenen Fassung `none`. Die
    Strafe (`StVO.Alkohol.strafeVerweigerung`) hängt vom Nachweis nicht ab. -/
def entziehungBeiVerweigerung (tat : Datum) (v : Vorgeschichte) (b : Begleitumstaende)
    (nuechternNachgewiesen : Bool) : Option Verweigerungsfolge :=
  abStichtag fassung26Ab tat <|
    if nuechternNachgewiesen && !(v.fruehereDelikteBinnenFuenfJahren.contains .abs1)
        && !(b.auchZ3 && b.z3Erstmalig) then
      if v.fruehereDelikteBinnenFuenfJahren.contains .abs1a then
        .offen (entziehungsdauer .abs1 v b)
      else .unzulaessigNachVwGH
    else .entziehung (entziehungsdauer .abs1 v b)

/-- Nach dem Wortlaut mindestens sechs Monate, nach dem VwGH bei nachgewiesener Nüchternheit keine
    Entziehung; nach einer Verweigerung oder 1,6 Promille hilft der Nachweis nicht. Vor der gelesenen
    Fassung `none`. -/
theorem fsg_verweigerung_wortlaut_und_rechtsprechung :
    entziehungsdauer .abs1 {} {} = .mindestens 6 ∧
    entziehungBeiVerweigerung ⟨2027, 1, 1⟩ {} {} true = some .unzulaessigNachVwGH ∧
    entziehungBeiVerweigerung ⟨2027, 1, 1⟩ {} {} false = some (.entziehung (.mindestens 6)) ∧
    entziehungBeiVerweigerung ⟨2027, 1, 1⟩ { fruehereDelikteBinnenFuenfJahren := [.abs1] } {} true
      = some (.entziehung (.mindestens 12)) ∧
    entziehungBeiVerweigerung ⟨2027, 1, 1⟩ { fruehereDelikteBinnenFuenfJahren := [.abs1b] } {} true
      = some .unzulaessigNachVwGH ∧
    entziehungBeiVerweigerung ⟨2027, 1, 1⟩ { fruehereDelikteBinnenFuenfJahren := [.abs1a, .abs1] } {} true
      = some (.entziehung (.mindestens 12)) ∧
    entziehungBeiVerweigerung ⟨2026, 8, 31⟩ {} {} true = none ∧
    entziehungBeiVerweigerung ⟨2026, 9, 1⟩ {} {} true = some .unzulaessigNachVwGH := by decide

/-- Nach einer Tat mit 1,2 Promille: am fünften Jahrestag ist offen, ob der Nachweis hilft (sonst zehn
    Monate), einen Tag später ist es wieder die erste Tat. -/
theorem fsg_verweigerung_nach_abs1a :
    (vorgeschichte ⟨2029, 3, 10⟩ [⟨.abs1a, ⟨2024, 3, 10⟩⟩] false).bind
        (entziehungBeiVerweigerung ⟨2029, 3, 10⟩ · {} true) = some (.offen (.mindestens 10)) ∧
    (vorgeschichte ⟨2029, 3, 10⟩ [⟨.abs1a, ⟨2024, 3, 10⟩⟩] false).bind
        (entziehungBeiVerweigerung ⟨2029, 3, 10⟩ · {} false) = some (.entziehung (.mindestens 10)) ∧
    (vorgeschichte ⟨2029, 3, 11⟩ [⟨.abs1a, ⟨2024, 3, 10⟩⟩] false).bind
        (entziehungBeiVerweigerung ⟨2029, 3, 11⟩ · {} true) = some .unzulaessigNachVwGH := by decide

/-- Eine frühere andere Übertretung nach § 7 Abs 3 Z 1 und 2 wird weitergegeben, und neue Taten am
    1. September 2021 selbst fallen schon unter das geltende Recht. -/
theorem fsg_vorgeschichte_und_stichtag :
    (vorgeschichte ⟨2027, 1, 1⟩ [] true).map (entziehungsdauer .abs1b · {}) = some .nichtIn26Geregelt ∧
    (vorgeschichte ⟨2027, 1, 1⟩ [] false).map (entziehungsdauer .abs1b · {}) = some (.fix 1) ∧
    zaehltVierJahre ⟨2021, 8, 1⟩ ⟨2021, 9, 1⟩ = .ja := by decide

end AustrianLawLean.FSG.Entziehungsdauer26
