import AustrianLawLean.SbgGVBG.Entgeltfortzahlung
import AustrianLawLean.SbgGVBG.Urlaub
import AustrianLawLean.SbgGVBG.Ende
import AustrianLawLean.StmkGVBG.Entgeltfortzahlung
import AustrianLawLean.StmkGVBG.Urlaub
import AustrianLawLean.StmkGVBG.Ende

/-!
# Fragen: Krankheit, Urlaub und Abfertigung bei Salzburger und steirischen Gemeinde-Vertragsbediensteten

Beispielfragen an die Module zu Entgeltfortzahlung, Urlaub und Ende des Dienstverhältnisses. Die Antworten gelten im Modell
(siehe Dateikopf der Module) und für die dort genannten Fassungen; die steirischen nicht für Städte mit eigenem Statut
(§ 1 Abs 1 GVBG). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindeBediensteteBezug

/-! ## Krankheit -/

open AustrianLawLean.StmkGVBG.Entgeltfortzahlung in
/-- **Frage:** Sie arbeiten seit sieben Jahren bei einer steirischen Gemeinde und werden im Jänner 2027 ohne eigenes
Verschulden krank. Bekommen Sie sechs Monate lang Ihr volles Monatsentgelt?
    **Antwort:** Nein, drei Monate lang. Das gilt ab fünf und unter zehn Dienstjahren. Danach bekommen Sie noch einmal drei
    Monate lang einen Zuschuss von 49 Prozent. -/
theorem frage_stmk_krankheit_sieben_jahre :
    fortzahlung ⟨2027, 1, 11⟩ .krankheit 2500 84 .nein ⟨false, 0, 0⟩ false = some (.bis (.monate 3) 2 none) := by
  decide

open AustrianLawLean.SbgGVBG.Entgeltfortzahlung in
/-- **Frage:** Sie werden als Vertragsbedienstete oder Vertragsbediensteter einer Salzburger Gemeinde zehn Tage nach
Dienstantritt krank. Bekommen Sie weiter Ihr Monatsentgelt?
    **Antwort:** Nein. Bei Krankheit gibt es den Anspruch „frühestens 14 Tage nach Dienstantritt“. Hätten Sie einen Unfall gehabt,
    bekämen Sie das Entgelt weiter. -/
theorem frage_sbg_krank_nach_zehn_tagen :
    anspruch ⟨2027, 3, 11⟩ .krankheit 10 0 .nein = some .keiner ∧
    anspruch ⟨2027, 3, 11⟩ .unfall 10 0 .nein = some (.kalendertage 42) := by
  decide

open AustrianLawLean.SbgGVBG.Entgeltfortzahlung in
/-- **Frage:** Sie fehlen als Vertragsbedienstete einer Salzburger Gemeinde seit 300 Tagen wegen Krankheit und werden erst
jetzt verständigt, dass Ihr Dienstverhältnis endet. Endet es schon mit dem 365. Tag?
    **Antwort:** Nein, frühestens mit dem 395. Tag. Nach der Verständigung müssen noch mindestens 95 weitere Verhinderungstage
    vergehen. -/
theorem frage_sbg_spaete_verstaendigung : endeTag (some 300) false = some 395 := by decide

/-! ## Urlaub -/

open AustrianLawLean.StmkGVBG.Urlaub in
/-- **Frage:** Sie arbeiten bei einer steirischen Gemeinde und werden am 1. Juli 2028 43 Jahre alt. Haben Sie schon im Jahr 2028
240 Stunden Urlaub?
    **Antwort:** Nein, erst ab 2029. Im Jahr 2028 sind es 200 Stunden. -/
theorem frage_stmk_urlaub_geburtstag_juli : jahresausmass 2028 ⟨1985, 7, 1⟩ 0 = some 200 ∧
    jahresausmass 2029 ⟨1985, 7, 1⟩ 0 = some 240 := by decide

open AustrianLawLean.SbgGVBG.Urlaub in
/-- **Frage:** Sie haben als Gemeindebedienstete in Salzburg Ihren Urlaub aus 2026 bis Ende 2027 nicht verbraucht, und die
Gemeinde hat Sie nie dazu aufgefordert. Ist der Urlaub im Jänner 2028 verfallen?
    **Antwort:** Nein. „Der Verfall tritt nicht ein“, wenn die Gemeinde nicht rechtzeitig und nachweislich darauf hingewirkt hat,
    dass Sie den Urlaub nehmen. -/
theorem frage_sbg_kein_verfall_ohne_hinweis :
    verfallen ⟨2028, 1, 15⟩ 2026 false none none .nein = some .nein := by decide

