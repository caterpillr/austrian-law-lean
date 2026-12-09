import AustrianLawLean.WRG.Benutzung
import AustrianLawLean.ForstG.Wiederbewaldung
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

end AustrianLawLean.Fragen.WasserWald
