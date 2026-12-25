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

/-- **Frage:** Ich will in der Steiermark das 8-jährige Kind einer Freundin für längere Zeit bei mir aufziehen. Brauche ich dafür
eine Bewilligung?
**Antwort:** Ja, wenn die Pflege nicht nur vorübergehend ist, nicht im Rahmen der vollen Erziehung erfolgt und Sie weder mit
Pflege und Erziehung betraut noch ein naher Angehöriger sind (§ 3 Z 6, § 35 Abs 1 StKJHG). Die Großmutter etwa braucht keine. Die Bewilligung gibt der Kinder- und Jugendhilfeträger; vor ihrer Rechtskraft dürfen Sie das Kind nur übernehmen, wenn
sein Wohl es erfordert, und dann müssen Sie den Antrag binnen drei Tagen nachholen, falls er noch nicht gestellt ist (Abs 5). -/
theorem frage_stmk_bewilligung :
    AustrianLawLean.StKJHG.Pflege.bewilligungNoetig ⟨2026, 3, 1⟩ ⟨⟨2018, 1, 10⟩, .ja, false, false, false⟩ = .ja ∧
    AustrianLawLean.StKJHG.Pflege.bewilligungNoetig ⟨2026, 3, 1⟩ ⟨⟨2018, 1, 10⟩, .ja, false, false, true⟩ = .nein ∧
    AustrianLawLean.StKJHG.Pflege.uebernahmeZulaessig ⟨2026, 3, 1⟩ false .nein = .nein ∧
    AustrianLawLean.StKJHG.Pflege.uebernahmeZulaessig ⟨2026, 3, 1⟩ false .ja = .ja ∧
    AustrianLawLean.StKJHG.Pflege.antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 5⟩ = .ja ∧
    AustrianLawLean.StKJHG.Pflege.antragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 6⟩ = .nein := by
  decide +kernel

/-- **Frage:** Ich habe in der Steiermark ein Pflegekind aus dem Rahmen der vollen Erziehung und den Ausstattungsbeitrag ohne
Anspruch bekommen, aber in gutem Glauben verbraucht. Muss ich ihn zurückzahlen?
**Antwort:** Ja, wenn die Rückzahlung keine erhebliche Härte wäre: Der gutgläubige Verbrauch steht nur beim Pflegekindergeld und
bei der Sonderbedarfspauschale (§ 34 Abs 4 StKJHG), nicht bei der Erstausstattungspauschale. -/
theorem frage_stmk_erstausstattung :
    AustrianLawLean.StKJHG.Pflege.rueckerstattung ⟨2026, 3, 1⟩ .erstausstattung .nein true = some .pflicht := by decide +kernel

/-- **Frage:** Ich bin 15 und wurde in der Steiermark von der Jugendhilfe betreut. Darf ich selbst Auskunft über mein Leben
verlangen?
**Antwort:** Offen. Ab 14 wird Ihre Einsichts- und Urteilsfähigkeit vermutet; ob die Kenntnis zumutbar ist und ob überwiegende
Interessen der Eltern oder anderer entgegenstehen, entscheidet sich im Einzelfall (§ 12 Abs 1 und 2 StKJHG). Stehen beide Punkte
für Sie fest, ist die Auskunft zu geben; bis zur Volljährigkeit zählt die Zumutbarkeit, danach nicht mehr. -/
theorem frage_stmk_auskunft_15 :
    AustrianLawLean.StKJHG.Auskunft.auskunftKind ⟨2026, 3, 1⟩ ⟨⟨2011, 1, 10⟩, .nein, .nein, .offen, .nein⟩ = .offen ∧
    AustrianLawLean.StKJHG.Auskunft.auskunftKind ⟨2026, 3, 1⟩ ⟨⟨2011, 1, 10⟩, .nein, .nein, .ja, .nein⟩ = .ja := by
  decide +kernel

