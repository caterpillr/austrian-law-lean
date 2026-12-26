import AustrianLawLean.NOeGO.Haushalt
import AustrianLawLean.OoeGO.Haushalt
import AustrianLawLean.StmkGO.Haushalt
import AustrianLawLean.BgldGO.Haushalt

/-!
# Fragen: Gemeindehaushalt in Niederösterreich, Oberösterreich, der Steiermark und dem Burgenland

Beispielfragen an die Haushaltsmodule. Die Antworten gelten im Modell, mit den dort genannten Lesarten und für die genannten
Stichtage. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gemeindehaushalt

/-- **Frage:** Darf eine niederösterreichische Gemeinde 2026 bei 10 Millionen Euro Erträgen im Ergebnisvoranschlag Kassenkredite von 1,5 Millionen Euro in Euro aufnehmen, wenn der Gemeinderat keinen niedrigeren Satz beschlossen hat?
**Antwort:** Ja, für 2026 liegt die Grenze bei 16 % (§ 79 Abs 1a NÖ GO), nicht für Investitionen. -/
theorem frage_noe_kassenkredit_2026 :
    AustrianLawLean.NOeGO.Haushalt.kassenkreditZulaessig 150000000 1000000000 none false false 2026 ⟨2026, 3, 1⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Darf eine niederösterreichische Gemeinde mit 10 Millionen Euro Erträgen 2027 1,5 Millionen Euro Kassenkredit in Euro aufnehmen, nicht für Investitionen und ohne niedrigeren Satz des Gemeinderats?
**Antwort:** Offen: § 79 Abs 1a NÖ GO nennt für 2027 16 %, nach § 126 Abs 6 tritt Abs 1a aber mit Ende 2026 außer Kraft; dann wären es 10 %. -/
theorem frage_noe_kassenkredit_2027 :
    AustrianLawLean.NOeGO.Haushalt.kassenkreditZulaessig 150000000 1000000000 none false false 2027 ⟨2027, 3, 1⟩ = some .offen := by
  decide +kernel

/-- **Frage:** Eine niederösterreichische Gemeinde will ein Grundstück um 90 000 Euro verkaufen; das vor dem Beschluss eingeholte Gutachten nennt einen Verkehrswert von 100 000 Euro mit 15 % Schätztoleranz. Ist der Verkauf nach § 90 Abs 4 Z 1 NÖ GO genehmigungsfrei?
**Antwort:** Nein, der Preis unterschreitet den ausgewiesenen Wert (OGH 5 Ob 20/20g); genehmigungsfrei kann er nur nach der Wertgrenze des Abs 2 sein. -/
theorem frage_noe_verkauf_unter_wert :
    AustrianLawLean.NOeGO.Haushalt.verkaufBefreit true 9000000 10000000 ⟨2026, 3, 1⟩ = some false := by decide +kernel

/-- **Frage:** Braucht in Niederösterreich ein kleines Darlehen die Genehmigung, wenn die Gemeinde dieses Jahr schon Darlehen von mehr als 10 % der Erträge aufgenommen hat und keine Ausnahme greift?
**Antwort:** Ja, dann braucht jede weitere Maßnahme die Genehmigung (§ 90 Abs 2 NÖ GO). -/
theorem frage_noe_kleines_darlehen_nach_zehn_prozent :
    AustrianLawLean.NOeGO.Haushalt.genehmigungNoetig
      ⟨.darlehenOderHaftung, 100000, 1000000000, 110000000, .nein⟩ ⟨2026, 3, 1⟩ = some .ja := by decide +kernel

/-- **Frage:** Gilt eine niederösterreichische Genehmigung als erteilt, wenn die Landesregierung auf den am 1. Februar 2027 eingelangten Antrag bis 4. Mai 2027 nicht entschieden hat und kein Parteiengehör gewahrt wurde?
**Antwort:** Ja, nach drei Monaten gilt sie als erteilt (§ 90 Abs 7 NÖ GO). -/
theorem frage_noe_fiktion :
    AustrianLawLean.NOeGO.Haushalt.alsErteilt ⟨2027, 2, 1⟩ ⟨2027, 5, 4⟩ false .keines ⟨2027, 2, 1⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Darf eine oberösterreichische Gemeinde mit 1,2 Millionen Euro Einzahlungen der laufenden Geschäftstätigkeit ohne Verordnung der Landesregierung 400 000 Euro Kassenkredit in Euro zu EURIBOR-Zins aufnehmen?
