import AustrianLawLean.MMHmG.Berechtigung
import AustrianLawLean.MMHmG.Ausbildung
import AustrianLawLean.MABG.Berechtigung
import AustrianLawLean.MABG.Ausbildung
import AustrianLawLean.MusThG.Berechtigung

/-!
# Fragen: Masseure, medizinische Assistenz und Musiktherapie

Beispielfragen an die Module zu § 8 und §§ 17 f Medizinischer Masseur- und Heilmasseurgesetz, §§ 14, 20 f Medizinische
Assistenzberufe-Gesetz und §§ 12 und 16a Musiktherapiegesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module); sie sind
keine Auskunft über den Einzelfall. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Sanitaetsberufe

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Masseur und Heilmasseur -/

open AustrianLawLean.MMHmG.Ausbildung in
/-- **Frage:** Kann jemand mit 16 Jahren die Ausbildung zum medizinischen Masseur beginnen (geboren am 15. März 2010, Aufnahme am
15. März 2026)?
    **Antwort:** Nein, verlangt sind mindestens 17 Jahre (§ 18 Abs 1 Z 1 MMHmG). -/
theorem frage_masseur_mindestalter :
    aufnahmeVoraussetzungenW { musterAufnahme with geburt := ⟨2010, 3, 15⟩, stichtag := ⟨2026, 3, 15⟩ } = nein := by decide

open AustrianLawLean.MMHmG.Ausbildung in
/-- **Frage:** Muss die am 12. Jänner 2027 begonnene Masseurausbildung am Samstag, dem 12. Jänner 2030, abgeschlossen sein, oder
genügt der folgende Montag?
    **Antwort:** Offen. Bis zum 12. ist die Frist gewahrt, ab dem 15. nicht mehr; ob sie sich vom Samstag auf den Montag
    verschiebt, sagt § 17 Abs 3 MMHmG nicht. -/
theorem frage_masseur_dreijahre :
    abschlussRechtzeitigW ⟨2027, 1, 12⟩ ⟨2030, 1, 12⟩ = ja ∧ abschlussRechtzeitigW ⟨2027, 1, 12⟩ ⟨2030, 1, 14⟩ = offen ∧
      abschlussRechtzeitigW ⟨2027, 1, 12⟩ ⟨2030, 1, 15⟩ = nein := by decide

open AustrianLawLean.MMHmG.Berechtigung in
/-- **Frage:** Ist man als medizinischer Masseur schon wegen einer nicht getilgten Freiheitsstrafe für eine Vorsatztat nicht
vertrauenswürdig, wenn keine Wiederholung im Beruf zu befürchten ist und sonst nichts vorliegt?
    **Antwort:** Nein. § 8 Abs 5 MMHmG verlangt neben der Verurteilung die Befürchtung. -/
theorem frage_masseur_verurteilung :
    vertrauenswuerdigW { musterErfuellt with verurteiltNichtGetilgt := true } = ja := by decide

/-! ## Medizinische Assistenz -/

open AustrianLawLean.MABG.Ausbildung in
/-- **Frage:** Reichen 1 300 Stunden Ausbildung zur Laborassistenz mit 650 praktischen und 433 theoretischen Stunden?
    **Antwort:** Nein, das Drittel Theorie verlangt 434 Stunden (§ 20 Abs 3 MABG). -/
theorem frage_labor_umfang : umfangOK .labor 1300 650 433 = false := by decide

open AustrianLawLean.MABG.Ausbildung in
/-- **Frage:** Kann eine Pflegehilfe-Ausbildung mit einer Assistenzausbildung und einer Fachbereichsarbeit zur medizinischen
Fachassistenz führen?
    **Antwort:** Ja, wenn die Ausbildung insgesamt mindestens 2 500 Stunden umfasst (§ 21 Abs 1 und 2 MABG). -/
theorem frage_fachassistenz :
    fachassistenzW { musterFachassistenz with assistenzAusbildungen := 1, pflegeOderMasseur := true } = ja := by decide

open AustrianLawLean.MABG.Berechtigung in
/-- **Frage:** Darf jemand als medizinische Assistenz arbeiten, wenn eine nicht getilgte Freiheitsstrafe wegen einer Vorsatztat
vorliegt und die Wiederholung bei der Berufsausübung zu befürchten ist?
    **Antwort:** Nein, dann fehlt die Vertrauenswürdigkeit (§ 14 Abs 2 MABG). -/
theorem frage_assistenz_verurteilt : voraussetzungenW musterVerurteiltMitGefahr = nein := by decide

/-! ## Musiktherapie -/

open AustrianLawLean.MusThG.Berechtigung in
/-- **Frage:** Darf man ohne Eintragung in die Musiktherapeutenliste eigenverantwortlich als Musiktherapeutin arbeiten (nicht
bloß vorübergehend aus dem Ausland)?
    **Antwort:** Nein, die Eintragung ist nötig (§ 12 Abs 1 MusThG). -/
theorem frage_musiktherapie_eintragung : voraussetzungenW { musterErfuellt with eingetragen := false } = nein := by decide

open AustrianLawLean.MusThG.Berechtigung in
/-- **Frage:** Darf eine eingetragene Musiktherapeutin arbeiten, während ihre Berechtigung ruht?
    **Antwort:** Nein (§ 16a MusThG). -/
theorem frage_musiktherapie_ruhen : ausuebungW ⟨2026, 12, 29⟩ true false musterErfuellt = nein := by decide

end AustrianLawLean.Fragen.Sanitaetsberufe
