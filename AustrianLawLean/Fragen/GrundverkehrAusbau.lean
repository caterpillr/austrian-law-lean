import AustrianLawLean.BglGVG.Erwerber
import AustrianLawLean.BglGVG.Zwangsversteigerung
import AustrianLawLean.KGVG.Erwerber
import AustrianLawLean.KGVG.Zwangsversteigerung
import AustrianLawLean.NoeGVG.Erwerber
import AustrianLawLean.NoeGVG.Zwangsversteigerung
import AustrianLawLean.OoeGVG.Erwerber
import AustrianLawLean.OoeGVG.Zwangsversteigerung

/-!
# Fragen: Wer darf Äcker und Wald kaufen? (Burgenland, Kärnten, Niederösterreich, Oberösterreich)

Beispielfragen an die Module `Erwerber` und `Zwangsversteigerung` der vier Länder. Die Antworten gelten im Modell (siehe
Dateikopf der Module) und für die heute geltende Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GrundverkehrAusbau

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrNeutermin (Neutermin)

/-! ## Oberösterreich -/

open AustrianLawLean.OoeGVG.Erwerber in
/-- **Frage:** Sie kaufen in Oberösterreich 6.000 Quadratmeter Wiese und wollen sie nicht selbst bewirtschaften. Wird
    das bekannt gemacht, damit andere mitbieten können?
    **Antwort:** Ja, in Oberösterreich ab mehr als 5.000 Quadratmetern, wenn keine Ausnahme greift. Für nahe
    Angehörige gilt das nicht. Die Behörde darf außerdem absehen, wenn sie den Kauf ohnehin versagen oder aus
    überwiegendem Interesse genehmigen wird. -/
theorem ooe_bekanntmachung : bekanntmachungNoetig ⟨2026, 6, 1⟩ ⟨6000, false, false, false⟩ .nein .nein = some .ja
    ∧ bekanntmachungNoetig ⟨2026, 6, 1⟩ ⟨6000, true, false, false⟩ .nein .nein = some .nein := by decide

open AustrianLawLean.OoeGVG.Erwerber in
/-- **Frage:** Sie sind Österreicherin oder Österreicher und übernehmen in Oberösterreich 40 Prozent an einer GmbH, der
    ein Acker gehört, ohne damit die Mehrheit zu erlangen. Brauchen Sie dafür eine Genehmigung der Grundverkehrsbehörde?
    **Antwort:** Nein, in Oberösterreich kommt es darauf an, ob Sie die Anteilsmehrheit erlangen. -/
theorem ooe_minderheit : anteilsgenehmigung ⟨2026, 6, 1⟩ ⟨.gmbh, true, false, 30000, 1, 1⟩ .ja .nein = some .nein := by decide

/-! ## Burgenland -/

open AustrianLawLean.BglGVG.Erwerber in
/-- **Frage:** Sie kaufen im Burgenland nur einen kleinen Anteil an einer GmbH, der Weingärten gehören. Braucht das
    eine Genehmigung?
    **Antwort:** Ja, im Burgenland nennt das Gesetz keine Mindestbeteiligung. Ausnahmen, etwa unter Angehörigen,
    bleiben möglich. -/
theorem bgld_anteil : anteilGenehmigungspflichtig ⟨2026, 6, 1⟩ .gmbh true false = some true := by decide

open AustrianLawLean.BglGVG.Erwerber in
/-- **Frage:** Sie kaufen im Burgenland einen Acker von Ihrem Bruder, der eigene Kinder hat, sind also nicht sein
    unmittelbarer gesetzlicher Erbe. Sind Sie als Angehöriger
    sicher von der Genehmigung befreit?
    **Antwort:** Nicht sicher, das Gesetz im Burgenland lässt sich so und so lesen. Vielleicht gilt die Befreiung nur,
    wenn man auch unmittelbar gesetzlicher Erbe ist. Fragen Sie bei der Behörde nach. -/
