import AustrianLawLean.ALSAG.Befreiungen
import AustrianLawLean.GemeindeAbg.Verkehrsflaechenbeitrag
import AustrianLawLean.LandesAbg.Windkraft

/-!
# Fragen: Abschluss Ring 11, Teil 1 (Altlastensanierungsbeitrag, Oö. Verkehrsflächenbeitrag, Burgenländische Windkraft- und Photovoltaikabgabe)

Beispielfragen an die Module von AP 129a. Die Antworten gelten im Modell (siehe Dateikopf der Module). Wo ein geltender Wert nicht gelesen wurde, steht das Modell auf „nicht gelesen“, nicht auf „gleich geblieben“.
Stand 7.12.2026; die Fassung ab 1.1.2027 ist bei allen drei Abgaben gleich. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Abschluss1

/-! ## Der Altlastenbeitrag für Baurestmassen 2027 -/

open ALSAG.Beitrag in
/-- **Frage:** Kostet das Ablagern von Baurestmassen auf einer Baurestmassendeponie 2027 immer noch 10,60 Euro je Tonne Altlastensanierungsbeitrag?
    **Antwort:** Ja: Für 2025 hat das Gesetz den Satz für Bodenaushub-, Inertabfall- und Baurestmassendeponien auf 10,60 Euro angehoben (vorher 9,20 Euro), und für 2026 und 2027 steht im RIS derselbe Satz (§ 6 Abs 4 Z 1 ALSAG).
    Eine Menge von 2.500 Kilogramm Rohgewicht ergibt 3 angefangene Tonnen, also 31,80 Euro (erfundene Zahl). -/
theorem frage_alsag_satz_2027 :
    satzCent 2024 (.ablagernDeponie .leicht) = some 920 ∧
    satzCent 2026 (.ablagernDeponie .leicht) = some 1060 ∧
    satzCent 2027 (.ablagernDeponie .leicht) = some 1060 ∧
    beitrag 2027 (.imInland (.ablagernDeponie .leicht)) 2500 = some 3180 := by
  decide

/-! ## Der Abbruch eines Hauses mit 250 Tonnen -/

open ALSAG.Befreiungen in
/-- **Frage:** Bleibt der Abbruchabfall eines vor 1955 errichteten Hauses von 250 Tonnen beitragsfrei, wenn alle übrigen Voraussetzungen der Ausnahme erfüllt sind?
    **Antwort:** Nein: Die Ausnahme für Abfälle aus Abbruchmaßnahmen gilt nur bis 200 Tonnen je Liegenschaft; bei genau 200 Tonnen gilt sie noch, bei 200 Tonnen und einem Kilogramm nicht mehr (§ 3 Abs 3b Z 2 ALSAG).
    Die ganze Menge (nicht nur der Teil über 200 Tonnen) ist dann beitragspflichtig. -/
theorem frage_alsag_abbruch_250_tonnen :
    abbruchBefreit ⟨true, true, 250000, true, true⟩ = false ∧
    abbruchBefreit ⟨true, true, 200000, true, true⟩ = true ∧
    abbruchBefreit ⟨true, true, 200001, true, true⟩ = false := by
  decide

/-! ## Der Altlastenbeitrag bei Beförderung ins Ausland -/

open ALSAG.Beitrag in
/-- **Frage:** Fällt der Altlastenbeitrag auch an, wenn Abfälle zur Ablagerung ins Ausland befördert werden?
    **Antwort:** Ja: Auch das Befördern von Abfällen zu einer Deponie außerhalb des Bundesgebietes ist beitragspflichtig (§ 3 Abs 1 Z 4 ALSAG), und zwar mit demselben Satz wie die Ablagerung im Inland.
    Bei 5.000 Kilogramm auf eine Reststoffdeponie 2026 sind das 5 Tonnen zu 23,70 Euro, 118,50 Euro (erfundene Zahl). -/
theorem frage_alsag_befoerdern_ausland :
    satz 2026 (.befoerdernInsAusland (.ablagernDeponie .reststoff)) = satz 2026 (.imInland (.ablagernDeponie .reststoff)) ∧
    beitrag 2026 (.befoerdernInsAusland (.ablagernDeponie .reststoff)) 5000 = some 11850 := by
  decide

/-! ## Der Oberösterreichische Verkehrsflächenbeitrag bei einem Dachausbau -/

open GemeindeAbg.Verkehrsflaechenbeitrag in
/-- **Frage:** Muss für den Ausbau eines Dachgeschoßes in Oberösterreich ein Verkehrsflächenbeitrag gezahlt werden?
    **Antwort:** Nein: Der Beitrag entfällt bei der Baubewilligung für den Ausbau eines Dachraumes oder Dachgeschoßes (§ 21 Abs 1 Z 2 Oö. Bauordnung 1994), auch wenn eine Ermäßigung zugleich zuträfe.
    Beim Neubau eines Einfamilienhauses auf 800 Quadratmetern dagegen zahlt man bei 95 Euro Einheitssatz 3.223,92 Euro (erfundene Zahl, 40 vH von 8.059,80 Euro). -/
theorem frage_ooe_dachausbau :
    verkehrsflaechenbeitrag { vorhabenEfh with dachausbau := true } .allgemein 800 (.cent 9500) = .entfallen ∧
    verkehrsflaechenbeitrag vorhabenEfh .allgemein 800 (.cent 9500) = .beitrag 322392 := by
  decide

/-! ## Die Burgenländische Windkraftabgabe 2025 und 2026 -/

open LandesAbg.Windkraft in
/-- **Frage:** Ist die Windkraftabgabe einer neuen Anlage im Burgenland 2025 höher als die 3.000 Euro je Megawatt, die das Gesetz als Höchstbetrag der Verordnung nennt?
    **Antwort:** Ja (nach der Lesart, dass die Höchstbeträge nur die Grundabgabe der Verordnung begrenzen): Die Verordnung erhöht die 3.000 Euro für 2025 um 36,61 %, das sind 4.098,30 Euro je Megawatt; § 22e Abs 6 schreibt die jährliche marktpreisabhängige Erhöhung ausdrücklich vor, ob sie den Höchstbetrag des Abs 5 überschreiten darf, sagt das Gesetz nicht.
    Für 2026 steht im RIS keine Erhöhung (die Verordnung nennt sie nur bis 2025), das Modell sagt dafür `erhoehungNichtGelesen`, nicht 4.098,30 Euro. -/
theorem frage_bgld_windkraft_2025 :
    centJeMW .wind .neu 2025 = .cent 409830 ∧ 300000 < 409830 ∧
    centJeMW .wind .neu 2026 = .luecke .erhoehungNichtGelesen := by
  decide

end AustrianLawLean.Fragen.Abschluss1
