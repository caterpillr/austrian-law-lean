import AustrianLawLean.BglGVG.Auslaender
import AustrianLawLean.KGVG.Auslaender
import AustrianLawLean.NoeGVG.Auslaender
import AustrianLawLean.OoeGVG.Auslaender

/-!
# Fragen: Grundstückskauf durch Ausländer (Burgenland, Kärnten, Niederösterreich, Oberösterreich)

Beispielfragen an die Module `BglGVG/Auslaender`, `KGVG/Auslaender`, `NoeGVG/Auslaender` und `OoeGVG/Auslaender`. Die
Antworten gelten im Modell (siehe Dateikopf der Module), für die heute geltende Fassung und für die Regeln über
ausländische Erwerber; andere Genehmigungen, etwa für Ackerland, bleiben unberührt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GrundverkehrAuslaender

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Oberösterreich -/

open AustrianLawLean.OoeGVG.Auslaender in
/-- **Frage:** Sie sind Deutsche und kaufen 2026 in Oberösterreich eine Wohnung. Brauchen Sie dafür eine Genehmigung als
    Ausländerin?
    **Antwort:** Nein. In Oberösterreich gilt die Ausländerregel für Angehörige der EU nicht. -/
theorem ooe_deutsche : genehmigungNoetig ⟨2026, 3, 2⟩ ⟨.mensch false, true, none, false, .offen⟩
    ⟨.eigentum, .baugrund, true, true, false, false, false, false⟩ = some .nein := by decide +kernel

open AustrianLawLean.OoeGVG.Auslaender in
/-- **Frage:** Sie sind US-Bürger ohne gleichstellenden Staatsvertrag und wollen 2026 in Oberösterreich eine Wohnung
    kaufen. Brauchen Sie eine Genehmigung?
    **Antwort:** Ja. In Oberösterreich muss sie erteilt werden, wenn auch ein Österreicher so kaufen dürfte. Außerdem
    dürfen weder kulturelle, sozial- oder staatspolitische Interessen noch Ordnung und Sicherheit leiden. -/
theorem ooe_usa : genehmigungNoetig ⟨2026, 3, 2⟩ ⟨.mensch false, false, none, false, .nein⟩
    ⟨.eigentum, .baugrund, true, true, false, false, false, false⟩ = some .ja
    ∧ anspruchAufGenehmigung .ja .nein .nein = .ja := by decide +kernel

/-! ## Burgenland -/

open AustrianLawLean.BglGVG.Auslaender in
/-- **Frage:** Sie sind Staatsangehörige eines Drittstaats, leben seit genau zehn Jahren legal in Österreich und kaufen
    ein Baugrundstück im Burgenland. Kann das genehmigt werden, obwohl kein Interesse des Landes besteht?
    **Antwort:** Ja. Im Burgenland steht die Ausländerregel dann nicht entgegen, wenn kein staatspolitisches und kein
    wichtiges öffentliches Interesse leidet. Fehlt am Tag der Entscheidung auch nur ein Tag zu den zehn Jahren, lautet
    die Antwort Nein. -/
theorem bgld_zehn_jahre : nichtEntgegen11 ⟨2026, 3, 2⟩ ⟨2026, 3, 2⟩ ⟨.nein, .nein, some ⟨2016, 3, 2⟩, .nein⟩ = some .ja
    ∧ nichtEntgegen11 ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨.nein, .nein, some ⟨2016, 3, 2⟩, .nein⟩ = some .nein := by decide +kernel

open AustrianLawLean.BglGVG.Auslaender in
/-- **Frage:** Sie sind Staatsbürger eines Drittstaats und kaufen 2026 gemeinsam mit Ihrer österreichischen Ehefrau ein
    Haus im Burgenland. Brauchen Sie die Ausländergenehmigung?
    **Antwort:** Nein. Im Burgenland entfällt sie beim gemeinsamen Erwerb mit einem österreichischen Ehegatten. -/
