import AustrianLawLean.WrFeuerpolG.Kehrpflicht

/-!
# Fragen: Wiener Feuerpolizeigesetz 2015, Überprüfung, Befund und Wiederinbetriebnahme

Beispielfragen an das Modul `WrFeuerpolG.Kehrpflicht` (Fassung vom 2. Jänner 2027, RIS). Die Antworten gelten im Modell.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WrFeuerpolG

open AustrianLawLean.Grundlagen AustrianLawLean.WrFeuerpolG.Kehrpflicht

/-- **Frage:** Darf ich in Wien meine Gasheizung im Mai wieder in Betrieb nehmen, wenn sie den Winter über nicht benützt war und die Rauchfangkehrerin nur den Stillstand bestätigt hat, aber keinen Befund ausgestellt hat?
**Antwort:** Nein. Die Wiederinbetriebnahme einer nicht benützten Abgasanlage ist ohne positiven Befund untersagt (§ 16 Abs 2 Satz 3). Ohne Befund hilft auch die bloße Bestätigung des Stillstands nicht. -/
theorem frage_wiederinbetriebnahme_ohne_befund : untersagt false true false = true := by decide

/-- **Frage:** Reicht in Wien ein Befund vom 4. Jänner 2027 für eine Überprüfung am 5. April 2027?
**Antwort:** Ja. Der Befund darf zum Zeitpunkt der Überprüfung nicht älter als dreizehn Wochen sein (§ 14 Abs 2 Z 2); das sind 91 Tage. Am 6. April 2027 wäre er (92 Tage) zu alt. -/
theorem frage_befund_91_tage : befundAktuell ⟨2027, 1, 4⟩ ⟨2027, 4, 5⟩ = some true := by decide

/-- **Frage:** Muss in Wien die Rauchfangkehrerin die Termine für das Jahr 2027 spätestens am 1. März bekannt geben, damit sie für den ersten Termin am 29. März gelten?
**Antwort:** Ja, der Abstand von 28 Tagen reicht. Die Termine müssen mindestens vier Wochen vor dem ersten Termin angeschlagen beziehungsweise mitgeteilt sein (§ 14 Abs 6 erster Satz und Abs 7). Bei einer Ankündigung am 28. März wären es 27 Tage: das reicht nicht. -/
theorem frage_ankuendigung_vier_wochen : ankuendigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = some true := by decide

/-- **Frage:** Wie hoch kann eine Geldstrafe in Wien für die Verletzung der Kehr- und Überprüfungspflichten sein?
**Antwort:** Bis zu 21 000 Euro; ist die Strafe uneinbringlich, eine Ersatzfreiheitsstrafe bis zu sechs Wochen (§ 23 Abs 3). Das ist die Obergrenze, nicht der übliche Betrag. Für Fassungen vor dem 1. März 2024 gibt das Modell keinen Betrag an, weil die damalige Fassung nicht geprüft ist. -/
theorem frage_geldstrafe_obergrenze : geldstrafeHoechstCent ⟨2027, 1, 2⟩ = some 2100000 := by decide

end AustrianLawLean.Fragen.WrFeuerpolG
