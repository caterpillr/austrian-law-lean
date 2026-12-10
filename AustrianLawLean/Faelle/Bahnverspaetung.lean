import AustrianLawLean.EisbBFG.Geltung
import AustrianLawLean.EisbBFG.Entschaedigung
import AustrianLawLean.EisbBFG.Schlichtung

/-!
# Fall: Verspätete Regionalbahn, Jahreskarte und Schlichtung bei der apf

**Fiktiver Fall zur Veranschaulichung, keine Entscheidung und kein Ausschnitt aus einer Akte.** Alle Rollen, Daten
und Zahlen sind erfunden.

## Sachverhalt

Miriam pendelt werktäglich auf einer Hauptbahn im Regionalverkehr mit einer Jahreskarte
(Geltungsdauer bis 31. Dezember 2026, Bahnanteil 960 Euro); für ihren Sohn kauft sie daneben eine
Fünfmonatskarte (Bahnanteil 150 Euro). In zwei Monaten dieses Jahres erreicht der Regionalverkehr den vom
Unternehmen bekanntgegebenen Pünktlichkeitsgrad nicht (er liegt, wie das Gesetz es für den Regionalverkehr verlangt,
bei mindestens 95 %); nur einer dieser beiden Monate liegt in der Geltungsdauer der Fünfmonatskarte. Außerdem fällt
an einem Abend ihr letzter Regionalzug aus; mangels zumutbarer öffentlicher Alternative nehmen sowohl Miriam als auch
ihre Mitreisende Katrin (Person mit eingeschränkter Mobilität) ein erforderliches Taxi um jeweils
85 Euro. Eine separat gebuchte Sitzplatzreservierung über 3,50 Euro konnte Miriam wegen des vom
Unternehmen zu vertretenden Zugausfalls nicht nutzen; sie prüft auch, was bei einer
Stornierung zehn Tage im Voraus gilt und was beim Nachweis eines vergessenen persönlichen
Fahrausweises gegenüber 105 Euro erhöhtem Fahrpreis. Nach schriftlicher Beschwerde beim
Eisenbahnunternehmen erhält sie binnen eines Monats keine endgültige Antwort und ruft die Agentur
für Passagier- und Fahrgastrechte (apf) an. Ein anderer Fahrgast, der Katrin im Zug bedroht hat, wird vom
Unternehmen ohne rechtskräftiges Straferkenntnis für sieben Monate von der Beförderung ausgeschlossen; zudem soll
geklärt werden, bis wann das Infrastrukturunternehmen die Echtzeitdaten nach Art. 10 VO (EU) 2021/782 wegen
technischer Undurchführbarkeit noch zurückhalten darf.

## Was der Fall zeigt

* **Verkehrsarten, Taxideckel und Echtzeitdaten-Auslaufdatum:** Im Regionalverkehr gilt Art. 12
  VO (EU) 2021/782 (Durchgangsfahrkarten), im Vorortverkehr nicht; die Zeitfahrkarten-Entschädigung (§ 3 EisbBFG)
  gilt in beiden, im Stadtverkehr nicht (`teil1_geltung_und_kostendeckel`). Miriams erforderliche Taxikosten werden nach
  § 2 Abs 2 Satz 2 bei 65 Euro (6 500 Cent) gedeckelt, Katrins notwendige Kosten als Person mit eingeschränkter
  Mobilität nach Satz 3 in Höhe von 85 Euro (8 500 Cent) ersetzt. Die 65 Euro stammen aus dem EisbBFG, nicht aus der
  VO: Art 17 VO (EU) 2021/782 verweist auf Art 32 CIV, der „angemessene Kosten“ nennt und keinen Euro-Betrag (am
  Wortlaut aus CELLAR geprüft, 10. Dezember 2026). Die technische Ausnahme für Echtzeitdaten endet mit Ablauf des
  7. Juni 2030 (Art 2 Abs 5 VO: „Bis zum 7. Juni 2030“); sie betrifft das Infrastrukturunternehmen, nicht Miriams
  Ansprüche.
