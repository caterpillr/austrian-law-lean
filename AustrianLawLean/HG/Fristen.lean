import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Hochschulgesetz 2005: Zulassungsfristen und Stichtage an der Pädagogischen Hochschule (§§ 51, 55, 63a HG)

Fassung: RIS, geltende Fassung vom 13. Dezember 2026, Hochschulgesetz 2005 (Gesetzesnummer `20004626`,
BGBl. I Nr. 30/2006). § 51 (`NOR40232429`, in Kraft seit 1. 10. 2021), § 55 (`NOR40270677`, seit 1. 9. 2025),
§ 63a (`NOR40261656`, seit 1. 5. 2024).

Zitate:
* **§ 51 Abs 1 Satz 3 und 4 HG:** „Die allgemeine Zulassungsfrist hat für das Wintersemester mindestens acht
  Wochen und für das Sommersemester mindestens vier Wochen zu betragen. Für Zulassungen zu Bachelorstudien endet
  die allgemeine Zulassungsfrist im Wintersemester am 5. September und im Sommersemester am 5. Februar.“
* **§ 51 Abs 3 HG:** „Die Zulassung zu einem Bachelorstudium darf in den folgenden Ausnahmefällen im
  Wintersemester bis längstens 31. Oktober und im Sommersemester bis längstens 31. März erfolgen: 1. Nichtbestehen
  eines Aufnahme- oder Zulassungsverfahrens oder der Studieneingangs- und Orientierungsphase in einem anderen
  Studium, sofern das Ergebnis für das Wintersemester erst nach dem 31. August, für das Sommersemester erst nach
  dem 31. Jänner vorliegt; 2. Erlangung der allgemeinen Universitätsreife für das Wintersemester erst nach dem 31.
  August, für das Sommersemester erst nach dem 31. Jänner; 3. nicht rechtzeitige Ausstellung einer
  Aufenthaltsberechtigung für Studierende gemäß § 64 des Niederlassungs- und Aufenthaltsgesetzes (NAG), BGBl. I
  Nr. 100/2005, sofern diese daran kein Verschulden trifft. Weitere Ausnahmefälle können vom Rektorat nach Anhörung
  des Hochschulkollegiums festgelegt werden.“
* **§ 55 Abs 1 Satz 3 und 4 HG:** „Die Frist zur Meldung der Fortsetzung hat für das Wintersemester mindestens
  acht Wochen und für das Sommersemester mindestens vier Wochen zu betragen. Die Frist für das Wintersemester
  endet am 31. Oktober und für das Sommersemester am 31. März.“
* **§ 63a Abs 2 Satz 1 HG:** „ECTS-Anrechnungspunkte für das Erreichen der Mindeststudienleistung können im
  Wintersemester bis zum 31. Oktober und im Sommersemester bis zum 31. März erbracht werden.“
* **§ 63a Abs 4 HG:** „Gemäß § 59 Abs. 1 Z 2a erlischt die Zulassung zum Studium mit 1. November oder 1. April,
  wenn der oder die Studierende die Mindeststudienleistungen gemäß Abs. 1 nicht erbracht hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (`ris.py judikatur`, 13. 12. 2026): „HG 2005 §51“, „HG 2005 §52“, „HG 2005 §56“, „HG 2005 §59“,
„HG §59“ und „Hochschulgesetz 2005 §59“ beim Verwaltungsgerichtshof, „HG §59“ beim Verfassungsgerichtshof:
jeweils 0 Treffer. Das Modell setzt nur den Wortlaut um.

## Befunde

* **Die Nachfrist ist genau acht Wochen lang (`nachfrist_winter_acht_wochen`):** Vom Ende der allgemeinen
  Zulassungsfrist (5. September) bis zum 31. Oktober sind es in jedem Jahr 56 Tage; die Nachfrist im Sommersemester
  (5. Februar bis 31. März) ist 54 oder 55 Tage lang (`nachfrist_sommer_tage`, je nach Schaltjahr).
