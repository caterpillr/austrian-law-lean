import AustrianLawLean.ZDG.Widerruf
import AustrianLawLean.ZDG.Erloeschen
import AustrianLawLean.ZDG.Aenderung
import AustrianLawLean.ZDG.Einrichtung

/-!
# Fragen: Zivildienst beenden, versetzt werden, Einrichtungen

Beispielfragen zu Widerruf, Erlöschen, Änderung der Zuweisung und zu den Einrichtungen nach dem Zivildienstgesetz. Die Antworten gelten im
Modell (siehe Dateikopf der Module) und für die am 27. Dezember 2026 geltende Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ZivildienstAustritt

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Raus aus dem Zivildienst -/

open ZDG.Widerruf in
/-- **Frage:** Ihr Zuweisungsbescheid wurde am 1. März 2027 zugestellt. Können Sie die Zivildiensterklärung am 16.
    März noch widerrufen?
    **Antwort:** Nein. Bis zum 14. Tag nach der Zustellung, hier bis 15. März, ging es. Danach können Sie erst wieder
    widerrufen, wenn der Dienst vorzeitig endet; nach vollständig geleistetem Zivildienst nicht mehr. -/
theorem frage_widerruf_nach_zustellung :
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, none, false⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, none, false⟩ ⟨2027, 3, 15⟩ = some .ja := by
  decide +kernel

open ZDG.Widerruf in
/-- **Frage:** Ihr Zivildienst wurde nach einem Monat vorzeitig beendet, und Sie widerrufen dann. Verkürzt sich Ihr
    Grundwehrdienst von sechs Monaten auf fünf?
    **Antwort:** Ja, der geleistete Monat wird angerechnet. Mindestens vier Monate Grundwehrdienst bleiben aber immer.
    Widerrufen können Sie bis zum 14. Tag nach der Zustellung des Zuweisungsbescheides und danach erst wieder nach
    vorzeitigem Ende, nach vollständig geleistetem Zivildienst nicht mehr. -/
theorem frage_grundwehrdienst_nach_widerruf :
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, some ⟨2027, 4, 30⟩, false⟩ ⟨2027, 5, 3⟩ = some .ja ∧ grundwehrdienstRest 6 1 = 5 ∧
    grundwehrdienstRest 6 9 = 4 ∧ widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, none, false⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, some ⟨2027, 4, 30⟩, true⟩ ⟨2027, 5, 3⟩ = some .nein := by
  decide +kernel

open ZDG.Widerruf in
/-- **Frage:** Sie haben am 10. Februar 2027 widerrufen. Dürfen Sie gleich wieder eine Zivildiensterklärung abgeben?
    **Antwort:** Nein. Das Recht ruht ein Jahr, hier bis einschließlich 10. Februar 2028. -/
theorem frage_neue_erklaerung : neueErklaerungRuht ⟨2027, 2, 10⟩ ⟨2027, 2, 11⟩ = some true ∧
    neueErklaerungRuht ⟨2027, 2, 10⟩ ⟨2028, 2, 10⟩ = some true ∧ neueErklaerungRuht ⟨2027, 2, 10⟩ ⟨2028, 2, 11⟩ = some false := by
  decide

open ZDG.Erloeschen in
/-- **Frage:** Sie haben Ihren Zivildienst geleistet und wollen in Österreich zur Polizei. Kann die Zivildienstpflicht
    erlöschen, ohne dass Sie nachher Grundwehrdienst leisten?
    **Antwort:** Ja, wenn alle Voraussetzungen vorliegen, etwa die Eignungserklärung der Personalstelle und dass nur der
    Zivildienst im Weg steht. Die Aufnahme muss dann binnen zwölf Monaten erfolgen. Sie müssen die Aufnahme der
    Zivildienstserviceagentur auch nachweisen. -/
theorem frage_zivildienst_polizei :
    voraussetzungen ⟨true, 0, 0, .sicherheitsdienst, .ja, true, true, true, false⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    grundwehrdienstNach .erloeschen6b 6 9 = 0 := by
  decide

open ZDG.Erloeschen in
/-- **Frage:** Der Bescheid über das Erlöschen Ihrer Zivildienstpflicht wurde am 1. März 2027 rechtskräftig, und am 2.
    März 2028 sind Sie noch nicht aufgenommen. Sind Sie wieder zivildienstpflichtig?
    **Antwort:** Ja. Die Aufnahme muss binnen zwölf Monaten erfolgen, und diese Frist läuft wohl ab der Rechtskraft. Eine
    Verlängerung gibt es seit 2019 nicht mehr. Die Aufnahme müssen Sie der Zivildienstserviceagentur auch nachweisen. -/
