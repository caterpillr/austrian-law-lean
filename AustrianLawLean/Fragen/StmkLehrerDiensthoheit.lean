import AustrianLawLean.StLLDAG.Verordnung
import AustrianLawLean.StMuLG.Besoldung

/-!
# Fragen: Steirische Landeslehrer und Musiklehrer (Geltung, Lehrverpflichtung, Schulleitung)

Beispielfragen an die Module `StLLDAG` (Gesetz und Verordnung) und `StMuLG` (Musiklehrergesetz). Die Antworten gelten im Modell
nach der Fassung vom 2. Jänner 2027; Geltungsbeginn und offene Punkte stehen in den Köpfen der Module.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StmkLehrerDiensthoheit

open StLLDAG StLLDAG.Verordnung StMuLG

/-- **Frage:** Gilt in der Steiermark das Musiklehrergesetz für eine Musiklehrerin, die im Jahr 2026 von einer Gemeinde aufgenommen wird?
    **Antwort:** Nein. Nach § 1 des Steiermärkischen Musiklehrergesetzes (20000210) gilt es nur für Personen, die bis zum 31. Juli 2014 von einer Gemeinde
    aufgenommen wurden und keine Erklärung nach § 14 des Musiklehrergesetzes 2014 abgegeben haben. Gilt es nicht, ist dieses Gesetz für sie nicht die Grundlage. -/
theorem frage_musik_geltung :
    geltungsbereichFestgestellt ⟨true, false, false⟩ = false ∧
    geltungsbereichFestgestellt ⟨true, true, false⟩ = true := by
  decide

/-- **Frage:** Muss die Leitung einer Musikschule in der Steiermark, die nicht gemeinsam mit anderen Gemeinden geleitet wird, bei 320 Gesamtwochenstunden 12 Wochenstunden unterrichten?
    **Antwort:** Ja. Nach § 8 Abs 7 des Steiermärkischen Musiklehrergesetzes (20000210) beträgt die Lehrverpflichtung der Leitung
    18 Wochenstunden bis 150 Gesamtwochenstunden der Musikschule und 12 ab 151; der eigene Unterricht der Leitung zählt dafür nicht.
    Für eine gemeinsame Leitung mehrerer Musikschulen gilt nach § 8a Abs 3 eine Ausnahme (bis zu fünf Wochenstunden), die hier nicht modelliert ist. -/
theorem frage_musik_leitung :
    leiterLehrverpflichtung 320 = 12 ∧ leiterLehrverpflichtung 150 = 18 := by
  decide

/-- **Frage:** Kann in der Steiermark eine Bewerbung um eine Schulleitung nach dem Landeslehrer-Dienstrechts-Ausführungsgesetz 2013 mehr als 1.000 Punkte erreichen?
    **Antwort:** Nein. Nach § 1 Abs 1 (20000194) ist die maximal erreichbaren Punktezahl 1.000; die Summe der Zeilen der Tabelle ergibt genau das.
    Grundlage ist die Fassung ab 17. August 2021; für ältere Verfahren ist das offen, weil die Fassung von 2013 nicht gelesen ist. -/
theorem frage_schulleitung_hoechstens_1000 :
    (alleKriterien.map maxPunkte).foldl (· + ·) 0 = 1000 ∧ hoechstBewertung.gesamt = 1000 := by
  decide

/-- **Frage:** Bekommt in der Steiermark die Bewerberin, die bei der Vorrückung den zehnten Rang hat, Punkte, und wie viele?
    **Antwort:** Nein, sie bekommt keinen Punkt. Nach § 2 der Verordnung (20000558) bekommt die oder der Erstgereihte 50 Punkte, die nächste 40, jede weitere
    10 weniger; „keine Punkteabzüge“ heißt hier: nie unter 0 (diese Untergrenze ist eine Lesart). Das Modell gibt deshalb 0 aus. -/
theorem frage_vorrueckung_zehnter_rang :
    vorrueckungPunkte 10 = some 0 ∧ vorrueckungPunkte 6 = some 0 := by
  decide

end AustrianLawLean.Fragen.StmkLehrerDiensthoheit
