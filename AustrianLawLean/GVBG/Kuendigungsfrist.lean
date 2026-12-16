/-!
# Kündigungsfristen der Gemeinde-Vertragsbediensteten (Tirol, Salzburg, Steiermark)

Die Tabelle der Kündigungsfrist steht in allen drei Landesgesetzen wortgleich (bis auf die Ausschreibung der Zahlen):

* **Steiermark, § 36 Abs 1** (Gemeinde-Vertragsbedienstetengesetz 1962, Gesetzesnummer 20001642, Dokument `LST40027539`):
  „Die Kündigungsfrist beträgt für beide Teile nach einer Dauer des Dienstverhältnisses von weniger als 6 Monaten 1 Woche,
  6 Monaten 2 Wochen, 1 Jahr 1 Monat, 2 Jahren 2 Monate, 5 Jahren 3 Monate, 10 Jahren 4 Monate, 15 Jahren 5 Monate.“
* **Salzburg, § 117** (Gemeinde-Vertragsbedienstetengesetz 2001, Gesetzesnummer 20000153, Dokument `LSB40026972`):
  „Die Kündigungsfrist beträgt für beide Teile nach einer Dauer des Dienstverhältnisses von weniger als 6 Monaten 1 Woche,
  6 Monaten 2 Wochen, 1 Jahr 1 Monat, 2 Jahren 2 Monate, 5 Jahren 3 Monate, 10 Jahren 4 Monate, 15 Jahren 5 Monate.“
* **Tirol, § 95 Abs 1** (Gemeinde-Vertragsbedienstetengesetz 2012, Gesetzesnummer 20000488, Dokument `LTI40032282`):
  „Die Kündigungsfrist beträgt für beide Vertragsteile nach einer Dauer des Dienstverhältnisses von weniger als sechs
  Monaten eine Woche, sechs Monaten zwei Wochen, einem Jahr einen Monat, zwei Jahren zwei Monate, fünf Jahren drei Monate,
  zehn Jahren vier Monate, fünfzehn Jahren fünf Monate.“

Alle Zitate stammen aus dem RIS-Abruf vom 16. Dezember 2026 (Fassung dieses Tages), CC BY 4.0.

## Lesarten

* **Dauer in vollen Monaten** (wie in den Kopfkommentaren der Gesetzesmodule): ein angefangener Monat zählt nicht mit.
* **„ab“-Stufen:** „6 Monaten 2 Wochen“ heißt „ab 6 Monaten“, ebenso die übrigen Stufen. Das Gesetz sagt es so nicht
  ausdrücklich; die Tabelle ist nur mit dieser Lesart eine Stufenfolge.
* **Die Frist wirkt für beide Teile** (Dienstgeber und Vertragsbedienstete), wie es alle drei Gesetze sagen.
* **Ende der Frist** (Kalenderwoche bzw. Kalendermonat, Steiermark § 36 Abs 2 und Salzburg § 117 bzw. Tirol § 95 Abs 2)
  wird hier nicht berechnet. Zählt die Frist nach Monaten, endet sie erst mit dem Kalendermonat; das ist im Modell nicht
  abgebildet.

## Rechtsprechung

Abfrage im RIS am 16. 12. 2026 zu den Gemeinde-Vertragsbedienstetengesetzen (Justiz, Vwgh, Lvwg, siehe `GVBG.Befristung`): keine Treffer zur Kündigungsfrist. Das Modell setzt nur den Wortlaut um.

## Befunde

* **`kuendigungsfrist_monoton`:** Eine längere Dienstzeit verkürzt die Frist nie (in der Ordnung „Wochen vor Monaten“,
  schwach: die Frist bleibt zwischen zwei Stufen gleich und steigt nur an den Stufenwechseln).
* **`kuendigungsfrist_grenzen`:** Die Stufenwechsel liegen genau an den Grenzen: 5 und 6 Monate, 11 und 12 Monate,
  23 und 24 Monate, 59 und 60 Monate, 119 und 120 Monate, 179 und 180 Monate.