theorem bgld_ehepaar : genehmigungNoetig ⟨2026, 3, 2⟩ ⟨.mensch false, false, .nein⟩ true ⟨.fremd, false, false, true⟩
    = some .nein := by decide +kernel

/-! ## Kärnten -/

open AustrianLawLean.KGVG.Auslaender in
/-- **Frage:** Sie sind Staatsbürger eines Drittstaats ohne gleichstellenden Staatsvertrag und mieten 2026 in Kärnten
    für genau drei Jahre eine Wohnung. Brauchen Sie die Ausländergenehmigung?
    **Antwort:** Nein. In Kärnten braucht ein gewöhnlicher Mietvertrag sie erst, wenn er länger als drei Jahre
    dauert. -/
theorem ktn_miete : genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨false, none, false, .nein⟩ (.bestand (some (36, 0)))
      musterAusnahmen = some .nein
    ∧ genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨false, none, false, .nein⟩ (.bestand (some (36, 1)))
      musterAusnahmen = some .ja := by decide +kernel

open AustrianLawLean.KGVG.Auslaender in
/-- **Frage:** Sie sind Drittstaatsangehörige, haben in Kärnten schon eine Wohnung und wollen dort eine zweite für Ihren
    Sohn kaufen. Bekommen Sie die Genehmigung, wenn Sie seit fünf Jahren den Hauptwohnsitz in Österreich haben?
    **Antwort:** Ja. In Kärnten geht das, wenn die Nutzung zur Widmung passt und kein Wegzug zu erwarten ist. Fehlt beim
    Vertrag auch nur ein Tag zu den fünf Jahren, hilft dieser Grund nicht. -/
theorem ktn_zweite_wohnung : zuGenehmigen ⟨2026, 3, 2⟩ ⟨.ja, true, false, some ⟨2021, 3, 2⟩, .ja, .nein, .nein, false⟩
      = some .ja
    ∧ zuGenehmigen ⟨2026, 3, 2⟩ ⟨.ja, true, false, some ⟨2021, 3, 3⟩, .ja, .nein, .nein, false⟩ = some .nein := by
  decide +kernel

/-! ## Niederösterreich -/

open AustrianLawLean.NoeGVG.Auslaender in
/-- **Frage:** Sie sind US-Bürger ohne gleichstellendes Recht und mieten 2026 in Niederösterreich eine Wohnung mit einem
    gewöhnlichen Mietvertrag. Brauchen Sie eine Genehmigung der Landesregierung?
    **Antwort:** Nein. In Niederösterreich ist das anders, wenn der Vertrag Sie wie eine Eigentümerin oder
    Wohnberechtigte stellt. Dasselbe gilt, wenn er denselben wirtschaftlichen Zweck erreicht wie ein Kauf, ein
    Wohnrecht oder ein Baurecht. -/
theorem noe_miete : genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨.nein, .nein, false, false⟩ .anderes .nein fremd
      = some .nein
    ∧ genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨.nein, .nein, false, false⟩ .nutzungsrecht .nein fremd = some .ja
    ∧ genehmigungNoetig ⟨2026, 3, 2⟩ (.mensch false) ⟨.nein, .nein, false, false⟩ .anderes .ja fremd = some .ja := by
  decide +kernel

open AustrianLawLean.NoeGVG.Verfahren in
/-- **Frage:** Sie sind Drittstaatsangehörige mit neun Jahren Hauptwohnsitz in Österreich und wollen allein ein Haus in
    Niederösterreich kaufen. Kann das ohne ein Interesse des Landes oder einer Gemeinde genehmigt werden?
    **Antwort:** Nein. In Niederösterreich braucht es dann mindestens zehn Jahre Hauptwohnsitz in Österreich. -/
theorem noe_neun_jahre : keinHindernisParagraph19 ⟨.nein, 0, false, .nein, 9⟩ = .nein := by decide

end AustrianLawLean.Fragen.GrundverkehrAuslaender
