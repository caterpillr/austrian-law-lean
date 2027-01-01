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

/-- **Frage:** Das Land Tirol hat Ihnen am 2. März 2026 eine Förderung ausbezahlt. Muss es sie an die Transparenzdatenbank melden, und bis wann?
    **Antwort:** Ja, außer es handelt sich um eine Entschädigung oder um eine andere Ausnahme des Gesetzes. Die leistende Stelle muss unverzüglich melden; nur wenn das unzumutbar ist, reichen 14 Tage, also bis zum 16. März 2026 (§ 13 Abs 1 Tiroler Fördertransparenzgesetz). Eine Meldung am 17. März 2026 wäre verspätet. Nur bei Förderungen für länger als ein Kalenderjahr darf der Jahresbetrag noch binnen eines Monats nach dem Kalenderjahr gemeldet werden (§ 13 Abs 2). -/
example : AustrianLawLean.TirFTG.Fristen.mitteilungRechtzeitigTirol .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .nein .nein .nein .ja .nein = some .ja := by
  decide +kernel

/-- **Frage:** Sie haben vom Land Tirol am 1. Juni 2026 und am 31. Mai 2028 gleichartige Förderungen für dasselbe Vorhaben erhalten. Werden die beiden Beträge zusammengerechnet?
    **Antwort:** Ja, beide Auszahlungen liegen innerhalb von zwei Jahren. Bei einer zweiten Auszahlung am 1. Juni 2028 wäre es offen, ab dem 2. Juni 2028 nicht mehr, wenn man die zwei Jahre ab der früheren Zahlung rechnet; den Beginn nennt das Gesetz nicht (§ 3 Abs 1 lit c Tiroler Fördertransparenzgesetz). -/
example : AustrianLawLean.TirFTG.Fristen.zusammenzaehlen .ja ⟨2026, 6, 1⟩ ⟨2028, 5, 31⟩ = .ja := by
  decide +kernel
example : AustrianLawLean.TirFTG.Fristen.zusammenzaehlen .ja ⟨2026, 6, 1⟩ ⟨2028, 6, 2⟩ = .nein := by
  decide +kernel

/-- **Frage:** Die Steiermark hat Ihnen am 2. März 2026 eine Förderung der Hoheitsverwaltung gewährt. Muss das Land sie an die Transparenzdatenbank melden?
    **Antwort:** Ja, außer es handelt sich um eine Entschädigung, die Daten werden schon nach § 23 Abs 1 Z 3 Transparenzdatenbankgesetz 2012 übermittelt, oder es ist ein Gesellschafterzuschuss, eine Zahlung zur Krankenanstaltenfinanzierung oder eine Zahlung nach dem Finanz-Verfassungsgesetz (§ 2 Abs 2). Die Pflicht gilt für diese Förderungsart spätestens seit dem 28. Februar 2026 (§ 17 Abs 2 Steiermärkisches Förderungstransparenzgesetz – StFTG 2025). Die Meldung muss unverzüglich erfolgen; nur wenn das unzumutbar ist, reichen 14 Tage, also bis zum 16. März 2026 (§ 12 Abs 1). -/
example : AustrianLawLean.StmkFTG.Fristen.mitteilungRechtzeitigStmk .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .nein .ja = some .ja := by
  decide +kernel

/-- **Frage:** Ihre Förderung in der Steiermark betrifft Gesundheitsdaten. Wird Ihr Name im Förderungsbericht des Landes genannt?
    **Antwort:** Nein. Bei Förderungen, die mit Gesundheitsdaten zusammenhängen, stehen im Bericht nur die Summe je Förderungsprogramm und die Zahl der Förderungsfälle (§ 13 Abs 4 Z 1 StFTG 2025). -/
example : AustrianLawLean.StmkFTG.Fristen.namensnennungImBericht .nein
    (AustrianLawLean.StmkFTG.Fristen.berichtsausnahme .ja .nein .nein .nein .nein) = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.FoerdertransparenzLaender
