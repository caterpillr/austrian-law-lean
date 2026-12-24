import AustrianLawLean.ABGB.Gesellschaft
import AustrianLawLean.UGB.Personengesellschaften
import AustrianLawLean.VerG.Organe
import AustrianLawLean.AktG.Grundzuege
import AustrianLawLean.AktG.Stimmrecht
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

open AktG.Stimmrecht in
/-- **Frage:** Sie haben Vorzugsaktien ohne Stimmrecht. Können Sie trotzdem einmal mitstimmen?
    **Antwort:** Ja, wenn Ihr Vorzug ausfällt. Ein Jahr Ausfall genügt noch nicht: Erst wenn auch im nächsten Jahr der Rückstand nicht zusätzlich
    zum vollen Vorzug dieses Jahres nachgezahlt wird, haben Sie das Stimmrecht (§ 12a Abs 2 AktG). Es bleibt, bis alle Rückstände bezahlt sind, auch später entstandene.
    Zahlt die Gesellschaft im Folgejahr alles nach, bekommen Sie keines. -/
theorem frage_vorzugsaktien_stimmrecht :
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 0), (100, 100)] = some [⟨100, .nein⟩, ⟨100, .ja⟩] ∧
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 0), (100, 200)] = some [⟨100, .nein⟩, ⟨0, .nein⟩] ∧
    vorzugsStimmrecht12a ⟨2026, 12, 24⟩ [(100, 0), (100, 150), (100, 100)] = some [⟨100, .nein⟩, ⟨50, .ja⟩, ⟨50, .ja⟩] := by
  decide

open AktG.Inhaberaktien in
/-- **Frage:** Darf unsere nicht börsennotierte AG Inhaberaktien ausgeben?
    **Antwort:** Nur in zwei Fällen: wenn ihre Aktien mit ihrem Wissen über ein multilaterales Handelssystem (eine Handelsplattform) gehandelt werden
    oder die Satzung eine Börsennotierung oder einen solchen Handel als Absicht vorsieht (§ 10 Abs 1 AktG). Sonst müssen die Aktien auf Namen
    lauten (§ 9 Abs 1). Inhaberaktien dürfen außerdem erst nach voller Einzahlung ausgegeben werden. Und bis die Aktien tatsächlich an einer Börse
    oder Handelsplattform zugelassen sind, gelten auch für diese Inhaberaktien die Regeln für Namensaktien (§ 10 Abs 3); eine Absicht in der Satzung
    allein gibt also vorerst keine gewöhnlichen Inhaberaktien. -/
theorem frage_inhaberaktien_nicht_boersennotiert :
    inhaberaktieZulaessig10 ⟨2026, 12, 24⟩ .nein false false false = some .nein ∧
    inhaberaktieZulaessig10 ⟨2026, 12, 24⟩ .nein false false true = some .ja ∧
    inhaberaktieZulaessig10 ⟨2026, 12, 24⟩ .nein true true false = some .ja ∧
    ausgabeInhaberaktie10 ⟨2026, 12, 24⟩ .ja false = some .ausgeschlossen ∧
    namensregelnAufInhaberaktien10 ⟨2026, 12, 24⟩ none none = some .besteht := by
  decide

open AktG.Inhaberaktien in
/-- **Frage:** Sie haben alte Inhaberaktien auf Papier. Was sind sie noch wert?
    **Antwort:** Durfte Ihre Gesellschaft keine Inhaberaktien mehr haben (etwa weil sie weder an der Börse ist noch eine Notierung beabsichtigt), gilt
    Ihre Aktie seit 2014 als Namensaktie: Die Beteiligung ist also nicht weg. Die Papierurkunde selbst gilt dann seit 1. Oktober 2014 als kraftlos.
    Verlangen Sie von der Gesellschaft eine Namensaktie im Austausch (§ 262 Abs 28 und 33 AktG). -/
theorem frage_alte_inhaberaktien :
    giltAlsNamensaktie262 ⟨2026, 12, 24⟩ false true .nein = some .besteht ∧
    urkundeKraftlos262 ⟨2026, 12, 24⟩ .ja = some .besteht ∧
    umtauschAnspruch262 ⟨2026, 12, 24⟩ true false true .nein = some .besteht := by
  decide +kernel

open AktG.Inhaberaktien in
/-- **Frage:** Genügt eine zehn Tage alte Depotbestätigung, um zu zeigen, dass Sie jetzt Aktionär sind?
    **Antwort:** Nein. Soll die heutige Aktionärseigenschaft bewiesen werden, darf die Bestätigung bei der Vorlage höchstens sieben Tage alt sein
    (§ 10a Abs 2 AktG). Die Satzung darf die Frist nur verkürzen, nicht verlängern. Für die Teilnahme an der Hauptversammlung einer
    börsennotierten Gesellschaft gilt ein eigener Stichtag (§ 111), der hier nicht gerechnet ist. -/
theorem frage_alte_depotbestaetigung :
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 14⟩ ⟨2026, 12, 24⟩ true none false = some .ausgeschlossen ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 14⟩ ⟨2026, 12, 24⟩ true (some 30) true = some .ausgeschlossen ∧
    alterDerDepotbestaetigung10a ⟨2026, 12, 24⟩ ⟨2026, 12, 17⟩ ⟨2026, 12, 24⟩ true none false = some .nichtGeregelt := by
  decide +kernel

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