open AustrianLawLean.StmkGVBG.Urlaub in
/-- **Frage:** Sie haben als Gemeindebedienstete in der Steiermark Ihren Urlaub aus 2027 bis Ende 2028 nicht verbraucht, und
die Gemeinde hat Sie nicht darauf hingewiesen. Ist er im Jahr 2029 verfallen?
    **Antwort:** Offen für die ersten vier Wochen: Nach dem steirischen Gesetz ja, nach dem Europäischen Gerichtshof verfällt
    dieser Urlaub ohne Hinweis nicht. Der Urlaub darüber hinaus ist verfallen. Verlangen Sie die vier Wochen schriftlich und
    berufen Sie sich auf das Urteil C-684/16; die Arbeiterkammer kann Sie dabei beraten. -/
theorem frage_stmk_verfall_ohne_aufklaerung :
    verfallen 2027 false 0 true .nein ⟨2029, 1, 15⟩ = some .offen ∧
    verfallen 2027 false 0 false .nein ⟨2029, 1, 15⟩ = some .ja := by decide +kernel

/-! ## Ende des Dienstverhältnisses -/

open AustrianLawLean.StmkGVBG.Ende in
/-- **Frage:** Sie treten ohne wichtigen Grund aus dem Dienst einer steirischen Gemeinde aus. Bekommen Sie Geld für den
nicht verbrauchten Urlaub dieses Jahres?
    **Antwort:** Offen. Das steirische Gesetz sagt Nein, der Europäische Gerichtshof hält aber eine sehr ähnliche Regel im
    Urlaubsgesetz für unionsrechtswidrig. Dort bekommt man seither den Ersatz für vier Wochen. Verlangen Sie die Zahlung
    schriftlich bei der Gemeinde und lassen Sie sich beraten, etwa bei der Arbeiterkammer. -/
theorem frage_stmk_austritt_urlaubsersatz :
    ersatzJahr ⟨2027, 6, 30⟩ (.austritt false) false 200 0 181 365 = some .unionsrechtOffen := by decide

open AustrianLawLean.SbgGVBG.Ende in
/-- **Frage:** Sie sind 1998 in den Dienst einer Salzburger Gemeinde eingetreten, bekommen ein Kind und kündigen drei
Monate nach der Geburt. Haben Sie Anspruch auf Abfertigung?
    **Antwort:** Ja, die Frist von sechs Monaten nach der Geburt ist gewahrt. Voraussetzung ist, dass für dieses Kind noch keine
    Abfertigung genommen wurde und kein Anspruch des anderen Elternteils vorgeht. Sie dürfen beim Ausscheiden auch kein weiteres
    Dienstverhältnis zu Bund, Land oder Gemeinde haben. -/
theorem frage_sbg_abfertigung_nach_geburt :
    innerhalbSechsMonate ⟨2027, 1, 10⟩ ⟨2027, 4, 10⟩ = .ja ∧
    abfertigungDemGrunde ⟨2027, 9, 30⟩ ⟨1998, 4, 1⟩ 354 .kuendigungDienstnehmer .ja false = some .ja := by
  decide +kernel

open AustrianLawLean.SbgGVBG.Ende in
/-- **Frage:** Ihr Dienstverhältnis bei einer Salzburger Gemeinde hat erst 2005 begonnen. Bekommen Sie nach der Geburt
eines Kindes die Abfertigung, die es für ältere Dienstverträge gibt?
    **Antwort:** Nein, in der Regel nicht: Für Dienstverhältnisse ab 2003 gilt die Betriebliche Mitarbeitervorsorge. Anders ist
    es, wenn Ihr Dienstverhältnis unmittelbar an eine vor 2003 begonnene Ausbildung bei der Gemeinde angeschlossen hat. -/
theorem frage_sbg_abfertigung_ab_2003 :
    abfertigungDemGrunde ⟨2027, 9, 30⟩ ⟨2005, 4, 1⟩ 270 .kuendigungDienstnehmer .ja false = none ∧
    abfertigungDemGrunde ⟨2027, 9, 30⟩ ⟨2005, 4, 1⟩ 270 .kuendigungDienstnehmer .ja true = some .ja := by decide

open AustrianLawLean.StmkGVBG.Ende in
/-- **Frage:** Eine steirische Gemeinde kündigt Sie nach zwölf Dienstjahren, und es liegt kein Grund vor, der die
Abfertigung ausschließt. Bekommen Sie vier Monatsentgelte Abfertigung?
    **Antwort:** Ja, wenn die Kündigung wirksam ist. Zwischen zehn und fünfzehn Dienstjahren ist es das Vierfache des letzten
    Monatsentgelts samt Kinderzulage. -/
theorem frage_stmk_abfertigung_zwoelf_jahre :
    abfertigungDemGrunde ⟨2027, 6, 30⟩ 144 (.kuendigungDienstgeber false) .nein false = some .ja ∧
    vielfaches 144 = some 4 := by decide

end AustrianLawLean.Fragen.GemeindeBediensteteBezug
