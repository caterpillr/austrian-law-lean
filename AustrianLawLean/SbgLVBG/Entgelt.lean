import AustrianLawLean.SbgLVBG.Teilzeit

/-!
# Salzburger L-VBG 2000: Anfall und Kürzung des Entgelts, Vorrückung (alte Dienstverhältnisse)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Landes-Vertragsbedienstetengesetz 2000, Gesetzesnummer 20000034, § 41c (`LSB40017762`),
§ 50 (`LSB40014435`, ab 1. 1. 2013), § 53 (`LSB40020230`, ab 1. 11. 2017), § 55 (`LSB40014871`), Abruf vom 24. Dezember 2026. Quelle
aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate:
* **§ 41c**: Der 8. Abschnitt gilt für Vertragsbedienstete, „deren Dienstverhältnis zum Land vor dem 1. Jänner 2016 begründet worden
  ist und die keine wirksame Erklärung gemäß § 44 des Landesbediensteten-Gehaltsgesetzes (LB-GG) abgeben haben.“
* **§ 50 Abs 1**: „Der Anspruch auf das Monatsentgelt beginnt mit dem Tag des Dienstantrittes.“ **Abs 3**: Bei verschuldetem
  Austritt bleiben die Ansprüche, „unter Einrechnung dessen, was er infolge Unterbleibens der Dienstleistung erspart oder durch
  anderweitige Verwendung erworben oder zu erwerben absichtlich versäumt hat. Für die ersten drei Monate dieses Zeitraumes hat die
  Einrechnung zu unterbleiben.“ **Abs 4**: „entfällt auf jeden Kalendertag der verhältnismäßige Teil“. **Abs 7**: bei
  unbedingter Freiheitsstrafe ist der Bezug „unter Ausschluss der Kinderzulage – auf zwei Drittel zu kürzen“; „die gemäß den
  §§ 291a ff EO als unpfändbarer Freibetrag gelten“, sind befreit. **Abs 8**: Während der Rahmenzeit ein Monatsentgelt, „das
  entsprechend dem Anteil der Freistellung an der Rahmenzeit gekürzt ist.“
* **§ 53 Abs 1**: „Der Vertragsbedienstete rückt nach jeweils zwei Jahren in die nächsthöhere für ihn vorgesehene Entlohnungsstufe
  vor.“ **Abs 3**: „Die Vorrückung findet zum 1. Jänner oder 1. Juli statt, der auf die Vollendung der Fristen gemäß Abs 1 folgt
  (Vorrückungstermin). Die Fristen gelten auch dann als zum Vorrückungsstichtag vollendet, wenn sie noch vor dem 1. April bzw 1.
  Oktober enden, der dem Vorrückungsstichtag folgt.“
* **§ 55**: „Nicht vollbeschäftigte Vertragsbedienstete erhalten den ihrer Arbeitszeit entsprechenden Teil des Monatsentgeltes“.

## Geltungsbeginn

§ 50 gilt in der gelesenen Fassung seit 1. 1. 2013, § 53 seit 1. 11. 2017; außer Kraft ab 1. 7. 2027 (§ 87 L-VBG). Außerhalb
geben die Funktionen mit `tag` `none`. Neue Dienstverhältnisse ab 2016 fallen unter das LB-GG, nicht unter diesen Abschnitt.

## Lesarten

* **Teil eines Monats** (§ 50 Abs 4): Der verhältnismäßige Teil wird nach den Kalendertagen des Monats gerechnet, nicht mit einem
  Dreißigstel. `teilmonat_ist_nicht_dreissigstel` zeigt den Unterschied an einem Beispiel.
* **‚Zum Vorrückungsstichtag vollendet‘** (§ 53 Abs 3 Satz 2): Der Satz wird auf den Vorrückungstermin des Satzes 1 bezogen
  (Frist endet vor dem 1. April bzw 1. Oktober nach dem 1. Jänner bzw 1. Juli). Der Vorrückungsstichtag selbst ist nach § 54 ein
  anderer Tag; der Wortlaut wäre mit ihm nicht erfüllbar. `ohneSatzZwei` zeigt, was ohne diese Nachfrist gälte.