theorem bgld_bruder : angehoerigenAusnahme ⟨2026, 6, 1⟩ .ersteGruppe false = some .offen := by decide

open AustrianLawLean.BglGVG.Zwangsversteigerung in
/-- **Frage:** Sie waren im Burgenland bei einer Zwangsversteigerung die meistbietende Person, zum zweiten Termin
    kommt niemand. Bekommen Sie den Acker von selbst?
    **Antwort:** Nein, im Burgenland wird der Zuschlag erst auf Ihren Antrag wirksam. Das gilt, wenn Sie den
    Genehmigungsantrag nach dem ersten Termin rechtzeitig gestellt haben. -/
theorem bgld_zweiter_termin :
    neutermin ⟨2026, 6, 1⟩ true false false false = some .zuschlagErstenNurAufAntrag := by decide

/-! ## Niederösterreich -/

open AustrianLawLean.NoeGVG.Erwerber in
/-- **Frage:** Sie wollen in Niederösterreich Landwirt werden, haben schon auf Höfen gearbeitet, aber keine
    landwirtschaftliche Ausbildung, und führen noch keinen Betrieb. Zählen Sie als Landwirt?
    **Antwort:** Nein, in Niederösterreich braucht es dafür Ausbildung und praktische Tätigkeit. -/
theorem noe_ohne_ausbildung :
    landwirt ⟨2026, 6, 1⟩ true .nein .nein .ja .nein .ja = some .nein := by decide

open AustrianLawLean.NoeGVG.Erwerber in
/-- **Frage:** Sie nutzen in Niederösterreich ein Feld schon, bevor die Genehmigung da ist, und schaden damit den
    Zielen des Grundverkehrs. Kann die Behörde die Nutzung verbieten, auch ohne Strafe?
    **Antwort:** Ja, in Niederösterreich muss die Behörde dann ein Nutzungsverbot aussprechen. -/
theorem noe_nutzungsverbot : nutzungsverbot ⟨2026, 6, 1⟩ true .ja = some .ja := by decide

/-! ## Kärnten -/

open AustrianLawLean.KGVG.Erwerber in
/-- **Frage:** Sie wollen in Kärnten Landwirt werden, haben schon auf Höfen gearbeitet, aber keine
    landwirtschaftliche Ausbildung. Genügt das?
    **Antwort:** Ja, in Kärnten genügt praktische Tätigkeit oder fachliche Ausbildung. Sie müssen damit die nötigen
    Fähigkeiten haben und so wirtschaften wollen. -/
theorem ktn_praxis_genuegt : landwirt ⟨2026, 6, 1⟩ .nein .nein .ja .ja .nein = some .ja := by decide

open AustrianLawLean.KGVG.Erwerber in
/-- **Frage:** Ist Ihre Cousine in Kärnten im Grundverkehr eine Angehörige, Ihr Lebensgefährte aber nicht?
    **Antwort:** Ja, in Kärnten zählt das Gesetz Verwandte bis zum vierten Grad auf. Lebensgefährten nennt es nicht.
    -/
theorem ktn_cousine : angehoerig ⟨2026, 6, 1⟩ (.seitenlinie 4) = some true
    ∧ angehoerig ⟨2026, 6, 1⟩ .lebensgefaehrte = some false := by decide

open AustrianLawLean.KGVG.Zwangsversteigerung in
/-- **Frage:** Sie waren in Kärnten bei einer Zwangsversteigerung die meistbietende Person, haben Ihren Antrag
    rechtzeitig gestellt, und niemand bewirbt sich für den zweiten Termin. Wird Ihr Zuschlag wirksam?
    **Antwort:** Ja, in Kärnten hat das Gericht Ihren Zuschlag dann für wirksam zu erklären. -/
theorem ktn_zweiter_termin : neutermin ⟨2026, 6, 1⟩ false false false false = some .zuschlagErstenWirksam := by decide

end AustrianLawLean.Fragen.GrundverkehrAusbau
