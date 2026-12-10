import AustrianLawLean.EisbBFG.Geltung
import AustrianLawLean.EisbBFG.Entschaedigung
import AustrianLawLean.EisbBFG.Schlichtung

/-!
# Fall 4.16: Verspätete Regionalbahn, Jahreskarte und Schlichtung bei der apf

## Sachverhalt

Miriam pendelt werktäglich auf einer Hauptbahn im Regionalverkehr mit einer Jahreskarte
(Geltungsdauer bis 31. Dezember 2026, Bahnanteil 960 Euro); für ihren Sohn kauft sie daneben eine
Fünfmonatskarte (Bahnanteil 150 Euro). In zwei Monaten erreicht der Regionalverkehr den
vorgeschriebenen Pünktlichkeitsgrad von mindestens 95 % nicht. Außerdem fällt an einem Abend ihr
letzter Regionalzug aus; mangels zumutbarer öffentlicher Alternative nehmen sowohl Miriam als auch
ihre Mitreisende Katrin (Person mit eingeschränkter Mobilität) ein notwendiges Taxi um jeweils
85 Euro. Eine separat gebuchte Sitzplatzreservierung über 3,50 Euro konnte Miriam wegen des vom
Unternehmen zu vertretenden Zugausfalls nicht nutzen; später kontrolliert sie auch, was bei einer
frühzeitigen Stornierung zehn Tage im Voraus und beim Nachweis eines vergessenen persönlichen
Fahrausweises gegenüber 105 Euro erhöhtem Fahrpreis gilt. Nach schriftlicher Beschwerde beim
Eisenbahnunternehmen erhält sie binnen eines Monats keine endgültige Antwort und ruft die Agentur
für Passagier- und Fahrgastrechte (apf) an; zudem soll geklärt werden, wann das
Infrastrukturunternehmen Echtzeitdaten nach Art. 10 VO (EU) 2021/782 zwingend weitergeben muss.

## Was der Fall zeigt

* **Verkehrsarten, Taxideckel und Echtzeitdaten-Auslaufdatum:** Im Regionalverkehr gelten Art. 12
  VO (EU) 2021/782 (Durchgangsfahrkarten) und die Zeitfahrkarten-Entschädigung (§ 3 EisbBFG), im
  Unterschied zum Vorort- und Stadtverkehr. Miriams Taxikosten werden nach § 2 Abs 2 Satz 2 bei
  65 Euro (`6 500` Cent) gedeckelt, Katrins notwendige Kosten als PRM nach Satz 3 vollständig in Höhe
  von 85 Euro (`8 500` Cent) ersetzt (`teil1_geltung_und_kostendeckel`). Die technische Ausnahme für
  Echtzeitdaten endet mit Ablauf des 7. Juni 2030 (`teil1_geltung_und_kostendeckel`).
* **Jahreskarte gegen Fünfmonatskarte und 50-Cent-Rundung:** Bei Miriams Jahreskarte (96 000 Cent /
  12 = 8 000 Cent/Monat; 10 % = 800 Cent) zahlt das Unternehmen 1 600 Cent für zwei Monate
  unaufgefordert (§ 4 Abs 1 Z 3–5); auf unrunde Beträge wirkt die 50-Cent-Rundung (726 Cent → 750
  Cent, 725 Cent → 700 Cent). Bei der Fünfmonatskarte (300 Cent/Monat unter 400 Cent) greifen § 5 und
  die § 9 Abs 3-Bagatellgrenze (`teil2_zeitkarte_rundung_und_frist`). Die Jahresfrist ab 1. Jänner
  2027 endet am 1. Jänner 2028.
* **Sitzplatzreservierung unter 4 Euro und Ausweisnachweis:** Da das Unternehmen den Ausfall zu
  vertreten hat, entfallen sowohl die 4-Euro-Grenze als auch jede Stornogebühr (§ 9 Abs 4 EisbBFG).
  Beim Nachbringen eines gültigen persönlichen Fahrausweises sinkt der erhöhte Fahrpreis von 105
  Euro auf höchstens 10,50 Euro (`teil3_reservierung_und_kontrolle`).
* **apf-Vorbefassung und Schienen-Control Kommission:** Nach 1 Monat Untätigkeit ist der Antrag
  bei der apf zulässig (§ 78a Abs 4 EisbG); kommt keine einvernehmliche Lösung zustande, kann die
  Schienen-Control Kommission Empfehlungen zur Entschädigung, Erstattung oder Hilfeleistung nach
  § 78a Abs 6 EisbG für verbindlich erklären (`teil4_schlichtung_und_sck`).

## Verwendete Normen

RIS, geltende Fassung am 10. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten
Modulen: EisbBFG §§ 1, 2 (`NOR40263466`, `NOR40263467`, ab 8. Juni 2030 `NOR40263468`), §§ 3, 4, 5,
6, 7, 8, 9, 10, 15, 19, 20, 33 (`NOR40148433`, `NOR40263470`, `NOR40263471`, `NOR40263472`,
`NOR40148437`, `NOR40263473`, `NOR40263482`, `NOR40263507`, `NOR40263512`, `NOR40263513`,
`NOR40263514`, `NOR40263516`); EisbG §§ 22a, 78a (`NOR40263518`, `NOR40263520`).

