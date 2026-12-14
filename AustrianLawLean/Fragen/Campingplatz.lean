import AustrianLawLean.NOeCPG.Errichtung
import AustrianLawLean.NOeCPG.Ausstattung
import AustrianLawLean.KtnCPG.Bewilligung
import AustrianLawLean.SbgCampG.Begriff
import AustrianLawLean.SbgCampG.Stellplatz

/-!
# Fragen: Campingplätze in Niederösterreich, Kärnten und Salzburg

Beispielfragen an die Module der Familie Campingplatz (NÖ CPG 1999, K-CPG, S.CampG). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Campingplatz

/-! ## Niederösterreich -/

open NOeCPG.Ausstattung in
/-- **Frage:** Unser Campingplatz in Niederösterreich hat 21 Standplätze. Müssen wir zwei Duschen und drei Waschbecken mit Klosett einrichten?
    **Antwort:** Ja, zwei Duschen, denn eine Dusche je angefangene 20 Standplätze genügt bei 21 Standplätzen nicht mehr. Drei Waschbecken mit Klosett, denn je angefangene 8 Standplätze ergibt bei 21 Standplätzen drei. **Annahme:** „je angefangene“ heißt Aufrunden (Lesart). -/
theorem frage_nieder_21 :
    zwanzigerGruppe 21 = 2 ∧ achterGruppe 21 = 3 := by
  decide

open NOeCPG.Errichtung in
/-- **Frage:** Wir wollen am 1. Juni mit der Errichtung eines Campingplatzes beginnen und reichen die Anzeige am 20. April ein. Ist das rechtzeitig, wenn die Errichtung mindestens sechs Wochen vorher anzuzeigen ist?
    **Antwort:** Ja, vom 20. April bis zum 1. Juni sind es 42 Tage, also genau sechs Wochen, und das reicht. **Annahme:** Eine Woche sind sieben Tage (Lesart); die Fertigstellungsanzeige und die Feststellung nach § 4 sind nicht Gegenstand dieser Frage. -/
theorem frage_nieder_anzeige :
    anzeigeRechtzeitig 42 = true := by
  decide

/-! ## Kärnten -/

open KtnCPG.Bewilligung in
/-- **Frage:** Wir möchten auf einer Wiese in Kärnten einen Platz einrichten, der für zehn Campinggäste bestimmt ist. Brauchen wir eine Bewilligung der Bezirksverwaltungsbehörde?
    **Antwort:** Nein, bei zehn Campinggästen ist die Grenze des § 1 Abs 1 K-CPG (mehr als zehn) nicht überschritten. Bei elf Gästen wäre eine Bewilligung nötig. **Annahme:** Die Zahl der Gäste ist die, für die der Platz bestimmt ist (nicht die Zahl der Zelte). -/
theorem frage_kaernten_zehn :
    bewilligungspflichtig 10 = false ∧ bewilligungspflichtig 11 = true := by
  decide

open KtnCPG.Bewilligung in
/-- **Frage:** Unsere Errichtungsbewilligung ist rechtskräftig, und die Behörde hat beide möglichen Verlängerungen bewilligt. Gilt sie danach noch?
    **Antwort:** Ja, sie gilt höchstens sechs Jahre ab Rechtskraft: zwei Jahre ohne Verlängerung, dazu zweimal zwei Jahre (§ 10 Abs 1 und 2 K-CPG). Eine dritte Verlängerung sieht das Gesetz nicht vor. **Annahme:** Die Jahre sind ganze Jahre (Lesart), und es ist kein Versagungsgrund eingetreten (§ 10 Abs 2), was das Modell als Tatsache annimmt. -/
theorem frage_kaernten_dauer :
    wirksamkeitsdauerJahre 2 = some 6 ∧ wirksamkeitsdauerJahre 3 = none := by
  decide

/-! ## Salzburg -/

open SbgCampG.Begriff in
/-- **Frage:** Ein Bauer in Salzburg stellt neun Mobilheime auf einer Wiese auf, die für neun Gäste ausgerichtet ist und die er an 14 Tagen im Kalenderjahr vermietet. Ist das ein Campingplatz im Sinne des Gesetzes?
    **Antwort:** Nein, neun Gäste sind zu wenig, denn die Bereitstellung muss auf mindestens zehn Gäste ausgerichtet sein (§ 2 Z 2 S.CampG). Die Mobilheime erleichtern nur die Stellplatz-Zahl. **Annahme:** Die Gästezahl ist die, auf die der Platz ausgerichtet ist (Lesart). -/
theorem frage_salzburg_begriff :
    istCampingplatz ⟨14, 9, 0, 9⟩ = false := by
  decide

open SbgCampG.Stellplatz in
/-- **Frage:** Auf unserem Platz in Salzburg mit 100 Stellplätzen sind 30 Mobilheime aufgestellt. Dürfen wir ein weiteres Mobilheim aufstellen?
    **Antwort:** Nein, 30 von 100 sind die Obergrenze von 30 Prozent (§ 7c Abs 1 S.CampG), ein weiteres wäre 31 Prozent. -/
theorem frage_salzburg_mobil :
    mobilheimAnteilGenuegt 30 100 = true ∧ mobilheimAnteilGenuegt 31 100 = false := by
  decide

open SbgCampG.Stellplatz in
/-- **Frage:** Unser Mobilheim ist 58 m² groß (mit Zubehör überdeckte Fläche auf dem Stellplatz) und hat einen Keller. Darf es so bleiben?
    **Antwort:** Nein, weil es unterkellert ist, ist es nach § 7c Abs 2 S.CampG nicht zulässig. Die Fläche von 58 m² liegt unter der Grenze von 60 m² (§ 7c Abs 3). **Annahme:** Das Mobilheim ist freistehend und eingeschossig. -/
theorem frage_salzburg_keller :
    mobilheimZulaessig ⟨true, true, true, false⟩ = false ∧ mobilheimFlaecheGenuegt 58 = true := by
  decide

end AustrianLawLean.Fragen.Campingplatz
