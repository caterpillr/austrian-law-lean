import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.Grundlagen.Fristende

/-!
# Fristen und Geltungsbeginn für die Sitzungsmodule der Gemeindeordnungen

Keine Rechtsauskunft. Siehe README.

Gemeinsame Bausteine der Module `AustrianLawLean/<Land>GO/Sitzung.lean`. Sie enthalten selbst keine Vorschrift.

## Geltungsbeginn

Jedes Sitzungsmodul nennt den Tag, ab dem die modellierte Fassung gilt, und übergibt ihn als `beginn`. Für einen früheren
Stichtag antworten die Funktionen mit `none`.

## Lesarten

* **Fristende an freien Tagen.** Die Gemeindeordnungen sagen für diese Fristen nicht, ob ein Ende an einem Samstag, Sonntag oder
  Feiertag auf den nächsten Werktag rückt. Das Modell rechnet beide Enden (ohne Verschiebung und nach § 33 Abs 2 AVG) und gibt
  dazwischen `offen`. Bei rückwärts gerechneten Fristen („spätestens … vor der Sitzung“) liegt das zweite Ende auf dem
  vorangehenden Werktag. Ausgenommen ist der Vorlauf der Einberufung in Burgenland und Steiermark: Er folgt ohne
  Verschiebung den Modulen `Gemeinderat.lean` dieser Länder (Lesart in den Modulköpfen).
* **Wochen und Tage.** Eine Woche zählt sieben Tage nach dem auslösenden Tag, ein Monat bis zum Tag mit derselben Zahl
  (`Datum.plusMonate`).
* Tage vor dem Jahr 2000 rechnet das Modell nicht (`offen`).
* Eine Handlung vor dem auslösenden Ereignis beurteilt das Modell nicht (`offen`).
-/

namespace AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende

/-- Die Antwort `x` nur, wenn der Stichtag nicht vor dem Beginn der modellierten Fassung liegt. -/
def seit {α : Type} (beginn stichtag : Datum) (x : α) : Option α :=
  if Datum.le beginn stichtag then some x else none

/-- Frist in Tagen nach einem Ereignis: rechtzeitig bis zum rechnerischen Ende, verspätet nach dem verschobenen Ende. -/
def binnenTagen (ereignis handlung : Datum) (n : Nat) : Wertung :=
  if ereignis.jahr < 2000 ∨ Datum.lt handlung ereignis then .offen else rechtzeitigMitOderOhneVerschiebung (ereignis.plusTage n) handlung

/-- Frist in Monaten nach einem Ereignis, sonst wie `binnenTagen`. -/
def binnenMonaten (ereignis handlung : Datum) (n : Nat) : Wertung :=
  if ereignis.jahr < 2000 ∨ Datum.lt handlung ereignis then .offen else rechtzeitigMitOderOhneVerschiebung (ereignis.plusMonate n) handlung

/-- „Spätestens `n` Tage vor dem Tag der Sitzung“: ja bis zum vorangehenden Werktag des rechnerischen Tages, nein nach dem
rechnerischen Tag, dazwischen offen. -/
def vorDemTagRueckwaerts (sitzung handlung : Datum) (n : Nat) : Wertung :=
  if sitzung.jahr < 2000 ∨ handlung.jahr < 2000 then .offen
  else
    let t := sitzung.toTag - n
    (Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) t).rechtzeitig handlung.toTag

/-- Beispiel: eine Woche nach Montag, dem 4. Jänner 2027, ist Montag, der 11. Jänner 2027. -/
example : binnenTagen ⟨2027, 1, 4⟩ ⟨2027, 1, 11⟩ 7 = .ja ∧ binnenTagen ⟨2027, 1, 4⟩ ⟨2027, 1, 12⟩ 7 = .nein := by
  decide +kernel

/-- Beispiel: endet die Woche an einem Sonntag (10. Jänner 2027), ist der folgende Montag offen. -/
example : binnenTagen ⟨2027, 1, 3⟩ ⟨2027, 1, 10⟩ 7 = .ja ∧ binnenTagen ⟨2027, 1, 3⟩ ⟨2027, 1, 11⟩ 7 = .offen ∧
    binnenTagen ⟨2027, 1, 3⟩ ⟨2027, 1, 12⟩ 7 = .nein := by decide +kernel

/-- Beispiel: eine Woche vor Montag, dem 18. Jänner 2027, ist Montag, der 11. Jänner 2027. -/
example : vorDemTagRueckwaerts ⟨2027, 1, 18⟩ ⟨2027, 1, 11⟩ 7 = .ja ∧ vorDemTagRueckwaerts ⟨2027, 1, 18⟩ ⟨2027, 1, 12⟩ 7 = .nein := by
  decide +kernel

end AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
