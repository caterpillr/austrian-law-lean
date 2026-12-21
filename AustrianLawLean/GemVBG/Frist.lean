/-!
# Gemeinde-Vertragsbedienstetengesetze: Kündigungsfristen und Befristung als gemeinsamer Typ

Keine Rechtsauskunft. Siehe README.

Gemeinsame Typen für die Gemeinde-Vertragsbedienstetengesetze Salzburg (Gem-VBG 2001), Tirol (G-VBG 2012) und
Steiermark (GVBG 1962). Jedes Gesetz hat seine eigene Staffel und seine eigene Befristungsfunktion, abgeschrieben aus dem
jeweiligen Wortlaut. Das Modul `AustrianLawLean.GemVBG.Vergleich` prüft die Modelle gegeneinander.

Der Ordnungsschlüssel `schluessel` dient nur dazu, die Monotonie der Staffel zu formulieren. Er ist keine Dauer:
Wochenfristen bekommen die Schlüssel 1 und 2 (je nach Wochenzahl), Monatsfristen die Schlüssel ab 1001. Damit ist jede
Wochenfrist kürzer als jede Monatsfrist, und innerhalb einer Art steigt der Schlüssel mit der Zahl.
-/

namespace AustrianLawLean.GemVBG

/-- Kündigungsfrist: entweder in Wochen oder in Monaten. Die Endtermin-Regel (Ablauf einer Kalenderwoche bzw. einer Woche, Ablauf
eines Kalendermonats) steht im jeweiligen Gesetz und ist nicht Teil dieses Typs. -/
inductive Frist where
  | wochen (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

namespace Frist

/-- Ordnungsschlüssel für Monotonie: Wochenfristen 1 bis 2 (nach der Zahl), Monatsfristen ab 1001 (nach der Zahl). -/
def schluessel : Frist → Nat
  | .wochen n => n
  | .monate n => 1000 + n

end Frist

/-- Ausgang einer Verlängerung eines befristeten Dienstverhältnisses. Ein Ausgang für die Ausnahmen, die der Text nennt
(Karenzvertretung, Vertretung, Ausbildung), damit ein Fall dort nicht still als `unzulässig` erscheint. -/
inductive BefristungAusgang where
  /-- Die Verlängerung ist im Rahmen der Grundregel zulässig. -/
  | zulaessig
  /-- Die Verlängerung überschreitet die Grundregel: das Dienstverhältnis gilt als unbefristet. -/
  | unzulaessig
  /-- Ein Ausnahmefall des Textes liegt vor; das Modell rechnet nicht weiter. -/
  | ausnahmeNichtModelliert
  deriving DecidableEq, Repr

end AustrianLawLean.GemVBG