/-- **Frage:** Muss die Behörde in der Steiermark die Akte über meine Betreuung, die 2020 endete, 2035 noch aufheben?
**Antwort:** Ja. Die Dokumentation ist ab Ende der Leistung 30 Jahre aufzubewahren (§ 10 Abs 6 StKJHG). -/
theorem frage_stmk_akte : AustrianLawLean.StKJHG.Auskunft.aufzubewahren ⟨2020, 6, 30⟩ ⟨2035, 1, 1⟩ false = .ja := by
  decide +kernel

/-- **Frage:** Ich nehme in der Steiermark ohne Bewilligung ein Kind unter 14 in Pflege. Droht mir eine Geldstrafe?
**Antwort:** Ja, wenn das Kind ein Pflegekind ist (bei nahen Angehörigen ohne volle Erziehung nicht, § 3 Z 6) und nicht das
Kindeswohl die sofortige Übernahme erfordert: dann droht eine Geldstrafe bis 750 Euro (§ 48 Abs 1 Z 7, Abs 2 Z 1 StKJHG), außer
die Tat ist ein Gerichtsdelikt oder anderswo strenger bedroht (Abs 4). -/
theorem frage_stmk_strafe :
    AustrianLawLean.StKJHG.Strafen.strafe ⟨2026, 3, 1⟩ .ohnePflegebewilligung 0 .nein .nein
      = some (.verwaltungsuebertretung ⟨75000, 0⟩) ∧
    AustrianLawLean.StKJHG.Strafen.aufnahmeOhneBewilligung ⟨⟨2018, 1, 10⟩, .ja, false, false, false⟩ ⟨2026, 3, 2⟩ false .nein
      = .ja ∧
    AustrianLawLean.StKJHG.Strafen.aufnahmeOhneBewilligung ⟨⟨2018, 1, 10⟩, .ja, false, false, true⟩ ⟨2026, 3, 2⟩ false .nein
      = .nein ∧
    AustrianLawLean.StKJHG.Strafen.aufnahmeOhneBewilligung ⟨⟨2018, 1, 10⟩, .ja, false, false, false⟩ ⟨2026, 3, 2⟩ false .ja
      = .offen := by decide +kernel

/-- **Frage:** Das Gericht hat mir in Tirol die Obsorge in Pflege und Erziehung für ein Pflegekind übertragen. Brauche ich
trotzdem eine Pflegebewilligung?
**Antwort:** Nein (§ 31 Abs 1 Satz 2 TKJHG). -/
theorem frage_tirol_obsorge :
    AustrianLawLean.TKJHG.Pflege.bewilligungNoetig ⟨2026, 3, 1⟩ ⟨⟨2018, 1, 10⟩, .ja, false, false, false, true⟩ = .nein := by decide +kernel

/-- **Frage:** Reicht in Tirol ein Vorbereitungskurs mit 40 Unterrichtsstunden, bevor ich ein Pflegekind aufnehme?
**Antwort:** Nein. Wenn Sie erstmals ein Pflegekind aufnehmen und keine als gleichwertig anerkannte Ausbildung haben (§ 29 Abs 3): Die vorbereitende
Ausbildung muss mindestens 60 Unterrichtsstunden umfassen (§ 29 Abs 2 TKJHG). Nahen
Angehörigen kann die Bezirksverwaltungsbehörde bei privaten Pflegeverhältnissen die Ausbildung erlassen (§ 31 Abs 2). -/
theorem frage_tirol_kurs : AustrianLawLean.TKJHG.Pflege.ausbildungsUmfang ⟨2026, 3, 1⟩ 40 = .nein := by decide +kernel

