import AustrianLawLean.EisbBFG.Geltung
import AustrianLawLean.EisbBFG.Entschaedigung
import AustrianLawLean.EisbBFG.Schlichtung

/-!
# Fragen zu den Eisenbahn-Fahrgastrechten (EisbBFG / EisbG)

Beispielfragen zu Anwendungsbereich, Zusatzkostendeckel, Zeitfahrkarten-Entschädigung,
Reservierungserstattung und apf-Schlichtung nach dem Eisenbahn-Beförderungs- und
Fahrgastrechtegesetz (EisbBFG) sowie §§ 22a, 78a EisbG. Die Antworten gelten im Modell (siehe
Dateikopf der Module); Beträge sind frei gewählte Beispielwerte. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Fahrgastrechte

/-! ## Vorort- und Regionalverkehr: Durchgangsfahrkarte und Taxideckel -/

open AustrianLawLean.EisbBFG.Geltung in
/-- **Frage:** Im Regionalverkehr fällt ein Zug aus; eine zumutbare öffentliche Alternative gibt es
    nicht, sodass ein Fahrgast eine erforderliche Taxifahrt um 120 Euro bezahlt. Bekommt eine Person
    ohne eingeschränkte Mobilität die vollen 120 Euro ersetzt? **Antwort:** Nein. Im Vorort- und
    Regionalverkehr begrenzt § 2 Abs 2 Satz 2 EisbBFG die Entschädigung für erforderliche
    Taxibenützung mit 65 Euro (6 500 Cent; für Übernachtung mit 100 Euro). Nur für Personen mit
    Behinderung oder eingeschränkter Mobilität (PRM) sind nach § 2 Abs 2 Satz 3 auch notwendige
    höhere Kosten voll zu ersetzen (`EisbBFG.Geltung.taxi_deckel_grenze`,
    `EisbBFG.Geltung.prm_ohne_kostendeckel`). Die 65 und 100 Euro stehen nur im EisbBFG: Art 17 VO (EU) 2021/782
    verweist auf Art 32 CIV, der „angemessene Kosten“ nennt und keinen Euro-Betrag (am Wortlaut aus CELLAR
    geprüft, 10. Dezember 2026). -/
theorem frage_taxi_deckel_prm :
    erstattbareZusatzkostenCent .regionalverkehr false true .taxi 12000 = some 6500 ∧
    erstattbareZusatzkostenCent .regionalverkehr true true .taxi 12000 = some 12000 := by
  decide

/-! ## Erstattung unter 4 Euro bei Zugausfall und Sitzplatzreservierung -/

open AustrianLawLean.EisbBFG.Entschaedigung in
/-- **Frage:** Ein Fahrgast verlangt wegen eines vom Eisenbahnunternehmen zu vertretenden
    Zugausfalls die Erstattung einer nicht ausgenützten Sitzplatzreservierung um 3,50 Euro. Muss das
    Unternehmen diesen Betrag vollständig und gebührenfrei auszahlen, obwohl seine Bedingungen
    Beträge unter 4 Euro ausschließen? **Antwort:** Ja. Zwar dürfen Erstattungsbeträge unter 4 Euro
    nach § 9 Abs 3 Satz 2 EisbBFG grundsätzlich ausgeschlossen und bei später Stornierung
    (weniger als zehn Tage vor dem Gültigkeitstag) nach § 9 Abs 2 bis zu 50 % Stornogebühr erhoben
    werden; hat jedoch das Eisenbahnunternehmen die Nichtausnützung zu vertreten, ist gemäß § 9 Abs 4
    EisbBFG der gesamte Betrag gebührenfrei und auch unter 4 Euro vollständig auszubezahlen
    (`EisbBFG.Entschaedigung.unternehmen_schuldet_auch_unter_400_cent`,
    `EisbBFG.Entschaedigung.reservierung_storno_frist_grenze`). Die 4 Euro sind die nationale Grenze des § 9
    Abs 3; die VO kennt für Entschädigungen eine eigene, höchstens 4 Euro „pro Fahrkarte“ (Art 19 Abs 8). -/
theorem frage_erstattung_unter_vier_euro_und_reservierung :
    erstattungAuszahlungCent 350 true true = 350 ∧
    erstattungAuszahlungCent 350 false true = 0 ∧
    maxReservierungsGebuehrProzent 5 true = 0 ∧
    maxReservierungsGebuehrProzent 10 false = 0 := by
  decide

/-! ## Zeitfahrkarten: Fünfmonatskarte gegenüber Sechsmonatskarte -/

