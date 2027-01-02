import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.SbgLWKWO.Wahlrecht

/-!
# Salzburger Landwirtschaftskammer-Wahlordnung 2024 (SbgLWKWO): Fristen nach Stichtag und Wahltag, Einsprüche, Ergänzung, Konstituierung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer `20001497`, geltend ab 17. September 2024 (§ 67 Abs 1; davor `none`).
Dokumentnummern: § 15 `LSB40028575`, § 16 `LSB40028576`, § 18 `LSB40028578`, § 24 `LSB40028584`, § 25 `LSB40028585`,
§ 51 `LSB40028611`, § 52 `LSB40028612`, § 54 `LSB40028614`, § 55 `LSB40028615`.

Zitate (wörtlich aus dem RIS):
* **§ 15 Abs 1** (`LSB40028575`): „Spätestens am 32. Tag nach dem Stichtag hat der Bürgermeister das Wählerverzeichnis … aufzulegen.“
* **§ 16 Abs 2 Satz 1** (`LSB40028576`): „Wenn das Verlangen spätestens am 15. Tag nach dem Stichtag gestellt wird, ist die Ausfertigung spätestens am ersten Tag der Auflage des Wählerverzeichnisses zu übermitteln …“
* **§ 18 Abs 1** (`LSB40028578`): „Über den Einspruch entscheidet die Ortswahlbehörde innerhalb von fünf Tagen nach Ablauf der Einspruchsfrist (§ 17 Abs 1).“
* **§ 18 Abs 2** (`LSB40028578`): „… innerhalb von drei Tagen von dem der Zustellung der Entscheidung nachfolgenden Tag an … eine Beschwerde … einbringen.“
* **§ 24 Satz 2** (`LSB40028584`): „… müssen jedoch spätestens am 24. Tag vor dem Wahltag bei der zuständigen Behörde einlangen.“
* **§ 25 Abs 1 Satz 1** (`LSB40028585`): „Die Wahlvorschläge sind von den Bezirkswahlbehörden spätestens am 23. Tag und von der Hauptwahlbehörde spätestens am 20. Tag vor dem Wahltag abzuschließen.“
* **§ 51 Abs 1** (`LSB40028611`): „… innerhalb einer Woche nach dem Tag der Kundmachung der Wahlergebnisse nach § 50 bei der Hauptwahlbehörde schriftlich Einspruch zu erheben.“
* **§ 52 Abs 1 Satz 1** (`LSB40028612`): „Spätestens vier Wochen nach der Wahl (Wahltag) wird die Vollversammlung der Landwirtschaftskammer … einberufen.“
* **§ 54 Abs 4 Satz 2** (`LSB40028614`): „Die Partei, die auf die Besetzung des Mandats einen Anspruch hat, kann jedoch binnen 14 Tagen nach Kenntnis des Mandatsverlustes oder der Verzichtserklärung einen anderen Ersatzgewählten … namhaft machen.“
* **§ 55 Abs 1 und 2** (`LSB40028615`): „Der Beginn und Lauf einer Frist wird durch Sonn- und gesetzliche Feiertage nicht behindert.“ „Fällt das Ende einer Frist auf einen Sonn- oder gesetzlichen Feiertag, so ist dieser als letzter Tag der Frist anzusehen.“

## Geltungsbeginn

Die Verordnung gilt seit 17. September 2024 (§ 67 Abs 1). Für Stichtage, Wahltage und Anker davor antworten die Funktionen mit `Option`-Ergebnis mit `none`
(`SbgLWKWO.Wahlrecht.geltend`, das auch Jahre vor 2000 ausschließt).

## Zählweise (Annahmen)

* Eine Frist „binnen N Tagen nach“ einem Ereignis (Zustellung, Kundmachung, Kenntnis) zählt den Tag des Ereignisses nicht mit:
  das Ende ist `Ereignis + N`. Das ist eine Lesart, wie § 32 Abs 1 AVG sie hat; der Text sagt dazu nichts.
