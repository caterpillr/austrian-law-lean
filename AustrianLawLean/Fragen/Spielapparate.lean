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

/-- **Frage:** Ich stelle in Vorarlberg in meinem Lokal einen Spielautomaten auf, an dem man um Geld spielt. Auf das Gerät
schreibe ich „Kein Gewinn“. Ist das erlaubt?
**Antwort:** Nein. Ein Gerät, dessen Art eine Verwendung als Geldspielapparat erwarten lässt, bleibt einer, auch wenn die
Hinweise einen Gewinn ausschließen (§ 1 Abs 3 letzter Satz des Spielapparategesetzes). Geldspielapparate sind nach § 4 verboten,
soweit das Gesetz für das Gerät gilt (§ 1 Abs 5). -/
theorem frage_kein_gewinn_hinweis :
    verboten { beispielGeraet with vermoegenswert := true, bauartGeld := ja, hinweisGewinnAusgeschlossen := true } ⟨nein, nein⟩ = ja := by
  decide

/-! ## Bewilligung in Vorarlberg -/

/-- **Frage:** Wie lange darf in Vorarlberg eine Bewilligung für einen Spielapparat gelten?
**Antwort:** Höchstens drei Jahre. Wird für denselben Spielapparat erneut eine Bewilligung erteilt, sind höchstens fünf Jahre
zulässig (§ 2 Abs 4 des Spielapparategesetzes). Kürzer darf die Behörde immer befristen. -/
theorem frage_spielapparate_vbg_dauer :
    befristungZulaessig false ⟨2026, 3, 1⟩ ⟨2029, 3, 1⟩ = ja ∧ befristungZulaessig false ⟨2026, 3, 1⟩ ⟨2029, 3, 2⟩ = nein ∧
    befristungZulaessig true ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ = ja ∧ befristungZulaessig true ⟨2026, 3, 1⟩ ⟨2031, 3, 2⟩ = nein := by
  decide

/-- **Frage:** Wie viele Spielapparate darf ich in Vorarlberg aufstellen lassen?
**Antwort:** Je Lokal höchstens drei Spielapparate. Außerdem dürfen einer Person Spielapparate an höchstens zwei Betriebsstätten
bewilligt werden (§ 2 Abs 5 des Spielapparategesetzes). Nach der hier gewählten Lesart zählen die Betriebsstätten über alle
Bewilligungen derselben Person. -/
theorem frage_spielapparate_vbg_anzahl :
    hoechstensDreiJeBetriebsstaette ⟨2026, 1, 1⟩ 3 = ja ∧ hoechstensDreiJeBetriebsstaette ⟨2026, 1, 1⟩ 4 = nein ∧
      hoechstensZweiBetriebsstaetten ⟨2026, 1, 1⟩ 2 = ja ∧ hoechstensZweiBetriebsstaetten ⟨2026, 1, 1⟩ 3 = nein := by
  decide

/-! ## Strafen in Vorarlberg -/

/-- **Frage:** Wie hoch kann in Vorarlberg die Strafe sein, wenn ich einen Spielapparat ohne Bewilligung betreibe?
**Antwort:** Bis zu 3.000 Euro, die Bezirkshauptmannschaft bestraft mit dieser Obergrenze (§ 9 Abs 2 des Spielapparategesetzes).
Auch der Versuch ist strafbar (§ 9 Abs 4). Für Taten vor dem 1. Jänner 2014 ist die Antwort hier offen. -/
theorem frage_spielapparate_vbg_strafe :
    strafeZulaessig ⟨2026, 3, 1⟩ 300000 = ja ∧ strafeZulaessig ⟨2026, 3, 1⟩ 300001 = nein ∧
      uebertretung { beispielTat with ueberlassen := false, verstoss := ja } = ja := by
  decide

/-! ## Oberösterreich: aggressionsfördernde Spielprogramme -/

/-- **Frage:** Gilt in Oberösterreich ein Spielprogramm, bei dem man Gegner durch gezielte Verletzung besiegt, als Gegenstand, der
Jugendliche gefährden kann?
**Antwort:** Das hängt davon ab, ob das Programm durch aktiven Spieleingriff einen Spielerfolg bringt, der durch gezielte
Verletzung oder Tötung von Menschen, Tieren oder Fantasiewesen oder durch gezielte Zerstörung von Sachwerten erzielt wird, und ob auf
dem Bildschirm kriminelle Handlungen von menschenverachtender Brutalität oder Gewaltdarstellungen verherrlicht werden (§ 1 der
Verordnung über aggressionsfördernde Arten von Spielapparaten und -automaten). Sind alle diese Punkte erfüllt, gilt das Programm
als solcher Gegenstand. Ist die Verherrlichung nicht festgestellt, ist die Frage offen. -/
theorem frage_oberoesterreich_verletzung :
    aggressionsfoerdernd beispielKampf = ja ∧ aggressionsfoerdernd { beispielKampf with verherrlichung := offen } = offen := by
  decide

/-- **Frage:** Reicht es in Oberösterreich, wenn ein Spiel nur Gebäude zerstört, damit es als aggressionsfördernd gilt?
**Antwort:** Ja, wenn der Spielerfolg durch die gezielte Zerstörung von Sachwerten durch symbolische Gewaltanwendung erzielt wird
und die Verherrlichung feststeht (§ 1 Z 2 der Verordnung). Eine Verletzung von Menschen oder Tieren ist dafür nicht nötig. Ohne
aktiven Spieleingriff erfasst die Verordnung das Programm nicht. -/
theorem frage_oberoesterreich_zerstoerung :
    aggressionsfoerdernd { beispielKampf with erfolgVerletzungOderToetung := false, erfolgZerstoerungSachwerte := true } = ja ∧
      aggressionsfoerdernd { beispielKampf with aktiverEingriff := false } = nein := by
  decide

end AustrianLawLean.Fragen.Spielapparate
