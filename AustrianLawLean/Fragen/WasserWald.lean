import AustrianLawLean.WRG.Benutzung
import AustrianLawLean.ForstG.Wiederbewaldung
import AustrianLawLean.ForstG.WiederbewaldungAllaussagen
import AustrianLawLean.ForstG.Betreten
import AustrianLawLean.ForstG.Strafen

/-!
# Fragen: Wasser und Wald

Beispielfragen an die Module von AP 139 (Wasserrechtsgesetz 1959 und Forstgesetz 1975). Die Antworten gelten im Modell (siehe Dateikopf
der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WasserWald

/-! ## Wasser -/

open AustrianLawLean.WRG.Benutzung in
/-- **Frage:** Ich will mit einer Motorpumpe Wasser aus einem Bach holen, der ein öffentliches Gewässer ist. Das Pumpen ist gewöhnlich, stört niemanden und
    schadet nicht. Brauche ich eine Bewilligung? **Antwort:** Ja, Gemeingebrauch ist nur die Benutzung „ohne besondere Vorrichtungen“; eine Pumpanlage ist eine
    solche Vorrichtung und deshalb bewilligungspflichtig (§ 8 Abs 1, § 9 Abs 1 WRG). Ohne Pumpe, etwa beim Baden, wäre es Gemeingebrauch. -/
theorem frage_pumpe_am_bach :
    beurteile .oeffentlich
      { gewoehnlich := true, ohneBesondereVorrichtungen := false, gleicheBenutzungDurchAndereMoeglich := true, nichtGefaehrdetLaufBeschaffenheitUfer := true,
        keinRechtVerletzt := true, oeffentlichesInteresseNichtBeeintraechtigt := true, keinSchaden := true } false = .bewilligungspflichtig := by
  decide

/-! ## Wald -/

open AustrianLawLean.ForstG.Strafen in
/-- **Frage:** Ich sammle in einem fremden Wald an einem Tag drei Kilogramm Pilze für den Eigenbedarf. Kann das eine Verwaltungsübertretung sein? **Antwort:** Ja,
    wer unbefugt mehr als zwei Kilogramm Pilze pro Tag aneignet, begeht eine Verwaltungsübertretung mit bis zu 150 Euro Geldstrafe (§ 174 Abs 3 lit b Z 2 ForstG).
    Bis zu zwei Kilogramm wären nach dieser Bestimmung nicht strafbar. -/
theorem frage_drei_kilo_pilze :
    aneignungPilzeStrafbar true 3000 false = true ∧
    (abs3Rahmen .fruechteOderPilzeAngeeignet).geldCent = 150 * 100 := by
  decide

open AustrianLawLean.ForstG.Betreten in
/-- **Frage:** Darf ich im Wald ohne Zustimmung des Waldeigentümers zelten, wenn die Fläche weder gesperrt ist noch sonst ausgenommen? **Antwort:** Nein, Betreten und
    Aufenthalt zu Erholungszwecken sind frei, das Zelten gehört aber zu den Benutzungen, die nur mit Zustimmung des Waldeigentümers zulässig sind (§ 33 Abs 1 und 3
    ForstG). -/
theorem frage_zelten_im_wald :
    beurteile .zelten ⟨false, false, none, false⟩ false = .nurMitZustimmung := by
  decide

open AustrianLawLean.ForstG.Wiederbewaldung in
/-- **Frage:** Meine Waldfläche ist 2026 zur Kahlfläche geworden, die Frist wurde nicht verlängert. Pflanze ich im Frühjahr 2032 noch rechtzeitig wieder? **Antwort:**
    Nein, die Maßnahmen müssen bis zum Ende des fünften dem Entstehen folgenden Kalenderjahres durchgeführt sein, hier also bis Ende 2031 (§ 13 Abs 2 ForstG; die
    Berechnung nach Kalenderjahren ist im Modell angenommen). Mit einer Verlängerung von zwei Jahren wäre 2032 noch rechtzeitig. -/
theorem frage_wiederbewaldung_2032 :
    rechtzeitig 2026 0 2032 = false ∧ rechtzeitig 2026 2 2032 = true := by
  decide

open AustrianLawLean.ForstG.Strafen in
/-- **Frage:** Kann eine Rodung ohne Bewilligung teurer werden als eine verbotene Sperre des Waldes? **Antwort:** Ja, die Rodung entgegen dem Verbot des § 17 Abs 1 ForstG ist mit
    bis zu 7 270 Euro bedroht (§ 174 Abs 1 lit a Z 6), die Sperre entgegen § 34 Abs 2 bis 4 nur mit bis zu 3 630 Euro (lit b Z 5). -/
theorem frage_rodung_gegen_sperre :
    (abs1Rahmen .rodungOhneBewilligung).geldCent = 7270 * 100 ∧
    (abs1Rahmen .sperreEntgegenParagraph34).geldCent = 3630 * 100 ∧
    (abs1Rahmen .sperreEntgegenParagraph34).geldCent < (abs1Rahmen .rodungOhneBewilligung).geldCent := by
  decide

open AustrianLawLean.ForstG.Wiederbewaldung in
/-- **Frage:** Ich will in meinem Hochwald einen Streifen von nur 10 Metern Breite und 700 Metern Länge kahl schlagen (7 000 m², also weniger als 2 ha). Ist das ein
    verbotener Großkahlhieb? **Antwort:** Ja, bei einer Breite bis zu 50 Metern kommt es auf die Länge an; über 600 Metern liegt ein Großkahlhieb vor (§ 82 Abs 2
    lit a ForstG); die Fläche zählt dort nur für die Untergrenze von mehr als einem halben Hektar (`grosskahlhieb_schmal`). Die Rechnung nimmt ein Rechteck an; eine Ausnahmebewilligung (Abs 3) ist hier nicht
    angenommen. Die 7 000 m² liegen über der Untergrenze von einem halben Hektar, die die Rechtsprechung für einen Großkahlhieb verlangt (VwGH 2003/10/0223; im Modell enthalten,
    siehe `ForstG.Wiederbewaldung`). -/
theorem frage_schmaler_streifen :
    kahlhieb true 10 700 (10 * 700) false = .verboten := by
  decide

open AustrianLawLean.ForstG.Wiederbewaldung in
/-- **Frage:** Ein Kahlhieb im Hochwald ist 50 Meter breit und 600 Meter lang (3 ha). Ist er verboten? **Antwort:** Nein, kein Großkahlhieb: bei einer Breite bis zu
    50 Metern schadet erst eine Länge über 600 Metern (§ 82 Abs 2 lit a ForstG). Wäre er 51 Meter breit und 393 Meter lang (20 043 m², knapp über 2 ha), wäre es einer, denn über 50
    Metern Breite zählt die Fläche über 2 ha (lit b); bei 392 Metern (19 992 m²) nicht. Angenommen sind Rechtecke, keine anzurechnenden angrenzenden Kahlflächen
    oder nicht gesicherten Verjüngungen (Abs 2 Satz 2) und keine Ausnahmebewilligung (Abs 3). Andere Kahlhiebverbote (Abs 1 lit a) sind hier nicht geprüft. -/
theorem frage_drei_hektar :
    kahlhieb true 50 600 30000 false = .keinGrosskahlhieb ∧ kahlhieb true 51 393 (51 * 393) false = .verboten ∧
    kahlhieb true 51 392 (51 * 392) false = .keinGrosskahlhieb := by
  decide

open AustrianLawLean.ForstG.Wiederbewaldung AustrianLawLean.ForstG.WiederbewaldungAllaussagen in
/-- **Frage:** Wegen eines Brands in meinem Betrieb wird die Wiederbewaldungsfrist um das Höchstmaß verlängert. Wie spät kann ich dann, vom Jahr des Entstehens der
    Kahlfläche aus, spätestens pflanzen? **Antwort:** Im Jahr des Entstehens plus 7, bei einer Kahlfläche von 2026 also bis Ende 2033: fünf Jahre Grundfrist und höchstens
    zwei Jahre Verlängerung wegen Notlage (§ 13 Abs 2 und 5 ForstG; allgemein `notlage_spaetestens_jahr_plus_7`). Angenommen sind: Kalenderjahre als Fristrechnung, eine
    erwiesene Notlage im land- und forstwirtschaftlichen Betrieb, die Bewilligung der Verlängerung und ein Wald, für den die Ausnahme des Abs 5 Satz 2 (§§ 21, 25
    Abs 1, 27 Abs 1) nicht gilt, keine großflächige Schadenssituation nach Abs 6 (ob deren Verlängerung mit der des Abs 5 zusammentreffen
    kann, ist nicht modelliert) und Saat oder Pflanzung (Abs 2), keine Naturverjüngung (Abs 3 und 4). -/
theorem frage_hoechstfrist_notlage :
    verlaengerungZulaessig .notlage 2 = true ∧ verlaengerungZulaessig .notlage 3 = false ∧
    rechtzeitig 2026 2 2033 = true ∧ rechtzeitig 2026 2 2034 = false := by
  decide

end AustrianLawLean.Fragen.WasserWald