* Eine Frist ‚spätestens am N. Tag vor dem Wahltag‘ endet am Tag `Wahltag − N`.
* Nach § 55 Abs 2 bleibt ein Fristende auf einem Sonntag oder Feiertag das Ende; es wird nicht auf einen Werktag verschoben.
  Die Funktionen verschieben deshalb nie. Ein Samstag ist im Text nicht als Ruhetag genannt und wird wie jeder Tag gezählt.
* Das Einsichtsende (§ 15 Abs 1: acht Werktage) ist eine Eingabe, weil der Begriff „Werktag“ im Text nicht erklärt ist.
  Am letzten Tag entscheidet die Eingabe `inEinsichtszeit`: Ob die Frist mit den Amtsstunden oder erst mit dem Kalendertag endet, sagt der Text nicht.
* Die Vergleiche rechnen vorwärts („Ende + N“, „Einlangen + N ≤ Wahltag“), weil das Ergebnis dasselbe ist wie „Einlangen ≤ Wahltag − N“
  und das Modell so keine Tage zurückzählt.

## Was nicht modelliert ist

§ 16 Abs 2 Satz 2 (Ausfertigung binnen einer Woche, nur als Zahl im Text), § 17 Abs 1 (die Einspruchsfrist selbst ist das Einsichtsende, Eingabe),
§ 18 Abs 3 (Entscheidung des Landesverwaltungsgerichts binnen vier Tagen: eine Frist des Gerichts, keine der Beteiligten),
§ 23 Abs 5 (Einspruch gegen Verfügungen der Bezirkswahlbehörde binnen drei Tagen und eine Woche bei der Hauptwahlbehörde: Fristen, aber
mit Zustellungsbezug, nicht gerechnet), § 26 Abs 2 (Briefwahlkarte: 3. Werktag vor dem Wahltag; „Werktag“ ist nicht erklärt),
§ 52 Abs 1 Satz 2 (Bezirksvollversammlung: sechs Wochen, gerechnet wie die Landeskammer, aber nicht gesondert formalisiert),
§ 54 Abs 2 (Verzicht, Wirksamkeit bis sechs Monate: eine Erklärung des Mitglieds, kein Fristensatz des Modells).
Der Frühjahr-2020-Vorbehalt (COVID-19-VwBG, 1. COVID-19-JuBG) ist hier ohne Wirkung: alle Anker liegen nach dem Inkrafttreten der
Verordnung am 17. September 2024.

## Rechtsprechung

Im RIS kein Rechtssatz zur Wahlordnung (Titelsuche ohne Treffer, Vwgh, Vfgh, Lvwg). Zur Kärntner Landwirtschaftskammer-Wahlordnung:
LVwG Kärnten 4. Oktober 2016, KLVwG-2091/4/2016 (ECLI:AT:LVWGKA:2016:KLVwG.2091.4.2016): Ein Berichtigungsantrag, der nach dem Ende der
kundgemachten Einsichtszeit einlangt, ist verspätet, auch wenn der Kalendertag noch läuft. Für Salzburg ist das nur eine **Analogie**;
siehe `einspruchInEinsicht`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 16, 18, 24, 25, 51, 52, 54 SbgLWKWO 2024 (Fristen, Einsprüche, Ergänzung, Konstituierung) | `sbg_lwk_fristen_auflage`, `sbg_lwk_fristen_ergaenzung`

namespace AustrianLawLean.SbgLWKWO.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.SbgLWKWO.Wahlrecht (geltend)

/-- § 15 Abs 1: die Auflage des Wählerverzeichnisses beginnt spätestens am 32. Tag nach dem Stichtag. `none` vor dem Inkrafttreten. -/
def auflageRechtzeitig (stichtag auflage : Datum) : Option Bool :=
  if !geltend stichtag then none else some (Datum.le auflage (stichtag.plusTage 32))

/-- § 16 Abs 2 Satz 1: ein Verlangen auf Ausfertigung bis zum 15. Tag nach dem Stichtag erhält die Ausfertigung spätestens am ersten Tag der Auflage. -/
def verlangenFruehzeitig (stichtag verlangen : Datum) : Option Bool :=
  if !geltend stichtag then none else some (Datum.le verlangen (stichtag.plusTage 15))

