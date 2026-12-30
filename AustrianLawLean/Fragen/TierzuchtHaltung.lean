import AustrianLawLean.NOeTZG.Zucht
import AustrianLawLean.NOeTZG.Besamung
import AustrianLawLean.NOeTZG.Gemeinden
import AustrianLawLean.KTZG.Zucht
import AustrianLawLean.KTZG.Besamung
import AustrianLawLean.KTZG.Gemeinden
import AustrianLawLean.VlbgTZG.Zucht
import AustrianLawLean.VlbgTZG.Besamung
import AustrianLawLean.OoeTZG.Zucht
import AustrianLawLean.OoeTZG.Besamung

/-!
# Fragen: Tierhaltung und Zucht in Niederösterreich, Kärnten, Vorarlberg und Oberösterreich

Alltagsfragen zu Besamung, Belegschein, Zuchtprogrammen und den Beiträgen der Gemeinden nach den Tierzuchtgesetzen der vier
Länder. Fassung: RIS, geltende Fassungen am 29. Dezember 2026. Die Antworten betreffen nur diese Bestimmungen; das
Veterinärrecht und das Unionsrecht (Verordnung (EU) 2016/1012) sind nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TierzuchtHaltung

open AustrianLawLean.Grundlagen AustrianLawLean.Tierzucht
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie halten in Niederösterreich Rinder und wollen Ihre eigene Kuh selbst künstlich besamen. Sie sind dafür ausgebildet und verlässlich, wollen damit neu anfangen und haben es der Behörde noch nicht angezeigt. Dürfen Sie das?
    **Antwort:** Nein. Die Tätigkeit darf erst nach der Anzeige bei der Behörde begonnen werden. Anderes gilt für Personen, die am 18. August 2020 bereits rechtmäßig auf Grund des früheren Gesetzes tätig waren (§§ 12 Abs 4 und 23 Abs 3 NÖ TZG 2020). -/
theorem frage_noe_ohne_anzeige : NOeTZG.Besamung.besamen ⟨2026, 6, 1⟩
    (.eigenbestand true { NOeTZG.Besamung.muster with angezeigt := false }) = .hindernis := by
  decide +kernel

/-- **Frage:** Sie wurden vor drei Jahren in Niederösterreich von einem ordentlichen Gericht rechtskräftig wegen Tierquälerei verurteilt. Dürfen Sie neu als Besamungstechnikerin oder Besamungstechniker anfangen?
    **Antwort:** Nein. Wer in den letzten fünf Jahren deswegen verurteilt wurde, gilt jedenfalls nicht als verlässlich (§ 12 Abs 1 und 3 NÖ TZG 2020). -/
theorem frage_noe_tierquaelerei : NOeTZG.Besamung.besamen ⟨2026, 6, 1⟩
    (.besamungstechniker { NOeTZG.Besamung.muster with verurteilung := some ⟨.tierquaelerei, .ordentlichesGericht, ⟨2023, 6, 1⟩⟩ }) =
    .hindernis := by
  decide +kernel

/-- **Frage:** Ihre Gemeinde in Niederösterreich hat 101 deckfähige Kühe einer Rasse und hält dafür einen einzigen Stier, ohne sonst Beiträge zu zahlen. Reicht das?
    **Antwort:** Nein. Wir lesen das Gesetz so, dass je angefangene 100 Tiere ein Stier nötig ist, außer die Gemeinde leistet zur künstlichen Besamung mindestens ein Drittel der landesüblichen Durchschnittskosten. Ob auch ein Beitrag zur Haltung genügt, ist offen, weil das Gesetz dafür keine Höhe nennt (§ 20 Abs 1 NÖ TZG 2020). -/
theorem frage_noe_ein_stier : NOeTZG.Gemeinden.pflichtErfuellt ⟨2026, 6, 1⟩ 101 1 false none 6000 = .nein := by
  decide +kernel

/-- **Frage:** Sie halten in Niederösterreich einen Stier zur gemeinschaftlichen Zucht, mit 100 nachgewiesenen Belegungen im Jahr, und haben 4 000 Euro dafür gezahlt. Steht Ihnen von der Gemeinde ein Beitrag von mindestens 1 000 Euro zu?
    **Antwort:** Grundsätzlich ja. Hat die Gemeinde nicht begrenzt, sind es mindestens 1 000 Euro, ein Viertel der Anschaffungskosten. Sie kann den Mindestbeitrag aber auf den durchschnittlichen Fleischpreis begrenzen (§ 20 Abs 2 NÖ TZG 2020). -/
theorem frage_noe_anschaffung : NOeTZG.Gemeinden.anschaffungMindestbeitrag ⟨2026, 6, 1⟩ true 100 400000 none = .cent 100000 := by
  decide +kernel

/-- **Frage:** Sie führen in Kärnten einen Bauernhof und lassen eine Kuh künstlich besamen. Muss die Gemeinde etwas beitragen?
    **Antwort:** Ja, 5 Euro je Samenportion, oder sie leistet stattdessen 12 Euro im Jahr je deckfähigem weiblichem Rind ab dem 18. Lebensmonat. Das gilt im Rahmen der Grenzen der Europäischen Union für Agrarbeihilfen (§ 14 Abs 2 K-TZG 2020). -/
