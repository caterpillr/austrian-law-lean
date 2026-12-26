import AustrianLawLean.WRG.Planungsorgan55
import AustrianLawLean.WRG.Regionalprogramm55g
import AustrianLawLean.WRG.Eingriffe56

/-!
# Fragen: Wasserplanung und Hochwasserkarten

Beispielfragen an die Module zu den §§ 55 bis 59i des Wasserrechtsgesetzes 1959. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WasserPlanungUndHochwasserkarten

open AustrianLawLean.WRG.Eingriffe56 in
/-- **Frage:** Mein Grundstück ist auf der Karte im Wasserinformationssystem nicht als Überflutungsgebiet eingezeichnet, wird aber schon beim 20-jährlichen Hochwasser überflutet. Darf ich
    mich für die Bewilligungspflicht nach § 38 auf die Karte verlassen? **Antwort:** Nein. Die Darstellung im Wasserinformationssystem begründet weder Pflichten noch Rechte (§ 59 Abs 4 WRG). Für
    § 38 zählt, ob der Ort beim 30-jährlichen Hochwasser überflutet wird. Beim 20-jährlichen ist das der Fall. -/
theorem frage_karte_verlassen (eingezeichnet : Bool) : abflussgebiet38 eingezeichnet 20 = true := by
  cases eingezeichnet <;> decide

open AustrianLawLean.WRG.Planungsorgan55 in
/-- **Frage:** Ich habe bei der Wasserrechtsbehörde eine Bewilligung beantragt, das Vorhaben aber erst danach beim wasserwirtschaftlichen Planungsorgan angezeigt. Habe ich die Anzeigepflicht erfüllt?
    **Antwort:** Nein. Die Anzeige muss schon vor der Befassung der Behörde erfolgen (§ 55 Abs 4 WRG). Welche Folge das Versäumnis hat, sagt das Gesetz nicht. -/
theorem frage_anzeige_nach_antrag :
    anzeige true (some ⟨2026, 3, 20⟩) (some ⟨2026, 3, 2⟩) = .versaeumtFolgeNichtGeregelt := by
  decide

open AustrianLawLean.WRG.Eingriffe56 in
/-- **Frage:** Ich will einen Pumpversuch machen. Weder öffentliche Interessen noch fremde Rechte sind in Gefahr. Brauche ich eine Bewilligung nach § 56? **Antwort:** Nein. § 56 Abs 1 WRG
    verlangt die Bewilligung nur, wenn eine Beeinträchtigung öffentlicher Interessen oder eine Verletzung bestehender Rechte zu befürchten ist. Andere Vorschriften prüft diese Antwort nicht. -/
theorem frage_pumpversuch : bewilligung56 .ja .nein .nein = .nichtNoetig := by
  decide

open AustrianLawLean.WRG.Regionalprogramm55g in
/-- **Frage:** Mein Vorhaben widerspricht einem wasserwirtschaftlichen Regionalprogramm. Ist eine Bewilligung damit ausgeschlossen? **Antwort:** Nein. Sie ist aber nur zulässig, wenn das
    öffentliche Interesse an Ihrer Maßnahme das Interesse an der Einhaltung des Programms überwiegt (§ 55g Abs 3 WRG). Überwiegt es und liegen auch die übrigen Voraussetzungen vor, steht § 55g
    nicht entgegen. -/
theorem frage_gegen_regionalprogramm :
    bewilligung55g ⟨2026, 3, 1⟩ .nein .ja .ja .ja = some .keinHindernisNach55g ∧ bewilligung55g ⟨2026, 3, 1⟩ .nein .ja .nein .ja = some .unzulaessig := by
  decide

/-- **Frage:** Ich bringe 170 Kilogramm Stickstoff je Hektar aus Wirtschaftsdünger aus und dazu 6 Kilogramm Handelsdünger auf Flächen ohne Gründeckung. Bin ich damit ohne Bewilligung auf der
    sicheren Seite, wenn die 170 Kilogramm auch nach § 32 voll anzurechnen sind? **Antwort:** Nein. Die Höchstmenge des § 55p Abs 1 WRG betrifft nur Wirtschaftsdünger. Nach § 32 Abs 2 lit f WRG wird er zum Handelsdünger
    dazugezählt. Ohne Gründeckung ist bei mehr als 175 Kilogramm eine Bewilligung nötig. Sie kommen auf 176. -/
theorem frage_170_plus_handelsduenger :
    AustrianLawLean.WRG.Anlagen.duengerErgebnis .ohneGruendeckung 6 170 = .bewilligungspflichtigLitF := by
  decide

end AustrianLawLean.Fragen.WasserPlanungUndHochwasserkarten
