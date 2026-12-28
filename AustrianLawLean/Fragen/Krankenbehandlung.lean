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
/-- **Frage:** Mein Dienstverhältnis in Österreich endet am 31. März 2026, ich habe vorher zwei Jahre gearbeitet und bin seither
    ohne Arbeit. Am 28. April werde ich krank. Bin ich noch krankenversichert?
    **Antwort:** Ja, wenn Sie nach dem Ende sofort arbeitslos waren, auch nicht anders versichert sind und in Österreich bleiben. Der
    Schutz gilt für Krankheiten, die binnen sechs Wochen nach dem Ende eintreten, hier bis 12. Mai 2026 (§ 122 Abs 2 Z 2 ASVG). Ab dem
    13. Mai besteht dieser Schutz nicht mehr. -/
theorem frage_asvg_vier_wochen_nach_kuendigung :
    let a : Ausscheiden := ⟨true, 365, 365, ja, ⟨2026, 3, 31⟩, none, 0, 0⟩
    gedecktZ2 a ja ⟨2026, 4, 28⟩ = ja ∧ gedecktZ2 a ja ⟨2026, 5, 13⟩ = nein ∧ entfaellt .abs2z2 .keine false = false := by
  decide +kernel

open ASVG.Krankenbehandlung133 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich wurde in Österreich noch während der Versicherung krank und brauche auch nach dem Ende weiter Behandlung. Wie
    lange zahlt die Kasse?
    **Antwort:** Für dieselbe Krankheit ohne zeitliche Grenze (§ 134 Abs 2 ASVG). Anders ist es bei einer neuen Krankheit nach dem
    Ende: Dann höchstens 26 Wochen (§ 134 Abs 3 ASVG). Voraussetzung ist in beiden Fällen, dass die Krankheit noch behandelt werden
    muss. -/
theorem frage_asvg_dauer_nach_ende :
    wirdGewaehrt .selberVersicherungsfall ja ⟨2026, 3, 31⟩ ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ = ja ∧
    wirdGewaehrt .neuNachEnde ja ⟨2026, 3, 31⟩ ⟨2026, 4, 20⟩ ⟨2027, 3, 1⟩ = nein := by
  decide +kernel

open ASVG.Schutzfrist122 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich bin in Österreich beim Antritt meiner neuen Stelle schon krank gewesen. Zahlt die neue Kasse die Behandlung?
    **Antwort:** Ja. Die Leistungen aus der Krankheit werden auch gewährt, wenn die Krankheit bei Beginn der Versicherung schon
    bestanden hat (§ 122 Abs 1 ASVG). Für Leistungen, die nicht aus der Krankheit kommen, sagt dieser Satz nichts. -/
theorem frage_asvg_vorerkrankung :
    gedecktKrankheit ⟨2026, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2026, 1, 5⟩ ja = ja := by
  decide +kernel

/-! ## Selbstversicherung, mehrere Versicherungen, Ausland -/

open ASVG.Wartezeit124 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich habe mich in Österreich ab 1. Juli 2026 selbst krankenversichert und war davor nicht versichert. Ab wann bekomme ich
    Leistungen?
    **Antwort:** Erst nach einer Wartezeit von drei Monaten unmittelbar vor dem Versicherungsfall (§ 124 Abs 1 ASVG). Die Satzung kann
    sie auf sechs Monate verlängern. Sie entfällt, wenn Sie vorher lange genug versichert waren, etwa sechs Wochen unmittelbar davor
    (§ 124 Abs 2 ASVG). -/
theorem frage_asvg_selbstversicherung_wartezeit :
    wartezeitErfuellt 3 ⟨2026, 7, 2⟩ [] = some nein ∧ wartezeitEntfaellt ⟨2026, 7, 1⟩ 0 false [] = false ∧
    wartezeitEntfaellt ⟨2026, 7, 1⟩ 0 false [⟨AustrianLawLean.Grundlagen.Datum.toTag ⟨2026, 5, 1⟩, AustrianLawLean.Grundlagen.Datum.toTag ⟨2026, 6, 30⟩, .krankenversicherung⟩] = true := by
  decide +kernel

open ASVG.Leistungszustaendigkeit126 in
/-- **Frage:** Ich habe in Österreich zwei versicherte Jobs bei zwei Kassen. Bekomme ich Arztkosten doppelt ersetzt?
    **Antwort:** Nein. Sachleistungen und Kostenerstattung gibt es für denselben Versicherungsfall nur einmal, von der Kasse, die Sie
    zuerst in Anspruch nehmen (§ 128 ASVG). Geldleistungen wie das Krankengeld gebühren dagegen aus jeder Versicherung. -/
