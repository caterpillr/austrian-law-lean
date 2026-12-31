import AustrianLawLean.MilStG.Rahmen

/-!
# Militärstrafgesetz 1970: Herbeiführung der Dienstuntauglichkeit und Dienstentziehung durch Täuschung (§§ 10, 11 MilStG)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 10005361. Die Strafdrohungen stehen neben den allgemeinen Strafgesetzen (§ 1); eine Geldstrafe in Tagessätzen, die
§ 10 Abs 1 und 3 und § 11 Abs 3 wahlweise zulassen, ist nicht modelliert.

Fassung: RIS, Bundesrecht, Militärstrafgesetz, Gesetzesnummer `10005361`: § 10 (`NOR12059524`), § 11 (`NOR12059525`), beide seit
1. Jänner 1998. Abgerufen am 29. Dezember 2026.

## Geltungsbeginn

Eine Tat vor dem 1. Jänner 1998 ist `offen`; die Vorfassungen sind nicht gelesen.

## Zitate

* **§ 10 Abs 1 MilStG (Ausschnitt):** „… ist, wenn er sich dadurch, wenn auch nur fahrlässig, seinem Dienst für länger als vierundzwanzig
  Stunden entzieht, mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen, entzieht er sich aber seinem
  Dienst für länger als acht Tage, mit Freiheitsstrafe bis zu einem Jahr zu bestrafen.“
* **§ 10 Abs 3 MilStG (Ausschnitt):** „Wer, bevor er Soldat geworden ist, eine der im Abs. 1 bezeichneten Taten begeht, ist mit Freiheitsstrafe
  bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen und wer, bevor er Soldat geworden ist, die im Abs. 2 bezeichnete Tat
  begeht, ist mit Freiheitsstrafe bis zu drei Jahren zu bestrafen.“
* **§ 11 Abs 1 MilStG (Ausschnitt):** „Wer sich durch grobe Täuschung über Tatsachen, insbesondere durch Vortäuschung gänzlicher oder
  teilweiser Dienstuntauglichkeit, wenn auch nur fahrlässig, seinem Dienst für länger als acht Tage entzieht, ist mit Freiheitsstrafe bis
  zu einem Jahr zu bestrafen.“

## Rechtsprechung

* OGH RS0087351 (11Os97/93, 7. 9. 1993), ECLI:AT:OGH0002:1993:RS0087351: »Handelt der Wehrpflichtige (bloß) mit dem Vorsatz, durch die
  vorgetäuschte Unabkömmlichkeit "doch noch einen Aufschub zu erwirken", so fehlt es in subjektiver Hinsicht an der erforderlichen
  (unbegrenzten) Dauer der angestrebten Dienstentziehung.«

Abfragen (31. 12. 2026, nur Rechtssätze): „MilStG § 10“ Justiz 0; „MilStG § 11“ Justiz 1 (oben).

## Befunde

* Die Schwelle ist bei der Dienstuntauglichkeit (§ 10) schon 24 Stunden, bei der Täuschung (§ 11 Abs 1) erst acht Tage
  (`taeuschung_bis_acht_tage`, `untauglich_25_stunden`).
* Wer eine Tat nach § 10 Abs 1 begeht, bevor er Soldat ist, hat einen Rahmen von höchstens sechs Monaten, auch bei mehr als acht Tagen
  (§ 10 Abs 3; `untauglich_vor_dienst`).
* Wer nur einen Aufschub erwirken will, hat nach RS0087351 nicht die Absicht, sich dauernd zu entziehen; die Eingabe `zuEntziehenSucht`
  ist dann `false` (`taeuschung_nur_aufschub`).

## Nicht modelliert

* **Geldstrafe in Tagessätzen** (§ 10 Abs 1 und 3, § 11 Abs 3): nicht gerechnet.
* **Konkurrenz zu § 8 und § 9 MilStG**: §§ 10 und 11 nennen keine Subsidiarität; wie die Strafdrohungen zueinander stehen, ist nicht
  gerechnet.
* **Jugendgerichtsgesetz** (§§ 5, 19 JGG): Täter unter 21 sind `offen`.
-/