theorem frage_kaernten_samen : KTZG.Gemeinden.samenBeitrag ⟨2026, 6, 1⟩ true false .rind = .cent 500 ∧
    KTZG.Gemeinden.samenBeitrag ⟨2026, 6, 1⟩ true true .rind = .keinePflicht ∧ KTZG.Gemeinden.alternativeCent 1 = 1200 := by
  decide +kernel

/-- **Frage:** Sie züchten in Kärnten Pferde und lassen eine Stute künstlich besamen. Muss die Gemeinde Ihnen einen Beitrag zum Samen zahlen?
    **Antwort:** Nein, für die Pferdezucht gilt diese Pflicht nicht (§ 14 Abs 2 K-TZG 2020). -/
theorem frage_kaernten_pferd : KTZG.Gemeinden.samenBeitrag ⟨2026, 6, 1⟩ true false .pferd = .keinePflicht := by
  decide +kernel

/-- **Frage:** Die Behörde in Kärnten will Sie nicht als Zuchtverband anerkennen. Ihre Erklärung haben Sie am 2. März 2026 erhalten, die Überprüfung verlangen Sie am 22. April 2026. Ist das rechtzeitig?
    **Antwort:** Nein. Die Frist von 50 Tagen ab Erhalt endete am 21. April 2026 (§ 2 Abs 6 K-TZG 2020). -/
theorem frage_kaernten_ueberpruefung :
    KTZG.Zucht.verweigerungsUeberpruefungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 22⟩ = .nein := by
  decide +kernel

/-- **Frage:** Sie wurden in Kärnten vor drei Jahren von einem ordentlichen Gericht wegen eines Verstoßes gegen das Tierzuchtrecht rechtskräftig verurteilt. Dürfen Sie neu als Besamungstechnikerin oder Besamungstechniker anfangen?
    **Antwort:** Nein, auch tierzuchtrechtliche Verstöße schließen die Verlässlichkeit fünf Jahre lang aus (§ 12 Abs 3 K-TZG 2020). -/
theorem frage_kaernten_tierzuchtrecht : KTZG.Besamung.besamen ⟨2026, 6, 1⟩
    (.besamungstechniker { KTZG.Besamung.muster with verurteilung := some ⟨.tierzuchtrecht, .ordentlichesGericht, ⟨2023, 6, 1⟩⟩ }) =
    .hindernis := by
  decide +kernel

/-- **Frage:** Sie haben in Vorarlberg eine Kuh mit Ihrem Stier belegen lassen, die nicht in einer gemeinsamen Herde steht. Müssen Sie den Belegschein nach fünf Jahren und einem Tag noch aufheben?
    **Antwort:** Nein, das Tierzuchtgesetz verlangt mindestens fünf Jahre ab der Belegung. Andere Vorschriften können eine längere Aufbewahrung verlangen (§ 10 Abs 1 Tierzuchtgesetz). -/
theorem frage_vorarlberg_belegschein :
    VlbgTZG.Zucht.belegAufbewahren ⟨2026, 3, 10⟩ false ⟨2031, 3, 11⟩ = .nein := by
  decide +kernel

/-- **Frage:** Ein Zuchtverband aus einem anderen Bundesland will sein Programm in Vorarlberg durchführen, und die Behörde schweigt. Gilt nach gut vier Wochen die Zustimmung als erteilt?
    **Antwort:** Ja, wenn die Unterlagen vollständig waren; diese Bedingung ist unsere Lesart. Die Behörde hat in Vorarlberg vier Wochen, um die Verweigerung mitzuteilen (§ 7 Abs 2 Tierzuchtgesetz). Dass die Frist mit ihrer Benachrichtigung beginnt, lesen wir so, der Text nennt keinen Beginn. -/
theorem frage_vorarlberg_schweigen :
    VlbgTZG.Zucht.zugestimmtDurchSchweigen true ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ none .ja = .ja := by
  decide +kernel

/-- **Frage:** Ein Zuchtverband aus einem anderen Bundesland zeigt am 2. März 2026 in Oberösterreich an, hier züchten zu wollen. Ist sein Programm am 31. März 2026 ohne Einwände der Behörde genehmigt?
    **Antwort:** Ja, wenn die Unterlagen vollständig waren; diese Bedingung ist unsere Lesart. Die Behörde hat vier Wochen ab Einlangen der Anzeige für begründete Einwände (§ 3 Abs 6 Oö. Tierzuchtgesetz 2019). Vorausgesetzt ist, dass der Verband in einem anderen Bundesland sitzt und sein Programm dort rechtmäßig durchführt. -/
theorem frage_ooe_schweigen :
    OoeTZG.Zucht.genehmigtDurchSchweigen ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ none .ja = .ja := by
  decide +kernel

/-- **Frage:** Ihre Nachbarin in Oberösterreich, die nicht zu Ihrem Betrieb gehört, will Ihre Kuh künstlich besamen und beruft sich auf die Besamung im eigenen Bestand. Darf sie das?
    **Antwort:** Nein. Die Besamung im eigenen Bestand dürfen nur Eigentümer, Halter oder deren Betriebsangehörige vornehmen (§ 9 Abs 2 Oö. Tierzuchtgesetz 2019). -/
theorem frage_ooe_nachbarin :
    OoeTZG.Besamung.besamen ⟨2026, 6, 1⟩ (.eigenbestand false OoeTZG.Besamung.muster) = .hindernis := by
  decide +kernel

end AustrianLawLean.Fragen.TierzuchtHaltung
