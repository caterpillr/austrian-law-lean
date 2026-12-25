import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.GemVBG.Frist

/-!
# Endtermin der Kündigungsfrist der Gemeinde-Vertragsbedienstetengesetze Salzburg und Steiermark

Keine Rechtsauskunft. Siehe README.

§ 117 Gem-VBG (Salzburg, LSB40026972) und § 36 Abs 2 GVBG (Steiermark, LST40027539) sagen gleich: „Die Kündigungsfrist hat,
wenn sie nach Wochen bemessen ist, mit dem Ablauf einer Kalenderwoche, wenn sie nach Monaten bemessen ist, mit dem Ablauf eines
Kalendermonats zu enden.“ (Steiermark: „Kalendermonates“.)

## Lesarten

Der letzte Tag des Dienstverhältnisses ist der erste Sonntag bzw. Monatsletzte, der nicht vor dem Tag des Zugangs plus der Frist
liegt (§ 902 Abs 2 ABGB analog). Eine Verschiebung wegen Wochenende oder Feiertag findet nicht statt: Das Ende des
Dienstverhältnisses ist keine Handlung.

## Befunde

Keine eigenen; die Sätze stehen in den Modulen der beiden Gesetze.

## Nicht modelliert

Die Zurechnung früherer Dienstzeiten zur Dauer (Eingabe in den Modulen der Gesetze).
-/

namespace AustrianLawLean.GemVBG

open AustrianLawLean.Grundlagen

/-- Sonntag der Kalenderwoche, in der `d` liegt (Montag bis Sonntag). -/
def wochenende (d : Datum) : Datum := Datum.plusTage d (6 - Datum.wochentag d)

/-- Letzter Tag des Monats von `d`. -/
def monatsende (d : Datum) : Datum := ⟨d.jahr, d.monat, Datum.tageImMonat d.jahr d.monat⟩

/-- Letzter Tag bei einer Kündigung, die am Tag `zugang` zugeht, mit der Frist `frist`. -/
def endterminDerFrist (zugang : Datum) : Frist → Datum
  | .wochen n => wochenende (Datum.plusTage zugang (7 * n))
  | .monate n => monatsende (Datum.plusMonate zugang n)

end AustrianLawLean.GemVBG
