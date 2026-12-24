import AustrianLawLean.ABGB.Gesellschaft
import AustrianLawLean.UGB.Personengesellschaften
import AustrianLawLean.VerG.Organe
import AustrianLawLean.AktG.Grundzuege
import AustrianLawLean.GenG.Genossenschaft
import AustrianLawLean.UGB.UebergangHandelsrechtsaenderung

/-!
# Fragen: Gesellschaften, Verein, AG, Genossenschaft

Beispielfragen an die Module von AP 25. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gesellschaften

/-! ## Gesellschaft bürgerlichen Rechts -/

open ABGB.Gesellschaft in
/-- **Frage:** Zwei Freunde bauen gemeinsam Websites für Kunden und teilen die Einnahmen, haben aber nie
    etwas ausgemacht. Wird daraus automatisch eine Gesellschaft?
    **Antwort:** Nein, nicht von selbst. Nach § 1175 ABGB braucht es einen Vertrag, der auch stillschweigend
    geschlossen werden kann, aber nur mit der Absicht der Beteiligten, einen Gesellschaftsvertrag zu schließen
    (OGH RS0022210). Ohne Vertrag liegt im Modell keine Gesellschaft vor; mit Vertrag wäre es eine
    Gesellschaft bürgerlichen Rechts, die nicht rechtsfähig ist. -/
theorem frage_freunde_websites :
    einstufung { personen := 2, gemeinsamerZweck := true, bestimmteTaetigkeit := true } = .keineGesellschaft ∧
    einstufung { personen := 2, vertrag := true, gemeinsamerZweck := true, bestimmteTaetigkeit := true } = .gesbr ∧
    rechtsfaehig .gesbr = some false := by
  decide

/-! ## Kommanditgesellschaft -/

open UGB.Personengesellschaften in
/-- **Frage:** Ich bin Kommanditistin mit 50 000 Euro Haftsumme und habe 20 000 Euro eingezahlt. Hafte ich
    für Schulden der KG mit meinem Privatvermögen?
    **Antwort:** Ja, aber nur beschränkt. Nach der Eintragung haften Sie den Gläubigern unmittelbar bis zur
    Haftsumme, soweit die Einlage nicht geleistet ist (§ 171 UGB): hier mit 30 000 Euro, bei voller Einzahlung
    nicht mehr. Der Komplementär haftet dagegen unbeschränkt. Zahlt die KG Ihnen Einlage zurück, lebt die
    Haftung in dieser Höhe wieder auf. -/
theorem frage_kommanditistin :
    let mara : Gesellschafter := { art := .kommanditist, haftsumme := 5000000, eingezahlt := 2000000 }
    haftung mara .nachEintragung = .hoechstens 3000000 ∧
    haftung { mara with eingezahlt := 5000000 } .nachEintragung = .hoechstens 0 ∧
    haftung { mara with zurueckgezahlt := 500000 } .nachEintragung = .hoechstens 3500000 ∧
    haftung { art := .unbeschraenkt } .nachEintragung = .unbeschraenkt := by
  decide

/-! ## Verein -/

open VerG.Organe in
/-- **Frage:** Haftet der Obmann des Vereins mit seinem Privatvermögen für Schulden des Vereins?
    **Antwort:** Nein, grundsätzlich nicht. Für Verbindlichkeiten haftet der Verein mit seinem Vermögen;
    Organwalter haften persönlich nur, wenn sich das aus anderen Gesetzen (etwa eigenes Delikt) oder aus einer
    persönlichen Verpflichtung (etwa Bürgschaft) ergibt (§ 23 VerG 2002). Vor der Entstehung des Vereins
    haften die Handelnden dagegen persönlich (§ 2 Abs 4). -/
theorem frage_vereinsobmann :
    haftetPersoenlich .keiner = false ∧ haftetPersoenlich .persoenlicheVerpflichtung = true ∧
    handelndeHaften true = true := by
  decide

