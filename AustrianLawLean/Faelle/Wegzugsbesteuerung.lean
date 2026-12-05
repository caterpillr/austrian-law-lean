import AustrianLawLean.EStG.Altbestand
import AustrianLawLean.EStG.Verlustausgleich
import AustrianLawLean.EStG.Wegzug
import AustrianLawLean.EStG.WegzugBetrieb
import AustrianLawLean.EStG.WegzugFolgen

/-!
# Fall 5.13: Daniel zieht mit Depot, Bitcoin und Einzelunternehmen nach Deutschland

## Sachverhalt

Daniel ist selbständiger Softwareentwickler in Wien (Einzelunternehmen). Er hat ein Aktiendepot bei einer
inländischen Bank: Alpha-Aktien, gekauft am 10. März 2009 für 10 000 Euro (Wert 40 000 Euro), Beta-Aktien,
gekauft am 15. Juni 2015 für 50 000 Euro (Wert 80 000 Euro), und Gamma-Aktien, gekauft am 3. Mai 2021 für
12 000 Euro (Wert nur noch 9 000 Euro). Dazu kommt Bitcoin, gekauft im April 2023 für 20 000 Euro (Wert
100 000 Euro). Am 1. Juli 2027 zieht er nach Deutschland und gibt Wohnsitz und gewöhnlichen Aufenthalt im
Inland auf. Sein Betrieb hat 2027 einen laufenden Gewinn von 80 000 Euro; das Anlagevermögen (Software,
Ausstattung) hat 50 000 Euro stille Reserven, das Umlaufvermögen (Forderungen, Vorräte) 10 000 Euro. Was
kostet der Wegzug, was ändert sich beim Umzug in die Schweiz oder nach Dubai (kein EU/EWR-Staat), bei der
Rückkehr nach drei Jahren und bei einem Verkauf unter dem Wegzugswert?

## Was der Fall zeigt

* **Der Wegzug ist eine Veräußerung zum gemeinen Wert, aber nur für den Neubestand:** Alpha (Altbestand)
  löst nichts aus, Beta 30 000 Euro Gewinn, Gamma 3 000 Euro Verlust, Bitcoin 80 000 Euro; zusammen
  107 000 Euro, bei 27,5 % sind das 29 425 Euro Steuer nach dem Verlustausgleich (`daniel_einkuenfte`,
  `daniel_steuer`).
* **Deutschland mit Antrag: nichts zahlen, aber nachweisen:** Die Steuer wird nicht festgesetzt
  (`daniel_deutschland`). Weil die Einkünfte über 100 000 Euro liegen, muss er jährlich nachweisen, dass
  nichts passiert ist, jeweils bis zum Ende des Folgejahres (Beispiel mit Nachweisjahr 2027: bis 31. Dezember
  2028; maßgebend ist nach den Materialien das Jahr des Bescheids, der die Schuld nicht festsetzt;
  `daniel_nachweis`). Ohne Antrag, in die Schweiz oder
  nach Dubai sind die 29 425 Euro sofort fällig (`daniel_drittstaat`).
* **Verkauf unter dem Wegzugswert:** Verkauft er den Bitcoin 2029 für 70 000 Euro, bleibt die Steuer auf
  50 000 Euro statt 80 000 Euro Bemessung (13 750 statt 22 000 Euro); verkauft er unter den Kosten, entsteht
  keine Schuld und kein Verlust (`daniel_verkauf`).
* **Rückkehr nach drei Jahren (1. Juli 2030):** Die Rückkehr setzt die Schuld nicht fest. Hat Beta bei der
  Rückkehr 70 000 Euro Wert und verkauft er für 65 000 Euro, sind es 15 000 Euro Einkünfte, bei sofort
  versteuertem Wegzug (Dubai) stattdessen ein Verlust von 5 000 Euro, weil dort der gemeine Wert bei der
  Rückkehr die Anschaffungskosten sind (`daniel_rueckkehr`). Die Kosten gelten höchstens mit dem gemeinen
  Wert bei der Rückkehr (`wiedereintritt_ak_hoechstens_urspruenglich`).
* **Ein späterer Wegzug in einen Drittstaat setzt die Schuld fest, die Rückkehr nicht
  (`daniel_ausloeser`).**
* **Der Betrieb:** Bleibt die Betriebsstätte in Österreich, löst der Wegzug beim Betrieb nichts aus (**Anwendung**,
  Lage als Parameter). Verlegt Daniel den Betrieb nach Deutschland, deckt er 60 000 Euro stille Reserven auf
  (29 456 Euro Einkommensteuer mehr); auf Antrag zahlt er sie in Raten, das Anlagevermögen über fünf, das
  Umlaufvermögen über zwei Jahre. Nach Dubai ist alles sofort fällig (`daniel_betrieb`, `daniel_raten`).
  Verkauft er den Betrieb später, werden die offenen Raten fällig (`daniel_faelligstellung`).
* **Fristen laufen über das gemeinsame Datum:** Drei Jahre nach dem Wegzug sind 1 096 Tage
  (`daniel_fristen`).

## Verwendete Normen

RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
EStG 1988 § 27 (`NOR40278425`), § 27a (`NOR40263362`), § 1 (`NOR40274820`), § 6 (`NOR40254928`), § 31
(`NOR40137548`), § 98 (`NOR40205210`), § 124b Z 185, Z 384 und Z 493 (`NOR40280839`), § 27b (`NOR40254900`).
Rechtsprechung: VwGH 2013/13/0038 (RS X01), VwGH 2005/15/0076 (RS X01, X02, X04).

## Nicht modelliert

* Doppelbesteuerungsabkommen mit Deutschland, Schweiz und den Vereinigten Arabischen Emiraten (Ansässigkeit,
  Besteuerungsrecht an der Betriebsstätte), deutsche Wegzugsbesteuerung und Anrechnung im Ausland (die
  Wertminderung nach dem Wegzug zählt hier, soweit sie nicht im Ausland berücksichtigt wird; dieser Punkt ist
  Parameter).
* Die Bewertung des gemeinen Werts und des Fremdvergleichswerts (jeweils Eingabe), Umgründung, Wegzug einer
  Gesellschaft, Derivate, Stückzinsen und Dividenden vor dem Wegzug.
* Die Wegzugseinkünfte im Betrieb und im Privatvermögen im Einzelnen: Die Betriebsschuld ist die Tarifsteuer
  mit und ohne Aufdeckung (**Annahme**), die Kapitalschuld 27,5 % vom Jahressaldo.
* Meldewesen (die Abmeldung beim Meldeamt ist nicht der Wegzug im Sinn von § 1 EStG).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Wegzugsbesteuerung

open EStG Altbestand WegzugFolgen WegzugBetrieb Grundlagen

/-- Teil 1: Einkünfte aus dem Wegzug am 1. Juli 2027 in Cent: Alpha (Altbestand) null, Beta 30 000 Euro,
    Gamma minus 3 000 Euro, Bitcoin 80 000 Euro; Summe 107 000 Euro. -/
theorem daniel_einkuenfte :
    Wegzug.einkuenfteBeiBehandlung (behandlung .koerperschaftsanteil ⟨2009, 3, 10⟩ ⟨2027, 7, 1⟩ false)
      (.wegzug true) 4000000 1000000 = some 0 ∧
    Wegzug.einkuenfteBeiBehandlung (behandlung .koerperschaftsanteil ⟨2015, 6, 15⟩ ⟨2027, 7, 1⟩ false)
      (.wegzug true) 8000000 5000000 = some 3000000 ∧
    Wegzug.einkuenfteBeiBehandlung (behandlung .koerperschaftsanteil ⟨2021, 5, 3⟩ ⟨2027, 7, 1⟩ false)
      (.wegzug true) 900000 1200000 = some (-300000) ∧
    einkuenfteKrypto 2023 4 (.wegzug .euEwr) 10000000 2000000 = 8000000 ∧
    summeEinkuenfte [0, 3000000, -300000, 8000000] = 10700000 := by decide

/-- Teil 2: Steuer: Gewinne 110 000 Euro, Verlust 3 000 Euro, nach dem Verlustausgleich 29 425 Euro
    (27,5 % von 107 000 Euro). -/
theorem daniel_steuer :
    Verlustausgleich.steuerJahr 300000 11000000 = 2942500 ∧ steuerAufBemessung 10700000 = 2942500 := by
  decide

/-- Teil 3: Wegzug nach Deutschland: mit Antrag nicht festgesetzt; ohne Antrag sofort fällig. -/
theorem daniel_deutschland :
    abgabenschuld true (.wegzug .euEwr) true = .nichtFestgesetzt ∧
    abgabenschuld true (.wegzug .euEwr) false = .sofortFaellig := by decide

/-- Teil 4: Schweiz oder Dubai (kein EU/EWR-Staat): sofort fällig, auch mit Antrag. -/
theorem daniel_drittstaat :
    abgabenschuld true (.wegzug .drittstaat) true = .sofortFaellig ∧
    abgabenschuld true (.wegzug .drittstaat) false = .sofortFaellig := by decide

/-- Teil 5: Nachweispflicht: 107 000 Euro sind mehr als 100 000 Euro; für das Nachweisjahr 2027 bis
    31. Dezember 2028 (Jahr des Bescheids, der nicht festsetzt, nach den Materialien zu lit f; hier angenommen 2027); bleibt der Nachweis aus,
    ist die Schuld festzusetzen. -/
theorem daniel_nachweis :
    nachweispflicht (summeEinkuenfte [0, 3000000, -300000, 8000000]) = true ∧
    nachweisFrist 2027 = ⟨2028, 12, 31⟩ ∧ nachweisRechtzeitig 2027 ⟨2028, 11, 3⟩ = true ∧
    nachweisVerletzt true false = true ∧ loestFestsetzungAus .nachweisVerletzt = true := by decide

/-- Teil 6: Bitcoin 2029 für 70 000 Euro verkauft (Wegzugswert 100 000, Kosten 20 000 Euro): Bemessung
    50 000 Euro, Steuer 13 750 Euro; für 120 000 Euro: 80 000 Euro und 22 000 Euro; für 15 000 Euro (unter
    den Kosten): null. -/
