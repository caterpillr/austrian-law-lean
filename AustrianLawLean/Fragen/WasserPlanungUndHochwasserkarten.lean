import AustrianLawLean.WRG.Planungsorgan55
import AustrianLawLean.WRG.Regionalprogramm55g
import AustrianLawLean.WRG.Eingriffe56
import AustrianLawLean.WRG.BautenAmWasser38

/-!
# Fragen: Wasserplanung und Hochwasserkarten

Beispielfragen an die Module zu den §§ 55 bis 59i des Wasserrechtsgesetzes 1959. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WasserPlanungUndHochwasserkarten

open AustrianLawLean.WRG.BautenAmWasser38 in
/-- **Frage:** Mein Grundstück ist auf der Karte im Wasserinformationssystem nicht als Überflutungsgebiet eingezeichnet, wird aber schon beim 20-jährlichen Hochwasser überflutet. Darf ich
    mich für eine Anlage dort auf die Karte verlassen? **Antwort:** Nein. Die Karte begründet weder Pflichten noch Rechte. Wird Ihr Grundstück beim 30-jährlichen Hochwasser überflutet,
    brauchen Anlagen dort grundsätzlich eine wasserrechtliche Bewilligung, auch wenn die Karte nichts zeigt. Auch außerhalb kann eine nötig sein, etwa durch ein Regionalprogramm oder für
    Brücken, Stege und Bauten direkt am Gewässerbett. Baurecht und Raumordnung des Landes gelten daneben. -/
theorem frage_karte_verlassen :
    bewilligung38 ⟨2026, 12, 26⟩ .andereAnlage { musterLage with imHochwasserabfluss := .ofBool (imHochwasserabflussgebiet 20) } = .bewilligungNach38 ∧
    bewilligung38 ⟨2026, 12, 26⟩ .andereAnlage { musterLage with regionalprogramm := .ja } = .bewilligungNach38 ∧
    bewilligung38 ⟨2026, 12, 26⟩ .bruecke musterLage = .bewilligungNach38 := by
  decide +kernel

open AustrianLawLean.WRG.Planungsorgan55 in
/-- **Frage:** Ich habe bei der Wasserrechtsbehörde eine Bewilligung beantragt, das Vorhaben aber erst danach beim wasserwirtschaftlichen Planungsorgan angezeigt. Habe ich die Anzeigepflicht erfüllt?
    **Antwort:** Nein. Sie müssen das Vorhaben anzeigen, bevor Sie die Behörde damit befassen. Was bei einem Versäumnis passiert, sagt das Gesetz nicht. -/
theorem frage_anzeige_nach_antrag :
    anzeige true (some ⟨2026, 3, 20⟩) (some ⟨2026, 3, 2⟩) = .versaeumtFolgeNichtGeregelt := by
  decide

open AustrianLawLean.WRG.Eingriffe56 in
/-- **Frage:** Ich will einen Pumpversuch machen. Weder öffentliche Interessen noch fremde Rechte sind in Gefahr. Brauche ich für den Versuch eine Bewilligung? **Antwort:** Nein. Eine Bewilligung für den Versuch brauchen Sie nur, wenn öffentliche Interessen beeinträchtigt oder bestehende Rechte verletzt werden könnten. Andere Vorschriften können trotzdem etwas verlangen. -/
theorem frage_pumpversuch : bewilligung56 .ja .nein .nein = .nichtNoetig := by
  decide

open AustrianLawLean.WRG.Regionalprogramm55g in
/-- **Frage:** Mein Vorhaben widerspricht einem wasserwirtschaftlichen Regionalprogramm. Ist eine Bewilligung damit ausgeschlossen? **Antwort:** Nein. Die Bewilligung ist aber nur zulässig, wenn das
    öffentliche Interesse an Ihrer Maßnahme das Interesse an der Einhaltung des Programms überwiegt. Auch alle anderen Voraussetzungen müssen erfüllt sein. -/
theorem frage_gegen_regionalprogramm :
    bewilligung55g ⟨2026, 3, 1⟩ .nein .ja .ja .ja = some .keinHindernisNach55g ∧ bewilligung55g ⟨2026, 3, 1⟩ .nein .ja .nein .ja = some .unzulaessig := by
  decide

/-- **Frage:** Ich bringe 170 Kilogramm Stickstoff je Hektar aus Wirtschaftsdünger aus und dazu 6 Kilogramm Handelsdünger auf landwirtschaftlichen Nutzflächen ohne Gründeckung. Bin ich damit ohne
    Bewilligung auf der sicheren Seite, wenn die 170 Kilogramm voll angerechnet werden? **Antwort:** Nein. Die Höchstmenge von 170 Kilogramm betrifft nur den Wirtschaftsdünger. Für die
    Bewilligungspflicht wird der Handelsdünger dazugezählt. Auf landwirtschaftlichen Nutzflächen ohne Gründeckung brauchen Sie bei mehr als 175 Kilogramm eine Bewilligung. Sie kommen auf 176. -/
theorem frage_170_plus_handelsduenger :
    AustrianLawLean.WRG.Anlagen.duengerErgebnis .ohneGruendeckung 6 170 = .bewilligungspflichtigLitF := by
  decide

end AustrianLawLean.Fragen.WasserPlanungUndHochwasserkarten