* **Das Erlöschen folgt dem letzten Tag der Nachfrist unmittelbar (`erloeschen_folgetag_nachfrist`):** Die
  Zulassung erlischt am 1. November bzw. 1. April, also am Tag nach dem 31. Oktober bzw. 31. März.
* **Eine Meldefrist, die am 31. Oktober endet, muss spätestens am 6. September 2026 beginnen
  (`beispiel_letzter_beginn_winter`),** wenn man den ersten und den letzten Tag mitzählt (Lesart, siehe unten);
  die allgemeine Zulassungsfrist für Bachelorstudien (Ende 5. September) darf spätestens am 12. Juli beginnen.
* **Offen, wo das Gesetz offen lässt (`zulassungMoeglich`):** Nach der allgemeinen Zulassungsfrist und vor
  dem Ende der Nachfrist liegt nur dann ein benannter Ausnahmefall vor, wenn eine der drei Ziffern des Abs 3 erfüllt
  ist; sonst ist das Ergebnis „offen“, nicht „nein“, weil das Rektorat weitere Ausnahmefälle festlegen kann
  (`zulassungMoeglich_ohne_ausnahme_offen`). Erst nach dem Ende der Nachfrist samt Verschiebung auf den
  nächsten Werktag steht „nein“ (`nach_nachfrist_nein`); an einem freien Stichtag bleibt es bis dahin „offen“. Das gilt
  ohne abweichende Regelung des Rektorats für die allgemeine Zulassungsfrist nach § 51 Abs 2 (Annahme).

## Lesarten

* **Zählweise der Frist von „mindestens acht Wochen“:** Das Gesetz sagt nicht, ob der Tag des Fristbeginns
  mitzählt. Das Modell zählt den ersten und den letzten Tag der Frist mit (`fristLangGenug`: 56 bzw. 28 Tage
  einschließlich beider Endtage). Wer den Beginn nicht mitzählt, braucht einen Tag mehr.
* **Das Jahr der Stichtage:** Das Modell nimmt das Kalenderjahr als Parameter, in dem der Stichtag liegt (der
  5. September 2026 für das Wintersemester 2026/27, der 5. Februar 2027 für das Sommersemester 2027).

* **Stichtag an einem freien Tag:** Ob ein Stichtag, der auf Samstag, Sonntag oder Feiertag fällt, nach § 33 Abs 2 AVG
  (§ 25 Abs 1 HG ordnet für Verfahren der Organe das AVG an) auf den nächsten Werktag rückt, sagt das Gesetz nicht. Das Modell
  entscheidet es nicht (`bisStichtag`): bis zum Stichtag selbst `ja`, nach dem verschobenen Ende `nein`, dazwischen `offen`.

## Nicht modelliert

* Die abweichenden Fristen des § 51 Abs 2 (Hochschullehrgänge, Mobilitätsprogramme, besondere Verfahren) und die
  weiteren, vom Rektorat festgelegten Ausnahmefälle (Abs 3 letzter Satz): das Rektorat bestimmt sie.
* Die Zulassung zu Masterstudien (auch außerhalb der allgemeinen Zulassungsfrist, § 51 Abs 1 Satz 5).
* Beginn und Ende der Semester selbst (Begriffsbestimmung des Gesetzes im Abschnitt über das Studienjahr).
* Dass Rektorat und Hochschulkollegium die Fristen für jedes Semester festlegen (Verfahren).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 51, 55, 63a HG | `nachfrist_winter_acht_wochen`, `nachfrist_sommer_tage`, `erloeschen_folgetag_nachfrist`, `zulassungMoeglich_ohne_ausnahme_offen`, `nach_nachfrist_nein`

namespace AustrianLawLean.HG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Semesterart und Stichtage -/

/-- Wintersemester oder Sommersemester. -/
inductive Semesterart where
  | winter
  | sommer
  deriving DecidableEq, Repr

