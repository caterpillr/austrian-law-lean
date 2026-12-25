import AustrianLawLean.EisbBFG.Geltung
import AustrianLawLean.EisbBFG.Entschaedigung
import AustrianLawLean.EisbBFG.Schlichtung

/-!
# Fragen zu den Eisenbahn-Fahrgastrechten (EisbBFG / EisbG / PFAG / AStG / VO (EU) 2021/782)

Beispielfragen zu Anwendungsbereich, Zusatzkostendeckel, Art.-19-Verspätungsentschädigung,
Zeitfahrkarten-Entschädigung, Reservierungserstattung und apf-Schlichtung nach dem
Eisenbahn-Beförderungs- und Fahrgastrechtegesetz (EisbBFG), §§ 22a, 78a, 78b EisbG, PFAG, AStG und
VO (EU) 2021/782. Die Antworten gelten im Modell (siehe Dateikopf der Module); Beträge sind frei gewählte
Beispielwerte. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: EisbBFG / EisbG / PFAG / AStG / VO (EU) 2021/782: sechs Fragen (Taxideckel vs. PRM, Erstattung unter 4 € bei Zugausfall, Fünf- vs. Sechsmonatskarte, apf-Direktbeschwerde, Streik vs. Naturkatastrophe nach Art. 19, Verjährungshemmung & 90-Tage-/1-Jahres-Frist) | `frage_taxi_deckel_prm`, `frage_erstattung_unter_vier_euro_und_reservierung`, `frage_fuenfmonatskarte_unaufgefordert`, `frage_apf_direktbeschwerde`, `frage_art19_streik_vs_unwetter`, `frage_pfag_verjaehrungshemmung_und_90_tage`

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
    `EisbBFG.Geltung.prm_ohne_kostendeckel`). Angenommen (Wertung: `.ja`): die Taxibenützung war mangels
    zumutbarer Alternative erforderlich bzw. für die PRM notwendig (bei offener Wertung `.offen` liefert das
    Modell `.wertungOffen`). Die 65 und 100 Euro stehen nur im EisbBFG: Art 17 VO (EU) 2021/782 verweist auf
    Art 32 CIV, der „angemessene Kosten“ nennt und keinen Euro-Betrag (am Wortlaut aus CELLAR geprüft,
    10. Dezember 2026). -/
theorem frage_taxi_deckel_prm :
    erstattbareZusatzkostenCent .regionalverkehr false .ja .taxi 12000 = .betragCent 6500 ∧
    erstattbareZusatzkostenCent .regionalverkehr true .ja .taxi 12000 = .betragCent 12000 ∧
    erstattbareZusatzkostenCent .regionalverkehr false .offen .taxi 12000 = .wertungOffen := by
  decide

/-! ## Erstattung unter 4 Euro bei Zugausfall und Sitzplatzreservierung -/

