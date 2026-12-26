import AustrianLawLean.ArbVG.EuropaSchluss202

/-!
# Fragen: Der Europäische Betriebsrat

Kurze Antworten zu §§ 173 bis 207 ArbVG. Jede Antwort folgt aus dem genannten Satz; vorausgesetzt ist, dass der
V. Teil des ArbVG auf das Unternehmen anzuwenden ist. Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.EuropaeischerBetriebsrat

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.AVG.Fristen hiding Datum
open AustrianLawLean.ArbVG.EuropaGruppe176
open AustrianLawLean.ArbVG.Verhandlungsgremium177
open AustrianLawLean.ArbVG.GremiumEnde183
open AustrianLawLean.ArbVG.EuropaVereinbarung189
open AustrianLawLean.ArbVG.EuropaSchluss202

/-- **Frage:** Der Konzern verlegt Arbeit von Österreich nach Tschechien. Ist das eine Sache für den
Europäischen Betriebsrat, auch wenn nur ein Staat Nachteile hat?

**Antwort:** Ja. Die Verlagerung von Tätigkeiten zwischen Mitgliedstaaten ist jedenfalls länderübergreifend. -/
theorem frage_ebr_verlagerung :
    arbvgLaenderuebergreifend false 1 1 nein true = ja := by decide

/-- **Frage:** In einem Staat arbeitet nur ein Prozent der Belegschaft. Bekommt er einen Sitz?

**Antwort:** Ja. Jeder angefangene Anteil von zehn Prozent gibt einen Sitz. -/
theorem frage_ebr_sitz_kleines_land :
    arbvgSitze 10 1000 = 1 ∧ arbvgSitze 0 1000 = 0 := by decide

/-- **Frage:** Eine Bank hält die Mehrheit der Stimmrechte an unserem Unternehmen. Gehören wir dadurch zu ihrer
Unternehmensgruppe?

**Antwort:** Nein, wenn die Mehrheit nur aus Anteilen stammt, die Kreditinstitute nach der
Fusionskontrollverordnung halten. -/
theorem frage_ebr_bankanteile :
    arbvgBeherrscht ⟨5, 0, 0, 100, 80, 0, 100, 80⟩ nein ja true false = nein := by decide

/-- **Frage:** Kann ein Gewerkschaftssekretär ohne Betriebsratsmandat in den Europäischen Betriebsrat entsendet
werden?

**Antwort:** Nein. Ins besondere Verhandlungsgremium, das die Vereinbarung aushandelt, kann er aber. -/
theorem frage_ebr_gewerkschaftssekretaer :
    arbvgEntsendbar193 (.verbandsvertreter false) = false ∧ arbvgEntsendbar179 (.verbandsvertreter false) = true := by
  decide

/-- **Frage:** Die Konzernleitung verhandelt nach einem Antrag einfach nicht. Kommt der Europäische Betriebsrat
trotzdem?

**Antwort:** Ja. Beginnt sie nicht binnen sechs Monaten, ist er nach dem Gesetz zu errichten. -/
theorem frage_ebr_kommt_bei_saeumiger_leitung :
    arbvgBetriebsratKraftGesetzes kalender2026 ⟨some ⟨2026, 3, 10⟩, none, false, false, none, none, false⟩
      ⟨2026, 9, 11⟩ = true := by decide +kernel

/-- **Frage:** Das Verhandlungsgremium hat die Verhandlungen beendet. Können wir nächstes Jahr neu beantragen?

**Antwort:** Nein, erst zwei Jahre nach dem Beschluss, außer Leitung und Gremium haben eine kürzere Frist
vereinbart. -/
theorem frage_ebr_neuer_antrag :
    arbvgNeuerAntrag ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ none = nein ∧
    arbvgNeuerAntrag ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ (some ⟨2027, 1, 1⟩) = ja := by decide

/-- **Frage:** Ich sitze im Europäischen Betriebsrat. Darf ich den österreichischen Betriebsräten berichten, die
nach der Vereinbarung zu informieren sind?

**Antwort:** Ja, ihnen gegenüber gilt die Verschwiegenheit nicht. Gegenüber anderen gilt sie auch nach Ende des
Mandats. -/
theorem frage_ebr_berichten :
    arbvgVerschwiegenheit .betriebsratMitglied true true = false ∧
    arbvgVerschwiegenheit .betriebsratMitglied false true = true := by decide

/-- **Frage:** Jemand bricht die Verschwiegenheit. Wird er von Amts wegen bestraft?

**Antwort:** Nein. Nötig ist ein Strafantrag der zentralen Leitung binnen sechs Wochen ab Kenntnis von Tat und
Täter. -/
theorem frage_ebr_strafantrag :
    arbvgVerfolgbar207 kalender2026 .p204abs1 .zentraleLeitung ⟨2026, 6, 1⟩ ⟨2026, 7, 13⟩ = true ∧
    arbvgVerfolgbar207 kalender2026 .p204abs1 .gremium ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = false := by decide +kernel

end AustrianLawLean.Fragen.EuropaeischerBetriebsrat
