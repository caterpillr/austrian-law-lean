import AustrianLawLean.StKJHG.Pflege
import AustrianLawLean.StKJHG.Auskunft
import AustrianLawLean.StKJHG.Strafen
import AustrianLawLean.TKJHG.Pflege
import AustrianLawLean.TKJHG.Auskunft
import AustrianLawLean.TKJHG.Einrichtungen
import AustrianLawLean.TKJHG.Strafen

/-!
# Fragen: Pflegekinder, Einrichtungen und Akten in der Steiermark und in Tirol

Beispielfragen an die Module `StKJHG/Pflege`, `StKJHG/Auskunft`, `StKJHG/Strafen`, `TKJHG/Pflege`, `TKJHG/Auskunft`,
`TKJHG/Einrichtungen` und `TKJHG/Strafen`. Die Antworten gelten im Modell, für die genannten Angaben und für die geltende
Fassung (25. 12. 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PflegeverhaeltnisseStmkTirol

open AustrianLawLean.Grundlagen

/-- **Frage:** Sie wollen in der Steiermark das 8-jährige Kind einer Freundin für längere Zeit bei sich aufziehen, ohne dass die
Jugendhilfe es Ihnen anvertraut hat. Brauchen Sie dafür eine Bewilligung?
**Antwort:** Ja, in der Steiermark brauchen Sie dafür eine Bewilligung der Jugendhilfe, weil Sie weder nahe verwandt noch mit der
Erziehung betraut sind. Sie dürfen das Kind erst nach Rechtskraft der Bewilligung übernehmen, außer sein Wohl verlangt etwas
anderes. Dann müssen Sie den Antrag binnen drei Tagen nachholen. -/
theorem frage_stmk_bewilligung :
    AustrianLawLean.StKJHG.Pflege.bewilligungNoetig ⟨2026, 3, 1⟩ ⟨⟨2018, 1, 10⟩, .ja, false, false, false⟩ = .ja ∧
    AustrianLawLean.StKJHG.Pflege.bewilligungNoetig ⟨2026, 3, 1⟩ ⟨⟨2018, 1, 10⟩, .ja, false, false, true⟩ = .nein ∧
    AustrianLawLean.StKJHG.Pflege.uebernahmeZulaessig ⟨2026, 3, 1⟩ false .nein = .nein ∧
    AustrianLawLean.StKJHG.Pflege.uebernahmeZulaessig ⟨2026, 3, 1⟩ false .ja = .ja ∧
    AustrianLawLean.StKJHG.Pflege.antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 5⟩ = .ja ∧
    AustrianLawLean.StKJHG.Pflege.antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 6⟩ = .nein := by
  decide +kernel

/-- **Frage:** Die Jugendhilfe in der Steiermark hat Ihnen ein Pflegekind zur Erziehung anvertraut. Sie haben den Ausstattungsbeitrag
ohne Anspruch bekommen, aber gutgläubig ausgegeben, und die Rückzahlung wäre keine große Härte. Müssen Sie ihn zurückzahlen?
**Antwort:** Ja, denn guter Glaube hilft in der Steiermark beim Ausstattungsbeitrag nicht. Er hilft nur beim Pflegekindergeld und beim
jährlichen Geld für Sonderbedarf. Bei großer Härte könnte die Behörde davon absehen. -/
theorem frage_stmk_erstausstattung :
    AustrianLawLean.StKJHG.Pflege.rueckerstattung ⟨2026, 3, 1⟩ .erstausstattung .nein true = some .pflicht ∧
    AustrianLawLean.StKJHG.Pflege.rueckerstattung ⟨2026, 3, 1⟩ .pflegekindergeld .nein true = some .nachsichtMoeglich ∧
    AustrianLawLean.StKJHG.Pflege.rueckerstattung ⟨2026, 3, 1⟩ .sonderbedarfspauschale .nein true = some .nachsichtMoeglich ∧
    AustrianLawLean.StKJHG.Pflege.rueckerstattung ⟨2026, 3, 1⟩ .erstausstattung .ja true = some .nachsichtMoeglich := by
  decide +kernel

/-- **Frage:** Sie sind 15 und wurden in der Steiermark von der Jugendhilfe betreut. Dürfen Sie selbst Auskunft über Ihr Leben
verlangen?
**Antwort:** Offen, denn die Behörde muss im Einzelfall prüfen, ob die Auskunft für Sie zumutbar ist und ob Interessen Ihrer Eltern
oder anderer überwiegen. Ab 14 wird vermutet, dass Sie genug verstehen. Spricht beides für Sie, muss die Behörde in der Steiermark
Auskunft geben. -/
theorem frage_stmk_auskunft_15 :
    AustrianLawLean.StKJHG.Auskunft.auskunftKind ⟨2026, 3, 1⟩ ⟨⟨2011, 1, 10⟩, .nein, .nein, .offen, .nein⟩ = .offen ∧
    AustrianLawLean.StKJHG.Auskunft.auskunftKind ⟨2026, 3, 1⟩ ⟨⟨2011, 1, 10⟩, .nein, .nein, .ja, .nein⟩ = .ja := by
  decide +kernel

/-- **Frage:** Die Jugendhilfe in der Steiermark hat Sie betreut, und die Betreuung endete 2020. Muss die Behörde Ihre Unterlagen
2035 noch aufheben?
**Antwort:** Ja, in der Steiermark sind die Unterlagen ab dem Ende der Leistung 30 Jahre aufzubewahren. -/
theorem frage_stmk_akte :
    AustrianLawLean.StKJHG.Auskunft.aufzubewahren ⟨2020, 6, 30⟩ ⟨2035, 1, 1⟩ false = .ja ∧
    AustrianLawLean.StKJHG.Auskunft.aufzubewahren ⟨2020, 6, 30⟩ ⟨2050, 6, 30⟩ false = .ja ∧
    AustrianLawLean.StKJHG.Auskunft.aufzubewahren ⟨2020, 6, 30⟩ ⟨2050, 7, 1⟩ false = .nein := by
  decide +kernel

/-- **Frage:** Sie nehmen in der Steiermark ohne Bewilligung ein fremdes Kind unter 14 für längere Zeit in Pflege. Droht Ihnen eine
Geldstrafe?
**Antwort:** Ja, in der Steiermark droht eine Geldstrafe bis 750 Euro, weil Sie dafür eine Bewilligung brauchen. Das gilt nicht,
wenn die Tat vor Gericht gehört oder nach anderen Vorschriften strenger bestraft wird. Verlangt das Wohl des Kindes die sofortige
Übernahme, ist es offen. -/
theorem frage_stmk_pflege_strafe :
    AustrianLawLean.StKJHG.Strafen.strafe ⟨2026, 3, 1⟩ .ohnePflegebewilligung 0 .nein .nein
      = some (.verwaltungsuebertretung ⟨75000, 0⟩) ∧
    AustrianLawLean.StKJHG.Strafen.strafe ⟨2026, 3, 1⟩ .ohnePflegebewilligung 0 .ja .nein = some .keine ∧
    AustrianLawLean.StKJHG.Strafen.strafe ⟨2026, 3, 1⟩ .ohnePflegebewilligung 0 .nein .ja = some .keine ∧
    AustrianLawLean.StKJHG.Strafen.aufnahmeOhneBewilligung ⟨⟨2018, 1, 10⟩, .ja, false, false, false⟩ ⟨2026, 3, 2⟩ false .nein
      = .ja ∧
    AustrianLawLean.StKJHG.Strafen.aufnahmeOhneBewilligung ⟨⟨2018, 1, 10⟩, .ja, false, false, false⟩ ⟨2026, 3, 2⟩ false .ja
      = .offen := by decide +kernel

/-- **Frage:** Das Gericht hat Ihnen in Tirol die Obsorge in Pflege und Erziehung für ein Pflegekind übertragen. Brauchen Sie
trotzdem eine Pflegebewilligung?
**Antwort:** Nein, in Tirol ersetzt diese Entscheidung des Gerichts die Bewilligung. -/
theorem frage_tirol_obsorge :
    AustrianLawLean.TKJHG.Pflege.bewilligungNoetig ⟨2026, 3, 1⟩ ⟨⟨2018, 1, 10⟩, .ja, false, false, false, true⟩ = .nein := by
  decide +kernel

/-- **Frage:** Sie wollen in Tirol zum ersten Mal ein Pflegekind aufnehmen, das nicht mit Ihnen verwandt ist. Sie haben nur einen
Vorbereitungskurs mit 40 Unterrichtsstunden und keine andere anerkannte Ausbildung. Reicht das?
**Antwort:** Nein, in Tirol muss die vorbereitende Ausbildung mindestens 60 Unterrichtsstunden umfassen. -/
theorem frage_tirol_kurs : AustrianLawLean.TKJHG.Pflege.ausbildungsUmfang ⟨2026, 3, 1⟩ 40 = .nein := by decide +kernel

/-- **Frage:** Ihre Wohngruppe für Jugendliche in Tirol wurde seit März 2023 nicht mehr betrieben. Gilt Ihre Bewilligung im April
2025 noch?
**Antwort:** Nein, in Tirol erlischt sie, wenn die Einrichtung länger als zwei Jahre nicht betrieben wurde. -/
theorem frage_tirol_leerstand :
    AustrianLawLean.TKJHG.Einrichtungen.erloschen ⟨2025, 4, 1⟩ ⟨2023, 3, 1⟩ = some true := by decide +kernel

/-- **Frage:** Sie sind 40 und hatten als Kind in Tirol Hilfe zur Erziehung. Bekommen Sie Einsicht in Ihre Akte?
**Antwort:** Offen, weil in Tirol Teile der Akte ausgenommen sind, wenn die Einsicht die Aufgaben der Behörde, den Zweck des
Verfahrens oder berechtigte Interessen anderer beeinträchtigen würde. Gibt es solche Teile nicht, muss die Behörde Ihnen Einsicht
geben. -/
theorem frage_tirol_akte :
    AustrianLawLean.TKJHG.Auskunft.akteneinsicht ⟨2026, 3, 1⟩ ⟨⟨1986, 1, 10⟩, true, .nein, .nein, .offen⟩ = .offen ∧
    AustrianLawLean.TKJHG.Auskunft.akteneinsicht ⟨2026, 3, 1⟩ ⟨⟨1986, 1, 10⟩, true, .nein, .nein, .nein⟩ = .ja := by
  decide +kernel

/-- **Frage:** Sie versuchen in Tirol, ein Kind unter 14 ohne die nötige Bewilligung in Pflege zu nehmen. Ist schon der Versuch
strafbar?
**Antwort:** Ja, in Tirol ist auch der Versuch strafbar. Wir gehen davon aus, dass dann eine Geldstrafe bis 1 500 Euro droht wie für
die vollendete Tat; das steht nicht ausdrücklich im Gesetz. Gehört die Tat vor Gericht, gibt es diese Strafe nicht. -/
theorem frage_tirol_pflege_versuch :
    AustrianLawLean.TKJHG.Strafen.strafe ⟨2026, 3, 1⟩ .ohnePflegebewilligung .nein
      = some (.verwaltungsuebertretung 150000) ∧
    AustrianLawLean.TKJHG.Strafen.strafe ⟨2026, 3, 1⟩ .ohnePflegebewilligung .ja = some .keine := by decide +kernel

/-- **Frage:** Sie sind adoptiert, 16 Jahre alt und wollen in der Steiermark etwas über Ihre leiblichen Eltern erfahren. Bekommen Sie
Auskunft?
**Antwort:** Offen, weil das Gesetz nicht deutlich sagt, ob Sie dafür besonders wichtige Gründe brauchen. Verlangen dürfen Sie die
Auskunft in der Steiermark ab 14 selbst, und mit solchen Gründen bekommen Sie sie. Auf anderem Weg können Sie bekannte Tatsachen
über Ihre Familie auch ohne solche Gründe verlangen. Dafür muss die Auskunft Ihnen zumutbar sein, und Interessen anderer dürfen
nicht überwiegen. -/
theorem frage_stmk_leibliche_eltern :
    AustrianLawLean.StKJHG.Auskunft.auskunftLeiblicheEltern ⟨2026, 3, 1⟩ ⟨2010, 1, 10⟩ .adoptivkind .nein = .offen ∧
    AustrianLawLean.StKJHG.Auskunft.auskunftLeiblicheEltern ⟨2026, 3, 1⟩ ⟨2010, 1, 10⟩ .adoptivkind .ja = .ja ∧
    AustrianLawLean.StKJHG.Auskunft.auskunftKind ⟨2026, 3, 1⟩ ⟨⟨2010, 1, 10⟩, .nein, .nein, .ja, .nein⟩ = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.PflegeverhaeltnisseStmkTirol
