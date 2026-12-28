import AustrianLawLean.BgldJagdG.Jagdausschuss
import AustrianLawLean.BgldJagdG.Pachtbetrag
import AustrianLawLean.BgldJagdG.Versteigerung
import AustrianLawLean.BgldJagdG.Jagdschutz

/-!
# Fragen: Jagdgenossenschaft, Pachtgeld, Versteigerung und Jagdschutz im Burgenland

Beispielfragen an die Module `Jagdausschuss`, `Pachtbetrag`, `Versteigerung` und `Jagdschutz` des Burgenländischen Jagdgesetzes 2017. Die
Antworten gelten für das Burgenland und mit den im Dateikopf der Module genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JagdBurgenlandOrganisation

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Jagdgenossenschaft und Jagdausschuss -/

open BgldJagdG.Jagdausschuss in
/-- **Frage:** Ihnen gehören im Burgenland 12 Hektar in einem Genossenschaftsjagdgebiet. Haben Sie bei der Wahl des Jagdausschusses mehr als
    vier Stimmen?
    **Antwort:** Ja. Sie haben sechs Stimmen, wenn auf Ihrem Grund gejagt werden darf. Mit genau 10 Hektar wären es vier. -/
theorem frage_stimmen_zwoelf_hektar : stimmen 120000 = 6 ∧ stimmen 100000 = 4 := by decide

open BgldJagdG.Jagdausschuss in
/-- **Frage:** Sie wollen im Burgenland die Wahl des Jagdausschusses anfechten. Das Ergebnis wurde am 4. März 2030 verlautbart. Reicht es, wenn
    Ihr Schreiben am 19. März beim Gemeindeamt ankommt?
    **Antwort:** Offen, wenn Sie es bis 18. März zur Post gegeben haben. Haben Sie es später aufgegeben oder selbst abgegeben, ist es zu spät.
    Geben Sie es besser bis 18. März beim Gemeindeamt ab. -/
theorem frage_wahlanfechtung_bgld_jagd :
    anfechtungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 19⟩ (some ⟨2030, 3, 18⟩) = some offen ∧
    anfechtungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 19⟩ none = some nein ∧
    anfechtungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 18⟩ none = some ja := by
  decide +kernel

open BgldJagdG.Jagdausschuss in
/-- **Frage:** Sie sitzen im Burgenland in einem Jagdausschuss mit sieben Mitgliedern. Neben dem Vorsitz sind drei Mitglieder gekommen. Ist der
    Ausschuss beschlussfähig?
    **Antwort:** Offen. Das Gesetz verlangt außer dem Vorsitz mindestens die Hälfte der Mitglieder. Das kann drei oder vier weitere Personen
    bedeuten. -/
theorem frage_beschlussfaehig_bgld_jagd : beschlussfaehig 7 3 = some offen := by decide

/-! ## Pachtgeld -/

open BgldJagdG.Pachtbetrag in
/-- **Frage:** Sie haben im Burgenland Grund in einer verpachteten Genossenschaftsjagd. Die sechs Monate zum Abholen Ihres Pachtgelds sind seit
    einem Monat vorbei. Können Sie es noch holen?
    **Antwort:** Verlassen Sie sich nicht darauf. Was nicht rechtzeitig abgeholt wird, verfällt an die Jagdgenossenschaft. Eine Verlängerung um
    bis zu drei Monate müssen Sie bei der Bezirksverwaltungsbehörde beantragen, am besten vor Ablauf. Dafür brauchen Sie einen wichtigen Grund. -/
theorem frage_anteil_beheben :
    behebbar ⟨2030, 3, 4⟩ ⟨2030, 10, 4⟩ 0 false = some nein ∧ behebbar ⟨2030, 3, 4⟩ ⟨2030, 10, 4⟩ 3 false = some offen ∧
    behebbar ⟨2030, 3, 4⟩ ⟨2030, 10, 4⟩ 3 true = some ja := by decide +kernel

open BgldJagdG.Pachtbetrag in
/-- **Frage:** Ihr Jagdausschuss im Burgenland will das Pachtgeld für Wege verwenden statt es zu verteilen. Am 1. März stimmen vier von sechs
    abgegebenen Stimmen dafür, niemand widerspricht. Reicht das?
    **Antwort:** Ja, wenn der Ausschuss richtig eingeladen war und genug Mitglieder teilgenommen haben. Es genügen zwei Drittel der abgegebenen
    Stimmen. Auch der Zweck muss nach dem Gesetz erlaubt sein. -/
theorem frage_pachtgeld_wege :
    andereVerwendung ⟨2030, 3, 1⟩ ⟨2030, 1, 10⟩ nein 4 6 7 0 100 = some ja := by decide +kernel