theorem frage_nicht_aufgenommen : wiederZivildienstpflichtig ⟨2027, 3, 1⟩ none false ⟨2028, 3, 2⟩ = some .ja ∧
    wiederZivildienstpflichtig ⟨2027, 3, 1⟩ (some ⟨2027, 6, 1⟩) false ⟨2028, 6, 1⟩ = some .offen := by
  decide +kernel

/-! ## Versetzt, unterbrochen, angefochten -/

open ZDG.Aenderung in
/-- **Frage:** Ihre Einrichtung wird bestreikt, und eine andere ist nicht zu finden. Wird Ihr Zivildienst
    unterbrochen?
    **Antwort:** Nein, wenn sonst kein Grund vorliegt. Unterbrochen wird der Dienst nur, wenn die Anerkennung Ihrer
    Einrichtung widerrufen wurde oder dort der Bedarf oder Ihre Eignung fehlen und keine andere Einrichtung zu finden ist.
    -/
theorem frage_streik :
    unterbrechung ⟨.nein, .nein, .nein, .nein, false, true, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    andereEinrichtung ⟨.nein, .nein, .nein, .nein, false, true, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .ja := by
  decide

open ZDG.Aenderung in
/-- **Frage:** Hält eine Beschwerde gegen Ihre Zuweisung diese von selbst auf?
    **Antwort:** Nein. Die aufschiebende Wirkung gibt es nur auf Antrag. Keine zwingenden öffentlichen Interessen dürfen
    entgegenstehen, und der Vollzug muss nach Abwägung ein unverhältnismäßiger Nachteil für Sie sein. -/
theorem frage_zivildienst_beschwerde : aufschiebendeWirkung .zuweisung false .nein .ja ⟨2027, 1, 4⟩ = some .nein ∧
    aufschiebendeWirkung .zuweisung true .nein .ja ⟨2027, 1, 4⟩ = some .ja := by
  decide

open ZDG.Aenderung in
/-- **Frage:** Ihr Antritt zum ordentlichen Zivildienst ist erst für den 2. März festgesetzt. Zählt Ihre Zeit trotzdem
    ab dem 1. März?
    **Antwort:** Ja. Der Monatserste gilt als Beginn der Ableistung. Zivildienstleistende Person sind Sie aber erst ab dem
    2. März. -/
theorem frage_antritt_am_zweiten : beginnAbleistung ⟨2027, 3, 2⟩ true = some ⟨2027, 3, 1⟩ ∧
    dienstverhaeltnisBegonnen ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = false := by
  decide

/-! ## Die Einrichtungen -/

open ZDG.Einrichtung in
/-- **Frage:** Darf Ihr gewinnorientiertes Unternehmen Zivildiener beschäftigen?
    **Antwort:** Nein. Eine sonstige juristische Person darf nicht auf Gewinn berechnet sein. -/
theorem frage_firma : inBetracht (.juristischePerson false true) = false := by
  decide

open ZDG.Einrichtung in
/-- **Frage:** Führt schon eine einzige Pflichtverletzung zum Widerruf der Anerkennung Ihrer Einrichtung?
    **Antwort:** Nein, nicht automatisch. Es kommt auf Art und Gewicht des Verhaltens an. Eine einmalige Verletzung genügt
    nur ausnahmsweise, wenn sie schwer genug ist. -/
theorem frage_eine_pflichtverletzung :
    widerrufen ⟨false, .nein, .offen, .nein, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .offen := by
  decide

open ZDG.Einrichtung in
/-- **Frage:** Das Ausbildungsmodul Ihrer Vorgesetzten stammt vom 10. März 2024. Darf diese Person am 11. März 2027
    noch Vorgesetzte sein?
    **Antwort:** Nein. Das Modul ist spätestens alle drei Jahre zu wiederholen. -/
theorem frage_vorgesetzter : vorgesetztenfunktionZulaessig (some ⟨2024, 3, 10⟩) ⟨2027, 3, 11⟩ = some .nein := by
  decide

end AustrianLawLean.Fragen.ZivildienstAustritt
