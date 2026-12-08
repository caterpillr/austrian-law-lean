import AustrianLawLean.ALSAG.Befreiungen
import AustrianLawLean.GemeindeAbg.Verkehrsflaechenbeitrag

/-!
# Fall: Baurestmassen auf der Deponie und Verkehrsflächenbeitrag für ein Einfamilienhaus in Oberösterreich

**Der Fall ist erfunden.** Alle Zahlen, Orte und Grundstücke sind für den Fall angenommen, es sind keine Daten einer Person oder eines Unternehmens. Der Fall ist **kein Praxisfall**: Er stützt sich nicht auf eine Entscheidung mit Zahlen
(zum Altlastensanierungsbeitrag und zum Oö. Verkehrsflächenbeitrag wurden nur Rechtssätze ohne durchgerechneten Betrag gefunden).

## Sachverhalt

Teil A (Altlastensanierungsbeitrag, Kalenderjahr 2026): Ein Bauunternehmen liefert Baurestmassen an eine Baurestmassendeponie (Deponieklasse Z 1) und Abfälle an eine Reststoffdeponie (Z 2).
A1: Baurestmassen mit 23.460 kg Rohgewicht auf der Baurestmassendeponie. A2: 12.000 kg auf der Reststoffdeponie. A3: Von diesen 12.000 kg wurden 5.000 kg schon mit entrichtetem Beitrag abgelagert.
A4: Der Abbruch eines Einfamilienhauses (Baujahr 1938, die Gemeinde bestätigt Errichtung vor 1955, überwiegend verwertet, 85.000 kg, der Abgabenvorteil wird an den Bauherrn weitergegeben, die Abfälle dürfen auf einer Inertabfalldeponie abgelagert werden).
A5: Dasselbe Haus, aber Baujahr 1962 (keine Bestätigung der Gemeinde).

Teil B (Oö. Verkehrsflächenbeitrag, Dezember 2026): Eine Bauherrin erhält die Baubewilligung für ein Einfamilienhaus (ausschließlich Wohnzwecke, eine Wohnung) auf einem Grundstück von 600 m², das an eine Straße der Gemeinde grenzt (Einheitssatz des Landes 95 Euro).
B1: der Beitrag. B2: ein Zubau von 120 m² Nutzfläche beziehungsweise von 100 m² am bestehenden Haus. B3: ein Dachgeschoßausbau. B4: Das Grundstück ist Eckgrundstück an einer Gemeindestraße (Einheitssatz der Gemeinde 120 Euro) und an einer Landesstraße.

## Was der Fall zeigt

* **Altlastenbeitrag:** A1 24 angefangene Tonnen zu 10,60 Euro, 254,40 Euro; A2 12 Tonnen zu 23,70 Euro, 284,40 Euro; A3 nur 7 Tonnen des Rests, 165,90 Euro (`fall_a_betraege`).
  A4 beitragsfrei, A5 85 Tonnen zu 10,60 Euro, 901,00 Euro (`fall_a_abbruch`).
* **Verkehrsflächenbeitrag:** B1 zahlt wegen der Ermäßigung für Wohngebäude 2.791,86 Euro (40 vH von 6.979,65 Euro, Seite des flächengleichen Quadrats 24,49 m, Breite 3 m); B2 bei 120 m² Zubau dieselbe ermäßigte Summe, bei 100 m² Zubau entfällt der Beitrag; B3 entfällt (`fall_b_beitrag`).
  B4: Für die Landesstraße ergeben sich 2.791,86 Euro, für die Gemeindestraße 3.526,56 Euro; vorgeschrieben wird der niedrigere, also der für die Landesstraße (`fall_b_eckgrundstueck`).

## Verwendete Normen

RIS, geltende Fassung am 7. Dezember 2026 (die gelesenen Gesetze sind ab 1. Jänner 2027 gleich). Der Wortlaut steht in den importierten Modulen `ALSAG.Beitrag` und `ALSAG.Befreiungen` (Altlastensanierungsgesetz §§ 3, 6) und `GemeindeAbg.Verkehrsflaechenbeitrag` (Oö. Bauordnung 1994 §§ 19 bis 21, Oö. Einheitssatz-Verordnung 2011).

## Nicht modelliert

