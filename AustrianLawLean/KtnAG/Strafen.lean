import AustrianLawLean.KtnAG.Betrieb

/-!
# Kärntner Aufzugsgesetz (K-AG): welche Pflichtverletzung in welche Strafstufe fällt (§ 16 Abs 1 und 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Kärntner Landesrecht, K-AG (Gesetzesnummer 20000019), Fassung vom 28. Dezember 2026, CC BY 4.0: § 16 (`LKT40009167`, gültig ab
1. Jänner 2014).

Zitate (wörtlich):
* **§ 16 Abs 1:** „begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis 15.000 Euro zu bestrafen.“
* **§ 16 Abs 2 lit d:** „unbefugt Eintragungen in das Aufzugsbuch (Anlagenbuch) vornimmt,“

## Annahmen und Lesarten

1. **Adressat.** § 16 bestraft je Tatbestand bestimmte Personen. Eine Pflicht, die eine andere Person verletzt, fällt nicht unter
   den Tatbestand; `stufe` gibt dann `none` (der Text nennt dafür keine Strafe).
2. **§ 6 Abs 4** legt Pflichten des Aufzugsprüfers und der Behörde fest, keine des Betreibers. § 16 Abs 1 lit b nennt ihn dennoch
   beim Betreiber; das Modell führt die Pflicht wie der Wortlaut (etwa die vom Prüfer vorgeschlagene Verbesserung, die der
   Betreiber nicht durchführt, Lesart).
3. **Private Treppenschrägaufzüge.** Nach § 1 Abs 4 gilt § 16 für sie nur sinngemäß; welche Tatbestände dann greifen, folgt aus
   den anwendbaren Pflichten (`KtnAG.Geltung.bestimmungGilt`). `stufe` setzt voraus, dass die verletzte Pflicht gilt.
4. **Höchststrafe, Versuch und Ersatzfreiheitsstrafe** stehen in `KtnAG.Betrieb`; die Subsidiarität nach § 22 Abs 1 VStG ist
   vorausgesetzt.

## Geltungsbeginn

§ 16 in der gelesenen Fassung gilt ab 1. Jänner 2014 (davor enthielt er eine Subsidiaritätsklausel gegenüber dem gerichtlichen
Strafrecht); für frühere Tattage geben `stufe` und `hoechststrafe` `none`.

## Rechtsprechung

Abfragen im RIS am 28. Dezember 2026. Im Normfeld bei VwGH und LVwG unter ‚K-AG‘, ‚K-AG 2000‘, ‚AufzugsG Krnt‘ und ‚Aufzugsgesetz Krnt‘:
0 Treffer; welche Schreibweise das RIS führt, ist damit nicht belegt. Mit Suchworten: LVwG ‚K-AG‘ 27 Treffer, keiner nennt im Normenfeld
dieses Gesetz; VwGH ‚K-AG‘ 76 und VfGH ‚K-AG‘ 2 sowie ‚Aufzugsprüfer‘ 1 Treffer (nur Trefferlisten, nicht Text für Text gelesen). Eine
Entscheidung zu den hier modellierten Paragraphen ist darunter nicht bekannt.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 16 Abs 1 lit b verweist beim Betreiber auf ‚§ 6 Abs. 4‘,
das dem Betreiber keine Pflicht auferlegt.

## Befunde

* Für den Verstoß gegen die Behebungspflicht nach § 9 Abs 1 droht dem Betreiber die höhere Stufe (15 000 Euro); wer den Mangel
  nicht fristgerecht behoben hat und deswegen vom Prüfer angezeigt wird, hat dafür keine eigene Strafe nach § 9 Abs 2
  (`behebungsfrist_keine_eigene_strafe`, ausgewiesen).

## Nicht modelliert

* § 16 Abs 5 (die Geldstrafen fließen zur Hälfte der Gemeinde zu, in deren Gebiet die Übertretung begangen wurde).
* Verschulden, Verjährung (§ 31 VStG) und Bemessung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 16 K-AG (welche Pflichtverletzung von Betreiber, Wärter, Betreuungsunternehmen, Prüfer in welche Stufe fällt) | `pruefer_hohe_stufe_nur_wiederbetrieb`

namespace AustrianLawLean.KtnAG.Strafen

open AustrianLawLean.Grundlagen
open AustrianLawLean.KtnAG.Betrieb

/-- Die Adressaten des § 16. `waerter` und `unternehmen`: der Hebeanlagenwärter und die verantwortliche Person des
    Betreuungsunternehmens. -/
