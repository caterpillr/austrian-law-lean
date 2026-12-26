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

/-- **Frage:** Ihre niederösterreichische Gemeinde hat 2026 Erträge von 10 Millionen Euro im Ergebnisvoranschlag. Bleiben
    Kassenkredite von 1,5 Millionen Euro für laufende Ausgaben in der Höchstgrenze, wenn der Gemeinderat keinen niedrigeren Satz
    beschlossen hat?
    **Antwort:** Ja. In Niederösterreich liegt die Grenze 2026 bei 16 Prozent, hier also 1,6 Millionen Euro. Für Investitionen
    dürfen Sie einen Kassenkredit nicht verwenden. -/
theorem frage_noe_kassenkredit_2026 :
    AustrianLawLean.NOeGO.Haushalt.kassenkreditGrenzeEingehalten 150000000 1000000000 none false false 2026 ⟨2026, 3, 1⟩ = some .ja ∧
      AustrianLawLean.NOeGO.Haushalt.kassenkreditGrenzeEingehalten 160000000 1000000000 none false false 2026 ⟨2026, 3, 1⟩ = some .ja ∧
      AustrianLawLean.NOeGO.Haushalt.kassenkreditGrenzeEingehalten 150000000 1000000000 none true false 2026 ⟨2026, 3, 1⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ihre niederösterreichische Gemeinde hat 10 Millionen Euro Erträge und will 2027 für laufende Ausgaben 1,5 Millionen
    Euro Kassenkredit aufnehmen. Bleibt das in der Höchstgrenze, wenn der Gemeinderat keinen niedrigeren Satz beschlossen hat?
    **Antwort:** Offen. In Niederösterreich nennt das Gesetz für 2027 zwar 16 Prozent. Eine andere Bestimmung lässt diese Sätze
    aber schon Ende 2026 auslaufen. Dann wären es nur 10 Prozent. -/
theorem frage_noe_kassenkredit_2027 :
    AustrianLawLean.NOeGO.Haushalt.kassenkreditGrenzeEingehalten 150000000 1000000000 none false false 2027 ⟨2027, 3, 1⟩ = some .offen := by
  decide +kernel

/-- **Frage:** Ihre niederösterreichische Gemeinde will 2026 ein Grundstück um 90 000 Euro verkaufen. Das vor dem Beschluss
    eingeholte Gutachten nennt 100 000 Euro mit 15 Prozent Schätztoleranz. Ist der Verkauf wegen eines ortsüblichen Preises
    genehmigungsfrei?
    **Antwort:** Nein. In Niederösterreich zählt der im Gutachten genannte Wert, die Schätztoleranz hilft nicht. Genehmigungsfrei
    kann der Verkauf noch sein, wenn sein Wert höchstens 3 Prozent der Erträge beträgt. -/
theorem frage_noe_verkauf_unter_wert :
    AustrianLawLean.NOeGO.Haushalt.verkaufBefreit true 9000000 10000000 ⟨2026, 3, 1⟩ = some false ∧
      AustrianLawLean.NOeGO.Haushalt.genehmigungNoetig ⟨.grundstueck, 9000000, 1000000000, 0, .nein⟩ ⟨2026, 3, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Ihre niederösterreichische Gemeinde hat 2026 schon Darlehen über mehr als 10 Prozent der Erträge aufgenommen.
    Braucht dann auch ein kleines weiteres Darlehen die Genehmigung, wenn keine Ausnahme greift?
    **Antwort:** Ja. In Niederösterreich braucht dann jedes weitere solche Darlehen die Genehmigung, auch ein kleines. -/
theorem frage_noe_kleines_darlehen_nach_zehn_prozent :
    AustrianLawLean.NOeGO.Haushalt.genehmigungNoetig ⟨.darlehenOderHaftung, 100000, 1000000000, 110000000, .nein⟩ ⟨2026, 3, 1⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Ihre niederösterreichische Gemeinde hat am 1. Februar 2027 die Genehmigung beantragt. Die Landesregierung hat bis
    6. Mai 2027 weder entschieden noch Parteiengehör gewährt. Gilt die Genehmigung als erteilt?
    **Antwort:** Ja. In Niederösterreich gilt sie nach drei Monaten ohne Entscheidung als erteilt. Eine spätere Entscheidung nimmt
    das nicht mehr weg. -/
theorem frage_noe_fiktion :
    AustrianLawLean.NOeGO.Haushalt.alsErteilt ⟨2027, 2, 1⟩ ⟨2027, 5, 6⟩ none .keines ⟨2027, 2, 1⟩ = some .ja ∧
      AustrianLawLean.NOeGO.Haushalt.alsErteilt ⟨2027, 2, 1⟩ ⟨2027, 5, 6⟩ (some ⟨2027, 5, 5⟩) .keines ⟨2027, 2, 1⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Ihre oberösterreichische Gemeinde hat 1,2 Millionen Euro Einzahlungen der laufenden Geschäftstätigkeit. Bleiben
    400 000 Euro Kassenkredit in Euro zu EURIBOR-Zins ohne Verordnung der Landesregierung in der Höchstgrenze?
    **Antwort:** Nein. In Oberösterreich liegt die Grenze ohne Verordnung bei einem Viertel, hier also bei 300 000 Euro. -/