open AustrianLawLean.EisbBFG.Entschaedigung in
/-- **Frage:** Ein Fahrgast kauft eine Fünfmonatskarte um 100 Euro Bahnanteil, und in einem Monat
    wird der bekanntgegebene Pünktlichkeitsgrad verfehlt. Muss das Eisenbahnunternehmen die
    Entschädigung von sich aus unaufgefordert auszahlen? **Antwort:** Nein. Die unaufgeforderte
    Auszahlung am Laufzeitende gilt nach § 4 Abs 1 Z 3 und Abs 5 EisbBFG erst für Zeitfahrkarten ab
    sechs Monaten Geltungsdauer; für Zeitfahrkarten von ein bis fünf Monaten ordnet § 5 EisbBFG
    ausdrücklich eine Geltendmachung durch den Fahrgast erst nach Ende der Geltungsdauer an und
    verweist sinngemäß auf die 4-Euro-Ausschlussgrenze des § 9 Abs 3 Satz 2
    (`EisbBFG.Entschaedigung.zeitkarte_schwellen_grenze`). -/
theorem frage_fuenfmonatskarte_unaufgefordert :
    (zeitkartenEntschaedigung ⟨5, 10000, 1, true⟩ true).1 = false ∧
    (zeitkartenEntschaedigung ⟨5, 10000, 1, true⟩ true).2 = 0 ∧
    (zeitkartenEntschaedigung ⟨6, 12000, 1, true⟩ true).1 = true ∧
    (zeitkartenEntschaedigung ⟨6, 12000, 1, true⟩ true).2 = 200 := by
  decide

/-! ## Erhöhter Fahrpreis bei vergessenem Ausweis -/

open AustrianLawLean.EisbBFG.Entschaedigung in
/-- **Frage:** Eine Fahrgästin wird ohne Fahrausweis angetroffen, erhält eine Zahlungsaufforderung
    über 105 Euro erhöhten Fahrpreis und weist nachträglich ihren im Kontrollzeitpunkt gültigen
    persönlichen Fahrausweis nach. Darf das Eisenbahnunternehmen mehr als 10,50 Euro verlangen?
    **Antwort:** Nein. Nach § 15 Abs 3 EisbBFG ist der erhöhte Fahrpreis bei Nachbringen eines im
    Kontrollzeitpunkt gültigen, namentlich auf die Person ausgestellten Fahrausweises um mindestens
    90 % zu reduzieren, sodass höchstens 10 % verbleiben
    (`EisbBFG.Entschaedigung.erhoehter_fahrpreis_nachlass_beispiel`). -/
theorem frage_erhoehter_fahrpreis_nachlass :
    maxRestNachAusweisnachweisCent 10500 true = 1050 := by
  decide

/-! ## Schlichtung durch die Agentur für Passagier- und Fahrgastrechte -/

open AustrianLawLean.EisbBFG.Schlichtung in
/-- **Frage:** Ein Fahrgast ärgert sich über die Verspätung eines Zuges, hat das Eisenbahnunternehmen mit
    seinem Anliegen noch gar nicht befasst und möchte sofort ein Schlichtungsverfahren bei der Agentur für
    Passagier- und Fahrgastrechte (apf) einleiten. Ist diese Direktbeschwerde zulässig? **Antwort:** Nein.
    Nach § 5 Abs 1 PFAG ist vor der Beschwerde an die apf das Unternehmen mit dem Anliegen zu befassen, und
    § 78a Abs 4 EisbG lässt die Beschwerde wegen behaupteter Verstöße gegen die VO (EU) 2021/782 oder das
    EisbBFG erst zu, nachdem das Unternehmen gemäß Art. 28 Abs 2 der VO befasst wurde und es zu keiner Einigung
    gekommen ist oder binnen einem Monat (in begründeten Fällen binnen höchstens drei Monaten) keine endgültige
    Antwort erfolgte (`EisbBFG.Schlichtung.apf_braucht_vorbefassung`,
    `EisbBFG.Schlichtung.apf_antwortfrist_grenze`). Wie die Befassung zu erfolgen hat (schriftlich oder
    mündlich), sagt § 78a Abs 4 nicht; hier fehlt sie ganz. -/
theorem frage_apf_direktbeschwerde :
    apfZulassung { unternehmenVorbefasst := false } = .erstUnternehmenBefassen ∧
    apfZulassung { unternehmenVorbefasst := true, wartezeitMonate := 0 } = .antwortfristLaeuftNoch ∧
    apfZulassung { unternehmenVorbefasst := true, wartezeitMonate := 1 } = .zulaessig := by
  decide

end AustrianLawLean.Fragen.Fahrgastrechte
