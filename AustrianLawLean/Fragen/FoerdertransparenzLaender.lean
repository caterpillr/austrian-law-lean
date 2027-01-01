import AustrianLawLean.TirFTG.Fristen
import AustrianLawLean.StmkFTG.Fristen

/-!
# Fragen: Förderungen und ihre Transparenz in Tirol und der Steiermark

Beispielfragen an die Module `TirFTG/Fristen.lean` (Tiroler Fördertransparenzgesetz, § 3, § 12, § 13, § 15) und
`StmkFTG/Fristen.lean` (Steiermärkisches Förderungstransparenzgesetz – StFTG 2025, §§ 12, 13, 15, 17). Wo der Text schweigt, ist die
Antwort offen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FoerdertransparenzLaender

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Das Land Tirol oder die Steiermark hat Ihnen am 2. März 2026 eine Förderung der Hoheitsverwaltung ausbezahlt. Wird sie an die Transparenzdatenbank gemeldet, und bis wann?
    **Antwort:** Ja, die leistende Stelle meldet unverzüglich, nur wenn das unzumutbar ist, binnen 14 Tagen, also bis zum 16. März 2026 (§ 13 Abs 1 Tiroler Fördertransparenzgesetz, § 12 Abs 1 StFTG 2025). Nicht gemeldet werden Entschädigungen und Förderungen, deren Daten schon nach § 23 Abs 1 Z 3 Transparenzdatenbankgesetz 2012 übermittelt werden. Nicht als Förderung gelten außerdem etwa Sachleistungen, Sozialversicherungsleistungen und Gesellschafterzuschüsse (§ 5 Abs 6 in Tirol, § 2 Abs 2 in der Steiermark). Bei Förderungen für länger als ein Kalenderjahr darf in Tirol der Jahresbetrag noch binnen eines Monats nach dem Jahr gemeldet werden (§ 13 Abs 2). -/
theorem frage_ftg_meldung_tirol_steiermark :
    AustrianLawLean.TirFTG.Fristen.mitteilungRechtzeitigTirol .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .nein .nein .nein .ja .nein = some .ja ∧
      AustrianLawLean.StmkFTG.Fristen.mitteilungRechtzeitigStmk .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .nein .ja = some .ja := by
  decide +kernel

/-- **Frage:** Sie haben als Privatperson 2026 eine Förderung zugesagt und am 2. März 2026 vom Land Tirol ausbezahlt bekommen. Wird Ihr Name auf der Internetseite des Landes veröffentlicht?
    **Antwort:** Ja, mit Wohnsitzgemeinde, Art, Gegenstand und Höhe der Förderung (§ 3 Abs 1 und 2 Tiroler Fördertransparenzgesetz). Nicht veröffentlicht wird, wenn das besondere Daten wie Gesundheitsdaten offenlegt, Ihr berufliches Fortkommen behindern kann oder auf ein geringes Einkommen oder Ihre persönliche Integrität schließen lässt (§ 3 Abs 3). Auch Datenschutz und Geheimhaltungspflichten können entgegenstehen (§ 1 Abs 2). Die Angaben sind zwei Jahre abrufbar und werden nach weiteren fünf Jahren gelöscht (§ 3 Abs 4). -/
theorem frage_ftg_name_tirol :
    AustrianLawLean.TirFTG.Fristen.veroeffentlichungPflicht ⟨2026, 3, 2⟩ .nein .nein .nein = .ja ∧
      AustrianLawLean.TirFTG.Fristen.veroeffentlichungPflicht ⟨2026, 3, 2⟩ .nein .ja .nein = .nein := by
  decide +kernel

/-- **Frage:** Die Förderung, die Sie 2026 in der Steiermark erhalten haben, hängt mit Gesundheitsdaten zusammen. Wird Ihr Name im Förderungsbericht des Landes für 2026 genannt?
    **Antwort:** Nein. Bei Förderungen mit Bezug zu Gesundheitsdaten stehen im Bericht nur die Summe je Förderungsprogramm und die Zahl der Förderungsfälle (§ 13 Abs 4 Z 1 StFTG 2025). -/
theorem frage_ftg_gesundheit_steiermark :
    AustrianLawLean.StmkFTG.Fristen.namensnennungImBericht 2026 .nein
      (AustrianLawLean.StmkFTG.Fristen.berichtsausnahme .ja .nein .nein .nein .nein) = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.FoerdertransparenzLaender
