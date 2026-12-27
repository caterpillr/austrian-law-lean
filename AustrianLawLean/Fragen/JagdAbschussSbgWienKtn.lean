import AustrianLawLean.SbgJagdG.Abschuss
import AustrianLawLean.SbgJagdG.Verbote
import AustrianLawLean.WrJagdG.Abschuss
import AustrianLawLean.WrJagdG.Verbote
import AustrianLawLean.KtnJG.Abschuss
import AustrianLawLean.KtnJG.Verbote
import AustrianLawLean.StGB.Jagdrecht

/-!
# Fragen: Abschussplan und Jagdverbote in Salzburg, Wien und Kärnten

Beispielfragen an die Module `Abschuss` und `Verbote` der Jagdgesetze von Salzburg, Wien und Kärnten. Die Antworten gelten mit den
im Dateikopf der Module genannten Annahmen. Die Salzburger Antworten setzen voraus, dass keine Maßnahmengebietsverordnung nach § 58a abweicht.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JagdAbschussSbgWienKtn

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Salzburg -/

open SbgJagdG.Abschuss in
/-- **Frage:** Sie sind in Salzburg Jagdinhaber und haben am Ende der Schusszeit leicht fahrlässig ein Reh weniger erlegt als vorgeschrieben.
    Ist das eine Verwaltungsübertretung?
    **Antwort:** Nein. Bei leichter Fahrlässigkeit ist in Salzburg nach dem Gesetz beim verfehlten Mindestabschuss nur beim Rotwild und erst nach drei Jahren etwas strafbar.
    Dass auch die allgemeine Strafbestimmung nicht greift, hat der Verwaltungsgerichtshof zu einer früheren Fassung gesagt. -/
theorem frage_sbg_reh_leicht : mindestStrafbar ⟨2026, 12, 31⟩ .leicht false ⟨10, 9⟩ none nein = some nein := by decide

open SbgJagdG.Abschuss in
/-- **Frage:** Sie sind in Salzburg zur Jagd berechtigt und sehen am 1. Mai, in der Schonzeit, ein augenscheinlich krankes Reh.
    Verstoßen Sie gegen die Schonzeit, wenn Sie es erlegen?
    **Antwort:** Nein, in Salzburg ist augenscheinlich krankes Wild auch in der Schonzeit zu erlegen. Melden Sie die Erlegung sofort mit den
    näheren Umständen dem Hegemeister. Bei Seuchenverdacht melden Sie sie auch der Jagdbehörde. Wer nur spazieren geht und kein Jagdrecht
    hat, darf nicht schießen. -/
theorem frage_sbg_krankes_reh :
    mussErlegen ⟨2026, 5, 1⟩ ⟨false, false, true⟩ = some true ∧ schonzeitVerstoss ⟨2026, 5, 1⟩ .reh true false true = some false ∧
    notfallMeldeStellen ⟨2026, 5, 1⟩ false = some [.hegemeister] ∧
    notfallMeldeStellen ⟨2026, 5, 1⟩ true = some [.hegemeister, .jagdbehoerde] ∧
    StGB.Jagdrecht.tatbestand137 { fremdesJagdOderFischereirecht := ja, handlung := ja, vorsatz := ja } = ja := by
  decide

open SbgJagdG.Abschuss in
/-- **Frage:** Müssen Sie 2026 in Salzburg in einer Rotwild-Kernzone einen Jährling (einjährigen Rothirsch) als Grünvorlage zeigen?
    **Antwort:** Nein, in Salzburg kommen die Jährlinge erst mit 1. Jänner 2027 dazu. -/
theorem frage_sbg_jaehrling_2026 :
    gruenvorlageNoetig ⟨2026, 10, 1⟩ .jaehrling true false none = some nein ∧
    gruenvorlageNoetig ⟨2027, 10, 1⟩ .jaehrling true false none = some ja := by decide +kernel

