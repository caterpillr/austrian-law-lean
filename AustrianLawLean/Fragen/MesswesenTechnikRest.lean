import AustrianLawLean.AkkG.Akkreditierungsgesetz2012
import AustrianLawLean.NormG.Normengesetz2016
import AustrianLawLean.BeschG.Beschussgesetz

/-!
# Fragen: Akkreditierung, Normung und Beschuß von Handfeuerwaffen in Österreich

Beispielfragen zum Akkreditierungsgesetz 2012, zum Normengesetz 2016 und zum Beschußgesetz. Die Antworten gelten im Modell; Annahmen und
offene Punkte stehen in den Köpfen der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.MesswesenTechnikRest

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.AkkG.Akkreditierungsgesetz2012
open AustrianLawLean.NormG.Normengesetz2016
open AustrianLawLean.BeschG.Beschussgesetz

/-- **Frage:** Sie haben als Stelle in Österreich bei der Begutachtung Mängel erhalten. Bis wann müssen Sie sie beheben?
**Antwort:** Das ist offen, sofern es auf den Tag ankommt: Die acht Wochen laufen ab dem letzten Tag der Begutachtung. Ob dieser Tag
mitzählt, sagt das Gesetz nicht. Im Beispiel mit Begutachtungsende am 5. 1. 2026 endet die Frist in beiden Lesarten am Montag, 2. 3. 2026;
beim Ende am 8. 1. 2026 liegt das Ende zwischen dem 4. und dem 5. 3. 2026 (§ 9 Abs 2 Akkreditierungsgesetz 2012). Sind die
Nachweise unzureichend, haben Sie nach dem Hinweis des Sachverständigen 4 weitere Wochen (§ 9 Abs 4); erbringen Sie gar keine,
schließt er den Bericht ab und schickt ihn an die Akkreditierungsstelle (§ 9 Abs 3). -/
theorem frage_akkg_mangelfrist :
    AustrianLawLean.AkkG.Akkreditierungsgesetz2012.nachfristEnde ⟨2026, 1, 5⟩ = Ende.am (Datum.toTag ⟨2026, 2, 2⟩) ∧
    korrekturfristEnde ⟨2026, 1, 5⟩ = Ende.am (Datum.toTag ⟨2026, 3, 2⟩) ∧
    korrekturfristEnde ⟨2026, 1, 8⟩ = Ende.offen (Datum.toTag ⟨2026, 3, 4⟩) (Datum.toTag ⟨2026, 3, 5⟩) := by
  decide

/-- **Frage:** Wird Ihre Akkreditierung in Österreich für sechs Monate ausgesetzt, bis wann genau? **Antwort:** Das ist offen: Das Gesetz
sagt „sechs Monate“ ohne Tag. Das Modell rechnet den Tag vor dem gleichnamigen Tag im siebten Monat und den gleichnamigen Tag selbst.
Beginnt die Aussetzung am 31. 8. 2026, endet sie am 27. oder am 28. 2. 2027. Ob eine Aufhebung nach § 16 Abs 3 früher endet, ist nicht gerechnet
(§ 15 Akkreditierungsgesetz 2012, Aussetzung auf Ihren Antrag). Von Amts wegen kann die Akkreditierungsstelle ebenfalls für sechs
Monate aussetzen, etwa bei nicht behobenen Mängeln (§ 16 Abs 1). -/
theorem frage_akkg_aussetzung_dauer :
    sechsMonateEnde ⟨2026, 8, 31⟩ = Ende.offen (Datum.toTag ⟨2027, 2, 27⟩) (Datum.toTag ⟨2027, 2, 28⟩) := by
  decide

/-- **Frage:** Kann in Österreich Ihre Akkreditierung entzogen werden, obwohl sie ausgesetzt werden könnte? **Antwort:** Nein. Nach
§ 14 ist die Akkreditierung nur zu entziehen, wenn die Voraussetzungen für eine Aussetzung nach § 16 nicht vorliegen. Liegt eine davon vor,
kommt der Entzug nicht in Betracht, auch wenn einer der Gründe Z 1, 2 oder 4 gegeben ist (Schlussteil des § 14). Für Z 3 (Tätigkeit während
der Aussetzung) ist das offen. -/
theorem frage_akkg_entzug_aussetzung :
    entzugVerfuegt ⟨ja, nein, nein, nein⟩ (aussetzungVorliegt ⟨nein, ja, nein, nein⟩) = nein ∧
    entzugVerfuegt ⟨ja, nein, nein, nein⟩ nein = ja ∧
    entzugVerfuegt ⟨nein, nein, ja, nein⟩ (aussetzungVorliegt ⟨nein, ja, nein, nein⟩) = offen := by
  decide

