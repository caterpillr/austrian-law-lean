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
und der Steiermark drei Monate; Tirol nennt nur den ersten Monat (was darüber liegt, ist im Modell ‚nicht geregelt‘). Die Begründungsschwelle ist in Salzburg zwei Jahre, in Tirol und der
Steiermark ein Jahr (in der Steiermark bei Teilzeit unter der Hälfte zwei Jahre).

## Befunde

* **Gleiche Kündigungsfristen (`frist_gleich_drei`, Entfaltung):** Für jede Dauer ergibt die Staffel in allen drei Gesetzen
  dieselbe Frist.
* **Probezeit: drei Monate gegen den ersten Monat (`probezeit_unterschied_beispiel`, ein Beispiel, kein Allsatz):** Bei Beginn am
  1. Jänner 2027 hält der 1. Februar 2027 als letzter Tag die Höchstdauer von drei Monaten in Salzburg und der Steiermark ein
  (die Angemessenheit der Probezeit, § 10a Satz 2 Sbg, § 8 Abs 4 Satz 5 Stmk, ist dabei nicht geprüft). In Tirol deckt der Wortlaut
  nur den ersten Monat (bis 31. Jänner); der 1. Februar ist dort nicht geregelt, nicht ausdrücklich unzulässig.
* **Begründungsschwelle (`begruendung_schwelle_beispiel`, ein Beispiel, kein Allsatz):** Im 12. Monat ist in Tirol und der Steiermark die schriftliche
  Kündigung mit Grund angeordnet, in Salzburg ist die Begründung noch nicht geregelt. Bei Teilzeit unter der Hälfte gilt in der
  Steiermark die Schwelle von zwei Jahren (`stmk_teilzeit_bei_zwoelf`).

## Nicht modelliert

* Die übrigen Unterschiede der Gesetze (Ausnahmen, Abs 5 in Tirol, Sätze 5 und 6 in der Steiermark) sind in den Modulen der
  einzelnen Gesetze genannt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Vergleich der Kündigungsfristen, Probezeit und Begründungsschwelle der Gemeinde-Vertragsbedienstetengesetze Salzburg, Tirol und Steiermark | `probezeit_unterschied_beispiel`, `begruendung_schwelle_beispiel`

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
zwei Jahre). Der Satz beweist nur die Gleichheit der Abschriften. -/
theorem befristung_gleich_sbg_stmk (ausnahme : Bool) (a d : Nat) :
    AustrianLawLean.SbgGVBG.Dienstverhaeltnis.befristungVerlaengerung ausnahme a d =
      AustrianLawLean.StmkGVBG.Dienstverhaeltnis.befristungVerlaengerung ausnahme a d := by
  rfl

/-- Entfaltung (ausgewiesen): Die Probezeitfunktion von Salzburg und der Steiermark ist dieselbe. -/
theorem probezeit_gleich_sbg_stmk (beginn ende : Datum) :
    AustrianLawLean.SbgGVBG.Dienstverhaeltnis.probezeitHoechstdauerEingehalten beginn ende =
      AustrianLawLean.StmkGVBG.Dienstverhaeltnis.probezeitEingehalten beginn ende := by
  rfl

/-- Probezeit am Beispiel (kein Allsatz): der 1. Februar 2027 als letzter Tag bei Beginn am 1. Jänner 2027 hält in Salzburg und der
Steiermark die Höchstdauer von drei Monaten ein (ohne Angemessenheit), in Tirol ist er vom Wortlaut (erster Monat) nicht gedeckt:
nicht geregelt. -/
theorem probezeit_unterschied_beispiel :
    AustrianLawLean.SbgGVBG.Dienstverhaeltnis.probezeitHoechstdauerEingehalten ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .ja ∧
    AustrianLawLean.StmkGVBG.Dienstverhaeltnis.probezeitEingehalten ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .ja ∧
    AustrianLawLean.TirGVBG.Dienstverhaeltnis.probezeitAusgang ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ = .nichtGeregelt := by
  decide

/-- Staffelgrenzen bei 5, 10 und 15 Jahren (60, 120, 180 Monate), beidseitig, in allen drei Gesetzen. -/
theorem frist_hohe_grenzen :
    (∀ f : Nat → GemVBG.Frist, f = AustrianLawLean.SbgGVBG.Dienstverhaeltnis.kuendigungsfrist ∨
        f = AustrianLawLean.TirGVBG.Dienstverhaeltnis.kuendigungsfrist ∨
        f = AustrianLawLean.StmkGVBG.Dienstverhaeltnis.kuendigungsfrist →
      f 59 = .monate 2 ∧ f 60 = .monate 3 ∧ f 119 = .monate 3 ∧ f 120 = .monate 4 ∧
      f 179 = .monate 4 ∧ f 180 = .monate 5) := by
  intro f h
  rcases h with h | h | h <;> subst h <;> decide

/-- Begründungsschwelle im 12. Monat: in Tirol und der Steiermark schriftlich mit Grund (Steiermark bei Vollzeit), in Salzburg
noch nicht geregelt. -/
theorem begruendung_schwelle_beispiel :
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
