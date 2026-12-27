import AustrianLawLean.FLAG.Lehrlingsfahrten
import AustrianLawLean.FLAG.Schulbuecher
import AustrianLawLean.FLAG.Schuelerfreifahrt
import AustrianLawLean.FLAG.SchulfahrtKosten

/-!
# Fall 7.50: Schulbus, Lehrbetrieb und ein verlorenes Buch (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt. Alle Wertungen unten sind **Annahmen des Falls**.

## Sachverhalt

Familie Novak lebt auf einem Hof im Waldviertel. Alle sind österreichische Staatsbürger, die Eltern beziehen für beide Kinder Familienbeihilfe.
Mia, 13, geht 9 km entfernt zur Schule. Einen Bus gibt es dort erst ab Februar 2027, bis dahin bringt sie ihr Vater an fünf Tagen in der Woche mit dem Auto hin. Er sucht im März 2028 die Unterlagen für das Schuljahr 2026/27 zusammen.
Paul, 17, macht seit Jänner 2026 eine Lehre als Tischler, 23 km entfernt. Er fährt fünfmal in der Woche mit dem Moped. Vom Bahnhof bis zum Nachbarort könnte er mit der Lehrlingsfreifahrt fahren, das nützt ihm wenig.
Mia hat im November ihr Mathematikbuch im Bus einer Freundin liegen gelassen, es ist weg.

## Was der Fall zeigt

* **Für Mias Schulweg gibt es Geld,** 30 Euro im Monat, solange es keine Freifahrt gibt. Den Antrag für 2026/27 kann ihr Vater noch bis 30. Juni 2028 stellen (`mia_schulfahrt`).
* **Ab Februar 2027 fährt Mia frei,** wenn die Eltern den Antrag stellen und 29,60 Euro zahlen (`mia_freifahrt`).
* **Für Pauls Weg gibt es nichts,** weil er einen Teil davon gratis fahren könnte. Bei Mia wäre das anders: Bei Schülern zählt der Rest des Weges, wenn er mindestens 2 km lang ist (`paul_teilstrecke`).
* **Das Mathematikbuch zahlt die Familie selbst** (`buch_verloren`).

## Verwendete Normen

RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. Familienlastenausgleichsgesetz 1967 (Gesetzesnummer `10008220`): § 30a (`NOR40143521`), § 30b (`NOR40036147`), § 30c (`NOR40269648`), § 30e (`NOR40217813`), § 30f (`NOR40269650`), § 30m (`NOR40124762`), § 31a (`NOR40124765`). Wortlaut und Auslegung stehen in den importierten Modulen.

## Annahmen und Grenzen

* Mias Schule ist öffentlich, und ihr Vater kann die Schulbestätigung vorlegen.
* Der Bus ab Februar 2027 fährt auf der ganzen Strecke, und der Bund hat dafür einen Vertrag.
* Die Freifahrt auf Pauls Teilstrecke steht ihm tatsächlich offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.50: §§ 30a bis 30f, 30m, 31a FLAG 1967 | `mia_schulfahrt`, `mia_freifahrt`, `paul_teilstrecke`, `buch_verloren`

namespace AustrianLawLean.Faelle.SchulwegUndLehre

open Grundlagen.Wertung.Wertung
open FLAG

/-- Mias Schulweg ohne Bus. -/
def miasWeg : Schulfahrtbeihilfe.Lage := { Schulfahrtbeihilfe.musterLage with wegMeter := 9000 }

/-- Mia ab Februar 2027 mit Bus. -/
def miaBus : Schuelerfreifahrt.Lage := { Schuelerfreifahrt.muster with alterSchuljahrBeginn := 13, familienbeihilfe := true }

/-- 30 Euro im Monat, Antrag bis 30. Juni 2028 (ein Freitag). -/
theorem mia_schulfahrt :
    Schulfahrtbeihilfe.monatlichCent ⟨2026, 11, 1⟩ miasWeg 5 = some 3000 ∧ Schulfahrtbeihilfe.antragsfristEnde AVG.Fristen.kalender2026 2027 = AVG.Fristen.tagNr 2028 6 30 ∧
    AVG.Fristen.tagNr 2028 3 15 ≤ Schulfahrtbeihilfe.antragsfristEnde AVG.Fristen.kalender2026 2027 := by
  decide +kernel

/-- Mit Antrag und Eigenanteil fährt Mia frei, ohne Eigenanteil nicht. -/
theorem mia_freifahrt :
    Schuelerfreifahrt.voraussetzungen miaBus ja = ja ∧ Schuelerfreifahrt.voraussetzungen { miaBus with eigenanteilBezahlt := false } ja = nein ∧ Schuelerfreifahrt.voraussetzungen { miaBus with antrag := false } ja = nein := by
  decide

/-- Eine freie Teilstrecke nimmt dem Lehrling alles, der Schülerin nur diesen Teil. -/
theorem paul_teilstrecke :
    Lehrlingsfahrten.anspruch Lehrlingsfahrten.muster ⟨23000, true, false⟩ = false ∧ Lehrlingsfahrten.anspruch Lehrlingsfahrten.muster ⟨23000, false, false⟩ = true ∧
    Schulfahrtbeihilfe.monatlichCent ⟨2026, 11, 1⟩ { miasWeg with wegMeter := 23000, freiMeter := 4000 } 5 = some 4500 := by
  decide

/-- Für ein verlorenes Schulbuch gibt es keinen Ersatz. -/
theorem buch_verloren : Schulbuecher.notwendig .geeignetErklaert true (some .verloren) = false := by decide

end AustrianLawLean.Faelle.SchulwegUndLehre
