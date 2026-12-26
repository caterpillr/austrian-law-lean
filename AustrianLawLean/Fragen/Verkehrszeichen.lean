import AustrianLawLean.StVO.Ausnahmebewilligung
import AustrianLawLean.StVO.Autobahn
import AustrianLawLean.StVO.Behindertenausweis
import AustrianLawLean.StVO.BesondereBenuetzer
import AustrianLawLean.StVO.Lichtzeichen
import AustrianLawLean.StVO.Lkwfahrverbot
import AustrianLawLean.StVO.Verkehrseinrichtungen
import AustrianLawLean.StVO.Verkehrsverordnung
import AustrianLawLean.StVO.Verkehrszeichen

/-!
# Fragen: Verkehrszeichen, Ampeln und besondere Verbote

Beispielfragen zu den §§ 27 bis 54 StVO. Die Antworten gelten im Modell; Annahmen und offene Punkte stehen in den Köpfen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Verkehrszeichen

open AustrianLawLean.Grundlagen.Wertung.Wertung

open StVO.Verkehrsverordnung in
/-- **Frage:** Gilt ein Verkehrsschild, das jemand ohne Verordnung der Behörde aufgestellt hat? **Antwort:** Nein, grundsätzlich nicht: Eine Verbotstafel wirkt in Österreich nur, wenn eine Verordnung dahintersteht. Ausgenommen sind Tafeln, die Polizei, Feuerwehr, Bundesheer, Straßenerhalter oder Gebrechendienst in dringenden Fällen aufstellen, und solche des Straßenerhalters bei Arbeiten bis 24 Stunden. Der Tafel sehen Sie das nicht an; beachten Sie sie deshalb im Zweifel. Bei einem Unfall kann ein Vorrangzeichen auch ohne gültige Verordnung zählen. -/
theorem frage_zeichen_ohne_verordnung :
    regelungGilt .keine .vorschriftszeichen true ja = nein ∧ regelungGilt (.nach44b (dringendesVerbotWirkt .privat ja ja true)) .vorschriftszeichen true ja = nein ∧
    regelungGilt .verordnung .vorschriftszeichen true ja = ja ∧
    (∀ e ∈ [Einsatzstelle.strassenaufsicht, .feuerwehr, .bundesheer, .strassenerhalter, .gebrechendienst], regelungGilt (.nach44b (dringendesVerbotWirkt e ja ja true)) .vorschriftszeichen true ja = ja) ∧
    regelungGilt (.nach44b (kurzarbeitenRegeln .strassenerhalter true 24 ja)) .vorschriftszeichen true ja = ja ∧ regelungGilt (.nach44b (kurzarbeitenRegeln .strassenerhalter true 25 ja)) .vorschriftszeichen true ja = nein := by decide

open StVO.Verkehrseinrichtungen in
/-- **Frage:** Sie fahren auf einer Strecke mit Tempo 70 durch einen Kreisverkehr. Gilt das Limit danach noch? **Antwort:** Ja. In Österreich endet ein Tempolimit für eine Strecke mit der Tafel, die das Ende anzeigt, oder mit einem neuen Tempolimit. Nennt eine Zusatztafel die Länge der Strecke, endet es auch, wenn diese erreicht ist. Ein Kreisverkehr oder ein Ortsende beendet es nicht. Für ein Tempolimit, das an der Ortstafel für den ganzen Ort steht, gilt das nicht. -/
theorem frage_zeichen_kreisverkehr :
    Streckenereignis.kreisverkehr.beendet = false ∧ Streckenereignis.ortstafelOderOrtsende.beendet = false ∧ Streckenereignis.endetafel.beendet = true ∧
    Streckenereignis.neueBeschraenkung.beendet = true ∧ Streckenereignis.laengeDerZusatztafelErreicht.beendet = true := by decide

open StVO.Verkehrszeichen in
/-- **Frage:** Dürfen Sie Ihr Fahrrad durch eine Straße mit allgemeinem Fahrverbot schieben? **Antwort:** Ja, verboten ist in Österreich nur das Fahren. Das gilt auch bei einem Fahrverbot eigens für Fahrräder. Ein Moped dürfen Sie bei einem Fahrverbot für Mopeds nur mit abgestelltem Motor schieben. Ob Sie es bei einem allgemeinen Fahrverbot schieben dürfen, regelt die Bestimmung nicht ausdrücklich. -/
theorem frage_zeichen_schieben :
    zeichenVerbietet .allgemein einFahrrad (.schieben false) = nein ∧ zeichenVerbietet .allgemein einFahrrad .fahren = ja ∧ zeichenVerbietet .fahrraeder einFahrrad (.schieben false) = nein ∧
    zeichenVerbietet .mopeds einMoped (.schieben false) = nein ∧ zeichenVerbietet .mopeds einMoped (.schieben true) = ja ∧ zeichenVerbietet .allgemein einMoped (.schieben false) = offen := by decide