/-- § 51 Abs 1 Satz 4 HG: Ende der allgemeinen Zulassungsfrist für Bachelorstudien im Kalenderjahr `j`
    (5. September im Wintersemester, 5. Februar im Sommersemester). -/
def zulassungsfristEnde : Semesterart → Nat → Datum
  | .winter, j => ⟨j, 9, 5⟩
  | .sommer, j => ⟨j, 2, 5⟩

/-- § 51 Abs 3 Satz 1 HG, § 55 Abs 1 Satz 4 HG und § 63a Abs 2 Satz 1 HG: Ende der Nachfrist im
    Kalenderjahr `j` (31. Oktober im Wintersemester, 31. März im Sommersemester). Es ist derselbe Stichtag
    für die späte Zulassung (Ausnahmefälle), die Meldung der Fortsetzung des Studiums und das Erbringen der
    Mindeststudienleistung. -/
def nachfristEnde : Semesterart → Nat → Datum
  | .winter, j => ⟨j, 10, 31⟩
  | .sommer, j => ⟨j, 3, 31⟩

/-- § 51 Abs 3 Z 1 und Z 2 HG: Stichtag, nach dem das Ergebnis bzw. die Universitätsreife vorliegen muss
    (31. August im Wintersemester, 31. Jänner im Sommersemester). -/
def ausnahmeStichtag : Semesterart → Nat → Datum
  | .winter, j => ⟨j, 8, 31⟩
  | .sommer, j => ⟨j, 1, 31⟩

/-- § 63a Abs 4 HG: Tag, mit dem die Zulassung bei fehlender Mindeststudienleistung erlischt (1. November
    bzw. 1. April). -/
def erloeschenAm : Semesterart → Nat → Datum
  | .winter, j => ⟨j, 11, 1⟩
  | .sommer, j => ⟨j, 4, 1⟩

/-- § 51 Abs 1 Satz 3 und § 55 Abs 1 Satz 3 HG: Mindestlänge der Zulassungs- bzw. Meldefrist in Tagen
    (acht Wochen im Wintersemester, vier Wochen im Sommersemester). -/
def mindestlaengeTage : Semesterart → Nat
  | .winter => 56
  | .sommer => 28

/-- Ist die Frist vom Tag `beginn` bis zum Tag `ende` mindestens so lang, wie das Gesetz verlangt?
    Lesart: Der erste und der letzte Tag zählen mit (`toTag beginn + Länge ≤ toTag ende + 1`). -/
def fristLangGenug (s : Semesterart) (beginn ende : Datum) : Bool :=
  decide (Datum.toTag beginn + mindestlaengeTage s ≤ Datum.toTag ende + 1)

/-- Liegt der Tag `tag` innerhalb der Frist bis zum Stichtag `stichtag`? `ja` bis zum Stichtag; `offen` zwischen Stichtag und
    nächstem Werktag (Verschiebung nach § 33 Abs 2 AVG eine offene Lesart); `nein` danach. -/
def bisStichtag (stichtag tag : Datum) : Wertung :=
  if Datum.le tag stichtag then .ja
  else if Fristende.rechtzeitigMitOderOhneVerschiebung stichtag tag = .nein then .nein else .offen

/-- **Satz (ausgewiesen):** `ja` steht genau bis zum Stichtag selbst fest. -/
theorem bisStichtag_ja_gdw (s t : Datum) : bisStichtag s t = .ja ↔ Datum.le t s = true := by
  unfold bisStichtag
  cases Datum.le t s
  · simp only [Bool.false_eq_true, ↓reduceIte, iff_false]
    split <;> simp
  · simp

/-- Lesart ohne den Tag des Fristbeginns: Die Länge wird erst ab dem Tag nach `beginn` gezählt. -/
def fristLangGenugOhneBeginntag (s : Semesterart) (beginn ende : Datum) : Bool :=
  decide (Datum.toTag beginn + mindestlaengeTage s ≤ Datum.toTag ende)