inductive Adressat where
  | betreiber
  | waerter
  | unternehmen
  | aufzugspruefer
  /-- Jede andere Person (nur Abs 1 lit d und e und Abs 2 lit d, die nicht nach der Stellung fragen). -/
  | sonstige
  deriving DecidableEq, Repr

/-- Die in § 16 Abs 1 und 2 genannten Verstöße. -/
inductive Verstoss where
  /-- Abs 1 lit a: neu errichtete oder wesentlich geänderte Anlage ohne Prüfzeugnis in Betrieb nehmen (lassen). -/
  | inbetriebnahmeOhneZeugnis
  /-- Abs 1 lit b: § 6 Abs 4, § 9 Abs 1, § 15b, § 18 Abs 2, Auftrag nach § 9 Abs 3, Verordnung nach § 15a. -/
  | p6abs4 | p9abs1 | p15b | p18abs2 | auftragP9abs3 | verordnungP15a
  /-- Abs 1 lit c: trotz erkannter oder mitgeteilter Unsicherheit nicht außer Betrieb nehmen. -/
  | nichtAusserBetrieb
  /-- Abs 1 lit d: Wiederbetrieb entgegen § 10 Abs 1 dritter Satz. -/
  | wiederbetriebEntgegenP10
  /-- Abs 1 lit e: Betrieb trotz Untersagung oder Sperre. -/
  | betriebTrotzUntersagung
  /-- Abs 2 lit a: kein Prüfzeugnis nach § 6 Abs 3 oder § 7 Abs 2 vor Einbau oder wesentlicher Änderung. -/
  | keinZeugnisVorEinbau
  /-- Abs 2 lit b: § 8 Abs 1, 3, 5, 6, § 11, § 14 Abs 1 oder 3, § 12 Abs 1, § 13. -/
  | p8abs1356 | p11 | p14abs13 | p12abs1 | p13
  /-- Abs 2 lit c: § 11a, § 11b, § 12 Abs 5. -/
  | p11a | p11b | p12abs5
  /-- Abs 2 lit d: unbefugte Eintragungen in das Aufzugsbuch. -/
  | unbefugteEintragung
  /-- Abs 2 lit e: Pflichten des Prüfers nach § 6 Abs 4, § 7 Abs 2 letzter Satz, § 8 Abs 4, § 9 Abs 2, § 10 Abs 1 iVm § 9 Abs 2,
      § 12 Abs 3, § 14 Abs 1, § 15 Abs 7, 8, 9 oder Eintragung nach § 12 Abs 2 ohne Voraussetzungen. -/
  | prueferP6abs4 | p7abs2uebermittlung | p8abs4 | p9abs2 | p10abs1 | p12abs3 | prueferP14abs1 | p15abs789
  | eintragungOhneVoraussetzung
  /-- Abs 2 lit f: Wärter tätig vor Eintragung oder nach Streichung. Für nach früherem Recht bestellte Wärter ist offen, ob sie
      eine Eintragung brauchen (`KtnAG.Personen.waerterDarfTaetigSein`). -/
  | waerterOhneEintragung
  deriving DecidableEq, Repr

/-- § 16 Abs 1 und 2 in der gelesenen Fassung, ohne Zeitbezug (Zuordnungstabelle für `stufe`). -/
def stufeLautText (a : Adressat) : Verstoss → Option Uebertretung
  | .inbetriebnahmeOhneZeugnis | .p6abs4 | .p9abs1 | .p15b | .p18abs2 | .auftragP9abs3 | .verordnungP15a =>
    if a = .betreiber then some .abs1 else none
  | .nichtAusserBetrieb =>
    if a = .betreiber ∨ a = .waerter ∨ a = .unternehmen then some .abs1 else none
  | .wiederbetriebEntgegenP10 | .betriebTrotzUntersagung => some .abs1
  | .keinZeugnisVorEinbau | .p8abs1356 | .p11 | .p14abs13 | .p12abs1 | .p13 =>
    if a = .betreiber then some .abs2 else none
  | .p11a | .p11b | .p12abs5 => if a = .waerter ∨ a = .unternehmen then some .abs2 else none
  | .unbefugteEintragung => some .abs2
  | .prueferP6abs4 | .p7abs2uebermittlung | .p8abs4 | .p9abs2 | .p10abs1 | .p12abs3 | .prueferP14abs1 | .p15abs789
  | .eintragungOhneVoraussetzung => if a = .aufzugspruefer then some .abs2 else none
  | .waerterOhneEintragung => if a = .waerter then some .abs2 else none