-- Modultabelle: §§ 10, 11 MilStG (Dienstuntauglichkeit, Täuschung; vor und nach Beginn des Dienstes) | `untauglich_vor_dienst`, `taeuschung_nur_aufschub`

namespace AustrianLawLean.MilStG.Entziehung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder ofBool)
open AustrianLawLean.MilStG.Rahmen

/-- § 10. `vorDienst`: die Tat ist begangen, bevor der Täter Soldat geworden ist; `absicht`: in der Absicht, sich dem Dienst zu entziehen,
    die Dienstuntauglichkeit herbeigeführt (ganz oder teilweise); `dauerhaftOderEinsatz`: er sucht sich dem Dienst für immer oder im Einsatz
    nach § 2 Abs 1 lit a oder b WG zu entziehen (Abs 2); `stunden`: Dauer der Entziehung in Stunden, angebrochene aufgerundet, wenn sie
    wenigstens fahrlässig ist (`entzogen`). Ab Dienstbeginn: länger als 24 Stunden bis zu sechs Monate, länger als acht Tage bis zu ein
    Jahr; Abs 2 sechs Monate bis zu fünf Jahre ohne Dauerschwelle; vor Dienstbeginn bis zu sechs Monate bzw. bis zu drei Jahre (Abs 3).

@key 10005361/p10/abs1
@key 10005361/p10/abs2
@key 10005361/p10/abs3 -/
def untauglichkeitRahmen (tat : Datum) (vorDienst absicht dauerhaftOderEinsatz entzogen unter21 : Bool) (stunden : Nat) : Rahmen :=
  if dauerhaftOderEinsatz then
    entscheide (Datum.lt tat geltungsbeginn1998) (ofBool absicht) .nein unter21 (if vorDienst then .bisZu 36 else .vonBis 6 60)
  else
    entscheide (Datum.lt tat geltungsbeginn1998) (ofBool (absicht && entzogen && decide (24 < stunden))) .nein unter21
      (if vorDienst then .bisZu 6 else if 24 * 8 < stunden then .bisZu 12 else .bisZu 6)

/-- § 11. `taeuschung`: grobe Täuschung über Tatsachen (Wertung); `zuEntziehenSucht`: der Täter sucht sich auf diese Weise dem Dienst für immer
    oder im Einsatz zu entziehen (Abs 2); `tage`: Dauer der Entziehung in ganzen Tagen, angebrochene aufgerundet; `entzogen`: wenigstens
    fahrlässig entzogen. Abs 1: länger als acht Tage bis zu ein Jahr; Abs 2: sechs Monate bis zu fünf Jahre; vor Dienstbeginn (Abs 3) bis
    zu sechs Monate bzw. bis zu drei Jahre.

@key 10005361/p11/abs1
@key 10005361/p11/abs2
@key 10005361/p11/abs3 -/
def taeuschungRahmen (tat : Datum) (vorDienst zuEntziehenSucht entzogen unter21 : Bool) (taeuschung : Wertung) (tage : Nat) : Rahmen :=
  if zuEntziehenSucht then
    entscheide (Datum.lt tat geltungsbeginn1998) taeuschung .nein unter21 (if vorDienst then .bisZu 36 else .vonBis 6 60)
  else
    entscheide (Datum.lt tat geltungsbeginn1998) (und taeuschung (ofBool (entzogen && decide (8 < tage)))) .nein unter21
      (if vorDienst then .bisZu 6 else .bisZu 12)

/-- Ohne die Absicht, sich dem Dienst zu entziehen, erfasst § 10 die Tat nicht. -/
theorem untauglich_ohne_absicht (tat : Datum) (h : Datum.lt tat geltungsbeginn1998 = false) (v d e u : Bool) (s : Nat) :
    untauglichkeitRahmen tat v false d e u s = .keinTatbestand := by
  cases d <;> simp [untauglichkeitRahmen, entscheide, ofBool, h]

