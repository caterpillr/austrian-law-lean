import AustrianLawLean.FAGG.Information
import AustrianLawLean.FAGG.Ruecktrittsfolgen
import AustrianLawLean.FAGG.Finanzdienstleistungen

/-!
# Fragen: Online und an der Haustür

Beispielfragen an die Module zum Fern- und Auswärtsgeschäfte-Gesetz. Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Fragen.Fernabsatz

open AustrianLawLean.FAGG

/-! ## Rücktritt und Kosten beim Online- und Haustürkauf -/

/-- **Frage:** Ich habe bei einem Händler in Österreich online etwas bestellt und trete zurück. Der Händler hat mir vorher nie gesagt, dass ich die Rücksendung zahlen muss. Muss ich zahlen?
    **Antwort:** Nein. Ohne Information über die Rücksendekosten tragen Sie diese nicht (§§ 4 und 15 FAGG). -/
theorem frage_ruecksendekosten : Information.kostenZuTragen false = some false := by decide

/-- **Frage:** Ich habe in Österreich einen Installateur zu mir kommen lassen, der 150 Euro verlangt und sofort bezahlt wurde. Muss er mir alle Angaben vorher schriftlich geben?
    **Antwort:** Nein, bei Reparaturen bis 200 Euro, die Sie verlangt haben und die beide gleich erfüllen, gilt eine vereinfachte Regel. Name, Anschrift, Telefonnummer, E-Mail-Adresse, gegebenenfalls weitere Kontaktwege, den Preis und einen Kostenvoranschlag müssen Sie auf Papier bekommen, mit Ihrer Zustimmung auch auf anderem dauerhaften Datenträger (§ 6 FAGG). -/
theorem frage_handwerker_angaben : Information.handwerkerVereinfacht true true true 15000 true = true ∧ Information.handwerkerForm .z2 = .datentraeger := by decide

/-- **Frage:** Ich trete in Österreich von einem online gebuchten Dienstleistungsvertrag zurück, mit dem der Betrieb nach meinem ausdrücklichen Wunsch schon begonnen hat. Muss ich etwas zahlen?
    **Antwort:** Ja, den Anteil für das bereits Geleistete, wenn Sie richtig über Ihr Rücktrittsrecht und die Zahlungspflicht informiert wurden. Fehlt beides, zahlen Sie nichts; fehlt nur eines, ist es offen (§ 16 FAGG). -/
theorem frage_anteil :
    Ruecktrittsfolgen.anteilGeschuldet .dienstleistung true true true true = .ja ∧ Ruecktrittsfolgen.anteilGeschuldet .dienstleistung true true false false = .nein ∧
    Ruecktrittsfolgen.anteilGeschuldet .dienstleistung true true true false = .offen := by decide

/-- **Frage:** Ich trete in Österreich von einem Online-Kauf zurück, zu dem ein Zusatzvertrag mit einer anderen Firma gehört, die mit dem Händler zusammenarbeitet. Bleibt der Zusatzvertrag bestehen?
    **Antwort:** Nein, der Rücktritt gilt auch für den Zusatzvertrag. Dafür muss er mit dem Kauf zusammenhängen und auf einer Vereinbarung zwischen der anderen Firma und dem Händler beruhen (§§ 3 und 17 FAGG). -/
theorem frage_zusatzvertrag : Ruecktrittsfolgen.giltAuchFuer true true false true = some true := by decide

/-! ## Finanzdienstleistungen online -/

/-- **Frage:** Ich habe in Österreich online eine private Altersvorsorge abgeschlossen. Wie lange kann ich ohne Grund zurücktreten?
    **Antwort:** 30 Tage, bei anderen Finanzdienstleistungen 14 Tage. Die Frist beginnt mit dem Vertrag oder, wenn Sie die Unterlagen später bekommen, erst dann. Das gilt für Verträge ab 1. Oktober 2026; für manche Versicherungen und Kredite gelten eigene Gesetze (§ 18b FAGG). -/
theorem frage_altersvorsorge : Finanzdienstleistungen.fristTage true = 30 ∧ Finanzdienstleistungen.fristTage false = 14 := by decide

/-- **Frage:** Ich habe in Österreich am Telefon ein Finanzprodukt abgeschlossen und erst am selben Tag davor die Unterlagen bekommen. Muss man mich noch einmal an den Rücktritt erinnern?
    **Antwort:** Ja, wenn Sie die Informationen weniger als einen Tag vor dem Abschluss bekommen haben. Die Erinnerung muss zwischen einem und sieben Tagen danach auf einem dauerhaften Datenträger kommen; ob ein Erinnern genau am ersten oder siebten Tag genügt, ist offen. Das gilt für Verträge ab 1. Oktober 2026; für manche Finanzprodukte gelten eigene Gesetze (§ 18a FAGG). -/
theorem frage_erinnerung :
    Finanzdienstleistungen.erinnerungNoetig 5 = true ∧ Finanzdienstleistungen.erinnerungRechtzeitig true 3 = .ja := by decide

end AustrianLawLean.Fragen.Fernabsatz
