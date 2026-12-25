import AustrianLawLean.TirGVBG.Entgeltfortzahlung
import AustrianLawLean.TirGVBG.Urlaub
import AustrianLawLean.TirGVBG.Ende

/-!
# Fragen: Krankheit, Urlaub und Ende bei Tiroler Gemeinde-Vertragsbediensteten

Beispielfragen an die Module zu Entgeltfortzahlung, Urlaub und Ende des Dienstverhältnisses nach dem G-VBG 2012. Die
Antworten gelten im Modell (siehe Dateikopf der Module), für die dort genannten Fassungen und nicht für die Stadt Innsbruck.
Für Urlaub und Ende von pädagogischen Fachkräften, Assistenz-, Schulassistenz- und Freizeitpädagogik-Kräften gelten
zusätzlich eigene Regeln (§§ 104, 111, 113, 114), die hier nicht geprüft sind.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindeBediensteteTirol

/-! ## Krankheit -/

open AustrianLawLean.TirGVBG.Entgeltfortzahlung in
/-- **Frage:** Sie arbeiten seit sieben Jahren bei einer Tiroler Gemeinde und werden im Jänner 2027 ohne eigenes Verschulden
krank. Bekommen Sie 182 Tage lang Ihr volles Monatsentgelt?
    **Antwort:** Nein, 91 Kalendertage lang (ab fünf und unter zehn Dienstjahren). Danach gibt es noch einmal 91 Tage lang die
    Hälfte. **Annahmen:** keine früheren Dienstzeiten anzurechnen (§ 70 Abs 9) und keine Fortsetzung einer früheren Erkrankung (Abs 5). -/
theorem frage_tir_krankheit_sieben_jahre :
    fortzahlung ⟨2027, 1, 11⟩ .krankheit 2500 84 .nein = some (.bis 91) ∧
    bezugAnTag 91 92 false false = .halb ∧ bezugAnTag 91 183 false false = .keine := by
  decide

open AustrianLawLean.TirGVBG.Entgeltfortzahlung in
/-- **Frage:** Ihr Krankenstand dauert ein Jahr und Ihre Tiroler Gemeinde verständigt Sie erst sieben Wochen vor Ablauf, dass Ihr
Dienstverhältnis endet. Endet es dann trotzdem am Ablauftag?
    **Antwort:** Nein. Bei verspäteter Verständigung endet es erst drei Monate nach ihr (sofern Sie dienstunfähig sind, keine
    zumutbare andere Aufgabe möglich war, Sie nicht begünstigt behindert sind, Sie den Dienst nicht wieder antreten und keine Verlängerung vereinbart wird).
    Beispiel: Ablauf 29. Februar 2028, Verständigung am 10. Jänner 2028, Ende am 10. April 2028. -/
theorem frage_tir_spaete_verstaendigung :
    endeAbs8 ⟨2028, 2, 29⟩ true false false .ja .nein (some ⟨2028, 1, 10⟩) .nichtBeguenstigt = .nachVerstaendigung ⟨2028, 4, 10⟩ := by
  decide +kernel

/-! ## Urlaub -/

open AustrianLawLean.TirGVBG.Urlaub in
/-- **Frage:** Sie arbeiten bei einer Tiroler Gemeinde und werden am 20. Dezember 2027 43 Jahre alt. Haben Sie 2027 schon 240 Urlaubsstunden?
    **Antwort:** Ja. Es zählt das Kalenderjahr, in dem das 43. Lebensjahr vollendet wird, auch wenn das erst im Dezember ist
    (Vollzeit, Dienstverhältnis das ganze Jahr, kein Altfall nach § 150). -/
theorem frage_tir_urlaub_dezember :
    jahresausmass 2027 ⟨1984, 12, 20⟩ 0 .nein = some 240 := by
  decide

open AustrianLawLean.TirGVBG.Urlaub in
/-- **Frage:** Sie sind bei einer Tiroler Gemeinde und haben Ihren Urlaub 2027 bis Ende 2028 nicht verbraucht, und Ihre Gemeinde hat Sie nie dazu aufgefordert.
Ist er verfallen?
    **Antwort:** Nein. Ohne rechtzeitiges und unmissverständliches Hinwirken des Dienstgebers verfällt er nicht. -/
theorem frage_tir_verfall_ohne_hinweis :
    verfallen 2027 false 0 true .nein ⟨2029, 2, 1⟩ = some .nein := by
  decide +kernel

/-! ## Ende -/

open AustrianLawLean.TirGVBG.Ende in
/-- **Frage:** Sie treten bei einer Tiroler Gemeinde ohne wichtigen Grund aus (Ende am 1. Juli 2027). Verlieren Sie den Geldersatz für den noch offenen Urlaub des
Jahres?
    **Antwort:** Nein, der anteilige offene Urlaub wird abgegolten. Zu viel verbrauchten Urlaub müssen Sie dagegen
    zurückzahlen. -/
theorem frage_tir_austritt :
    ersatzJahr ⟨2027, 7, 1⟩ (.austritt false) 200 0 182 365 = some (.anteil (200 * 182) (200 * 365)) ∧
    rueckzahlung (.austritt false) = true := by
  decide

open AustrianLawLean.TirGVBG.Ende in
/-- **Frage:** Ihr Dienstverhältnis bei einer Tiroler Gemeinde hat im Jahr 2000 begonnen, und Sie kündigen 2027 selbst, ohne Kind, Heirat oder eingetragene Partnerschaft, Karenz,
Teilzeit nach Mutterschutz oder Elternkarenzrecht, Pension und ohne das Alter nach § 151 Abs 5 erreicht zu haben. Bekommen
Sie eine Abfertigung?
    **Antwort:** Nein. -/
theorem frage_tir_abfertigung_eigenkuendigung :
    abfertigungDemGrunde ⟨2027, 3, 31⟩ ⟨2000, 1, 1⟩ 326 .kuendigungDienstnehmer .nein false false false = some .nein := by
  decide

open AustrianLawLean.TirGVBG.Ende in
/-- **Frage:** Sie sind seit dem Jahr 2010 bei einer Tiroler Gemeinde. Bekommen Sie beim Ausscheiden eine Abfertigung nach der
Übergangsregel des § 151 G-VBG?
    **Antwort:** Nein. § 151 betrifft Dienstverhältnisse, die vor dem 1. Juli 2003 begonnen haben. Ihre Abfertigung richtet sich
    nach § 98 G-VBG, also nach dem BMSVG (Betriebliche Vorsorgekasse). -/
theorem frage_tir_abfertigung_neu :
    abfertigungDemGrunde ⟨2027, 3, 31⟩ ⟨2010, 1, 1⟩ 200 (.entlassung false) .nein false false false = none := by
  decide

end AustrianLawLean.Fragen.GemeindeBediensteteTirol
