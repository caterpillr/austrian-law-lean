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
/-- **Frage:** Kann ich mit 16 Jahren die Ausbildung zum medizinischen Masseur beginnen, etwa wenn ich am 15. März 2010 geboren bin und
    am 15. März 2026 aufgenommen werden will?
    **Antwort:** Nein, Sie müssen mindestens 17 Jahre alt sein (§ 18 Abs 1 MMHmG). -/
theorem frage_masseur_mindestalter :
    aufnahmeVoraussetzungenW { musterAufnahme with geburt := ⟨2010, 3, 15⟩, stichtag := ⟨2026, 3, 15⟩ } = nein := by decide

open AustrianLawLean.MMHmG.Ausbildung in
/-- **Frage:** Meine Masseurausbildung begann am 12. Jänner 2027. Muss ich sie bis Samstag, den 12. Jänner 2030, abschließen, oder genügt
    der folgende Montag?
    **Antwort:** Das ist offen. Bis zum 12. sind Sie sicher rechtzeitig, ab dem 15. nicht mehr. Ob sich die Frist vom Samstag auf
    den Montag verschiebt, sagt § 17 Abs 3 MMHmG nicht. -/
theorem frage_masseur_dreijahre :
    abschlussRechtzeitigW ⟨2027, 1, 12⟩ ⟨2030, 1, 12⟩ = ja ∧ abschlussRechtzeitigW ⟨2027, 1, 12⟩ ⟨2030, 1, 14⟩ = offen ∧
      abschlussRechtzeitigW ⟨2027, 1, 12⟩ ⟨2030, 1, 15⟩ = nein := by decide

open AustrianLawLean.MMHmG.Berechtigung in
/-- **Frage:** Bin ich als medizinischer Masseur schon deshalb nicht vertrauenswürdig, weil ich eine nicht getilgte Freiheitsstrafe für
    eine Vorsatztat habe, aber keine Wiederholung im Beruf zu befürchten ist und sonst nichts vorliegt?
    **Antwort:** Nein. Neben der Verurteilung muss auch die Befürchtung bestehen, dass Sie im Beruf eine gleiche oder ähnliche Tat
    begehen (§ 8 Abs 5 MMHmG). -/
theorem frage_masseur_verurteilung :
    vertrauenswuerdigW { musterErfuellt with verurteiltNichtGetilgt := true } = ja := by decide

/-! ## Medizinische Assistenz -/

open AustrianLawLean.MABG.Ausbildung in
/-- **Frage:** Reichen meine 1 300 Stunden Ausbildung zur Laborassistenz mit 650 praktischen und 433 theoretischen Stunden?
    **Antwort:** Nein. Ein Drittel der Stunden muss Theorie sein, das sind bei Ihnen 434 Stunden (§ 20 Abs 3 MABG). -/
theorem frage_labor_umfang : umfangOK .labor 1300 650 433 = false := by decide

open AustrianLawLean.MABG.Ausbildung in
/-- **Frage:** Komme ich mit einer Pflegehilfe-Ausbildung, einer Assistenzausbildung und einer Fachbereichsarbeit zur medizinischen
    Fachassistenz?
    **Antwort:** Ja, wenn Ihre Ausbildungen zusammen mindestens 2 500 Stunden umfassen (§ 21 Abs 1 und 2 MABG). -/
theorem frage_fachassistenz :
    fachassistenzW { musterFachassistenz with assistenzAusbildungen := 1, pflegeOderMasseur := true } = ja := by decide

open AustrianLawLean.MABG.Berechtigung in
/-- **Frage:** Darf ich als medizinische Assistenz arbeiten, wenn ich eine nicht getilgte Freiheitsstrafe für eine Vorsatztat habe und
    zu befürchten ist, dass ich im Beruf Ähnliches tue?
    **Antwort:** Nein, dann fehlt Ihnen die Vertrauenswürdigkeit (§ 14 Abs 2 MABG). -/
theorem frage_assistenz_verurteilt : voraussetzungenW musterVerurteiltMitGefahr = nein := by decide

/-! ## Musiktherapie -/

open AustrianLawLean.MusThG.Berechtigung in
/-- **Frage:** Darf ich ohne Eintragung in die Musiktherapeutenliste eigenverantwortlich als Musiktherapeutin arbeiten, wenn ich nicht nur
    vorübergehend aus dem Ausland tätig bin?
    **Antwort:** Nein, Sie brauchen die Eintragung (§ 12 Abs 1 MusThG). -/
theorem frage_musiktherapie_eintragung : voraussetzungenW { musterErfuellt with eingetragen := false } = nein := by decide

open AustrianLawLean.MusThG.Berechtigung in
/-- **Frage:** Darf ich als eingetragene Musiktherapeutin arbeiten, während meine Berechtigung ruht?
    **Antwort:** Nein, solange sie ruht, dürfen Sie den Beruf nicht ausüben (§ 16a MusThG). -/
theorem frage_musiktherapie_ruhen : ausuebungW ⟨2026, 12, 29⟩ true false musterErfuellt = nein := by decide

end AustrianLawLean.Fragen.Sanitaetsberufe
