import AustrianLawLean.SchBG.Hoehe

/-!
# Schülerbeihilfe: Kürzung bei weniger als zehn Unterrichtsmonaten (§§ 9 Abs 5, 11 Abs 6 und 11a Abs 2 SchBG)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, Schülerbeihilfengesetz 1983, BGBl. Nr. 455/1983
(Gesetzesnummer `10009531`), Art. II § 9 (`NOR40247490`), § 11 (`NOR40247492`), § 11a (`NOR40247493`). Die Fassungen gelten ab
1. September 2022.

Zitate:
* **§ 9 Abs 5 SchBG:** „Sofern im Unterrichtsjahr nicht während zehn Monaten Unterricht erteilt wird, gebührt die
  Schulbeihilfe nur in der Höhe, die dem Verhältnis der Zahl der Monate, in denen Unterricht erteilt wird, zu zehn
  Monaten entspricht; hiebei sind Monate, in denen der Unterricht weniger als die Hälfte des Monats umfaßt, nicht
  zu berücksichtigen. Diese Bestimmung findet keine Anwendung, wenn das Unterrichtsjahr nur wegen der Ablegung
  einer Reife-, Reife- und Diplom-, Diplom- oder Abschlußprüfung oder einer Ferialpraxis verkürzt ist.“ (§ 11 Abs 6
  sagt dasselbe für die Heimbeihilfe.)
* **§ 11a Abs 2 SchBG:** „§ 11 Abs. 6 findet Anwendung.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Funktionen mit Schuljahr geben vor dem Schuljahr 2022 (Fassung der Paragraphen) `none`. Unmögliche Eingaben
(ein Monat mit weniger als 28 oder mehr als 31 Tagen oder mit mehr Unterrichtstagen als Tagen, mehr als zwölf Monate,
mehr als zehn Zehntel) ergeben ebenfalls `none`.

## Lesarten

1. **„Zahl der Monate“:** höchstens zehn; mehr Unterrichtsmonate erhöhen die Beihilfe nicht („nur in der Höhe“).
2. **Rundung nach der Kürzung:** Gekürzt wird der ungerundete Betrag, gerundet wird die gekürzte Beihilfe
   (§ 9 Abs 3, § 11 Abs 4); die Fahrtkostenbeihilfe wird nicht gerundet (dort sagt der Text nichts). Die Gegenlesart,
   die zuerst die volle Beihilfe rundet und dann kürzt, rechnet `gekuerztEuroErstRunden`; den Unterschied zeigt
   `rundung_nach_kuerzung`.
3. **„Weniger als die Hälfte des Monats“:** verglichen wird mit allen Kalendertagen des Monats; Unterrichtstage sind
   alle Tage der Unterrichtszeitspanne, auch die Wochenenden darin, nicht bloß die Schultage.

## Rechtsprechung

* **BVwG 21. 5. 2015, W128 2100151-1** (ECLI:AT:BVWG:2015:W128.2100151.1.00, Verwaltungsgericht; Beschluss, der den
  Bescheid aufhebt und die Sache zurückverweist): »Durch das Wort "hiebei" lässt der Gesetzgeber zweifelsfrei
  erkennen, dass sich die Einschränkung auf die für den Berechnungsvorgang heranzuziehenden Monate und nicht auf die
  Beurteilung wie viele Unterrichtsmonate im Unterrichtsjahr vorhanden sind.« Wie viele Monate das Unterrichtsjahr
  hat, richtet sich nach dem Beschluss nach dem Schulzeitgesetz bzw. dem Organisationsstatut, nicht nach der Lage
  der Ferien oder dem Stundenplan.

Das Modell folgt dem Beschluss: Wird in zehn Monaten Unterricht erteilt, gibt es keine Kürzung, auch wenn einer
davon weniger als zur Hälfte Unterricht hat. Die Gegenlesart, die solche Monate schon bei der Schwelle abzieht,
rechnet `zehntelStrengeLesart`; den Unterschied zeigt `halbmonat_erst_unter_der_schwelle`. Ein Höchstgericht hat
die Frage, soweit gefunden, nicht entschieden.