* **Jahreskarte gegen Fünfmonatskarte und 50-Cent-Rundung:** Bei Miriams Jahreskarte (96 000 Cent /
  12 = 8 000 Cent im Monat; 10 % = 800 Cent) beträgt der gesetzliche Mindestbetrag für zwei verfehlte Monate
  1 600 Cent; das Unternehmen zahlt ihn am Ende der Geltungsdauer unaufgefordert (§ 4 Abs 1 Z 3 bis 5; höhere Beträge
  darf es im Vorhinein bekanntgeben). Auf unrunde Beträge wirkt die 50-Cent-Rundung (726 Cent → 750 Cent, 725 Cent →
  700 Cent). Bei der Fünfmonatskarte (15 000 Cent / 5 = 3 000 Cent im Monat; 10 % = 300 Cent) fällt nur ein Monat an:
  300 Cent liegen unter 4 Euro, es wird nichts unaufgefordert gezahlt, und das Unternehmen kann den Betrag nach
  § 5 iVm § 9 Abs 3 Satz 2 von der Auszahlung ausschließen; lägen beide Monate in der Geltungsdauer, ergäben sich
  600 Cent (`teil2_zeitkarte_rundung_und_frist`); die 4 Euro sind die nationale Grenze des § 9 Abs 3, nicht die der
  VO (Art 19 Abs 8: höchstens 4 EUR „pro Fahrkarte“, im Regionalverkehr nach § 2 Abs 2 EisbBFG nicht anwendbar). Die Jahresfrist endet nach der Lesart des Modells am 31. Dezember
  2027, nach der Gegenlesart einen Tag später.
* **Sitzplatzreservierung unter 4 Euro und Ausweisnachweis:** Da das Unternehmen den Ausfall zu
  vertreten hat, entfallen sowohl die 4-Euro-Grenze als auch jede Stornogebühr (§ 9 Abs 4 EisbBFG).
  Beim Nachbringen eines gültigen persönlichen Fahrausweises sinkt der erhöhte Fahrpreis von 105
  Euro auf höchstens 10,50 Euro (`teil3_reservierung_und_kontrolle`).
* **apf-Vorbefassung, PFAG-Verfahren, Ausschluss und Schienen-Control Kommission:** Nach 1 Monat ohne
  endgültige Antwort ist der Antrag bei der apf zulässig (§ 78a Abs 4 EisbG), sofern kein begründeter Fall
  für die dreimonatige Antwortfrist vorliegt (im Fall als Wertung `.nein` angenommen; bei `.offen` bleibt
  die Zulässigkeit offen). Die apf ist als AS-Stelle nach § 4 Abs 1 Z 4 AStG im Eisenbahnverkehr allein
  zuständig (die Auffangschlichtungsstelle nach § 4 Abs 2 AStG greift nur außerhalb der Z 1 bis 7), behandelt
  die Beschwerde im Regelfall binnen 90 Tagen (§ 6 Abs 1 PFAG, § 14 Abs 1 AStG), und das gehörig fortgesetzte
  Verfahren (als Wertung `.ja` angenommen) hemmt Anfang und Fortlauf der Verjährung (§ 6 Abs 3 PFAG, § 18 AStG;
  im Modell Fortlaufshemmung um 30 Tage ab Tag 100 auf Tag 130). Kommt keine einvernehmliche Lösung zustande
  und gibt die apf eine unverbindliche Empfehlung nach § 6 Abs 4 PFAG ab, kann die Schienen-Control Kommission
  diese Empfehlung — und nur in deren Umfang — zur Entschädigung, Erstattung oder Hilfeleistung nach § 78a
  Abs 6 EisbG für verbindlich erklären. Der Ausschluss des anderen Fahrgasts ohne Straferkenntnis darf nach
  § 19 Abs 1 EisbBFG höchstens sechs Monate dauern, sieben sind nicht zulässig (`teil4_schlichtung_und_sck`).

## Verwendete Normen

RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten
Modulen: EisbBFG §§ 1, 2 (`NOR40263466`, `NOR40263467`, ab 8. Juni 2030 `NOR40263468`), §§ 3, 4, 5,
6, 7, 8, 9, 10, 15, 19, 20, 33 (`NOR40148433`, `NOR40263470`, `NOR40263471`, `NOR40263472`,
`NOR40148437`, `NOR40263473`, `NOR40263482`, `NOR40263507`, `NOR40263512`, `NOR40263513`,
`NOR40263514`, `NOR40263516`); EisbG §§ 22a, 78a, 78b (`NOR40263518`, `NOR40263520`, `NOR40264203`);
PFAG §§ 1, 2, 5, 6, 8a (`NOR40263457`, `NOR40263458`, `NOR40263460`, `NOR40263461`, `NOR40263464`);
AStG §§ 1, 4, 6, 14, 18 (`NOR40173782`, `NOR40173785`, `NOR40173787`, `NOR40173795`, `NOR40173799`);
ABGB § 902 (`NOR12018626`).

