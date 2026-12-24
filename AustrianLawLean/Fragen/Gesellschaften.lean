import AustrianLawLean.ABGB.Gesellschaft
import AustrianLawLean.UGB.Personengesellschaften
import AustrianLawLean.VerG.Organe
import AustrianLawLean.AktG.Aktienbuch61
import AustrianLawLean.AktG.Grundzuege
import AustrianLawLean.AktG.Nachgruendung45
import AustrianLawLean.GenG.Genossenschaft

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

open AktG.Nachgruendung45 in
/-- **Frage:** Ihre junge AG will ein Grundstück von einem Gründer kaufen. Reicht der Beschluss des Vorstands?
    **Antwort:** Nicht, wenn der Kaufpreis mindestens ein Zehntel des Grundkapitals erreicht und der Vertrag in den ersten
    zwei Jahren seit der Eintragung geschlossen wird. Dann braucht er die Hauptversammlung und die Eintragung ins
    Firmenbuch, sonst ist auch die Erfüllung unwirksam. Ausgenommen ist der Erwerb, wenn er der Gegenstand des
    Unternehmens ist oder in der Zwangsvollstreckung geschieht (§§ 45, 46 AktG). -/
theorem frage_grundstueck_vom_gruender_ag45 :
    pflicht45 beispiel45 = some .besteht ∧ unwirksam45 .besteht false false = .besteht ∧
    pflicht45 { beispiel45 with verguetung := 699999 } = some .nichtGeregelt ∧
    pflicht45 { beispiel45 with gegenstandDesUnternehmens := .ja } = some .ausgeschlossen := by
  decide

open AktG.Aktienbuch61 in
/-- **Frage:** Sie haben Namensaktien, stehen aber nicht im Aktienbuch. Bekommen Sie trotzdem eine Dividende?
    **Antwort:** Die Gesellschaft behandelt Sie nicht als Aktionärin oder Aktionär. Ist auch sonst niemand eingetragen,
    verfällt der Anspruch mit Ende des Geschäftsjahres, in dem die Gewinnverteilung beschlossen wurde. Melden Sie die
    Übertragung daher an und weisen Sie sie nach (§ 61 AktG). -/
theorem frage_dividende_ohne_aktienbuch_ag61 :
    giltAlsAktionaer61 ⟨2026, 1, 1⟩ false = some .ausgeschlossen ∧
    dividendeVerfallen61 false ⟨2026, 12, 31⟩ ⟨2027, 1, 1⟩ = some true ∧
    umschreibung61 ⟨2026, 1, 1⟩ true true = some .besteht := by
  decide

open AktG.Aktienbuch61 in
/-- **Frage:** Die AG verweigert die Zustimmung zum Verkauf Ihrer Aktien. Was können Sie tun?
    **Antwort:** Verweigern darf sie nur aus wichtigem Grund. Sie können beim Gericht die Gestattung beantragen; dafür muss
    der eingeforderte Betrag eingezahlt sein und niemand darf geschädigt werden. Die Gesellschaft kann die Gestattung noch
    abwenden, wenn sie binnen eines Monats nach Rechtskraft eingeschrieben einen anderen Erwerber nennt (§ 62 AktG). -/
theorem frage_zustimmung_verweigert_ag62 :
    verweigerungErlaubt62 ⟨2026, 1, 1⟩ true .nein = some .ausgeschlossen ∧
    entscheidung62 ⟨2026, 1, 1⟩ beispiel62 = some .gestatten ∧
    entscheidung62 ⟨2026, 1, 1⟩ { beispiel62 with eingeforderterBetragEingezahlt := false } = some .abweisen := by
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

end AustrianLawLean.Fragen.Gesellschaften