/-- **Frage:** Meine Wohngruppe für Jugendliche in Tirol stand seit März 2023 leer. Gilt die Bewilligung im April 2025 noch?
**Antwort:** Nein, wenn leer heißt, dass die Einrichtung seither nicht betrieben wurde. Sie erlischt, wenn die Einrichtung länger als zwei Jahre nicht mehr betrieben wurde (§ 22 Abs 12 TKJHG). -/
theorem frage_tirol_leerstand :
    AustrianLawLean.TKJHG.Einrichtungen.erloschen ⟨2025, 4, 1⟩ ⟨2023, 3, 1⟩ = some true := by decide +kernel

/-- **Frage:** Ich bin 40 und hatte als Kind in Tirol Erziehungshilfe. Bekomme ich Einsicht in meine Akte?
**Antwort:** Offen. Akteneinsicht ist zu gewähren, ausgenommen Teile, deren Einsicht die Aufgaben der Behörde, den Zweck des
Verfahrens oder berechtigte Interessen Dritter beeinträchtigen würde (§ 14 Abs 3 TKJHG). Ob die Akte noch vorhanden ist, hängt an
der Aufbewahrung: Bei voller Erziehung 50 Jahre, bei bloßer Unterstützung der Erziehung 10 Jahre ab dem 18. Geburtstag (§ 17
Abs 5). -/
theorem frage_tirol_akte :
    AustrianLawLean.TKJHG.Auskunft.akteneinsicht ⟨2026, 3, 1⟩ ⟨⟨1986, 1, 10⟩, true, .nein, .nein, .offen⟩ = .offen ∧
    AustrianLawLean.TKJHG.Auskunft.akteneinsicht ⟨2026, 3, 1⟩ ⟨⟨1986, 1, 10⟩, true, .nein, .nein, .nein⟩ = .ja := by
  decide +kernel

/-- **Frage:** Ist in Tirol schon der Versuch strafbar, ein Kind unter 14 ohne die nötige Bewilligung in Pflege zu nehmen?
**Antwort:** Ja. § 48 Abs 2 TKJHG erklärt den Versuch für strafbar. Das setzt Vorsatz voraus, wer freiwillig aufgibt, wird nicht
bestraft (§ 8 VStG), und die Tat darf kein Gerichtsdelikt sein. Dafür gilt nach der Lesart des Moduls dieselbe Geldstrafe bis
1 500 Euro wie für die vollendete Tat; Vorsatz und Aufgeben prüft das Modell nicht. -/
theorem frage_tirol_versuch :
    AustrianLawLean.TKJHG.Strafen.strafe ⟨2026, 3, 1⟩ .ohnePflegebewilligung .nein
      = some (.verwaltungsuebertretung 150000) := by decide +kernel

/-- **Frage:** Ich bin adoptiert, 16 und möchte in der Steiermark etwas über meine leiblichen Eltern erfahren. Bekomme ich
Auskunft?
**Antwort:** Offen. Ab 14 steht Ihnen das Auskunftsrecht selbst zu (§ 36 Abs 6 StKJHG). Ob Sie dafür besonders wichtige Gründe
brauchen, sagt der Text nicht ausdrücklich; mit solchen Gründen ist die Auskunft zu geben. Unabhängig davon können Sie bekannte
Tatsachen Ihres Privat- und Familienlebens nach § 12 verlangen, ohne besondere Gründe: Dort zählen Zumutbarkeit und
überwiegende Interessen anderer. -/
theorem frage_stmk_leibliche_eltern :
    AustrianLawLean.StKJHG.Auskunft.auskunftLeiblicheEltern ⟨2026, 3, 1⟩ ⟨2010, 1, 10⟩ .adoptivkind .nein = .offen ∧
    AustrianLawLean.StKJHG.Auskunft.auskunftLeiblicheEltern ⟨2026, 3, 1⟩ ⟨2010, 1, 10⟩ .adoptivkind .ja = .ja ∧
    AustrianLawLean.StKJHG.Auskunft.auskunftKind ⟨2026, 3, 1⟩ ⟨⟨2010, 1, 10⟩, .nein, .nein, .ja, .nein⟩ = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.PflegeverhaeltnisseStmkTirol
