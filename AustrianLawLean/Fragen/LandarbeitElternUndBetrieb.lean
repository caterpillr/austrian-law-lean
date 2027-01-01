import AustrianLawLean.LAG.Elternkarenz
import AustrianLawLean.LAG.Elternteilzeit
import AustrianLawLean.LAG.Pflege
import AustrianLawLean.LAG.Ueberlassung
import AustrianLawLean.LAG.Betriebsuebergang
import AustrianLawLean.LAG.Mitarbeitervorsorge

/-!
# Fragen: Eltern, Pflege und Betriebswechsel in der Land- und Forstwirtschaft

Beispielfragen an die Module zu den §§ 34 bis 97 LAG (`LAG.Elternkarenz`, `LAG.Elternteilzeit`, `LAG.Pflege`, `LAG.Ueberlassung`, `LAG.Betriebsuebergang`, `LAG.Mitarbeitervorsorge`). Die Antworten gelten im Modell (siehe Dateiköpfe). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandarbeitElternUndBetrieb

open AustrianLawLean.LAG

/-- **Frage:** Ich arbeite auf einem Hof in Österreich und werde Vater. Reicht es, die Freistellung zur Geburt zwei Monate vor dem errechneten Termin anzukündigen?
    **Antwort:** Nein. Die Vorankündigung muss spätestens drei Monate vor dem errechneten Termin kommen (§ 34 Abs 3 LAG). Beim Termin am 1. Juli ist der 1. April der letzte Tag. Ihr Betrieb kann
    die Freistellung aber auch nach Ablauf der Frist mit Ihnen vereinbaren (§ 34 Abs 3 Satz 4). -/
theorem frage_lag_freistellung_ankuendigen :
    Elternkarenz.lag_vorankuendigungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 5, 1⟩ = false ∧
    Elternkarenz.lag_vorankuendigungRechtzeitig ⟨2027, 7, 1⟩ ⟨2027, 4, 1⟩ = true := by
  decide +kernel

/-- **Frage:** Meine Karenz in der Forstwirtschaft in Österreich endet am 31. März 2027, und ich will nicht zurück. Kann ich auch Mitte April noch wegen der Karenz austreten?
    **Antwort:** Ja. Der Austritt ist bis sechs Wochen nach dem Ende der Karenz möglich, hier bis 12. Mai (§ 54 LAG). Lassen Sie die Folgen für Abfertigung und Arbeitslosengeld vorher prüfen. -/
theorem frage_lag_austritt_nach_karenz :
    Elternteilzeit.lag_austrittKarenz ⟨2026, 1, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 15⟩ = .ja ∧
    Elternteilzeit.lag_austrittKarenz ⟨2026, 1, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 5, 12⟩ = .ja ∧
    Elternteilzeit.lag_austrittKarenz ⟨2026, 1, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 5, 13⟩ = .nein := by
  decide +kernel

/-- **Frage:** Unser Hof in Österreich hat im Winter 18 Beschäftigte und zur Ernte viel mehr, im Durchschnitt des letzten Jahres 21. Habe ich nach drei Jahren Anspruch auf Elternteilzeit?
    **Antwort:** Ja, wenn auch die übrigen Voraussetzungen erfüllt sind. Bei schwankender Zahl genügt es, wenn im Jahr vor dem Antritt durchschnittlich mehr als 20 Personen beschäftigt waren (§ 44 Abs 3 LAG). Die Arbeitszeit muss um mindestens
    ein Fünftel sinken und darf zwölf Wochenstunden nicht unterschreiten. Liegt der Durchschnitt nicht über 20, können Sie die Teilzeit nur mit dem Betrieb vereinbaren, außer eine
    Betriebsvereinbarung gibt den Anspruch. -/
theorem frage_lag_elternteilzeit_saison :
    Elternteilzeit.lag_teilzeitrecht ⟨2027, 1, 1⟩ ⟨36, 18, some 21, 400, 320, false⟩ false = some .anspruch ∧
    Elternteilzeit.lag_teilzeitrecht ⟨2027, 1, 1⟩ ⟨36, 18, some 20, 400, 320, false⟩ false = some .nurVereinbarung := by
  decide +kernel

/-- **Frage:** Ich arbeite auf einem Hof in Österreich, und die Frau meines Sohnes wird pflegebedürftig. Zählt sie für die Pflegekarenz als nahe Angehörige?
    **Antwort:** Ja. Das LAG nennt Schwiegerkinder ausdrücklich (§ 65 Abs 2). Für die Karenz braucht es zusätzlich ein Pflegegeld ab Stufe 3, bei Demenz oder Minderjährigen ab Stufe 1, und eine
    Vereinbarung mit dem Betrieb. -/
theorem frage_lag_schwiegerkind :
    Pflege.lag_naheAngehoerige .schwiegerkind = true ∧
    Pflege.lag_pflegekarenzVereinbar 3 3 false true .schwiegerkind 1 = true ∧
    Pflege.lag_pflegekarenzVereinbar 3 2 false true .schwiegerkind 1 = false ∧
    Pflege.lag_pflegekarenzVereinbar 3 1 true true .schwiegerkind 1 = true := by
  decide

/-- **Frage:** Wir sind auf dem Hof in Österreich nur zu viert. Habe ich trotzdem einen Anspruch auf zwei Wochen Pflegekarenz?
    **Antwort:** Nein. Der Anspruch setzt mehr als fünf Beschäftigte im Betrieb voraus (§ 62 Abs 5 LAG). Sie können eine Pflegekarenz aber weiterhin mit dem Betrieb vereinbaren. -/