* **BVwG 24. 3. 2026, W277 2316443-1** (ECLI:AT:BVWG:2026:W277.2316443.1.00, Verwaltungsgericht): Vom Lehrplan
  vorgeschriebene Pflichtpraktika während des Unterrichtsjahres zählen zum Unterricht im Sinn des § 9 Abs 5. Ihre
  Tage gehören daher zu den `unterrichtsTage`.

## Geltungsbeginn

Modelliert sind die Fassungen der §§ 9, 11 und 11a ab 1. September 2022, also ab dem Schuljahr 2022/23; der
1. September des Schuljahres ist der Stichtag (`schuljahr`). Nach § 26 Abs 5 Z 1 traten § 9 Abs 5 und § 11 Abs 6 in
der Fassung BGBl. I Nr. 34/1997 schon 1997 in Kraft; ältere Schuljahre werden trotzdem nicht gerechnet (`none`).
§ 26 enthält für diese Bestimmungen keine weitere Übergangsregel.

## Befunde

* **Eine Kürzung beginnt erst unter zehn Monaten (`halbmonat_erst_unter_der_schwelle`):** Unterricht von September
  bis Juni, der September nur zu einem Drittel: nach dem Beschluss volle Beihilfe, nach der Gegenlesart neun
  Zehntel. Endet derselbe Unterricht im Mai, sind es nach beiden Lesarten acht Zehntel.
* **Zehn Monate rechnen wie ohne Kürzung (`gekuerzt_zehn`):** Für jeden Fall ergibt der Faktor zehn Zehntel
  denselben Betrag wie § 12 allein.

## Nicht modelliert

* Welche Monate nach Schulzeitgesetz oder Organisationsstatut Unterrichtsmonate sind (Eingabe: die Liste).
* § 23b (Schulversuche).
* Welche Tage des Monats „der Unterricht umfaßt“ (Eingabe je Monat); Ferienregelungen nach dem Schulzeitgesetz.
* Semester-Sonderformen (§ 18 Abs 2 bis 5).

Abfragen am 26. 12. 2026: `ris.py judikatur "SchülerbeihilfenG 1983 §9"` (`--gericht Vwgh`, `Bvwg`) und
`"SchBG §9"` (Justiz) je 0 Rechtssätze; Volltextsuche ‚Schülerbeihilfengesetz UND "zehn Monaten"‘: VwGH 1 Treffer
(2009/12/0204, betrifft die Zulagenverordnung), VfGH 1, BVwG 6.

* @nicht-modelliert 10009531/art2p9/abs1: Anspruch dem Grunde nach steht in `SchBG/Anspruch.lean`.
* @nicht-modelliert 10009531/art2p9/abs1a: Grundbetrag steht in `SchBG/Hoehe.lean`.
* @nicht-modelliert 10009531/art2p9/abs2: Verweis auf § 12, in `SchBG/Hoehe.lean`.
* @nicht-modelliert 10009531/art2p9/abs3: Rundung steht in `SchBG/Hoehe.lean` (`teilEuro`); `gekuerztEuro` rundet ebenso.
* @nicht-modelliert 10009531/art2p11/abs1: Anspruch dem Grunde nach steht in `SchBG/Anspruch.lean`.
* @nicht-modelliert 10009531/art2p11/abs2: Grundbetrag steht in `SchBG/Hoehe.lean`.
* @nicht-modelliert 10009531/art2p11/abs3: Verweis auf § 12, in `SchBG/Hoehe.lean`.
* @nicht-modelliert 10009531/art2p11/abs4: Rundung steht in `SchBG/Hoehe.lean` (`teilEuro`); `gekuerztEuro` rundet ebenso.
* @nicht-modelliert 10009531/art2p11a/abs1: Betrag der Fahrtkostenbeihilfe steht in `SchBG/Hoehe.lean`.
* @nicht-modelliert 10009531/art2p9/abs5/satz3: Anmerkung des RIS mit kundgemachten Beträgen, keine Regel.
* @nicht-modelliert 10009531/art2p11/abs6/satz3: Anmerkung des RIS mit kundgemachten Beträgen, keine Regel.
* @nicht-modelliert 10009531/art2p11a/abs2/satz2: Anmerkung des RIS mit kundgemachten Beträgen, keine Regel.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 Abs 5, 11 Abs 6, 11a Abs 2 SchBG; BVwG W128 2100151-1 | `halbmonat_erst_unter_der_schwelle`, `gekuerzt_zehn`, `zehntel_hoechstens_zehn`, `rundung_nach_kuerzung`

