import AustrianLawLean.TAeKG.Mitgliedschaft
import AustrianLawLean.TAeKG.Wahlen
import AustrianLawLean.TAeKG.Fonds
import AustrianLawLean.TAeKG.Strafen

/-!
# Fragen: Mitgliedschaft, Vorsorge und Disziplinarstrafen der Tierärztekammer

Beispielfragen an die Module `TAeKG.Mitgliedschaft`, `TAeKG.Wahlen`, `TAeKG.Fonds` und `TAeKG.Strafen`. Die Antworten setzen die
Tatsachen so voraus, wie die Frage sie nennt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Tieraerztekammer

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.TAeKG.Mitgliedschaft in
/-- **Frage:** Sie sind Tierärztin in Österreich, stehen in der Tierärzteliste, haben Ihre Anstellung verloren und sich als
    arbeitssuchend gemeldet. Bleiben Sie Mitglied der Tierärztekammer, und müssen Sie auf Antrag keine Kammerumlage zahlen?
    **Antwort:** Ja, wenn Sie Pflichtmitglied waren, weiter in der Tierärzteliste stehen und nicht erklärt haben, den Beruf einzustellen. Dann
    bleiben Sie Pflichtmitglied und sind auf Antrag für diese Zeit von der Umlage zu befreien (§ 9 Abs 2 und § 35 Abs 2 TÄKG). -/
theorem frage_tk_arbeitssuchend :
    ordentlich { musterPerson with ausuebt := false, arbeitssuchend := true } = true ∧
    umlagebefreit ⟨2027, 1, 4⟩ { musterPerson with ausuebt := false, arbeitssuchend := true } true = some true := by
  decide +kernel

open AustrianLawLean.TAeKG.Mitgliedschaft in
/-- **Frage:** Sie sind Tierarzt in Österreich und erklären der Tierärztekammer schriftlich, dass Sie den Beruf mit 1. März 2027
    einstellen. Die Erklärung geht erst am 10. März zu. Sind Sie bis 11. März 2027 noch Mitglied?
    **Antwort:** Ja. Die Mitgliedschaft endet frühestens mit Ablauf des Tages nach dem Zugang, hier also des 11. März 2027
    (§ 9 Abs 2 TÄKG). -/
theorem frage_tk_erklaerung : letzterTag ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ = ⟨2027, 3, 11⟩ := by decide +kernel

open AustrianLawLean.TAeKG.Fonds in
/-- **Frage:** Sie sind Tierarzt in Österreich, Mitglied im Versorgungsfonds der Tierärztekammer und vorübergehend
    erwerbsunfähig, aber nur 29 Tage lang und ohne Kuraufenthalt. Bekommen Sie dafür eine Unterstützung?
    **Antwort:** Nein. Gezählt wird nur ein Zeitraum von mindestens 30 Tagen, bei einem bewilligten Kuraufenthalt 28 Tage
    (§ 53 Abs 3 TÄKG). -/
theorem frage_tk_29_tage : beruecksichtigteTage 29 0 false = 0 ∧ beruecksichtigteTage 30 0 false = 30 := by decide

open AustrianLawLean.TAeKG.Fonds in
/-- **Frage:** Sie haben in Österreich als Tierärztin 12 Monatsbeiträge in den Versorgungsfonds der Tierärztekammer gezahlt. Sie haben
    nichts nachgezahlt. Steht Ihnen dafür im Alter eine anteilige Altersunterstützung oder eine Abfindung zu?
    **Antwort:** Nein. Unter 13 Beitragsmonaten gibt es weder das eine noch das andere (§ 50 Abs 7 TÄKG). -/
theorem frage_tk_zwoelf_monate : altersleistung 53000 12 360 false = some .kein := by decide

open AustrianLawLean.TAeKG.Fonds in
/-- **Frage:** Sie sind am 1. Jänner 1964 geboren und in Österreich als Tierärztin Mitglied des Versorgungsfonds der
    Tierärztekammer. Ist für Sie schon am 1. Jänner 2025 das Alter für die Altersunterstützung erreicht?
    **Antwort:** Ja. Für Frauen, die 1964 geboren sind, gilt statt 65 Jahren das 61. Lebensjahr; ab wann gezahlt wird, hängt von
    Ihrem Antrag ab (§ 50 Abs 2 und § 45 Abs 7 TÄKG). -/
theorem frage_tk_jahrgang_1964 :
    altersanspruch ⟨2025, 1, 1⟩ true ⟨1964, 1, 1⟩ false = some true ∧
    altersanspruch ⟨2024, 12, 31⟩ true ⟨1964, 1, 1⟩ false = some false := by decide +kernel

open AustrianLawLean.TAeKG.Fonds in
/-- **Frage:** Sie sind in Österreich in einer unverschuldeten Notlage und ordentliches Mitglied der Tierärztekammer. Haben Sie Anspruch auf
    Geld aus dem Notstandsfonds?
    **Antwort:** Nein. Der Fonds kann helfen, ein Rechtsanspruch besteht aber nicht (§ 58 Abs 1 TÄKG). -/
theorem frage_tk_notstand : notstand true .ja .nein = .kannGewaehrtWerden :=
  notstand_nie_anspruch _ _ (Or.inl rfl)

open AustrianLawLean.TAeKG.Strafen in
/-- **Frage:** Sie sind Tierarzt in Österreich und haben nur eine Berufspflicht verletzt; Sie wurden weder gerichtlich verurteilt
    noch haben Sie trotz Berufsverbots gearbeitet. Kann die Disziplinarkommission Sie aus der Tierärzteliste streichen?
    **Antwort:** Nein. Die Streichung ist nur bei einem Vergehen nach § 61 Abs 2 zu verhängen, also etwa bei Arbeit trotz
    Berufsverbots oder einer schweren gerichtlichen Verurteilung (§ 64 Abs 9 TÄKG). -/
theorem frage_tk_streichung : streichungNichtAusgeschlossen false false 0 0 = false :=
  streichung_nur_abs2 _ _ _ (by decide)

open AustrianLawLean.TAeKG.Strafen in
/-- **Frage:** Sie werden in Österreich als Tierärztin im Disziplinarverfahren freigesprochen. Müssen Sie Ihren Anwalt trotzdem
    selbst bezahlen?
    **Antwort:** Ja. Die Kosten der Verteidigung trägt in allen Fällen die beschuldigte Person, die übrigen Verfahrenskosten die
    Kammer (§ 80 Abs 3 und 4 TÄKG). -/
theorem frage_tk_anwaltskosten :
    verfahrenskosten ⟨2027, 1, 4⟩ false .freispruch false = some .kammer ∧ verteidigerkosten .freispruch = .beschuldigte :=
  freispruch_verteidiger _ (by decide +kernel)

end AustrianLawLean.Fragen.Tieraerztekammer
