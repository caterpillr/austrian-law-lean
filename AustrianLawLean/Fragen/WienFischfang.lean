import AustrianLawLean.WrFischG.Fangregeln
import AustrianLawLean.WrFischG.Lizenz
import AustrianLawLean.WrFischG.Ausschuss
import AustrianLawLean.WrFischG.Nachbarn
import AustrianLawLean.WrFischG.Befugnisse

/-!
# Fragen: Fischen in Wien

Beispielfragen an die Module `WrFischG.Fangregeln`, `WrFischG.Lizenz`, `WrFischG.Ausschuss`, `WrFischG.Nachbarn` und
`WrFischG.Befugnisse`. Die Antworten gelten im Modell (siehe die Dateiköpfe) nach dem Wiener Fischereigesetz für das Jahr 2026.
Verordnungen (Schonzeiten, Mindestmaße) und Bewilligungen sind nicht gelesen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WienFischfang

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

open AustrianLawLean.WrFischG.Fangregeln in
/-- **Frage:** Dürfen Sie in Wien lebende Fische in einem Drahtsetzkescher aufbewahren?
**Antwort:** Nein. In Wien sind Drahtsetzkescher verboten, auch mit einer Ausnahmebewilligung. -/
theorem frage_drahtsetzkescher : mittelVerboten ⟨2026, 5, 1⟩ .drahtsetzkescher offen ja = some ja := by decide

open AustrianLawLean.WrFischG.Fangregeln in
/-- **Frage:** Sie fangen in Wien einen gesunden heimischen Fisch unter dem Mindestmaß. Dürfen Sie ihn mitnehmen?
**Antwort:** Nein. In Wien müssen Sie ihn sofort und vorsichtig zurück ins Wasser setzen. Anders ist es nur, wenn eine Bewilligung
oder Anordnung des Magistrats ihn erfasst. -/
theorem frage_untermass :
    verbleib ⟨2026, 5, 1⟩ ⟨false, true, true, true, ja, false⟩ = some .zuruecksetzen := by decide

open AustrianLawLean.WrFischG.Lizenz in
/-- **Frage:** Sie haben eine Fischerkarte und fischen in Wien gemeinsam mit der Pächterin des Reviers. Brauchen Sie dafür eine
eigene Lizenz? **Antwort:** Nein. In Wien genügt dabei Ihre Fischerkarte. Alleine bräuchten Sie zusätzlich eine schriftliche
Lizenz auf Ihren Namen. -/
theorem frage_lizenz :
    lizenzNoetig ⟨2026, 5, 1⟩ ⟨true, false, true, false, false, false⟩ = some nein ∧
    lizenzNoetig ⟨2026, 5, 1⟩ ⟨false, false, true, false, false, false⟩ = some ja := by decide

open AustrianLawLean.WrFischG.Lizenz in
/-- **Frage:** Sie sind am 10. Mai 2026 bei der Wiener Fischereiprüfung durchgefallen. Dürfen Sie in Wien schon am 10. Juli 2026
wieder antreten? **Antwort:** Offen. In Wien müssen zwei Monate vergehen, und der 10. Juli ist genau der Grenztag. Sicher dürfen
Sie ab dem 11. Juli antreten. -/
theorem frage_wiederantritt :
    wiederantritt ⟨2026, 5, 10⟩ ⟨2026, 7, 10⟩ = some offen ∧ wiederantritt ⟨2026, 5, 10⟩ ⟨2026, 7, 11⟩ = some ja := by
  decide +kernel

open AustrianLawLean.WrFischG.Ausschuss in
/-- **Frage:** Ihr Pachtrevier in Wien ist 2 400 m² groß, und Sie haben dort kein anderes Revier oder Fischwasser. Haben Sie eine
Stimme bei der Wahl des Wiener Fischereiausschusses? **Antwort:** Nein. In Wien gibt es eine Stimme je volle 2 500 m². -/
theorem frage_stimme : stimmen ⟨2026, 5, 1⟩ true true 2400 = some 0 := by decide

open AustrianLawLean.WrFischG.Nachbarn in
/-- **Frage:** Sie haben in Wien eine Fischereilizenz und wollen mit dem Auto über eine fremde Uferwiese zum Angelplatz fahren.
Gibt Ihnen das Fischereigesetz dieses Recht? **Antwort:** Nein. In Wien dürfen Sie zum Fischen nur zu Fuß über das Grundstück
gehen. Gefahren werden darf nur zum Einbringen der Jungfische und zum Abfischen. Eine Erlaubnis des Eigentümers bleibt möglich. -/
theorem frage_auto_ans_ufer :
    zugangsrecht ⟨2026, 5, 1⟩ { muster with befahren := true, geeigneterWeg := true } = some nein := by decide

open AustrianLawLean.WrFischG.Nachbarn in
/-- **Frage:** Nach einem Hochwasser in Wien liegen Fische auf Ihrem Grundstück. Dürfen Sie sie nach dem Ende der Überflutung
behalten? **Antwort:** Ja. In Wien dürfen Sie das erst nach dem Ende der Überflutung. Schonzeit, Mindestmaß und Artenschutz
gelten weiter. -/
theorem frage_hochwasser :
    eigentuemerAneignung ⟨2026, 5, 1⟩ true true = some true ∧ eigentuemerAneignung ⟨2026, 5, 1⟩ false true = some false := by
  decide

open AustrianLawLean.WrFischG.Befugnisse in
/-- **Frage:** Ein Fischereiaufseher ertappt Sie in seinem Aufsichtsgebiet in Wien beim Fischen während der Schonzeit in Ihrem
eigenen Revier. Darf er Sie festnehmen? **Antwort:** Nein. In Wien darf er nur bei einem Eingriff in ein fremdes Fischereirecht
festnehmen. Anhalten und Ihre Identität prüfen darf er. -/
theorem frage_festnahme :
    festnahmeErlaubt ⟨2026, 5, 1⟩ { muster with eingriff := false, strafbar := true } = some nein ∧
    anhaltenErlaubt ⟨2026, 5, 1⟩ { muster with eingriff := false, strafbar := true } = some ja := by decide

end AustrianLawLean.Fragen.WienFischfang
