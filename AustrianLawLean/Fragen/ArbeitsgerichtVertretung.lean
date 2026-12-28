import AustrianLawLean.ASGG.Vertretung40

/-!
# Fragen: Vertretung beim Arbeits- und Sozialgericht (§ 40 ASGG)

Beispielfragen dazu, wer in Österreich vor dem Arbeits- und Sozialgericht für Sie auftreten darf. Die Antworten gelten im Modell
(siehe `ASGG.Vertretung40`) und für die am 28. Dezember 2026 geltende Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ArbeitsgerichtVertretung

open AustrianLawLean.ASGG.Vertretung40
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- **Frage:** Brauchen Sie für eine Klage beim Arbeitsgericht in Österreich einen Anwalt?
    **Antwort:** In der ersten Instanz nicht. Ab der Berufung brauchen Sie eine Vertretung, etwa durch einen Anwalt, die Arbeiterkammer
    oder die Gewerkschaft. Vor dem Obersten Gerichtshof darf nur ein Anwalt für Sie auftreten (§ 40 ASGG). -/
theorem frage_anwalt_arbeitsgericht :
    vertretungNoetig .erste = .ausgeschlossen ∧ vertretungNoetig .zweite = .besteht ∧
    vertretungErlaubt .oberster musterArbeitnehmer (.interessenvertretung .ja true) = .nein ∧
    vertretungErlaubt .oberster musterArbeitnehmer .rechtsanwalt = .ja := by decide

/-- **Frage:** Darf Sie die Arbeiterkammer oder die Gewerkschaft in Österreich vor dem Arbeitsgericht vertreten?
    **Antwort:** Ja, in erster und zweiter Instanz, wenn die Vereinigung nach ihrem Aufgabenbereich für Sie in Betracht kommt und die
    Person dafür eine Befugnis hat (§ 40 Abs 1 Z 2 ASGG). Vor dem Obersten Gerichtshof nicht. Ob sie Sie vertritt, etwa nur als
    Mitglied, entscheidet die Vereinigung selbst. -/
theorem frage_arbeiterkammer :
    vertretungErlaubt .erste musterArbeitnehmer (.interessenvertretung .ja true) = .ja ∧
    vertretungErlaubt .zweite musterArbeitnehmer (.interessenvertretung .ja true) = .ja ∧
    vertretungErlaubt .oberster musterArbeitnehmer (.interessenvertretung .ja true) = .nein := by decide

/-- **Frage:** Können Sie in Österreich Ihre Schwester zum Arbeitsgericht mitnehmen, damit sie für Sie spricht?
    **Antwort:** In der ersten Instanz ja, wenn der Vorsitzende sie für geeignet hält; seine Entscheidung kann nicht angefochten werden
    (§ 40 Abs 2 Z 4 ASGG). In der Berufung reicht das nicht. -/
theorem frage_schwester_vertritt :
    vertretungErlaubt .erste musterArbeitnehmer (.andere .offen) = .offen ∧
    vertretungErlaubt .erste musterArbeitnehmer (.andere .ja) = .ja ∧
    vertretungErlaubt .zweite musterArbeitnehmer (.andere .ja) = .nein := by decide

end AustrianLawLean.Fragen.ArbeitsgerichtVertretung