* **Letzter Tag der zwei Jahre**: Ob die Frist mit dem Vortag des Jahrestags oder mit dem Jahrestag endet, sagt der Text nicht. Wo
  beide Zählweisen verschiedene Termine ergeben, gibt `vorrueckungstermin` `none`.

## Nicht modelliert

* § 50 Abs 2 und 6, § 53 Abs 4 und 5 (Beförderung nach Richtlinien), § 54 (Stichtage), § 55 Satz 2 (Verweis auf § 92 Abs 3a L-BG).
* Die Beträge der Entlohnungsschemata (§§ 45, 47, 47a: Verordnungen nach § 63), die Kinderzulage (§ 49) und die Auszahlung (§ 51).
-/

-- Modultabelle: §§ 41c, 50, 53, 55 L-VBG 2000 (Anfall, Kürzung, Vorrückung) | `vorrueckung_termine`, `haft_nie_unter_freibetrag`

namespace AustrianLawLean.SbgLVBG.Entgelt

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.SbgLVBG.Teilzeit (inFassung)

/-- § 41c: Gilt der 8. Abschnitt? `begruendet` ist der Beginn des Dienstverhältnisses zum Land, `optionErklaert` eine wirksame
Erklärung nach § 44 LB-GG. -/
def abschnittAcht (begruendet : Datum) (optionErklaert : Bool) : Bool :=
  Datum.lt begruendet ⟨2016, 1, 1⟩ && !optionErklaert

/-- § 50 Abs 4: Entgelt für die Kalendertage `von` bis `bis` eines Monats, in Cent (ungerundet). `none` außerhalb der Fassung oder
bei Tagen, die es im Monat nicht gibt. -/
def teilmonat (monatsCent jahr monat von bis_ : Nat) : Option Rat :=
  let tage := Datum.tageImMonat jahr monat
  if !inFassung ⟨2013, 1, 1⟩ ⟨jahr, monat, von⟩ || von < 1 || bis_ < von || tage < bis_ then none
  else some ((monatsCent : Rat) * ((bis_ - von + 1 : Nat) : Rat) / (tage : Rat))

/-- § 50 Abs 3 Sätze 2 und 3: Anspruch für den `n`-ten Monat (ab 1) nach dem verschuldeten Austritt, in Cent. `erspart` ist die
Summe aus Ersparnis, anderweitigem Erwerb und absichtlich Versäumtem in diesem Monat. -/
def austrittsanspruch (n monatsCent erspartCent : Nat) : Nat :=
  if n ≤ 3 then monatsCent else monatsCent - erspartCent

/-- § 50 Abs 7: Bezug während einer unbedingten Freiheitsstrafe. `bezugCent` ohne Kinderzulage, `freibetragCent` der unpfändbare
Freibetrag nach §§ 291a ff EO (Eingabe). -/
def haftbezug (bezugCent freibetragCent kinderzulageCent : Nat) : Rat :=
  max (2 * (bezugCent : Rat) / 3) (min (freibetragCent : Rat) (bezugCent : Rat)) + (kinderzulageCent : Rat)

/-- § 50 Abs 8 Satz 1: Monatsentgelt in der Rahmenzeit von `jahre` Kalenderjahren mit `freiMonate` Freistellung. -/
def rahmenzeitEntgelt (monatsCent jahre freiMonate : Nat) : Option Rat :=
  if jahre = 0 || 12 * jahre < freiMonate then none
  else some ((monatsCent : Rat) * ((12 * jahre - freiMonate : Nat) : Rat) / ((12 * jahre : Nat) : Rat))

/-- § 55 Satz 1: anteiliges Entgelt bei Teilbeschäftigung. -/
def teilzeitEntgelt (monatsCent minuten vollMinuten : Nat) : Option Rat :=
  if vollMinuten = 0 || vollMinuten < minuten then none
  else some ((monatsCent : Rat) * (minuten : Rat) / (vollMinuten : Rat))

