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

/-- **Frage:** Ich bekomme in einem Zusammenlegungsverfahren in Niederösterreich eine Grundabfindung, deren Wert um 5 % unter meinem Anspruch liegt. Steht die 5-%-Grenze dem entgegen?
    **Antwort:** Nein. Der Unterschied darf bis zu 5 % des Abfindungsanspruchs betragen und wird in Geld ausgeglichen (§ 17 Abs 5 NÖ FLG). Bei 6 % wäre die Zuweisung nur zulässig, wenn Sie schriftlich oder niederschriftlich zustimmen und die Zustimmung Art und Ausmaß der Abweichung nennt (§ 17 Abs 9). Die anderen Voraussetzungen des § 17 müssen daneben erfüllt sein. -/
theorem frage_abfindung_fuenf_prozent :
    toleranzstatus (fuenfProzentToleranzEingehalten 100 95) .nein = .ja ∧
      toleranzstatus (fuenfProzentToleranzEingehalten 100 94) .nein = .nein := by
  decide

/-- **Frage:** Ich gebe in einem Zusammenlegungsverfahren in Niederösterreich nur ein Waldstück mit 1 000 Quadratmetern ein und soll 1 300 Quadratmeter gleichen Werts zurückbekommen. Darf die Behörde mir das ohne meine Zustimmung zuweisen?
    **Antwort:** Das ist offen. Die eigene Grenze für Wald ist eingehalten, denn Fläche und Bestandeswert dürfen bis zu 30 % abweichen (§ 17 Abs 7 NÖ FLG). Nach dem Wortlaut darf aber auch das Verhältnis von Fläche zu Wert nur um bis zu 10 % abweichen (§ 17 Abs 6), und hier sind es 30 %. Ob diese Grenze bei Wald neben der 30-%-Grenze gilt, sagt das Gesetz nicht ausdrücklich. -/
theorem frage_wald_dreissig_prozent :
    dreissigProzentWaldEingehalten 1000 1300 10000 10000 = true ∧
      verhaeltnis10ProzentEingehalten 1000 10000 1300 10000 = false := by
  decide

/-- **Frage:** Nach der Bewertung, aber vor der vorläufigen Übernahme meiner Grundabfindung in Niederösterreich hat ein Hochwasser meine Wiesen beschädigt. Die vorläufige Übernahme war am 15. März 2027. Genügt ein Antrag auf Neubewertung am 18. Mai 2027?
    **Antwort:** Ja. Die Frist beträgt zwei Monate ab der vorläufigen Übernahme. Der 15. Mai 2027 ist ein Samstag und der 17. Mai der Pfingstmontag, daher endet die Frist am Dienstag, dem 18. Mai. Am 19. Mai ist es zu spät (§ 12 Abs 2 NÖ FLG). -/
theorem frage_neubewertung_frist :
    neubewertungAntrag true ⟨2027, 3, 15⟩ ⟨2027, 5, 18⟩ = .ja ∧
      neubewertungAntrag true ⟨2027, 3, 15⟩ ⟨2027, 5, 19⟩ = .nein := by
  decide +kernel

/-- **Frage:** Die Agrarbehörde in Niederösterreich will meinen Wald für zehn Jahre mit einer Nutzungsbeschränkung belegen, um ihn im Zusammenlegungsverfahren bewerten zu können. Ist das möglich?
    **Antwort:** Nein, die Nutzungsbeschränkung darf höchstens zwei Jahre dauern (§ 11 Abs 4 NÖ FLG); ein Zeitraum über zwei Jahre ist nicht zulässig. -/
theorem frage_nutzung_zehn_jahre :
    nutzungsbeschraenkung ⟨2027, 3, 1⟩ ⟨2037, 3, 1⟩ = .nein := by
  decide

end AustrianLawLean.Fragen.NOeFLG