## Nicht modelliert

* Gerichtliche Durchsetzung weitergehender Schadenersatzansprüche sowie die gerichtliche Anfechtung von
  Bescheiden der Schienen-Control Kommission (§ 84 EisbG).
* Abweichende tarifliche Kulanzregelungen in den Beförderungsbedingungen des konkreten Unternehmens.
* Ob der Pünktlichkeitsgrad in den beiden Monaten tatsächlich verfehlt wurde sowie die Wertungen
  (Erforderlichkeit/Notwendigkeit des Taxis `.ja`, kein begründeter Dreimonatsfall `.nein`, gehörige
  Fortsetzung `.ja`): Alle diese Angaben sind Eingaben des Falls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Bahnverspaetung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.EisbBFG.Geltung
open AustrianLawLean.EisbBFG.Entschaedigung
open AustrianLawLean.EisbBFG.Schlichtung

/-- Teil 1: Regionalverkehr eröffnet Art 12 (im Gegensatz zum Vorortverkehr); die Zeitfahrkarten-Regeln gelten
    im Regional- und Vorortverkehr, nicht im Stadtverkehr; im Stadtverkehr bleibt die Erstattung nach § 9 erhalten.
    Angenommen (Wertung: `.ja`): Miriams und Katrins Taxibenützung um 8 500 Cent war mangels zumutbarer
    öffentlicher Alternative erforderlich bzw. notwendig; Miriams Ersatz wird bei 6 500 Cent gedeckelt, Katrins
    (PRM) mit 8 500 Cent voll ersetzt (bliebe die Erforderlichkeit `.offen`, ergäbe sich `.wertungOffen`). Die
    Echtzeitdaten-Ausnahme endet am 7. Juni 2030 (Parameter: technische Undurchführbarkeit `true`). -/
theorem teil1_geltung_und_kostendeckel :
    euBestimmungGilt .hauptbahn .regionalverkehr .art12Durchgangsfahrkarte = true ∧
    euBestimmungGilt .hauptbahn .vorortverkehr .art12Durchgangsfahrkarte = false ∧
    zeitfahrkartenGelten .hauptbahn .regionalverkehr = true ∧
    zeitfahrkartenGelten .hauptbahn .vorortverkehr = true ∧
    zeitfahrkartenGelten .hauptbahn .stadtverkehr = false ∧
    erstattungGilt .hauptbahn = true ∧
    erstattbareZusatzkostenCent .regionalverkehr false .ja .taxi 8500 = .betragCent 6500 ∧
    erstattbareZusatzkostenCent .regionalverkehr true .ja .taxi 8500 = .betragCent 8500 ∧
    erstattbareZusatzkostenCent .regionalverkehr false .offen .taxi 8500 = .wertungOffen ∧
    echtzeitAusnahmeGilt (tagNr 2030 6 7) true = true ∧
    echtzeitAusnahmeGilt (tagNr 2030 6 8) true = false := by
  decide

/-- Teil 2: Jahreskarte (960 Euro, 2 verfehlte Monate, § 3 anwendbar `true`, Bagatellgrenze vom Unternehmen
    angewandt `true`) bringt mindestens 1 600 Cent unaufgefordert; die 50-Cent-Rundung springt zwischen 725
    und 726 Cent; die Fünfmonatskarte (150 Euro, ein verfehlter Monat in der Geltungsdauer, Bagatellgrenze
    angewandt `true`) fällt unter § 5 und die 4-Euro-Grenze, bei zwei verfehlten Monaten ergäben sich 600 Cent;
    der Pünktlichkeitsgrad von 95 % erfüllt die starre Grenze im Regionalverkehr; die Jahresfrist ab
    Geltungsende 31. 12. 2026 wahrt nach der Lesart des Modells den 31. 12. 2027 und erlischt am 1. 1. 2028. -/
