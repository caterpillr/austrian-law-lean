import AustrianLawLean.ForstG.Deckungsschutz
import AustrianLawLean.ForstG.Rodungsanmeldung
import AustrianLawLean.ForstG.Teilung

/-!
# Fragen: Nachbarwald, Fällungen, kleine Rodung und Waldteilung

Beispielfragen zu `ForstG.Deckungsschutz`, `ForstG.Faellung`, `ForstG.Rodungsanmeldung` und `ForstG.Teilung`. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Forstnachbarn

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ForstG.Faellung AustrianLawLean.ForstG.Deckungsschutz AustrianLawLean.ForstG.Rodungsanmeldung
open AustrianLawLean.ForstG.Teilung

/-- **Frage:** Ich will in Österreich 30 Meter von meiner Grundgrenze Bäume fällen, und dahinter liegt gleich der Wald meiner Nachbarin, dem dann offenbar Windwurf droht. Darf ich das? **Antwort:** Nein, so nah an der Grenze müssen Sie solche Fällungen unterlassen, solange keine Ausnahme greift, etwa eine wegen Forstschädlingen behördlich angeordnete Fällung oder ein sehr alter Nachbarbestand bei rechtzeitiger Ankündigung (§ 14 Abs 2 und 5 ForstG). -/
theorem frage_deckungsschutz : faellungUnterlassen beispiel = some .ja := by decide +kernel

/-- **Frage:** Meine Fichten in Österreich sind 50 Jahre alt und alle gleich alt. Sind sie noch hiebsunreif? **Antwort:** Nein, für Fichten gilt seit 17. November 2023 die Grenze von 50 Jahren (ohne abweichende Grenze im Landesrecht; wie sich eine solche zur Fichtengrenze verhält, lässt das Modell offen). Andere Verbote, etwa beim Kahlschlag, und eine nötige Fällungsbewilligung bleiben (§ 80 Abs 3 und 3a ForstG). -/
theorem frage_fichte :
    altersgrenzeJahre ⟨2026, 12, 30⟩ .fichte none = some 50 ∧ hiebsunreif 50 ⟨true, 50, false⟩ = false := by decide +kernel

/-- **Frage:** Ich habe in Österreich eine Fällungsbewilligung beantragt und seit mehr als sechs Wochen nichts gehört. Darf ich fällen? **Antwort:** Ja, wenn der Antrag alle nötigen Angaben enthielt und die Behörde die Frist nicht wegen der Witterung verlängert hat; alle anderen Regeln des Forstgesetzes müssen Sie trotzdem einhalten (§ 91 ForstG). -/
theorem frage_forstnachbarn_schweigen : fiktionNach91 .ja ⟨2026, 3, 2⟩ none none ⟨2026, 4, 14⟩ = .ja := fiktion_fruehestens_tag_43.2

/-- **Frage:** Ich habe in Österreich meinen Wald samt Fällungsbewilligung verkauft. Gilt die Bewilligung für die Käuferin weiter? **Antwort:** Nein, sie erlischt beim Verkauf; anders ist es beim Erbfall oder bei einem Übergabsvertrag, solange die Bewilligung noch läuft: fünf Jahre ab Rechtskraft, wenn das Landesrecht sie nicht verkürzt (§§ 92 und 95 Abs 1 lit c ForstG). -/
theorem frage_forstnachbarn_verkauf : bewilligungGilt 5 ⟨2026, 3, 2⟩ ⟨2027, 1, 1⟩ .sonstiger = some false := bewilligung_fuenf_jahre.2.2.1

/-- **Frage:** Ich will in Österreich 800 Quadratmeter Wald für einen Stellplatz roden. Der Wald liegt nicht in der Kampfzone. Brauche ich dafür immer eine Rodungsbewilligung? **Antwort:** Nein, es genügt eine Anmeldung mit den Unterlagen, wenn die Behörde nicht innerhalb von sechs Wochen widerspricht und angrenzende Rodungen der letzten zehn Jahre für denselben Zweck zusammen mit Ihrer Fläche 1 000 Quadratmeter nicht übersteigen (§ 17a ForstG). -/
theorem frage_kleine_rodung : anmeldung AustrianLawLean.ForstG.Rodungsanmeldung.beispiel ⟨2026, 4, 14⟩ = some .ohneBewilligung :=
  forstg_schweigen_erlaubt.2

/-- **Frage:** Ich habe in Österreich eine Rodung angemeldet, die Behörde schweigt, aber ich komme erst mehr als ein Jahr nach ihrem Einlangen dazu. Gilt die Anmeldung dann noch? **Antwort:** Nein, sie erlischt, wenn nicht innerhalb eines Jahres ab Einlangen bei der Behörde gerodet wird (§ 17a Abs 3 ForstG). -/
theorem frage_anmeldung_ein_jahr : anmeldung AustrianLawLean.ForstG.Rodungsanmeldung.beispiel ⟨2027, 3, 3⟩ = some .erloschen :=
  ein_jahr.2

/-- **Frage:** Ich will in Österreich ein Waldgrundstück teilen, und ein Teil wäre ein Waldstück, das kleiner ist als das Mindestausmaß meines Bundeslandes. Ist das erlaubt? **Antwort:** Nein, außer die Behörde bewilligt in einem besonders begründeten Fall eine Ausnahme oder es liegt ein begünstigter Fall des Liegenschaftsteilungsgesetzes vor (§ 15 ForstG). -/
theorem frage_teilung : verboten AustrianLawLean.ForstG.Teilung.beispiel = some .ja := forstg_ausnahme_hebt_auf.1

/-- **Frage:** Die Äste aus dem Wald meiner Nachbarin ragen in Österreich über mein Grundstück, und sie zurückzuschneiden würde den Wald offenbar dem Sturm aussetzen. Muss ich sie dulden? **Antwort:** Ja; beeinträchtigen sie die ortsübliche Nutzung Ihres Grundstücks wesentlich, steht Ihnen für die vermögensrechtlichen Nachteile eine angemessene Entschädigung zu (§ 14 Abs 1 ForstG). -/
theorem frage_ueberhang :
    duldungspflicht true .ja = .ja ∧ entschaedigung .ja .ja ⟨2026, 1, 1⟩ = .ja := by decide +kernel

end AustrianLawLean.Fragen.Forstnachbarn
