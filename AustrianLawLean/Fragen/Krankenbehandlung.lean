import AustrianLawLean.ASVG.Krankenbehandlung133
import AustrianLawLean.ASVG.Leistungen116
import AustrianLawLean.ASVG.Leistungszustaendigkeit126
import AustrianLawLean.ASVG.Schutzfrist122
import AustrianLawLean.ASVG.Vorsorge132
import AustrianLawLean.ASVG.Wartezeit124

/-!
# Fragen: Krankenbehandlung und Schutzfrist

Beispielfragen an die Module zu §§ 116 bis 135 ASVG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Krankenbehandlung

/-! ## Nach dem Ende der Versicherung -/

open ASVG.Schutzfrist122 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ihr Dienstverhältnis in Österreich endet am 31. März 2026 nach zwei Jahren, Sie sind seither ohne Arbeit und werden am
    28. April krank. Sind Sie noch krankenversichert?
    **Antwort:** Ja, wenn Sie nach dem Ende sofort erwerbslos waren, nicht anders versichert sind und in Österreich bleiben. Der Schutz
    gilt für Krankheiten, die binnen sechs Wochen nach dem Ende eintreten, hier bis 12. Mai 2026 (§ 122 Abs 2 Z 2 ASVG). Ab dem 13. Mai
    besteht dieser Schutz nicht mehr. -/
theorem frage_asvg_vier_wochen_nach_kuendigung :
    let a : Ausscheiden := ⟨true, 365, 365, ja, ⟨2026, 3, 31⟩, none, 0, 0⟩
    gedecktZ2 a ja ⟨2026, 4, 28⟩ = ja ∧ gedecktZ2 a ja ⟨2026, 5, 13⟩ = nein ∧ entfaellt .abs2z2 .keine false = false := by
  decide +kernel

open ASVG.Krankenbehandlung133 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Sie sind in Österreich noch während der Versicherung krank geworden. Zahlt die Kasse die Behandlung auch lange nach dem
    Ende der Versicherung?
    **Antwort:** Ja, solange es derselbe Versicherungsfall ist und die Krankheit behandelt werden muss, ohne zeitliche Grenze
    (§ 134 Abs 2 ASVG). Eine neue Krankheit, die erst nach dem Ende eintritt und noch gedeckt ist, wird höchstens 26 Wochen lang
    behandelt (§ 134 Abs 3 ASVG). -/
theorem frage_asvg_dauer_nach_ende :
    wirdGewaehrt .selberVersicherungsfall ja ⟨2026, 3, 31⟩ none ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ = ja ∧
    wirdGewaehrt .neuNachEnde ja ⟨2026, 3, 31⟩ none ⟨2026, 4, 20⟩ ⟨2027, 3, 1⟩ = nein := by
  decide +kernel

open ASVG.Schutzfrist122 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Sie waren beim Antritt Ihrer neuen Stelle in Österreich schon krank. Zahlt die Kasse die Behandlung?
    **Antwort:** Ja, wenn Sie bei der neuen Stelle krankenversichert sind, also nicht nur geringfügig arbeiten. Dann zahlt die Kasse
    auch für eine Krankheit, die bei Beginn schon bestanden hat (§ 122 Abs 1 ASVG). Für andere Leistungen sagt dieser Satz nichts. -/
theorem frage_asvg_vorerkrankung :
    gedecktKrankheit ⟨2026, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2026, 1, 5⟩ ja = ja := by
  decide +kernel

/-! ## Selbstversicherung, mehrere Versicherungen, Ausland -/

open ASVG.Wartezeit124 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Sie versichern sich in Österreich ab 1. Juli 2026 selbst bei der Krankenkasse und waren davor nicht versichert.
    Bekommen Sie sofort Leistungen?
    **Antwort:** Nicht unbedingt. In der Regel gilt eine Wartezeit von drei Monaten, die die Satzung auf sechs Monate verlängern kann;
    manche Selbstversicherte, etwa Studierende mit dem niedrigen Beitrag, haben keine (§ 124 Abs 1 ASVG). Sie entfällt auch, wenn Sie
    vorher lange genug versichert waren, etwa sechs Wochen unmittelbar davor (§ 124 Abs 2 ASVG). -/
theorem frage_asvg_selbstversicherung_wartezeit :
    wartezeitErfuellt 3 ⟨2026, 7, 2⟩ [] = some nein ∧ wartezeitEntfaellt ⟨2026, 7, 1⟩ 0 false [] = false ∧
    wartezeitEntfaellt ⟨2026, 7, 1⟩ 0 false [⟨AustrianLawLean.Grundlagen.Datum.toTag ⟨2026, 5, 1⟩, AustrianLawLean.Grundlagen.Datum.toTag ⟨2026, 6, 30⟩, .krankenversicherung⟩] = true := by
  decide +kernel

