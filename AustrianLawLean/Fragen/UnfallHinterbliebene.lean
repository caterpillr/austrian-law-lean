import AustrianLawLean.ASVG.Rentenanfall204
import AustrianLawLean.ASVG.Gesamtrente210
import AustrianLawLean.ASVG.Integritaetsabgeltung213a
import AustrianLawLean.ASVG.HinterbliebeneUnfall214
import AustrianLawLean.ASVG.KinderElternUnfall218

/-!
# Fragen: Rente nach dem Arbeitsunfall und Hinterbliebene (§§ 204 bis 220 ASVG)

Beispielfragen zu den Modulen über Anfall der Versehrtenrente, Gesamtrente, Integritätsabgeltung und Leistungen an
Hinterbliebene. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UnfallHinterbliebene

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.ASVG

set_option maxRecDepth 20000 in
/-- **Frage:** Ab wann bekomme ich in Österreich nach einem Arbeitsunfall eine Rente?
    **Antwort:** Bekommen Sie Krankengeld, beginnt die Rente am Tag nach dessen Ende, spätestens aber
    mit der 27. Woche nach dem Unfall. Ohne Krankengeld beginnt sie für die meisten schon am Tag nach
    dem Unfall. Für manche Gruppen, etwa Schüler, gilt ein anderer Beginn. Die Rente selbst setzt
    voraus, dass Ihre Erwerbsfähigkeit über drei Monate hinaus genug gemindert ist. -/
theorem frage_unfallrente_beginn :
    Rentenanfall204.anfall { Rentenanfall204.uebrig ⟨2026, 1, 5⟩ with krankengeld := true, krankengeldBis := some ⟨2026, 3, 31⟩ } =
      some (.am (Datum.toTag ⟨2026, 4, 1⟩)) ∧
    Rentenanfall204.anfall (Rentenanfall204.uebrig ⟨2026, 3, 15⟩) = some (.am (Datum.toTag ⟨2026, 3, 16⟩)) := by
  decide

/-- **Frage:** Ich hatte in Österreich zwei Arbeitsunfälle, jeder für sich unter der Grenze. Bekomme ich trotzdem eine
    Rente?
    **Antwort:** Ja, wenn die Folgen zusammen Ihre Erwerbsfähigkeit um mindestens 20 Prozent mindern.
    Dann wird eine Gesamtrente festgestellt. Ob das so ist, sagt ein Gutachten, die Prozentsätze
    werden nicht einfach addiert. Bei Schülern, Studierenden und manchen Berufskrankheiten liegt die
    Grenze bei 50 Prozent. -/
theorem frage_gesamtrente :
    Gesamtrente210.gesamtrente ⟨2026, 6, 1⟩ ⟨2025, 3, 1⟩ 2 20 false = .ja ∧
    Gesamtrente210.gesamtrente ⟨2026, 6, 1⟩ ⟨2025, 3, 1⟩ 2 19 false = .nein ∧
    Gesamtrente210.gesamtrente ⟨2026, 6, 1⟩ ⟨2025, 3, 1⟩ 2 49 true = .nein ∧
    Gesamtrente210.gesamtrente ⟨2026, 6, 1⟩ ⟨2025, 3, 1⟩ 2 50 true = .ja := by
  decide

/-- **Frage:** Mein Chef hat in Österreich grob fahrlässig Schutzvorschriften verletzt. Bekomme ich nach dem Unfall eine
    Integritätsabgeltung?
    **Antwort:** Ja, wenn der Verstoß den Unfall verursacht hat und Ihre körperliche oder geistige
    Integrität dauerhaft erheblich beeinträchtigt ist. Außerdem müssen Sie wegen der Folgen Anspruch
    auf eine Versehrtenrente haben. Fehlt eines davon, gibt es nichts. -/
theorem frage_integritaetsabgeltung :
    Integritaetsabgeltung213a.anspruch ⟨2026, 6, 1⟩ Integritaetsabgeltung213a.musterfall = .ja ∧
    Integritaetsabgeltung213a.anspruch ⟨2026, 6, 1⟩
      { Integritaetsabgeltung213a.musterfall with dauernd := .nein } = .nein ∧
    Integritaetsabgeltung213a.anspruch ⟨2026, 6, 1⟩
      { Integritaetsabgeltung213a.musterfall with versehrtenrente := .nein } = .nein := by
  decide

