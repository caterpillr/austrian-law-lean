import AustrianLawLean.AZHG.Bereitschaft
import AustrianLawLean.AZHG.Funktionserhoehung

/-!
# Fragen: Auslandseinsatzbereitschaft, Prämien und Auslandszulage beim Bundesheer

Fragen zu den §§ 9, 14, 25, 29 und 31a des Auslandszulagen- und -hilfeleistungsgesetzes in Österreich. Die Antworten gelten im Modell (siehe
Dateikopf der Module).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AuslandseinsatzBereitschaft

open AustrianLawLean.AZHG.Bereitschaft
open AustrianLawLean.AZHG.Funktionserhoehung

/-- **Frage:** Sie haben sich beim österreichischen Bundesheer zur Auslandseinsatzbereitschaft gemeldet und lehnen einen Einsatz ab, ohne je in
    einem Einsatz gewesen zu sein. Müssen Sie die Bereitstellungsprämien zurückzahlen?
    **Antwort:** Ja. Zurückzuzahlen sind alle Prämien, die Sie seit Beginn Ihres Verpflichtungszeitraumes bekommen haben (§ 29 Abs 1 AZHG). Ob wegen besonderer Härte davon abgesehen werden kann, ist offen:
    Die dafür geltende Regel des Heeresgebührengesetzes nennt nur Übergenüsse (§ 29 Abs 3 AZHG, § 55 Abs 3 HGG 2001). -/
theorem frage_ablehnung_ohne_einsatz : rueckerstattung musterVerlauf = .betrag 600000 := by decide +kernel

/-- **Frage:** Beim österreichischen Bundesheer wurde 2024 wegen eines Dienstunfalls festgestellt, dass Sie für Auslandseinsätze nicht mehr
    geeignet sind. Müssen Sie die Bereitstellungsprämien zurückzahlen?
    **Antwort:** Nein. Wurde die mangelnde Eignung auf Grund eines Dienstunfalls festgestellt, entfällt die Rückerstattung (§ 29 Abs 4 AZHG). -/
theorem frage_dienstunfall :
    rueckerstattung { musterVerlauf with grund := .ungeeignet true false } = .nichts := by decide +kernel

/-- **Frage:** In Österreich will der Bund nach vielen Jahren Bereitstellungsprämien aus der Auslandseinsatzbereitschaft zurückhaben. Ist diese
    Forderung nach drei Jahren verjährt?
    **Antwort:** Nein. Nach der Rechtsprechung des Verwaltungsgerichtshofs gibt es für die Rückzahlung dieser Prämien keine Verjährung (§ 29 Abs 1 und § 31a Abs 2 AZHG). -/
theorem frage_praemien_verjaehrung (entrichtet geltend : AustrianLawLean.Grundlagen.Datum) :
    rueckforderungVerjaehrt .praemien entrichtet geltend .nein = some .nein := praemien_verjaehren_nicht _ _ _

/-- **Frage:** Sie haben beim österreichischen Bundesheer schriftlich gemeldet, die Auslandseinsatzbereitschaft um ein Jahr zu verlängern, und die
    vier Wochen sind ohne Antwort verstrichen. Ist Ihre Verlängerung angenommen?
    **Antwort:** Ja. Eine Meldung der Weiterverpflichtung ohne Bedingungen gilt als angenommen, wenn sie nicht binnen vier Wochen abgelehnt wird
    (§ 25 Abs 3 AZHG). -/
theorem frage_weiterverpflichtung :
    weiterverpflichtungAngenommen ⟨2024, 2, 5⟩ false none ⟨2024, 3, 5⟩ = some .ja := by decide +kernel

/-- **Frage:** Sie sind in Österreich im Auslandseinsatz und brauchen Geld vor der monatlichen Auszahlung. Können Sie einen Vorschuss auf die
    Auslandszulage verlangen?
    **Antwort:** Ja, bei berücksichtigungswürdigen Gründen oder wenn es die Verhältnisse erfordern, bis zu zwei Drittel der Zulage (§ 14 AZHG). -/
theorem frage_vorschuss :
    vorschuss ⟨2026, 12, 31⟩ 300000 200000 true .ja .nein = some .ja := by decide +kernel

/-- **Frage:** Sie vertreten in einem österreichischen Auslandseinsatz dauerhaft die Kompaniekommandantin. Bekommen Sie denselben
    Funktionszuschlag wie sie?
    **Antwort:** Nein. Für die Stellvertretung sind es vier statt sechs Werteinheiten (§ 9 Abs 1 und 7 AZHG). -/
theorem frage_stellvertretung :
    abs1WE .kompanie true = 4 ∧ abs1WE .kompanie false = 6 := by decide

end AustrianLawLean.Fragen.AuslandseinsatzBereitschaft
