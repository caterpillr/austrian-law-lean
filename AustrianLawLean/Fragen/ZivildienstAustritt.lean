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
/-- **Frage:** Ihr Zuweisungsbescheid wurde am 1. März 2027 zugestellt. Können Sie die Zivildiensterklärung am 16. März noch widerrufen?
    **Antwort:** Nein. Ab dem fünfzehnten Tag nach der Zustellung ruht das Recht; am 15. März ging es noch. -/
theorem frage_widerruf_nach_zustellung :
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, none, false⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, none, false⟩ ⟨2027, 3, 15⟩ = some .ja := by
  decide +kernel

open ZDG.Widerruf in
/-- **Frage:** Ihr Zivildienst wurde nach einem Monat vorzeitig beendet, und Sie widerrufen dann. Sind die sechs Monate Grundwehrdienst
    auf fünf verkürzt? **Antwort:** Ja, bei sechs Monaten Grundwehrdienst als Ausgangsdauer. Während einer laufenden Zuweisung
    können Sie nicht widerrufen. Mindestens vier Monate bleiben immer. -/
theorem frage_grundwehrdienst_nach_widerruf :
    widerrufMoeglich ⟨some ⟨2027, 3, 1⟩, some ⟨2027, 4, 30⟩, false⟩ ⟨2027, 5, 3⟩ = some .ja ∧ grundwehrdienstRest 6 1 = 5 := by
  decide +kernel

open ZDG.Widerruf in
/-- **Frage:** Dürfen Sie gleich nach einem Widerruf am 10. Februar 2027 wieder eine Zivildiensterklärung abgeben? **Antwort:** Nein. Das
    Recht ruht ein Jahr, hier bis einschließlich 10. Februar 2028 (Lesart des Fristendes). -/
theorem frage_neue_erklaerung : neueErklaerungRuht ⟨2027, 2, 10⟩ ⟨2027, 2, 11⟩ = some true ∧
    neueErklaerungRuht ⟨2027, 2, 10⟩ ⟨2028, 2, 10⟩ = some true ∧ neueErklaerungRuht ⟨2027, 2, 10⟩ ⟨2028, 2, 11⟩ = some false := by
  decide

open ZDG.Erloeschen in
/-- **Frage:** Sie haben Ihren Zivildienst geleistet und wollen zur Polizei. Können Sie die Zivildienstpflicht erlöschen lassen, ohne
    nachher Grundwehrdienst zu leisten? **Antwort:** Ja, wenn die Voraussetzungen vorliegen: unter anderem die Eignungserklärung der
    Personalstelle und dass nur der Zivildienst im Weg steht. -/
theorem frage_zivildienst_polizei :
    voraussetzungen ⟨true, 0, 0, .sicherheitsdienst, .ja, true, true, true⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    grundwehrdienstNach .erloeschen6b 6 9 = 0 := by
  decide

open ZDG.Erloeschen in
/-- **Frage:** Am 2. März 2028, nach Rechtskraft am 1. März 2027, sind Sie noch nicht bei der Polizei aufgenommen. Sind Sie wieder zivildienstpflichtig?
    **Antwort:** Ja. Die Aufnahme muss binnen zwölf Monaten erfolgen; die frühere Verlängerung gibt es nicht mehr. -/
theorem frage_nicht_aufgenommen : wiederZivildienstpflichtig ⟨2027, 3, 1⟩ none true ⟨2028, 3, 2⟩ = some .ja := by
  decide +kernel

/-! ## Versetzt, unterbrochen, angefochten -/

open ZDG.Aenderung in
/-- **Frage:** Ihre Einrichtung wird bestreikt, und eine andere ist nicht zu finden. Wird Ihr Dienst unterbrochen? **Antwort:** Nein, wenn
    sonst kein Grund vorliegt: Sie sind zwar anderswo zuzuweisen, aber die Unterbrechung nennt das Gesetz nur für Widerruf, fehlenden Bedarf
    und fehlende Eignung. -/
theorem frage_streik :
    unterbrechung ⟨.nein, .nein, .nein, .nein, false, true, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    andereEinrichtung ⟨.nein, .nein, .nein, .nein, false, true, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .ja := by
  decide

open ZDG.Aenderung in
/-- **Frage:** Hält eine Beschwerde gegen Ihre Zuweisung diese von selbst auf? **Antwort:** Nein. Die aufschiebende Wirkung gibt es nur auf
    Antrag, wenn keine zwingenden öffentlichen Interessen entgegenstehen und der Vollzug nach Abwägung der berührten Interessen ein
    unverhältnismäßiger Nachteil wäre. -/
theorem frage_zivildienst_beschwerde : aufschiebendeWirkung .zuweisung false .nein .ja ⟨2027, 1, 4⟩ = some .nein ∧
    aufschiebendeWirkung .zuweisung true .nein .ja ⟨2027, 1, 4⟩ = some .ja := by
  decide

open ZDG.Aenderung in
/-- **Frage:** Ihr Dienstantritt zum ordentlichen Zivildienst ist erst für den 2. März festgesetzt. Zählt die Zeit ab dem 1. März? **Antwort:** Ja. Der
    Monatserste gilt als Beginn der Ableistung, Zivildienstleistender sind Sie aber erst ab dem 2. März. -/
theorem frage_antritt_am_zweiten : beginnAbleistung ⟨2027, 3, 2⟩ true = some ⟨2027, 3, 1⟩ ∧
    dienstverhaeltnisBegonnen ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = false := by
  decide

/-! ## Die Einrichtungen -/

open ZDG.Einrichtung in
/-- **Frage:** Darf ein gewinnorientiertes Unternehmen Zivildiener beschäftigen? **Antwort:** Nein. Eine sonstige juristische Person darf
    nicht auf Gewinn berechnet sein. -/
theorem frage_firma : inBetracht (.juristischePerson false true) = false := by
  decide

open ZDG.Einrichtung in
/-- **Frage:** Widerruft schon eine einzige Pflichtverletzung die Anerkennung? **Antwort:** Offen. Es kommt auf Art und Gewicht an; eine einmalige Verletzung genügt nur ausnahmsweise (VwGH Ro
    2021/11/0009). Maßgeblich ist die Gesamtbetrachtung des Falls. -/
theorem frage_eine_pflichtverletzung :
    widerrufen ⟨false, .nein, .offen, .nein, .nein, .nein⟩ ⟨2027, 1, 4⟩ = some .offen := by
  decide

open ZDG.Einrichtung in
/-- **Frage:** Ist ein Vorgesetzter, dessen Modul vom 10. März 2024 stammt, am 11. März 2027 noch zulässig? **Antwort:** Nein. Das Modul ist
    spätestens alle drei Jahre zu wiederholen (Lesart des Jahrestages). -/
theorem frage_vorgesetzter : vorgesetztenfunktionZulaessig (some ⟨2024, 3, 10⟩) ⟨2027, 3, 11⟩ = some .nein := by
  decide

end AustrianLawLean.Fragen.ZivildienstAustritt
