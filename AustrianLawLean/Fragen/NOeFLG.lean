import AustrianLawLean.NOeFLG.Abfindung
import AustrianLawLean.NOeFLG.Bewertung

/-!
# Fragen: Zusammenlegung in Niederösterreich (Flurverfassungs-Landesgesetz 1975)

Beispielfragen an die Module `NOeFLG.Abfindung` (§ 17 Abs 5, 7, 9) und `NOeFLG.Bewertung` (§ 11 Abs 4, § 12 Abs 2). Die Antworten gelten
im Modell (siehe Dateikopf der Module), nur für die geprüften Grenzen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NOeFLG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.NOeFLG.Abfindung
open AustrianLawLean.NOeFLG.Bewertung

/-- **Frage:** Ich bekomme in einem Zusammenlegungsverfahren in Niederösterreich eine Grundabfindung, deren Wert um 5 % unter meinem Anspruch liegt. Darf die Behörde mir das so zuweisen?
    **Antwort:** Ja, was die 5-%-Grenze betrifft: Bis zu 5 % Unterschied ist die Abfindung zulässig. Der Unterschied darf nicht mehr als 5 % des Abfindungsanspruchs betragen, der Rest wird in Geld ausgeglichen (§ 17 Abs 5 NÖ FLG). Bei 6 % Unterschied wäre die Abweichung nach dem Wortlaut nur mit Ihrer schriftlichen Zustimmung zulässig (§ 17 Abs 9 NÖ FLG), ohne sie ist sie `nein`. Die übrigen Voraussetzungen des § 17 bleiben davon unberührt. -/
theorem frage_abfindung_fuenf_prozent :
    toleranzstatus (fuenfProzentToleranzEingehalten 100 95) .nein = .ja ∧
      toleranzstatus (fuenfProzentToleranzEingehalten 100 94) .nein = .nein := by
  decide

/-- **Frage:** Ich gebe in einem Zusammenlegungsverfahren in Niederösterreich ein Waldstück mit 1 000 Quadratmetern ein und bekomme 1 300 Quadratmeter zurück, der Wert ist gleich. Darf die Behörde mir das so zuweisen?
    **Antwort:** Ja, was die Fläche betrifft: Ein Unterschied von genau 30 % ist noch zulässig (§ 17 Abs 7 NÖ FLG). Ab 1 301 Quadratmetern wäre es ohne Ihre Zustimmung nicht zulässig. Die 30 % gelten auch für den Bestandeswert, und nur Wirtschaftswald zählt. -/
theorem frage_wald_dreissig_prozent :
    dreissigProzentWaldEingehalten 1000 1300 10000 10000 = true ∧
      dreissigProzentWaldEingehalten 1000 1301 10000 10000 = false := by
  decide

/-- **Frage:** Nach der Bewertung, aber vor der Übernahme meiner Grundabfindung in Niederösterreich hat ein Hochwasser meine Wiesen beschädigt. Bis wann muss ich die Neubewertung beantragen, wenn die Übernahme am 15. März 2027 war?
    **Antwort:** Ja, bis zum 18. Mai 2027. Zwei Monate nach der Übernahme ist der 15. Mai 2027, ein Samstag; der Sonntag und der Pfingstmontag (17. Mai) sind keine Werktage, daher verschiebt sich die Frist auf den Dienstag (§ 12 Abs 2 NÖ FLG). Ein Antrag am 19. Mai 2027 ist zu spät. Vor der Übernahme gestellt, ist das offen. -/
theorem frage_neubewertung_frist :
    neubewertungAntrag true ⟨2027, 3, 15⟩ ⟨2027, 5, 18⟩ = .ja ∧
      neubewertungAntrag true ⟨2027, 3, 15⟩ ⟨2027, 5, 19⟩ = .nein := by
  decide

/-- **Frage:** Die Agrarbehörde in Niederösterreich will meinen Wald für zehn Jahre mit einer Nutzungsbeschränkung belegen. Ist das möglich?
    **Antwort:** Nein, die Nutzungsbeschränkung darf höchstens zwei Jahre dauern (§ 11 Abs 4 NÖ FLG); ein Zeitraum über zwei Jahre ist nicht zulässig. -/
theorem frage_nutzung_zehn_jahre :
    nutzungsbeschraenkung ⟨2027, 3, 1⟩ ⟨2037, 3, 1⟩ = .nein := by
  decide

end AustrianLawLean.Fragen.NOeFLG
