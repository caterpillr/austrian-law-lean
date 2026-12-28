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
geben die Funktionen mit `stichtag` `none`. Neue Dienstverhältnisse ab 2016 fallen unter das LB-GG, nicht unter diesen Abschnitt.

## Lesarten

* **Teil eines Monats** (§ 50 Abs 4): Der verhältnismäßige Teil wird nach den Kalendertagen des Monats gerechnet, nicht mit einem
  Dreißigstel. `teilmonat_ist_nicht_dreissigstel` zeigt den Unterschied an einem Beispiel.
* **‚Zum Vorrückungsstichtag vollendet‘** (§ 53 Abs 3 Satz 2): Der Satz wird auf den Vorrückungstermin des Satzes 1 bezogen
  (Frist endet vor dem 1. April bzw 1. Oktober nach dem 1. Jänner bzw 1. Juli). Der Vorrückungsstichtag selbst ist nach § 54 ein
  anderer Tag; der Wortlaut wäre mit ihm nicht erfüllbar. `ohneSatzZwei` zeigt, was ohne diese Nachfrist gälte.
* **Austrittsanspruch** (§ 50 Abs 3): Angerechnet wird Monat für Monat; ein Überschuss eines Monats wird nicht auf andere Monate
  übertragen. Der Text sagt dazu nichts.
* **Letzter Tag der zwei Jahre**: Ob die Frist mit dem Vortag des Jahrestags oder mit dem Jahrestag endet, sagt der Text nicht. Wo
  beide Zählweisen verschiedene Termine ergeben, gibt `vorrueckungstermin` `none`.

* **Haftkürzung** (§ 50 Abs 7): Ob der Freibetrag nur eine Untergrenze des gekürzten Bezugs ist oder ob nur der Teil darüber
  gekürzt wird, sagt der Text nicht eindeutig; `haftbezug` gibt dann `none`.

## Rechtsprechung

Gesucht am 28. Dezember 2026 im RIS (VwGH, VfGH, LVwG und OGH mit der Norm ‚L-VBG Slbg 2000‘ oder ‚LVBG Slbg 2000‘; VwGH
zusätzlich mit dem Gesetzestitel als Suchwort, allein und mit ‚Karenzurlaub‘ und ‚Vorrückung‘): keine Entscheidung zu den §§ 41c, 50, 53 und 55 gefunden. Die gefundenen
Entscheidungen zum Gesetz (VwGH Ra 2016/11/0017, Ra 2017/12/0106, Ra 2017/12/0131, 2019/12/0063, Ro 2014/11/0096; LVwG
Salzburg 30. 10. 2015, LVwG-4/2256/9-2015) betreffen nach Textsuche andere Bestimmungen (§§ 1, 4, 16, 54, 85). Nach den einzelnen
Paragraphen wurde nicht gesondert gesucht. Deshalb steht hier kein Rechtsprechungssatz.

## Befunde

* § 53 Abs 3 Satz 2 spricht vom ‚Vorrückungsstichtag‘, wo nach dem Zusammenhang der Vorrückungstermin passt (Lesart,
  `nachfrist_wirkt`).
* In beiden Lesarten der Haftkürzung bleibt der unpfändbare Freibetrag (`haft_nie_unter_freibetrag`).

## Nicht modelliert

* Sonderverträge (§ 71), die vom Gesetz abweichen dürfen, und die vom Anwendungsbereich ausgenommenen Gruppen (§ 1 Abs 3).
* § 50 Abs 2, 5 und 6, Abs 8 Sätze 2 bis 5 (Nebengebühren, Neuberechnung) und Abs 9; § 53 in der nach § 83 Abs 5 weiter
  anzuwendenden Fassung vom 31. 12. 2003 (Eingaben `alteFassungWeiter`, `nichtZaehlendeZeiten`: dann kein Ergebnis); § 53 Abs 4 und 5 (Beförderung nach Richtlinien), § 54 (Stichtage), § 55 Satz 2 (Verweis auf § 92 Abs 3a L-BG).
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
Summe aus Ersparnis, anderweitigem Erwerb und absichtlich Versäumtem in diesem Monat. `bisEnde`: Monate bis zur Beendigung durch
Zeitablauf oder ordnungsmäßige Kündigung des Dienstgebers; danach gebührt nichts. -/
def austrittsanspruch (n bisEnde monatsCent erspartCent : Nat) : Nat :=
  if n = 0 || bisEnde < n then 0
  else if n ≤ 3 then monatsCent else monatsCent - erspartCent

/-- § 50 Abs 7, Lesart A: zwei Drittel, mindestens aber der unpfändbare Freibetrag (soweit der Bezug ihn erreicht). -/
def haftbezugMindestens (bezugCent freibetragCent kinderzulageCent : Nat) : Rat :=
  max (2 * (bezugCent : Rat) / 3) (min (freibetragCent : Rat) (bezugCent : Rat)) + (kinderzulageCent : Rat)

