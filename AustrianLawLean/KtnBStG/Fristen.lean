/-!
# Kärntner Bestattungsgesetz (K-BStG): frühester Bestattungszeitpunkt

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Kärntner Bestattungsgesetz - K-BStG, LGBl.Nr. 61/1971 (Gesetzesnummer 10000046), Fassung vom 13. Dezember 2026,
CC BY 4.0. **§ 14 Abs 1 K-BStG** (`LKT40017354`): „Jede Leiche und jede Totgeburt sind zu bestatten. […] Der Zeitpunkt der
Bestattung ist so zu wählen, daß sanitäre Interessen nicht verletzt werden. Die Bestattung darf jedoch nicht vor Ablauf von
36 Stunden nach Eintritt des Todes (der Totgeburt) erfolgen.“

## Rechnung (Lesart)

* **Stunden seit dem Tod:** Wie in `OoeLBG/Fristen.lean` zählt das Modell ganze Stunden ab dem Eintritt des Todes. „Nicht vor
  Ablauf von 36 Stunden“ heißt: die Stunde 36 muss erreicht sein (`36 ≤ stunden`).
* **Nur eine Untergrenze:** § 14 Abs 1 nennt keine Obergrenze. Der Satz über die „sanitären Interessen“ ist eine unbestimmte
  Wertung und wird nicht modelliert; das Modell sagt also nur, ob die Stunde nach dem Abs 1 frühestens zulässig ist.

## Rechtsprechung

Keine Entscheidung gefunden: Abfrage am 13. 12. 2026 bei Vwgh, Lvwg, Vfgh und Justiz nach dem Gesetzesnamen, jeweils ohne Treffer.

## Befunde

* **Die Untergrenze ist scharf (`untergrenze`):** Die Stunde 35 ist nicht zulässig, die Stunde 36 ist es.
* **Keine Obergrenze im Gesetz (`keine_obergrenze`):** Ab der Stunde 36 ist der früheste Zeitpunkt nie verletzt. Ob eine späte
  Bestattung nach anderen Vorschriften unzulässig ist, sagt der Satz nicht. Im Vergleich: `OoeLBG/Fristen.lean` setzt eine
  Obergrenze (96 Stunden), `BgldLBG/Fristen.lean` eine von acht Tagen nach der Totenbeschau.

## Nicht modelliert

* Die Wahl des Zeitpunkts nach dem Maßstab „sanitäre Interessen“ (§ 14 Abs 1 Satz 2).
* Obsorge und Reihenfolge der Angehörigen (§ 14 Abs 2 bis 4): `KtnBStG/Angehoerige.lean`.
-/

namespace AustrianLawLean.KtnBStG.Fristen

/-- § 14 Abs 1 K-BStG: Die Bestattung ist frühestens nach 36 Stunden seit dem Eintritt des Todes zulässig. -/
def fruehestensZulaessig (stunden : Nat) : Bool :=
  decide (36 ≤ stunden)

/-- Die Stunde 35 ist nicht zulässig, die Stunde 36 ist es. -/
theorem untergrenze : fruehestensZulaessig 35 = false ∧ fruehestensZulaessig 36 = true := by
  decide

/-- Keine Obergrenze: jede Stunde ab 36 ist nach § 14 Abs 1 nicht ausgeschlossen (Lesart, siehe Kopf). -/
theorem keine_obergrenze (stunden : Nat) (h : 36 ≤ stunden) :
    fruehestensZulaessig stunden = true := by
  unfold fruehestensZulaessig
  simp only [decide_eq_true_eq]
  exact h

/-- Beispiel: Nach 30 Stunden ist die Bestattung noch nicht zulässig, nach 40 Stunden ist sie es. -/
example : fruehestensZulaessig 30 = false ∧ fruehestensZulaessig 40 = true := by decide

end AustrianLawLean.KtnBStG.Fristen