/-- Der erste 1. Jänner oder 1. Juli, für den eine mit `ende` vollendete Frist zählt (§ 53 Abs 3, mit Satz 2). -/
def terminFuer (ende : Datum) : Datum :=
  if ende.monat ≤ 3 then ⟨ende.jahr, 1, 1⟩
  else if ende.monat ≤ 9 then ⟨ende.jahr, 7, 1⟩
  else ⟨ende.jahr + 1, 1, 1⟩

/-- Zum Vergleich: der nächste 1. Jänner oder 1. Juli nach oder an `ende`, ohne die Nachfrist des Satzes 2. -/
def ohneSatzZwei (ende : Datum) : Datum :=
  if Datum.le ende ⟨ende.jahr, 1, 1⟩ then ⟨ende.jahr, 1, 1⟩
  else if Datum.le ende ⟨ende.jahr, 7, 1⟩ then ⟨ende.jahr, 7, 1⟩
  else ⟨ende.jahr + 1, 1, 1⟩

/-- § 53 Abs 1 und 3: Termin der `n`-ten Vorrückung nach dem Vorrückungsstichtag. Teilzeit zählt voll (Abs 2). `none`, wenn die
Zählweise des letzten Tages den Termin ändert, bei `n = 0` oder außerhalb der Fassung. -/
def vorrueckungstermin (stichtag : Datum) (n : Nat) : Option Datum :=
  let jahrestag := Datum.plusJahre stichtag (2 * n)
  let t := terminFuer (Datum.vortag jahrestag)
  if n = 0 || t ≠ terminFuer jahrestag || !inFassung ⟨2017, 11, 1⟩ t then none
  else some t

/-- § 41c: vor 2016 ohne Erklärung. -/
theorem abschnitt_acht :
    abschnittAcht ⟨2015, 12, 31⟩ false = true ∧ abschnittAcht ⟨2016, 1, 1⟩ false = false ∧
    abschnittAcht ⟨2000, 1, 1⟩ true = false := by
  decide

/-- § 50 Abs 4: im Februar 2026 ist ein Tag ein Achtundzwanzigstel. -/
theorem teilmonat_beispiele :
    teilmonat 280000 2026 2 1 14 = some 140000 ∧ teilmonat 280000 2026 2 1 28 = some 280000 ∧
    teilmonat 310000 2026 3 1 1 = some 10000 ∧ teilmonat 280000 2026 2 1 29 = none ∧
    teilmonat 280000 2026 2 0 1 = none ∧ teilmonat 280000 2012 12 1 1 = none ∧ teilmonat 280000 2027 7 1 1 = none := by
  decide +kernel

/-- Die Lesart nach Kalendertagen weicht vom Dreißigstel ab. -/
theorem teilmonat_ist_nicht_dreissigstel :
    teilmonat 310000 2026 3 1 1 ≠ some ((310000 : Rat) / 30) := by
  decide +kernel

/-- § 50 Abs 3: In den ersten drei Monaten wird nichts angerechnet, ab dem vierten schon, nie unter null. -/
theorem austritt_anrechnung :
    austrittsanspruch 3 200000 50000 = 200000 ∧ austrittsanspruch 4 200000 50000 = 150000 ∧
    austrittsanspruch 1 200000 500000 = 200000 ∧ austrittsanspruch 4 200000 500000 = 0 := by
  decide