## Nicht modelliert

* Die Berechnung des Fristendes mit Kalenderwoche oder Kalendermonat (siehe oben), und die Berechnung der Dauer selbst:
  die Anrechnung früherer Dienstzeiten nach Tirol § 95 Abs 2 (in Verbindung mit § 70 Abs 9) und Salzburg § 117 (in
  Verbindung mit § 113 Abs 10). Die Dauer kommt hier als Eingabe.
* Die Freigabe von acht Stunden wöchentlich zur Stellensuche während der Frist (Steiermark § 36 Abs 3) und der
  Sonderurlaub für die Arbeitssuche (Salzburg § 118): kein Frist-Rechnen, sondern eine Pflicht des Dienstgebers.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GVBG.Kuendigungsfrist

/-- Kündigungsfrist nach der Tabelle der drei Landesgesetze: Wochen oder Monate. -/
inductive Frist where
  | wochen (n : Nat)
  | monate (n : Nat)
  deriving DecidableEq, Repr

/-- Die Tabelle, Stufen nach der Dauer des Dienstverhältnisses in vollen Monaten (Lesart, siehe Kopf):
weniger als 6 Monate 1 Woche, ab 6 Monaten 2 Wochen, ab 1 Jahr 1 Monat, ab 2 Jahren 2 Monate,
ab 5 Jahren 3 Monate, ab 10 Jahren 4 Monate, ab 15 Jahren 5 Monate. -/
def kuendigungsfrist (monate : Nat) : Frist :=
  if monate < 6 then .wochen 1
  else if monate < 12 then .wochen 2
  else if monate < 24 then .monate 1
  else if monate < 60 then .monate 2
  else if monate < 120 then .monate 3
  else if monate < 180 then .monate 4
  else .monate 5

/-- Rangfolge der Fristen: jede Wochenfrist ist kürzer als jede Monatsfrist; innerhalb einer Einheit zählt die Zahl. -/
def Frist.rang : Frist → Nat
  | .wochen n => n
  | .monate n => 10 + n

/-- Die Frist wird nicht kürzer, wenn das Dienstverhältnis länger gedauert hat (schwache Monotonie: gleich bleibt sie
zwischen den Stufen, nur steigen kann sie an den Stufenwechseln). -/
theorem kuendigungsfrist_monoton {a b : Nat} (h : a ≤ b) :
    (kuendigungsfrist a).rang ≤ (kuendigungsfrist b).rang := by
  unfold kuendigungsfrist
  simp only [apply_ite Frist.rang]
  repeat' split
  all_goals (simp only [Frist.rang]; omega)

/-- Beispiel: Bei 6 Monaten Dienstzeit beträgt die Frist zwei Wochen, bei 24 Monaten zwei Monate. -/
example : kuendigungsfrist 6 = .wochen 2 ∧ kuendigungsfrist 24 = .monate 2 := by decide

/-- Die Stufenwechsel der Tabelle: der letzte Monat der alten Stufe und der erste der neuen. -/
theorem kuendigungsfrist_grenzen :
    kuendigungsfrist 5 = .wochen 1 ∧ kuendigungsfrist 6 = .wochen 2 ∧
    kuendigungsfrist 11 = .wochen 2 ∧ kuendigungsfrist 12 = .monate 1 ∧
    kuendigungsfrist 23 = .monate 1 ∧ kuendigungsfrist 24 = .monate 2 ∧
    kuendigungsfrist 59 = .monate 2 ∧ kuendigungsfrist 60 = .monate 3 ∧
    kuendigungsfrist 119 = .monate 3 ∧ kuendigungsfrist 120 = .monate 4 ∧
    kuendigungsfrist 179 = .monate 4 ∧ kuendigungsfrist 180 = .monate 5 := by
  decide

end AustrianLawLean.GVBG.Kuendigungsfrist
