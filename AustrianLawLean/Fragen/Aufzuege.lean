import AustrianLawLean.WrAufzG.Pruefung
import AustrianLawLean.KtnAG.Pruefung
import AustrianLawLean.OoeAufzG.Pruefung

/-!
# Fragen: Aufzüge und Hebeanlagen der Länder

Beispielfragen an die Module der Aufzugsgesetze (Wien, Kärnten, Oberösterreich; Niederösterreich ist hier nicht
vertreten, siehe Dateikopf der Module). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Aufzuege

/-! ## Aufzüge: Prüfpflicht und Prüffristen -/

open AustrianLawLean.WrAufzG.Pruefung in
/-- **Frage:** In Wien hängt der Fahrkorb meines Personenaufzugs an einem einzigen Tragmittel, und er steht nicht innerhalb einer
    Nutzungseinheit. Muss er alle sechs Monate überprüft werden?
    **Antwort:** Ja, nach § 11 Abs 2 des Wiener Aufzugsgesetzes 2006 beträgt der Abstand sechs Monate; für Aufzüge innerhalb einer
    Nutzungseinheit ist die Zuordnung offen. -/
theorem frage_wien_tragmittel_sechs_monate :
    intervall .personenMitEinemTragmittel = some 6 := by decide

open AustrianLawLean.WrAufzG.Pruefung in
/-- **Frage:** Der Stichtag für die Überprüfung meines Wiener Aufzugs war der 15. Jänner 2026. Die Überprüfung fand am
    16. April 2026 statt, also drei Monate und einen Tag später. Ist sie noch rechtzeitig?
    **Antwort:** Nein, die Frist darf nur um höchstens drei Monate überschritten werden; am 15. April 2026 wäre sie noch rechtzeitig gewesen. -/
theorem frage_wien_drei_monate_und_ein_tag :
    rechtzeitig ⟨2026, 1, 15⟩ ⟨2026, 4, 16⟩ = false := by decide

open AustrianLawLean.KtnAG.Pruefung in
/-- **Frage:** In Kärnten habe ich einen Kleingüteraufzug mit 90 kg Nutzmasse. Wie oft muss er überprüft werden?
    **Antwort:** Ja, nach § 8 Abs 3 des Kärntner Aufzugsgesetzes zumindest alle drei Jahre (36 Monate), weil die Nutzmasse höchstens
    100 kg beträgt. -/
theorem frage_kaernten_kleingueter_drei_jahre :
    intervall .kleinGueterBis100kg = 36 := by decide

open AustrianLawLean.OoeAufzG.Pruefung in
/-- **Frage:** Wie oft muss mein Aufzug in Oberösterreich überprüft werden?
    **Antwort:** Offen. Das Oö. Aufzugsgesetz 1998 nennt in § 8 Abs 1 keine Zeitabstände. Die Landesregierung kann sie durch
    Verordnung regeln, und diese Verordnung ist im Modell nicht enthalten. Ohne sie gibt es kein Ergebnis. -/
theorem frage_ooe_ohne_verordnung_offen :
    rechtzeitigNachVerordnung none ⟨2026, 1, 15⟩ ⟨2026, 1, 15⟩ = none := by decide

end AustrianLawLean.Fragen.Aufzuege