theorem teil2_zeitkarte_rundung_und_frist :
    zeitkartenEntschaedigung ⟨12, 96000, 2, true⟩ true = (true, 1600) ∧
    zeitkartenEntschaedigung ⟨5, 15000, 1, true⟩ true = (false, 0) ∧
    zeitkartenEntschaedigung ⟨5, 15000, 2, true⟩ true = (false, 600) ∧
    runde50Cent 725 = 700 ∧
    runde50Cent 726 = 750 ∧
    puenktlichkeitZulaessig .regionalverkehr 95 = some true ∧
    anspruchFristgerecht ⟨2026, 12, 31⟩ (tagNr 2027 12 31) = true ∧
    anspruchFristgerecht ⟨2026, 12, 31⟩ (tagNr 2028 1 1) = false := by
  decide

/-- Teil 3: Sitzplatzreservierung über 3,50 Euro (Unternehmen schließt Beträge unter 4 Euro aus:
    `minBetragAusgeschlossen = true`) wird bei Bahnverschulden (`true`) ohne 4-Euro-Grenze und ohne
    Stornogebühr voll erstattet (ohne Bahnverschulden `false`: 0 Cent; Stornogebühr bei 9 vs. 10 Tagen ohne
    Bahnverschulden: 50 % vs. 0 %); bei nachträglichem Ausweisnachweis (`true`) bleiben von 105 Euro höchstens
    10,50 Euro. -/
theorem teil3_reservierung_und_kontrolle :
    erstattungAuszahlungCent 350 true true = 350 ∧
    erstattungAuszahlungCent 350 false true = 0 ∧
    maxReservierungsGebuehrProzent 9 false = 50 ∧
    maxReservierungsGebuehrProzent 10 false = 0 ∧
    maxRestNachAusweisnachweisCent 10500 true = 1050 := by
  decide

/-- Teil 4: Nach fristgerechter Vorbefassung des Unternehmens binnen 3 Monaten (`true`) ist die apf-Beschwerde
    nach Ablauf eines Monats ohne endgültige Antwort zulässig, sofern kein begründeter Fall für eine
    dreimonatige Antwortfrist vorliegt (Wertung: `begruendeterFallDreiMonate := .nein`; bei `.offen` ergibt
    sich `.begruendeterFallOffen`). Die apf ist im Eisenbahnverkehr (EWR-Verbraucher `true`, österreichisches
    Unternehmen `true`) zuständig; ihre 90-Tage-Frist ist bei 90 Tagen auch ohne Entscheidung über
    Hochkomplexität (`.offen`) gewahrt, und 30 Tage Schlichtungsverfahren bei ursprünglichem Fristende Tag 100
    verschieben das Ende bei angenommener gehöriger Fortsetzung (Wertung `.ja`) auf Tag 130. Die
    Schienen-Control Kommission kann nur eine nach § 6 Abs 4 PFAG abgegebene Empfehlung (und nur in deren
    Umfang) zu Entschädigung und Erstattung für verbindlich erklären. Ein Beförderungsausschluss ohne
    Straferkenntnis darf nach § 19 Abs 1 EisbBFG höchstens sechs Monate dauern (sieben Monate wie beim anderen
    Fahrgast: nicht zulässig). -/
theorem teil4_schlichtung_und_sck :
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
      = .zulaessig ∧
    zustaendigeSchlichtungsstelle .eisenbahnFahrgast true true = .apf ∧
    apfBehandlungFristgerecht 90 .offen = .ja ∧
    fristEndeMitHemmung 100 true .ja 30 = .fristEnde 130 ∧
    sckVerbindlichMoeglich true true .fahrpreisEntschaedigung = true ∧
    sckVerbindlichMoeglich true false .fahrpreisEntschaedigung = false ∧
    sckVerbindlichMoeglich true true .sonstigerTarifverstoss = false ∧
    ausschlussZulaessig { grundZ1BisZ4 := .ja, aufBehinderungZurueckzufuehren := .nein,
                          dauerMonate := some 6 } = .ja ∧
    ausschlussZulaessig { grundZ1BisZ4 := .ja, aufBehinderungZurueckzufuehren := .nein,
                          dauerMonate := some 7 } = .nein := by
  decide

end AustrianLawLean.Faelle.Bahnverspaetung
