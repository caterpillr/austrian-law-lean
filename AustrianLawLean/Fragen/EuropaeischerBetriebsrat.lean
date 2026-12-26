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

**Antwort:** Ja, wenn es ein EU- oder EWR-Staat ist. Jeder angefangene Anteil von zehn Prozent gibt einen Sitz. -/
theorem frage_ebr_sitz_kleines_land :
    arbvgSitze 10 1000 = some 1 ∧ arbvgSitze 0 1000 = some 0 := by decide

/-- **Frage:** Eine Bank hält die Mehrheit der Stimmrechte an unserem Unternehmen. Gehören wir dadurch zu ihrer
Unternehmensgruppe?

**Antwort:** Nicht unbedingt. Meist kommt es darauf an, wozu die Bank die Anteile hält. Hält sie sie nur
vorübergehend zum Weiterverkauf und steuert damit nicht das Geschäft, gehören Sie dadurch nicht zur Gruppe. Sonst
kann auch eine Bank herrschen. -/
theorem frage_ebr_bankanteile :
    arbvgBeherrscht ⟨5, 0, 0, 100, 80, 0, 100, 80, 0⟩ nein ja true false = nein ∧
    arbvgBeherrscht ⟨5, 0, 0, 100, 80, 0, 100, 80, 0⟩ nein ja false false = ja := by decide

/-- **Frage:** Ich bin Gewerkschaftssekretär ohne Betriebsratsmandat. Kann ich in den Europäischen Betriebsrat
entsendet werden?

**Antwort:** Nicht unbedingt. Entsteht der Europäische Betriebsrat ohne Vereinbarung kraft Gesetzes, dann nur, wenn
Sie selbst Betriebsratsmitglied sind. Gibt es eine Vereinbarung, kommt es auf deren Inhalt an. In das Gremium, das
verhandelt, können Sie entsendet werden. -/
theorem frage_ebr_gewerkschaftssekretaer :
    arbvgEntsendbar193 ja false (.berufsvereinigung false) = nein ∧
    arbvgEntsendbar193 nein false (.berufsvereinigung false) = offen ∧
    arbvgEntsendbar179 (.berufsvereinigung false) = true := by decide

/-- **Frage:** Die Konzernleitung verhandelt nach einem Antrag einfach nicht. Kommt der Europäische Betriebsrat
trotzdem?

**Antwort:** Ja, wenn der Antrag wirksam war, also von mindestens 100 Beschäftigten aus mindestens zwei Staaten
kam. Beginnt die Leitung nicht binnen sechs Monaten, ist er zu errichten. Anders ist es, wenn das
Verhandlungsgremium beschlossen hat, nicht zu verhandeln. -/
theorem frage_ebr_kommt_bei_saeumiger_leitung :
    arbvgAntragWirksam ⟨true, 100, 2, 2⟩ = true ∧
    arbvgBetriebsratKraftGesetzes kalender2026 ⟨some ⟨2026, 3, 10⟩, none, false, false, none, none, false⟩
      ⟨2026, 9, 11⟩ = ja ∧
    arbvgBetriebsratKraftGesetzes kalender2026 ⟨some ⟨2026, 3, 10⟩, none, false, false, none, none, true⟩
      ⟨2026, 9, 11⟩ = nein := by decide +kernel

/-- **Frage:** Das Verhandlungsgremium hat die Verhandlungen beendet. Können wir nächstes Jahr neu beantragen?

**Antwort:** Nein, erst zwei Jahre nach dem Beschluss, außer Leitung und Gremium haben eine kürzere Frist
vereinbart. -/
theorem frage_ebr_neuer_antrag :
    arbvgNeuerAntrag ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ none = nein ∧
    arbvgNeuerAntrag ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ (some ⟨2027, 1, 1⟩) = ja := by decide

/-- **Frage:** Ich sitze im Europäischen Betriebsrat. Darf ich den österreichischen Betriebsräten berichten, die
nach der Vereinbarung zu informieren sind?

**Antwort:** Ja, ihnen gegenüber gilt die Verschwiegenheit nicht. Gegenüber anderen müssen Sie Geschäfts- und
Betriebsgeheimnisse und vertrauliche persönliche Angelegenheiten für sich behalten, auch nach Ende Ihres
Mandats. -/
theorem frage_ebr_berichten :
    arbvgVerschwiegenheit .betriebsratMitglied true true = false ∧
    arbvgVerschwiegenheit .betriebsratMitglied false true = true := by decide

/-- **Frage:** Jemand bricht die Verschwiegenheit. Wird er von Amts wegen bestraft?

**Antwort:** Nein. Außer bei Taten, die vor ein Gericht gehören, braucht es einen Strafantrag der zentralen Leitung
binnen sechs Wochen ab Kenntnis von Tat und Täter. -/
theorem frage_ebr_strafantrag :
    arbvgHoechststrafe true false false = none ∧
    arbvgAntragsErfordernisErfuellt207 kalender2026 .p204abs1 .zentraleLeitung ⟨2026, 6, 1⟩ ⟨2026, 7, 13⟩ = true ∧
    arbvgAntragsErfordernisErfuellt207 kalender2026 .p204abs1 .gremium ⟨2026, 6, 1⟩ ⟨2026, 6, 2⟩ = false := by
  decide +kernel

end AustrianLawLean.Fragen.EuropaeischerBetriebsrat