/-! ## Sätze über die Stichtage -/

/-- **Satz:** Die allgemeine Zulassungsfrist für Bachelorstudien endet in jedem Jahr vor dem Ende der
    Nachfrist. -/
theorem zulassungsfrist_vor_nachfrist (s : Semesterart) (j : Nat) :
    Datum.lt (zulassungsfristEnde s j) (nachfristEnde s j) = true := by
  cases s <;> simp [zulassungsfristEnde, nachfristEnde, Datum.lt]

/-- **Befund:** Die Nachfrist im Wintersemester dauert in jedem Jahr genau 56 Tage, also acht Wochen, nach
    dem Ende der allgemeinen Zulassungsfrist (5. September bis 31. Oktober). -/
theorem nachfrist_winter_acht_wochen (j : Nat) :
    Datum.toTag (nachfristEnde .winter j) = Datum.toTag (zulassungsfristEnde .winter j) + 56 := by
  cases hs : Datum.schaltjahr j <;>
    simp [nachfristEnde, zulassungsfristEnde, Datum.toTag, Datum.tageVorMonat, hs]

/-- **Befund:** Die Nachfrist im Sommersemester (5. Februar bis 31. März) dauert 54 Tage, im Schaltjahr
    55 Tage. -/
theorem nachfrist_sommer_tage (j : Nat) :
    Datum.toTag (nachfristEnde .sommer j) =
      Datum.toTag (zulassungsfristEnde .sommer j) + (if Datum.schaltjahr j then 55 else 54) := by
  cases hs : Datum.schaltjahr j <;>
    simp [nachfristEnde, zulassungsfristEnde, Datum.toTag, Datum.tageVorMonat, hs]

/-- **Befund:** Die Zulassung erlischt (§ 63a Abs 4 HG) am Tag nach dem letzten Tag der Nachfrist
    (§ 63a Abs 2 HG). -/
theorem erloeschen_folgetag_nachfrist (s : Semesterart) (j : Nat) :
    erloeschenAm s j = Datum.folgetag (nachfristEnde s j) := by
  cases s <;> simp [erloeschenAm, nachfristEnde, Datum.folgetag, Datum.tageImMonat]

/-- **Satz (Allaussage):** Eine Frist, die `fristLangGenug` erfüllt, ist auch dann noch lang genug, wenn sie
    früher beginnt. -/