open SbgJagdG.Verbote in
/-- **Frage:** Dürfen Sie in Salzburg bei Nacht einen Rehbock erlegen, zwei Stunden nach Sonnenuntergang und lange vor Sonnenaufgang?
    **Antwort:** Nein, in Salzburg gehört Rehwild nicht zu den Arten, die vom Nachtverbot ausgenommen sind. -/
theorem frage_sbg_nachts_reh : nachtjagdVerboten ⟨2026, 7, 1⟩ ⟨true, false, false, true⟩ 120 300 = some ja := by decide

/-! ## Wien -/

open WrJagdG.Abschuss in
/-- **Frage:** Sie schießen in Wien weniger Rehe, als der genehmigte Abschussplan vorsieht, und begründen das dem Magistrat. Ist das
    verboten?
    **Antwort:** Nein, in Wien ist verlangt, den Plan einzuhalten oder die Nichteinhaltung zu begründen. -/
theorem frage_wien_begruendung : planVerstoss ⟨2026, 10, 1⟩ true true = some false := by decide

open WrJagdG.Abschuss in
/-- **Frage:** Ihr Abschussplan in Wien ist noch nicht genehmigt. Dürfen Sie auf Grund dieses Plans schon ein Reh erlegen?
    **Antwort:** Nein, in Wien ist vor der Genehmigung ein Abschuss untersagt. -/
theorem frage_wien_vor_genehmigung :
    planpflichtig ⟨2026, 5, 1⟩ .rehwild false = some true ∧ vorGenehmigungVerboten ⟨2026, 5, 1⟩ false = some true := by decide

open WrJagdG.Verbote in
/-- **Frage:** Sie sind in Wien zur Jagd berechtigt. Verbietet die Nacht, dass Sie einen Fuchs erlegen?
    **Antwort:** Nein, in Wien ist Raubwild vom Nachtverbot ausgenommen. Über Schonzeit, Ort und Waffe sagt das nichts. -/
theorem frage_wien_fuchs_nachts : nachtjagdVerboten ⟨2026, 7, 1⟩ true false 200 200 = some nein := by decide

/-! ## Kärnten -/

open KtnJG.Abschuss in
/-- **Frage:** Der Abschussplan wurde in Kärnten erst am 29. April 2026 zur Post gegeben. Sie hatten 10 Stück beantragt, der Bescheid nennt
    14. Müssen Sie nach dem 1. Mai 14 Stück erlegen?
    **Antwort:** Nein, in Kärnten gilt dann der beantragte Abschuss von 10 Stück. -/
theorem frage_ktn_zustellung : durchzufuehrend 2026 (some ⟨2026, 4, 29⟩) 10 14 = some 10 := by decide

open KtnJG.Verbote in
/-- **Frage:** Ist in Kärnten ein beheizbarer Hochsitz mit 3 m² Bodenfläche strafbar, wenn die Behörde noch nichts angeordnet hat?
    **Antwort:** Offen. In Kärnten widerspricht der Hochsitz dem Verbot. Eine Strafe erst nach einem nicht befolgten Bescheid hat der
    Verwaltungsgerichtshof zur früheren Fassung nur für nicht halb offene Hochsitze angenommen. Ob das auch für Größe und Heizung gilt, ist
    offen. -/
theorem frage_ktn_hochsitz :
    hochsitzVerstoss ⟨2026, 1, 1⟩ ⟨true, 30000, none, true⟩ = some ja ∧
    hochsitzStrafbar ⟨2026, 1, 1⟩ ⟨true, 30000, none, true⟩ false = some offen := by decide

open KtnJG.Verbote in
/-- **Frage:** Dürfen Sie in Kärnten ein 13-jähriges Kind als Treiber mitnehmen?
    **Antwort:** Nein, in Kärnten dürfen Personen unter 14 Jahren nicht als Treiber verwendet werden. -/
theorem frage_ktn_treiber : treiberVerboten ⟨2026, 11, 1⟩ ⟨2013, 5, 1⟩ = some true := by decide +kernel

end AustrianLawLean.Fragen.JagdAbschussSbgWienKtn
