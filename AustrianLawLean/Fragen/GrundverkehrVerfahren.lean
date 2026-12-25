import AustrianLawLean.BglGVG.Verfahren
import AustrianLawLean.KGVG.Verfahren
import AustrianLawLean.NoeGVG.Verfahren
import AustrianLawLean.OoeGVG.Verfahren

/-!
# Fragen: Fristen und Versteigerung im Grundverkehr (Burgenland, Kärnten, Niederösterreich, Oberösterreich)

Beispielfragen an die Module `BglGVG/Verfahren`, `KGVG/Verfahren`, `NoeGVG/Verfahren` und `OoeGVG/Verfahren`. Die
Antworten gelten im Modell (siehe Dateikopf der Module) und für die heute geltende Fassung. Keine Rechtsauskunft. Siehe
README.
-/

namespace AustrianLawLean.Fragen.GrundverkehrVerfahren

open AustrianLawLean.Grundlagen.Wertung

/-! ## Burgenland -/

open AustrianLawLean.BglGVG.Verfahren in
/-- **Frage:** Sie haben am 12. Jänner 2026 im Burgenland einen Acker gekauft. Reicht es, wenn Sie die Genehmigung
    am 14. April 2026 beantragen?
    **Antwort:** Nein, im Burgenland war die Frist von drei Monaten spätestens am 13. April abgelaufen. Der Kauf
    wird dadurch allein nicht unwirksam, aber Sie können bis zu 730 Euro Strafe bekommen. Unwirksam wird er, wenn
    die Behörde Sie auffordert und Sie den Antrag dann nicht binnen vier Wochen stellen. -/
theorem bgld_antrag_zu_spaet : binnenDreiMonaten ⟨2026, 1, 12⟩ ⟨2026, 4, 14⟩ = some .nein ∧ gebunden .ausstehend = true
    ∧ hoechststrafeEuro .fristversaeumnis = 730 ∧ unwirksamNachAufforderung ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = some .ja := by
  decide +kernel

open AustrianLawLean.BglGVG.Verfahren in
/-- **Frage:** Sie haben im Burgenland als meistbietende Person nach dem Zuschlag die Genehmigung beantragt. Der
    Antrag ist am 2. März 2026 eingelangt, heute ist der 3. August 2026. Darf die Behörde jetzt noch ablehnen?
    **Antwort:** Nein, im Burgenland darf sie das nur bis vier Monate nach dem Einlangen. -/
theorem bgld_versagung_zu_spaet : versagungZulaessig ⟨2026, 3, 2⟩ ⟨2026, 8, 3⟩ = some .nein := by decide +kernel

/-! ## Kärnten -/

open AustrianLawLean.KGVG.Verfahren in
/-- **Frage:** Sie bieten in Kärnten als Eigentümer eines Nachbarbetriebs, der mehr Land braucht, für einen Acker
    mit. Er ist 100 000 Euro wert, vereinbart sind 130 000 Euro. Müssen Sie die 130 000 Euro bieten?
    **Antwort:** Nein, in Kärnten genügen 110 000 Euro. Das ist der Wert des Ackers und zehn Prozent dazu. -/
theorem ktn_preisgrenze : anbotPreisCent 10000000 13000000 = 11000000 := by decide

open AustrianLawLean.KGVG.Verfahren in
/-- **Frage:** Sie haben am 1. September 2026 in Kärnten die Genehmigung für die neue Versteigerung beantragt,
    rechtzeitig nach deren Bekanntmachung. Am 28. Oktober 2026 gibt es noch keine Entscheidung. Gilt die Genehmigung
    als erteilt?
    **Antwort:** Ja, in Kärnten sind die acht Wochen für die Entscheidung dann abgelaufen. -/
theorem ktn_schweigen : giltAlsErteilt ⟨2026, 9, 1⟩ ⟨2026, 10, 28⟩ = some .ja := by decide +kernel

open AustrianLawLean.KGVG.Verfahren in
/-- **Frage:** Sie haben in Kärnten den vollständigen Antrag am 2. Februar 2026 eingebracht. Bis 4. August 2026 hat
    die Behörde nicht entschieden. Gilt Ihr Kauf als genehmigt?
    **Antwort:** Ja, in Kärnten gilt ein Kauf nach sechs Monaten ohne Entscheidung als genehmigt. -/
theorem ktn_sechs_monate : giltAlsGenehmigt ⟨2026, 2, 2⟩ ⟨2026, 8, 4⟩ = some .ja := by decide +kernel

/-! ## Niederösterreich -/

open AustrianLawLean.NoeGVG.Verfahren in
/-- **Frage:** Sie haben nicht die österreichische Staatsbürgerschaft und sind seit neun Jahren verheiratet. Sie
    kaufen in Niederösterreich eine Wohnung von Ihrem Ehepartner. Ist der Kauf genehmigungsfrei, wenn keine andere
    Ausnahme passt?
    **Antwort:** Nein, in Niederösterreich muss die Ehe dafür mindestens zehn Jahre bestehen. -/
theorem noe_ehe_neun_jahre : genehmigungsfrei18 ⟨false, some 9, false, none, ⟨2026, 6, 1⟩, false, false, false⟩ = false := by decide

open AustrianLawLean.NoeGVG.Verfahren in
/-- **Frage:** Sie haben in Niederösterreich ein Grundstück gekauft, und der Kauf wurde öffentlich bekanntgemacht.
    Niemand hat Kaufinteresse angemeldet, die Bezirksbauernkammer hat nichts dazu gesagt, und nichts spricht
    offensichtlich gegen den Kauf. Muss die Behörde ihn genehmigen?
    **Antwort:** Ja, in Niederösterreich muss sie ihn dann genehmigen. -/
theorem noe_ohne_meldung : nachEingang false false .nein = .genehmigen := by decide

/-! ## Oberösterreich -/

open AustrianLawLean.OoeGVG.Verfahren in
/-- **Frage:** Sie wollen Ihrem Sohn in Oberösterreich ein Baugrundstück als Freizeitwohnsitz übertragen, in einem
    Gebiet, in dem solche Wohnsitze eingeschränkt sind. Sie sind seit neun Jahren Eigentümer. Fällt das unter die
    Ausnahme für nahe Angehörige? Es ist kein Zweitwohnungsgebiet, und das Grundstück wurde nicht fünf Jahre nur zur
    Freizeit genutzt.
    **Antwort:** Nein, in Oberösterreich müssen Sie dafür mindestens zehn Jahre Eigentümer gewesen sein. Ob die
    Behörde es trotzdem genehmigen kann, ist damit nicht gesagt. -/
theorem ooe_sohn_neun_jahre : ausgenommen ⟨false, true, true, 9, false⟩ = false := by decide

open AustrianLawLean.OoeGVG.Verfahren in
/-- **Frage:** Sie haben in Oberösterreich der Grundverkehrsbehörde eine verlangte Auskunft nicht gegeben. Kann die
    Strafe 36 000 Euro erreichen?
    **Antwort:** Nein, in Oberösterreich sind es dafür höchstens 3 600 Euro. Anders ist es, wenn Sie zur Umgehung
    des Gesetzes falsche oder unvollständige Angaben gemacht haben. -/
theorem ooe_auskunft : hoechststrafeEuro .auskunft = 3600 ∧ hoechststrafeEuro .unrichtigeAngaben = 36000 := by decide

end AustrianLawLean.Fragen.GrundverkehrVerfahren
