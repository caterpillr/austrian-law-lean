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
    **Antwort:** Nein, nur 91 Kalendertage lang. Danach bekommen Sie noch einmal 91 Tage lang die Hälfte. Das gilt ohne frühere
    anrechenbare Dienstzeiten und wenn es keine Fortsetzung einer früheren Krankheit ist. -/
theorem frage_tir_krankheit_sieben_jahre :
    fortzahlung ⟨2027, 1, 11⟩ .krankheit 2500 84 .nein = some (.bis 91) ∧
    bezugAnTag 91 92 false false = .halb ∧ bezugAnTag 91 183 false false = .keine := by
  decide

open AustrianLawLean.TirGVBG.Entgeltfortzahlung in
/-- **Frage:** Ihr Krankenstand dauert ein Jahr und Ihre Tiroler Gemeinde verständigt Sie erst sieben Wochen vor Ablauf, dass Ihr
Dienstverhältnis endet. Endet es dann trotzdem am Ablauftag?
    **Antwort:** Nein, erst drei Monate nach der Verständigung. Läuft das Jahr am 29. Februar 2028 ab und kommt die Nachricht am
    10. Jänner 2028, endet es am 10. April 2028. Das gilt, wenn Sie dienstunfähig und nicht begünstigt behindert sind und keine
    andere zumutbare Aufgabe möglich war. Treten Sie vorher den Dienst wieder an oder vereinbaren Sie eine Verlängerung, endet es nicht. -/
theorem frage_tir_spaete_verstaendigung :
    endeAbs8 ⟨2028, 2, 29⟩ .krankheit false false .ja .nein (some ⟨2028, 1, 10⟩) .nichtBeguenstigt = .nachVerstaendigung ⟨2028, 4, 10⟩ := by
  decide +kernel

/-! ## Urlaub -/

open AustrianLawLean.TirGVBG.Urlaub in
/-- **Frage:** Sie arbeiten bei einer Tiroler Gemeinde und werden am 20. Dezember 2027 43 Jahre alt. Haben Sie 2027 schon 240 Urlaubsstunden?
    **Antwort:** Ja. Es zählt das Jahr, in dem Sie 43 werden, auch wenn Ihr Geburtstag erst im Dezember ist. Das gilt bei
    Vollzeit und Dienst im ganzen Jahr, wenn für Sie keine alte Urlaubsregel gilt. -/
theorem frage_tir_urlaub_dezember :
    jahresausmass 2027 ⟨1984, 12, 20⟩ 0 .nein = some 240 := by
  decide

open AustrianLawLean.TirGVBG.Urlaub in
/-- **Frage:** Sie haben bei einer Tiroler Gemeinde Ihren Urlaub 2027 bis Ende 2028 nicht verbraucht, und niemand hat Sie dazu aufgefordert. Ist er verfallen?
    **Antwort:** Nein. Ohne rechtzeitige und klare Aufforderung Ihrer Gemeinde verfällt er nicht. -/
theorem frage_tir_verfall_ohne_hinweis :
    verfallen 2027 false 0 true .nein ⟨2029, 2, 1⟩ = some .nein := by
  decide +kernel

/-! ## Ende -/

open AustrianLawLean.TirGVBG.Ende in
/-- **Frage:** Sie treten bei einer Tiroler Gemeinde am 1. Juli 2027 ohne wichtigen Grund aus. Verlieren Sie das Geld für den offenen Urlaub dieses Jahres?
    **Antwort:** Nein, der offene Anteil wird ausbezahlt. Zu viel verbrauchten Urlaub müssen Sie zurückzahlen. -/
theorem frage_tir_austritt :
    ersatzJahr ⟨2027, 7, 1⟩ (.austritt false) 200 0 182 365 = some (.anteil (200 * 182) (200 * 365)) ∧
    rueckzahlung (.austritt false) = true := by
  decide

open AustrianLawLean.TirGVBG.Ende in
/-- **Frage:** Sie sind seit 2000 bei einer Tiroler Gemeinde und kündigen 2027 selbst. Einen besonderen Anlass wie Heirat, Kind, Karenz, Teilzeit oder Pension gibt es nicht. Bekommen Sie eine Abfertigung?
    **Antwort:** Nein. Wer selbst kündigt, bekommt sie nur bei einem solchen Anlass. -/
theorem frage_tir_abfertigung_eigenkuendigung :
    abfertigungDemGrunde ⟨2027, 3, 31⟩ ⟨2000, 1, 1⟩ 326 .kuendigungDienstnehmer .nein .nein false false false = some .nein := by
  decide

open AustrianLawLean.TirGVBG.Ende in
/-- **Frage:** Sie sind seit 2010 bei einer Tiroler Gemeinde. Bekommen Sie beim Ausscheiden die alte Abfertigung vom Dienstgeber?
    **Antwort:** Nein. Diese Regel gilt nur für Dienstverhältnisse, die vor dem 1. Juli 2003 begonnen haben. Für Sie läuft die
    Abfertigung über die betriebliche Vorsorgekasse. -/
theorem frage_tir_abfertigung_neu :
    abfertigungDemGrunde ⟨2027, 3, 31⟩ ⟨2010, 1, 1⟩ 200 (.entlassung false) .nein .nein false false false = none := by
  decide

end AustrianLawLean.Fragen.GemeindeBediensteteTirol