namespace AustrianLawLean.SchBG.Unterrichtsmonate

open AustrianLawLean.SchBG.Hoehe

/-- Ein Monat des Unterrichtsjahres, in dem Unterricht erteilt wird: seine Tage und die Tage, die der Unterricht
    umfasst (vom Lehrplan vorgeschriebene Pflichtpraktika eingeschlossen, BVwG W277 2316443-1). Monate ohne Unterricht
    zählen nicht. Beide Zahlen sind Kalendertage: `unterrichtsTage` zählt jeden Tag der Unterrichtszeitspanne, auch
    Wochenenden (Lesart 3), nicht nur Schultage. -/
structure Monat where
  tage : Nat
  unterrichtsTage : Nat
  deriving Repr

/-- § 9 Abs 5 Halbsatz 2: Der Monat zählt, wenn der Unterricht nicht weniger als die Hälfte umfasst (genau die
    Hälfte zählt). -/
def Monat.zaehlt (m : Monat) : Bool := decide (m.tage ≤ 2 * m.unterrichtsTage)

/-- Ist die Eingabe möglich: 28 bis 31 Tage, nicht mehr Unterrichtstage als Tage? -/
def Monat.moeglich (m : Monat) : Bool := decide (28 ≤ m.tage) && decide (m.tage ≤ 31) && decide (m.unterrichtsTage ≤ m.tage)

/-- Ein Unterrichtsjahr hat höchstens zwölf Monate, jeder ist möglich. -/
def moeglich (ms : List Monat) : Bool := decide (ms.length ≤ 12) && ms.all Monat.moeglich

/-- Zahl der Monate mit Unterricht, die zählen. -/
def zaehlendeMonate (ms : List Monat) : Nat := (ms.filter Monat.zaehlt).length

/-- § 9 Abs 5, § 11 Abs 6: die Zehntel der Beihilfe (BVwG W128 2100151-1). `nurPruefungOderPraxis`: Das
    Unterrichtsjahr ist nur wegen einer Reife-, Diplom- oder Abschlussprüfung oder einer Ferialpraxis verkürzt.

    @key 10009531/art2p9/abs5/satz1
    @key 10009531/art2p11/abs6/satz1
    @key 10009531/art2p9/abs5/satz2
    @key 10009531/art2p11/abs6/satz2 -/
def zehntel (schuljahr : Nat) (ms : List Monat) (nurPruefungOderPraxis : Bool) : Option Nat :=
  if schuljahr < 2022 || !moeglich ms then none
  else some (if nurPruefungOderPraxis || decide (10 ≤ (ms.filter fun m => decide (0 < m.unterrichtsTage)).length) then 10 else min 10 (zaehlendeMonate ms))

/-- Gegenlesart: Schon die Schwelle zählt nur Monate, die die Halbmonatsregel erfüllen. -/
def zehntelStrengeLesart (schuljahr : Nat) (ms : List Monat) (nurPruefungOderPraxis : Bool) : Option Nat :=
  if schuljahr < 2022 || !moeglich ms then none
  else some (if nurPruefungOderPraxis then 10 else min 10 (zaehlendeMonate ms))

/-- **Satz:** Für jedes Unterrichtsjahr gilt: nie mehr als zehn Zehntel. -/
theorem zehntel_hoechstens_zehn (sj n : Nat) (ms : List Monat) (p : Bool) (h : zehntel sj ms p = some n) :
    n ≤ 10 := by
  unfold zehntel at h
  split at h
  · simp at h
  · simp at h
    split at h <;> omega

