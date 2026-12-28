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

/-- **Darf ich in Tirol mit 15 schon den Lehrgang für Schilehrer-Anwärter machen?** Ja, wenn die Schulpflicht beendet ist und die körperliche
    Eignung vorliegt (§ 17 Abs 4 Tiroler Schischulgesetz); zur Prüfung erst ab 16 (§ 18 Abs 1). -/
theorem mit_15_zum_lehrgang :
    Lehrgaenge.zulassung .schilehrerAnwaerter Lehrgaenge.muster ⟨2026, 12, 1⟩ = .ja ∧
    Lehrkraefte.zugelassen .schilehrerAnwaerter ⟨⟨2011, 3, 12⟩, true, false, .wochen 0⟩ ⟨2026, 12, 1⟩ = .nein := by decide

/-- **Ich bin Landesschilehrerin und will den Diplomlehrgang im Snowboard machen. Reicht meine Prüfung?** Nein: dafür braucht es die
    Snowboardlehrerprüfung (§ 21 Abs 4 Tiroler Schischulgesetz). -/
theorem diplom_snowboard_mit_landesschilehrer :
    Lehrgaenge.zulassung (.diplomschilehrer .snowboard)
      { Lehrgaenge.muster with landesschilehrerpruefung := true, eignungspruefung := true } ⟨2026, 12, 1⟩ = .nein := by decide

/-- **Darf ein Diplomschilehrer mit vier Monaten Praxis schon Anwärterprüfungen abnehmen?** Nein: nötig sind mindestens sechs Monate
    Tätigkeit als Lehrkraft (§ 34 Abs 3 Tiroler Schischulgesetz). -/
theorem pruefer_braucht_sechs_monate :
    Kommission.befugt .schilehrerAnwaerter { Kommission.muster with diplomAlpin := true, monate := 4 } = .nein :=
  Kommission.unter_sechs_monaten_nie _ _ (by decide)

/-- **Darf in Tirol jemand mit Snowboard-Diplom bei der alpinen Schilehrer-Anwärterprüfung prüfen?** Offen: § 34 Abs 3 lit a
    Tiroler Schischulgesetz nennt die Diplomschilehrerprüfung ohne
    Bereich, lit c spricht die Snowboard-Prüfung gesondert an. -/
theorem snowboarddiplom_prueft_alpin :
    Kommission.befugt .schilehrerAnwaerter { Kommission.muster with diplomSnowboard := true } = .offen := by decide

/-- **Meine Schilehrerprüfung stammt aus einem anderen Land. Wird sie in Tirol anerkannt?** Ja, soweit sie gleichwertig ist: Die
    Bezirksverwaltungsbehörde hat sie auf Antrag ganz oder teilweise mit Bescheid anzuerkennen (§ 37 Abs 4 Tiroler Schischulgesetz); im
    Beispiel ist sie ganz gleichwertig. -/
theorem pruefung_aus_anderem_land :
    Anerkennung.anerkennung .pruefung .sonstigeSchiOderSport false true .ganz ⟨2026, 12, 1⟩ = .bescheidGanz := by decide

/-- **Kann in Tirol eine gewerbliche Prüfung die Unternehmerprüfung für Schischulen ersetzen?** Ja, soweit sie gleichwertig ist (§ 37 Abs 5
    Tiroler Schischulgesetz); im Beispiel
    teilweise. -/
theorem gewerbliche_pruefung_fuer_unternehmer :
    Anerkennung.anerkennung .unternehmer .anderePruefung false true .teilweise ⟨2026, 12, 1⟩ = .bescheidTeilweise := by decide

/-- **Ich darf nur selbst unterrichten, habe Lehrkräfte angezeigt, und die Behörde antwortet nicht. Darf ich sie nach vier Wochen
    einsetzen?** Ja, wenn die Anzeige vollständig belegt war (§ 6 Abs 1c Tiroler Schischulgesetz); Beispiel: vollständige Anzeige am 2. März 2026, Einsatz ab 31. März 2026. -/
theorem schweigen_der_behoerde :
    Gebiete.lehrkraefteErlaubt Fristende.kalender2026 ⟨2026, 3, 2⟩ .keine ⟨2026, 3, 31⟩ = .ja := by decide

/-- **Darf eine Tiroler Schischule Kinderbetreuungspersonen auch auf geführten Touren im freien Schiraum einsetzen?** Nein: § 7 Abs 2 Tiroler
    Schischulgesetz nennt sie nur für
    den Unterricht, und § 10 Abs 1 nur zum Unterweisen von Kindern bis zum 7. Lebensjahr auf Pisten und Loipen. -/
theorem betreuer_auf_tour :
    Gebiete.darfHeranziehen .kinderbetreuungsperson .fuehrenFreierSchiraum ⟨2026, 12, 1⟩ = .nein := by decide

end AustrianLawLean.Fragen.SchischuleAusbildung
