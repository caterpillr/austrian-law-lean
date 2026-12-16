/-!
# Probe und Befristung der Gemeinde-Vertragsbediensteten: Steiermark und Salzburg (Steiermark § 8 Abs 4, Salzburg §§ 10a, 11 Abs 1)

Die beiden Regeln stehen in Steiermark und Salzburg wortgleich. Fassung: RIS, geltende Fassung am 16. Dezember 2026.

* **Steiermark, § 8 Abs 4 Satz 2 und Satz 4 (Gemeinde-Vertragsbedienstetengesetz 1962, `LST40030905`):**
  „Ein Dienstverhältnis, das auf bestimmte Zeit eingegangen worden ist, kann auf bestimmte Zeit zweimal verlängert werden;
  diese Verlängerungen dürfen insgesamt zwei Jahre nicht überschreiten.“ und „Ein Dienstverhältnis auf Probe kann nur für die
  Höchstdauer von drei Monaten eingegangen werden.“
* **Salzburg, § 10a (Gemeinde-Vertragsbedienstetengesetz 2001, `LSB40027299`):**
  „Ein Dienstverhältnis auf Probe kann nur für die Höchstdauer von drei Monaten eingegangen werden.“
* **Salzburg, § 11 Abs 1 (`LSB40026929`):** „Ein Dienstverhältnis, das auf bestimmte Zeit eingegangen worden ist, kann auf
  bestimmte Zeit zweimal verlängert werden; diese Verlängerungen dürfen insgesamt zwei Jahre nicht überschreiten.“

Abruf vom 16. 12. 2026, CC BY 4.0.

## Lesarten

* **Dauer in vollen Monaten** (wie im Modul `GVBG.Kuendigungsfrist`).
* **Verlängerungen:** Die Summe der Verlängerungsdauern ist höchstens 24 Monate; die Gesamtdauer des Vertrags zählt nicht.
  Die Zahl der Verlängerungen ist höchstens zwei.
* **Ausnahmen** für Karenzvertretungen (Steiermark § 8 Abs 4 Satz 3; Salzburg § 11 Abs 1a) und die Fortsetzungsregel
  (Salzburg § 11 Abs 2: Fortsetzung wird unbefristet, auch bei mehr als sechs Jahren Karenzvertretung) werden nicht
  modelliert; das Modell beschreibt nur den Grundsatz.

## Rechtsprechung

Abfrage im RIS am 16. 12. 2026 zu den Gemeinde-Vertragsbedienstetengesetzen: Justiz ((Stichwort Kündigung), „Gemeinde-Vertragsbedienste“), Vwgh und Lvwg („Vertragsbedienstetengesetz“): keine Treffer. Das Modell setzt nur den Wortlaut um.

## Befunde

* **`probe_hoechstens_drei_monate`:** Eine Probe ist bis zu drei Monaten zulässig, vier Monate sind es nicht mehr.
* **`verlaengerung_zwei_jahre`:** Zwei Verlängerungen zu je zwölf Monaten gehen gerade noch, ein Monat mehr nicht.

## Nicht modelliert

* Die Probezeit im Verhältnis zur erwarteten Dauer des Vertrags (Steiermark § 8 Abs 4, Salzburg § 10a), Karenzvertretungen,
  die Fortsetzung über die Befristung hinaus (Steiermark § 8 Abs 6, Salzburg § 11 Abs 2) und die Benachteiligungsregel
  (Salzburg § 11 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.GVBG.Befristung

/-- § 8 Abs 4 Satz 4: Eine Probe ist höchstens drei Monate zulässig. -/
def probeZulaessig (monate : Nat) : Bool :=
  decide (monate ≤ 3)

/-- Die Grenze der Probe: drei Monate noch zulässig, vier Monate nicht mehr. -/
theorem probe_hoechstens_drei_monate :
    probeZulaessig 3 = true ∧ probeZulaessig 4 = false := by
  decide

/-- § 8 Abs 4 Satz 2: höchstens zweimal verlängerbar, die Verlängerungen insgesamt höchstens zwei Jahre
(24 Monate). `verlaengerungen` ist die Zahl der Verlängerungen, `verlaengerungMonate` ihre Dauer zusammen
(Lesart, siehe Kopf). -/
def verlaengerungZulaessig (verlaengerungen verlaengerungMonate : Nat) : Bool :=
  decide (verlaengerungen ≤ 2 ∧ verlaengerungMonate ≤ 24)

/-- Die Grenze der Verlängerungen: zwei Verlängerungen zu 24 Monaten zusammen sind zulässig, ein Monat mehr nicht;
eine dritte Verlängerung auch dann nicht, wenn sie kurz ist. -/
theorem verlaengerung_zwei_jahre :
    verlaengerungZulaessig 2 24 = true ∧ verlaengerungZulaessig 2 25 = false ∧
    verlaengerungZulaessig 3 6 = false := by
  decide

end AustrianLawLean.GVBG.Befristung
