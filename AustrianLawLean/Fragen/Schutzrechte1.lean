import AustrianLawLean.MusterSchG.Schutzdauer
import AustrianLawLean.HalblSchG.Schutzbeginn

/-!
# Fragen: Musterschutz und Halbleiterschutz

Beispielfragen an die Module `MusterSchG.Schutzdauer` (§ 6 MusterSchG 1990) und `HalblSchG.Schutzbeginn` (§ 8 HalblSchG).
Die Antworten gelten im Modell (Fassung am 29. Dezember 2026; § 6 MusterSchG in der Fassung ab 27. August 2003, § 8 HalblSchG
in der Fassung ab 1. Oktober 1988). Die Verschiebung eines Fristendes auf einen Werktag ist eine Eingabe (`Fristfunktion`),
die Fragen nennen sie, wo sie eine Rolle spielt.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schutzrechte1

open AustrianLawLean.MusterSchG.Schutzdauer AustrianLawLean.HalblSchG.Schutzbeginn
open AustrianLawLean.Grundlagen.Fristende (Fristfunktion argKalender)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- **Frage:** Ich habe mein Muster am 15. März 2020 angemeldet. Kann ich die erste Erneuerungsgebühr noch am 20. März 2025 zahlen?
    **Antwort:** Ja. Für die Zahlung gilt als Ende der Schutzdauer der letzte Tag des Anmeldemonats, also der 31. März 2025 (§ 6
    letzter Satz MusterSchG 1990). Ob ein Monatsende auf einen Samstag oder Feiertag rückt, sagt § 6 nicht; die Antwort gilt
    ohne Verschiebung (`Fristfunktion.handlung .keine`). Am 1. April 2025 ist die Zahlung nach dem Wortlaut nicht rechtzeitig; ob eine
    Nachfrist besteht, sagt § 6 nicht (nicht modelliert). -/
theorem frage_muster_monatsende :
    (erneuerung (.handlung .keine) argKalender ⟨2020, 3, 15⟩ 1).rechtzeitig ⟨2025, 3, 20⟩ = .ja ∧
    (erneuerung (.handlung .keine) argKalender ⟨2020, 3, 15⟩ 1).rechtzeitig ⟨2025, 4, 1⟩ = .nein := by
  decide

/-- **Frage:** Ich habe mein Muster am 29. Februar 2020 angemeldet. Gilt für die vierte Erneuerung dasselbe Monatsende?
    **Antwort:** Ja, der Monat bleibt der Anmeldemonat. Weil 2040 ein Schaltjahr ist, endet die Zahlungsfrist für die vierte
    Erneuerung am 29. Februar 2040; die erste endet am 28. Februar 2025 (Schaltjahr-Regel des Datums, § 6 letzter Satz). -/
theorem frage_muster_schaltjahr :
    erneuerungsMonatsEnde ⟨2020, 2, 29⟩ 4 = ⟨2040, 2, 29⟩ ∧ erneuerungsMonatsEnde ⟨2020, 2, 29⟩ 1 = ⟨2025, 2, 28⟩ := by
  decide

/-- **Frage:** Kann ich nach der vierten Erneuerung die Schutzdauer noch einmal um fünf Jahre verlängern lassen?
    **Antwort:** Nein. § 6 sieht eine Verlängerung „viermal“ bis zu einer Gesamtlaufzeit von 25 Jahren vor; eine fünfte Zahlung ist
    nach dem Modell nie rechtzeitig (Lesart: „viermal“ als Obergrenze). -/
theorem frage_muster_fuenfte :
    (erneuerung (.handlung .keine) argKalender ⟨2020, 3, 15⟩ 5).rechtzeitig ⟨2045, 3, 1⟩ = .nein :=
  fuenfte_nie_rechtzeitig (.handlung .keine) argKalender ⟨2020, 3, 15⟩ ⟨2045, 3, 1⟩ (by decide)

/-- **Frage:** Ich habe meine Topographie (Halbleitererzeugnis) am 3. Mai 2020 öffentlich verwertet und am 2. Mai 2022 beim
    Patentamt angemeldet. Beginnt der Schutz am 3. Mai 2020?
    **Antwort:** Ja. Die Anmeldung erfolgte innerhalb von zwei Jahren nach der ersten nicht nur vertraulichen Verwertung (§ 8 Abs 1
    erster Teil HalblSchG). Die Frist ist ohne Verschiebung gerechnet. Der Schutz endet spätestens am 31. Dezember 2030 (§ 8 Abs 2). -/
theorem frage_halbleiter_verwertung :
    beginn (.handlung .keine) argKalender (.oeffentlich ⟨2020, 5, 3⟩) ⟨2022, 5, 2⟩ = .mitVerwertung ⟨2020, 5, 3⟩ ∧
    spaetestensEnde ⟨2020, 5, 3⟩ = ⟨2030, 12, 31⟩ := by
  decide

/-- **Frage:** Ich habe die Topographie am 1. März 2019 öffentlich verwertet und erst am 2. Mai 2022 angemeldet. Beginnt der Schutz
    am Tag der Anmeldung?
    **Antwort:** Nein, nicht am Tag der Anmeldung: Die Topographie war vor der Anmeldung nicht nur vertraulich verwertet, und
    § 8 Abs 1 zweiter Teil gilt nur, wenn sie das nicht war. Auch mit der Verwertung 2019 entsteht der Schutz nicht: § 8 Abs 1 verlangt
    die Anmeldung innerhalb von zwei Jahren („sofern“), und die Nichtigkeit droht nach § 13 Abs 1 Z 2. Das Modell gibt `keinSchutz`. -/
theorem frage_halbleiter_fristversaeumt :
    beginn (.handlung .keine) argKalender (.oeffentlich ⟨2019, 3, 1⟩) ⟨2022, 5, 2⟩ = .keinSchutz := by
  decide

end AustrianLawLean.Fragen.Schutzrechte1
