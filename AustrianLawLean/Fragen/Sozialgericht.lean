import AustrianLawLean.ASGG.Klagewirkung71
import AustrianLawLean.ASGG.Sozialkosten77
import AustrianLawLean.ASGG.Sozialurteil89
import AustrianLawLean.ASGG.Urteilswirkung61

/-!
# Fragen: Klage beim Arbeits- und Sozialgericht (§§ 61, 67, 71, 77, 82, 89 ASGG)

Beispielfragen zur Klage gegen den Versicherungsträger in Österreich und zum ersten Urteil im Streit mit dem Arbeitgeber. Die Antworten
gelten im Modell (siehe die ASGG-Module) und für die am 28. Dezember 2026 geltende Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Sozialgericht

open AustrianLawLean.ASGG
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- **Frage:** Ihr Antrag auf Krankengeld wurde in Österreich mit Bescheid abgelehnt. Haben Sie drei Monate Zeit für die Klage?
    **Antwort:** Nein, nur vier Wochen ab Zustellung des Bescheides. Drei Monate gelten bei Pension und Pflegegeld. Die Frist lässt sich nicht
    verlängern. Nach der Rechtsprechung können Sie bei einem unverschuldeten Versäumnis die Wiedereinsetzung beantragen (§ 67 Abs 2 ASGG). -/
theorem frage_krankengeld_klagefrist :
    Sozialklage67.klagefrist .sonstige = .wochen 4 ∧ Sozialklage67.klagefrist .pension = .monate 3 ∧
    Sozialklage67.klagefrist .pflegegeld = .monate 3 := by
  decide

/-- **Frage:** Die Krankenkasse hat über Ihren Antrag auf eine Leistung seit mehr als drei Monaten nicht entschieden. Können Sie trotzdem
    klagen? **Antwort:** Ja, in Österreich mit der Säumnisklage beim Arbeits- und Sozialgericht. Bei Leistungen der Krankenversicherung genügen drei Monate
    ab dem Eingang Ihres Antrags, sonst sind es sechs (§ 67 Abs 1 Z 2 ASGG). Eine Frist, bis wann Sie klagen müssen, nennt das Gesetz dafür nicht. -/
theorem frage_saeumnisklage :
    Sozialklage67.saeumig ⟨⟨2027, 1, 4⟩, by decide⟩ true false ⟨2027, 4, 5⟩ = .ja ∧
    Sozialklage67.saeumig ⟨⟨2027, 1, 4⟩, by decide⟩ false false ⟨2027, 4, 5⟩ = .nein ∧
    Sozialklage67.klageErlaubt .leistungsanspruch false .ja = .ja := by
  decide +kernel

/-- **Frage:** Sie bekommen Pflegegeld der Stufe 2 und klagen auf Stufe 3. Können Sie dadurch die Stufe 2 verlieren?
    **Antwort:** Nein, in Österreich gilt: Was der Bescheid zuerkannt hat, gilt als anerkannt und wird während des Verfahrens weiter gezahlt (§ 71 Abs 2 ASGG).
    Nach der Rechtsprechung muss Ihnen das Gericht zumindest das zusprechen. Anders ist es, wenn die Versicherung während des Verfahrens wegen
    einer Änderung der Verhältnisse neu entscheidet (§ 71 Abs 3 ASGG). -/
theorem frage_pflegegeld_stufe_verlieren :
    Klagewirkung71.vorlaeufigWeiterZahlen .leistungsanspruch true false false = .besteht ∧
    Klagewirkung71.vorlaeufigWeiterZahlen .leistungsanspruch true true false = .ausgeschlossen := by
  decide

/-- **Frage:** Sie klagen gegen den Pensionsbescheid und verlieren. Müssen Sie die Kosten der Pensionsversicherung zahlen?
    **Antwort:** Nein, in Österreich trägt die Versicherung ihre Kosten selbst (§ 77 Abs 1 Z 1 ASGG). Haben Sie aber durch Mutwillen, Verschleppung oder
    Irreführung Kosten verursacht, können Sie diese nach Billigkeit zahlen müssen (§ 77 Abs 3 ASGG). Gerichtsgebühren fallen nicht an (§ 80 ASGG).
    Ihren eigenen Anwalt bekommen Sie nur ausnahmsweise ersetzt. -/
theorem frage_sozialklage_verloren_kosten :
    Sozialkosten77.versicherterErsetztTraegerkosten false = .ausgeschlossen ∧
    Sozialkosten77.versicherterErsetztTraegerkosten true = .besteht ∧
    Sozialkosten77.versicherterErhaeltKosten .gar false false = .nein ∧ Sozialkosten77.gebuehrenfrei false = true := by
  decide

/-- **Frage:** Müssen Sie in der Klage um Pflegegeld ausrechnen, wie viel Geld Ihnen zusteht?
    **Antwort:** Nein, in Österreich brauchen Sie einen bestimmten Geldbetrag nicht zu nennen (§ 82 Abs 3 ASGG). Sie müssen aber sagen, was Sie erreichen
    wollen, etwa eine höhere Stufe. Beim Insolvenz-Entgelt verlangt der Oberste Gerichtshof dagegen einen Betrag. -/
theorem frage_betrag_in_der_klage :
    Sozialverfahren75.geldbetragNoetig .leistungsanspruch = .nein ∧ Sozialverfahren75.geldbetragNoetig .insolvenzEntgelt = .ja := by
  decide

/-- **Frage:** Sie gewinnen in erster Instanz den Streit über Ihre Kündigung, der Arbeitgeber legt Berufung ein. Muss er Ihnen trotzdem schon
    das laufende Gehalt zahlen? **Antwort:** Ja, in Österreich hemmt die rechtzeitige Berufung gegen das erste Urteil die Vollstreckbarkeit nicht (§ 61 Abs 1
    Z 1 ASGG). Das gilt für das Gehalt aus Zeiten, in denen Sie gearbeitet haben, nicht für die Kündigungsentschädigung. Verlieren Sie später, zahlen
    Sie mit Zinsen zurück. Bei rückständigem Entgelt bei Beendigung kann das Gericht die Vollstreckung aufschieben (§ 61 Abs 4 ASGG). -/
theorem frage_berufung_arbeitgeber :
    Urteilswirkung61.wirktTrotzBerufung ⟨2027, 1, 1⟩ .fortbestandUndEntgelt false true true = .besteht ∧
    Urteilswirkung61.wirktTrotzBerufung ⟨2027, 1, 1⟩ .anderer false true true = .nichtGeregelt ∧
    Urteilswirkung61.rueckzahlungMoeglich .fortbestandUndEntgelt = true ∧
    Urteilswirkung61.vollstreckbarkeitGehemmt .rueckstandBeiBeendigung true .ja false = .ja := by
  decide +kernel

/-- **Frage:** Sie sollen zu viel erhaltene Pension zurückzahlen. Kann das Gericht Ihnen den Rückersatz erlassen?
    **Antwort:** Ja, in Österreich ganz oder zum Teil, oder Raten erlauben, wenn es berücksichtigungswürdige Umstände gibt (§ 89 Abs 4 ASGG). Dafür zählen
    vor allem Familie, Einkommen und Vermögen. Das Gericht darf das, muss es aber nicht. -/
theorem frage_rueckersatz_erlassen :
    Sozialurteil89.nachsichtMoeglich ⟨2027, 1, 1⟩ true .ja = .ja ∧ Sozialurteil89.nachsichtMoeglich ⟨2027, 1, 1⟩ true .nein = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.Sozialgericht