/-- § 17 Abs 1: ein Einspruch gegen das Wählerverzeichnis muss innerhalb der Einsichtsfrist einlangen. Das Einsichtsende ist eine
Eingabe (Dateikopf). Am letzten Tag kommt es auf `inEinsichtszeit` an: ob der Einspruch noch in der kundgemachten Einsichtszeit eingelangt
ist oder diese nicht zählt (Dateikopf, Rechtsprechung: nur Analogie). -/
def einspruchInEinsicht (einsichtsende einlangen : Datum) (inEinsichtszeit : Wertung) : Option Wertung :=
  if !geltend einsichtsende then none
  else some (if Datum.lt einlangen einsichtsende then .ja
    else if einlangen == einsichtsende then inEinsichtszeit else .nein)

/-- § 18 Abs 1: die Ortswahlbehörde entscheidet innerhalb von fünf Tagen nach Ablauf der Einspruchsfrist. -/
def entscheidungRechtzeitig (einspruchsfristEnde entscheidung : Datum) : Option Bool :=
  if !geltend einspruchsfristEnde then none else some (Datum.le entscheidung (einspruchsfristEnde.plusTage 5))

/-- § 18 Abs 2: eine Beschwerde an das Landesverwaltungsgericht binnen drei Tagen; der Tag nach der Zustellung ist der erste. -/
def beschwerdeRechtzeitig (zustellung einlangen : Datum) : Option Bool :=
  if !geltend zustellung then none else some (Datum.le einlangen (zustellung.plusTage 3))

/-- § 24 Satz 2: Ergänzungen und nachgebrachte Zustimmungserklärungen spätestens am 24. Tag vor dem Wahltag. -/
def ergaenzungRechtzeitig (wahltag einlangen : Datum) : Option Bool :=
  if !geltend wahltag then none else some (Datum.le (einlangen.plusTage 24) wahltag)

/-- § 25 Abs 1 Satz 1: abgeschlossen werden die Wahlvorschläge der Bezirkswahlbehörde am 23. Tag vor dem Wahltag. -/
def abschlussBezirkRechtzeitig (wahltag abschluss : Datum) : Option Bool :=
  if !geltend wahltag then none else some (Datum.le (abschluss.plusTage 23) wahltag)

/-- § 25 Abs 1 Satz 1: abgeschlossen werden die Wahlvorschläge der Hauptwahlbehörde am 20. Tag vor dem Wahltag. -/
def abschlussHauptRechtzeitig (wahltag abschluss : Datum) : Option Bool :=
  if !geltend wahltag then none else some (Datum.le (abschluss.plusTage 20) wahltag)

/-- § 51 Abs 1: ein Einspruch gegen die zahlenmäßigen Ermittlungen innerhalb einer Woche nach der Kundmachung (§ 50). -/
def einspruchErmittlungRechtzeitig (kundmachung einlangen : Datum) : Option Bool :=
  if !geltend kundmachung then none else some (Datum.le einlangen (kundmachung.plusTage 7))

/-- § 52 Abs 1 Satz 1: die konstituierende Sitzung der Landeskammer spätestens vier Wochen (28 Tage) nach dem Wahltag.
Lesart: das Datum `sitzung` ist der Tag der Sitzung. Der Text sagt „wird … einberufen“ und kann auch den Tag der Einberufung meinen;
diese Lesart ist offen und nicht entschieden. -/
def konstituierungRechtzeitig (wahltag sitzung : Datum) : Option Bool :=
  if !geltend wahltag then none else some (Datum.le sitzung (wahltag.plusTage 28))

/-- § 54 Abs 4 Satz 2: die Partei kann binnen 14 Tagen nach Kenntnis eines Mandatsverlustes einen anderen Ersatzgewählten namhaft machen. -/
def namhaftmachungRechtzeitig (kenntnis einlangen : Datum) : Option Bool :=
  if !geltend kenntnis then none else some (Datum.le einlangen (kenntnis.plusTage 14))

/-! ## Beispiele und Grenzen

Stichtag 1. März 2027 (Kundmachung davor, Zulässigkeit nach `SbgLWKWO.Wahlrecht.stichtagRechtens`). -/

