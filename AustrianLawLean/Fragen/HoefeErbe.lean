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

/-- **Frage:** Ihr Sohn ist auf dem Tiroler Hof aufgewachsen und 17 Jahre alt. Muss der Anerbe ihn weiter auf dem Hof versorgen?
**Antwort:** Ja, bis er sich selbst erhalten kann, längstens bis zum 18. Geburtstag (§ 23 Abs 1 Tiroler Höferechtsgesetz). Am 18. Geburtstag endet die
Versorgung. -/
theorem frage_versorgung_tirol :
    AustrianLawLean.THRG.Hoefe.versorgungMinderjaehrigW ⟨2009, 6, 15⟩ ⟨2026, 6, 14⟩ true .nein = .ja := by
  decide

/-- **Frage:** Im Kärntner Erbhof soll die Abfindung Ihrer Geschwister erst fünf Jahre nach der Rechtskraft der Einantwortung gezahlt werden. Ist das
möglich?
**Antwort:** Nein. Der Übernehmer kann auf Antrag höchstens drei Jahre ab der Rechtskraft der Einantwortung bekommen (§ 13 Abs 1 Kärntner Erbhöfegesetz 1990).
Gegen den Willen der Berechtigten darf die Auszahlung nicht länger aufgeschoben werden. -/
theorem frage_kaernten_stundung :
    AustrianLawLean.KEHG.Erbhof.stundungW true .ja ⟨2031, 3, 2⟩ ⟨2026, 3, 2⟩ = some .nein := by
  decide

/-- **Frage:** Ein Betrieb in Kärnten hat 4,9 Hektar Fläche. Kann er als Erbhof behandelt werden?
**Antwort:** Nein. Ein Erbhof braucht wenigstens fünf Hektar Fläche (§ 2 Abs 1 Kärntner Erbhöfegesetz 1990). -/
theorem frage_kaernten_flaeche :
    AustrianLawLean.KEHG.Erbhof.istErbhof true true 490 600000 100000 = false := by
  decide

/-- **Frage:** Der Anerbe in Kärnten verkauft den Hof zwei Jahre nach dem Tod der Eltern an einen Fremden. Der Erlös beträgt 150 000 Euro, der
Übernahmswert 100 000 Euro, Verbesserungen gibt es keine. Muss er etwas herausgeben?
**Antwort:** Ja, den Mehrbetrag von 50 000 Euro, weil der Verkauf innerhalb von zehn Jahren nach dem Tod erfolgt (§ 21 Kärntner Erbhöfegesetz 1990).
Verwendet er den Betrag innerhalb von zwei Jahren für Grundstücke, die dem Hof dienen, entfällt die Pflicht insoweit (§ 22 Abs 1). -/
theorem frage_nachtrag_kaernten :
    AustrianLawLean.KEHG.Erbhof.nachtragPflicht ⟨2020, 6, 15⟩ ⟨2030, 1, 1⟩ ⟨2022, 6, 15⟩ false false 15000000 10000000 0 0 = .ja := by
  decide

end AustrianLawLean.Fragen.HoefeErbe
