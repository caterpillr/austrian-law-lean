import AustrianLawLean.ArbVG.SeSitze215
import AustrianLawLean.ArbVG.SeEntsendung217
import AustrianLawLean.ArbVG.SeBeschluesse221
import AustrianLawLean.ArbVG.SeVereinbarung228
import AustrianLawLean.ArbVG.SeBetriebsrat232

/-!
# Fragen: Der SE-Betriebsrat in der Europäischen Gesellschaft

Fassung: ArbVG (`10008329`), RIS, geltende Fassung am 26. Dezember 2026. Die Antworten gelten im Modell der angeführten Module.
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: ArbVG: acht Fragen zum SE-Betriebsrat (§§ 216, 218, 221, 226, 229, 232, 237, 243) | `frage_se_verhandlungsdauer`, `frage_se_ohne_vereinbarung`

namespace AustrianLawLean.Fragen.SeBetriebsrat

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ArbVG.SeSitze215 (seSitze)
open AustrianLawLean.ArbVG.SeEntsendung217 (seEntsendeorgan seKandidatGremium Vertretungslage)
open AustrianLawLean.ArbVG.SeBeschluesse221 (seAbschlussbeschluss seVerhandlungsende)
open AustrianLawLean.ArbVG.SeVereinbarung228 (seMissbrauchVermutet seMissbrauch)
open AustrianLawLean.ArbVG.SeBetriebsrat232 (seBrKraftGesetzes seBrDauer seUeberpruefungstag)

/-- **Frage:** In Österreich arbeiten nur 9 % der Belegschaft Ihrer künftigen SE. Bekommt Österreich trotzdem einen Sitz im
    besonderen Verhandlungsgremium?

    **Antwort:** Ja. Jeder Mitgliedstaat bekommt je angefangene 10 % der Belegschaft einen Sitz, also auch für 9 % einen. -/
theorem frage_se_sitz_kleiner_anteil : seSitze 90 1000 = some 1 ∧ seSitze 101 1000 = some 2 := by decide

/-- **Frage:** Weder in Ihrem Unternehmen noch in Ihrer Unternehmensgruppe gibt es in Österreich einen Betriebsrat. Kann trotzdem
    jemand in das besondere Verhandlungsgremium entsandt werden?

    **Antwort:** Ja. Seit August 2023 entsendet dann die zuständige gesetzliche Interessenvertretung der Arbeitnehmer. Sie kann
    aber nach dem Wortlaut nur Leute der freiwilligen Berufsvereinigung der Arbeitnehmer schicken. -/
theorem frage_se_ohne_betriebsrat :
    seEntsendeorgan (⟨false, false, false, false, 0, false⟩ : Vertretungslage) .unternehmen ⟨2026, 12, 1⟩
      = .organ .interessenvertretung ∧ seKandidatGremium false true = true := by decide

/-- **Frage:** Die Arbeitnehmervertreter stimmen mit 6 von 10 Stimmen dafür, die Mitbestimmung bei einer Verschmelzung zu senken.
    Ein Viertel der Arbeitnehmer ist bisher mitbestimmt. Ist das wirksam beschlossen?

    **Antwort:** Nein. Bei dieser Schwelle braucht es zwei Drittel der Stimmen, die zwei Drittel der Arbeitnehmer aus mindestens
    zwei Staaten vertreten. -/
theorem frage_se_minderung_sechs_von_zehn :
    seAbschlussbeschluss .verschmelzung true 250 1000 ⟨10, 6, 4, 1000, 600, 400, 2⟩ = .abgelehnt := by decide

/-- **Frage:** Die Verhandlungen über die Beteiligung laufen. Dürfen beide Seiten sie auf zwei Jahre verlängern?

    **Antwort:** Nein. Höchstens ein Jahr ab der Konstituierung des Gremiums. -/
theorem frage_se_verhandlungsdauer :
    seVerhandlungsende ⟨2026, 1, 15⟩ (some ⟨2028, 1, 15⟩) = some ⟨2027, 1, 15⟩ := by decide +kernel

/-- **Frage:** Die Frist ist abgelaufen, keine Vereinbarung ist zustande gekommen und niemand hat den Abbruch beschlossen. Gibt es
    trotzdem einen SE-Betriebsrat?

    **Antwort:** Ja. Dann ist der SE-Betriebsrat kraft Gesetzes zu errichten. -/
theorem frage_se_ohne_vereinbarung : seBrKraftGesetzes false true false false = true := by decide

/-- **Frage:** Ein Jahr und einen Tag nach der Eintragung werden Betriebe zusammengelegt. Ist damit kein Missbrauch der SE mehr
    möglich?

    **Antwort:** Nein, möglich ist er weiter. Vermutet wird er dann nicht mehr. Ist die Änderung geeignet, Ihnen Rechte zu
    entziehen, liegt Missbrauch vor, und es ist neu zu verhandeln. -/
theorem frage_se_missbrauch_nach_einem_jahr :
    seMissbrauchVermutet ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ ja = nein ∧ seMissbrauch nein nein ja = ja := by decide

/-- **Frage:** Ihr SE-Betriebsrat wurde im März 2024 konstituiert. Dauert seine Tätigkeit in jedem Fall fünf Jahre?

    **Antwort:** Nicht unbedingt. Beruht er auf einer Vereinbarung, gilt die dort festgelegte Dauer. Entstand er kraft Gesetzes,
    sind es fünf Jahre. -/
theorem frage_se_br_fuenf_jahre :
    seBrDauer false false ⟨2024, 3, 1⟩ = some 5 ∧ seBrDauer true false ⟨2024, 3, 1⟩ = none := by decide

/-- **Frage:** Muss der gesetzliche SE-Betriebsrat schon vier Jahre nach seiner Konstituierung über neue Verhandlungen
    beschließen?

    **Antwort:** Nein. Nach dem ArbVG fällt der Beschluss erst nach fünf Jahren an, außer die Struktur ändert sich wesentlich. Die
    Richtlinie 2001/86/EG nennt vier Jahre. -/
theorem frage_se_ueberpruefung :
    seUeberpruefungstag ⟨2024, 3, 1⟩ = some ⟨2029, 3, 1⟩ := by decide +kernel

end AustrianLawLean.Fragen.SeBetriebsrat