* Die Anmeldung und Fälligkeit des Altlastenbeitrags, die Schuldner (Anlageninhaber), die übrigen Ausnahmen des § 3 ALSAG; beim Verkehrsflächenbeitrag die Grenzen des Grundstücks, die Anrechnung früherer Beiträge und die Teilvorschreibung.
* Kein Praxisfall angelegt: Sachverhalt und Zahlen dieses Falls sind erfunden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Abschluss1

open ALSAG.Beitrag ALSAG.Befreiungen

/-- **Frage:** Was kosten die Ablagerungen A1 bis A3 im Jahr 2026? **Antwort:** 254,40 Euro (24 Tonnen zu 10,60 Euro), 284,40 Euro (12 Tonnen zu 23,70 Euro) und 165,90 Euro (7 Tonnen zu 23,70 Euro, nachdem für 5.000 kg schon ein Beitrag entrichtet wurde). -/
theorem fall_a_betraege :
    ergebnis 2026 (.imInland (.ablagernDeponie .leicht)) 23460 .keine = .beitrag 25440 ∧
    ergebnis 2026 (.imInland (.ablagernDeponie .reststoff)) 12000 .keine = .beitrag 28440 ∧
    ergebnis 2026 (.imInland (.ablagernDeponie .reststoff)) 12000 (.bereitsEntrichtet 5000) = .beitrag 16590 := by decide

/-- **Frage:** Ist der Abbruchabfall des Hauses von 1938 beitragsfrei, der des Hauses von 1962 nicht? **Antwort:** Ja: Mit der Bestätigung der Gemeinde (Errichtung vor 1955) und den übrigen Voraussetzungen bei 85 Tonnen beitragsfrei; ohne die Bestätigung 85 Tonnen zu 10,60 Euro, 901,00 Euro. -/
theorem fall_a_abbruch :
    ergebnis 2026 (.imInland (.ablagernDeponie .leicht)) 85000 (.abbruch ⟨true, true, 85000, true, true⟩) = .beitragsfrei ∧
    ergebnis 2026 (.imInland (.ablagernDeponie .leicht)) 85000 (.abbruch ⟨false, true, 85000, true, true⟩) = .beitrag 90100 := by decide

open GemeindeAbg.Verkehrsflaechenbeitrag in
/-- **Frage:** Wie hoch ist der Verkehrsflächenbeitrag für das Einfamilienhaus (B1), den Zubau (B2) und den Dachgeschoßausbau (B3)? **Antwort:** 2.791,86 Euro; beim Zubau von 120 m² Nutzfläche dasselbe, bei 100 m² entfällt der Beitrag; beim Dachausbau entfällt er. -/
theorem fall_b_beitrag :
    beitragRoh .allgemein 600 (.cent 9500) = some 697965 ∧
    verkehrsflaechenbeitrag vorhabenEfh .allgemein 600 (.cent 9500) = .beitrag 279186 ∧
    verkehrsflaechenbeitrag { vorhabenEfh with sonstigerZuUmbau := true, nutzflaechenZuwachsM2 := 120 } .allgemein 600 (.cent 9500) = .beitrag 279186 ∧
    verkehrsflaechenbeitrag { vorhabenEfh with sonstigerZuUmbau := true, nutzflaechenZuwachsM2 := 100 } .allgemein 600 (.cent 9500) = .entfallen ∧
    verkehrsflaechenbeitrag { vorhabenEfh with dachausbau := true } .allgemein 600 (.cent 9500) = .entfallen := by decide

open GemeindeAbg.Verkehrsflaechenbeitrag in
/-- **Frage:** Welcher Beitrag wird für das Eckgrundstück an Gemeinde- und Landesstraße vorgeschrieben? **Antwort:** 2.791,86 Euro für die Landesstraße, 3.526,56 Euro für die Gemeindestraße (Einheitssatz der Gemeinde 120 Euro); vorgeschrieben wird der niedrigere, der für die Landesstraße. -/
theorem fall_b_eckgrundstueck :
    verkehrsflaechenbeitrag vorhabenEfh .allgemein 600 (einheitssatz .land none 2026 12) = .beitrag 279186 ∧
    verkehrsflaechenbeitrag vorhabenEfh .allgemein 600 (einheitssatz .gemeinde (some 12000) 2026 12) = .beitrag 352656 ∧
    waehle2 (.land, 279186) (.gemeinde, 352656) = (.land, 279186) := by decide

end AustrianLawLean.Faelle.Abschluss1