/-- § 50 Abs 7: Der Bezug sinkt in der Haft nie unter den unpfändbaren Freibetrag (soweit er ihn erreicht). -/
theorem haft_nie_unter_freibetrag (b f k : Nat) (h : f ≤ b) : (f : Rat) + k ≤ haftbezug b f k := by
  unfold haftbezug
  have h' : (f : Rat) ≤ (b : Rat) := by exact_mod_cast h
  have : min (f : Rat) (b : Rat) = f := by
    rw [Rat.min_def]; simp [h']
  rw [this]
  have hm : (f : Rat) ≤ max (2 * (b : Rat) / 3) (f : Rat) := by
    rw [Rat.max_def]
    split
    · exact Rat.le_refl
    · exact Rat.le_of_lt (Rat.not_le.mp ‹_›)
  exact Rat.add_le_add_right.mpr hm

/-- Beispiel zu `haft_nie_unter_freibetrag`. -/
example : (120000 : Rat) + 0 ≤ haftbezug 150000 120000 0 := haft_nie_unter_freibetrag 150000 120000 0 (by decide)

/-- § 50 Abs 7: zwei Drittel von 3 000 Euro sind 2 000 Euro; bei einem Freibetrag von 2 500 Euro bleibt dieser; die Kinderzulage
kommt ungekürzt dazu. -/
theorem haft_beispiele :
    haftbezug 300000 100000 5000 = 205000 ∧ haftbezug 300000 250000 0 = 250000 ∧ haftbezug 90000 120000 0 = 90000 := by
  decide +kernel

/-- § 50 Abs 8 und § 55: ein Jahr Freistellung in fünf Jahren kürzt um ein Fünftel; 30 von 40 Stunden sind drei Viertel. -/
theorem rahmenzeit_und_teilzeit :
    rahmenzeitEntgelt 300000 5 12 = some 240000 ∧ rahmenzeitEntgelt 300000 2 12 = some 150000 ∧
    rahmenzeitEntgelt 300000 2 25 = none ∧ rahmenzeitEntgelt 300000 0 0 = none ∧
    teilzeitEntgelt 300000 1800 2400 = some 225000 ∧ teilzeitEntgelt 300000 2400 2400 = some 300000 ∧
    teilzeitEntgelt 300000 2401 2400 = none ∧ teilzeitEntgelt 300000 0 0 = none := by
  decide +kernel

/-- § 53 Abs 3: Stichtag 1. 2. 2022, die zweite Vorrückung (Frist bis Ende Jänner 2026) erfolgt zum 1. 1. 2026; Stichtag
1. 5. 2022 erst zum 1. 7. 2026. Am Stichtag 1. 4. 2022 hängt der Termin an der Zählweise. -/
theorem vorrueckung_termine :
    vorrueckungstermin ⟨2022, 2, 1⟩ 2 = some ⟨2026, 1, 1⟩ ∧ vorrueckungstermin ⟨2022, 5, 1⟩ 2 = some ⟨2026, 7, 1⟩ ∧
    vorrueckungstermin ⟨2022, 4, 1⟩ 2 = none ∧ vorrueckungstermin ⟨2022, 4, 2⟩ 2 = some ⟨2026, 7, 1⟩ ∧
    vorrueckungstermin ⟨2022, 10, 2⟩ 2 = some ⟨2027, 1, 1⟩ ∧ vorrueckungstermin ⟨2022, 2, 1⟩ 0 = none ∧
    vorrueckungstermin ⟨2015, 2, 1⟩ 1 = none ∧ vorrueckungstermin ⟨2024, 1, 2⟩ 2 = none := by
  decide +kernel

/-- Die Nachfrist des Satzes 2 wirkt: eine Frist bis 15. 2. 2026 zählt zum 1. 1. 2026, ohne den Satz erst zum 1. 7. 2026. -/
theorem nachfrist_wirkt :
    terminFuer ⟨2026, 2, 15⟩ = ⟨2026, 1, 1⟩ ∧ ohneSatzZwei ⟨2026, 2, 15⟩ = ⟨2026, 7, 1⟩ ∧
    terminFuer ⟨2026, 3, 31⟩ = ⟨2026, 1, 1⟩ ∧ terminFuer ⟨2026, 4, 1⟩ = ⟨2026, 7, 1⟩ ∧
    terminFuer ⟨2026, 9, 30⟩ = ⟨2026, 7, 1⟩ ∧ terminFuer ⟨2026, 10, 1⟩ = ⟨2027, 1, 1⟩ := by
  decide

end AustrianLawLean.SbgLVBG.Entgelt
