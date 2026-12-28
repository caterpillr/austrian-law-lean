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
    **Antwort:** Nein, nicht in der ersten Instanz. Ab der Berufung brauchen Sie in Österreich eine Vertretung, etwa durch einen Anwalt, die
    Arbeiterkammer oder die Gewerkschaft. Wenn Sie selbst zu so einer Vertretung berechtigt sind, geht es nach einer Entscheidung des
    Oberlandesgerichts Wien auch ohne. Vor dem Obersten Gerichtshof darf nur ein Anwalt für Sie auftreten. -/
theorem frage_anwalt_arbeitsgericht :
    vertretungNoetig .erste .nein = .ausgeschlossen ∧ vertretungNoetig .zweite .nein = .besteht ∧
    vertretungNoetig .zweite .ja = .ausgeschlossen ∧
    vertretungErlaubt .oberster musterArbeitnehmer (.interessenvertretung .ja true) = .nein ∧
    vertretungErlaubt .oberster musterArbeitnehmer .rechtsanwalt = .ja := by decide

/-- **Frage:** Darf Sie die Arbeiterkammer oder die Gewerkschaft in Österreich vor dem Arbeitsgericht vertreten?
    **Antwort:** Ja, in erster und zweiter Instanz, wenn die Vereinigung nach ihrem Aufgabenbereich für Sie in Betracht kommt und die
    Person dafür eine Befugnis hat. Vor dem Obersten Gerichtshof in Österreich nicht. Ob sie Sie vertritt, etwa nur als Mitglied,
    entscheidet die Vereinigung selbst. -/
theorem frage_arbeiterkammer :
    vertretungErlaubt .erste musterArbeitnehmer (.interessenvertretung .ja true) = .ja ∧
    vertretungErlaubt .zweite musterArbeitnehmer (.interessenvertretung .ja true) = .ja ∧
    vertretungErlaubt .oberster musterArbeitnehmer (.interessenvertretung .ja true) = .nein := by decide

/-- **Frage:** Darf in Österreich Ihre Schwester, eine Freundin oder ein Arbeitskollege beim Arbeitsgericht für Sie sprechen?
    **Antwort:** Nicht unbedingt. In der ersten Instanz geht es, wenn das Gericht die Person für geeignet hält. Diese Entscheidung kann
    nicht angefochten werden. In der Berufung reicht das in Österreich nicht. -/
theorem frage_schwester_vertritt :
    vertretungErlaubt .erste musterArbeitnehmer .andere = .offen ∧
    vertretungErlaubt .erste musterArbeitnehmer .andere .ja = .ja ∧
    vertretungErlaubt .erste musterArbeitnehmer .andere .nein = .nein ∧
    vertretungErlaubt .erste musterArbeitnehmer .eigenerDesArbeitgebers .ja = .ja ∧
    vertretungErlaubt .zweite musterArbeitnehmer .andere .ja = .nein := by decide

end AustrianLawLean.Fragen.ArbeitsgerichtVertretung
