import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Ende einer Kündigungsfrist „mit dem Ablauf einer Woche“ oder „eines Kalendermonats“, und Fristen in Monaten

Keine Rechtsauskunft. Siehe README.

Gemeinsamer Baustein für die wortgleichen Bestimmungen § 62 Abs 1 NÖ LVBG, § 54 Abs 1 Oö. LVBG und § 67 Abs 1 Salzburger L-VBG.

## Lesarten

* **Monate.** Die Frist läuft voll: Sie ist `n` Monate ab dem Zugang lang (Jahrestag nach `Datum.plusMonate`, fehlt der Tag, der
  Monatsletzte) und endet mit dem Ende des Kalendermonats, in den dieser Tag fällt.
* **Wochen.** „mit dem Ablauf einer Woche“ lässt offen, ob die Woche ab dem Zugang oder die Kalenderwoche (Montag bis Sonntag)
  gemeint ist. Das Modell rechnet beide; fallen sie zusammen, steht der Tag fest, sonst `offen` zwischen den beiden Tagen.
* **Kein Verschieben.** Das Ende einer Kündigungsfrist ist ein Zeitablauf, an dem keine Handlung hängt; es bleibt auch an einem
  Sonn- oder Feiertag stehen (Gegenlesart: Verschiebung nach § 903 Satz 3 ABGB).
* **Klagefristen** („binnen“ n Monaten) rechnet `monatsfrist` mit der Voreinstellung des Zivilrechts (`Fristende.Regel.zivilrecht`)
  und den Feiertagen jedes Jahres; an ihnen hängt eine Handlung.

## Nicht modelliert

* Günstigere Vereinbarungen über Termin und Dauer.

-/

namespace AustrianLawLean.Grundlagen.Kuendigungstermin

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)

/-- Der letzte Tag des Kalendermonats von `d`. -/
def monatsende (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- Ende einer nach Monaten bemessenen Kündigungsfrist: Monatsende nach `n` vollen Monaten ab dem Zugang (Lesart, siehe Kopf). -/
def endeMonate (zugang : Datum) (n : Nat) : Datum := monatsende (zugang.plusMonate n)

/-- Ende einer nach Wochen bemessenen Kündigungsfrist: zwischen dem Ablauf von `n` Wochen ab dem Zugang und dem Sonntag der
Kalenderwoche, in die dieser Tag fällt (beide Lesarten). -/
def endeWochen (zugang : Datum) (n : Nat) : Ende :=
  let t := Datum.toTag zugang + 7 * n
  Ende.aus t (t + (6 - Datum.wochentag (Datum.ofTag t)))

/-- Sind mit Ablauf des Tages `ende` zehn Jahre seit `beginn` voll? Erfüllt mit Ablauf des Tages vor dem zehnten Jahrestag; fehlt der
Jahrestag (Beginn am 29. Februar), erst mit Ablauf des 28. Februar. -/
def zehnJahreVoll (beginn ende : Datum) : Bool :=
  let j := beginn.plusJahre 10
  Datum.le (if j.tag = beginn.tag then j.vortag else j) ende

/-- Beginn am 29. Februar 2016: am 27. Februar 2026 noch nicht voll, am 28. schon. Sonst am Vortag des Jahrestags. -/
theorem termin_zehnJahreVoll_grenzen :
    zehnJahreVoll ⟨2016, 2, 29⟩ ⟨2026, 2, 27⟩ = false ∧ zehnJahreVoll ⟨2016, 2, 29⟩ ⟨2026, 2, 28⟩ = true ∧
    zehnJahreVoll ⟨2017, 7, 1⟩ ⟨2027, 6, 29⟩ = false ∧ zehnJahreVoll ⟨2017, 7, 1⟩ ⟨2027, 6, 30⟩ = true := by decide

/-- Ende einer Klagefrist von `n` Monaten ab `beginn`, mit Verschiebung nach der Voreinstellung des Zivilrechts. -/
def monatsfrist (beginn : Datum) (n : Nat) : Ende :=
  Regel.zivilrecht.ende argKalender (Datum.toTag (beginn.plusMonate n))

/-- Wer am letzten Tag des Jänners kündigt, hat bei einem Monat Frist das Ende mit dem 28. Februar; am 1. Februar erst mit 31. März. -/
theorem termin_monatsende_grenzen :
    endeMonate ⟨2027, 1, 31⟩ 1 = ⟨2027, 2, 28⟩ ∧ endeMonate ⟨2027, 2, 1⟩ 1 = ⟨2027, 3, 31⟩ ∧
    endeMonate ⟨2027, 12, 31⟩ 1 = ⟨2028, 1, 31⟩ ∧ endeMonate ⟨2028, 1, 29⟩ 1 = ⟨2028, 2, 29⟩ := by decide

/-- Zugang an einem Sonntag: beide Wochenlesarten fallen zusammen. An einem Montag liegen sie sechs Tage auseinander. -/
theorem termin_wochen_beispiele :
    endeWochen ⟨2027, 3, 7⟩ 1 = .am (Datum.toTag ⟨2027, 3, 14⟩) ∧
    endeWochen ⟨2027, 3, 8⟩ 1 = .offen (Datum.toTag ⟨2027, 3, 15⟩) (Datum.toTag ⟨2027, 3, 21⟩) := by decide

/-- Eine Monatsfrist, die am Sonntag, dem 7. März 2027, endet, läuft erst am Montag ab. -/
theorem termin_monatsfrist_sonntag :
    monatsfrist ⟨2027, 2, 7⟩ 1 = .am (Datum.toTag ⟨2027, 3, 8⟩) := by decide +kernel

end AustrianLawLean.Grundlagen.Kuendigungstermin
