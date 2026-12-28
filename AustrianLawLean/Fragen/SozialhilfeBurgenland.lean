import AustrianLawLean.BgldSHG.Anspruch
import AustrianLawLean.BgldSHG.Leistungen
import AustrianLawLean.BgldSHG.Verfahren

/-!
# Fragen: Sozialhilfe im Burgenland (Bgld. SHG 2024)

Beispielfragen zu `AustrianLawLean.BgldSHG.Anspruch`, `AustrianLawLean.BgldSHG.Leistungen` und `AustrianLawLean.BgldSHG.Verfahren`. Die
Antworten gelten für Fälle ab dem 1. Oktober 2024; Annahmen und Lesarten stehen in den Köpfen der Module, Beträge wie der Höchstsatz sind
Eingaben. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SozialhilfeBurgenland

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BgldSHG

/-- **Frage:** Sie sitzen im Burgenland eine unbedingte Freiheitsstrafe von genau sechs Monaten wegen einer Vorsatztat ab. Bekommen Sie
    in dieser Zeit Sozialhilfe des Landes?
    **Antwort:** Nein. § 6 schließt schon bei mindestens sechs Monaten aus, für die Zeit in der Anstalt. -/
theorem frage_sechs_monate_haft :
    Anspruch.persoenlichBerechtigt { Anspruch.musterPerson with strafhaftMonate := 6 } ⟨2026, 3, 1⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Sie leben seit fünf Jahren dauerhaft niedergelassen in Österreich und wohnen im Burgenland. Erfüllen Sie die persönlichen
    Voraussetzungen?
    **Antwort:** Ja, wenn Niederlassung und Aufenthalt durchgehend und rechtmäßig waren und kein Ausschluss greift. -/
theorem frage_fuenf_jahre_niedergelassen :
    Anspruch.persoenlichBerechtigt Anspruch.musterDrittstaat ⟨2026, 3, 1⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Im Burgenland stirbt ein Mensch ohne Vermögen, und niemand muss oder will die Bestattung zahlen. Übernimmt die Sozialhilfe
    eine einfache Bestattung für 4 000 Euro?
    **Antwort:** Ja, darauf besteht ein Anspruch. Wer als Angehöriger selbst zahlen muss, bekommt diesen Teil nicht ersetzt. -/
theorem frage_bestattung :
    Anspruch.bestattungUebernahmeCent ⟨2026, 3, 1⟩ 400000 0 0 0 = some 400000 ∧ Anspruch.rechtsanspruch .bestattung = true := by
  decide

/-- **Frage:** Sie pflegen im Burgenland Ihre Mutter mit Pflegegeldstufe 3 und wollen sich anstellen lassen. Muss Ihre Mutter einen Teil
    des Pflegegeldes abgeben?
    **Antwort:** Ja, in Stufe 3 sind es 90 Prozent, in Stufe 4 und 5 sind es 80, in Stufe 6 und 7 sind es 60 Prozent. Das Gesetz
    verlangt daneben einen Beitrag aus dem Einkommen; den rechnet das Modell nicht. -/
theorem frage_selbstbehalt :
    Leistungen.selbstbehaltProzent 3 = some 90 ∧ Leistungen.selbstbehaltProzent 5 = some 80 ∧
    Leistungen.selbstbehaltProzent 7 = some 60 := by decide

/-- **Frage:** Bekommt eine Person mit Pflegegeldstufe 4 im Pflegeheim die Notwendigkeit ohne Gutachten anerkannt?
    **Antwort:** Ja, ab Stufe 4 wird die Notwendigkeit angenommen. Unter Stufe 4 braucht es ein Gutachten. -/
theorem frage_stufe_vier :
    Leistungen.notwendigkeitAngenommen (some 4) = true ∧ Leistungen.gutachtenFuerNotwendigkeit (some 3) = true := by decide

/-- **Frage:** Sie fahren als Bezieher der Hilfe zum Lebensunterhalt zehn Tage auf Urlaub ins Ausland. Ruht die Hilfe?
    **Antwort:** Ja, wenn die Reise nicht nachweislich für Gesundheit oder Arbeit nötig ist. Ab welchem Tag das Ruhen beginnt, sagt das
    Gesetz nicht. Zweckgebundene Leistungen wie die Miete laufen bis zu 90 Tage weiter, und Angehörige dürfen nicht darunter leiden. -/
theorem frage_urlaub_zehn_tage :
    Verfahren.ruhtAusland 10 .nein = .ja ∧ Verfahren.ruhtAusland 7 .nein = .nein := by decide

/-- **Frage:** Sie haben im Burgenland gegen einen Bescheid, der Ihnen Sozialhilfe zuerkennt, Beschwerde erhoben. Gilt der Bescheid
    trotzdem sofort?
    **Antwort:** Ja. Diese Beschwerde hat keine aufschiebende Wirkung, außer das Gericht hebt den Ausschluss auf. Für die Beschwerde
    haben Sie vier Wochen ab der Zustellung. -/
theorem frage_beschwerde :
    Verfahren.aufschiebendeWirkung true false = some false ∧
    Verfahren.beschwerdeRechtzeitig ⟨2026, 3, 6⟩ ⟨2026, 4, 7⟩ = .ja ∧ Verfahren.beschwerdeRechtzeitig ⟨2026, 3, 6⟩ ⟨2026, 4, 8⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.SozialhilfeBurgenland