/-- Ein Monat mit 30 Tagen und vollem Unterricht. -/
def beispielVoll : Monat := ⟨30, 30⟩
/-- Ein Monat mit 30 Tagen, von denen der Unterricht zehn umfasst. -/
def beispielDrittel : Monat := ⟨30, 10⟩

/-- Die Hälfte zählt: 15 von 30 Tagen, 14 nicht; 16 von 31, 15 nicht. -/
example : Monat.zaehlt ⟨30, 15⟩ = true ∧ Monat.zaehlt ⟨30, 14⟩ = false ∧
    Monat.zaehlt ⟨31, 16⟩ = true ∧ Monat.zaehlt ⟨31, 15⟩ = false := by decide

/-- **Rechtsprechungssatz** (BVwG W128 2100151-1, ECLI:AT:BVWG:2015:W128.2100151.1.00): Zehn Monate mit einem
    Drittelmonat kürzen nicht, nach der Gegenlesart auf neun Zehntel; neun Monate mit dem Drittelmonat geben
    nach beiden Lesarten acht Zehntel. -/
theorem halbmonat_erst_unter_der_schwelle :
    zehntel 2026 (beispielDrittel :: List.replicate 9 beispielVoll) false = some 10 ∧
    zehntelStrengeLesart 2026 (beispielDrittel :: List.replicate 9 beispielVoll) false = some 9 ∧
    zehntel 2026 (beispielDrittel :: List.replicate 8 beispielVoll) false = some 8 ∧
    zehntelStrengeLesart 2026 (beispielDrittel :: List.replicate 8 beispielVoll) false = some 8 := by decide

/-- Die Ausnahme: neun Monate, verkürzt nur wegen der Matura, bleiben voll; elf Monate geben nicht mehr als zehn
    Zehntel; vor 2022 nichts. -/
example :
    zehntel 2026 (List.replicate 9 beispielVoll) true = some 10 ∧
    zehntel 2026 (List.replicate 9 beispielVoll) false = some 9 ∧
    zehntel 2026 (List.replicate 11 beispielVoll) false = some 10 ∧
    zehntel 2021 (List.replicate 9 beispielVoll) false = none := by decide

/-- Unmögliche Eingaben: ein Monat ohne Tage, mehr Unterrichtstage als Tage oder dreizehn Monate. -/
example :
    zehntel 2026 (⟨0, 0⟩ :: List.replicate 9 beispielVoll) false = none ∧
    zehntel 2026 (⟨30, 31⟩ :: List.replicate 9 beispielVoll) false = none ∧
    zehntel 2026 (⟨32, 32⟩ :: List.replicate 9 beispielVoll) false = none ∧
    zehntel 2026 (List.replicate 13 beispielVoll) false = none ∧
    zehntel 2026 (List.replicate 12 beispielVoll) false = some 10 := by decide

/-- Grenzen der möglichen Monate: 28 bis 31 Tage. -/
example : Monat.moeglich ⟨28, 28⟩ = true ∧ Monat.moeglich ⟨27, 27⟩ = false ∧ Monat.moeglich ⟨31, 31⟩ = true
    ∧ Monat.moeglich ⟨32, 32⟩ = false := by decide

/-- Die Schwelle zählt Monate mit mindestens einem Unterrichtstag; ab 2022. -/
example :
    zehntel 2022 (List.replicate 9 beispielVoll) false = some 9 ∧
    zehntel 2026 (⟨30, 0⟩ :: List.replicate 9 beispielVoll) false = some 9 ∧
    zehntel 2026 (⟨30, 1⟩ :: List.replicate 9 beispielVoll) false = some 10 := by decide

/-- Dieselben Grenzen für die Gegenlesart. -/
example :
    zehntelStrengeLesart 2021 (List.replicate 9 beispielVoll) false = none ∧
    zehntelStrengeLesart 2022 (List.replicate 9 beispielVoll) false = some 9 ∧
    zehntelStrengeLesart 2026 (List.replicate 13 beispielVoll) false = none ∧
    zehntelStrengeLesart 2026 (List.replicate 9 beispielVoll) true = some 10 ∧
    zehntelStrengeLesart 2026 (List.replicate 10 beispielVoll) false = some 10 ∧
    zehntelStrengeLesart 2026 (List.replicate 11 beispielVoll) false = some 10 := by decide

