import AustrianLawLean.AnerbG.Anerbenrecht
import AustrianLawLean.KEHG.Erbhof
import AustrianLawLean.THRG.Hoefe

/-!
# Fragen: Hof, Abfindung und Nachtragserbteilung

Beispielfragen an die Module `AnerbG.Anerbenrecht` (Anerbengesetz, Gesetzesnummer 10001969), `KEHG.Erbhof` (Kärntner Erbhöfegesetz 1990, Gesetzesnummer
10002891) und `THRG.Hoefe` (Tiroler Höferechtsgesetz, Gesetzesnummer 10001710), Fassung am 29. Dezember 2026. Die Antworten gelten im Modell für den
genannten Fall; sie sind keine Rechtsauskunft.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HoefeErbe

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ihr Vater ist in Niederösterreich auf seinem Bauernhof gestorben, am 15. 6. 2020. Sie sind der Anerbe und wollen die Auszahlung Ihrer
Geschwister verschieben. Kann das Gericht die Zahlung um fünf Jahre aufschieben?
**Antwort:** Ja, bis zum 15. 6. 2025, wenn die sofortige Zahlung die Leistungsfähigkeit des Hofes erheblich beeinträchtigen würde (§ 12 Abs 1 Anerbengesetz). Verlangen Sie es, muss es
mindestens drei Jahre sein, auch ohne solche Not. Ein Aufschub über fünf Jahre hinaus ist nicht möglich. -/
theorem frage_auszahlung_fuenf_jahre :
    AustrianLawLean.AnerbG.Anerbenrecht.auszahlungsfristW ⟨2020, 6, 15⟩ ⟨2025, 6, 15⟩ true false .ja .ja = some .ja := by
  decide

/-- **Frage:** Ihr Hof liegt in Tirol. Gilt für Ihren Fall das Anerbengesetz?
**Antwort:** Nein. Das Anerbengesetz gilt nicht in Kärnten und Tirol (§ 21 Anerbengesetz). In Tirol gilt das Tiroler Höferechtsgesetz. -/
theorem frage_tirol_nicht_anerbg :
    AustrianLawLean.AnerbG.Anerbenrecht.geltungW .tirol ⟨2026, 1, 1⟩ = .nein := by
  decide

/-- **Frage:** Ihre Mutter lebt nach dem Tod Ihres Vaters auf dem Hof in Niederösterreich und bewirtschaftet ihn. Sie sind 24 Jahre alt und der Anerbe.
Hat Ihre Mutter ein Fruchtgenussrecht am Hof?
**Antwort:** Ja, bis Sie 25 Jahre alt werden, solange sie den Hof bewirtschaftet und Sie Eigentümer bleiben (§ 14 Abs 2 Anerbengesetz). Ab Ihrem
25. Geburtstag endet es. -/
theorem frage_fruchtgenuss_bis_25 :
    AustrianLawLean.AnerbG.Anerbenrecht.fruchtgenussW ⟨2001, 6, 15⟩ ⟨2026, 6, 14⟩ true true true .ja = .ja := by
  decide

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
    AustrianLawLean.KEHG.Erbhof.stundungW .ja ⟨2031, 3, 2⟩ ⟨2026, 3, 2⟩ = .nein := by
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
