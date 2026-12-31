import AustrianLawLean.OOePflichtschulorgG.Tagesbetreuung

/-!
# Fragen: Ganztagsschule in Oberösterreich

Beispielfragen an `OOePflichtschulorgG.Tagesbetreuung` (§§ 3a und 37 Oö. Pflichtschulorganisationsgesetz 1992). Die Antworten
gelten ab dem 1. September 2011. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GanztagsschuleOOe

open AustrianLawLean.OOePflichtschulorgG.Tagesbetreuung

/-- **Frage:** Ihr Kind geht in Oberösterreich in eine öffentliche Pflichtschule, und für die Nachmittagsbetreuung sind 14
    Kinder angemeldet. Muss die Schule ganztägig werden?
    **Antwort:** Nein, im Regelfall nicht, denn der Schulerhalter (meist die Gemeinde) muss die Bewilligung erst ab 15 Kindern beantragen. Käme die
    Betreuung sonst nicht zustande, auch nicht schulartenübergreifend, genügen 12, wenn kein anderes Angebot in der Region den Bedarf
    deckt und Räume da sind (§ 37 Abs 1 Oö. Pflichtschulorganisationsgesetz). Ist die Schule schon als ganztägige Schule
    bewilligt, darf sie mit 10 bis 14 Kindern ganztägig geführt werden und muss es im genannten Ausnahmefall ab 12, jeweils
    wenn das Personal da ist (§ 3a Abs 4 und 5). Fragen Sie beim Schulerhalter nach der Bewilligung und melden Sie Ihr Kind
    an. -/
theorem frage_ganztaegig_eltern :
    antragPflicht ⟨2026, 9, 1⟩ 14 false false true = some false ∧
    antragPflicht ⟨2026, 9, 1⟩ 14 true false true = some true ∧
    antragPflicht ⟨2026, 9, 1⟩ 14 true true true = some false ∧
    antragPflicht ⟨2026, 9, 1⟩ 14 true false false = some false ∧
    abs5Befugt ⟨2026, 9, 1⟩ true 14 false true = some true ∧
    abs5Befugt ⟨2026, 9, 1⟩ true 14 false false = some false ∧
    pflichtBeginn ⟨2026, 9, 1⟩ true 14 true true = some true := by
  decide

end AustrianLawLean.Fragen.GanztagsschuleOOe
