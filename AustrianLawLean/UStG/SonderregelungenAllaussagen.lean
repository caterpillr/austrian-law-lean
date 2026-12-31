import AustrianLawLean.UStG.Sonderregelungen

/-!
# Allaussagen zu den Fristen der Sonderregelungen §§ 25a, 25b, 26a UStG 1994

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Umsatzsteuergesetz 1994 (UStG 1994, Gesetzesnummer `10004873`): § 25a (`NOR40218718`), § 25b (`NOR40246176`), § 26a (`NOR40278069`). Dieselbe Fassung wie `UStG.Sonderregelungen`; neu gelesen wurde nichts, die Zitate sind aus dessen Kopf übernommen.

Künftige Fassung (ab 1. Jänner 2027): § 25b `NOR40282578`.

`UStG.Sonderregelungen` prüft die Fristen und Zeiträume der drei Sonderregelungen an einzelnen Tagen (die Beispiele dort stehen im Jahr 2026 und 2027). Dieses Modul beweist sie für **jedes** Jahr ab 1600 und jeden Zeitraum: den Abstand der Erklärungsfrist zum Ende des Erklärungszeitraums (Kalendermonat 28 bis 31 Tage, Kalendervierteljahr 30 oder 31 Tage), die Fälligkeit nach § 26a (immer 15 Tage), die Spannweite der Meldefrist (10 bis 40 Tage), den Abstand der beiden Lesarten der Fünfzehn-Tage-Frist (immer genau ein Tag, mit der Bedingung, wann sie auseinandergehen), die Dauer der Sperre (730 oder 731 Tage), die Eigenschaften von `Sonderregelungen.periodenbeginnNach` (Wirkung eines Ausschlusses, Beginn der Sonderregelung) und das Verhältnis der Sperre des Vertreters zu der des Unternehmers. Keine Definition des Moduls `UStG.Sonderregelungen` wird geändert; neu ist nur `Sonderregelungen.beendigungMoeglichB` (die zweite Lesart als Entscheidung, bisher nur als Tag `beendigungsfristLesartB`).

Zitate (aus dem Kopf von `UStG.Sonderregelungen` übernommen, dort gegen das RIS geprüft):
* **§ 25a UStG:**
  * § 25a Abs 2 Satz 1: „Die Sonderregelung ist ab dem ersten Tag des auf den Antrag nach Abs. 1 folgenden Kalendervierteljahres anzuwenden.“
  * § 25a Abs 3 Satz 1: „Der Unternehmer hat spätestens am letzten Tag des auf einen Erklärungszeitraum folgenden Monates eine Steuererklärung über alle in diesem Erklärungszeitraum ausgeführten steuerpflichtigen Umsätze, die unter die Sonderregelung fallen, über das für diese Zwecke beim Bundesministerium für Finanzen eingerichtete Portal abzugeben.“
  * § 25a Abs 3 Satz 4: „Der Erklärungszeitraum ist das Kalendervierteljahr.“
  * § 25a Abs 8 Satz 2: „Die Beendigung der Sonderregelung kann nur mit Wirkung von Beginn eines Kalendervierteljahres an erfolgen.“
  * § 25a Abs 8 Satz 3: „Sie ist spätestens fünfzehn Tage vor Ablauf des diesem vorangehenden Kalendervierteljahres über das für diese Zwecke beim Bundesministerium für Finanzen eingerichtete Portal zu erklären.“
  * § 25a Abs 9 Schlussteil Satz 1: „Die Ausschlussentscheidung ist elektronisch zu übermitteln und wirkt ab dem ersten Tag des Kalendervierteljahres, das auf die Übermittlung der Ausschlussentscheidung folgt.“
  * § 25a Abs 10 Satz 1: „Erfolgt ein Ausschluss gemäß Abs. 9 Z 4, kann der Unternehmer diese Sonderregelung zwei Jahre ab Wirksamkeit des Ausschlusses nicht in Anspruch nehmen.“
  * § 25a Abs 11: „Der Unternehmer hat die Beendigung seiner dieser Sonderregelung unterliegenden Tätigkeit, Änderungen, durch die er die Voraussetzungen für die Inanspruchnahme dieser Sonderregelung nicht mehr erfüllt, sowie Änderungen der im Rahmen der Sonderregelung mitgeteilten Angaben bis zum zehnten Tag des folgenden Monates über das für diese Zwecke beim Bundesministerium für Finanzen eingerichtete Portal zu melden.“
* **§ 25b UStG:**
  * § 25b Abs 3 Satz 1: „Der Unternehmer oder sein Vertreter hat spätestens am letzten Tag des auf einen Erklärungszeitraum folgenden Monates eine Steuererklärung über alle Umsätze, die unter die Sonderregelung fallen und für die im Erklärungszeitraum die Zahlung angenommen wurde, über das für diese Zwecke beim Bundesministerium für Finanzen eingerichtete Portal abzugeben.“
  * § 25b Abs 3 Satz 3: „Der Erklärungszeitraum ist der Kalendermonat.“
  * § 25b Abs 6 Satz 2: „Die Beendigung der Sonderregelung kann nur mit Wirkung von Beginn eines Kalendermonates an erfolgen.“
  * § 25b Abs 6 Satz 3: „Sie ist spätestens fünfzehn Tage vor Ablauf des diesem vorangehenden Kalendermonates über das für diese Zwecke beim Bundesministerium für Finanzen eingerichtete Portal zu erklären.“
  * § 25b Abs 7 Z 1 Schlussteil Satz 1: „Die Ausschlussentscheidung ist elektronisch zu übermitteln und wirkt ab dem ersten Tag des Kalendermonates, das auf die Übermittlung der Ausschlussentscheidung folgt.“
  * § 25b Abs 7 Z 1 Schlussteil Satz 3: „Ein Ausschluss gemäß lit. d wirkt ab dem Tag, der auf den Tag folgt, an dem die Entscheidung über den Ausschluss dem Steuerpflichtigen elektronisch übermittelt wurde. Abs. 6 letzter Satz gilt sinngemäß, wenn kein Ausschluss gemäß lit. d vorliegt.“
  * § 25b Abs 8 Z 1 Satz 1: „Erfolgt ein Ausschluss gemäß Abs. 7 Z 1 lit. d, kann der Unternehmer diese Sonderregelung zwei Jahre ab Wirksamkeit des Ausschlusses nicht in Anspruch nehmen.“
  * § 25b Abs 8 Z 2: „Erfolgt ein Entzug des Vertretungsrechts gemäß Abs. 7 Z 2 lit. c, kann der Unternehmer für zwei Jahre nach dem Monat, in dem der Entzug wirksam wurde, nicht mehr als Vertreter im Sinne von Abs. 1 tätig werden.“
  * § 25b Abs 9: „Der Unternehmer oder sein Vertreter hat die Beendigung seiner dieser Sonderregelung unterliegenden Tätigkeit, Änderungen, durch die er die Voraussetzungen für die Inanspruchnahme dieser Sonderregelung nicht mehr erfüllt, sowie Änderungen der im Rahmen der Sonderregelung mitgeteilten Angaben bis zum zehnten Tag des folgenden Monates über das für diese Zwecke beim Bundesministerium für Finanzen eingerichtete Portal zu melden.“