theorem frage_asvg_zwei_kassen (a b : Nat) :
    sachleistungVon [a, b] = some a ∧ barleistung [a, b] = a + b := by
  simp [sachleistungVon, barleistung]

open ASVG.Leistungszustaendigkeit126 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich bin für meinen österreichischen Arbeitgeber in den USA und werde dort krank. Wer zahlt?
    **Antwort:** Zunächst der Arbeitgeber, denn bei dienstlichem Aufenthalt erhalten Sie die Leistungen von ihm; er muss den Fall binnen
    einem Monat der Kasse melden (§ 130 ASVG). Die Kasse ersetzt ihm die Kosten nur bis zu Höchstsätzen. In der EU, im EWR, in der
    Schweiz und in Abkommensstaaten gelten andere Regeln. -/
theorem frage_asvg_dienstreise_usa :
    dienstgeberLeistet .sonstiger true true = ja ∧ dienstgeberLeistet .euEwrSchweiz true true = offen ∧
    hoechstsatzJeTag 2026 .aerztlicheHilfe .nein = some 1155 := by
  decide

/-! ## Behandlung -/

open ASVG.Krankenbehandlung133 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Zahlt die österreichische Krankenkasse eine Schönheitsoperation?
    **Antwort:** Nur wenn sie einen anatomischen oder funktionellen Krankheitszustand beseitigt; dann ist sie Krankenbehandlung
    (§ 133 Abs 3 ASVG). Sonst ist höchstens eine freiwillige Leistung möglich, wenn sie der vollen Arbeitsfähigkeit förderlich oder aus
    Berufsgründen notwendig ist. Ohne das zahlt sie nicht. -/
theorem frage_asvg_schoenheitsoperation :
    kosmetik ja nein nein = .krankenbehandlung ∧ kosmetik nein ja nein = .freiwillig ∧ kosmetik nein nein nein = .keine := by
  decide

open ASVG.Krankenbehandlung133 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Bekomme ich in Österreich Physiotherapie oder Psychotherapie ohne ärztliche Verschreibung als Kassenleistung?
    **Antwort:** Physiotherapie nur auf ärztliche Verschreibung. Psychotherapie braucht keine Verschreibung, aber eine ärztliche
    Untersuchung vor der zweiten Stunde im selben Abrechnungszeitraum (§ 135 Abs 1 ASVG). Ohne diese Untersuchung ist die zweite Stunde
    der ärztlichen Hilfe nicht gleichgestellt. -/
theorem frage_asvg_physio_psychotherapie :
    gleichgestellt .physiotherapie ⟨false, false, 1, false⟩ ⟨2026, 3, 2⟩ = some nein ∧
    gleichgestellt .psychotherapie ⟨false, false, 2, false⟩ ⟨2026, 3, 2⟩ = some nein ∧
    gleichgestellt .psychotherapie ⟨false, false, 2, true⟩ ⟨2026, 3, 2⟩ = some ja := by
  decide

open ASVG.Vorsorge132 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Bekomme ich in Österreich eine Vorsorgeuntersuchung, obwohl ich nicht versichert bin?
    **Antwort:** Ja, wenn Sie in Österreich wohnen oder sich gewöhnlich hier aufhalten und keinen anderen Anspruch darauf haben
    (§ 132b Abs 6 ASVG). Das gilt nicht, wenn für Ihre Krankenversicherung ein anderer Staat zuständig ist. Die Untersuchung steht einmal
    im Jahr zu. -/
theorem frage_asvg_vorsorge_ohne_versicherung :
    vorsorge false ja nein nein nein = ja ∧ vorsorge false ja nein nein ja = nein := by
  decide

open ASVG.Krankenbehandlung133 ASVG.Leistungen116 AustrianLawLean.Grundlagen.Wertung.Wertung in
/-- **Frage:** Ich spende in Österreich eine Niere an einen Verwandten. Bin ich während der Spende krankenversichert?
    **Antwort:** Die Spende ohne Gewinnabsicht gilt wie eine Krankheit, ab der ersten ärztlichen Maßnahme vor der Entnahme
    (§ 120a ASVG). Sie haben dann Anspruch wie bei einer Krankheit. Die Nachkontrolle gehört dazu. -/
theorem frage_asvg_nierenspende :
    spendeGleichKrankheit true ja = ja ∧ spendeUmfasst ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ .nachkontrolleOTPG = true := by
  decide

end AustrianLawLean.Fragen.Krankenbehandlung