theorem daniel_verkauf :
    bemessungNachVeraeusserung 10000000 2000000 7000000 false = 5000000 ∧
    steuerAufBemessung 5000000 = 1375000 ∧
    bemessungNachVeraeusserung 10000000 2000000 12000000 false = 8000000 ∧
    steuerAufBemessung 8000000 = 2200000 ∧
    bemessungNachVeraeusserung 10000000 2000000 1500000 false = 0 := by decide

/-- Teil 7: Rückkehr (Beta: Kosten 50 000, Wert bei Rückkehr 70 000, Verkauf für 65 000 Euro): bei nicht
    festgesetzter Schuld 15 000 Euro Einkünfte, nach sofortiger Besteuerung (Dubai) minus 5 000 Euro. -/
theorem daniel_rueckkehr :
    einkuenfteNachRueckkehr true 6500000 5000000 7000000 0 = 1500000 ∧
    einkuenfteNachRueckkehr false 6500000 5000000 7000000 0 = -500000 := by decide

/-- Teil 8: Auslöser: Veräußerung, späterer Wegzug nach Dubai oder verletzter Nachweis setzen die Schuld
    fest, die Rückkehr nicht. -/
theorem daniel_ausloeser :
    loestFestsetzungAus .veraeusserung = true ∧ loestFestsetzungAus .spaeterWegzugDrittstaat = true ∧
    loestFestsetzungAus .wiedereintritt = false := by decide

/-- Teil 9: Betrieb: Bleibt er im Inland, kein Tatbestand; verlegt nach Deutschland: Tatbestand, Raten auf
    Antrag; nach Dubai: Tatbestand, keine Raten. Die Schuld aus 60 000 Euro Reserven bei 80 000 Euro laufendem
    Einkommen ist 29 456 Euro. -/
theorem daniel_betrieb :
    tatbestand .bleibtImInland = false ∧ tatbestand (.ueberfuehrt .euEwr) = true ∧
    ratenMoeglich (.ueberfuehrt .euEwr) true = true ∧ ratenMoeglich (.ueberfuehrt .euEwr) false = false ∧
    ratenMoeglich (.ueberfuehrt .drittstaat) true = false ∧
    schuld Tarif.tarif2027 8000000 6000000 = 2945600 := by decide

/-- Teil 10: Raten: Die Schuld 29 456 Euro verteilt sich im Verhältnis der Reserven (50 000 zu 10 000 Euro)
    auf 24 546,66 Euro Anlagevermögen (fünf Raten) und 4 909,34 Euro Umlaufvermögen (zwei Raten); Bescheid am
    15. März 2028: erste Rate am 15. April 2028, weitere am 30. Juni 2029 und folgende. -/
theorem daniel_raten :
    ratenAnzahl true = 5 ∧ ratenAnzahl false = 2 ∧
    2945600 * 5000000 / 6000000 = 2454666 ∧ 2945600 - 2454666 = 490934 ∧
    ratenListe 2454666 5 = [490934, 490933, 490933, 490933, 490933] ∧
    ratenListe 490934 2 = [245467, 245467] ∧
    ratenTermine ⟨2028, 3, 15⟩ 2 = [⟨2028, 4, 15⟩, ⟨2029, 6, 30⟩] ∧
    (ratenListe 2454666 5).sum = 2454666 := by decide

/-- Teil 11: Verkauft Daniel den Betrieb nach der zweiten Rate, sind die offenen Raten des
    Anlagevermögens fällig (1 472 799 Cent); die Anzeige an das Finanzamt ist binnen drei Monaten fällig. -/
theorem daniel_faelligstellung :
    faelligstellung .veraeussertOderAusgeschieden = true ∧ restSchuld 2454666 5 2 = 1472799 ∧
    anzeigefrist ⟨2029, 11, 30⟩ = ⟨2030, 2, 28⟩ := by decide

/-- Teil 12: Fristen über das gemeinsame Datum: Wegzug 1. Juli 2027, Rückkehr nach drei Jahren am 1. Juli
    2030, das sind 1 096 Tage (2028 ist ein Schaltjahr). -/
theorem daniel_fristen :
    Datum.plusJahre ⟨2027, 7, 1⟩ 3 = ⟨2030, 7, 1⟩ ∧
    Datum.toTag ⟨2030, 7, 1⟩ - Datum.toTag ⟨2027, 7, 1⟩ = 1096 := by decide

/-- Teil 13: Wegzug und Wohnsitz: Gibt Daniel Wohnsitz und Aufenthalt auf, ist das Besteuerungsrecht
    eingeschränkt; behält er die Wiener Wohnung, nur bei Abkommensansässigkeit in Deutschland. -/
theorem daniel_wohnsitz :
    besteuerungsrechtEingeschraenkt false false false = true ∧
    besteuerungsrechtEingeschraenkt true false false = false ∧
    besteuerungsrechtEingeschraenkt true false true = true := by decide

end AustrianLawLean.Faelle.Wegzugsbesteuerung
