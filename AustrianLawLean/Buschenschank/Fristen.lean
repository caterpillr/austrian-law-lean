import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Buschenschankgesetze: gemeinsame Bausteine für Fristen und Fassungsdaten

Gemeinsam für die Buschenschankgesetze von Burgenland, Kärnten, Niederösterreich, Steiermark und Wien. Enthält nur, was
in mehreren Gesetzen gleich gerechnet wird: eine Anmeldung „spätestens … vor Beginn“, die Untersagungsfrist einer Behörde
nach dem Einlangen der Anmeldung und die Beschränkung auf die modellierte Fassung. Die älteren Module
`BgldBuG.Ausschank` und `NOeBuG.Ausschank` rechnen ihre Anmeldefrist noch selbst in Tagen vor Beginn und lassen die
Frage des freien Tages nicht offen.

## Lesarten

* **Frist vor dem Beginn (offene Lesart).** Fällt der rechnerisch letzte Tag auf einen Samstag, Sonntag, Feiertag,
  Karfreitag oder 24. Dezember, sagt keines der Gesetze, ob die Anmeldung dann schon am vorangehenden Werktag erfolgt sein
  muss. Bis dorthin ist das Ergebnis „ja“, nach dem rechnerischen Tag „nein“, dazwischen „offen“.
* **Untersagungsfrist der Behörde (offene Lesart).** Gerechnet wird ab dem Einlangen (§ 32 AVG). Ob eine Frist der Behörde,
  deren Ende auf einen freien Tag fällt, nach § 33 Abs 2 AVG weiterläuft, lässt das Modell offen
  (`Fristende.rechtzeitigMitOderOhneVerschiebung` rechnet ebenso).
* **Vor 2000** rechnet der Kalender nicht; dort ist das Ergebnis „offen“.

## Geltungsbeginn

Die Bausteine haben keine eigene Fassung; jedes Gesetzesmodul gibt den Tag des Inkrafttretens der angewendeten Bestimmung
selbst mit (`abFassung`).

## Nicht modelliert

* Die Hemmung von Fristen nach dem COVID-19-Verwaltungsrechtlichen Begleitgesetz (22. März bis 30. April 2020).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Buschenschank

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Die Antwort `x` gilt nur, wenn der Stichtag nicht vor dem Inkrafttreten der modellierten Fassung liegt; sonst `none`. -/
def abFassung {α : Type} (inkraft stichtag : Datum) (x : α) : Option α :=
  if Datum.le inkraft stichtag then some x else none

/-- Anmeldung „spätestens `tage` Tage vor Beginn“: rückwaerts gerechnet, mit offener Lesart an freien Tagen.
    Vor dem Jahr 2000 `offen`. -/
def rueckwaertsRechtzeitig (beginn : Datum) (tage : Nat) (anmeldung : Datum) : Wertung :=
  if beginn.jahr < 2000 ∨ anmeldung.jahr < 2000 then .offen
  else
    let letzter := beginn.toTag - tage
    (Ende.aus (vorangehenderTagAvg (argKalender .offen) letzter) letzter).rechtzeitig anmeldung.toTag

/-- Darf am Tag `beginn` begonnen werden, weil die am `eingang` eingelangte Anmeldung innerhalb von `tage` Tagen nicht
    untersagt wurde? `ja`, wenn die Frist vor dem Beginn abgelaufen ist, auch wenn sie an einem freien Tag weiterläuft;
    `nein`, wenn sie am Beginntag noch offen ist; dazwischen `offen`. Vor dem Jahr 2000 `offen`. -/
def fristVorBeginnAbgelaufen (eingang : Datum) (tage : Nat) (beginn : Datum) : Wertung :=
  if eingang.jahr < 2000 ∨ beginn.jahr < 2000 then .offen
  else
    let rechnerisch := eingang.plusTage tage
    let verschoben := fristendeAvg33 rechnerisch
    if Datum.lt verschoben beginn then .ja
    else if Datum.le beginn rechnerisch then .nein
    else .offen

/-- Vor dem Inkrafttreten gibt es keine Antwort. -/
theorem abFassung_frueher {α : Type} (i s : Datum) (x : α) (h : Datum.le i s = false) : abFassung i s x = none := by
  simp [abFassung, h]

/-- Ab dem Inkrafttreten gilt die Antwort. -/
theorem abFassung_ab {α : Type} (i s : Datum) (x : α) (h : Datum.le i s = true) : abFassung i s x = some x := by
  simp [abFassung, h]

/-- Beispiel: Beginn Montag, 15. Juni 2026, 14 Tage: der rechnerisch letzte Tag ist Montag, der 1. Juni, ein Werktag. -/
example : rueckwaertsRechtzeitig ⟨2026, 6, 15⟩ 14 ⟨2026, 6, 1⟩ = .ja ∧
    rueckwaertsRechtzeitig ⟨2026, 6, 15⟩ 14 ⟨2026, 6, 2⟩ = .nein := by decide +kernel

/-- Beispiel (offene Lesart): Beginn Sonntag, 14. Juni 2026: der rechnerisch letzte Tag ist Sonntag, der 31. Mai; wer
    erst an diesem Sonntag anmeldet, dessen Rechtzeitigkeit ist offen, am Freitag davor ist sie gegeben. -/
example : rueckwaertsRechtzeitig ⟨2026, 6, 14⟩ 14 ⟨2026, 5, 29⟩ = .ja ∧
    rueckwaertsRechtzeitig ⟨2026, 6, 14⟩ 14 ⟨2026, 5, 31⟩ = .offen ∧
    rueckwaertsRechtzeitig ⟨2026, 6, 14⟩ 14 ⟨2026, 6, 1⟩ = .nein := by decide +kernel

/-- Beispiel (offene Lesart): Einlangen Sonntag, 7. Juni 2026, eine Woche: rechnerisches Ende Sonntag, 14. Juni,
    verschoben Montag, 15. Juni. Beginn am 14.: noch nicht abgelaufen; am 15.: offen; am 16.: abgelaufen. -/
example : fristVorBeginnAbgelaufen ⟨2026, 6, 7⟩ 7 ⟨2026, 6, 14⟩ = .nein ∧
    fristVorBeginnAbgelaufen ⟨2026, 6, 7⟩ 7 ⟨2026, 6, 15⟩ = .offen ∧
    fristVorBeginnAbgelaufen ⟨2026, 6, 7⟩ 7 ⟨2026, 6, 16⟩ = .ja := by decide +kernel

end AustrianLawLean.Buschenschank