**Antwort:** Nein, ohne Verordnung ist die Grenze ein Viertel, also 300 000 Euro (§ 83 Abs 1 Oö. GemO). -/
theorem frage_ooe_kassenkredit :
    AustrianLawLean.OoeGO.Haushalt.kassenkreditZulaessig ⟨40000000, 120000000, true, true, none, false⟩ ⟨2026, 1, 1⟩
      = some false := by decide +kernel

/-- **Frage:** Braucht ein oberösterreichisches Euro-Darlehen mit fixem Zins, das in Raten getilgt wird, die Genehmigung, wenn die Gesamtschuld damit genau ein Drittel der Einzahlungen erreicht?
**Antwort:** Nein, erst wenn die Schuld ein Drittel überschreiten würde (§ 84 Abs 3 Oö. GemO). -/
theorem frage_ooe_darlehen_drittel :
    AustrianLawLean.OoeGO.Haushalt.darlehenGenehmigungNoetig ⟨true, true, false, 30000000, 90000000⟩ ⟨2026, 1, 1⟩
      = some .nein := by decide +kernel

/-- **Frage:** Darf eine steirische Gemeinde einem Verein ein Darlehen von 100 Euro ohne Genehmigung der Aufsichtsbehörde geben?
**Antwort:** Nein, die Freigrenze des § 90 Abs 2 Z 3 nennt nur die Aufnahme von Darlehen (Lesart); die Gewährung ist nicht frei. -/
theorem frage_stmk_darlehen_an_verein :
    AustrianLawLean.StmkGO.Haushalt.genehmigungNoetig (.darlehensGewaehrung 10000) ⟨1000000000, 0, 0⟩ ⟨2026, 3, 1⟩
      = some .ja := by decide +kernel

/-- **Frage:** Eine steirische Gemeinde hat ohne Voranschlag im ersten Vierteljahr 70 000 von 100 000 Euro Kassenstärkern genutzt. Stehen ihr im zweiten Vierteljahr noch 30 000 Euro zur Verfügung?
**Antwort:** Ja, nur der noch nicht in Anspruch genommene Rahmen darf verwendet werden (§ 77 Abs 2 Stmk. GemO). -/
theorem frage_stmk_zweites_viertel :
    AustrianLawLean.StmkGO.Haushalt.verfuegbar 2 10000000 7000000 ⟨2026, 4, 2⟩ = some 3000000 := by decide +kernel

/-- **Frage:** Darf eine burgenländische Gemeinde bei 600 000 Euro veranschlagten Einzahlungen (ohne Investitionsprojekte) 150 000 Euro Kassenkredit aufnehmen?
**Antwort:** Nein, höchstens ein Sechstel, also 100 000 Euro (§ 74 Abs 3 Bgld. GemO). -/
theorem frage_bgld_kassenkredit :
    AustrianLawLean.BgldGO.Haushalt.kassenkreditZulaessig 15000000 60000000 false false ⟨2026, 1, 1⟩ = some false := by
  decide +kernel

/-- **Frage:** Eine burgenländische Gemeinde in der Haushaltskonsolidierung hat am 1. März 2026 ein Darlehen für laufende Ausgaben aufgenommen. Darf sie das nächste am 1. März 2031 aufnehmen?
**Antwort:** Offen, ob der fünfte Jahrestag noch in den Zeitraum fällt, sagt § 72 Abs 1a Bgld. GemO nicht. -/
theorem frage_bgld_zweites_darlehen :
    AustrianLawLean.BgldGO.Haushalt.weiteresDarlehen ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ ⟨2026, 3, 1⟩ = some .offen := by
  decide +kernel

end AustrianLawLean.Fragen.Gemeindehaushalt
