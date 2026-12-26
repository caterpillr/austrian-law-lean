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
open AustrianLawLean.ArbVG.SeEntsendung217 (seEntsendeorgan Vertretungslage)
open AustrianLawLean.ArbVG.SeBeschluesse221 (seAbschlussbeschluss seVerhandlungsende)
open AustrianLawLean.ArbVG.SeVereinbarung228 (seMissbrauchVermutet)
open AustrianLawLean.ArbVG.SeBetriebsrat232 (seBrKraftGesetzes seBrDauerJahre seUeberpruefungstag)

/-- **Frage:** Wir sind 9 % der Belegschaft Ihrer künftigen SE in Österreich. Bekommen Sie trotzdem einen Sitz im besonderen
    Verhandlungsgremium?

    **Antwort:** Ja. Jeder Mitgliedstaat bekommt je angefangene 10 % einen Sitz, also auch für 9 % einen. -/
theorem frage_se_sitz_kleiner_anteil : seSitze 90 1000 = 1 ∧ seSitze 101 1000 = 2 := by decide

/-- **Frage:** In Ihrem Unternehmen gibt es keinen Betriebsrat. Kann trotzdem jemand in das besondere Verhandlungsgremium
    entsandt werden?

    **Antwort:** Ja. Seit August 2023 entsendet dann die zuständige gesetzliche Interessenvertretung der Arbeitnehmer. -/
theorem frage_se_ohne_betriebsrat :
    seEntsendeorgan (⟨false, false, false, false, 0, false⟩ : Vertretungslage) .unternehmen ⟨2026, 12, 1⟩
      = .organ .interessenvertretung := by decide

/-- **Frage:** Die Arbeitnehmervertreter stimmen mit 6 von 10 Stimmen dafür, die Mitbestimmung bei einer Verschmelzung zu senken.
    Ein Viertel der Arbeitnehmer ist bisher mitbestimmt. Ist das wirksam beschlossen?

    **Antwort:** Nein. Bei dieser Schwelle braucht es zwei Drittel der Stimmen, die zwei Drittel der Arbeitnehmer aus mindestens
    zwei Staaten vertreten. -/
theorem frage_se_minderung_sechs_von_zehn :
    seAbschlussbeschluss .verschmelzung true 250 1000 ⟨10, 6, 4, 1000, 600, 400, 2⟩ = .abgelehnt := by decide

/-- **Frage:** Die Verhandlungen über die Beteiligung laufen. Dürfen beide Seiten sie auf zwei Jahre verlängern?

    **Antwort:** Nein. Höchstens ein Jahr ab der Konstituierung des Gremiums. -/
theorem frage_se_verhandlungsdauer :
    seVerhandlungsende ⟨2026, 1, 15⟩ (some ⟨2028, 1, 15⟩) = ⟨2027, 1, 15⟩ := by decide +kernel

/-- **Frage:** Die Frist ist abgelaufen, keine Vereinbarung ist zustande gekommen und niemand hat den Abbruch beschlossen. Gibt es
    trotzdem einen SE-Betriebsrat?

    **Antwort:** Ja. Dann ist der SE-Betriebsrat kraft Gesetzes zu errichten. -/
theorem frage_se_ohne_vereinbarung : seBrKraftGesetzes false true false = true := by decide

/-- **Frage:** Ein Jahr und einen Tag nach der Eintragung werden Betriebe zusammengelegt. Vermutet das Gesetz dann noch einen
    Missbrauch der SE?

    **Antwort:** Nein. Die Vermutung gilt nur für Änderungen innerhalb eines Jahres nach der Eintragung. -/
theorem frage_se_missbrauch_nach_einem_jahr :
    seMissbrauchVermutet ⟨2026, 3, 1⟩ ⟨2027, 3, 2⟩ ja = nein := by decide

/-- **Frage:** Ihr SE-Betriebsrat wurde im März 2024 konstituiert. Wie lange dauert seine Tätigkeit regulär?

    **Antwort:** Fünf Jahre ab der Konstituierung. -/
theorem frage_se_br_fuenf_jahre : seBrDauerJahre ⟨2024, 3, 1⟩ = 5 := by decide

/-- **Frage:** Muss der gesetzliche SE-Betriebsrat schon vier Jahre nach seiner Konstituierung über neue Verhandlungen
    beschließen?

    **Antwort:** Nein. Nach dem ArbVG fällt der Beschluss erst nach fünf Jahren an, außer die Struktur ändert sich wesentlich. Die
    Richtlinie 2001/86/EG nennt vier Jahre. -/
theorem frage_se_ueberpruefung :
    seUeberpruefungstag ⟨2024, 3, 1⟩ = ⟨2029, 3, 1⟩ := by decide +kernel

end AustrianLawLean.Fragen.SeBetriebsrat
