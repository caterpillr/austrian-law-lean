import AustrianLawLean.OOePflichtschulorgG.Tagesbetreuung

/-!
# Fragen: Oö. Pflichtschulorganisationsgesetz 1992, ganztägige Schulformen

Beispielfragen an `OOePflichtschulorgG.Tagesbetreuung` (§ 3a Abs 4 bis 6 Oö. POG 1992). Die Antworten gelten für die Fassung
vom 30. Dezember 2026 und ab dem 1. September 2011. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OOePflichtschulorgG

open AustrianLawLean.OOePflichtschulorgG.Tagesbetreuung

/-- Frage: Muss eine oberösterreichische Pflichtschule mit 15 angemeldeten Kindern ganztägig geführt werden?
Antwort: Ja, wenn die Bewilligung nach § 37 vorliegt und die personellen Voraussetzungen gegeben sind (§ 3a Abs 4 Z 1). -/
theorem frage_ganztaegig_15 :
    pflichtBeginn ⟨2026, 9, 1⟩ true 15 false true = some true := by decide

/-- Frage: Darf eine Schule mit 14 angemeldeten Kindern ganztägig geführt werden?
Antwort (Annahme: Bewilligung nach § 37 liegt vor, personelle Voraussetzungen sind gegeben, keine Zwölfer-Alternative, also kein
Nichtzustandekommen der Tagesbetreuung sonst): Ja, nach Abs 5 darf sie es, weil sie mindestens 10 Kinder hat. Eine Pflicht besteht
ohne die Zwölfer-Alternative nicht (§ 3a Abs 4 Z 1). Käme die Tagesbetreuung sonst nicht zustande, besteht bei 14 Kindern die Pflicht
nach Abs 4 Z 2 (ab 12). -/
theorem frage_ganztaegig_14 :
    pflichtBeginn ⟨2026, 9, 1⟩ true 14 false true = some false ∧
      abs5Befugt ⟨2026, 9, 1⟩ true 14 false true = some true := by decide

/-- Frage: Eine ganztägige Schule hat im Lauf des Jahres nur noch 9 Kinder und hat mit 15 Kindern begonnen. Muss sie die Tagesbetreuung einstellen?
Antwort: Ja, wenn sie zu Beginn den Weg über 15 genommen hat: Dann gilt die Untergrenze 10 (§ 3a Abs 6). Bei dem Weg über 12
gilt die Grenze 8 und 9 Kinder genügen (§ 3a Abs 4 Satz 2). -/
theorem frage_einstellen_neun :
    einstellenPflicht ⟨2026, 9, 1⟩ false 9 = some true ∧
      einstellenPflicht ⟨2026, 9, 1⟩ true 9 = some false := by decide

end AustrianLawLean.Fragen.OOePflichtschulorgG