open AustrianLawLean.EisbBFG.Entschaedigung in
/-- **Frage:** Ein Fahrgast verlangt wegen eines vom Eisenbahnunternehmen zu vertretenden
    Zugausfalls die Erstattung einer nicht ausgenützten Sitzplatzreservierung um 3,50 Euro. Muss das
    Unternehmen diesen Betrag vollständig und gebührenfrei auszahlen, obwohl seine Bedingungen
    Beträge unter 4 Euro ausschließen? **Antwort:** Ja. Zwar dürfen Erstattungsbeträge unter 4 Euro
    nach § 9 Abs 3 Satz 2 EisbBFG grundsätzlich ausgeschlossen (`minBetragAusgeschlossen = true`) und bei
    später Stornierung (weniger als zehn Tage vor dem Gültigkeitstag, im Beispiel 5 Tage vs. 10 Tage) nach
    § 9 Abs 2 bis zu 50 % Stornogebühr erhoben werden; hat jedoch das Eisenbahnunternehmen die Nichtausnützung
    zu vertreten, ist gemäß § 9 Abs 4 EisbBFG der gesamte Betrag gebührenfrei und auch unter 4 Euro vollständig
    auszubezahlen (`EisbBFG.Entschaedigung.unternehmen_schuldet_auch_unter_400_cent`,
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
/-- **Frage:** Ein Fahrgast kauft eine Fünfmonatskarte um 100 Euro Bahnanteil (im Vergleich dazu eine
    Sechsmonatskarte um 120 Euro Bahnanteil, jeweils im Anwendungsbereich des § 3 EisbBFG und bei Anwendung
    der 4-Euro-Bagatellgrenze durch das Unternehmen), und in einem Monat wird der bekanntgegebene
    Pünktlichkeitsgrad verfehlt. Muss das Eisenbahnunternehmen die Entschädigung von sich aus unaufgefordert
    auszahlen? **Antwort:** Nein. Die unaufgeforderte Auszahlung am Laufzeitende gilt nach § 4 Abs 1 Z 3 und
    Abs 5 EisbBFG erst für Zeitfahrkarten ab sechs Monaten Geltungsdauer (bei der Sechsmonatskarte hier 200 Cent unaufgefordert); für
    Zeitfahrkarten von ein bis fünf Monaten ordnet § 5 EisbBFG ausdrücklich eine Geltendmachung durch den
    Fahrgast erst nach Ende der Geltungsdauer an und verweist sinngemäß auf die 4-Euro-Ausschlussgrenze des
    § 9 Abs 3 Satz 2 (bei der Fünfmonatskarte 200 Cent < 400 Cent → Auszahlung 0 Cent bei angewandter Grenze;
    `EisbBFG.Entschaedigung.zeitkarte_schwellen_grenze`). -/
theorem frage_fuenfmonatskarte_unaufgefordert :
    (zeitkartenEntschaedigung ⟨5, 10000, 1, true⟩ true).1 = false ∧
    (zeitkartenEntschaedigung ⟨5, 10000, 1, true⟩ true).2 = 0 ∧
    (zeitkartenEntschaedigung ⟨6, 12000, 1, true⟩ true).1 = true ∧
    (zeitkartenEntschaedigung ⟨6, 12000, 1, true⟩ true).2 = 200 := by
  decide

/-! ## Schlichtung durch die Agentur für Passagier- und Fahrgastrechte -/

open AustrianLawLean.EisbBFG.Schlichtung in
/-- **Frage:** Ein Fahrgast ärgert sich über die Verspätung eines Zuges, hat das Eisenbahnunternehmen mit
    seinem Anliegen noch gar nicht befasst und möchte sofort ein Schlichtungsverfahren bei der Agentur für
    Passagier- und Fahrgastrechte (apf) einleiten. Ist diese Direktbeschwerde zulässig? **Antwort:** Nein.
    Nach § 5 Abs 1 PFAG ist vor der Beschwerde an die apf das Unternehmen mit dem Anliegen zu befassen, und
    § 78a Abs 4 EisbG lässt die Beschwerde wegen behaupteter Verstöße gegen die VO (EU) 2021/782 oder das
    EisbBFG erst zu, nachdem das Unternehmen binnen drei Monaten gemäß Art 28 Abs 2 der VO befasst wurde und
    es zu keiner Einigung gekommen ist oder binnen einem Monat (in begründeten Fällen binnen höchstens drei
    Monaten) keine endgültige Antwort erfolgte (`EisbBFG.Schlichtung.apf_braucht_vorbefassung`,
    `EisbBFG.Schlichtung.apf_antwortfrist_grenze`). Im Beispiel wird nach einem Monat Wartezeit ohne Antwort
    kein begründeter Fall für drei Monate angenommen (Wertung `begruendeterFallDreiMonate := .nein`, sonst
    `.begruendeterFallOffen`). Wie die Befassung zu erfolgen hat (schriftlich oder mündlich), sagt § 78a Abs 4
    nicht; hier fehlt sie ganz. Dass die Dreimonatsfrist des Art 28 Abs 2 die apf-Zulassung sperrt, ist eine
    **Lesart** (§ 20 Abs 8 EisbBFG und Art 28 Abs 2 nennen keine Rechtsfolge der Versäumung;
    `EisbBFG.Schlichtung.BeschwerdefristLesart`); für diesen Fall ohne Bedeutung, weil das Unternehmen gar
    nicht befasst wurde. -/
theorem frage_apf_direktbeschwerde :
    apfZulassung { binnenDreiMonatenEingebracht := true, unternehmenVorbefasst := false }
      = .erstUnternehmenBefassen ∧
    apfZulassung { binnenDreiMonatenEingebracht := true, unternehmenVorbefasst := true,
                   wartezeitMonate := 0 }
      = .antwortfristLaeuftNoch ∧
    apfZulassung { binnenDreiMonatenEingebracht := true, unternehmenVorbefasst := true,
                   wartezeitMonate := 1 }
      = .begruendeterFallOffen ∧
    apfZulassung { binnenDreiMonatenEingebracht := true, unternehmenVorbefasst := true,
                   begruendeterFallDreiMonate := .nein, wartezeitMonate := 1 }
      = .zulaessig := by
  decide

/-! ## Fernverkehr: Streik des eigenen Personals gegen Naturkatastrophe (Art 19 VO (EU) 2021/782) -/

open AustrianLawLean.EisbBFG.Entschaedigung in
/-- **Frage:** Ein Fernverkehrszug (Einzelfahrkarte um 100 Euro, Unternehmens-Mindestbetrag 4 Euro = 400 Cent,
    keine Vorabinformation, keine Erstattung nach Art 18) erreicht das Ziel mit 65 Minuten Verspätung wegen
    eines Streiks des eigenen Personals des Eisenbahnunternehmens; ein anderer Fernverkehrszug erreicht sein
    Ziel wegen einer schweren Naturkatastrophe mit 120 Minuten Verspätung. Muss das Unternehmen beim Streik des
    eigenen Personals 25 Euro Entschädigung zahlen? **Antwort:** Ja. Nach Art 19 Abs 1 Buchst. a
    VO (EU) 2021/782 stehen im Fernverkehr ab 60 Minuten Verspätung mindestens 25 % des Fahrpreises zu (ab
    120 Minuten 50 %). Anders als noch unter der alten VO (EG) 1371/2007 (VwGH 2013/03/0105) befreit Art 19
    Abs 10 Buchst. a zwar bei nachgewiesenen außergewöhnlichen Umständen wie großen Naturkatastrophen, sofern
    sie trotz gebotener Sorgfalt unvermeidbar waren (Wertung `sorgfaltUnvermeidbar := .ja`; bei `.offen`
    ergibt sich `.befreiungSorgfaltOffen`), Streiks des Personals des Eisenbahnunternehmens fallen aber nach
    Art 19 Abs 10 UAbs 2 (für Buchst. c; für Buchst. a ergibt sich das aus Erwägungsgrund 37, eine Lesart)
    selbst bei offener Sorgfaltswertung nie unter die Befreiung
    (`EisbBFG.Entschaedigung.hoehere_gewalt_alt_vs_neu_2021_782`,
    `EisbBFG.Entschaedigung.streik_eigenes_personal_nicht_befreit`,
    `EisbBFG.Entschaedigung.art19_entschaedigung_fernverkehr_vs_regional`). -/
theorem frage_art19_streik_vs_unwetter :
    euEntschaedigungArt19Cent .fernverkehr 10000 65 false false .streikEigenesPersonal .offen 400
      = .betragCent 2500 ∧
    euEntschaedigungArt19Cent .fernverkehr 10000 120 false false .aussergewoehnlicheUmstaende .ja 400
      = .betragCent 0 ∧
    euEntschaedigungArt19Cent .fernverkehr 10000 120 false false .aussergewoehnlicheUmstaende .offen 400
      = .befreiungSorgfaltOffen := by
  decide

/-! ## apf-Verfahren nach PFAG und AStG: 90 Tage, Ein-Jahres-Grenze und Verjährungshemmung -/

open AustrianLawLean.AVG.Fristen AustrianLawLean.EisbBFG.Schlichtung in
/-- **Frage:** Ein Fahrgast befasst am 15. März 2025 das Eisenbahnunternehmen erfolglos mit seiner
    Beschwerde, bringt am 15. März 2026 eine Schlichtungsbeschwerde bei der apf ein und setzt das
    Verfahren gehörig fort; nach 30 Tagen endet das Verfahren ohne Einigung (ursprüngliches Fristende im
    Beispiel: Tag 100). Hemmt das Schlichtungsverfahren den Fortlauf der Verjährung? **Antwort:** Ja. Nach
    § 6 Abs 3 PFAG und § 18 AStG hemmen das Einbringen der Beschwerde und die gehörige Fortsetzung (Wertung
    `.ja`; bei `.offen` ergibt sich `.fortsetzungOffen`) Anfang und Fortlauf der Verjährung sowie sonstiger
    Fristen, sodass sich das Fristende im Modell um 30 Tage auf Tag 130 verschiebt (Fortlaufshemmung). Im
    Regelfall schlichtet die apf binnen 90 Tagen (§ 6 Abs 1 PFAG, § 14 Abs 1 AStG; bei 90 Tagen auch mit
    `hochkomplex := .offen` gewahrt, bei 91 Tagen mit angenommener Nicht-Hochkomplexität `.nein`
    überschritten) und darf eine Beschwerde wegen Zeitablaufs erst ablehnen, wenn bei Einbringung der
    Zeitpunkt der Befassung des Unternehmers mehr als ein Jahr zurückliegt (§ 6 Abs 2 PFAG; bei Befassung am 15. März 2025 und
    verneinter Mutwilligkeit/Betriebsbeeinträchtigung `.nein` am 15. März 2026 kein Ablehnungsgrund; der 15. März 2026 ist ein Sonntag, darum ist eine Einbringung
    am Montag, 16. März, offen, und erst ab 17. März auch bei `.offen` ablehnbar; `EisbBFG.Schlichtung.hemmung_rettet_anspruch_grenze`,
    `EisbBFG.Schlichtung.pfag_90_tage_frist_grenze`,
    `EisbBFG.Schlichtung.pfag_ein_jahr_ablehnung_grenze`). -/
theorem frage_pfag_verjaehrungshemmung_und_90_tage :
    fristEndeMitHemmung 100 true .ja 30 = .fristEnde 130 ∧
    fristEndeMitHemmung 100 true .offen 30 = .fortsetzungOffen ∧
    apfBehandlungFristgerecht 90 .offen = .ja ∧
    apfBehandlungFristgerecht 91 .nein = .nein ∧
    apfAblehnungPruefen ⟨2025, 3, 15⟩ (tagNr 2026 3 15) .nein = .keiner ∧
    apfAblehnungPruefen ⟨2025, 3, 15⟩ (tagNr 2026 3 16) .offen = .jahresfristOffen ∧
    apfAblehnungPruefen ⟨2025, 3, 15⟩ (tagNr 2026 3 17) .offen = .befassungUeberEinJahr := by
  decide

end AustrianLawLean.Fragen.Fahrgastrechte
