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
/-- **Frage:** Darf man in Wien lebende Fische im Drahtsetzkescher aufbewahren?
**Antwort:** Nein. Das Gesetz verbietet Drahtsetzkescher, und auch eine Ausnahmebewilligung hilft nicht. -/
theorem frage_drahtsetzkescher : mittelVerboten ⟨2026, 5, 1⟩ .drahtsetzkescher offen ja = some ja := by decide

open AustrianLawLean.WrFischG.Fangregeln in
/-- **Frage:** Sie fangen in Wien einen Fisch unter dem Mindestmaß, der gesund ist. Dürfen Sie ihn mitnehmen?
**Antwort:** Nein, wenn keine Ausnahmebewilligung oder Anordnung des Magistrats ihn erfasst: Er ist sofort und vorsichtig
zurück ins Wasser zu setzen. Für nicht heimische Arten, die nicht in der Verordnung stehen, gilt etwas anderes: Sie dürfen
nicht zurück. -/
theorem frage_untermass :
    verbleib ⟨2026, 5, 1⟩ ⟨false, true, true, true, ja, false⟩ = some .zuruecksetzen ∧
    verbleib ⟨2026, 5, 1⟩ ⟨false, false, false, false, ja, false⟩ = some .nichtZuruecksetzen := by decide

open AustrianLawLean.WrFischG.Lizenz in
/-- **Frage:** Sie haben eine Fischerkarte und fischen in Wien mit der Pächterin des Reviers gemeinsam. Brauchen Sie eine Lizenz?
**Antwort:** Nein. Alleine bräuchten Sie neben der Karte eine auf Ihren Namen lautende schriftliche Lizenz. -/
theorem frage_lizenz :
    lizenzNoetig ⟨2026, 5, 1⟩ ⟨true, false, true, false, false, false⟩ = some nein ∧
    lizenzNoetig ⟨2026, 5, 1⟩ ⟨false, false, true, false, false, false⟩ = some ja := by decide

open AustrianLawLean.WrFischG.Lizenz in
/-- **Frage:** Sie sind am 10. Mai 2026 bei der Wiener Fischereiprüfung durchgefallen. Dürfen Sie am 10. Juli 2026 wieder antreten?
**Antwort:** Offen. Sicher ist der Wiederantritt erst ab dem 11. Juli. -/
theorem frage_wiederantritt :
    wiederantritt ⟨2026, 5, 10⟩ ⟨2026, 7, 10⟩ = some offen ∧ wiederantritt ⟨2026, 5, 10⟩ ⟨2026, 7, 11⟩ = some ja := by
  decide +kernel

open AustrianLawLean.WrFischG.Ausschuss in
/-- **Frage:** Ihr Pachtrevier ist 2 400 m² groß, und Sie haben in Wien kein anderes Revier oder Fischwasser. Haben Sie eine Stimme bei der Wahl des Fischereiausschusses?
**Antwort:** Nein. Eine Stimme gibt es je volle 2 500 m². -/
theorem frage_stimme : stimmen ⟨2026, 5, 1⟩ true true 2400 = some 0 := by decide

open AustrianLawLean.WrFischG.Nachbarn in
/-- **Frage:** Gibt das Wiener Fischereigesetz einer Lizenznehmerin das Recht, mit dem Auto über eine fremde Uferwiese zum Angelplatz zu
fahren?
**Antwort:** Nein. Zum Fischen gibt es nur das Recht zu gehen; gefahren werden darf nur zum Einbringen des Besatzes und zum
Abfischen. Eine Erlaubnis des Eigentümers bleibt möglich. -/
theorem frage_auto_ans_ufer :
    zugangsrecht ⟨2026, 5, 1⟩ { muster with befahren := true, geeigneterWeg := true } = some nein := by decide

open AustrianLawLean.WrFischG.Nachbarn in
/-- **Frage:** Nach einem Hochwasser in Wien liegen Fische auf Ihrem Grund. Dürfen Sie sie behalten?
**Antwort:** Ja, nach dem Ende der Überflutung, soweit Schonzeit, Mindestmaß und Artenschutz (§§ 45, 46) nichts anderes
verlangen. Vorher gibt diese Bestimmung kein Recht dazu. -/
theorem frage_hochwasser :
    eigentuemerAneignung ⟨2026, 5, 1⟩ true true = some true ∧ eigentuemerAneignung ⟨2026, 5, 1⟩ false true = some false := by
  decide

open AustrianLawLean.WrFischG.Befugnisse in
/-- **Frage:** Der Fischereiaufseher ertappt Sie in Wien bei einer Übertretung der Schonzeit in Ihrem eigenen Revier. Darf er Sie
festnehmen?
**Antwort:** Nein. Festnehmen darf er nur bei einem Eingriff in ein fremdes Fischereirecht; anhalten darf er Sie. -/
theorem frage_festnahme :
    festnahmeErlaubt ⟨2026, 5, 1⟩ { muster with eingriff := false, strafbar := true } = some nein ∧
    anhaltenErlaubt ⟨2026, 5, 1⟩ { muster with eingriff := false, strafbar := true } = some ja := by decide

end AustrianLawLean.Fragen.WienFischfang
