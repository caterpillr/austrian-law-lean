import AustrianLawLean.ASVG.Bedienstete460
import AustrianLawLean.ASVG.Beitragssaetze51
import AustrianLawLean.ASVG.MehrfachGeringfuegig471g

/-!
# Fragen: Mehrere geringfügige Jobs und Sicherungsbeitrag der Sozialversicherung

Beispielfragen an die Module `ASVG/MehrfachGeringfuegig471g.lean` (§§ 471g bis 471m ASVG) und
`ASVG/Bedienstete460.lean` (§ 460c ASVG). Annahme: Wer nach §§ 471f ff versichert ist, ist ‚Vollversicherter‘ im Sinn des § 53a Abs 3 (VwGH 2000/08/0185:
vollversicherungspflichtig). Die Arbeiterkammerumlage ist nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MehrfachGeringfuegigDienstordnung

open AustrianLawLean.ASVG
open AustrianLawLean.ASVG.Pflichtversicherung (grenze2026)
open AustrianLawLean.ASVG.Krankengeld (Ruhen)

/-! ## Zwei geringfügige Jobs -/

/-- **Frage:** Sie haben in Österreich 2026 einen geringfügigen Job mit 400 Euro im Monat. Am 16. März beginnt ein zweiter, ebenfalls mit 400 Euro im Monat; für März bekommen Sie daraus 200 Euro. Ab wann sind Sie kranken- und pensionsversichert, und was kostet das?
    **Antwort:** Ab dem 16. März, rückwirkend: Im März gebühren zusammen 600 Euro, mehr als die Grenze von 551,10 Euro (§§ 471f, 471h Abs 1 ASVG). Dafür zahlen Sie selbst einen Pauschalbeitrag von 14,12 %, für März 84,72 Euro (§ 53a Abs 3, § 58 Abs 2 ASVG). Weil die Versicherung rückwirkend beginnt, kann eine Nachzahlung zusammenkommen. Die freiwillige Selbstversicherung nach § 19a ist dann kein Ausweg, sie steht nur Personen offen, die nicht schon pflichtversichert sind. Bleiben beide Jobs zusammen unter der Grenze, können Sie sich so freiwillig versichern (2026: 83,49 Euro im Monat, bei Wohnsitz in Österreich und ohne eigene Pension). Wird die Grenze erstmals in einem Monat überschritten, in dem kein Job beginnt, etwa durch eine Lohnerhöhung, sagt das Gesetz den Tag nicht. -/
theorem frage_beginn_zwei_jobs :
    MehrfachGeringfuegig471g.beginn grenze2026 [MehrfachGeringfuegig471g.job 40000, MehrfachGeringfuegig471g.job 20000]
        (some ⟨2026, 3, 16⟩) = .ab ⟨2026, 3, 16⟩ ∧
    Beitragssaetze51.pauschalSatz true false = some 1412 ∧ 60000 * 1412 / 10000 = 8472 ∧
    Pflichtversicherung.selbstversicherungGeringfuegig true true true false = false ∧
    Pflichtversicherung.selbstversicherungGeringfuegig true true false false = true ∧
    Pflichtversicherung.selbstversicherungBeitrag2026 = 8349 := by
  decide

/-- **Frage:** Sie haben in Österreich zwei geringfügige Jobs über der Grenze und werden krank. Gegen einen Dienstgeber haben Sie Anspruch auf Weiterzahlung des Entgelts, gegen den anderen nicht. Ruht Ihr Krankengeld?
    **Antwort:** Das hängt vom Verhältnis zu beiden Entgelten zusammen ab. Haben Sie gegen den Dienstgeber mit 500 von 800 Euro Anspruch auf volle Weiterzahlung, ruht das ganze Krankengeld (§ 471l Abs 2 ASVG). Bei genau der Hälfte ruht es zur Hälfte. -/
theorem frage_krankengeld_zwei_jobs :
    MehrfachGeringfuegig471g.krankengeldRuhen [30000, 50000] 50000 = Ruhen.ganz := by
  decide

/-- **Frage:** Sie werden in Österreich mit Dienstleistungsschecks bezahlt und haben eine besondere Formalversicherung. Im März 2027 und im April 2027 lösen Sie keinen Scheck ein. Wie lange sind Sie noch versichert?
    **Antwort:** Bis 31. März 2027. Sie endet mit Ablauf des ersten der beiden Monate ohne eingelösten Scheck (§ 471g ASVG). Der Wortlaut lässt auch eine spätere Lesart zu. -/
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