open StVO.Verkehrszeichen in
/-- **Frage:** Ihr Elektroauto ist voll geladen. Darf es am Ladeplatz im Halteverbot stehen bleiben? **Antwort:** Nein, wenn die Zusatztafel nur Elektroautos während des Ladens ausnimmt. Diese Ausnahme gilt in Österreich nur, solange das Auto lädt. Ohne Zusatztafel hilft auch das Laden nicht. -/
theorem frage_zeichen_elektroauto :
    stehenVerboten .elektroauto (.elektroauto false) = true ∧ stehenVerboten .elektroauto (.elektroauto true) = false ∧ stehenVerboten .keine (.elektroauto true) = true := by decide

open StVO.Verkehrszeichen StVO.Behindertenausweis in
/-- **Frage:** Dürfen Sie in einer Ladezone kurz halten, damit jemand aussteigt? **Antwort:** Ja, kurz zum Ein- oder Aussteigen dürfen Sie in Österreich in der Ladezone halten. Warten, etwa auf jemanden im Geschäft, dürfen Sie dort nicht. In einem Halteverbot ohne diese Ausnahme ist auch das kurze Halten verboten, außer jemand mit Parkausweis für Menschen mit Behinderungen steigt ein oder aus. -/
theorem frage_zeichen_ladezone :
    stehenVerboten .ladetaetigkeit .einOderAussteigen = false ∧ stehenVerboten .ladetaetigkeit .gewoehnlich = true ∧ stehenVerboten .keine .einOderAussteigen = true ∧
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberFaehrtMit .halteUndParkverbot .einOderAussteigen richtig = ja := by decide

open StVO.Verkehrszeichen in
/-- **Frage:** Dürfen Sie mit dem Rad auf der Busspur fahren? **Antwort:** Nein, außer die Tafel oder eine Zusatztafel erlaubt es für Fahrräder. Taxis und Krankentransporte dürfen die Busspur in Österreich immer benützen. Müllabfuhr und Straßendienst dürfen es nur bei der Arbeit. -/
theorem frage_zeichen_busspur :
    (Busspurnutzer.andere false).erlaubt = false ∧ (Busspurnutzer.andere true).erlaubt = true ∧ Busspurnutzer.taxi.erlaubt = true ∧ Busspurnutzer.krankentransport.erlaubt = true ∧
    (Busspurnutzer.dienst .muellabfuhr true).erlaubt = true ∧ (Busspurnutzer.dienst .muellabfuhr false).erlaubt = false ∧ (Busspurnutzer.dienst .strassendienst true).erlaubt = true ∧
    (Busspurnutzer.dienst .strassendienst false).erlaubt = false := by decide

open StVO.Lichtzeichen in
/-- **Frage:** Dürfen Sie mit dem Rad bei Rot rechts abbiegen? **Antwort:** Nein, außer neben dem Rotlicht hängt eine Zusatztafel, die es Fahrrädern erlaubt, und eine Verordnung deckt sie. Auch dann müssen Sie in Österreich zuerst anhalten, und Sie dürfen niemanden behindern oder gefährden. Links abbiegen dürfen Sie bei Rot nie. Geradeaus dürfen Sie mit einer solchen Tafel nur dort, wo von rechts kein Fahrzeug kommen kann. -/
theorem frage_zeichen_rad_bei_rot :
    radDarfBeiRot { rechtsMitTafel with zusatztafel := false } = nein ∧ radDarfBeiRot rechtsMitTafel = ja ∧ radDarfBeiRot { rechtsMitTafel with verordnung := false } = nein ∧
    radDarfBeiRot { rechtsMitTafel with angehalten := false } = nein ∧ radDarfBeiRot { rechtsMitTafel with behinderungZuErwarten := ja } = nein ∧
    (∀ v z t a : Bool, radDarfBeiRot ⟨v, z, .links, t, a, nein⟩ = nein) ∧ radDarfBeiRot { rechtsMitTafel with richtung := .geradeaus } = nein ∧
    radDarfBeiRot { rechtsMitTafel with richtung := .geradeaus, tKreuzung := true } = ja := by decide

