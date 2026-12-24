import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.NO.Wirkungskreis
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Notare: Die Richter aus dem Notarenstand (§§ 171, 172 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 171 (`NOR40156019`), § 172 (`NOR40094868`)

Zitate:
* **§ 171 NO:**
  * § 171 Abs 1: „In Disziplinarangelegenheiten der Notare (Notariatskandidaten) wird die Hälfte der Mitgliederstellen bei den Disziplinarsenaten der Oberlandesgerichte und des Obersten Gerichtshofes durch Notare versehen.“
  * § 171 Abs 2 Satz 1: „Die Richter aus dem Notarenstande werden von den Notariatskammern aus dem Notariatskollegium für fünf Jahre gewählt.“
  * § 171 Abs 2 Satz 2: „Wählbar sind nur Notare, die nicht Mitglied der Notariatskammer sind oder in den letzten fünf Jahren waren, wenigstens seit zehn Jahren das Amt eines Notars ausüben und vom Amt des Notarenrichters nicht nach § 172 Abs. 3 ausgeschlossen sind.“
  * § 171 Abs 2 Satz 3: „Das Amt eines Notarenrichters beim Obersten Gerichtshof ist mit dem Amt eines Notarenrichters beim Oberlandesgericht unvereinbar.“
  * § 171 Abs 2 Satz 4: „Die Bestimmungen des § 132 NO. finden sinngemäß Anwendung.“
  * § 171 Abs 3: „Für den Disziplinarsenat des Oberlandesgerichtes wählt jede Notariatskammer vier, wenn aber das Notariatskollegium mehr als vierzig Mitglieder zählt, sechs und, wenn es mehr als hundert Mitglieder zählt, acht Notarenrichter.“
  * § 171 Abs 4: „Für die Disziplinarsenate des Obersten Gerichtshofes wählt jede Notariatskammer einen, wenn aber das Notariatskollegium mehr als hundert Mitglieder zählt, vier Notarenrichter.“
  * § 171 Abs 5: „Die Kammer hat die gewählten Notarenrichter dem Präsidium des Gerichtes, für das sie gewählt worden sind, und dem Bundesministerium für Justiz bekanntzugeben.“
* **§ 172 NO:**
  * § 172 Abs 1: „Der Beschlußfassung des Disziplinargerichtes über die Einstellung des Verfahrens oder über die Verweisung zur mündlichen Verhandlung sowie der mündlichen Verhandlung sind soweit als tunlich die Notarenrichter beizuziehen, die von der Kammer gewählt wurden, der der Beschuldigte angehört.“
  * § 172 Abs 2: „Wenn ein zu einer Sitzung oder Verhandlung geladener Notarenrichter ausbleibt, hat an seiner Stelle ein am Sitze des Disziplinargerichtes wohnhafter Notarenrichter einzutreten.“
  * § 172 Abs 3 Satz 1: „Ein Notarenrichter, gegen den ein Disziplinarverfahren wegen eines Disziplinarvergehens anhängig ist, darf bis zu dessen Beendigung sein Ehrenamt nicht ausüben.“
  * § 172 Abs 3 Satz 2: „Gleiches gilt, wenn gegen ihn ein Strafverfahren nach der StPO anhängig ist, das“
  * § 172 Abs 3 Z 1: „eine gerichtlich strafbare Handlung, die nur vorsätzlich begangen werden kann und mit mehr als einjähriger Freiheitsstrafe bedroht ist,“
  * § 172 Abs 3 Z 2: „eine mit Bereicherungsvorsatz begangene gerichtlich strafbare Handlung oder“
  * § 172 Abs 3 Z 3: „eine gerichtlich strafbare Handlung gegen die sexuelle Integrität und Selbstbestimmung zum Gegenstand hat.“
  * § 172 Abs 4 Satz 1: „Wird der Notarenrichter in einem Verfahren nach Abs. 3 schuldig erkannt, so erlischt mit dem Eintritt der Rechtskraft des Erkenntnisses sein Ehrenamt.“
  * § 172 Abs 4 Satz 2: „Die Wiederwahl ist erst nach dem Vollzug der Strafe zulässig.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: Justiz, Rechtssätze unter ‚NO §171‘ 1 Treffer (**RS0071095**, zu § 171 Abs 3 alter Fassung über Gebühren; hier nicht modelliert), ‚§172‘ 0;
Entscheidungstexte unter ‚Notarenrichter‘ 8 Treffer, darunter OGH 12 Ns 53/17s (29. 6. 2017): Ein Notarenrichter, der in derselben Sache im Auftrag der Notariatskammer als ‚Revisionsassistent‘ an der Kanzleirevision
mitgewirkt hatte, ist von der Entscheidung über die Berufung ausgeschlossen (§ 170 Abs 1 NO mit § 115 Abs 2 RStDG und § 43 Abs 1 Z 3 StPO).

Eine Entscheidung zur Wählbarkeit und zur Zahl der Notarenrichter wurde nicht gefunden.

## Spannungen

**Wortlautfragen:**
* § 171 Abs 2 Satz 2 verlangt, dass der Notar nicht Mitglied der Notariatskammer ist „oder in den letzten fünf Jahren“ war. Ob ein vor genau fünf Jahren Ausgeschiedener
  noch ‚in den letzten fünf Jahren‘ Mitglied war, sagt der Text nicht; das Modell verlangt, dass die fünf Jahre voll abgelaufen sind (`Notarenrichter.waehlbar171`).
* § 172 Abs 4 Satz 1 knüpft an einen Schuldspruch „in einem Verfahren nach Abs. 3“; das Modell liest darunter das Disziplinar- wie das Strafverfahren.

## Befunde

* **Zahl:** Beim Oberlandesgericht wählt jede Kammer vier Notarenrichter, ab 41 Kollegiumsmitgliedern sechs, ab 101 acht; beim Obersten Gerichtshof einen, ab 101 vier
  (`no_anzahl_171_beispiele`).
* **Ruhen:** Während eines Disziplinarverfahrens wegen eines Disziplinarvergehens oder eines der genannten Strafverfahren darf der Notarenrichter das Amt nicht ausüben
  (`no_ruhen_172_beispiele`).

## Annahmen

* Die Funktionen antworten ab der gelesenen Fassung (§ 171 ab 1. 1. 2014, § 172 ab 1. 1. 2008).

## Nicht modelliert

* @nicht-modelliert p171/abs2/satz4: § 132 NO sinngemäß (Ablehnung und Niederlegung); nicht Teil dieses Moduls.
* @nicht-modelliert p171/abs5: Bekanntgabe der Gewählten an Präsidium und Ministerium.
* @nicht-modelliert p172/abs1: Beiziehung der Notarenrichter „soweit als tunlich“; Ermessen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 171, 172 NO (Notarenrichter: Zahl, Wählbarkeit, Vertretung, Ruhen, Erlöschen) | `no_anzahl_171_beispiele`, `no_waehlbar_171_beispiele`, `no_ruhen_172_beispiele`

namespace AustrianLawLean.NO.Notarenrichter

open AustrianLawLean.Grundlagen
open AustrianLawLean.NO.Wirkungskreis (abFassung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-! ## Zahl und Besetzung: § 171 -/

/-- **§ 171 Abs 3:** Wie viele Notarenrichter jede Kammer für den Disziplinarsenat des Oberlandesgerichts wählt: vier, bei mehr als vierzig Mitgliedern sechs, bei mehr
    als hundert acht.
    * @key p171/abs3 -/
def anzahlOberlandesgericht171 (stichtag : Datum) (mitglieder : Nat) : Option Nat :=
  abFassung ⟨2014, 1, 1⟩ stichtag (if 100 < mitglieder then 8 else if 40 < mitglieder then 6 else 4)

/-- **§ 171 Abs 4:** Für die Senate des Obersten Gerichtshofs einen, bei mehr als hundert Mitgliedern vier.
    * @key p171/abs4 -/
def anzahlOgh171 (stichtag : Datum) (mitglieder : Nat) : Option Nat :=
  abFassung ⟨2014, 1, 1⟩ stichtag (if 100 < mitglieder then 4 else 1)

/-- Beispiele an den Schwellen. -/
theorem no_anzahl_171_beispiele :
    anzahlOberlandesgericht171 ⟨2026, 12, 24⟩ 40 = some 4 ∧
    anzahlOberlandesgericht171 ⟨2026, 12, 24⟩ 41 = some 6 ∧
    anzahlOberlandesgericht171 ⟨2026, 12, 24⟩ 100 = some 6 ∧
    anzahlOberlandesgericht171 ⟨2026, 12, 24⟩ 101 = some 8 ∧
    anzahlOgh171 ⟨2026, 12, 24⟩ 100 = some 1 ∧
    anzahlOgh171 ⟨2026, 12, 24⟩ 101 = some 4 ∧
    anzahlOgh171 ⟨2013, 12, 31⟩ 101 = none := by decide

/-- Ein Kandidat für das Amt des Notarenrichters. -/
structure Bewerber171 where
  /-- Gehört dem Notariatskollegium der wählenden Kammer an. -/
  imKollegium : Bool
  /-- Mitglied der Notariatskammer. -/
  mitgliedDerKammer : Bool
  /-- Ende der letzten Mitgliedschaft, falls früher Mitglied. -/
  ausgeschiedenAm : Option Datum
  /-- Beginn des Amts als Notar. -/
  notarSeit : Datum
  /-- Vom Amt des Notarenrichters nach § 172 Abs 3 ausgeschlossen. -/
  ausgeschlossen172 : Bool
  deriving DecidableEq, Repr

/-- **§ 171 Abs 2 Satz 1 und 2:** Wählbar: nicht Mitglied der Kammer und auch nicht in den letzten fünf Jahren, seit wenigstens zehn Jahren Notar, nicht nach § 172
    Abs 3 ausgeschlossen; gewählt wird aus dem Notariatskollegium.
    * @key p171/abs2/satz2 -/
def waehlbar171 (wahl : Datum) (b : Bewerber171) : Option Bool :=
  abFassung ⟨2014, 1, 1⟩ wahl
    (b.imKollegium && !b.mitgliedDerKammer && (match b.ausgeschiedenAm with | some a => Datum.le (a.plusJahre 5) wahl | none => true)
      && Datum.le (b.notarSeit.plusJahre 10) wahl && !b.ausgeschlossen172)

/-- **§ 171 Abs 2 Satz 1:** Die Wahl gilt für fünf Jahre; der Tag, an dem sie abläuft.
    * @key p171/abs2/satz1 -/
def wahlperiodeEnde171 (wahl : Datum) : Option Datum :=
  abFassung ⟨2014, 1, 1⟩ wahl (wahl.plusJahre 5)

/-- **§ 171 Abs 1:** Die Hälfte der Mitgliederstellen der Disziplinarsenate bei den Oberlandesgerichten und beim Obersten Gerichtshof sind Notare: Entspricht die
    Besetzung dem?
    * @key p171/abs1 -/
def notarenHaelfte171 (stichtag : Datum) (mitgliederstellen notare : Nat) : Option Bool :=
  abFassung ⟨2014, 1, 1⟩ stichtag (2 * notare == mitgliederstellen)

/-- **§ 171 Abs 2 Satz 3:** Das Amt beim Obersten Gerichtshof ist mit dem beim Oberlandesgericht unvereinbar.
    * @key p171/abs2/satz3 -/
def vereinbar171 (stichtag : Datum) (beimOgh beimOlg : Bool) : Option Bool :=
  abFassung ⟨2014, 1, 1⟩ stichtag (!(beimOgh && beimOlg))

/-- Beispiele zur Wählbarkeit an den Fristgrenzen. -/
theorem no_waehlbar_171_beispiele :
    waehlbar171 ⟨2026, 12, 24⟩ ⟨true, false, none, ⟨2016, 12, 24⟩, false⟩ = some true ∧
    waehlbar171 ⟨2026, 12, 24⟩ ⟨true, false, none, ⟨2016, 12, 25⟩, false⟩ = some false ∧
    waehlbar171 ⟨2026, 12, 24⟩ ⟨true, false, some ⟨2021, 12, 24⟩, ⟨2000, 1, 1⟩, false⟩ = some true ∧
    waehlbar171 ⟨2026, 12, 24⟩ ⟨true, false, some ⟨2021, 12, 25⟩, ⟨2000, 1, 1⟩, false⟩ = some false ∧
    waehlbar171 ⟨2026, 12, 24⟩ ⟨true, true, none, ⟨2000, 1, 1⟩, false⟩ = some false ∧
    waehlbar171 ⟨2026, 12, 24⟩ ⟨true, false, none, ⟨2000, 1, 1⟩, true⟩ = some false ∧
    waehlbar171 ⟨2026, 12, 24⟩ ⟨false, false, none, ⟨2000, 1, 1⟩, false⟩ = some false ∧
    wahlperiodeEnde171 ⟨2026, 12, 24⟩ = some ⟨2031, 12, 24⟩ ∧
    notarenHaelfte171 ⟨2026, 12, 24⟩ 4 2 = some true ∧
    notarenHaelfte171 ⟨2026, 12, 24⟩ 4 1 = some false ∧
    notarenHaelfte171 ⟨2026, 12, 24⟩ 5 2 = some false ∧
    vereinbar171 ⟨2026, 12, 24⟩ true true = some false ∧
    vereinbar171 ⟨2026, 12, 24⟩ true false = some true ∧
    waehlbar171 ⟨2013, 12, 31⟩ ⟨true, false, none, ⟨2000, 1, 1⟩, false⟩ = none := by decide

/-! ## Vertretung, Ruhen, Erlöschen: § 172 -/

/-- **§ 172 Abs 2:** Bleibt ein geladener Notarenrichter aus, tritt ein am Sitz des Gerichts wohnender ein.
    * @key p172/abs2 -/
def ersatz172 (stichtag : Datum) (geladenerAusgeblieben ersatzWohntAmSitz : Bool) : Option Ausgang :=
  abFassung ⟨2008, 1, 1⟩ stichtag (if geladenerAusgeblieben && ersatzWohntAmSitz then .besteht else .nichtGeregelt)

/-- Ein anhängiges Strafverfahren nach der StPO. -/
structure Strafverfahren172 where
  /-- Die Tat kann nur vorsätzlich begangen werden und ist mit mehr als einjähriger Freiheitsstrafe bedroht (Z 1). -/
  vorsatzUeberEinJahr : Bool
  /-- Mit Bereicherungsvorsatz begangene Tat (Z 2). -/
  bereicherungsvorsatz : Bool
  /-- Tat gegen die sexuelle Integrität und Selbstbestimmung (Z 3). -/
  sexuelleIntegritaet : Bool
  deriving DecidableEq, Repr

/-- **§ 172 Abs 3:** Ruht das Ehrenamt? Während eines Disziplinarverfahrens wegen eines Disziplinarvergehens oder eines Strafverfahrens nach Z 1 bis 3.
    * @key p172/abs3/satz1
    * @key p172/abs3/satz2
    * @key p172/abs3/z1
    * @key p172/abs3/z2
    * @key p172/abs3/z3 -/
def ruht172 (stichtag : Datum) (disziplinarverfahrenDisziplinarvergehen : Bool) (straf : Option Strafverfahren172) : Option Bool :=
  abFassung ⟨2008, 1, 1⟩ stichtag
    (disziplinarverfahrenDisziplinarvergehen || (match straf with
      | some s => s.vorsatzUeberEinJahr || s.bereicherungsvorsatz || s.sexuelleIntegritaet
      | none => false))

/-- **§ 172 Abs 4:** Mit Rechtskraft eines Schuldspruchs in einem solchen Verfahren erlischt das Ehrenamt; wiederwählbar erst nach Vollzug der Strafe.
    Gibt (erloschen, wiederwählbar).
    * @key p172/abs4/satz1
    * @key p172/abs4/satz2 -/
def folge172 (stichtag : Datum) (schuldigRechtskraeftig strafeVollzogen : Bool) : Option (Bool × Ausgang) :=
  abFassung ⟨2008, 1, 1⟩ stichtag
    (if schuldigRechtskraeftig then (true, if strafeVollzogen then .besteht else .ausgeschlossen) else (false, .nichtGeregelt))

/-- Beispiele zu Ruhen und Erlöschen. -/
theorem no_ruhen_172_beispiele :
    ruht172 ⟨2026, 12, 24⟩ true none = some true ∧
    ruht172 ⟨2026, 12, 24⟩ false (some ⟨true, false, false⟩) = some true ∧
    ruht172 ⟨2026, 12, 24⟩ false (some ⟨false, true, false⟩) = some true ∧
    ruht172 ⟨2026, 12, 24⟩ false (some ⟨false, false, true⟩) = some true ∧
    ruht172 ⟨2026, 12, 24⟩ false (some ⟨false, false, false⟩) = some false ∧
    folge172 ⟨2026, 12, 24⟩ true false = some (true, .ausgeschlossen) ∧
    folge172 ⟨2026, 12, 24⟩ true true = some (true, .besteht) ∧
    folge172 ⟨2026, 12, 24⟩ false true = some (false, .nichtGeregelt) ∧
    ersatz172 ⟨2026, 12, 24⟩ true true = some .besteht ∧
    ersatz172 ⟨2026, 12, 24⟩ true false = some .nichtGeregelt ∧
    ruht172 ⟨2007, 12, 31⟩ true none = none := by decide

/-! ## Stichtage und Randfälle -/

/-- Jede Funktion am ersten Tag ihrer Fassung und am Tag davor. -/
theorem no_p6_stichtage_notarenrichter :
    (anzahlOberlandesgericht171 ⟨2014, 1, 1⟩ 1).isSome = true ∧
    (anzahlOberlandesgericht171 ⟨2013, 12, 31⟩ 1).isNone = true ∧
    (anzahlOgh171 ⟨2014, 1, 1⟩ 1).isSome = true ∧
    (anzahlOgh171 ⟨2013, 12, 31⟩ 1).isNone = true ∧
    (waehlbar171 ⟨2014, 1, 1⟩ ⟨true, false, none, ⟨2000, 1, 1⟩, false⟩).isSome = true ∧
    (waehlbar171 ⟨2013, 12, 31⟩ ⟨true, false, none, ⟨2000, 1, 1⟩, false⟩).isNone = true ∧
    (wahlperiodeEnde171 ⟨2014, 1, 1⟩).isSome = true ∧
    (wahlperiodeEnde171 ⟨2013, 12, 31⟩).isNone = true ∧
    (notarenHaelfte171 ⟨2014, 1, 1⟩ 4 2).isSome = true ∧
    (notarenHaelfte171 ⟨2013, 12, 31⟩ 4 2).isNone = true ∧
    (vereinbar171 ⟨2014, 1, 1⟩ true true).isSome = true ∧
    (vereinbar171 ⟨2013, 12, 31⟩ true true).isNone = true ∧
    (ersatz172 ⟨2008, 1, 1⟩ true true).isSome = true ∧
    (ersatz172 ⟨2007, 12, 31⟩ true true).isNone = true ∧
    (ruht172 ⟨2008, 1, 1⟩ true none).isSome = true ∧
    (ruht172 ⟨2007, 12, 31⟩ true none).isNone = true ∧
    (folge172 ⟨2008, 1, 1⟩ true true).isSome = true ∧
    (folge172 ⟨2007, 12, 31⟩ true true).isNone = true := by decide

/-- Randfälle: Grenzen, Karfreitag bei offener Wertung und die übrigen Zweige. -/
theorem no_p6_raender_notarenrichter :
    ruht172 ⟨2026, 12, 24⟩ false none = some false := by decide

end AustrianLawLean.NO.Notarenrichter