* **§ 26a UStG:**
  * § 26a Abs 5 Satz 4: „Die Steuer ist spätestens am 15. des Folgemonates zu entrichten.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Keine eigene Abfrage; für §§ 25a, 25b und 26a UStG ist im RIS unter der Norm nichts verzeichnet (Justiz, abgefragt am 15. Dezember 2026, siehe `UStG.Sonderregelungen`; das heißt nur: unter dieser Norm ist nichts verzeichnet). Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* § 25a Abs 8 Satz 3, § 25b Abs 6 Satz 3: „fünfzehn Tage vor Ablauf des diesem vorangehenden Kalendervierteljahres“. Ob die Periode mit ihrem letzten Tag oder mit dem Beginn des Tages der Wirkung ‚abläuft‘, sagt der Text nicht. `UStG.Sonderregelungen` rechnet beide Lesarten; `Sonderregelungen.beendigungsfrist_abstand` zeigt für jedes gültige Datum ab 2001, dass die Fristen genau einen Tag auseinanderliegen, und `Sonderregelungen.beendigung_lesarten_unterschied`, dass nur die Erklärung genau 15 Tage vor der Wirkung unterscheidet.
* § 25a Abs 10 Satz 1, § 25b Abs 8 Z 1 Satz 1: „zwei Jahre ab Wirksamkeit des Ausschlusses“. Das Modell lässt die Sperre am Tag vor dem zweiten Jahrestag enden (Lesart, Kopf von `Sonderregelungen.gesperrt`); `Sonderregelungen.sperre_laenge` gilt für diese Lesart (730 oder 731 Tage). Die Lesart ‚am Jahrestag noch gesperrt‘ würde um einen Tag verlängern; sie ist nicht modelliert.
* § 25b Abs 8 Z 2: „zwei Jahre nach dem Monat, in dem der Entzug wirksam wurde“. Das Modell nimmt das Ende des gleichnamigen Monats zwei Jahre später (Lesart); `Sonderregelungen.vertretersperre_eigenschaften` vergleicht sie mit der Sperre des Unternehmers.

## Befunde

* **Erklärungsfrist (`Sonderregelungen.erklaerungsfrist_abstand_monat`, `Sonderregelungen.erklaerungsfrist_abstand_quartal`, `Sonderregelungen.abstand_beispiele`).** Für jedes Jahr ab 1600 liegt die Frist beim Kalendermonat 28 bis 31 Tage, beim Kalendervierteljahr 30 oder 31 Tage nach dem Ende des Erklärungszeitraums; ein Februar als Folgemonat kommt beim Vierteljahr nie vor.
* **Fälligkeit der Einfuhr-Steuer (`Sonderregelungen.faelligkeit26a_abstand`, `Sonderregelungen.faelligkeit26a_frueher`).** Der 15. des Folgemonats liegt immer 15 Tage nach dem Monatsende und im Modell 13 bis 16 Tage vor der Frist nach § 25b (Vergleich der Modellfristen).
* **Meldefrist (`Sonderregelungen.meldefrist_laenge`).** Sie liegt 10 bis 40 Tage nach dem Ereignis.
* **Beendigung (`Sonderregelungen.beendigung_gdw`, `Sonderregelungen.beendigung_lesarten_unterschied`).** Nach Lesart A muss die Erklärung mindestens 16, nach Lesart B mindestens 15 Tage vor der Wirkung liegen; die Lesarten unterscheiden sich nur bei genau 15 Tagen.
* **Sperre und Ausschluss (`Sonderregelungen.sperre_laenge`, `Sonderregelungen.periodenbeginnNach_eigenschaften`, `Sonderregelungen.ausschluss_wirkt_spaeter`, `Sonderregelungen.vertretersperre_eigenschaften`).** Die Sperre dauert 730 oder 731 Tage; ein Ausschluss ohne Änderung des Ortes wirkt nie am Tag der Übermittlung; der letzte gesperrte Tag des Vertreters liegt 0 bis 30 Tage nach dem ersten freien Tag des Unternehmers (der Vertreter ist 1 bis 31 Tage länger gesperrt; Lesarten beider Enden).

**Annahmen:** (1) Jahre ab 1600 (Tageszählung des Moduls `Grundlagen.Datum`), die Beendigungssätze ab 2001. (2) Die Lesarten der Fristen sind die von `UStG.Sonderregelungen` (Fristen ohne Verschiebung auf einen Werktag, Sperre bis zum Tag vor dem Jahrestag). (3) Die Aussagen gelten für die Rechenregeln des Modells, nicht für die Voraussetzungen der Sonderregelungen im Übrigen.

## Mutationstest

Von Hand am 21. Dezember 2026 (`tools/mutiere.py` prüft mit `--saetze-in` zuerst die Sätze der mutierten Datei selbst und erreicht diese Sätze nicht): sieben Mutanten der Definitionen in `UStG.Sonderregelungen` (Beendigungsfrist 14 statt 15 Tage, Fälligkeit nach § 26a am 14. statt 15., Sperre mit `le` statt `lt`, Meldefrist am 11. statt 10., Quartalsbeginn um einen Monat verschoben, Folgemonat im Dezember ohne Jahreswechsel, Vertretersperre ein Jahr statt zwei), die Sätze der Originaldatei entfernt; jeder Mutant bricht dieses Modul, die unveränderte Fassung nicht. Die neue Definition `Sonderregelungen.beendigungMoeglichB` ist nicht eigens mutiert.

## Nicht modelliert

* Der Vergleich der beiden Lesarten der Sperre (Ende am Tag vor dem oder am Jahrestag) als Satz; die Aufbewahrung (Beginn der Frist) und die Verweise auf andere Teile des Gesetzes (`UStG.Sonderregelungen`, ‚Nicht modelliert‘).
* Verschiebung der Fristen auf einen Werktag: die Bestimmungen nennen keine.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 25a, 25b, 26a UStG 1994 (Allaussagen zu den Fristen, Ergänzung zu `UStG/Sonderregelungen.lean`) | `erklaerungsfrist_abstand_monat`, `faelligkeit26a_abstand`, `beendigung_gdw`, `beendigung_lesarten_unterschied`, `sperre_laenge`, `periodenbeginnNach_eigenschaften`

namespace AustrianLawLean.UStG.Sonderregelungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Datum


/-- Hilfssatz (für jedes Jahr ab 1600 und jeden Monat): Das Monatsende des Folgemonats liegt so viele Tage nach dem Monatsende, wie der Folgemonat lang ist (31 nach dem Dezember). -/
theorem folgemonatsletzter_abstand (j m : Nat) (hj : 1600 ≤ j) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    toTag (folgemonatsletzter j m) = toTag (monatsletzter j m) +
      (if m = 12 then 31 else tageImMonat j (m + 1)) := by
  by_cases hm : m = 12
  · subst hm
    have hs := tageVorJahr_succ j hj
    have hd := tageVorMonat_dezember j
    simp only [folgemonatsletzter, monatsletzter, toTag, ite_true]
    have e1 : tageVorMonat (j + 1) 1 = 0 := by simp [tageVorMonat]
    have e2 : tageImMonat (j + 1) 1 = 31 := by simp [tageImMonat]
    have e3 : tageImMonat j 12 = 31 := by simp [tageImMonat]
    simp only [e1, e2, e3]
    cases h : schaltjahr j <;> simp [h] at hs hd <;> simp <;> omega
  · have hs := tageVorMonat_succ j m h1 (by omega)
    have hpos := tageImMonat_pos j (m+1) (by omega) (by omega)
    have hpos' := tageImMonat_pos j m (by omega) (by omega)
    simp only [folgemonatsletzter, monatsletzter, toTag, hm, ite_false]
    omega

