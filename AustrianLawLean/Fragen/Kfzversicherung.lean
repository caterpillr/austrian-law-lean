import AustrianLawLean.KHVG.Versicherungssumme
import AustrianLawLean.KHVG.Obliegenheit
import AustrianLawLean.KHVG.Direktanspruch
import AustrianLawLean.KHVG.Laufzeit

/-!
# Fragen: Kfz-Haftpflichtversicherung

Beispielfragen an die Module von AP 63. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kfzversicherung

/-! ## Direktanspruch und Leistungsfreiheit -/

open KHVG.Direktanspruch in
/-- **Frage:** Mein Auto wurde von einem Autofahrer beschädigt und verletzt, der betrunken war. Seine
    Versicherung sagt, sie sei ihm gegenüber leistungsfrei. Muss ich trotzdem selbst zahlen oder
    jahrelang auf den Fahrer warten?
    **Antwort:** Nein, im Modell: Die Leistungsfreiheit gegenüber dem Versicherungsnehmer ändert nichts an
    deiner Forderung. Du kannst den Schaden bei bestehender Versicherung direkt beim Versicherer
    einklagen, bis zur Versicherungssumme (§ 24 Abs 1, § 26 KHVG). Hier: 183 000 Euro Schaden ergeben
    183 000 Euro Anspruch, mit und ohne Leistungsfreiheit. -/
theorem frage_betrunkener_lenker :
    anspruch true true 18300000 779000000 = .versichererHaftetBis 18300000 ∧
    anspruch false true 18300000 779000000 = .versichererHaftetBis 18300000 := by
  decide

open KHVG.Obliegenheit in
/-- **Frage:** Ich habe meinem Bruder mein Auto geliehen, er hatte 1,1 Promille und verursachte einen
    Unfall. Die Versicherung zahlt 50 000 Euro an das Opfer. Kann sie das alles von uns zurückholen?
    **Antwort:** Nein, im Modell: Wenn die Alkoholfahrt in einer rechtskräftigen Entscheidung festgestellt
    wurde und die Versicherung wegen der Obliegenheitsverletzung leistungsfrei ist, kann sie höchstens
    11 000 Euro zurückholen (§ 7 Abs 1 KHVG), und zwar nur von dem, der die Leistungsfreiheit herbeigeführt
    hat (§ 11 Abs 3 KHVG). Ohne Feststellung kann sie gar nichts zurückholen (§ 5 Abs 4 KHVG). -/
theorem frage_regress_alkohol :
    alkoholVerletzt {} (.blut 110) true = true ∧
    pruefe .alkoholSuchtgift true
      { zeitpunkt := .vorVersicherungsfall, verschulden := .groberFahrlaessigkeit,
        kenntnis := ⟨2026, 12, 10⟩, kuendigung := some ⟨2026, 12, 20⟩ } 5000000
      = .leistungsfreiBis 1100000 ∧
    pruefe .alkoholSuchtgift false
      { zeitpunkt := .vorVersicherungsfall, verschulden := .groberFahrlaessigkeit,
        kenntnis := ⟨2026, 12, 10⟩, kuendigung := some ⟨2026, 12, 20⟩ } 5000000
      = .keineLeistungsfreiheit ∧
    KHVG.Direktanspruch.regress 5000000 1100000 true = 1100000 ∧
    KHVG.Direktanspruch.regress 5000000 1100000 false = 0 := by
  decide

open KHVG.Obliegenheit in
/-- **Frage:** Mein Freund wurde mit 0,6 Promille bestraft und hatte danach einen Unfall. Darf die
    Versicherung bei ihm Regress nehmen?
    **Antwort:** Nein, im Modell: Eine Strafe nur nach § 14 Abs 8 FSG (0,5 bis unter 0,8 Promille) ist
    keine Beeinträchtigung im Sinn der Straßenverkehrsvorschriften nach § 5 Abs 1 Z 5 KHVG (OGH
    RS0121823). Ab 0,8 Promille wäre es anders. -/
theorem frage_sechs_promille :
    alkoholVerletzt {} (.blut 60) true = false ∧ alkoholVerletzt {} (.blut 80) true = true := by
  decide

/-! ## Versicherungssumme -/

open KHVG.Versicherungssumme in
/-- **Frage:** Wie hoch muss die Haftpflichtversicherung für meinen Pkw mindestens sein, und deckt das auch
    Schäden an anderen Autos?
    **Antwort:** Ja, im Modell: Für einen Pkw beträgt die gesetzliche Pauschalversicherungssumme 7 790 000
    Euro für Personen- und Sachschäden zusammen, davon sind Sachschäden bis 1 340 000 Euro voll zu decken;
    dazu kommen 80 000 Euro für bloße Vermögenschäden (§ 9 Abs 3 bis 5 KHVG). -/
theorem frage_summe_pkw :
    pauschal { art := .sonstiges } = 779000000 ∧ sachTeil = 134000000 ∧
    gesamtsumme { art := .sonstiges } = 787000000 := by
  decide

/-! ## Kündigung -/

open KHVG.Laufzeit in
/-- **Frage:** Meine Versicherung hat die Prämie erhöht, mitgeteilt am 10. Jänner 2027. Kann ich am
    10. Februar noch kündigen, und am 11. Februar?
    **Antwort:** Ja, im Modell für den 10. Februar: Du kannst binnen eines Monats ab Mitteilung kündigen
    (§ 14a Abs 1 KHVG). Am 11. Februar wäre die Monatsfrist vorbei, dann bleibt nur die Kündigung zum
    Ablauf des Vertragsjahres (§ 14 Abs 2 KHVG), spätestens einen Monat vorher; das Modell liest das streng
    (bei Ablauf am 1. April 2027 spätestens am 28. Februar, siehe `KHVG/Laufzeit.lean`, Annahme 2). -/
theorem frage_kuendigung_praemienerhoehung :
    kuendigungBeiErhoehung ⟨2027, 1, 10⟩ ⟨2027, 2, 10⟩ = true ∧
    kuendigungBeiErhoehung ⟨2027, 1, 10⟩ ⟨2027, 2, 11⟩ = false := by
  decide

end AustrianLawLean.Fragen.Kfzversicherung