/-! ## Aktiengesellschaft -/

open AktG.Grundzuege in
/-- **Frage:** Wie viel Kapital braucht eine Aktiengesellschaft, und wie viel muss bei der Gründung eingezahlt
    sein?
    **Antwort:** Das Grundkapital beträgt mindestens 70 000 Euro (§ 7 AktG). Werden die Aktien zum geringsten
    Ausgabebetrag ausgegeben, muss bei der Gründung mindestens ein Viertel eingefordert sein, also
    17 500 Euro (§ 28a Abs 1). 69 999 Euro Grundkapital genügen nicht. -/
theorem frage_ag_kapital :
    grundkapitalOk 7000000 = true ∧ grundkapitalOk 6999900 = false ∧
    einforderungOk 7000000 1750000 = true ∧ einforderungOk 7000000 1749900 = false := by
  decide

/-! ## Genossenschaft -/

open GenG.Genossenschaft in
/-- **Frage:** Ich bin Mitglied einer Genossenschaft mit drei Geschäftsanteilen zu je 100 Euro. Hafte ich den
    Gläubigern der Genossenschaft, und wie viele Stimmen habe ich?
    **Antwort:** Nein, den Gläubigern gegenüber nicht direkt (§ 2 GenG); nur im Konkurs oder in der Liquidation
    müssen Sie ausstehende Einlagen einzahlen und Nachschüsse leisten, soweit es zur Befriedigung der
    Gläubiger nötig ist. Die Nachschüsse betragen mangels anderer Regelung im Genossenschaftsvertrag je
    Geschäftsanteil einen weiteren Betrag in dessen Höhe, hier höchstens 300 Euro (§ 76). Stimmen haben Sie eine, unabhängig
    von der Zahl der Anteile (§ 27 Abs 2). -/
theorem frage_genossenschaft :
    zahlungspflicht false 100000 0 3 10000 .standard = 0 ∧
    zahlungspflicht true 100000 0 3 10000 .standard = 30000 ∧
    stimmen 3 none = 1 := by
  decide

open GenG.Genossenschaft in
/-- **Frage:** Muss unsere Genossenschaft mit 45 dauernd beschäftigten Arbeitnehmern jedes Jahr revidiert
    werden?
    **Antwort:** Ja. Ab dauernd 40 Arbeitnehmern braucht sie einen Aufsichtsrat (§ 24 Abs 1 GenG) und muss
    dann nach § 1 Abs 1 GenRevG in jedem Geschäftsjahr revidiert werden; mit 12 Arbeitnehmern genügt, wenn
    keine zwei Größenmerkmale des § 221 UGB überschritten sind, jedes zweite Jahr. -/
theorem frage_revision :
    revisionsabstand 45 false = 1 ∧ revisionsabstand 12 false = 2 := by
  decide

/-! ## Dürfen wir „OHG“ im Namen behalten? -/

open UGB.UebergangHandelsrechtsaenderung in
/-- **Frage:** Unsere offene Handelsgesellschaft mit Sitz in Österreich führte am 1. Jänner 2007 „OHG“ in der Firma. Dürfen wir „OHG“ im Namen behalten?
    **Antwort:** Ja, Sie dürfen „OHG“ weiterführen. Die Gesellschaft gilt seit 2007 als offene Gesellschaft. Haftet in ihr keine natürliche Person unbeschränkt, muss die Firma darauf zusätzlich hinweisen (§ 19 Abs 2 UGB; OGH 6Ob132/07s). Für Gesellschaften, die den Zusatz damals nicht führten, sagt diese Regel nichts. -/
theorem frage_ohg_behalten :
    darfOhgBeibehalten .ja .ja = .ja ∧ alsNeueRechtsform .ohg ⟨2005, 1, 1⟩ = some .og ∧
    rechtsformzusatzPflicht ⟨2005, 1, 1⟩ .ja .ja .ja ⟨2026, 1, 1⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.Gesellschaften