/-- Hilfssatz zu `Sonderregelungen.erklaerungsfrist_abstand_monat` und `Sonderregelungen.erklaerungsfrist_abstand_quartal`:
    Abstand der Frist vom Monatsende für jedes Jahr ab 1600 und jeden Monat. -/
theorem erklaerungsfrist_abstand_monatsende (j m : Nat) (hj : 1600 ≤ j) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    toTag (monatsletzter j m) + 28 ≤ toTag (folgemonatsletzter j m) ∧
      toTag (folgemonatsletzter j m) ≤ toTag (monatsletzter j m) + 31 := by
  rw [folgemonatsletzter_abstand j m hj h1 h2]
  by_cases hm : m = 12
  · simp [hm]
  · have := tageImMonat_28_31 j (m + 1) (by omega) (by omega)
    simp only [hm, ite_false]; omega

/-- **Abstand der Erklärungsfrist zum Ende des Kalendermonats, für jedes Jahr ab 1600 und jeden Monat:** Die Frist
    (letzter Tag des Folgemonats, § 25b Abs 3 Satz 1 und Satz 3) liegt 28 bis 31 Tage nach dem Ende des Erklärungszeitraums,
    so lang wie der Folgemonat. Ausgewiesen: Folgerung aus `Sonderregelungen.folgemonatsletzter_abstand`; beide Grenzen
    werden erreicht (`Sonderregelungen.abstand_beispiele`). -/
theorem erklaerungsfrist_abstand_monat (j n : Nat) (hj : 1600 ≤ j) (h1 : 1 ≤ n) (h2 : n ≤ 12) :
    toTag (periodenende .monat j n) + 28 ≤ toTag (erklaerungsfrist .monat j n) ∧
      toTag (erklaerungsfrist .monat j n) ≤ toTag (periodenende .monat j n) + 31 :=
  erklaerungsfrist_abstand_monatsende j n hj h1 h2

/-- **Abstand der Erklärungsfrist zum Ende des Kalendervierteljahres, für jedes Jahr ab 1600 und jedes Vierteljahr:** Die
    Frist (§ 25a Abs 3 Satz 1 und Satz 4) liegt 30 oder 31 Tage nach dem Ende des Vierteljahres (der Folgemonat ist April,
    Juli, Oktober oder Jänner, nie ein Februar); beide Grenzen werden erreicht (`Sonderregelungen.abstand_beispiele`). -/
theorem erklaerungsfrist_abstand_quartal (j n : Nat) (hj : 1600 ≤ j) (h1 : 1 ≤ n) (h2 : n ≤ 4) :
    toTag (periodenende .quartal j n) + 30 ≤ toTag (erklaerungsfrist .quartal j n) ∧
      toTag (erklaerungsfrist .quartal j n) ≤ toTag (periodenende .quartal j n) + 31 := by
  simp only [erklaerungsfrist, periodenende]
  obtain rfl | rfl | rfl | rfl : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by omega
  · show toTag (monatsletzter j 3) + 30 ≤ toTag (folgemonatsletzter j 3) ∧ toTag (folgemonatsletzter j 3) ≤ toTag (monatsletzter j 3) + 31
    rw [folgemonatsletzter_abstand j 3 hj (by omega) (by omega)]; simp [tageImMonat]
  · show toTag (monatsletzter j 6) + 30 ≤ toTag (folgemonatsletzter j 6) ∧ toTag (folgemonatsletzter j 6) ≤ toTag (monatsletzter j 6) + 31
    rw [folgemonatsletzter_abstand j 6 hj (by omega) (by omega)]; simp [tageImMonat]
  · show toTag (monatsletzter j 9) + 30 ≤ toTag (folgemonatsletzter j 9) ∧ toTag (folgemonatsletzter j 9) ≤ toTag (monatsletzter j 9) + 31
    rw [folgemonatsletzter_abstand j 9 hj (by omega) (by omega)]; simp [tageImMonat]
  · show toTag (monatsletzter j 12) + 30 ≤ toTag (folgemonatsletzter j 12) ∧ toTag (folgemonatsletzter j 12) ≤ toTag (monatsletzter j 12) + 31
    rw [folgemonatsletzter_abstand j 12 hj (by omega) (by omega)]; simp

/-- **Fälligkeit der Einfuhr-Steuer nach § 26a Abs 5 Satz 4, für jedes Jahr ab 1600 und jeden Monat:** Der 15. des Folgemonats liegt genau 15 Tage nach dem Monatsende (unabhängig von der Länge des Monats). -/
theorem faelligkeit26a_abstand (j m : Nat) (hj : 1600 ≤ j) (h1 : 1 ≤ m) (h2 : m ≤ 12) :
    toTag (faelligkeit26a j m) = toTag (monatsletzter j m) + 15 := by
  by_cases hm : m = 12
  · subst hm
    have hs := tageVorJahr_succ j hj
    have hd := tageVorMonat_dezember j
    simp only [faelligkeit26a, monatsletzter, toTag, ite_true]
    have e1 : tageVorMonat (j + 1) 1 = 0 := by simp [tageVorMonat]
    have e3 : tageImMonat j 12 = 31 := by simp [tageImMonat]
    simp only [e1, e3]
    cases h : schaltjahr j <;> simp [h] at hs hd <;> simp <;> omega
  · have hs := tageVorMonat_succ j m h1 (by omega)
    have hpos' := tageImMonat_pos j m (by omega) (by omega)
    simp only [faelligkeit26a, monatsletzter, toTag, hm, ite_false]
    omega

/-- **Meldefrist (zehnter Tag des Folgemonats), für jedes gültige Datum ab 1600:** Der Abstand vom Ereignis zur Frist ist die Länge des Monats des Ereignisses, vermindert um den Tag des Ereignisses, plus zehn (Gleichung ohne Subtraktion: `toTag frist + Tag = toTag Ereignis + Monatslänge + 10`). -/
theorem meldefrist_abstand (e : Datum) (hj : 1600 ≤ e.jahr) (he : e.gueltig = true) :
    toTag (meldefrist e) + e.tag = toTag e + tageImMonat e.jahr e.monat + 10 := by
  obtain ⟨j, m, t⟩ := e
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at he
  obtain ⟨⟨⟨a, b⟩, c⟩, d⟩ := he
  simp only at hj a b c d
  by_cases hm : m = 12
  · subst hm
    have hs := tageVorJahr_succ j hj
    have hd := tageVorMonat_dezember j
    simp only [meldefrist, zehnterFolgemonat, toTag, ite_true]
    have e1 : tageVorMonat (j + 1) 1 = 0 := by simp [tageVorMonat]
    have e3 : tageImMonat j 12 = 31 := by simp [tageImMonat]
    simp only [e1, e3]
    cases h : schaltjahr j <;> simp [h] at hs hd <;> simp <;> omega
  · have hs := tageVorMonat_succ j m a (by omega)
    simp only [meldefrist, zehnterFolgemonat, toTag, hm, ite_false]
    omega

