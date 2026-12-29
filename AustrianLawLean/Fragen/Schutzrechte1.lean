import AustrianLawLean.MusterSchG.Schutzdauer
import AustrianLawLean.HalblSchG.Schutzbeginn

/-!
# Fragen: Musterschutz und Halbleiterschutz

Beispielfragen an die Module `MusterSchG.Schutzdauer` (§ 6 MusterSchG 1990) und `HalblSchG.Schutzbeginn` (§ 8 HalblSchG).
Fassung am 29. Dezember 2026: § 6 MusterSchG ab 27. August 2003, § 21 Abs 2 Patentamtsgebührengesetz, § 8 HalblSchG ab
1. Oktober 1988. Die Verschiebung eines Fristendes auf einen Werktag ist eine Eingabe.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schutzrechte1

open AustrianLawLean.MusterSchG.Schutzdauer AustrianLawLean.HalblSchG.Schutzbeginn
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- **Frage:** Ich habe mein Muster am 15. März 2020 angemeldet. Kann ich die erste Erneuerungsgebühr noch am 1. April 2025 zahlen?
    **Antwort:** Ja, aber nur mit 20 % Zuschlag. In Österreich können Sie ab dem 31. März 2024 ohne Zuschlag bis 31. März 2025 zahlen
    (§ 6 MusterSchG 1990, § 21 Abs 2 Patentamtsgebührengesetz). Danach geht es noch sechs Monate lang, bis 30. September 2025, mit
    Zuschlag. Nach diesem Tag ist es zu spät. -/
theorem frage_muster_monatsende :
    (erneuerung (.handlung .keine) argKalender ⟨2020, 3, 15⟩ 1).zahlung ⟨2025, 3, 20⟩ = .rechtzeitig ∧
    (erneuerung (.handlung .keine) argKalender ⟨2020, 3, 15⟩ 1).zahlung ⟨2025, 4, 1⟩ = .mitZuschlag ∧
    (erneuerung (.handlung .keine) argKalender ⟨2020, 3, 15⟩ 1).zahlung ⟨2025, 10, 1⟩ = .zuSpaet := by
  decide

/-- **Frage:** Sie haben Ihr Muster am 29. Februar 2020 in Österreich angemeldet. Bis wann läuft die Zahlungsfrist der vierten
    Erneuerung, ohne Zuschlag?
    **Antwort:** Bis 29. Februar 2040, dem Monatsletzten im Schaltjahr. Bei der ersten Erneuerung ist es der 28. Februar 2025 (§ 6
    MusterSchG 1990). -/
theorem frage_muster_schaltjahr :
    erneuerungsMonatsEnde ⟨2020, 2, 29⟩ 4 = ⟨2040, 2, 29⟩ ∧ erneuerungsMonatsEnde ⟨2020, 2, 29⟩ 1 = ⟨2025, 2, 28⟩ := by
  decide

/-- **Frage:** Kann ich nach der vierten Erneuerung die Schutzdauer noch einmal um fünf Jahre verlängern lassen?
    **Antwort:** Nein. In Österreich kann der Musterschutz „viermal“ um je fünf Jahre verlängert werden (§ 6 MusterSchG 1990). Nach
    höchstens 25 Jahren ab der Anmeldung ist Schluss. -/
theorem frage_muster_fuenfte :
    (erneuerung (.handlung .keine) argKalender ⟨2020, 3, 15⟩ 5).rechtzeitig ⟨2045, 3, 1⟩ = .nein :=
  fuenfte_nie_rechtzeitig (.handlung .keine) argKalender ⟨2020, 3, 15⟩ ⟨2045, 3, 1⟩ (by decide)

/-- **Frage:** Sie haben Ihre Topographie eines Halbleitererzeugnisses am 3. Mai 2020 öffentlich verwertet und am 2. Mai 2022 in
    Österreich beim Patentamt angemeldet. Beginnt der Schutz am 3. Mai 2020?
    **Antwort:** Ja. Die Anmeldung kam innerhalb von zwei Jahren nach der ersten Verwertung (§ 8 Abs 1 Halbleiterschutzgesetz). Der
    Schutz endet spätestens am 31. Dezember 2030. -/
theorem frage_halbleiter_verwertung :
    beginn (.handlung .keine) argKalender (.oeffentlich ⟨2020, 5, 3⟩) ⟨2022, 5, 2⟩ = .mitVerwertung ⟨2020, 5, 3⟩ ∧
    spaetestensEnde ⟨2020, 5, 3⟩ = ⟨2030, 12, 31⟩ := by
  decide

/-- **Frage:** Sie haben die Topographie am 1. März 2019 öffentlich verwertet und erst am 2. Mai 2022 in Österreich angemeldet. Gibt es
    Schutz ab der Anmeldung?
    **Antwort:** Nein. Die Zweijahresfrist ab der Verwertung ist versäumt, und eine Verwertung vor der Anmeldung schließt den Schutz
    ab der Anmeldung aus (§ 8 Abs 1 Halbleiterschutzgesetz). -/
theorem frage_halbleiter_fristversaeumt :
    beginn (.handlung .keine) argKalender (.oeffentlich ⟨2019, 3, 1⟩) ⟨2022, 5, 2⟩ = .keinSchutz := by
  decide

end AustrianLawLean.Fragen.Schutzrechte1