theorem frage_lag_pflegeanspruch_kleiner_hof :
    Pflege.lag_rechtsanspruchPflege 4 12 3 false .geradeLinie = .nein ∧
    Pflege.lag_rechtsanspruchPflege 6 12 3 false .geradeLinie = .ja := by
  decide

/-- **Frage:** Mein Chef will mich für die Ernte an einen anderen Hof in Österreich verleihen. Muss ich das ohne meine Zustimmung machen?
    **Antwort:** Nein. Ohne Ihre ausdrückliche Zustimmung dürfen Sie nicht überlassen werden (§ 70 Abs 1 LAG). Auch mit Zustimmung darf nicht in einen Betrieb überlassen werden,
    der bestreikt wird oder aussperrt. -/
theorem frage_lag_ueberlassung_zustimmung :
    Ueberlassung.lag_ueberlassungshindernisse false false = [.ohneZustimmung] ∧
    Ueberlassung.lag_ueberlassungshindernisse true true = [.streikOderAussperrung] ∧
    Ueberlassung.lag_ueberlassungshindernisse true false = [] := by
  decide

/-- **Frage:** Der Hof in Österreich wird verkauft, und ich wurde am 10. März 2027 verständigt. Muss ich beim neuen Eigentümer weiterarbeiten?
    **Antwort:** Nein. Sie können innerhalb eines Monats nach der Verständigung erklären, nicht weiterzumachen, hier bis 12. April (§ 82 Abs 4 LAG). Die Ansprüche sind dann wie bei einer Kündigung
    durch den Betrieb, eine Kündigungsentschädigung gibt es aber nicht. -/
theorem frage_lag_betrieb_verkauft :
    Betriebsuebergang.lag_ablehnungWirksam ⟨2027, 3, 10⟩ ⟨2027, 6, 1⟩ ⟨2027, 4, 12⟩ = .ja ∧
    Betriebsuebergang.lag_ablehnungWirksam ⟨2027, 3, 10⟩ ⟨2027, 6, 1⟩ ⟨2027, 4, 13⟩ = .nein ∧
    Betriebsuebergang.lag_folgeDerAblehnung .ja = some { wieArbeitgeberkuendigung := true, kuendigungsentschaedigung := false } := by
  decide +kernel

/-- **Frage:** Seit dem Verkauf unseres Hofs in Österreich gilt ein neuer Kollektivvertrag, der mich deutlich schlechter stellt. Habe ich nach fünf Wochen noch das Recht, deswegen zu kündigen?
    **Antwort:** Ja, wenn die Verschlechterung wesentlich ist. Sie haben sechs Wochen, ab dem Tag, an dem Sie sie erkannten oder erkennen mussten (§ 82 Abs 8 LAG). Sie müssen die Kündigungsfristen
    einhalten und erhalten die Ansprüche wie bei einer Kündigung durch den Betrieb. Nach dem AVRAG wäre nach fünf Wochen die Frist schon vorbei. -/
theorem frage_lag_schlechterer_kv :
    Betriebsuebergang.lag_loesungsrecht .ja ⟨2027, 3, 10⟩ ⟨2027, 4, 14⟩ = .ja ∧
    AustrianLawLean.AVRAG.Betriebsuebergang.loesungsrecht AustrianLawLean.Grundlagen.Fristende.argKalender true ⟨2027, 3, 10⟩ ⟨2027, 4, 14⟩ = .nein := by
  decide +kernel

/-- **Frage:** Ich leiste als Zeitsoldat schon das zweite Jahr Dienst und meine Stelle auf dem Hof in Österreich besteht weiter. Zahlt der Betrieb ab dem 13. Monat noch in die Vorsorgekasse ein?
    **Antwort:** Nein. Beim Zeitsoldaten endet der Beitrag des Betriebs nach zwölf Monaten (§ 87 Abs 1 LAG). Im ersten Jahr zahlt der Betrieb. -/
theorem frage_lag_zeitsoldat_beitrag :
    (Mitarbeitervorsorge.lag_wehrdienstSchuldner (.praesenz .zeitsoldat) 13 true).arbeitgeber = .nein ∧
    (Mitarbeitervorsorge.lag_wehrdienstSchuldner (.praesenz .zeitsoldat) 13 true).bund = .nein ∧
    (Mitarbeitervorsorge.lag_wehrdienstSchuldner (.praesenz .zeitsoldat) 12 true).arbeitgeber = .ja := by
  decide

/-- **Frage:** Ich war im Vorjahr schon auf einem Hof in Österreich und fange nach acht Monaten wieder an. Gibt es den Beitrag zur Vorsorgekasse auch im ersten Monat?
    **Antwort:** Ja. Wer innerhalb von zwölf Monaten beim selben Betrieb wieder anfängt, bekommt den Beitrag ab dem ersten Tag (§ 86 Abs 2 LAG). Sonst ist der erste Monat beitragsfrei.
    Bei 2 000,00 Euro Entgelt sind das 30,60 Euro. -/
theorem frage_lag_wiedereintritt :
    Mitarbeitervorsorge.lag_beitragFuerMonat 1 false true 200000 = 3060 ∧
    Mitarbeitervorsorge.lag_beitragFuerMonat 1 true false 200000 = 0 := by
  decide

end AustrianLawLean.Fragen.LandarbeitElternUndBetrieb
