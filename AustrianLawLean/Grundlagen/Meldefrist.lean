/-!
# Meldefristen: die Art, wie ein Gesetz sagt, bis wann zu melden ist

Ein kleiner Wortschatz für die Meldepflichten quer über Gesetze (Übersichtsseite „Was muss ich wem melden?“). Die Werte
stehen in den Modulen der Gesetze, die die jeweilige Pflicht tragen; dieses Modul rechnet keine Fristenden.

## Nicht modelliert

* Fristenende und Verschiebung an freien Tagen (dafür `Grundlagen.Fristende` und `AVG.Fristen`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Grundlagen

/-- Bis wann ist zu melden, wie der Wortlaut es sagt? -/
inductive Meldefrist where
  /-- „unverzüglich“ (auch „ohne Verzug“, „ohne unnötigen Aufschub“): keine Zahl. -/
  | unverzueglich
  /-- „binnen/innerhalb `n` Tagen“. -/
  | tage (n : Nat)
  /-- „binnen/innerhalb `n` Wochen“. -/
  | wochen (n : Nat)
  /-- „innerhalb `n` Monaten“. -/
  | monate (n : Nat)
  deriving DecidableEq, Repr

end AustrianLawLean.Grundlagen