/-- § 50 Abs 7, Lesart B: gekürzt wird nur der Teil über dem unpfändbaren Freibetrag. -/
def haftbezugUeberFreibetrag (bezugCent freibetragCent kinderzulageCent : Nat) : Rat :=
  min (freibetragCent : Rat) (bezugCent : Rat) +
    2 * ((bezugCent : Rat) - min (freibetragCent : Rat) (bezugCent : Rat)) / 3 + (kinderzulageCent : Rat)

/-- § 50 Abs 7: Bezug während einer unbedingten Freiheitsstrafe; `bezugCent` ohne Kinderzulage, `freibetragCent` nach §§ 291a ff EO
(Eingabe). Wo die beiden Lesarten auseinandergehen, `none`. -/
def haftbezug (bezugCent freibetragCent kinderzulageCent : Nat) : Option Rat :=
  if haftbezugMindestens bezugCent freibetragCent kinderzulageCent =
      haftbezugUeberFreibetrag bezugCent freibetragCent kinderzulageCent then
    some (haftbezugMindestens bezugCent freibetragCent kinderzulageCent)
  else none

/-- § 50 Abs 8 Satz 1: Monatsentgelt in der Rahmenzeit von `jahre` Kalenderjahren mit `freiMonate` Freistellung. `none`, wenn § 41a
Abs 1 und 2 den Plan nicht zulassen (Rahmenzeit nicht zwei bis fünf Jahre, Freistellung nicht ein bis zwölf Monate). -/
def rahmenzeitEntgelt (monatsCent jahre freiMonate : Nat) : Option Rat :=
  if jahre < 2 || 5 < jahre || freiMonate = 0 || 12 < freiMonate then none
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

/-- § 53 Abs 1 und 3: Termin der `n`-ten Vorrückung nach dem Vorrückungsstichtag. Teilzeit zählt voll (Abs 2).
`alteFassungWeiter`: am Tag der Kundmachung von LGBl. Nr. 99/2012 im Dienst und kein Antrag nach § 83 Abs 3 oder 4 (dann gilt
nach Abs 5 die Fassung vom 31. 12. 2003). `nichtZaehlendeZeiten`: Karenzurlaub oder ähnliches, der nach § 36 nicht für die
Vorrückung zählt. Der Vorrückungsstichtag liegt nach § 54 Abs 3 mindestens zwei Jahre vor der Anstellung; bei Dienstverhältnissen aus
der Zeit vor 2016 (§ 41c) also vor dem 1. 1. 2014, ein späterer ist keine mögliche Eingabe. `none` in diesen Fällen,
wenn die Zählweise des letzten Tages den Termin ändert, bei `n = 0` oder außerhalb der Fassung. -/
def vorrueckungstermin (stichtag : Datum) (n : Nat) (alteFassungWeiter nichtZaehlendeZeiten : Bool) : Option Datum :=
  let jahrestag := Datum.plusJahre stichtag (2 * n)
  let t := terminFuer (Datum.vortag jahrestag)
  if !Datum.lt stichtag ⟨2014, 1, 1⟩ || alteFassungWeiter || nichtZaehlendeZeiten || n = 0 || t ≠ terminFuer jahrestag || !inFassung ⟨2017, 11, 1⟩ t then none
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

/-- § 50 Abs 3: In den ersten drei Monaten wird nichts angerechnet, ab dem vierten schon, nie unter null, und nach dem Ende des
Zeitraums gebührt nichts. -/
theorem austritt_anrechnung :
    austrittsanspruch 3 5 200000 50000 = 200000 ∧ austrittsanspruch 4 5 200000 50000 = 150000 ∧
    austrittsanspruch 1 5 200000 500000 = 200000 ∧ austrittsanspruch 4 5 200000 500000 = 0 ∧
    austrittsanspruch 5 5 200000 0 = 200000 ∧ austrittsanspruch 6 5 200000 0 = 0 ∧ austrittsanspruch 2 1 200000 0 = 0 := by
  decide

