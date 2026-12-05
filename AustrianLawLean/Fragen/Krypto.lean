import AustrianLawLean.EStG.Krypto
import AustrianLawLean.EStG.KryptoAbzug
import AustrianLawLean.KryptowaehrungsVO.Anschaffungskosten

/-!
# Fragen: Kryptowährungen

Beispielfragen an die Module von AP 48. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Krypto

/-! ## Kryptowährungen: Tausch, Verkauf und Altbestand -/

open EStG.Krypto in
/-- **Frage:** Ich habe Ether gegen Solana getauscht, und der Wert ist dabei um 3 000 Euro gestiegen.
    Muss ich dafür Steuer zahlen?
    **Antwort:** Nein, der Tausch einer Kryptowährung gegen eine andere ist keine Realisierung
    (§ 27b Abs 3 EStG). Erst wenn ich die Solana gegen Euro verkaufe oder gegen eine Ware oder
    Leistung tausche, wird der Gewinn erfasst. -/
theorem frage_tausch_krypto :
    realisierung .tauschGegenKrypto 500000 200000 0 = .keineRealisierung := by
  decide

open EStG.Krypto in
/-- **Frage:** Ich habe im Jänner 2020 Bitcoin gekauft und verkaufe sie jetzt mit 40 000 Euro Gewinn.
    Muss ich den Gewinn versteuern?
    **Antwort:** Nein, wer vor dem 1. März 2021 gekauft hat (Altbestand), zahlt nach mehr als einem Jahr
    Haltedauer keine Steuer (§ 31 EStG, § 124b Z 384 EStG). Wer im Mai 2022 gekauft hat, zahlt auf den
    Gewinn 27,5 %, auch nach Jahren. -/
theorem frage_altbestand :
    veraeusserungEinkuenfte 2020 1 83 4300000 300000 = 0 := by
  decide

open EStG.Krypto in
/-- **Frage:** Ich habe im Mai 2022 Bitcoin für 20 000 Euro gekauft und sie jetzt für 40 000 Euro
    verkauft. Wie viel Steuer zahlt die Börse an das Finanzamt?
    **Antwort:** 5 500 Euro, nämlich 27,5 % des Gewinns von 20 000 Euro (§ 27a Abs 1 Z 2 EStG). -/
theorem frage_steuer_neubestand :
    steuer (veraeusserungEinkuenfte 2022 5 55 4000000 2000000) = 550000 := by
  decide

/-! ## Kapitalertragsteuer und Verlust -/

open EStG.KryptoAbzug in
/-- **Frage:** Ich habe der Börse meine Anschaffungskosten nicht genannt. Rechnet die Börse dann
    trotzdem?
    **Antwort:** Ja, sie setzt die Hälfte des Erlöses als Anschaffungskosten an (§ 93 Abs 4a Z 2 EStG);
    bei 40 000 Euro Erlös behält sie 5 500 Euro ein, aber der Abzug gilt dann nicht als Abgeltung, ich
    muss den Verkauf in der Steuererklärung angeben. -/
theorem frage_ohne_angaben :
    kestAbzug {} 4000000 = some 550000 ∧ (ansatz {} 4000000).abgeltung = false := by
  decide

open EStG.Krypto in
/-- **Frage:** Ich habe mit Kryptowährungen 8 000 Euro verloren. Kann ich das mit meinen Sparzinsen
    bei der Bank gegenrechnen?
    **Antwort:** Nein, ein Verlust aus Kryptowährungen darf nicht mit Zinsen aus Geldeinlagen bei
    Kreditinstituten ausgeglichen werden (§ 27 Abs 8 Z 1 EStG); mit Gewinnen aus anderen Kryptowährungen
    oder mit Dividenden geht es. -/
theorem frage_verlust_sparzinsen :
    ausgleichbar .realisierung (.ertrag .geldeinlageKreditinstitut) = false ∧
      ausgleichbar .realisierung (.ertrag .dividende) = true := by
  decide

end AustrianLawLean.Fragen.Krypto