/-- **Frage:** Mein Mann ist in Österreich bei einem Arbeitsunfall gestorben. Wie hoch ist die Witwenrente, und was ist
    bei einer neuen Heirat?
    **Antwort:** Grundsätzlich 20 Prozent seiner Bemessungsgrundlage, ab 60 oder wenn Sie länger als drei Monate mindestens
    halb erwerbsunfähig sind 40 Prozent. Keine Rente gibt es, wenn Sie erst nach dem Unfall geheiratet haben, er im ersten
    Ehejahr starb, kein gemeinsames Kind da ist und Sie beim Tod nicht schwanger waren. Heiraten Sie wieder, endet die
    Rente, und Sie bekommen als Abfertigung das 35-fache des Monatsbetrags der Rente mit 20 Prozent. Endet die neue Ehe
    durch Tod oder ohne Ihr überwiegendes Verschulden, kann die Rente auf Antrag wieder aufleben. -/
theorem frage_witwenrente :
    HinterbliebeneUnfall214.hundertsatz ⟨2030, 6, 1⟩ ⟨.frau, ⟨1970, 5, 31⟩, .nein, ⟨2026, 1, 1⟩⟩ = some 40 ∧
    HinterbliebeneUnfall214.hundertsatz ⟨2026, 6, 1⟩ ⟨.frau, ⟨1970, 5, 31⟩, .nein, ⟨2026, 1, 1⟩⟩ = some 20 ∧
    HinterbliebeneUnfall214.ausgeschlossen217 ⟨2026, 9, 1⟩ ⟨2025, 1, 1⟩ ⟨2025, 6, 1⟩ ⟨2026, 3, 1⟩ .frau false false = .ja ∧
    HinterbliebeneUnfall214.abfertigung ⟨2026, 1, 1⟩ 1400000 = some (3500000, 3500000) ∧
    HinterbliebeneUnfall214.wiederaufleben ⟨2027, 1, 1⟩ true .tod = .ja ∧
    HinterbliebeneUnfall214.wiederaufleben ⟨2027, 1, 1⟩ true (.scheidung .ja) = .nein := by
  decide

/-- **Frage:** Wer zahlt in Österreich das Begräbnis nach einem tödlichen Arbeitsunfall?
    **Antwort:** Die Unfallversicherung ersetzt einen Teil: ein Fünfzehntel der Bemessungsgrundlage,
    mindestens aber das Eineinhalbfache des Richtsatzes für Alleinstehende. Das Geld bekommt, wer die
    Kosten getragen hat, höchstens in deren Höhe. Haben Fremde aufgrund einer Verpflichtung gezahlt, bekommen den Ersatz
    Angehörige, die mit ihm im selben Haushalt gelebt haben. Die restlichen Kosten ersetzt diese Leistung nicht. -/
theorem frage_begraebnis_arbeitsunfall :
    HinterbliebeneUnfall214.teilersatz ⟨2026, 3, 1⟩ true 3000000 130839 = some (200000, 200000) ∧
    HinterbliebeneUnfall214.empfaenger false [.partner] = .zahler ∧
    HinterbliebeneUnfall214.empfaenger true [.partner] = .angehoeriger .partner ∧
    HinterbliebeneUnfall214.ueberschuss 200000 150000 [.partner] = (150000, 50000, .angehoeriger .partner) := by
  decide

/-- **Frage:** Wie lange bekommt mein Kind in Österreich nach dem tödlichen Arbeitsunfall des Vaters Waisenrente?
    **Antwort:** Bis zum 18. Geburtstag ohne Weiteres, danach nur auf besonderen Antrag, etwa während einer Ausbildung
    längstens bis 27. Ist Ihr Kind wegen Krankheit oder Gebrechens seit dem 18. Geburtstag oder seit dem Ende der
    Ausbildung erwerbsunfähig, gibt es keine Altersgrenze. Die Rente beträgt 20 Prozent der Bemessungsgrundlage, für
    Vollwaisen 30 Prozent. Alle Hinterbliebenenrenten zusammen sind begrenzt. -/
theorem frage_waisenrente :
    KinderElternUnfall218.waisenrente ⟨2026, 1, 1⟩ .ja (Kindeseigenschaft.ohneGrund 17) false false .nein = .ja ∧
    KinderElternUnfall218.waisenrente ⟨2026, 1, 1⟩ .ja (Kindeseigenschaft.lernend 26) false true .nein = .ja ∧
    KinderElternUnfall218.waisenrente ⟨2026, 1, 1⟩ .ja (Kindeseigenschaft.lernend 27) false true .nein = .nein ∧
    KinderElternUnfall218.waisenrente ⟨2026, 1, 1⟩ .ja { Kindeseigenschaft.ohneGrund 40 with erwerbsunfaehig := .ja } false true .nein = .ja ∧
    KinderElternUnfall218.waisenSatz false = 20 ∧ KinderElternUnfall218.waisenSatz true = 30 := by
  decide

end AustrianLawLean.Fragen.UnfallHinterbliebene
