import AustrianLawLean.KEHG.Erbhof
import AustrianLawLean.THRG.Hoefe

/-!
# Fragen: Hof, Abfindung und Nachtragserbteilung

Beispielfragen an die Module `KEHG.Erbhof` (Kärntner Erbhöfegesetz 1990, Gesetzesnummer
10002891) und `THRG.Hoefe` (Tiroler Höferechtsgesetz, Gesetzesnummer 10001710), Fassung am 29. Dezember 2026. Die Antworten gelten im Modell für den
genannten Fall; sie sind keine Rechtsauskunft.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HoefeErbe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ihr Kind ist auf dem Tiroler Hof des verstorbenen Vaters aufgewachsen, Miterbe und 17 Jahre alt. Es kann sich weder selbst erhalten noch
bekommt es von anderer Seite Unterhalt. Muss der Anerbe es weiter auf dem Hof versorgen?
**Antwort:** Ja, aber längstens bis zur Volljährigkeit; am 18. Geburtstag endet diese Versorgung (§ 23 Abs 1 Tiroler Höferechtsgesetz). Für Volljährige mit
schwerer Beeinträchtigung gibt es eine eigene Regel (§ 23 Abs 2). -/
theorem frage_versorgung_tirol :
    AustrianLawLean.THRG.Hoefe.versorgungMinderjaehrigW ⟨2009, 6, 15⟩ ⟨2027, 6, 14⟩ true .nein .nein = .ja ∧
    AustrianLawLean.THRG.Hoefe.versorgungMinderjaehrigW ⟨2009, 6, 15⟩ ⟨2027, 6, 15⟩ true .nein .nein = .nein := by
  decide

/-- **Frage:** Die Miterben eines Kärntner Erbhofs einigen sich nicht, und der Übernehmer will die Abfindungen erst fünf Jahre nach der Rechtskraft der
Einantwortung zahlen. Kann das Gericht das gewähren?
**Antwort:** Nein, nicht gegen den Willen der Berechtigten: Das Gericht gewährt dem Übernehmer höchstens drei Jahre ab der Rechtskraft der Einantwortung
(§ 13 Abs 1 Kärntner Erbhöfegesetz 1990). -/
theorem frage_kaernten_stundung :
    AustrianLawLean.KEHG.Erbhof.stundungW true .ja ⟨2031, 3, 2⟩ ⟨2026, 3, 2⟩ = some .nein := by
  decide

/-- **Frage:** Ein Betrieb in Kärnten hat 4,9 Hektar Fläche. Kann er als Erbhof behandelt werden?
**Antwort:** Nein. Ein Erbhof braucht wenigstens fünf Hektar Fläche (§ 2 Abs 1 Kärntner Erbhöfegesetz 1990). -/
theorem frage_kaernten_flaeche :
    AustrianLawLean.KEHG.Erbhof.istErbhof true true 490 600000 100000 = false := by
  decide

/-- **Frage:** Der Anerbe in Kärnten verkauft den Hof zwei Jahre nach dem Tod der Eltern an einen Fremden. Der Erlös beträgt 150 000 Euro, der
Übernahmswert 100 000 Euro, Verbesserungen gibt es keine, und die weichenden Erben sind dadurch gegenüber der allgemeinen Erbfolge verkürzt. Muss er etwas herausgeben?
**Antwort:** Ja, den Mehrbetrag von 50 000 Euro, weil der Verkauf innerhalb von zehn Jahren nach dem Tod erfolgt (§ 21 Kärntner Erbhöfegesetz 1990).
Soweit er den Erlös innerhalb von zwei Jahren für gleichwertige Grundstücke oder zur Erhaltung oder Steigerung der Leistungsfähigkeit des Erbhofs
verwendet, entfällt die Pflicht (§ 22 Abs 1). Die Verkürzung verlangt die Rechtsprechung (RS0050443); steht sie nicht fest, ist die Antwort offen. -/
theorem frage_nachtrag_kaernten :
    AustrianLawLean.KEHG.Erbhof.nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false false false 15000000 10000000 0 0 .ja = .ja ∧
    AustrianLawLean.KEHG.Erbhof.nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false false false 15000000 10000000 0 5000000 .ja = .nein ∧
    AustrianLawLean.Hoefe.Gemeinsam.mehrbetrag 15000000 10000000 0 = 5000000 := by
  decide

end AustrianLawLean.Fragen.HoefeErbe
