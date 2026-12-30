import AustrianLawLean.ASVG.PensionStichtag745
import AustrianLawLean.ASVG.Anwendungsregeln718

/-!
# Fragen: Alte Übergangsregeln, die heute noch zählen

Beispielfragen an `ASVG/PensionStichtag745.lean` und `ASVG/Anwendungsregeln718.lean` (§§ 736, 745, 747 ASVG).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PensionUebergang745

open AustrianLawLean.ASVG.PensionStichtag745
open AustrianLawLean.ASVG.Anwendungsregeln718

/-- **Frage:** Sie hatten in Österreich Ende 2021 schon 45 Jahre Beiträge aus Arbeit und gehen erst 2027 in Pension. Fällt ein Abschlag an?
    **Antwort:** Nein, wenn die 540 Monate bis 31. Dezember 2021 erreicht waren, wobei bis zu 60 Monate Kindererziehung mitzählen (§ 745 Abs 4 ASVG). Dafür gibt es keinen Frühstarterbonus. Verlangen Sie beim Pensionsversicherungsträger einen Versicherungsdatenauszug und lassen Sie die Monate bis Ende 2021 prüfen. -/
theorem frage_45_jahre_bis_2021 :
    verschonung ⟨2027, 1, 1⟩ 480 60 = .frei ∧ pensionNach .frei .korridor 24 200000 = some 200000 ∧
    bonus262a ⟨2027, 1, 1⟩ .frei 2027 540 60 true = some 0 ∧ verschonung ⟨2027, 1, 1⟩ 539 0 = .keine := by decide

/-- **Frage:** Sie waren während der Corona-Zeit in Österreich in Kurzarbeit und haben in diesen Monaten keine Schwerarbeit geleistet. Fehlen Ihnen diese Monate für die Schwerarbeitspension?
    **Antwort:** Nein, sie schaden nicht: Die Zeitspanne von 240 Kalendermonaten, in der die Schwerarbeit liegen muss, verlängert sich um diese Monate (§ 736 Abs 10 ASVG). Gebraucht werden weiter 120 Schwerarbeitsmonate und die übrigen Voraussetzungen. Legen Sie dem Pensionsversicherungsträger die Kurzarbeitsmonate offen. -/
theorem frage_kurzarbeit_schwerarbeit :
    schwerarbeitsmonate (List.replicate 30 ⟨false, true⟩ ++ List.replicate 120 ⟨false, false⟩ ++
      List.replicate 120 ⟨true, false⟩) = 120 := by decide +kernel

/-- **Frage:** Ihre Ärztin in Österreich will für die Corona-Impfung mit dem Impfstoff des Bundes Geld von Ihnen. Darf sie das?
    **Antwort:** Nein, bei Impfungen nach § 747 ASVG sind Zuzahlungen unzulässig, und die Österreichische Gesundheitskasse zahlt das Honorar. Für andere Impfstoffe sagt die Bestimmung nichts. Zahlen Sie nicht ungeprüft und fragen Sie vorher bei Ihrer Krankenkasse nach. -/
theorem frage_impfung_zuzahlung : zuzahlung747 true = .nein ∧ zuzahlung747 false = .offen := by decide

end AustrianLawLean.Fragen.PensionUebergang745
