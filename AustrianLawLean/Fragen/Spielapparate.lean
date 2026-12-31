import AustrianLawLean.VbgSpielG.Geldspielapparat
import AustrianLawLean.VbgSpielG.Bewilligung
import AustrianLawLean.VbgSpielG.Strafen
import AustrianLawLean.OoeSpielV.Aggression

/-!
# Fragen: Spielapparate in Vorarlberg und Oberösterreich

Beispielfragen an die Module zum Vorarlberger Spielapparategesetz (`VbgSpielG/`) und zur Oberösterreichischen Verordnung über
aggressionsfördernde Spielapparate (`OoeSpielV/Aggression.lean`). Die Antworten gelten für die Fassungen vom 31. Dezember 2026 und
im Modell der Dateiköpfe. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Spielapparate

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.VbgSpielG.Geldspielapparat
open AustrianLawLean.VbgSpielG.Bewilligung
open AustrianLawLean.VbgSpielG.Strafen
open AustrianLawLean.OoeSpielV.Aggression

/-! ## Geldspielapparate in Vorarlberg -/

/-- **Frage:** Ich stelle in Vorarlberg in meinem Lokal einen Spielautomaten auf, der seiner Bauart nach zum Spielen um Geld dient,
und schreibe „Kein Gewinn“ darauf. Ist das erlaubt?
**Antwort:** Nein. Ein Gerät, dessen Art eine Verwendung als Geldspielapparat erwarten lässt, gilt auch dann als solcher, wenn
Hinweise einen Gewinn ausschließen, und Geldspielapparate sind verboten. Ausgenommen sind nur die Fälle, in denen das Gesetz wegen
Bundesrecht oder für bestimmte Spiele nicht gilt (§§ 1 und 4 Vorarlberger Spielapparategesetz). -/
theorem frage_kein_gewinn_hinweis :
    verboten { beispielGeraet with bauartGeld := ja, hinweisGewinnAusgeschlossen := true } ⟨nein, nein⟩ = ja := by
  decide

/-! ## Bewilligung in Vorarlberg -/

/-- **Frage:** Darf in Vorarlberg eine Bewilligung für Ihren Spielapparat länger als drei Jahre gelten?
**Antwort:** Ja, aber nur bei einer neuerlichen Bewilligung für denselben Apparat, und dann höchstens fünf Jahre. Die erste
Bewilligung gilt höchstens drei Jahre (§ 2 Abs 4 Vorarlberger Spielapparategesetz). -/
theorem frage_spielapparate_vbg_dauer :
    befristungZulaessig false ⟨2026, 3, 1⟩ ⟨2029, 2, 28⟩ = ja ∧ befristungZulaessig false ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ = nein ∧
    befristungZulaessig true ⟨2026, 3, 1⟩ ⟨2031, 2, 28⟩ = ja ∧ befristungZulaessig true ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = nein := by
  decide

/-- **Frage:** Dürfen Sie in Vorarlberg in einem Lokal vier bewilligungspflichtige Spielapparate bewilligt bekommen?
**Antwort:** Nein. Je Betriebsstätte sind höchstens drei zulässig, und einer Person dürfen Spielapparate an höchstens zwei
Betriebsstätten bewilligt werden. Musikautomaten und bestimmte Sport- und Kindergeräte brauchen keine Bewilligung
(§§ 2 und 3 Vorarlberger Spielapparategesetz). -/
theorem frage_spielapparate_vbg_anzahl :
    hoechstensDreiJeBetriebsstaette ⟨2026, 1, 1⟩ 3 = ja ∧ hoechstensDreiJeBetriebsstaette ⟨2026, 1, 1⟩ 4 = nein ∧
      hoechstensZweiBetriebsstaetten ⟨2026, 1, 1⟩ 2 = ja ∧ hoechstensZweiBetriebsstaetten ⟨2026, 1, 1⟩ 3 = nein := by
  decide

/-! ## Strafen in Vorarlberg -/

/-- **Frage:** Kann die Strafe in Vorarlberg mehr als 3.000 Euro betragen, wenn Sie einen bewilligungspflichtigen Spielapparat ohne
Bewilligung betreiben?
**Antwort:** Nein. Die Bezirkshauptmannschaft kann nach diesem Gesetz höchstens 3.000 Euro Geldstrafe verhängen, und auch der
Versuch ist strafbar. Der Apparat samt Geld kann zusätzlich für verfallen erklärt werden (§ 9 Vorarlberger
Spielapparategesetz). -/
theorem frage_spielapparate_vbg_strafe :
    strafeZulaessig ⟨2026, 3, 1⟩ 300000 = ja ∧ strafeZulaessig ⟨2026, 3, 1⟩ 300001 = nein ∧
      uebertretung { beispielTat with ueberlassen := false, verstoss := ja } = ja ∧
      strafeZulaessig ⟨2013, 12, 31⟩ 300000 = offen ∧
      uebertretung { beispielTat with ueberlassen := false, versuchtUeberlassen := true } = ja := by
  decide

/-! ## Oberösterreich: aggressionsfördernde Spielprogramme -/

/-- **Frage:** Fällt in Oberösterreich jedes Spiel, in dem Sie Gegner gezielt verletzen, unter die Verordnung über aggressionsfördernde
Spielapparate?
**Antwort:** Nein, nicht jedes. Die Verordnung erfasst es, wenn Sie durch aktiven Spieleingriff mit symbolischen
Angriffen oder Verteidigungshandlungen einen Spielerfolg erzielen und am Bildschirm menschenverachtende Brutalität oder
Gewaltdarstellungen verherrlicht werden. Ob das verherrlicht wird, ist im Einzelfall zu beurteilen. Ein nicht erfasstes Spiel kann aus anderen Gründen als
jugendgefährdend gelten (§ 1 der Oberösterreichischen
Verordnung über aggressionsfördernde Spielapparate). -/
theorem frage_oberoesterreich_verletzung :
    aggressionsfoerdernd beispielKampf = ja ∧ aggressionsfoerdernd { beispielKampf with verherrlichung := offen } = offen ∧
      aggressionsfoerdernd { beispielKampf with verherrlichung := nein } = nein ∧
      gegenstandAm ⟨2026, 12, 31⟩ { beispielKampf with verherrlichung := nein } = offen := by
  decide

/-- **Frage:** Reicht es in Oberösterreich, dass Sie in einem Spiel Gebäude zerstören, damit es unter die Verordnung über aggressionsfördernde
Spielapparate fällt?
**Antwort:** Nein, allein reicht das nicht. Die Zerstörung muss durch symbolische Gewalt und aktiven Spieleingriff zum Spielerfolg
führen, und am Bildschirm muss Brutalität oder Gewalt verherrlicht werden; eine Verletzung von Menschen oder Tieren ist dann nicht
nötig (§ 1 der Oberösterreichischen Verordnung über aggressionsfördernde Spielapparate). -/
theorem frage_oberoesterreich_zerstoerung :
    aggressionsfoerdernd { beispielKampf with erfolgVerletzungOderToetung := false, erfolgZerstoerungSachwerte := true } = ja ∧
      aggressionsfoerdernd { beispielKampf with aktiverEingriff := false } = nein ∧
    aggressionsfoerdernd { beispielKampf with erfolgVerletzungOderToetung := false, erfolgZerstoerungSachwerte := true, verherrlichung := offen } = offen := by
  decide

end AustrianLawLean.Fragen.Spielapparate