open StVO.Lichtzeichen in
/-- **Frage:** Die Ampel springt auf Gelb. Dürfen Sie noch in die Kreuzung fahren? **Antwort:** Nein, wenn Sie noch sicher anhalten können. Können Sie das nicht mehr, dürfen Sie in Österreich weiterfahren. Stehen Sie schon auf der Kreuzung, müssen Sie sie so rasch wie möglich verlassen. Grünes Blinken bedeutet dagegen noch freie Fahrt. -/
theorem frage_zeichen_gelb :
    darfEinfahren .gelb ja ja = nein ∧ darfEinfahren .gelb nein ja = ja ∧ mussKreuzungRaeumen .gelb true = true ∧ Licht.bedeutung .gruenBlinkend = .freieFahrt := by decide

open StVO.Lichtzeichen in
/-- **Frage:** Die Ampel zeigt Rot, aber eine Polizistin winkt Sie durch. Dürfen Sie fahren? **Antwort:** Ja, das Handzeichen der Polizei geht in Österreich der Ampel vor. Das gilt aber nur, wenn Sie ihm ohne Gefahr folgen können. Können Sie das nicht, bleibt es beim Rot. -/
theorem frage_zeichen_polizei_winkt :
    massgeblich true ja (Licht.regelt .rot) = some .hilfszeichen ∧ massgeblich true nein (Licht.regelt .rot) = some .armOderLicht ∧
    massgeblich false ja (Licht.regelt .rot) = some .armOderLicht ∧ darfEinfahren .rot nein ja = nein := by decide

open StVO.Lkwfahrverbot in
/-- **Frage:** Darf ein Sattelzug am Sonntagvormittag frisches Obst liefern? **Antwort:** Ja, frische Lebensmittel sind in Österreich vom Wochenendfahrverbot für Lkw ausgenommen. Es darf aber keine andere Ware mitfahren, auch nicht in kleiner Menge. Für gewöhnliche Fracht gilt das Verbot für Fahrzeuge über 7,5 Tonnen am Samstag ab 15 Uhr und an Sonn- und Feiertagen bis 22 Uhr. Mit Anhänger kann es schon ab mehr als 3,5 Tonnen gelten. Andere Verbote, etwa das Nachtfahrverbot, bleiben. -/
theorem frage_zeichen_lkw_sonntag :
    wochenendverbot sattelzug sonntagVormittag .frischeLebensmittel true none = nein ∧ wochenendverbot sattelzug sonntagVormittag .frischeLebensmittel false none = ja ∧
    wochenendverbot sattelzug sonntagVormittag .sonst true none = ja ∧ wochenendErfasst ⟨.lastkraftwagen, 7500, none⟩ = false ∧ wochenendErfasst ⟨.lastkraftwagen, 7501, none⟩ = true ∧
    wochenendzeit ⟨⟨2026, 12, 19⟩, uhr 14 59, false⟩ = false ∧ wochenendzeit ⟨⟨2026, 12, 19⟩, uhr 15 0, false⟩ = true ∧ wochenendzeit ⟨⟨2026, 12, 27⟩, uhr 22 0, false⟩ = false ∧
    wochenendzeit ⟨⟨2026, 12, 25⟩, uhr 21 59, true⟩ = true ∧ wochenendErfasst ⟨.lastkraftwagen, 3500, some 3501⟩ = true ∧ wochenendErfasst ⟨.lastkraftwagen, 3500, some 3500⟩ = false ∧
    nachtverbot sattelzug (uhr 23 0) keineNachtausnahme = ja := by decide

open StVO.Autobahn in
/-- **Frage:** Dürfen Sie mit dem Motorrad durch die Rettungsgasse fahren? **Antwort:** Nein. Benützen dürfen sie in Österreich nur Einsatzfahrzeuge, der Straßendienst, der Pannendienst und Leichenwagen. Bilden müssen Sie die Gasse, sobald der Verkehr auf der Autobahn stockt und es mindestens zwei Fahrstreifen in Ihre Richtung gibt. Sie liegt immer zwischen dem äußerst linken Fahrstreifen und dem rechts daneben. -/
theorem frage_zeichen_rettungsgasse :
    gasseBenuetzen .andere = false ∧ gasseBenuetzen .einsatzfahrzeug = true ∧ gasseBenuetzen .strassendienst = true ∧ gasseBenuetzen .pannendienst = true ∧ gasseBenuetzen .leichenwagen = true ∧
    rettungsgasse true 2 = some (1, 2) ∧ rettungsgasse true 4 = some (1, 2) ∧ rettungsgasse true 1 = none ∧ rettungsgasse false 3 = none := by decide

