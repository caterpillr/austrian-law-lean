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
/-- **Frage:** Unser Campingplatz in Niederösterreich hat 21 Standplätze. Müssen wir zwei Duschen, drei Waschbecken und drei Klosette einrichten?
    **Antwort:** Ja, zwei Duschen, denn eine Dusche je angefangene 20 Standplätze genügt bei 21 Standplätzen nicht mehr. Je drei Waschbecken und Klosette, denn je angefangene 8 Standplätze ergibt bei 21 Standplätzen drei. **Annahme:** „je angefangene“ heißt Aufrunden (Lesart). -/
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
/-- **Frage:** Unsere Errichtungsbewilligung in Kärnten ist rechtskräftig, und die Behörde hat beide möglichen Verlängerungen bewilligt. Bis wann müssen wir die Fertigstellung des Campingplatzes anzeigen, damit die Bewilligung nicht unwirksam wird?
    **Antwort:** Binnen sechs Jahren ab Rechtskraft: zwei Jahre ohne Verlängerung, dazu zweimal zwei Jahre (§ 10 Abs 1 und 2 K-CPG). Eine dritte Verlängerung sieht das Gesetz nicht vor. Wird die Fertigstellung rechtzeitig angezeigt, wird die Bewilligung nach § 10 nicht unwirksam. Unabhängig davon ist die Fertigstellung unverzüglich anzuzeigen (§ 11 Abs 2); wer damit bis knapp vor Ablauf der sechs Jahre wartet, behält die Bewilligung, kann aber eine Verwaltungsübertretung begehen (§ 15 Abs 1 lit d). **Annahme:** Die Jahre sind ganze Jahre (Lesart), und die Verlängerungen sind bewilligt (ob ein Versagungsgrund eingetreten ist, prüft das Modell nicht). -/
theorem frage_kaernten_dauer :
    wirksamkeitsdauerJahre 2 = some 6 ∧ wirksamkeitsdauerJahre 3 = none := by
  decide

/-! ## Salzburg -/

open SbgCampG.Begriff in
/-- **Frage:** Ein Bauer in Salzburg stellt fünf Mobilheime auf einer Wiese auf, die für zwölf Gäste ausgerichtet ist und die er an 14 Tagen im Kalenderjahr vermietet. Ist das ein Campingplatz im Sinne des Gesetzes?
    **Antwort:** Ja, wenn die Wiese im Rahmen des Tourismus bereitgestellt wird (erster Satz von § 2 Z 2 S.CampG, im Modell vorausgesetzt): Die Bereitstellung dauert länger als eine Woche und ist auf mindestens zehn Gäste ausgerichtet; die sechs Stellplätze sind bei Mobilheimen schon ab dem ersten Stellplatz mit Mobilheim erfüllt (§ 2 Z 2 zweiter Satz). **Annahme:** Stichtag 26. Dezember 2026 (die Mobilheim-Regel gilt seit 1. August 2026); die Gästezahl ist die, auf die der Platz ausgerichtet ist; die fünf Objekte sind Mobilheime im Sinn des § 2 Z 6 (keine Wohnwagen), jedes auf einem eigenen Stellplatz. Ob die Mobilheim-Erleichterung auch die Gästezahl erfasst, ist eine Lesart, die diese Frage nicht berührt (siehe `SbgCampG.Begriff`). -/
theorem frage_salzburg_begriff :
    mengenErfuellt ⟨2026, 12, 26⟩ ⟨14, 12, 0, 5⟩ = some true := by
  decide

open SbgCampG.Stellplatz in
/-- **Frage:** Auf unserem Platz in Salzburg mit 100 Stellplätzen sind 30 Mobilheime aufgestellt. Dürfen wir ein weiteres Mobilheim aufstellen?
    **Antwort:** Nein, 30 von 100 sind die Obergrenze von 30 Prozent (§ 7c Abs 1 S.CampG), ein weiteres wäre 31 Prozent. -/
theorem frage_salzburg_mobil :
    mobilheimAnteilGenuegt 30 100 = true ∧ mobilheimAnteilGenuegt 31 100 = false := by
  decide

open SbgCampG.Stellplatz in
/-- **Frage:** Wir wollen 2027 auf unserem Salzburger Campingplatz ein neues Mobilheim aufstellen. Es überdeckt mit Zubehör 58 m² des Stellplatzes und hat einen Keller. Ist das erlaubt?
    **Antwort:** Nein, ein Mobilheim darf nicht unterkellert werden (§ 7c Abs 2 dritter Satz S.CampG). Die Fläche von 58 m² liegt dagegen unter der Grenze von 60 m² (§ 7c Abs 3). **Annahme:** Das Mobilheim ist freistehend und eingeschossig; es ist neu, die Übergangsfristen des § 16 Abs 7 und 8 für Bestehendes betreffen es nicht. -/
theorem frage_salzburg_keller :
    bauartGenuegt ⟨true, true, true, false⟩ = false ∧ mobilheimFlaecheGenuegt 58 = true := by
  decide

end AustrianLawLean.Fragen.Campingplatz