open ASVG.Leistungszustaendigkeit126 in
/-- **Frage:** Sie haben in Österreich zwei versicherte Jobs bei zwei Kassen. Bekommen Sie Arztkosten doppelt ersetzt?
    **Antwort:** Nein. Sachleistungen und Kostenerstattung gibt es für denselben Versicherungsfall nur einmal, von der Kasse, die Sie
    zuerst in Anspruch nehmen (§ 128 ASVG). Geldleistungen wie das Krankengeld gebühren dagegen aus jeder Versicherung. -/
theorem frage_asvg_zwei_kassen (a b : Nat) :
    sachleistungVon [a, b] = some a ∧ barleistung [a, b] = a + b := by
  simp [sachleistungVon, barleistung]

open ASVG.Leistungszustaendigkeit126 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Sie sind für Ihren österreichischen Arbeitgeber in den USA und werden dort krank. Zahlt Ihre Kasse direkt?
    **Antwort:** Nicht unbedingt. Sind Sie pflichtversichert und im dienstlichen Auftrag dort, bekommen Sie die Leistungen zunächst vom
    Arbeitgeber, der den Fall binnen einem Monat der Kasse melden muss; die Kasse kann aber auch selbst leisten (§ 130 ASVG). Sie
    ersetzt dem Arbeitgeber die Kosten nur bis zu Höchstsätzen. In der EU, im EWR, in der Schweiz und in Abkommensstaaten gelten andere
    Regeln. -/
theorem frage_asvg_dienstreise_usa :
    dienstgeberLeistet .sonstiger true true = ja ∧ dienstgeberLeistet .euEwrSchweiz true true = offen ∧
    hoechstsatzJeTag 2026 .aerztlicheHilfe .nein = some 1155 := by
  decide

/-! ## Behandlung -/

open ASVG.Krankenbehandlung133 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Zahlt Ihnen die österreichische Krankenkasse eine Schönheitsoperation?
    **Antwort:** Nicht unbedingt. Sie ist Krankenbehandlung, wenn sie einen anatomischen oder funktionellen Krankheitszustand beseitigt
    (§ 133 Abs 3 ASVG). Sonst ist höchstens eine freiwillige Leistung möglich, wenn sie der vollen Arbeitsfähigkeit förderlich oder aus
    Berufsgründen notwendig ist. -/
theorem frage_asvg_schoenheitsoperation :
    kosmetik ja nein nein = .krankenbehandlung ∧ kosmetik nein ja nein = .freiwillig ∧ kosmetik nein nein nein = .keine := by
  decide

open ASVG.Krankenbehandlung133 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Zählt in Österreich Physiotherapie oder Psychotherapie ohne ärztliche Verschreibung als Kassenleistung?
    **Antwort:** Physiotherapie nein, sie braucht eine ärztliche Verschreibung. Psychotherapie ja, wenn vor der zweiten Stunde im
    selben Abrechnungszeitraum eine ärztliche Untersuchung stattgefunden hat (§ 135 Abs 1 ASVG). Beides gilt nur bei dazu
    berechtigten Behandelnden. -/
theorem frage_asvg_physio_psychotherapie :
    gleichgestellt .physiotherapie ⟨true, false, false, 1, false⟩ ⟨2026, 3, 2⟩ = some nein ∧
    gleichgestellt .psychotherapie ⟨true, false, false, 2, false⟩ ⟨2026, 3, 2⟩ = some nein ∧
    gleichgestellt .psychotherapie ⟨true, false, false, 2, true⟩ ⟨2026, 3, 2⟩ = some ja := by
  decide

open ASVG.Vorsorge132 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Bekommen Sie in Österreich eine Vorsorgeuntersuchung, obwohl Sie nicht versichert sind?
    **Antwort:** Ja, wenn Sie in Österreich wohnen oder sich gewöhnlich hier aufhalten und weder aus einer Versicherung noch von einer
    Krankenfürsorge Anspruch darauf haben (§ 132b Abs 6 ASVG). Das gilt nicht, wenn für Ihre Krankenversicherung ein anderer Staat
    zuständig ist. Die Untersuchung steht einmal im Jahr zu. -/
theorem frage_asvg_vorsorge_ohne_versicherung :
    vorsorge false ja nein nein nein = ja ∧ vorsorge false ja nein nein ja = nein := by
  decide

open ASVG.Krankenbehandlung133 ASVG.Leistungen116 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Sie spenden in Österreich unentgeltlich eine Niere. Zahlt die Kasse, obwohl Sie gesund sind?
    **Antwort:** Ja, wenn Sie versichert oder als Angehörige anspruchsberechtigt sind. Die Spende ohne Gewinnabsicht gilt wie eine
    Krankheit, ab der ersten ärztlichen Maßnahme vor der Entnahme (§ 120a ASVG). Die Nachkontrolle gehört dazu. -/
theorem frage_asvg_nierenspende :
    spendeGleichKrankheit true ja = ja ∧ spendeUmfasst ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ .nachkontrolleOTPG = true := by
  decide

end AustrianLawLean.Fragen.Krankenbehandlung