open BgldJagdG.Pachtbetrag in
/-- **Frage:** Sie verlieren im Burgenland Ihre Jagdpacht durch eigenes Verschulden. Die Jagd wird danach im freien Übereinkommen neu verpachtet.
    Müssen Sie auch den entgangenen Pachtbetrag zahlen?
    **Antwort:** Nein. Für den Ausfall haften Sie dann nicht. Die Kosten bis zur Neuverpachtung müssen Sie nach dem Wortlaut wohl tragen. -/
theorem frage_ausfall : (haftungNachAufloesung true true 500 900).ausfall = 0 ∧ (haftungNachAufloesung true true 500 900).kosten = 500 := by
  decide

/-! ## Versteigerung -/

open BgldJagdG.Versteigerung in
/-- **Frage:** Bei der Versteigerung einer Genossenschaftsjagd im Burgenland bieten Sie am meisten. Das Leggeld haben Sie aber nicht erlegt.
    Bekommen Sie den Zuschlag?
    **Antwort:** Nein. Ohne Leggeld zählt Ihr Gebot nicht. Den Zuschlag bekommt das höchste Gebot, das zählt. -/
theorem frage_leggeld : zuschlag 1000 [⟨5000, true, false⟩, ⟨1200, true, true⟩] = some 1200 := by decide

open BgldJagdG.Versteigerung in
/-- **Frage:** Sie sitzen im Burgenland im Jagdausschuss. Die Behörde hat die freihändige Verpachtung schon zum zweiten Mal aufgehoben. Darf der
    Ausschuss noch einmal freihändig verpachten?
    **Antwort:** Nein. Dann muss die Jagd öffentlich versteigert werden. -/
theorem frage_zweite_aufhebung : neuerFreihaendigerBeschluss 2 ⟨2030, 3, 4⟩ ⟨2030, 3, 5⟩ = some nein := by decide +kernel

/-! ## Jagdschutz -/

open BgldJagdG.Jagdschutz in
/-- **Frage:** Ihr wildernder Hund ist im Burgenland 150 Meter vom nächsten Haus entfernt. Darf ein Jagdschutzorgan ihn erschießen?
    **Antwort:** Offen. Das Gesetz lässt nicht klar erkennen, ob die 200-Meter-Grenze auch für Hunde gilt. Eine Katze darf das
    Jagdschutzorgan in dieser Entfernung nicht töten. Ob ein Jäger es darf, ist offen. -/
theorem frage_hund_150_meter :
    toetenDurchOrgan ⟨true, true, 150, true, false⟩ = offen ∧ toetenDurchOrgan ⟨false, true, 150, true, false⟩ = nein ∧
    toetenDurchBerechtigte ⟨false, true, 150, true, false⟩ = offen := by decide

open BgldJagdG.Jagdschutz in
/-- **Frage:** Ihr Assistenzhund ist im Burgenland kurz davongelaufen und wildert. Er ist als Assistenzhund erkennbar. Darf er getötet werden?
    **Antwort:** Nein. Das gilt, solange er für seine Aufgaben verwendet wird und nur vorübergehend entlaufen ist. -/
theorem frage_assistenzhund_bgld_jagd : toetenDurchOrgan ⟨true, true, 500, true, true⟩ = nein := by decide

open BgldJagdG.Jagdschutz in
/-- **Frage:** Sie jagen im Burgenland ohne Begleitung in einem fremden Revier und haben eine gültige Jagdkarte. Reicht die Jagdkarte?
    **Antwort:** Nein. Sie brauchen zusätzlich einen Jagderlaubnisschein, außer bei einer Gesellschaftsjagd. Ein Jagdschutzorgan braucht in
    seinem eigenen Gebiet nach Absprache keinen. -/
theorem frage_erlaubnisschein :
    scheinErforderlich false false false false = true ∧ scheinErforderlich false false true false = false := by decide

open BgldJagdG.Jagdschutz in
/-- **Frage:** Sie sind im Burgenland dreimal durch die Prüfung zum Jagdschutzorgan gefallen. Dürfen Sie ein viertes Mal antreten?
    **Antwort:** Nein. Sie dürfen diese Prüfung nur zweimal wiederholen. Die Beizjagdprüfung darf man dreimal wiederholen. -/
theorem frage_vierter_antritt_bgld_jagd :
    antrittZulaessig 2 3 ⟨2030, 3, 4⟩ ⟨2031, 3, 4⟩ = some nein ∧ antrittZulaessig 3 3 ⟨2030, 3, 4⟩ ⟨2031, 3, 4⟩ = some ja := by
  decide +kernel

end AustrianLawLean.Fragen.JagdBurgenlandOrganisation
