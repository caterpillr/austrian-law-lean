import AustrianLawLean.LAG.Wirtschaftsmitwirkung
import AustrianLawLean.LAG.Mandatsausuebung
import AustrianLawLean.LAG.SozialeMitwirkung

/-!
# Fragen: Mitbestimmung in Land- und Forstwirtschaft

Beispielfragen an die Module `LAG/` zu den §§ 341 bis 345 und 357 bis 366 LAG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandarbeitMitbestimmung

open AustrianLawLean.Grundlagen
open AustrianLawLean.LAG

/-! ## Zustimmung und Information -/

/-- **Frage:** Unser Gutsbetrieb in Österreich mit Betriebsrat will eine Disziplinarordnung einführen. Geht das ohne Zustimmung des Betriebsrats?
    **Antwort:** Nein. Die Einführung einer betrieblichen Disziplinarordnung braucht zu ihrer Rechtswirksamkeit die Zustimmung des Betriebsrats (§ 343 Abs 1 Z 1 LAG). -/
theorem frage_disziplinarordnung :
    SozialeMitwirkung.lag_zustimmungErforderlich .disziplinarordnung = .ja := by decide

/-- **Frage:** In unserem Forstbetrieb in Österreich mit dauernd 35 Beschäftigten will der Betriebsrat eine Betriebsvereinbarung über die Vergabe von Dienstwohnungen. Ist das möglich?
    **Antwort:** Nein. Richtlinien für die Vergabe von Werk- und Dienstwohnungen sind erst in Betrieben mit dauernd mehr als 35 Beschäftigten Gegenstand einer Betriebsvereinbarung (§ 345 Abs 3 LAG). -/
theorem frage_dienstwohnungen :
    SozialeMitwirkung.lag_bvGegenstand .dienstwohnungen 35 ⟨2027, 1, 1⟩ = .nein := by decide

/-- **Frage:** Unser landwirtschaftlicher Betrieb in Österreich hat dauernd 60 Beschäftigte und die Bilanz wurde der Steuerbehörde am 7. Juni 2027 vorgelegt. Darf der Betriebsrat bis 7. Juli die Abschrift erwarten?
    **Antwort:** Ja. Ab 50 dauernd Beschäftigten ist die Abschrift mit Gewinn- und Verlustausweis spätestens einen Monat nach der Vorlage an die Steuerbehörde zu übermitteln (§ 357 Abs 3 LAG). -/
theorem frage_bilanz :
    Wirtschaftsmitwirkung.lag_bilanzRechtzeitig 60 ⟨2027, 6, 7⟩ ⟨2027, 7, 7⟩ = .ja ∧
      Wirtschaftsmitwirkung.lag_bilanzRechtzeitig 60 ⟨2027, 6, 7⟩ ⟨2027, 7, 8⟩ = .nein := by decide +kernel

/-- **Frage:** Unsere Genossenschaft in Österreich hat dauernd 30 Beschäftigte und einen Aufsichtsrat. Hat der Betriebsrat einen Sitz darin?
    **Antwort:** Nein. Bei Genossenschaften gilt die Mitwirkung im Aufsichtsrat erst ab dauernd 40 Beschäftigten (§ 359 Abs 7 LAG). -/
theorem frage_genossenschaft_aufsichtsrat :
    Wirtschaftsmitwirkung.lag_aufsichtsratsMitwirkung .genossenschaft true 30 = .nein := by decide

/-! ## Freistellung -/

/-- **Frage:** Ich bin Betriebsrat in einem Forstbetrieb in Österreich mit dauernd zwölf Beschäftigten und will drei Wochen zu einer Gewerkschaftsschulung. Bekomme ich dafür weiter Lohn?
    **Antwort:** Nein. In Betrieben mit dauernd weniger als 20 Beschäftigten besteht die Bildungsfreistellung nur gegen Entfall des Entgelts (§ 365 Abs 1 LAG). Anspruch auf die Freistellung selbst haben Sie trotzdem. -/
theorem frage_schulung_kleinbetrieb :
    Mandatsausuebung.lag_freistellungBezahlt 12 = false := by decide

/-- **Frage:** Wir sind in Österreich ein landwirtschaftlicher Betrieb mit 160 Beschäftigten und der Betriebsrat beantragt eine Freistellung. Muss ein Mitglied mit Entgelt freigestellt werden?
    **Antwort:** Ja. In Betrieben mit mehr als 150 Beschäftigten ist auf Antrag ein Mitglied des Betriebsrats unter Fortzahlung des Entgelts freizustellen (§ 364 Abs 1 LAG). Bei getrennten Betriebsräten zählt die jeweilige Gruppe. -/
theorem frage_freistellung_160 :
    Mandatsausuebung.lag_freistellungen 160 true = 1 ∧ Mandatsausuebung.lag_freistellungen 150 true = 0 := by decide

end AustrianLawLean.Fragen.LandarbeitMitbestimmung