/-- **Frage:** Kann Ihnen in Österreich als akkreditierte Stelle eine Geldstrafe von bis zu 10 000 Euro drohen, wenn Sie das
Akkreditierungszeichen missbräuchlich verwenden? **Antwort:** Ja, nach § 18 Akkreditierungsgesetz 2012. Die Obergrenze gilt seit dem
21. April 2012; ob ein anderes Gesetz vorgeht, ist nicht geprüft. -/
theorem frage_akkg_strafe :
    strafobergrenzeCent ⟨2026, 12, 30⟩ = some 1000000 ∧
    AustrianLawLean.AkkG.Akkreditierungsgesetz2012.verwaltungsuebertretung ⟨nein, nein, ja⟩ = ja := by
  decide

/-- **Frage:** Zahlt der Bund in Österreich für die Normung Geld, und wie viel tragen die Länder? **Antwort:** Ja. Der Bund stellt jährlich
1,6 Millionen Euro bereit; die Länder ersetzen dem Bund 40 Prozent, also 640 000 Euro (§ 15 Abs 3 Normengesetz 2016). -/
theorem frage_normg_beitrag :
    laenderbeitragCent = 64000000 ∧ laenderAnteilCent 250 1000 = some 16000000 := by
  decide

/-- **Frage:** Muss in Österreich die Satzung der Normungsorganisation Einstimmigkeit vorsehen, wenn für denselben Zweck genau
100 000 Euro im Jahr ausgegeben werden? **Antwort:** Nein. Die Satzung muss die Einstimmigkeit erst bei Ausgaben vorsehen, die den Betrag
übersteigen (§ 4 Abs 4 Z 3 lit b Normengesetz 2016). Bei 100 000,01 Euro für denselben Zweck verlangt sie sie. -/
theorem frage_normg_einstimmigkeit :
    einstimmigkeitSatzung 10000000 ja = nein ∧ einstimmigkeitSatzung 10000001 ja = ja := by
  decide

/-- **Frage:** Erlischt in Österreich die Befugnis der Normungsorganisation nach einem Monat, wie viel Geld gibt es dann? **Antwort:** Das ist
offen. Nach § 15 Abs 8 gebühren die Mittel nur anteilig nach Kalendermonaten; für einen Monat sind es rund 133 333,33 Euro, aber kein ganzer
Cent, und die Rundung ist nicht geregelt. Nach drei Monaten sind es genau 400 000 Euro. -/
theorem frage_normg_anteilig :
    anteiligCent 1 = none ∧ anteiligCent 3 = some 40000000 := by
  decide

/-- **Frage:** Dürfen Sie in Österreich eine im Inland gebaute Pistole verkaufen, ohne sie vorher erproben zu lassen? **Antwort:** Nein,
wenn sie eine Handfeuerwaffe nach der Verordnung ist und noch kein gültiges Beschußzeichen trägt (§ 1 Abs 1 Beschußgesetz). Ausnahmen nach
§ 1 Abs 4 sind nicht geprüft. -/
theorem frage_beschg_erprobung :
    erprobungspflicht ja ja nein nein nein nein = ja ∧ erprobungspflicht ja ja ja ja nein nein = nein := by
  decide

/-- **Frage:** Kann in Österreich eine Strafe von bis zu 218 Euro oder Arrest von bis zu vier Wochen drohen, wenn Sie eine Vorlagepflicht
für Handfeuerwaffen verletzen? **Antwort:** Ja, seit dem 1. Jänner 2002 (§ 18 Abs 1 Beschußgesetz), aber nur, wenn kein gerichtlich strafbarer
Tatbestand vorliegt. -/
theorem frage_beschg_strafe :
    geldstrafeMaxEuro ⟨2002, 1, 1⟩ = some 218 ∧ geldstrafeMaxEuro ⟨2001, 12, 31⟩ = none ∧
    verwaltungsuebertretung ja nein nein = ja ∧ verwaltungsuebertretung ja nein ja = nein := by
  decide

end AustrianLawLean.Fragen.MesswesenTechnikRest
