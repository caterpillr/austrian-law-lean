import AustrianLawLean.TSchischG.Lehrgaenge
import AustrianLawLean.TSchischG.Kommission
import AustrianLawLean.TSchischG.Anerkennung
import AustrianLawLean.TSchischG.Gebiete

/-!
# Fragen zur Schilehrerausbildung und zum Betrieb einer Schischule in Tirol

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchischuleAusbildung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TSchischG

/-- **Dürfen Sie in Tirol mit 15 schon den Lehrgang für Schilehrer-Anwärter machen?** Ja, wenn Sie die Schulpflicht beendet haben und
    körperlich geeignet sind (§ 17 Abs 4 Tiroler Schischulgesetz). Zur Prüfung dürfen Sie erst ab 16 (§ 18 Abs 1). -/
theorem mit_15_zum_lehrgang :
    Lehrgaenge.zulassung .schilehrerAnwaerter Lehrgaenge.muster ⟨2026, 12, 1⟩ = .ja ∧
    Lehrkraefte.zugelassen .schilehrerAnwaerter ⟨⟨2011, 3, 12⟩, true, false, .wochen 0⟩ ⟨2026, 12, 1⟩ = .nein := by decide

/-- **Reicht Ihre Landesschilehrerprüfung in Tirol für den Diplomlehrgang im Snowboard?** Nein. Dafür brauchen Sie die
    Snowboardlehrerprüfung (§ 21 Abs 4 Tiroler Schischulgesetz). -/
theorem diplom_snowboard_mit_landesschilehrer :
    Lehrgaenge.zulassung (.diplomschilehrer .snowboard)
      { Lehrgaenge.muster with landesschilehrerpruefung := true, eignungspruefung := true } ⟨2026, 12, 1⟩ = .nein := by decide

/-- **Dürfen Sie in Tirol als Diplomschilehrerin oder Diplomschilehrer mit vier Monaten Praxis schon Anwärterprüfungen
    abnehmen?** Nein. Nötig sind mindestens sechs Monate passende Tätigkeit als Lehrkraft (§ 34 Abs 3 Tiroler Schischulgesetz). -/
theorem pruefer_braucht_sechs_monate :
    Kommission.befugt .schilehrerAnwaerter { Kommission.muster with diplomAlpin := true, monate := 4 } = .nein :=
  Kommission.unter_sechs_monaten_nie _ _ (by decide)

/-- **Dürfen Sie in Tirol mit einem Snowboard-Diplom die alpine Schilehrer-Anwärterprüfung abnehmen?** Das ist offen. Das Gesetz
    nennt für diese Prüfung die Diplomschilehrerprüfung ohne Bereich, für die Snowboard-Prüfungen aber das Diplom im Bereich Snowboard
    (§ 34 Abs 3 Tiroler Schischulgesetz). -/
theorem snowboarddiplom_prueft_alpin :
    Kommission.befugt .schilehrerAnwaerter { Kommission.muster with diplomSnowboard := true } = .offen := by decide

/-- **Wird Ihre Schilehrerprüfung aus einem anderen Land in Tirol anerkannt?** Ja, soweit sie gleichwertig ist. Die
    Bezirksverwaltungsbehörde hat sie dann auf Ihren Antrag ganz oder teilweise mit Bescheid anzuerkennen (§ 37 Abs 4 Tiroler
    Schischulgesetz). -/
theorem pruefung_aus_anderem_land :
    Anerkennung.anerkennung .pruefung .sonstigeSchiOderSport false true .ganz ⟨2026, 12, 1⟩ = .bescheidGanz := by decide

/-- **Kann Ihre gewerbliche Prüfung in Tirol die Unternehmerprüfung für Schischulen ersetzen?** Ja, soweit sie gleichwertig ist. Sie
    bekommen dann auf Antrag einen Bescheid über die ganze oder teilweise Anerkennung (§ 37 Abs 5 Tiroler Schischulgesetz). -/
theorem gewerbliche_pruefung_fuer_unternehmer :
    Anerkennung.anerkennung .unternehmer .anderePruefung false true .teilweise ⟨2026, 12, 1⟩ = .bescheidTeilweise := by decide

/-- **Dürfen Sie in Tirol angezeigte Lehrkräfte einsetzen, wenn die Behörde vier Wochen lang nicht antwortet?** Ja, wenn Sie nur
    selbst unterrichten dürfen und die Anzeige vollständig belegt war (§ 6 Abs 1c Tiroler Schischulgesetz). Bei einer vollständigen
    Anzeige am 2. März 2026 geht das ab 31. März 2026. -/
theorem schweigen_der_behoerde :
    Gebiete.lehrkraefteErlaubt Fristende.kalender2026 ⟨2026, 3, 2⟩ .keine ⟨2026, 3, 31⟩ = .ja := by decide

/-- **Dürfen Sie in Tirol Kinderbetreuungspersonen auch auf geführten Touren im freien Schiraum einsetzen?** Nein. Sie dürfen nur
    für den Unterricht eingesetzt werden, und zwar zum Unterweisen von Kindern bis zum 7. Lebensjahr auf Pisten und Loipen (§§ 7
    Abs 2, 10 Abs 1 Tiroler Schischulgesetz). -/
theorem betreuer_auf_tour :
    Gebiete.darfHeranziehen .kinderbetreuungsperson .fuehrenFreierSchiraum ⟨2026, 12, 1⟩ = .nein := by decide

end AustrianLawLean.Fragen.SchischuleAusbildung