/-- `Datum.lt` ist auf gültigen Daten ab 1600 die Ordnung der Tageszahlen (Hilfssatz; gleichlautend in `MSchG.SchutzfristenAllgemein.lt_iff_toTag`, hier nicht importiert). -/
theorem lt_iff_toTag_sonder (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (ha2 : 1600 ≤ a.jahr) (hb2 : 1600 ≤ b.jahr) : Datum.lt a b = true ↔ toTag a < toTag b :=
  ⟨Datum.toTag_lt a b ha hb ha2, Datum.lt_of_toTag_lt a b ha hb hb2⟩

/-- `Datum.le` ist auf gültigen Daten ab 1600 die Ordnung der Tageszahlen (Hilfssatz). -/
theorem le_iff_toTag_sonder (a b : Datum) (ha : a.gueltig = true) (hb : b.gueltig = true)
    (ha2 : 1600 ≤ a.jahr) (hb2 : 1600 ≤ b.jahr) : Datum.le a b = true ↔ toTag a ≤ toTag b := by
  constructor
  · intro h
    have h1 : Datum.lt b a = false := Datum.lt_eq_false_of_le b a h
    rcases Nat.lt_or_ge (toTag b) (toTag a) with hc | hc
    · have := (lt_iff_toTag_sonder b a hb ha hb2 ha2).2 hc
      rw [h1] at this
      exact absurd this (by decide)
    · exact hc
  · intro h
    cases hc : Datum.le a b with
    | true => rfl
    | false =>
      have h2 : Datum.lt b a = true := by
        simp only [Datum.le, Bool.or_eq_false_iff, Bool.and_eq_false_iff, decide_eq_false_iff_not,
          beq_eq_false_iff_ne] at hc
        simp only [Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq]
        omega
      have := (lt_iff_toTag_sonder b a hb ha hb2 ha2).1 h2
      omega

/-- Hilfssatz: Für jedes gültige Datum ab 2001 liegt der Vortag genau einen Tag davor, und die Tageszahl ist mindestens 366. -/
theorem toTag_vortag_sonder (w : Datum) (hw : w.gueltig = true) (hj : 2001 ≤ w.jahr) :
    toTag (vortag w) + 1 = toTag w ∧ 366 ≤ toTag w := by
  have hm := tageVorJahr_mono 2001 w.jahr (by omega) hj
  have h2001 : tageVorJahr 2001 = 146463 := by decide
  obtain ⟨j, m, t⟩ := w
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hw
  obtain ⟨⟨⟨a, b⟩, c⟩, d⟩ := hw
  simp only at hj a b c d hm
  refine ⟨?_, by simp only [toTag]; omega⟩
  by_cases h1 : 1 < t
  · simp only [vortag, h1, ite_true, toTag]; omega
  · by_cases h2 : 1 < m
    · have hs := tageVorMonat_succ j (m - 1) (by omega) (by omega)
      have hp := tageImMonat_pos j (m - 1) (by omega) (by omega)
      rw [show m - 1 + 1 = m by omega] at hs
      simp only [vortag, h1, h2, ite_true, ite_false, toTag]; omega
    · have hs := tageVorJahr_succ (j - 1) (by omega)
      have hd := tageVorMonat_dezember (j - 1)
      rw [show j - 1 + 1 = j by omega] at hs
      have e1 : m = 1 := by omega
      subst e1
      have : t = 1 := by omega
      subst this
      simp only [vortag, h1, ite_false, toTag]
      have e2 : tageVorMonat j 1 = 0 := by simp [tageVorMonat]
      rw [e2]
      cases h : schaltjahr (j - 1) <;> simp [h] at hs hd <;> simp [tageVorMonat, h] <;> omega

/-- **Die beiden Lesarten der Fünfzehn-Tage-Frist als Tageszahlen, für jedes gültige Datum ab 2001:** Lesart A (`Sonderregelungen.beendigungsfrist`) liegt 16 Tage vor dem Tag der Wirkung, Lesart B (`Sonderregelungen.beendigungsfristLesartB`) 15 Tage, also immer genau einen Tag auseinander (nicht nur am 1. 1. 2027 wie in `Sonderregelungen.lesarten_beendigung_ein_tag`). -/
theorem beendigungsfrist_abstand (w : Datum) (hw : w.gueltig = true) (hj : 2001 ≤ w.jahr) :
    toTag (beendigungsfrist w) + 16 = toTag w ∧ toTag (beendigungsfristLesartB w) + 15 = toTag w := by
  obtain ⟨h1, h2⟩ := toTag_vortag_sonder w hw hj
  simp only [beendigungsfrist, beendigungsfristLesartB, toTag_ofTag]
  omega

/-- **Wann die Beendigung nach Lesart A möglich ist (für jede Wirkung ab 2001 und jede Erklärung ab 1600):** genau dann, wenn die Wirkung auf den Beginn einer Periode fällt und die Erklärung mindestens 16 Tage vor dem Tag der Wirkung abgegeben wird (Lesart A: die vorangehende Periode läuft mit ihrem letzten Tag ab; § 25a Abs 8 Satz 2 und 3, § 25b Abs 6 Satz 2 und 3). -/
theorem beendigung_gdw (p : Periode) (w e : Datum) (hw : w.gueltig = true) (hj : 2001 ≤ w.jahr)
    (he : e.gueltig = true) (hej : 1600 ≤ e.jahr) :
    beendigungMoeglich p w e = true ↔ istPeriodenbeginn p w = true ∧ toTag e + 16 ≤ toTag w := by
  have ha := (beendigungsfrist_abstand w hw hj).1
  have hb := ofTag_spec (toTag (vortag w) - 15)
  have := le_iff_toTag_sonder e (beendigungsfrist w) he hb.1 hej hb.2.1
  simp only [beendigungsfrist, toTag_ofTag] at this ha
  have hv := toTag_vortag_sonder w hw hj
  simp only [beendigungMoeglich, beendigungsfrist, Bool.and_eq_true, this]
  constructor <;> rintro ⟨a, b⟩ <;> exact ⟨a, by omega⟩

/-- Lesart B der Fünfzehn-Tage-Frist als Entscheidung (Lesart: die vorangehende Periode ‚läuft ab‘ mit dem Beginn des Tages der Wirkung; `Sonderregelungen.beendigungsfristLesartB`). Die Lesart steht nicht im Gesetz, sie ist die zweite Möglichkeit neben `Sonderregelungen.beendigungMoeglich`. -/
def beendigungMoeglichB (p : Periode) (wirkung erklaerung : Datum) : Bool :=
  istPeriodenbeginn p wirkung && Datum.le erklaerung (beendigungsfristLesartB wirkung)

/-- Wann die Beendigung nach Lesart B möglich ist: wenn die Wirkung auf einen Periodenbeginn fällt und die Erklärung mindestens 15 Tage vor dem Tag der Wirkung abgegeben wird. -/
theorem beendigung_lesarten_gdw (p : Periode) (w e : Datum) (hw : w.gueltig = true) (hj : 2001 ≤ w.jahr)
    (he : e.gueltig = true) (hej : 1600 ≤ e.jahr) :
    beendigungMoeglichB p w e = true ↔ istPeriodenbeginn p w = true ∧ toTag e + 15 ≤ toTag w := by
  have ha := (beendigungsfrist_abstand w hw hj).2
  have hb := ofTag_spec (toTag w - 15)
  have := le_iff_toTag_sonder e (beendigungsfristLesartB w) he hb.1 hej hb.2.1
  simp only [beendigungsfristLesartB, toTag_ofTag] at this ha
  have hv := toTag_vortag_sonder w hw hj
  simp only [beendigungMoeglichB, beendigungsfristLesartB, Bool.and_eq_true, this]
  constructor <;> rintro ⟨a, b⟩ <;> exact ⟨a, by omega⟩

/-- **Wo die Lesarten auseinandergehen, für jede Wirkung und jede Erklärung:** Was nach Lesart A möglich ist, ist es auch nach Lesart B; nach Lesart B allein (und nicht nach A) ist die Beendigung genau dann möglich, wenn die Wirkung auf einen Periodenbeginn fällt und die Erklärung genau 15 Tage vor dem Tag der Wirkung abgegeben wird. Der Unterschied ist also genau ein Tag (`Sonderregelungen.lesarten_beendigung_ein_tag` zeigt ihn nur für den 1. 1. 2027). -/
theorem beendigung_lesarten_unterschied (p : Periode) (w e : Datum) (hw : w.gueltig = true) (hj : 2001 ≤ w.jahr)
    (he : e.gueltig = true) (hej : 1600 ≤ e.jahr) :
    (beendigungMoeglich p w e = true → beendigungMoeglichB p w e = true) ∧
    (beendigungMoeglichB p w e = true ∧ beendigungMoeglich p w e = false ↔
      istPeriodenbeginn p w = true ∧ toTag e + 15 = toTag w) := by
  have h1 := beendigung_gdw p w e hw hj he hej
  have h2 := beendigung_lesarten_gdw p w e hw hj he hej
  have h1' : beendigungMoeglich p w e = false ↔ ¬ (istPeriodenbeginn p w = true ∧ toTag e + 16 ≤ toTag w) := by
    rw [← h1]; simp
  constructor
  · intro h
    rw [h2]
    rw [h1] at h
    exact ⟨h.1, by omega⟩
  · constructor
    · rintro ⟨hB, hA⟩
      rw [h2] at hB
      rw [h1'] at hA
      obtain ⟨b1, b2⟩ := hB
      refine ⟨b1, ?_⟩
      rcases Nat.lt_or_ge (toTag e + 15) (toTag w) with hc | hc
      · exact absurd ⟨b1, by omega⟩ hA
      · omega
    · rintro ⟨a, b⟩
      refine ⟨by rw [h2]; exact ⟨a, by omega⟩, ?_⟩
      rw [h1']
      rintro ⟨_, c⟩
      omega

/-- Hilfssatz: Eine Frist von `m` Monaten ab einem gültigen Datum ab 1600 endet an einem gültigen Datum ab 1600. -/
theorem plusMonate_ok_sonder (b : Datum) (m : Nat) (hb : b.gueltig = true) (h2 : 1600 ≤ b.jahr) :
    (plusMonate b m).gueltig = true ∧ 1600 ≤ (plusMonate b m).jahr :=
  ⟨(plusMonate_klemmt b m hb).1, by simp only [plusMonate]; omega⟩

/-- Die Sperre (`Sonderregelungen.gesperrt`) gilt genau, solange die Tageszahl des Tages vor der Tageszahl des zweiten Jahrestags (`plusJahre _ 2`, Klemmregel) liegt (für gültige Daten ab 1600; ausgewiesen: Übersetzung von `Datum.lt` in Tageszahlen). 
    **Ohne Untergrenze:** `gesperrt` gibt auch für Tage vor der Wirksamkeit `true`, obwohl der Text ‚zwei Jahre ab Wirksamkeit‘ sagt; `sperre_laenge` betrachtet erst die Tage ab der Wirksamkeit. -/
theorem gesperrt_gdw (w h : Datum) (hw : w.gueltig = true) (hwj : 1600 ≤ w.jahr)
    (hh : h.gueltig = true) (hhj : 1600 ≤ h.jahr) :
    gesperrt w h = true ↔ toTag h < toTag (plusJahre w 2) := by
  obtain ⟨g, j⟩ := plusMonate_ok_sonder w 24 hw hwj
  exact lt_iff_toTag_sonder h _ hh g hhj j

/-- **Dauer der Sperre in Tagen, für jede Wirksamkeit ab 1600 und jeden Tag ab der Wirksamkeit:** Die Sperre von zwei Jahren (§ 25a Abs 10 Satz 1, § 25b Abs 8 Z 1 Satz 1) dauert 730 oder 731 Tage (Schranken aus `Datum.zwei_jahre_laenge`): Vor Ablauf von 730 Tagen ist der Unternehmer gesperrt, ab 731 Tagen nicht mehr; dazwischen hängt es vom Beginn ab (31. 1. 2026 ergibt 730, 1. 3. 2027 ergibt 731; welche Beginne welche Länge haben, ist nicht bewiesen). Annahme zum Ende der Sperre: Kopf von `Sonderregelungen.gesperrt`. -/
theorem sperre_laenge (w h : Datum) (hw : w.gueltig = true) (hwj : 1600 ≤ w.jahr)
    (hh : h.gueltig = true) (hhj : 1600 ≤ h.jahr) :
    (toTag w ≤ toTag h → toTag h < toTag w + 730 → gesperrt w h = true) ∧ (toTag w + 731 ≤ toTag h → gesperrt w h = false) := by
  have hz := zwei_jahre_laenge w hw hwj
  have hg := gesperrt_gdw w h hw hwj hh hhj
  have e : plusJahre w 2 = plusMonate w 24 := rfl
  rw [e] at hg
  constructor
  · intro h0 h1; rw [hg]; omega
  · intro h1
    cases hc : gesperrt w h with
    | false => rfl
    | true => have := hg.1 hc; omega

/-- **Der erste Tag der folgenden Periode, für jedes gültige Datum:** `Sonderregelungen.periodenbeginnNach` liefert ein gültiges Datum, das ein Periodenbeginn (Quartals- bzw. Monatserster) ist, nach dem Ausgangstag liegt und der früheste solche Beginn ist (kein Periodenbeginn liegt dazwischen). Darauf beruhen der Beginn der Sonderregelung (§ 25a Abs 2 Satz 1) und die Wirkung des Ausschlusses (§ 25a Abs 9 Schlussteil Satz 1, § 25b Abs 7 Z 1 Schlussteil Satz 1). -/
theorem periodenbeginnNach_eigenschaften (p : Periode) (d : Datum) (hd : d.gueltig = true) :
    (periodenbeginnNach p d).gueltig = true ∧ istPeriodenbeginn p (periodenbeginnNach p d) = true ∧
      Datum.lt d (periodenbeginnNach p d) = true ∧
      ∀ b : Datum, b.gueltig = true → istPeriodenbeginn p b = true → Datum.lt d b = true →
        Datum.le (periodenbeginnNach p d) b = true := by
  obtain ⟨j, m, t⟩ := d
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hd
  obtain ⟨⟨⟨a, b⟩, c⟩, e⟩ := hd
  have hp1 := tageImMonat_pos
  have hs : ∀ b : Datum, b.gueltig = true → b.tag ≤ 31 := fun b hb => tag_le_31 b hb
  cases p
  · -- Quartal
    refine ⟨?_, ?_, ?_, ?_⟩
    · simp only [periodenbeginnNach, gueltig, Bool.and_eq_true, decide_eq_true_eq]
      split
      · have := tageImMonat_pos (j + 1) 1 (by omega) (by omega)
        refine ⟨⟨⟨?_, ?_⟩, ?_⟩, ?_⟩ <;> dsimp only <;> omega
      · have := tageImMonat_pos j (3 * ((m - 1) / 3 + 1) + 1) (by omega) (by omega)
        refine ⟨⟨⟨?_, ?_⟩, ?_⟩, ?_⟩ <;> dsimp only <;> omega
    · simp only [periodenbeginnNach, istPeriodenbeginn]
      split <;> simp <;> omega
    · simp only [periodenbeginnNach, Datum.lt]
      split <;> simp <;> omega
    · intro b hb h1 h2
      have hb' := hb
      simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hb'
      simp only [istPeriodenbeginn, Bool.and_eq_true, beq_iff_eq] at h1
      simp only [Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h2
      simp only [periodenbeginnNach, Datum.le]
      split <;> simp <;> omega
  · refine ⟨?_, ?_, ?_, ?_⟩
    · simp only [periodenbeginnNach, gueltig, Bool.and_eq_true, decide_eq_true_eq]
      split
      · have := tageImMonat_pos (j + 1) 1 (by omega) (by omega)
        refine ⟨⟨⟨?_, ?_⟩, ?_⟩, ?_⟩ <;> dsimp only <;> omega
      · have := tageImMonat_pos j (m + 1) (by omega) (by omega)
        refine ⟨⟨⟨?_, ?_⟩, ?_⟩, ?_⟩ <;> dsimp only <;> omega
    · simp only [periodenbeginnNach, istPeriodenbeginn]
      split <;> simp
    · simp only [periodenbeginnNach, Datum.lt]
      split <;> simp <;> omega
    · intro b hb h1 h2
      have hb' := hb
      simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hb'
      simp only [istPeriodenbeginn, Bool.and_eq_true, beq_iff_eq] at h1
      simp only [Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h2
      simp only [periodenbeginnNach, Datum.le]
      split <;> simp <;> omega

/-- Hilfssatz: Zwei Jahre nach einem gültigen Datum sind dasselbe Datum zwei Jahre später, geklemmt auf das Monatsende. -/
theorem plusJahre_zwei (w : Datum) (hw : w.gueltig = true) :
    plusJahre w 2 = ⟨w.jahr + 2, w.monat, min w.tag (tageImMonat (w.jahr + 2) w.monat)⟩ := by
  obtain ⟨j, m, t⟩ := w
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hw
  obtain ⟨⟨⟨a, b⟩, c⟩, d⟩ := hw
  simp only [plusJahre, plusMonate, mk.injEq]
  refine ⟨by omega, by omega, ?_⟩
  rw [show j + (m - 1 + 12 * 2) / 12 = j + 2 by omega, show (m - 1 + 12 * 2) % 12 + 1 = m by omega]

/-- **Die Sperre des Vertreters gegen die des Unternehmers, für jede Wirksamkeit:** Die Sperre des Vertreters (`Sonderregelungen.vertreterGesperrtBis`, § 25b Abs 8 Z 2: bis zum Ende des Monats, zwei Jahre später; Lesart: das Ende ist der letzte gesperrte Tag) endet an einem gültigen Datum, das nicht vor dem zweiten Jahrestag (`plusJahre _ 2`) liegt, höchstens 30 Tage danach. Der zweite Jahrestag ist der erste freie Tag des Unternehmers (`Sonderregelungen.gesperrt`, Annahme: Ende am Tag davor); der Vertreter ist also an diesem Tag noch gesperrt und insgesamt 1 bis 31 Tage länger als der Unternehmer bei gleicher Wirksamkeit. Der Vergleich hängt an den Lesarten beider Enden. -/
theorem vertretersperre_eigenschaften (w : Datum) (hw : w.gueltig = true) :
    (vertreterGesperrtBis w).gueltig = true ∧ Datum.le (plusJahre w 2) (vertreterGesperrtBis w) = true ∧
      (1600 ≤ w.jahr → toTag (plusJahre w 2) ≤ toTag (vertreterGesperrtBis w) ∧
        toTag (vertreterGesperrtBis w) ≤ toTag (plusJahre w 2) + 30) := by
  have hz := plusJahre_zwei w hw
  have hw' := hw
  obtain ⟨j, m, t⟩ := w
  simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hw'
  obtain ⟨⟨⟨a, b⟩, c⟩, d⟩ := hw'
  simp only at hz a b c d
  have hp := tageImMonat_pos (j + 2) m a b
  have h28 := tageImMonat_28_31 (j + 2) m a b
  rw [hz]
  refine ⟨?_, ?_, ?_⟩
  · simp only [vertreterGesperrtBis, monatsletzter, gueltig, Bool.and_eq_true]
    refine ⟨⟨⟨decide_eq_true ?_, decide_eq_true ?_⟩, decide_eq_true ?_⟩, decide_eq_true ?_⟩ <;> omega
  · simp only [vertreterGesperrtBis, monatsletzter, Datum.le]
    simp
    exact decide_eq_true (by omega)
  · intro _
    simp only [vertreterGesperrtBis, monatsletzter, toTag]
    omega

/-- **Ein Ausschluss ohne Änderung des Ortes wirkt nie am Tag der Übermittlung, für jedes gültige Datum:** Die Wirkung liegt nach § 25a Abs 9 und § 25b Abs 7 Z 1 stets nach dem Tag der Übermittlung (am Quartals- bzw. Monatsersten; nur § 25b Abs 7 Z 1 lit d am Folgetag, Satz 3). Geht der Ausschluss auf eine im Text genannte Änderung des Ortes zurück (§ 25a Abs 9: Verlegung ins Gemeinschaftsgebiet oder Betriebsstätte dort; § 25b Abs 7 Z 1 nennt eigene Fälle), gilt der Tag der Änderung; das Modell lässt sie vorgehen, auch bei lit d, wo Satz 2 und Satz 3 kollidieren können (Lesart, Annahme: Satz 2 geht vor), und nimmt den Tag als Eingabe. Der dritte Teil (`some d`) ist ausgewiesen (Entfaltung der Definition). -/
theorem ausschluss_wirkt_spaeter (u : Datum) (hu : u.gueltig = true) :
    Datum.lt u (ausschlussWirkung25a u none) = true ∧
    Datum.lt u (ausschlussWirkung25b false u none) = true ∧
    Datum.lt u (ausschlussWirkung25b true u none) = true ∧
    (∀ d, ausschlussWirkung25a u (some d) = d ∧ ausschlussWirkung25b false u (some d) = d ∧
      ausschlussWirkung25b true u (some d) = d) := by
  refine ⟨?_, ?_, ?_, fun d => ⟨rfl, rfl, rfl⟩⟩
  · exact (periodenbeginnNach_eigenschaften .quartal u hu).2.2.1
  · exact (periodenbeginnNach_eigenschaften .monat u hu).2.2.1
  · have h1 : 1 ≤ tageImMonat u.jahr u.monat := by
      simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hu
      omega
    have h2 : u.tag ≤ tageImMonat u.jahr u.monat := by
      simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at hu
      omega
    simp only [ausschlussWirkung25b, ite_true]
    by_cases h3 : u.tag < tageImMonat u.jahr u.monat
    · simp [folgetag, h3, Datum.lt]
    · by_cases h4 : u.monat < 12
      · simp [folgetag, h3, h4, Datum.lt]
      · simp [folgetag, h3, h4, Datum.lt]

/-- **Meldefrist, für jedes gültige Datum ab 1600:** Die Frist (zehnter Tag des Folgemonats, § 25a Abs 11, § 25b Abs 9) liegt
    mindestens 10 und höchstens 40 Tage nach dem Ereignis: 10 Tage bei einem Ereignis am letzten Tag eines Monats, 40 Tage
    bei einem Ereignis am Ersten eines 31-tägigen Monats (`Sonderregelungen.meldefrist_abstand_beispiele`). -/
theorem meldefrist_laenge (e : Datum) (hj : 1600 ≤ e.jahr) (he : e.gueltig = true) :
    toTag e + 10 ≤ toTag (meldefrist e) ∧ toTag (meldefrist e) ≤ toTag e + 40 := by
  have h := meldefrist_abstand e hj he
  have h31 := tageImMonat_28_31 e.jahr e.monat (by simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at he; omega)
    (by simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at he; omega)
  have h1 : 1 ≤ e.tag ∧ e.tag ≤ tageImMonat e.jahr e.monat := by
    simp only [gueltig, Bool.and_eq_true, decide_eq_true_eq] at he; omega
  omega

/-- **Die Fälligkeit nach § 26a Abs 5 Satz 4 liegt vor der Erklärungsfrist nach § 25b Abs 3 Satz 1, für jedes Jahr ab 1600 und jeden
    Monat:** Der 15. des Folgemonats liegt 13 bis 16 Tage vor dem letzten Tag des Folgemonats (Vergleich der beiden Modellfristen für denselben
    Monat, keine Aussage des Gesetzes; die Fälligkeit der Steuer nach § 25b Abs 13 ist nicht verglichen). -/
theorem faelligkeit26a_frueher (j n : Nat) (hj : 1600 ≤ j) (h1 : 1 ≤ n) (h2 : n ≤ 12) :
    toTag (faelligkeit26a j n) + 13 ≤ toTag (erklaerungsfrist .monat j n) ∧
      toTag (erklaerungsfrist .monat j n) ≤ toTag (faelligkeit26a j n) + 16 := by
  have a := faelligkeit26a_abstand j n hj h1 h2
  have b := erklaerungsfrist_abstand_monat j n hj h1 h2
  have e : periodenende .monat j n = monatsletzter j n := rfl
  rw [e] at b
  omega

/-! ## Beispiele zu den Sätzen -/

/-- Befund: Die Grenzen von `Sonderregelungen.erklaerungsfrist_abstand_monat` und `Sonderregelungen.erklaerungsfrist_abstand_quartal`
    werden erreicht: Der Jänner 2026 (Frist am 28. 2.) ergibt 28 Tage, der Jänner 2028 (29. 2.) 29, der Mai 2026 (30. 6.) 30 und der April 2026
    (31. 5.) 31 Tage; beim Vierteljahr das erste Vierteljahr 2026 (Frist am 30. 4.) 30 Tage und das zweite (31. 7.) 31 Tage. -/
theorem abstand_beispiele :
    toTag (erklaerungsfrist .monat 2026 1) = toTag (periodenende .monat 2026 1) + 28 ∧
    toTag (erklaerungsfrist .monat 2028 1) = toTag (periodenende .monat 2028 1) + 29 ∧
    toTag (erklaerungsfrist .monat 2026 5) = toTag (periodenende .monat 2026 5) + 30 ∧
    toTag (erklaerungsfrist .monat 2026 4) = toTag (periodenende .monat 2026 4) + 31 ∧
    toTag (erklaerungsfrist .quartal 2026 1) = toTag (periodenende .quartal 2026 1) + 30 ∧
    toTag (erklaerungsfrist .quartal 2026 2) = toTag (periodenende .quartal 2026 2) + 31 := by
  decide +kernel

/-- Befund: Die Sätze von `Sonderregelungen.erklaerungsfrist_abstand_monat` und `Sonderregelungen.erklaerungsfrist_abstand_quartal`,
    angewandt auf den Februar 2026 und das vierte Vierteljahr 2026 (Frist am 31. 3. 2026 und am 31. 1. 2027). -/
theorem abstand_angewandt :
    toTag (periodenende .monat 2026 2) + 28 ≤ toTag (erklaerungsfrist .monat 2026 2) ∧
    toTag (periodenende .quartal 2026 4) + 30 ≤ toTag (erklaerungsfrist .quartal 2026 4) :=
  ⟨(erklaerungsfrist_abstand_monat 2026 2 (by decide) (by decide) (by decide)).1,
   (erklaerungsfrist_abstand_quartal 2026 4 (by decide) (by decide) (by decide)).1⟩

/-- Befund: Der 15. des Folgemonats liegt 15 Tage nach dem Monatsende, im Februar 2026 ebenso wie im Dezember 2026 und im Februar 2028
    (Schaltjahr). -/
theorem faelligkeit26a_abstand_beispiele :
    toTag (faelligkeit26a 2026 2) = toTag (monatsletzter 2026 2) + 15 ∧
    toTag (faelligkeit26a 2026 12) = toTag (monatsletzter 2026 12) + 15 ∧
    toTag (faelligkeit26a 2028 2) = toTag (monatsletzter 2028 2) + 15 ∧
    toTag (faelligkeit26a 2026 1) + 13 = toTag (erklaerungsfrist .monat 2026 1) ∧
    toTag (faelligkeit26a 2026 2) + 16 = toTag (erklaerungsfrist .monat 2026 2) := by
  decide +kernel

/-- Befund: Die Grenzen der Meldefrist: Ein Ereignis am 31. 1. 2026 muss bis zum 10. 2. gemeldet werden (10 Tage), eines am 1. 1. 2026 ebenfalls
    (40 Tage), eines am 1. 2. 2026 bis zum 10. 3. (37 Tage). Der Satz `Sonderregelungen.meldefrist_laenge` auf das erste Beispiel. -/
theorem meldefrist_abstand_beispiele :
    toTag (meldefrist ⟨2026, 1, 31⟩) = toTag ⟨2026, 1, 31⟩ + 10 ∧
    toTag (meldefrist ⟨2026, 1, 1⟩) = toTag ⟨2026, 1, 1⟩ + 40 ∧
    toTag (meldefrist ⟨2026, 2, 1⟩) = toTag ⟨2026, 2, 1⟩ + 37 ∧
    toTag ⟨2026, 1, 31⟩ + 10 ≤ toTag (meldefrist ⟨2026, 1, 31⟩) := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, ?_⟩
  exact (meldefrist_laenge ⟨2026, 1, 31⟩ (by decide) (by decide)).1

/-- Befund: Die Lesarten der Fünfzehn-Tage-Frist bei Wirkung am 1. 1. 2027 (Vierteljahr): Eine Erklärung am 16. 12. 2026 genügt nach beiden
    Lesarten, eine am 17. 12. nur nach Lesart B, eine am 18. 12. nach keiner. -/
theorem beendigung_lesarten_beispiele :
    beendigungMoeglich .quartal ⟨2027, 1, 1⟩ ⟨2026, 12, 16⟩ = true ∧ beendigungMoeglichB .quartal ⟨2027, 1, 1⟩ ⟨2026, 12, 16⟩ = true ∧
    beendigungMoeglich .quartal ⟨2027, 1, 1⟩ ⟨2026, 12, 17⟩ = false ∧ beendigungMoeglichB .quartal ⟨2027, 1, 1⟩ ⟨2026, 12, 17⟩ = true ∧
    beendigungMoeglich .quartal ⟨2027, 1, 1⟩ ⟨2026, 12, 18⟩ = false ∧ beendigungMoeglichB .quartal ⟨2027, 1, 1⟩ ⟨2026, 12, 18⟩ = false := by
  decide +kernel

/-- Befund: `Sonderregelungen.beendigung_lesarten_unterschied` auf eine andere Wirkung (1. 7. 2027, Vierteljahr): Die Erklärung am 16. 6. 2027 (genau
    15 Tage vorher) genügt nur nach Lesart B; `Sonderregelungen.beendigung_gdw` für die Erklärung am 15. 6. (16 Tage vorher), die nach
    beiden Lesarten genügt. -/
theorem beendigung_lesarten_angewandt :
    (beendigungMoeglichB .quartal ⟨2027, 7, 1⟩ ⟨2027, 6, 16⟩ = true ∧ beendigungMoeglich .quartal ⟨2027, 7, 1⟩ ⟨2027, 6, 16⟩ = false) ∧
    beendigungMoeglich .quartal ⟨2027, 7, 1⟩ ⟨2027, 6, 15⟩ = true := by
  refine ⟨(beendigung_lesarten_unterschied .quartal ⟨2027, 7, 1⟩ ⟨2027, 6, 16⟩ (by decide) (by decide) (by decide) (by decide)).2.2
    ⟨by decide, by decide +kernel⟩, ?_⟩
  exact (beendigung_gdw .quartal ⟨2027, 7, 1⟩ ⟨2027, 6, 15⟩ (by decide) (by decide) (by decide) (by decide)).2
    ⟨by decide, by decide +kernel⟩

/-- Befund: Die Sperre dauert bei Wirksamkeit am 31. 1. 2026 730 Tage (am 29. 1. 2028 noch gesperrt, am
    31. 1. 2028 nicht mehr) und bei Wirksamkeit am 1. 3. 2027 731 Tage (bis 28. 2. 2029). Die Sätze
    `Sonderregelungen.sperre_laenge` und `Sonderregelungen.gesperrt_gdw` auf das erste Beispiel. -/
theorem sperre_laenge_beispiele :
    gesperrt ⟨2026, 1, 31⟩ ⟨2028, 1, 29⟩ = true ∧ gesperrt ⟨2026, 1, 31⟩ ⟨2028, 1, 31⟩ = false ∧
    toTag (plusJahre ⟨2026, 1, 31⟩ 2) = toTag ⟨2026, 1, 31⟩ + 730 ∧
    gesperrt ⟨2027, 3, 1⟩ ⟨2029, 2, 28⟩ = true ∧ gesperrt ⟨2027, 3, 1⟩ ⟨2029, 3, 1⟩ = false ∧
    toTag (plusJahre ⟨2027, 3, 1⟩ 2) = toTag ⟨2027, 3, 1⟩ + 731 ∧
    gesperrt ⟨2026, 1, 31⟩ ⟨2027, 6, 1⟩ = true := by
  refine ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel, ?_⟩
  exact (sperre_laenge ⟨2026, 1, 31⟩ ⟨2027, 6, 1⟩ (by decide) (by decide) (by decide) (by decide)).1 (by decide +kernel) (by decide +kernel)

/-- Befund: Der erste Tag der folgenden Periode, wenn der Ausgangstag selbst ein Periodenbeginn ist: Der 1. 10. 2026 führt zum 1. 1. 2027
    (nicht zu sich selbst), der 1. 12. 2026 beim Monat zum 1. 1. 2027; der Satz `Sonderregelungen.periodenbeginnNach_eigenschaften`
    auf den 31. 12. 2026 (kein früherer Quartalsbeginn als der 1. 1. 2027). -/
theorem periodenbeginn_naechster_beispiele :
    periodenbeginnNach .quartal ⟨2026, 10, 1⟩ = ⟨2027, 1, 1⟩ ∧ periodenbeginnNach .monat ⟨2026, 12, 1⟩ = ⟨2027, 1, 1⟩ ∧
    periodenbeginnNach .quartal ⟨2026, 12, 31⟩ = ⟨2027, 1, 1⟩ ∧ periodenbeginnNach .quartal ⟨2026, 6, 30⟩ = ⟨2026, 7, 1⟩ ∧
    Datum.le (periodenbeginnNach .quartal ⟨2026, 12, 31⟩) ⟨2027, 4, 1⟩ = true := by
  refine ⟨by decide, by decide, by decide, by decide, ?_⟩
  exact (periodenbeginnNach_eigenschaften .quartal ⟨2026, 12, 31⟩ (by decide)).2.2.2 ⟨2027, 4, 1⟩ (by decide) (by decide) (by decide)

/-- Befund: Letzter gesperrter Tag des Vertreters gegen den zweiten Jahrestag (ersten freien Tag des Unternehmers) bei Wirksamkeit am 15. 11. 2026 (Vertreter bis 30. 11. 2028,
    Jahrestag 15. 11. 2028: 15 Tage danach), am 30. 11. 2026 (0 Tage: der Vertreter ist nur am Jahrestag noch gesperrt) und am 1. 1. 2026 (30 Tage, die obere Schranke). -/
theorem vertretersperre_beispiele :
    toTag (vertreterGesperrtBis ⟨2026, 11, 15⟩) = toTag (plusJahre ⟨2026, 11, 15⟩ 2) + 15 ∧
    toTag (vertreterGesperrtBis ⟨2026, 11, 30⟩) = toTag (plusJahre ⟨2026, 11, 30⟩ 2) ∧
    toTag (vertreterGesperrtBis ⟨2026, 1, 1⟩) = toTag (plusJahre ⟨2026, 1, 1⟩ 2) + 30 ∧
    gesperrt ⟨2026, 11, 15⟩ ⟨2028, 11, 15⟩ = false ∧ Datum.le ⟨2028, 11, 15⟩ (vertreterGesperrtBis ⟨2026, 11, 15⟩) = true := by
  decide +kernel

/-- Befund: Ein Ausschluss, der am 30. 11. 2026 übermittelt wird, wirkt nach § 25a Abs 9 ab dem 1. 1. 2027, nach § 25b Abs 7 Z 1 ab dem 1. 12.
    2026 und bei wiederholtem Verstoß ab dem 1. 12. 2026 (Folgetag). Der Satz `Sonderregelungen.ausschluss_wirkt_spaeter`
    auf den 31. 12. 2026. -/
theorem ausschluss_wirkung_spaeter_beispiele :
    ausschlussWirkung25a ⟨2026, 11, 30⟩ none = ⟨2027, 1, 1⟩ ∧ ausschlussWirkung25b false ⟨2026, 11, 30⟩ none = ⟨2026, 12, 1⟩ ∧
    ausschlussWirkung25b true ⟨2026, 11, 30⟩ none = ⟨2026, 12, 1⟩ ∧
    Datum.lt ⟨2026, 12, 31⟩ (ausschlussWirkung25b true ⟨2026, 12, 31⟩ none) = true := by
  refine ⟨by decide, by decide, by decide, ?_⟩
  exact (ausschluss_wirkt_spaeter ⟨2026, 12, 31⟩ (by decide)).2.2.1

end AustrianLawLean.UStG.Sonderregelungen