/-- § 50 Abs 7: In beiden Lesarten bleibt mindestens der unpfändbare Freibetrag (soweit der Bezug ihn erreicht). -/
theorem haft_nie_unter_freibetrag (b f k : Nat) (h : f ≤ b) :
    (f : Rat) + k ≤ haftbezugMindestens b f k ∧ (f : Rat) + k ≤ haftbezugUeberFreibetrag b f k := by
  have h' : (f : Rat) ≤ (b : Rat) := by exact_mod_cast h
  have hmin : min (f : Rat) (b : Rat) = f := by
    rw [Rat.min_def]; simp [h']
  constructor
  · unfold haftbezugMindestens
    rw [hmin]
    refine Rat.add_le_add_right.mpr ?_
    rw [Rat.max_def]
    split
    · exact Rat.le_refl
    · exact Rat.le_of_lt (Rat.not_le.mp ‹_›)
  · unfold haftbezugUeberFreibetrag
    rw [hmin]
    refine Rat.add_le_add_right.mpr ?_
    grind

/-- Beispiel zu `haft_nie_unter_freibetrag`. -/
example : (120000 : Rat) + 0 ≤ haftbezugMindestens 150000 120000 0 :=
  (haft_nie_unter_freibetrag 150000 120000 0 (by decide)).1

/-- § 50 Abs 7: Ohne Freibetrag sind zwei Drittel von 3 000 Euro 2 000 Euro, dazu die Kinderzulage; mit 1 000 Euro Freibetrag
gehen die Lesarten auseinander (2 000 oder 2 333,33 Euro); liegt der Bezug unter dem Freibetrag, bleibt er ganz. -/
theorem haft_beispiele :
    haftbezug 300000 0 5000 = some 205000 ∧ haftbezug 300000 100000 0 = none ∧
    haftbezugMindestens 300000 100000 0 = 200000 ∧ haftbezugUeberFreibetrag 300000 100000 0 = 700000 / 3 ∧
    haftbezug 90000 120000 0 = some 90000 := by
  decide +kernel

/-- § 50 Abs 8 und § 55: ein Jahr Freistellung in fünf Jahren kürzt um ein Fünftel; 30 von 40 Stunden sind drei Viertel. -/
theorem rahmenzeit_und_teilzeit :
    rahmenzeitEntgelt 300000 5 12 = some 240000 ∧ rahmenzeitEntgelt 300000 2 12 = some 150000 ∧
    rahmenzeitEntgelt 300000 2 13 = none ∧ rahmenzeitEntgelt 300000 1 12 = none ∧
    rahmenzeitEntgelt 300000 6 12 = none ∧ rahmenzeitEntgelt 300000 5 0 = none ∧
    teilzeitEntgelt 300000 1800 2400 = some 225000 ∧ teilzeitEntgelt 300000 2400 2400 = some 300000 ∧
    teilzeitEntgelt 300000 2401 2400 = none ∧ teilzeitEntgelt 300000 0 0 = none := by
  decide +kernel

/-- § 53 Abs 3: Stichtag 1. 2. 2012, die siebente Vorrückung (Frist bis Ende Jänner 2026) erfolgt zum 1. 1. 2026; Stichtag
1. 5. 2012 erst zum 1. 7. 2026. Am Stichtag 1. 4. 2012 hängt der Termin an der Zählweise. Ein Stichtag ab 2014 ist bei alten
Dienstverhältnissen nicht möglich (§§ 41c, 54 Abs 3). -/
theorem vorrueckung_termine :
    vorrueckungstermin ⟨2012, 2, 1⟩ 7 false false = some ⟨2026, 1, 1⟩ ∧ vorrueckungstermin ⟨2012, 5, 1⟩ 7 false false = some ⟨2026, 7, 1⟩ ∧
    vorrueckungstermin ⟨2012, 4, 1⟩ 7 false false = none ∧ vorrueckungstermin ⟨2012, 4, 2⟩ 7 false false = some ⟨2026, 7, 1⟩ ∧
    vorrueckungstermin ⟨2012, 10, 2⟩ 7 false false = some ⟨2027, 1, 1⟩ ∧ vorrueckungstermin ⟨2012, 2, 1⟩ 0 false false = none ∧
    vorrueckungstermin ⟨2013, 2, 1⟩ 2 false false = none ∧ vorrueckungstermin ⟨2012, 1, 2⟩ 8 false false = none ∧
    vorrueckungstermin ⟨2012, 2, 1⟩ 7 true false = none ∧ vorrueckungstermin ⟨2012, 2, 1⟩ 7 false true = none ∧
    vorrueckungstermin ⟨2013, 12, 31⟩ 6 false false = some ⟨2026, 1, 1⟩ ∧ vorrueckungstermin ⟨2014, 1, 1⟩ 6 false false = none := by
  decide +kernel

/-- Die Nachfrist des Satzes 2 wirkt: eine Frist bis 15. 2. 2026 zählt zum 1. 1. 2026, ohne den Satz erst zum 1. 7. 2026. -/
theorem nachfrist_wirkt :
    terminFuer ⟨2026, 2, 15⟩ = ⟨2026, 1, 1⟩ ∧ ohneSatzZwei ⟨2026, 2, 15⟩ = ⟨2026, 7, 1⟩ ∧
    terminFuer ⟨2026, 3, 31⟩ = ⟨2026, 1, 1⟩ ∧ terminFuer ⟨2026, 4, 1⟩ = ⟨2026, 7, 1⟩ ∧
    terminFuer ⟨2026, 9, 30⟩ = ⟨2026, 7, 1⟩ ∧ terminFuer ⟨2026, 10, 1⟩ = ⟨2027, 1, 1⟩ := by
  decide

end AustrianLawLean.SbgLVBG.Entgelt