/-- Vor Dienstbeginn ist der Rahmen des Abs 1 auf sechs Monate beschränkt, für jede Dauer über 24 Stunden. -/
theorem untauglich_vor_dienst (tat : Datum) (h : Datum.lt tat geltungsbeginn1998 = false) (s : Nat) (hs : 24 < s) :
    untauglichkeitRahmen tat true true false true false s = .bisZu 6 := by
  simp [untauglichkeitRahmen, entscheide, ofBool, h, hs]

example : untauglichkeitRahmen ⟨2026, 3, 1⟩ false true false true false 24 = .keinTatbestand := by decide
theorem untauglich_25_stunden : untauglichkeitRahmen ⟨2026, 3, 1⟩ false true false true false 25 = .bisZu 6 := by decide
example : untauglichkeitRahmen ⟨2026, 3, 1⟩ false true false true false 192 = .bisZu 6 := by decide
example : untauglichkeitRahmen ⟨2026, 3, 1⟩ false true false true false 193 = .bisZu 12 := by decide
example : untauglichkeitRahmen ⟨2026, 3, 1⟩ false true true false false 0 = .vonBis 6 60 := by decide
example : untauglichkeitRahmen ⟨2026, 3, 1⟩ true true true false false 0 = .bisZu 36 := by decide
example : untauglichkeitRahmen ⟨2026, 3, 1⟩ true true false true false 300 = .bisZu 6 := by decide
example : untauglichkeitRahmen ⟨2026, 3, 1⟩ false true false false false 300 = .keinTatbestand := by decide
example : untauglichkeitRahmen ⟨2026, 3, 1⟩ false true false true true 300 = .offen := by decide
example : untauglichkeitRahmen ⟨1997, 12, 31⟩ false true false true false 300 = .offen := by decide
example : untauglichkeitRahmen ⟨1998, 1, 1⟩ false true false true false 300 = .bisZu 12 := by decide

/-- Bei der Täuschung genügen acht Tage nicht. -/
theorem taeuschung_bis_acht_tage (tat : Datum) (h : Datum.lt tat geltungsbeginn1998 = false) (v e u : Bool) (w : Wertung) (t : Nat)
    (ht : t ≤ 8) : taeuschungRahmen tat v false e u w t = .keinTatbestand := by
  have : ¬ 8 < t := by omega
  cases w <;> simp [taeuschungRahmen, entscheide, und, ofBool, this, h]

example : taeuschungRahmen ⟨2026, 3, 1⟩ false false true false .ja 9 = .bisZu 12 := by decide
example : taeuschungRahmen ⟨2026, 3, 1⟩ true false true false .ja 9 = .bisZu 6 := by decide
example : taeuschungRahmen ⟨2026, 3, 1⟩ false true true false .ja 1 = .vonBis 6 60 := by decide
example : taeuschungRahmen ⟨2026, 3, 1⟩ true true true false .ja 1 = .bisZu 36 := by decide
example : taeuschungRahmen ⟨2026, 3, 1⟩ false false true false .offen 9 = .offen := by decide
example : taeuschungRahmen ⟨2026, 3, 1⟩ false false true false .nein 90 = .keinTatbestand := by decide

/-- **Anwendung** von OGH RS0087351 (die Absicht ist Eingabe, ECLI:AT:OGH0002:1993:RS0087351): Wer mit der vorgetäuschten Unabkömmlichkeit nur einen
    Aufschub erwirken will, erfüllt Abs 2 nicht (die Absicht fehlt). Abs 1 bleibt nach der Dauer zu prüfen. -/
theorem taeuschung_nur_aufschub (tat : Datum) (h : Datum.lt tat geltungsbeginn1998 = false) (v e : Bool) (w : Wertung) :
    taeuschungRahmen tat v false e false w 5 = .keinTatbestand :=
  taeuschung_bis_acht_tage tat h v e false w 5 (by omega)

example : taeuschungRahmen ⟨2026, 3, 1⟩ false false true false .ja 5 = .keinTatbestand := by decide
example : taeuschungRahmen ⟨2026, 3, 1⟩ false false true false .ja 90 = .bisZu 12 := by decide

end AustrianLawLean.MilStG.Entziehung