/-- § 9 Abs 5 und § 9 Abs 3 (Heimbeihilfe: § 11 Abs 6 und 4): die gekürzte Beihilfe in vollen Euro. `z` sind die
    Zehntel aus `zehntel`; mehr als zehn gibt es nicht (`none`). -/
def gekuerztEuro (b : Betraege) (f : Fall) (t : Teil) (z : Nat) : Option Nat :=
  if 10 < z then none else some ((verdoppelt b f t * (z : Int) + 100000) / 200000).toNat

/-- Gegenlesart: Zuerst wird die volle Beihilfe gerundet (§ 9 Abs 3), dann gekürzt und nochmals gerundet. -/
def gekuerztEuroErstRunden (b : Betraege) (f : Fall) (t : Teil) (z : Nat) : Option Nat :=
  if 10 < z then none else some ((teilEuro b f t * z + 5) / 10)

/-- **Satz:** Mit zehn Zehnteln ist die gekürzte Beihilfe die Beihilfe nach § 12. -/
theorem gekuerzt_zehn (b : Betraege) (f : Fall) (t : Teil) : gekuerztEuro b f t 10 = some (teilEuro b f t) := by
  unfold gekuerztEuro teilEuro
  simp only [Nat.lt_irrefl, ite_false]
  congr 2
  omega

/-- **Satz:** Die Rundungslesarten unterscheiden sich: Waise ohne Einkommen (2 877,50 Euro) mit sieben Zehnteln ergibt
    2 014 Euro, bei Rundung vor der Kürzung 2 015 Euro. -/
theorem rundung_nach_kuerzung :
    gekuerztEuro betraege2026 (ohneEinkommen .schul (some .elternVerstorben)) .schul 7 = some 2014 ∧
    gekuerztEuroErstRunden betraege2026 (ohneEinkommen .schul (some .elternVerstorben)) .schul 7 = some 2015 := by
  decide +kernel

/-- Die Gegenlesart zur Rundung kennt höchstens zehn Zehntel und rundet ab 50 Cent auf. -/
example :
    gekuerztEuroErstRunden betraege2026 (ohneEinkommen .schul (some .elternVerstorben)) .schul 10 = some 2878 ∧
    gekuerztEuroErstRunden betraege2026 (ohneEinkommen .schul (some .elternVerstorben)) .schul 11 = none ∧
    gekuerztEuroErstRunden betraege2026 (ohneEinkommen .schul (some .elternVerstorben)) .schul 3 = some 863 ∧
    gekuerztEuroErstRunden betraege2026 (ohneEinkommen .heim none) .heim 5 = some 1158 := by
  decide +kernel

/-- § 11a Abs 2: Fahrtkostenbeihilfe (Cent) bei `z` Zehnteln; `euro` ist der Jahresbetrag nach § 11a Abs 1. Mehr als
    zehn Zehntel gibt es nicht (`none`).

    @key 10009531/art2p11a/abs2/satz1 -/
def fahrtkostenCent (euro z : Nat) : Option Nat := if 10 < z then none else some (euro * 10 * z)

/-- Anwendung: ohne Einkommen, Schulbeihilfe 2026 mit neun und mit zehn Zehnteln; Fahrtkosten mit neun
    Zehnteln 160,20 Euro von 178 Euro. -/
example :
    gekuerztEuro betraege2026 (ohneEinkommen .schul none) .schul 10 =
      some (teilEuro betraege2026 (ohneEinkommen .schul none) .schul) ∧
    gekuerztEuro betraege2026 (ohneEinkommen .schul none) .schul 9 = some 1706 ∧
    gekuerztEuro betraege2026 (ohneEinkommen .schul none) .schul 11 = none ∧
    fahrtkostenCent 178 9 = some 16020 ∧ fahrtkostenCent 178 10 = some 17800 ∧ fahrtkostenCent 178 11 = none := by
  refine ⟨gekuerzt_zehn _ _ _, ?_⟩
  decide

end AustrianLawLean.SchBG.Unterrichtsmonate
