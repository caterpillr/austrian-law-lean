import AustrianLawLean.ASVG.Bedienstete460
import AustrianLawLean.ASVG.MehrfachGeringfuegig471g

/-!
# Fragen: Mehrere geringfügige Jobs und Sicherungsbeitrag der Sozialversicherung

Beispielfragen an die Module `ASVG/MehrfachGeringfuegig471g.lean` (§§ 471g bis 471m ASVG) und
`ASVG/Bedienstete460.lean` (§ 460c ASVG). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MehrfachGeringfuegigDienstordnung

open AustrianLawLean.ASVG
open AustrianLawLean.ASVG.Pflichtversicherung (grenze2026)
open AustrianLawLean.ASVG.Krankengeld (Ruhen)

/-! ## Zwei geringfügige Jobs -/

/-- **Frage:** Sie haben in Österreich 2026 zwei geringfügige Jobs mit je 300 Euro im Monat, der erste davon beginnt am 16. März neu. Ab wann sind Sie kranken- und pensionsversichert?
    **Antwort:** Ab dem 16. März, rückwirkend. Zusammen liegen Sie über der Grenze von 551,10 Euro, und der Beginn ist der Tag, an dem in diesem Monat erstmals ein geringfügiger Job aufgenommen wird (§ 471h Abs 1 ASVG). Haben beide Jobs schon vorher gelaufen, sagt das Gesetz den Tag nicht. -/
theorem frage_beginn_zwei_jobs :
    MehrfachGeringfuegig471g.beginn grenze2026 [30000, 30000] (some ⟨2026, 3, 16⟩)
      = .ab ⟨2026, 3, 16⟩ := by
  decide

/-- **Frage:** Sie haben in Österreich zwei geringfügige Jobs über der Grenze und werden krank. Ein Dienstgeber zahlt weiter, der andere nicht. Ruht Ihr Krankengeld?
    **Antwort:** Das hängt vom Verhältnis zu beiden Entgelten zusammen ab. Zahlt der Dienstgeber mit 500 von 800 Euro voll weiter, ruht das ganze Krankengeld (§ 471l Abs 2 ASVG). Bei genau der Hälfte ruht es zur Hälfte. -/
theorem frage_krankengeld_zwei_jobs :
    MehrfachGeringfuegig471g.krankengeldRuhen [30000, 50000] 50000 = Ruhen.ganz := by
  decide

/-- **Frage:** Sie werden in Österreich mit Dienstleistungsschecks bezahlt und haben eine besondere Formalversicherung. Im März 2027 und im April 2027 lösen Sie keinen Scheck ein. Wie lange sind Sie noch versichert?
    **Antwort:** Bis 31. März 2027. Sie endet mit Ablauf des ersten der beiden Monate ohne eingelösten Scheck, so lesen wir den Satz (§ 471g ASVG). -/
theorem frage_dls_formalversicherung :
    MehrfachGeringfuegig471g.dlsEnde true true ⟨2027, 3, 1⟩ = some ⟨2027, 3, 31⟩ := by
  decide

/-! ## Sicherungsbeitrag von Pensionen nach den Dienstordnungen -/

/-- **Frage:** Sie beziehen 2026 in Österreich eine Zusatzpension nach den Dienstordnungen der Sozialversicherung von 6 000 Euro im Monat. Gilt der Satz von 9 % für die ganze Pension?
    **Antwort:** Nein, jeder Teil hat seinen eigenen Satz. Mit kollektivvertraglicher Pensionseinkommensgrenze sind es 3,3 % bis 3 465 Euro, 4,5 % bis 5 544 Euro und 9 % nur darüber (§ 460c ASVG). Ohne diese Grenze liegen die Schwellen und Sätze anders, und ein Zusatzbeitrag kommt dazu. -/
theorem frage_sicherungsbeitrag_stufen :
    Bedienstete460.sicherungsbeitrag ⟨2026, 6, 1⟩ true Bedienstete460.hbgMonat2026 600000
      = some (346500 * 330 + 207900 * 450 + 45600 * 900) := by
  decide

end AustrianLawLean.Fragen.MehrfachGeringfuegigDienstordnung