theorem fristLangGenug_frueher (s : Semesterart) (b b' e : Datum)
    (hb : Datum.toTag b' ≤ Datum.toTag b) (h : fristLangGenug s b e = true) :
    fristLangGenug s b' e = true := by
  simp only [fristLangGenug, decide_eq_true_eq] at *
  omega

/-- Beispiel: Die Meldefrist für das Wintersemester 2026/27 endet am 31. Oktober 2026 (ein Samstag). Mit beiden Endtagen
    gezählt darf sie spätestens am 6. September 2026 beginnen; ein Beginn am 7. September ist zu kurz. Nach der anderen
    Zählweise (ohne den Tag des Beginns) wäre schon der 6. September zu spät. -/
theorem beispiel_letzter_beginn_winter :
    fristLangGenug .winter ⟨2026, 9, 6⟩ (nachfristEnde .winter 2026) = true ∧
    fristLangGenug .winter ⟨2026, 9, 7⟩ (nachfristEnde .winter 2026) = false ∧
    fristLangGenugOhneBeginntag .winter ⟨2026, 9, 6⟩ (nachfristEnde .winter 2026) = false ∧
    fristLangGenugOhneBeginntag .winter ⟨2026, 9, 5⟩ (nachfristEnde .winter 2026) = true := by
  decide

/-- Beispiel: Die allgemeine Zulassungsfrist für das Wintersemester 2026/27 (Ende 5. September) darf spätestens
    am 12. Juli 2026 beginnen; die Frist im Sommersemester 2027 (Ende 5. Februar 2027) spätestens am 9. Jänner
    2027 (28 Tage einschließlich beider Endtage). -/
theorem beispiel_letzter_beginn_zulassung :
    fristLangGenug .winter ⟨2026, 7, 12⟩ (zulassungsfristEnde .winter 2026) = true ∧
    fristLangGenug .winter ⟨2026, 7, 13⟩ (zulassungsfristEnde .winter 2026) = false ∧
    fristLangGenug .sommer ⟨2027, 1, 9⟩ (zulassungsfristEnde .sommer 2027) = true ∧
    fristLangGenug .sommer ⟨2027, 1, 10⟩ (zulassungsfristEnde .sommer 2027) = false := by
  decide

/-! ## Späte Zulassung zum Bachelorstudium (§ 51 Abs 3) -/

/-- Die benannten Ausnahmefälle des § 51 Abs 3 Z 1 bis 3 HG, die eine Zulassung bis zum Ende der Nachfrist
    erlauben. -/
inductive Ausnahmegrund where
  /-- Z 1: Nichtbestehen eines Aufnahme- oder Zulassungsverfahrens (oder der Studieneingangs- und
      Orientierungsphase) in einem anderen Studium; der Tag, an dem das Ergebnis vorliegt. -/
  | nichtbestanden (ergebnisVorliegtAm : Datum)
  /-- Z 2: Erlangung der allgemeinen Universitätsreife erst an diesem Tag. -/
  | reifeErlangt (erlangtAm : Datum)
  /-- Z 3: nicht rechtzeitige Ausstellung einer Aufenthaltsberechtigung für Studierende (§ 64 NAG); ob die
      Person kein Verschulden trifft, ist eine Wertung (`ja` = Verschulden liegt vor). -/
  | aufenthaltsberechtigung (verschulden : Wertung)
  /-- Kein benannter Ausnahmefall. -/
  | keiner
  deriving DecidableEq, Repr

/-- Liegt der benannte Ausnahmefall vor? Z 1 und Z 2: Das Ergebnis bzw. die Reife liegt erst nach dem
    Stichtag (31. August bzw. 31. Jänner) vor; Z 3: kein Verschulden. `offen` heißt nur: Das Modell kennt
    keinen benannten Ausnahmefall oder die Verschuldensfrage ist offen; weitere Ausnahmefälle kann das
    Rektorat festlegen (§ 51 Abs 3 letzter Satz). -/
def Ausnahmegrund.liegtVor (s : Semesterart) (j : Nat) : Ausnahmegrund → Wertung
  | .nichtbestanden d => if Datum.lt (ausnahmeStichtag s j) d then .ja else .offen
  | .reifeErlangt d => if Datum.lt (ausnahmeStichtag s j) d then .ja else .offen
  | .aufenthaltsberechtigung v => if v = .nein then .ja else .offen
  | .keiner => .offen

/-- § 51 Abs 1 Satz 4 und Abs 3 HG: Darf die Zulassung zu einem Bachelorstudium am Tag `tag` erfolgen? Bis zum Ende der
    allgemeinen Zulassungsfrist `ja`; danach bis zum Ende der Nachfrist nur im benannten Ausnahmefall `ja`, sonst
    `offen` (das Rektorat kann weitere Ausnahmefälle festlegen); nach dem Ende der Nachfrist `nein`. Fällt ein Stichtag auf
    einen freien Tag, bleibt die Zeit bis zum nächsten Werktag `offen` (`bisStichtag`). Gemeint ist der Tag der Zulassung,
    nicht der Antragstellung; eine eigene Antragsfrist nennt Abs 3 nicht. Die erste Stufe rechnet mit der allgemeinen
    Zulassungsfrist, die nach § 51 Abs 1 auch die Frist für Anträge und Beiträge ist; wer rechtzeitig beantragt und erst
    danach zugelassen wird, erhält hier ohne Ausnahmefall nicht `ja`. -/
def zulassungMoeglich (s : Semesterart) (j : Nat) (tag : Datum) (g : Ausnahmegrund) : Wertung :=
  Wertung.oder (bisStichtag (zulassungsfristEnde s j) tag)
    (Wertung.und (bisStichtag (nachfristEnde s j) tag) (g.liegtVor s j))

/-- **Satz (ausgewiesen):** Ist der Tag nach beiden Stichtagen auch nach der großzügigeren Lesart vorbei, ist die
    Zulassung in keinem Ausnahmefall mehr möglich. -/
theorem nach_nachfrist_nein (s : Semesterart) (j : Nat) (tag : Datum) (g : Ausnahmegrund)
    (h1 : bisStichtag (zulassungsfristEnde s j) tag = .nein)
    (h2 : bisStichtag (nachfristEnde s j) tag = .nein) : zulassungMoeglich s j tag g = .nein := by
  simp [zulassungMoeglich, h1, h2, Wertung.und, Wertung.oder]

/-- **Satz:** Ohne benannten Ausnahmefall ist die Antwort zwischen allgemeiner Zulassungsfrist und Ende der
    Nachfrist „offen“, nie „nein“. -/
theorem zulassungMoeglich_ohne_ausnahme_offen (s : Semesterart) (j : Nat) (tag : Datum)
    (h1 : Datum.lt (zulassungsfristEnde s j) tag = true)
    (h2 : Datum.le tag (nachfristEnde s j) = true) :
    zulassungMoeglich s j tag .keiner = .offen := by
  have h3 : Datum.le tag (zulassungsfristEnde s j) = false := Datum.le_eq_false_of_lt _ _ h1
  have h4 : bisStichtag (nachfristEnde s j) tag = .ja := (bisStichtag_ja_gdw _ _).mpr h2
  have h5 : bisStichtag (zulassungsfristEnde s j) tag ≠ .ja := by
    rw [Ne, bisStichtag_ja_gdw, h3]; simp
  unfold zulassungMoeglich
  rw [h4]
  cases h : bisStichtag (zulassungsfristEnde s j) tag
  · exact absurd h h5
  · rfl
  · rfl

/-- Beispiele für jeden Ausgang (Wintersemester 2026/27): am 4. September 2026 `ja`; am 15. Oktober 2026
    mit einem Ergebnis, das erst am 4. September vorlag, `ja` (Z 1); mit einem Ergebnis vom 25. August (vor dem
    Stichtag) `offen`; ohne Ausnahmefall `offen`; am Sonntag 1. November 2026 (31. Oktober ist ein Samstag) im
    Ausnahmefall `offen`; am 3. November `nein`. -/
theorem beispiel_zulassungMoeglich :
    zulassungMoeglich .winter 2026 ⟨2026, 9, 4⟩ .keiner = .ja ∧
    zulassungMoeglich .winter 2026 ⟨2026, 10, 15⟩ (.nichtbestanden ⟨2026, 9, 4⟩) = .ja ∧
    zulassungMoeglich .winter 2026 ⟨2026, 10, 15⟩ (.nichtbestanden ⟨2026, 8, 25⟩) = .offen ∧
    zulassungMoeglich .winter 2026 ⟨2026, 10, 15⟩ (.aufenthaltsberechtigung .nein) = .ja ∧
    zulassungMoeglich .winter 2026 ⟨2026, 10, 15⟩ (.aufenthaltsberechtigung .ja) = .offen ∧
    zulassungMoeglich .winter 2026 ⟨2026, 10, 31⟩ .keiner = .offen ∧
    zulassungMoeglich .winter 2026 ⟨2026, 11, 1⟩ (.reifeErlangt ⟨2026, 9, 30⟩) = .offen ∧
    zulassungMoeglich .winter 2026 ⟨2026, 11, 3⟩ (.reifeErlangt ⟨2026, 9, 30⟩) = .nein := by
  decide +kernel

end AustrianLawLean.HG.Fristen