-- Auflage: 32. Tag nach dem Stichtag (2. April 2027) ja, 3. April nein.
theorem sbg_lwk_fristen_auflage : auflageRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = some true := by decide +kernel
example : auflageRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 3⟩ = some false := by decide +kernel
-- Vor dem Inkrafttreten: `none`, nicht `false`.
example : auflageRechtzeitig ⟨2024, 9, 16⟩ ⟨2024, 10, 1⟩ = none := by decide +kernel

-- Verlangen: 15. Tag nach dem Stichtag (16. März 2027) ja, 17. März nein.
example : verlangenFruehzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some true := by decide +kernel
example : verlangenFruehzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 17⟩ = some false := by decide +kernel

/-- Einspruch gegen das Wählerverzeichnis, Ende der Einsicht am 2. April 2027: am Tag davor rechtzeitig, am Tag danach verspätet; am
letzten Tag entscheidet die Einsichtszeit. Vor dem Inkrafttreten `none`. -/
theorem sbg_lwk_einspruch_letzter_tag (w : Wertung) :
    einspruchInEinsicht ⟨2027, 4, 2⟩ ⟨2027, 4, 1⟩ w = some .ja ∧ einspruchInEinsicht ⟨2027, 4, 2⟩ ⟨2027, 4, 2⟩ w = some w ∧
      einspruchInEinsicht ⟨2027, 4, 2⟩ ⟨2027, 4, 3⟩ w = some .nein ∧ einspruchInEinsicht ⟨2024, 9, 16⟩ ⟨2024, 9, 16⟩ w = none := by
  cases w <;> decide +kernel

-- Entscheidung: fünf Tage nach dem Ende der Einspruchsfrist (7. April 2027).
example : entscheidungRechtzeitig ⟨2027, 4, 7⟩ ⟨2027, 4, 12⟩ = some true := by decide +kernel
example : entscheidungRechtzeitig ⟨2027, 4, 7⟩ ⟨2027, 4, 13⟩ = some false := by decide +kernel

-- Beschwerde: Zustellung am 10. April 2027, drei Tage: der 13. April ja, der 14. April nein.
example : beschwerdeRechtzeitig ⟨2027, 4, 10⟩ ⟨2027, 4, 13⟩ = some true := by decide +kernel
example : beschwerdeRechtzeitig ⟨2027, 4, 10⟩ ⟨2027, 4, 14⟩ = some false := by decide +kernel

-- Ergänzung: 24. Tag vor dem Wahltag 28. März 2027 ist der 4. März 2027; der 5. März nicht mehr.
theorem sbg_lwk_fristen_ergaenzung : ergaenzungRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 3, 4⟩ = some true := by decide +kernel
example : ergaenzungRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 3, 5⟩ = some false := by decide +kernel

-- Abschluss: Bezirk am 5. März (23. Tag), Hauptbehörde am 8. März (20. Tag).
example : abschlussBezirkRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 3, 5⟩ = some true := by decide +kernel
example : abschlussBezirkRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 3, 6⟩ = some false := by decide +kernel
example : abschlussHauptRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 3, 8⟩ = some true := by decide +kernel
example : abschlussHauptRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 3, 9⟩ = some false := by decide +kernel

-- Ermittlung: eine Woche nach der Kundmachung am 1. April 2027 (bis 8. April).
example : einspruchErmittlungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 4, 8⟩ = some true := by decide +kernel
example : einspruchErmittlungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 4, 9⟩ = some false := by decide +kernel

-- Konstituierung: 28 Tage nach dem Wahltag 28. März 2027 (25. April 2027).
example : konstituierungRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 4, 25⟩ = some true := by decide +kernel
example : konstituierungRechtzeitig ⟨2027, 3, 28⟩ ⟨2027, 4, 26⟩ = some false := by decide +kernel

-- Namhaftmachung: 14 Tage nach der Kenntnis am 1. April 2027 (bis 15. April).
example : namhaftmachungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 4, 15⟩ = some true := by decide +kernel
example : namhaftmachungRechtzeitig ⟨2027, 4, 1⟩ ⟨2027, 4, 16⟩ = some false := by decide +kernel

end AustrianLawLean.SbgLWKWO.Fristen