## Nicht modelliert

* Gerichtliche Durchsetzung weitergehender Schadenersatzansprüche sowie das interne Verfahren nach
  dem PFG.
* Abweichende tarifliche Kulanzregelungen in den Beförderungsbedingungen des konkreten Unternehmens.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Bahnverspaetung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.EisbBFG.Geltung
open AustrianLawLean.EisbBFG.Entschaedigung
open AustrianLawLean.EisbBFG.Schlichtung

/-- Teil 1: Regionalverkehr eröffnet Art 12 (im Gegensatz zum Vorort- und Stadtverkehr); im
    Stadtverkehr bleibt die Erstattung nach § 9 erhalten. Miriams Taxi (8 500 Cent) wird bei 6 500
    Cent gedeckelt, Katrins notwendiges PRM-Taxi mit 8 500 Cent voll ersetzt. Echtzeitdaten-Ausnahme
    endet am 7. Juni 2030. -/
theorem teil1_geltung_und_kostendeckel :
    euBestimmungGilt .hauptbahn .regionalverkehr .art12Durchgangsfahrkarte = true ∧
    euBestimmungGilt .hauptbahn .vorortverkehr .art12Durchgangsfahrkarte = false ∧
    erstattungGilt .hauptbahn = true ∧
    erstattbareZusatzkostenCent .regionalverkehr false true .taxi 8500 = 6500 ∧
    erstattbareZusatzkostenCent .regionalverkehr true true .taxi 8500 = 8500 ∧
    echtzeitAusnahmeGilt (tagNr 2030 6 7) true = true ∧
    echtzeitAusnahmeGilt (tagNr 2030 6 8) true = false := by
  decide

/-- Teil 2: Jahreskarte (960 Euro, 2 verfehlte Monate) bringt unaufgefordert 1 600 Cent; die
    50-Cent-Rundung springt zwischen 725 und 726 Cent; die Fünfmonatskarte (150 Euro) fällt unter § 5
    und die 4-Euro-Grenze; die Jahresfrist ab Geltungsende 31.12.2026 wahrt den 1.1.2028 und erlischt
    am 2.1.2028. -/
theorem teil2_zeitkarte_rundung_und_frist :
    zeitkartenEntschaedigung ⟨12, 96000, 2, true⟩ true = (true, 1600) ∧
    zeitkartenEntschaedigung ⟨5, 15000, 1, true⟩ true = (false, 0) ∧
    runde50Cent 725 = 700 ∧
    runde50Cent 726 = 750 ∧
    puenktlichkeitZulaessig 95 = true ∧
    anspruchFristgerecht ⟨2026, 12, 31⟩ (tagNr 2028 1 1) = true ∧
    anspruchFristgerecht ⟨2026, 12, 31⟩ (tagNr 2028 1 2) = false := by
  decide

/-- Teil 3: Sitzplatzreservierung über 3,50 Euro wird bei Bahnverschulden ohne 4-Euro-Grenze und ohne
    Stornogebühr voll erstattet; bei nachträglichem Ausweisnachweis bleiben von 105 Euro höchstens
    10,50 Euro. -/
theorem teil3_reservierung_und_kontrolle :
    erstattungAuszahlungCent 350 true true = 350 ∧
    erstattungAuszahlungCent 350 false true = 0 ∧
    maxReservierungsGebuehrProzent 9 false = 50 ∧
    maxReservierungsGebuehrProzent 10 false = 0 ∧
    maxRestNachAusweisnachweisCent 10500 true = 1050 := by
  decide

/-- Teil 4: Nach Vorbefassung des Unternehmens ist die apf-Beschwerde nach Ablauf eines Monats ohne
    Antwort zulässig (im begründeten Fall nach drei Monaten); ein Beförderungsausschluss ohne
    Straferkenntnis endet bei 6 Monaten, und die Schienen-Control Kommission kann Empfehlungen zu
    Entschädigung/Erstattung für verbindlich erklären. -/
theorem teil4_schlichtung_und_sck :
    apfZulassung { unternehmenVorbefasst := false } = .erstUnternehmenBefassen ∧
    apfZulassung { unternehmenVorbefasst := true, wartezeitMonate := 0 } = .antwortfristLaeuftNoch ∧
    apfZulassung { unternehmenVorbefasst := true, wartezeitMonate := 1 } = .zulaessig ∧
    sckVerbindlichMoeglich true .fahrpreisEntschaedigung = true ∧
    sckVerbindlichMoeglich true .sonstigerTarifverstoss = false ∧
    ausschlussZulaessig { grundZ1BisZ4 := true, dauerMonate := some 6 } = true ∧
    ausschlussZulaessig { grundZ1BisZ4 := true, dauerMonate := some 7 } = false := by
  decide

end AustrianLawLean.Faelle.Bahnverspaetung