open StVO.Ausnahmebewilligung in
/-- **Frage:** Sie haben einen Garagenplatz. Bekommen Sie trotzdem ein Parkpickerl für Ihre Wohnzone? **Antwort:** Nein, denn wer privat parken kann, hat nach der österreichischen Rechtsprechung kein persönliches Interesse am Pickerl. Dasselbe gilt, wenn Sie in Ihrer Wohnhausanlage einen Platz mieten könnten und Ihnen die Miete zumutbar ist. Ist sie nicht zumutbar, schadet der freie Platz nicht. Außerdem müssen Sie in der Zone Ihren Lebensmittelpunkt haben. -/
theorem frage_zeichen_parkpickerl :
    bewohnerBewilligung true 1500 ja (persoenlichesInteresse ja .vorhanden) .zulassungsbesitzer = nein ∧
    bewohnerBewilligung true 1500 ja (persoenlichesInteresse ja (.anmietbar ja)) .zulassungsbesitzer = nein ∧
    bewohnerBewilligung true 1500 ja (persoenlichesInteresse ja (.anmietbar nein)) .zulassungsbesitzer = ja ∧
    bewohnerBewilligung true 1500 nein (persoenlichesInteresse ja .keiner) .zulassungsbesitzer = nein := by decide

open StVO.Behindertenausweis in
/-- **Frage:** Dürfen Sie mit dem Parkausweis Ihrer gehbehinderten Mutter im Parkverbot stehen, wenn sie nicht dabei ist? **Antwort:** Nein. Der Ausweis hilft in Österreich nur, wenn Ihre Mutter selbst fährt oder mitfährt. Dann dürfen Sie im Parkverbot und in der Kurzparkzone stehen, auch länger, wenn der Ausweis gut sichtbar im Auto liegt. Im Halteverbot dürfen Sie nur halten, solange sie ein- oder aussteigt. -/
theorem frage_zeichen_parkausweis :
    erlaubt ⟨2026, 12, 26⟩ .geltend .ohneInhaber .parkverbot .laengerStehen richtig = nein ∧ erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberFaehrtMit .parkverbot .laengerStehen richtig = ja ∧
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberLenkt .parkverbot .laengerStehen richtig = ja ∧ erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberFaehrtMit .kurzparkzone .laengerStehen richtig = ja ∧
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberFaehrtMit .kurzparkzone .laengerStehen ⟨false, true⟩ = nein ∧
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberFaehrtMit .halteUndParkverbot .einOderAussteigen richtig = ja ∧
    erlaubt ⟨2026, 12, 26⟩ .geltend .inhaberFaehrtMit .halteUndParkverbot .laengerStehen richtig = nein := by decide

open StVO.BesondereBenuetzer in
/-- **Frage:** Kinder wollen die Straße überqueren, aber es gibt keinen Schutzweg. Müssen Sie anhalten? **Antwort:** Ja, wenn Sie erkennen können, dass die Kinder hinüberwollen, müssen Sie es ihnen in Österreich ermöglichen und dafür nötigenfalls anhalten. Einen Schutzweg oder eine Begleitperson braucht es dafür nicht. Können Sie es nicht erkennen, verletzen Sie diese Pflicht nicht. -/
theorem frage_zeichen_kinder :
    kindernUeberquerenErmoeglichen ja ja = ja ∧ kindernUeberquerenErmoeglichen ja nein = nein ∧ kindernUeberquerenErmoeglichen nein ja = nein := by decide

open StVO.BesondereBenuetzer in
/-- **Frage:** Sie stehen im Stau auf den Straßenbahngleisen, und eine Straßenbahn kommt. Müssen Sie weg? **Antwort:** Ja, Sie müssen die Gleise in Österreich so rasch wie möglich räumen, außer Sie haben nach den Vorrangregeln Vorrang. Tun Sie das, verstoßen Sie nicht gegen die Regel, auch wenn die Straßenbahn kurz warten muss. Die Pfeile zum Einordnen dürfen Sie dafür nicht missachten. -/
theorem frage_zeichen_strassenbahn :
    (Gleisverhalten.bleiben ja nein false).verboten = ja ∧ (Gleisverhalten.bleiben ja nein true).verboten = nein ∧ (Gleisverhalten.bleiben ja ja false).verboten = nein ∧
    Gleisverhalten.einordnungMissachten.verboten = ja := by decide

end AustrianLawLean.Fragen.Verkehrszeichen
