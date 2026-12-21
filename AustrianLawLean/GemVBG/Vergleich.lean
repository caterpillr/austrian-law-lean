import AustrianLawLean.SbgGVBG.Dienstverhaeltnis
import AustrianLawLean.TirGVBG.Dienstverhaeltnis
import AustrianLawLean.StmkGVBG.Dienstverhaeltnis

/-!
# Gemeinde-Vertragsbedienstetengesetze Salzburg, Tirol, Steiermark: Vergleich der Modelle

Keine Rechtsauskunft. Siehe README.

Dieses Modul stellt die Modelle der drei Gesetze gegeneinander. Sätze, die nur durch Gleichheit der Definitionen gelten
(`rfl`), sind als Entfaltung gekennzeichnet; sie prüfen nur, dass die drei Abschriften gleich sind, nicht den Wortlaut. Der
Wert liegt in den Sätzen mit Zahlen: dort ist der Unterschied zwischen den Gesetzen an einem Beispiel sichtbar.

Die Staffel der Kündigungsfristen ist in allen drei Gesetzen gleich (Salzburg § 117, Tirol § 95, Steiermark § 36, Abs 1).
Die Befristungsregel ist in Salzburg und der Steiermark gleich, in Tirol nicht. Die Höchstdauer der Probezeit ist in Salzburg
und der Steiermark drei Monate, in Tirol ein Monat. Die Begründungsschwelle ist in Salzburg zwei Jahre, in Tirol und der
Steiermark ein Jahr (in der Steiermark bei Teilzeit unter der Hälfte zwei Jahre).

## Befunde

* **Gleiche Kündigungsfristen (`frist_gleich_drei`, Entfaltung):** Für jede Dauer ergibt die Staffel in allen drei Gesetzen
  dieselbe Frist.
* **Probezeit: drei Monate gegen einen Monat (`probezeit_tirol_kuerzer`):** Bei Beginn am 1. Jänner 2027 ist der 1. Februar 2027
  als letzter Tag der Probezeit in Salzburg und der Steiermark zulässig, in Tirol nicht (dort endet die zulässige Probezeit am
  31. Jänner).
* **Begründungsschwelle (`begruendung_schwelle_verschieden`):** Im 12. Monat ist in Tirol und der Steiermark die schriftliche
  Kündigung mit Grund angeordnet, in Salzburg ist die Begründung noch nicht geregelt. Bei Teilzeit unter der Hälfte gilt in der
  Steiermark die Schwelle von zwei Jahren (`stmk_teilzeit_bei_zwoelf`).

## Nicht modelliert

* Die übrigen Unterschiede der Gesetze (Ausnahmen, Abs 5 in Tirol, Sätze 5 und 6 in der Steiermark) sind in den Modulen der
  einzelnen Gesetze genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Vergleich der Kündigungsfristen, Probezeit und Begründungsschwelle der Gemeinde-Vertragsbedienstetengesetze Salzburg, Tirol und Steiermark | `probezeit_tirol_kuerzer`, `begruendung_schwelle_verschieden`

namespace AustrianLawLean.GemVBG.Vergleich

open AustrianLawLean.Grundlagen

/-- Entfaltung (ausgewiesen): Die Staffel der Kündigungsfristen ist in Salzburg, Tirol und Steiermark dieselbe, für jede Dauer in
vollen Monaten. Der Satz beweist nur die Gleichheit der drei Abschriften. -/
theorem frist_gleich_drei (d : Nat) :
    AustrianLawLean.SbgGVBG.Dienstverhaeltnis.kuendigungsfrist d =
      AustrianLawLean.TirGVBG.Dienstverhaeltnis.kuendigungsfrist d ∧
    AustrianLawLean.TirGVBG.Dienstverhaeltnis.kuendigungsfrist d =
      AustrianLawLean.StmkGVBG.Dienstverhaeltnis.kuendigungsfrist d := by
  exact ⟨rfl, rfl⟩

/-- Entfaltung (ausgewiesen): Salzburg und Steiermark haben dieselbe Befristungsregel (zwei Verlängerungen, insgesamt höchstens
zwei Jahre), und dieselbe Probezeitregel für die Höchstdauer (drei Monate). Der Satz beweist nur die Gleichheit der Abschriften. -/
theorem befristung_gleich_sbg_stmk (ausnahme : Bool) (a d : Nat) :
    AustrianLawLean.SbgGVBG.Dienstverhaeltnis.befristungVerlaengerung ausnahme a d =
      AustrianLawLean.StmkGVBG.Dienstverhaeltnis.befristungVerlaengerung ausnahme a d := by
  rfl

/-- Entfaltung (ausgewiesen): Die Probezeitfunktion von Salzburg und der Steiermark ist dieselbe. -/
theorem probezeit_gleich_sbg_stmk (beginn ende : Datum) :
    AustrianLawLean.SbgGVBG.Dienstverhaeltnis.probezeitHoechstdauerEingehalten beginn ende =
      AustrianLawLean.StmkGVBG.Dienstverhaeltnis.probezeitEingehalten beginn ende := by
  rfl

/-- Probezeit am Beispiel: der 1. Februar 2027 als letzter Tag bei Beginn am 1. Jänner 2027 ist in Salzburg und der Steiermark
zulässig (drei Monate), in Tirol nicht (ein Monat). -/
theorem probezeit_tirol_kuerzer :
    AustrianLawLean.SbgGVBG.Dienstverhaeltnis.probezeitHoechstdauerEingehalten ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = true ∧
    AustrianLawLean.StmkGVBG.Dienstverhaeltnis.probezeitEingehalten ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = true ∧
    AustrianLawLean.TirGVBG.Dienstverhaeltnis.probezeitEingehalten ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = false := by
  decide

/-- Begründungsschwelle im 12. Monat: in Tirol und der Steiermark schriftlich mit Grund (Steiermark bei Vollzeit), in Salzburg
noch nicht geregelt. -/
theorem begruendung_schwelle_verschieden :
    AustrianLawLean.TirGVBG.Dienstverhaeltnis.kuendigungsform 12 =
      .schriftlichMitGrund ∧
    AustrianLawLean.StmkGVBG.Dienstverhaeltnis.begruendungStmk 12 false = .schriftlichMitGrund ∧
    AustrianLawLean.SbgGVBG.Dienstverhaeltnis.begruendungUnbefristet 12 = .nichtGeregelt := by
  decide

/-- Steiermark bei Teilzeit unter der Hälfte: im 12. Monat noch nicht geregelt (Schwelle zwei Jahre). -/
theorem stmk_teilzeit_bei_zwoelf :
    AustrianLawLean.StmkGVBG.Dienstverhaeltnis.begruendungStmk 12 true = .nichtGeregelt := by
  decide

/-- Beispiel (Nicht-Leerheit): die Staffel gilt auch für eine lange Dauer, hier 62 Monate: 3 Monate in allen drei Gesetzen. -/
example : AustrianLawLean.StmkGVBG.Dienstverhaeltnis.kuendigungsfrist 62 = .monate 3 := by decide

end AustrianLawLean.GemVBG.Vergleich