theorem frage_ooe_kassenkredit :
    AustrianLawLean.OoeGO.Haushalt.kassenkreditGrenzeEingehalten ⟨40000000, 120000000, true, true, none, false⟩ ⟨2026, 1, 1⟩ = some false ∧
      AustrianLawLean.OoeGO.Haushalt.kassenkreditGrenzeEingehalten ⟨30000000, 120000000, true, true, none, false⟩ ⟨2026, 1, 1⟩ = some true := by
  decide +kernel

/-- **Frage:** Ihre oberösterreichische Gemeinde nimmt ein Euro-Darlehen mit fixem Zins auf, das in Raten getilgt wird. Die
    Gesamtschuld erreicht damit genau ein Drittel der Einzahlungen. Braucht das Darlehen eine Genehmigung?
    **Antwort:** Nein. In Oberösterreich braucht dieses Darlehen die Genehmigung erst, wenn die Gesamtschuld ein Drittel
    überschreiten würde. -/
theorem frage_ooe_darlehen_drittel :
    AustrianLawLean.OoeGO.Haushalt.darlehenGenehmigungNoetig ⟨true, true, false, 30000000, 90000000⟩ ⟨2026, 1, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Ihre steirische Gemeinde will einem Verein 100 Euro als Darlehen geben. Braucht das die Genehmigung der
    Aufsichtsbehörde?
    **Antwort:** Ja. In der Steiermark gibt es für das Gewähren eines solchen Darlehens keine Freigrenze. Anders ist es, wenn die
    Gemeinde selbst ein kleines Darlehen aufnimmt und die Raten den Haushalt nicht gefährden. -/
theorem frage_stmk_darlehen_an_verein :
    AustrianLawLean.StmkGO.Haushalt.genehmigungNoetig (.darlehensGewaehrung 10000) ⟨1000000000, 0, 0⟩ ⟨2026, 3, 1⟩ = some .ja ∧
      AustrianLawLean.StmkGO.Haushalt.genehmigungNoetig (.darlehensAufnahme 10000 .ja) ⟨1000000000, 0, 0⟩ ⟨2026, 3, 1⟩ = some .nein := by
  decide +kernel

/-- **Frage:** Ihre steirische Gemeinde hat noch keinen Voranschlag und hat im ersten Vierteljahr 70 000 der 100 000 Euro
    Kassenstärker genutzt. Stehen Ihnen im zweiten Vierteljahr noch 30 000 Euro zur Verfügung?
    **Antwort:** Ja. In der Steiermark dürfen Sie dann nur den noch nicht genutzten Teil verwenden. -/
theorem frage_stmk_zweites_viertel :
    AustrianLawLean.StmkGO.Haushalt.verfuegbar 2 10000000 7000000 ⟨2026, 4, 2⟩ = some 3000000 := by decide +kernel

/-- **Frage:** Ihre burgenländische Gemeinde hat 600 000 Euro veranschlagte Einzahlungen ohne Investitionsprojekte. Der
    Gemeinderat hat 150 000 Euro Kassenkredit beschlossen. Bleibt das in der Höchstgrenze?
    **Antwort:** Nein. Im Burgenland dürfen alle Kassenkredite zusammen höchstens ein Sechstel betragen, hier also 100 000 Euro. -/
theorem frage_bgld_kassenkredit :
    AustrianLawLean.BgldGO.Haushalt.kassenkreditGrenzeEingehalten 15000000 60000000 true false false ⟨2026, 1, 1⟩ = some false ∧
      AustrianLawLean.BgldGO.Haushalt.kassenkreditGrenzeEingehalten 10000000 60000000 true false false ⟨2026, 1, 1⟩ = some true := by
  decide +kernel

/-- **Frage:** Ihre burgenländische Gemeinde ist in der Haushaltskonsolidierung und hat am 1. März 2026 ein Darlehen für laufende
    Ausgaben aufgenommen. Darf sie das nächste am 1. März 2031 aufnehmen?
    **Antwort:** Offen. Im Burgenland ist dann innerhalb von fünf Jahren nur ein Darlehen erlaubt. Ob der fünfte Jahrestag noch
    dazu zählt, sagt das Gesetz nicht. -/
theorem frage_bgld_zweites_darlehen :
    AustrianLawLean.BgldGO.Haushalt.fuenfjahresgrenzeEingehalten ⟨2026, 3, 1⟩ ⟨2031, 3, 1⟩ ⟨2026, 3, 1⟩ = some .offen := by
  decide +kernel

end AustrianLawLean.Fragen.Gemeindehaushalt
