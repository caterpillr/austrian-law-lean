import AustrianLawLean.KKBBG.GruppenAusnahmen
import AustrianLawLean.KKBBG.Besuchsausnahmen
import AustrianLawLean.TKBG.GruppenAusnahmen
import AustrianLawLean.TKBG.Besuchsausnahmen
import AustrianLawLean.VbgKBBG.Besuchsausnahmen

/-!
# Fragen: Ausnahmen bei Kindergartengruppen und Besuchspflicht (Kärnten, Tirol, Vorarlberg)

Beispielfragen an die Module zu den Ausnahmen der Kinderbildungs- und -betreuungsgesetze. Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KinderbildungAusnahmen

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Kärnten -/

open AustrianLawLean.KKBBG.GruppenAusnahmen in
/-- **Frage:** Darf eine Kindergartengruppe in Kärnten 2026/27 20 Kinder haben, wenn fünf davon eine Behinderung haben?
    **Antwort:** Nein, nach der Grundregel: Ein Kind mit Behinderung zählt doppelt, das sind 25, die Höchstzahl ist 24
    (§ 10 Abs 2 und 3). Eine Erhöhung nach Abs 4 scheidet aus: Mit fünf Kindern mit Behinderung ist es eine
    Inklusionsgruppe (§ 1 Abs 2 lit j), in der die Kinderzahl nicht überschritten werden darf. Möglich bleiben 27 Plätze
    nach Abs 5 unter dessen eigenen Voraussetzungen. -/
theorem frage_kaernten_doppelt :
    belegungZulaessig 2026 none ⟨.allgemeinerKindergarten, 20, 5, 0, 0, 0, 0⟩ = some .nein := by
  decide

open AustrianLawLean.KKBBG.GruppenAusnahmen in
/-- **Frage:** Kann die Landesregierung in Kärnten ab 2027 zwei zusätzliche Kinder in einem Kindergarten genehmigen, die
    beide gleichzeitig anwesend sind?
    **Antwort:** Ja, wenn die übrigen Voraussetzungen vorliegen (Antrag der Leiterin, Räume und Personal, gerechtfertigter
    Grund, keine Inklusionsgruppe). Die Fassung ab 1. Jänner 2027 nimmt Einrichtungen nach Abs 2 lit a und d von der
    Anwesenheitsgrenze aus; 2026 wäre die Antwort Nein. -/
theorem frage_kaernten_zwei_anwesend :
    erhoehungGenehmigungsfaehig ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ beispielAntrag = .ja ∧
    erhoehungGenehmigungsfaehig ⟨2026, 12, 31⟩ ⟨2026, 12, 31⟩ ⟨2027, 2, 1⟩ beispielAntrag = .nein := by
  decide

open AustrianLawLean.KKBBG.Besuchsausnahmen in
/-- **Frage:** Ist ein Urlaub von 40 Tagen ein gerechtfertigter Grund, dem Pflichtkindergartenjahr in Kärnten
    fernzubleiben?
    **Antwort:** Offen. Als Urlaub allein sind nur bis zu fünf Wochen genannt (§ 23 Abs 3 lit b). Mehr ist nur sicher
    gedeckt, wenn ein anderer Grund dazukommt. -/
theorem frage_kaernten_urlaub :
    fernbleibenGerechtfertigt ⟨2027, 3, 1⟩ (.urlaub (.amStueck 40)) = .offen := by
  decide

/-! ## Tirol -/

open AustrianLawLean.TKBG.GruppenAusnahmen AustrianLawLean.TKBG.Gruppen in
/-- **Frage:** Darf eine Tiroler Kinderkrippengruppe vorübergehend um zwei Kinder überbelegt werden?
    **Antwort:** Nein: § 10 Abs 4 erlaubt in Kinderkrippengruppen höchstens ein Kind mehr. In alterserweiterten Gruppen und
    Waldkindergartengruppen ist gar keine Überschreitung zulässig (§§ 21, 21a). -/
theorem frage_tirol_krippe_zwei_mehr :
    ueberschreitungZulaessig modellBeginn .krippe regelgruppe 2 ⟨true, .ja, .ja, .ja⟩ = .nein := by
  decide

open AustrianLawLean.TKBG.GruppenAusnahmen in
/-- **Frage:** Ist eine Überschreitung in Tirol genehmigt, wenn die Landesregierung auf die Anzeige nicht antwortet?
    **Antwort:** Ja, in den meisten Gruppen, zwei Monate nach der vollständigen Anzeige (§ 10 Abs 5 und 6 TKBG). Das gilt
    nicht in alterserweiterten Gruppen, Waldkindergartengruppen und Kleingruppen, und nur bis zur erlaubten Zahl. Sie müssen
    jedes Jahr neu anzeigen. Beispiel: vollständig am 2. März 2027, genehmigt ab 4. Mai 2027, höchstens bis 31. August 2027. -/
theorem frage_tirol_anzeige_ohne_antwort :
    let a : Anzeige := ⟨regelgruppe, ⟨2027, 3, 2⟩, none, false, .kindergarten, 2, 2026⟩
    anzeigeStand a ⟨2027, 5, 4⟩ = .genehmigt ∧ anzeigeStand a ⟨2027, 9, 1⟩ = .offen := by
  decide +kernel

open AustrianLawLean.TKBG.Besuchsausnahmen in
/-- **Frage:** Können Eltern in Tirol ihr häuslich betreutes Kind von der Besuchspflicht ausnehmen lassen, wenn es
    Deutschförderung braucht?
    **Antwort:** Nein, nicht nach lit e. Sie verlangt, dass das Kind keine Förderung in der Bildungssprache Deutsch
    braucht (§ 26 Abs 4 lit e). Die anderen Gründe bleiben unberührt. -/
theorem frage_tirol_haeuslich :
    ausnahmegrund { musterLage with haeuslichOderTagesbetreuung := true, elternErklaerung := true, brauchtDeutschfoerderung := .ja } = .nein := by
  decide

/-! ## Vorarlberg -/

open AustrianLawLean.VbgKBBG.Besuchsausnahmen in
/-- **Frage:** Endet in Vorarlberg eine erteilte Ausnahme von der Besuchspflicht von selbst, sobald ihr Grund wegfällt?
    **Antwort:** Nein. Die Landesregierung muss dann mit Bescheid widerrufen; bis dahin wirkt die Ausnahme (§ 26 Abs 4). -/
theorem frage_vorarlberg_widerruf :
    widerrufGeboten true .nein = .ja ∧ ausnahmeWirkt ⟨2027, 6, 1⟩ none ⟨2028, 1, 1⟩ = .ja := by
  decide

open AustrianLawLean.VbgKBBG.Besuchsausnahmen in
/-- **Frage:** Darf in Vorarlberg trotz entgeltfreiem Besuch für das Mittagessen Geld verlangt werden?
    **Antwort:** Ja, ein Beitrag zu Mahlzeiten ist nicht ausgeschlossen (§ 27 Abs 3). -/
theorem frage_vorarlberg_mittagessen : vonEntgeltfreiheitErfasst true 5 .mahlzeiten = false := by
  decide

end AustrianLawLean.Fragen.KinderbildungAusnahmen
