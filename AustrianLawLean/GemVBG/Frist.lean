/-!
# Gemeinde-Vertragsbedienstetengesetze: Kündigungsfristen und Befristung als gemeinsamer Typ

Keine Rechtsauskunft. Siehe README.

Gemeinsame Typen für die Gemeinde-Vertragsbedienstetengesetze Salzburg (Gem-VBG 2001), Tirol (G-VBG 2012) und
Steiermark (GVBG 1962). Jedes Gesetz hat seine eigene Staffel und seine eigene Befristungsfunktion, abgeschrieben aus dem
jeweiligen Wortlaut. Das Modul `AustrianLawLean.GemVBG.Vergleich` prüft die Modelle gegeneinander.

Der Ordnungsschlüssel `schluessel` dient nur dazu, die Monotonie der Staffel zu formulieren. Er ist keine Dauer:
Wochenfristen bekommen die Wochenzahl als Schlüssel (hier 1 und 2), Monatsfristen 1000 plus die Monatszahl. Innerhalb einer Art
steigt der Schlüssel mit der Zahl; Wochenfristen unter 1000 Wochen liegen unter jeder Monatsfrist.
-/

namespace AustrianLawLean.GemVBG

/-- Kündigungsfrist: entweder in Wochen oder in Monaten. Die Endtermin-Regel (Ablauf einer Kalenderwoche bzw. einer Woche, Ablauf
eines Kalendermonats) steht im jeweiligen Gesetz und ist nicht Teil dieses Typs. -/
inductive Frist where
  | wochen (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

namespace Frist

/-- Ordnungsschlüssel für Monotonie: Wochenfristen nach der Wochenzahl, Monatsfristen 1000 plus Monatszahl. -/
def schluessel : Frist → Nat
  | .wochen n => n
  | .monate n => 1000 + n

end Frist

/-- Ausgang einer Verlängerung eines befristeten Dienstverhältnisses. Ein Ausgang für die Ausnahmen, die der Text nennt
(Karenzvertretung, Vertretung, Ausbildung), damit ein Fall dort nicht still als unzulässig erscheint. -/
inductive BefristungAusgang where
  /-- Die Verlängerung ist im Rahmen der Grundregel zulässig: Zahl und Gesamtdauer der Verlängerungen halten die Höchstgrenzen
  ein (Gesamtdauer: höchstens die Grenze, Resttage über die vollen Monate hinaus nur unter der Grenze). -/
  | zulaessig
  /-- Die Verlängerung hält die Grundregel nicht ein (Zahl oder Gesamtdauer). Die Rechtsfolge ‚gilt als unbefristet‘ knüpft der Text
  an die Fortsetzung über die Zeiträume hinaus; das Modell sagt hier nur, dass die Grundregel nicht eingehalten ist. -/
  | unzulaessig
  /-- Ein Ausnahmefall des Textes liegt vor; das Modell rechnet nicht weiter. -/
  | ausnahmeNichtModelliert
  deriving DecidableEq, Repr

/-- Höchstgrenze ‚darf N Monate nicht überschreiten‘ für eine Dauer in vollen Monaten, dazu die Eingabe, ob über die vollen Monate
hinaus noch mindestens ein Tag läuft (Resttage). Die Grenze ist eingehalten, wenn die Dauer unter der Grenze liegt oder genau auf
ihr, ohne Resttage. Genau N volle Monate plus Resttage überschreiten die Grenze, denn der Text sagt ‚nicht überschreiten‘ und
nicht ‚nicht erreichen‘; bloßes Abrunden auf volle Monate würde sie durchlassen. Das Ergebnis ist deshalb unzulässig und nicht
offen; offen bleibt nur, wie die Eingabe aus den Daten gebildet wird. -/
def hoechstdauerEingehalten (grenzeMonate dauerMonate : Nat) (resttage : Bool) : Bool :=
  decide (dauerMonate < grenzeMonate ∨ (dauerMonate = grenzeMonate ∧ resttage = false))

end AustrianLawLean.GemVBG
