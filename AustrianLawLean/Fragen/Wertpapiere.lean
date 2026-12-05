import AustrianLawLean.EStG.Altbestand
import AustrianLawLean.EStG.Wertpapiere
import AustrianLawLean.EStG.Verlustausgleich
import AustrianLawLean.EStG.Wegzug
import AustrianLawLean.InvFG.Ausschuettungsgleich

/-!
# Fragen: Wertpapiere, Fonds und Depot

Beispielfragen an die Module von AP 87. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Wertpapiere

/-! ## Aktien und Fonds: Altbestand, Gewinn und Verlust -/

open EStG.Altbestand EStG.Wertpapiere in
/-- **Frage:** Ich habe im Mai 2009 Aktien gekauft und verkaufe sie jetzt mit 3 000 Euro Gewinn. Muss ich
    Steuer zahlen?
    **Antwort:** Nein, Aktien, die vor dem 1. Jänner 2011 gekauft wurden, sind Altbestand und werden
    heute steuerfrei veräußert (§ 124b Z 185 EStG). Das gilt im Modell, wenn die Beteiligung keine
    wesentliche war. -/
theorem frage_altbestand_aktie :
    behandlung .koerperschaftsanteil ⟨2009, 5, 15⟩ ⟨2026, 11, 20⟩ false = .steuerfreiAltbestand ∧
      einkuenfteNachRegime .steuerfreiAltbestand 800000 500000 = some 0 := by
  decide

open EStG.Altbestand EStG.Wertpapiere in
/-- **Frage:** Ich habe im Juni 2015 Aktien für 3 000 Euro gekauft und verkaufe sie jetzt für 5 000
    Euro. Wie viel Steuer fällt an?
    **Antwort:** 550 Euro, nämlich 27,5 % des Gewinns von 2 000 Euro (§ 27 Abs 3, § 27a Abs 1 EStG). -/
theorem frage_steuer_neubestand :
    behandlung .koerperschaftsanteil ⟨2015, 6, 15⟩ ⟨2026, 11, 20⟩ false = .kapitalvermoegen ∧
      (einkuenfteNachRegime .kapitalvermoegen 500000 300000).bind (steuerBesonders (.besonderer 275))
        = some 55000 := by
  decide

open EStG.Wertpapiere in
/-- **Frage:** Kann ich die Kaufspesen von 50 Euro von meinem Gewinn abziehen?
    **Antwort:** Nein, im Privatvermögen sind die Anschaffungsnebenkosten nicht abziehbar
    (§ 27a Abs 4 Z 2 EStG); der Gewinn bleibt gleich. Im Betriebsvermögen wäre das anders. -/
theorem frage_kaufspesen :
    einkuenfte 500000 300000 5000 false = einkuenfte 500000 300000 0 false := by
  decide

open EStG.Verlustausgleich EStG.Kapitalertraege in
/-- **Frage:** Ich habe mit einer Aktie 700 Euro Verlust gemacht. Gleicht das die Dividenden und die
    Zinsen vom Sparbuch aus?
    **Antwort:** Dividenden ja, Sparzinsen nein: Verluste aus Wertpapieren können nicht mit Zinsen aus
    Geldeinlagen bei Kreditinstituten ausgeglichen werden (§ 27 Abs 8 Z 1 EStG). -/
theorem frage_verlust_dividende_zinsen :
    ausgleichbar (.ertrag .dividende) = true ∧
      ausgleichbar (.ertrag .geldeinlageKreditinstitut) = false := by
  decide

/-! ## Depot, Bank und Fonds -/

open EStG.Wegzug in
/-- **Frage:** Muss ich Steuer zahlen, wenn ich mein Depot zu einer anderen inländischen Bank
    übertrage und die Bank beauftrage, die Anschaffungskosten mitzuteilen? Und wenn ich das nicht tue?
    **Antwort:** Mit dem Auftrag Nein, es liegt keine Veräußerung vor (§ 27 Abs 6 Z 2 EStG). Ohne den
    Auftrag Ja: Der Übertrag gilt als Entnahme, und der Unterschied zwischen dem gemeinen Wert und den
    Anschaffungskosten ist Einkünfte, hier 600 Euro bei 2 600 Euro Wert und 2 000 Euro Kosten. -/
theorem frage_depotuebertrag :
    einkuenfte (.inlandZuInland true) 260000 200000 = 0 ∧
      einkuenfte (.inlandZuInland false) 260000 200000 = 60000 := by
  decide

open InvFG.Ausschuettungsgleich in
/-- **Frage:** Mein Aktienfonds schüttet nichts aus. Muss ich trotzdem Steuer zahlen?
    **Antwort:** Ja, nicht ausgeschüttete Erträge gelten als ausgeschüttet (ausschüttungsgleiche Erträge,
    § 186 Abs 2 InvFG 2011): im Privatvermögen die nicht ausgeschütteten Zinsen und Dividenden und 60 %
    des positiven Saldos der Wertsteigerungen, hier bei 100 Euro und 500 Euro Saldo 400 Euro. Beim
    späteren Verkauf erhöhen sie die Anschaffungskosten. -/
theorem frage_thesaurierend :
    ausschuettungsgleich 10000 50000 false = 40000 ∧
      anschaffungskostenNach 500000 40000 0 = 540000 := by
  decide

end AustrianLawLean.Fragen.Wertpapiere
