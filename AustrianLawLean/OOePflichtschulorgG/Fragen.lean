import AustrianLawLean.OOePflichtschulorgG.Tagesbetreuung

/-!
# Fragen: Oö. Pflichtschulorganisationsgesetz 1992, ganztägige Schulformen

Beispielfragen an `OOePflichtschulorgG.Tagesbetreuung` (§ 3a Abs 4 bis 6 Oö. POG 1992). Die Antworten gelten für die Fassung
vom 30. Dezember 2026 und ab dem 1. September 2011. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OOePflichtschulorgG

open AustrianLawLean.OOePflichtschulorgG.Tagesbetreuung

/-- Frage: Muss eine oberösterreichische Pflichtschule ganztägig geführt werden, wenn zu Beginn des Schuljahres 15 Kinder für die
Tagesbetreuung angemeldet sind?
Antwort: Ja, wenn die Bewilligung nach § 37 vorliegt und die personellen Voraussetzungen gegeben sind (§ 3a Abs 4 Z 1). -/
theorem frage_ganztaegig_15 :
    pflichtBeginn ⟨2026, 9, 1⟩ true 15 false true = some true := by decide

/-- Frage: Darf eine oberösterreichische Pflichtschule ganztägig geführt werden, wenn zu Beginn des Schuljahres nur 14 Kinder
angemeldet sind?
Antwort: Ja, nach § 3a Abs 5, mit Bewilligung und Personal. Sie muss es nicht, außer die Tagesbetreuung käme sonst nicht zustande:
Dann besteht schon ab 12 Kindern die Pflicht (Abs 4 Z 2). -/
theorem frage_ganztaegig_14 :
    pflichtBeginn ⟨2026, 9, 1⟩ true 14 false true = some false ∧
      abs5Befugt ⟨2026, 9, 1⟩ true 14 false true = some true := by decide

/-- Frage: Eine oberösterreichische Ganztagsschule hat mit 15 Kindern begonnen und im Lauf des Jahres nur noch 9. Muss sie die
Tagesbetreuung einstellen?
Antwort: Ja. Hat sie mit 15 Kindern nach der allgemeinen Regel begonnen, gilt die Untergrenze 10 (§ 3a Abs 6 mit Abs 5). Die
niedrigere Grenze 8 gilt nur, wo die Tagesbetreuung sonst nicht zustande käme. -/
theorem frage_einstellen_neun :
    einstellenPflicht ⟨2026, 9, 1⟩ false 9 = some true ∧
      einstellenPflicht ⟨2026, 9, 1⟩ true 9 = some false := by decide

end AustrianLawLean.Fragen.OOePflichtschulorgG
