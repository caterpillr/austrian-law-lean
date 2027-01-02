import AustrianLawLean.StLLDAG.Verordnung
import AustrianLawLean.StMuLG.Besoldung

/-!
# Fragen: Steirische Landeslehrer und Musiklehrer (Befristung, Lehrverpflichtung, Schulleitung)

Beispielfragen an die Module `StLLDAG` (Gesetz und Verordnung) und `StMuLG` (Musiklehrergesetz). Die Antworten gelten im Modell
nach der Fassung vom 2. Jänner 2027; Geltungsbeginn und offene Punkte stehen in den Köpfen der Module.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StmkLehrerDiensthoheit

open StLLDAG StLLDAG.Verordnung StMuLG

/-- **Frage:** Darf eine Gemeinde in der Steiermark eine Musiklehrerin, die erstmals als Vertragslehrerin beginnt, für nur zwei Monate befristen?
    **Antwort:** Nein. Nach § 4 Abs 3 des Steiermärkischen Musiklehrergesetzes (20000210) ist die erstmalige Befristung mindestens auf drei Monate zu setzen.
    Voraussetzung ist, dass die Vertragslehrerin vorher nicht bereits unbefristet bei einem anderen Dienstgeber war; sonst kann davon abgesehen werden (Ermessen). -/
theorem frage_musik_befristung :
    befristungPruefen true false (.befristet 2) = .rahmenVerletzt ∧
    befristungPruefen true false (.befristet 3) = .rahmenEingehalten ∧
    befristungPruefen true true (.befristet 2) = .ermessen := by
  decide

/-- **Frage:** Muss die Leitung einer Musikschule in der Steiermark mit 320 Gesamtwochenstunden 12 Wochenstunden unterrichten?
    **Antwort:** Ja. Nach § 8 Abs 7 des Steiermärkischen Musiklehrergesetzes (20000210) beträgt die Lehrverpflichtung der Leitung
    18 Wochenstunden bis 150 Gesamtwochenstunden der Musikschule und 12 ab 151; der eigene Unterricht der Leitung zählt dafür nicht. -/
theorem frage_musik_leitung :
    leiterLehrverpflichtung 320 = 12 ∧ leiterLehrverpflichtung 150 = 18 := by
  decide

/-- **Frage:** Kann in der Steiermark eine Bewerbung um eine Schulleitung nach dem Landeslehrer-Dienstrechts-Ausführungsgesetz 2013 mehr als 1.000 Punkte erreichen?
    **Antwort:** Nein. Nach § 1 Abs 1 (20000194) ist die maximal erreichbare Punktezahl 1.000; die Summe der Zeilen der Tabelle ergibt genau das.
    Grundlage ist die Fassung ab 17. August 2021; für ältere Verfahren ist das offen, weil die Fassung von 2013 nicht gelesen ist. -/
theorem frage_schulleitung_hoechstens_1000 :
    (alleKriterien.map maxPunkte).foldl (· + ·) 0 = 1000 ∧ hoechstBewertung.gesamt = 1000 := by
  decide

/-- **Frage:** Bekommt in der Steiermark die Bewerberin, die bei der Vorrückung den zehnten Rang hat, Punkte, und wie viele?
    **Antwort:** Das ist offen. Nach § 2 der Verordnung (20000558) bekommt die oder der Erstgereihte 50 Punkte, jede weitere 10 weniger; bei einem zehnten Rang
    würde das unter 0 sinken, und der Text sagt nicht, was dann gilt. Das Modell gibt deshalb `none` aus, nicht 0. -/
theorem frage_vorrueckung_zehnter_rang :
    vorrueckungPunkte 10 = none ∧ vorrueckungPunkte 6 = some 0 := by
  decide

end AustrianLawLean.Fragen.StmkLehrerDiensthoheit