/-- § 16 Abs 1 und 2: die Stufe der Übertretung am Tattag `stichtag`; `none`, wenn § 16 diese Person für diesen Verstoß nicht
    nennt, und für Tattage vor dem 1. Jänner 2014 (nicht modelliert). -/
def stufe (stichtag : Datum) (a : Adressat) (v : Verstoss) : Option Uebertretung :=
  if stichtag.lt fassungAb then none else stufeLautText a v

/-- § 16 Abs 1 und 2: die Höchststrafe in Euro zum Tattag; `none` auch, wenn kein Tatbestand greift. -/
def hoechststrafe (stichtag : Datum) (a : Adressat) (v : Verstoss) : Option Nat :=
  match stufe stichtag a v with
  | some u => hoechststrafeEuro stichtag u
  | none => none

/-! ## Sätze -/

/-- § 16 Abs 2 lit e: Den Aufzugsprüfer trifft die höhere Stufe nur, wenn er wie jede Person eine Anlage
    entgegen § 10 wieder oder trotz Untersagung in Betrieb nimmt. -/
theorem pruefer_hohe_stufe_nur_wiederbetrieb (stichtag : Datum) (v : Verstoss)
    (h : stufe stichtag .aufzugspruefer v = some .abs1) :
    v = .wiederbetriebEntgegenP10 ∨ v = .betriebTrotzUntersagung := by
  unfold stufe at h
  split at h
  · cases h
  · cases v <;> simp [stufeLautText] at h <;> simp

/-- § 16: § 9 Abs 2 (Behebungsfrist) ist nur beim Aufzugsprüfer genannt; für den Betreiber steht dort keine Strafe (ausgewiesen: liest die
    Zuordnung ab). -/
theorem behebungsfrist_keine_eigene_strafe (stichtag : Datum) (h : stichtag.lt fassungAb = false) :
    stufe stichtag .betreiber .p9abs2 = none ∧ stufe stichtag .betreiber .p9abs1 = some .abs1 := by
  simp [stufe, stufeLautText, h]

/-! ## Beispiele -/

example : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .inbetriebnahmeOhneZeugnis = some 15000 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .p6abs4 = some 15000 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .p9abs1 = some 15000 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .p15b = some 15000 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .p18abs2 = some 15000 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .auftragP9abs3 = some 15000 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .verordnungP15a = some 15000 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .waerter .p9abs1 = none := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .waerter .nichtAusserBetrieb = some 15000 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .unternehmen .nichtAusserBetrieb = some 15000 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .nichtAusserBetrieb = some 15000 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .aufzugspruefer .nichtAusserBetrieb = none := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .sonstige .wiederbetriebEntgegenP10 = some 15000 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .sonstige .betriebTrotzUntersagung = some 15000 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .keinZeugnisVorEinbau = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .p8abs1356 = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .p11 = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .p14abs13 = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .p12abs1 = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .p13 = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .waerter .p11a = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .unternehmen .p11b = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .waerter .p12abs5 = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .p11a = none := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .sonstige .unbefugteEintragung = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .aufzugspruefer .p8abs4 = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .aufzugspruefer .prueferP6abs4 = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .aufzugspruefer .p7abs2uebermittlung = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .aufzugspruefer .p9abs2 = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .aufzugspruefer .p10abs1 = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .aufzugspruefer .p12abs3 = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .aufzugspruefer .prueferP14abs1 = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .aufzugspruefer .p15abs789 = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .aufzugspruefer .eintragungOhneVoraussetzung = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .waerter .waerterOhneEintragung = some 7500 := by decide
example : hoechststrafe ⟨2027, 1, 1⟩ .unternehmen .waerterOhneEintragung = none := by decide
example : hoechststrafe ⟨2013, 12, 31⟩ .betreiber .p9abs1 = none := by decide
example : (.wiederbetriebEntgegenP10 : Verstoss) = .wiederbetriebEntgegenP10 ∨
    (.wiederbetriebEntgegenP10 : Verstoss) = .betriebTrotzUntersagung :=
  pruefer_hohe_stufe_nur_wiederbetrieb ⟨2027, 1, 1⟩ .wiederbetriebEntgegenP10 (by decide)
example : stufe ⟨2014, 1, 1⟩ .betreiber .p9abs1 = some .abs1 := by decide
example : stufe ⟨2013, 12, 31⟩ .betreiber .p9abs1 = none := by decide
example : stufe ⟨2027, 1, 1⟩ .betreiber .p9abs2 = none ∧ stufe ⟨2027, 1, 1⟩ .betreiber .p9abs1 = some .abs1 :=
  behebungsfrist_keine_eigene_strafe _ (by decide)

end AustrianLawLean.KtnAG.Strafen
