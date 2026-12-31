import AustrianLawLean.BStatG.Klassifikation

/-!
# Fragen: Klassifizierung nach dem Bundesstatistikgesetz

Beispielfragen an `BStatG/Klassifikation.lean` (Bundesstatistikgesetz 2000, § 21). Jede Antwort nennt den Paragraphen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StatistikRegister

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-! ## Klassifizierung: Einspruch gegen die Zuordnung -/

open AustrianLawLean.BStatG.Klassifikation in
/-- **Frage:** Die Statistik Austria hat meiner Firma in Österreich eine andere Wirtschaftsklasse zugeordnet, die Mitteilung wurde am Sonntag,
    1. März 2026, versandt. Bis wann kann ich einen Antrag auf einen Bescheid stellen?
    **Antwort:** Bis Montag, 30. März 2026. Die vier Wochen enden an einem Sonntag, deshalb gilt der nächste Werktag (§ 21 Abs 4
    BStatG). Am 31. März ist der Antrag zu spät. Maßgeblich ist, wann er bei der Statistik Austria einlangt; ob der Postweg
    nicht mitzählt, ist offen. -/
theorem frage_einspruch_bis_30_maerz :
    antragRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 30⟩ = .ja ∧
    antragRechtzeitig ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .nein := by
  decide +kernel

open AustrianLawLean.BStatG.Klassifikation in
/-- **Frage:** Die Mitteilung wurde in Österreich am 26. November 2026 versandt. Kann ich den Antrag noch bis Weihnachten einbringen?
    **Antwort:** Ja, bis zum 24. Dezember 2026 ist er jedenfalls rechtzeitig. Zwischen dem 25. und dem 28. Dezember ist es offen,
    weil ungeklärt ist, ob der 24. Dezember als freier Tag gilt (§ 21 Abs 4 BStatG). Danach ist er zu spät, außer Zugang oder
    Postweg verschieben die Frist, was ebenfalls offen ist. -/
theorem frage_einspruch_heiligabend :
    antragRechtzeitig ⟨2026, 11, 26⟩ ⟨2026, 12, 24⟩ = .ja ∧
    antragRechtzeitig ⟨2026, 11, 26⟩ ⟨2026, 12, 25⟩ = .offen ∧
    antragRechtzeitig ⟨2026, 11, 26⟩ ⟨2026, 12, 29⟩ = .nein := by
  decide +kernel

open AustrianLawLean.BStatG.Klassifikation in
/-- **Frage:** Ich habe in Österreich am 1. März 2026 den Antrag auf einen Bescheid eingebracht. Kann die Statistik Austria die
Zuordnung meiner Firma noch ändern, ohne einen Bescheid zu erlassen?
    **Antwort:** Ja, jedenfalls bis zum 29. März 2026: Sie darf binnen vier Wochen nach dem Antrag abändern (§ 21 Abs 6 BStatG).
    Danach ist es offen, weil weitere Ermittlungen die Frist verlängern können. Sie bekommen dann eine Mitteilung über die
    Änderung. -/
theorem frage_abaenderung :
    abaenderungMoeglich ⟨2026, 3, 1⟩ ⟨2026, 3, 29⟩ = .ja ∧ abaenderungMoeglich ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩ = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.StatistikRegister
