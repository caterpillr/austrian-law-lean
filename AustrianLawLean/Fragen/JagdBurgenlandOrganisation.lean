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
/-- **Frage:** Ihnen gehören im Burgenland 12 Hektar in einem Genossenschaftsjagdgebiet. Wie viele Stimmen haben Sie bei der Wahl des
    Jagdausschusses: mehr als vier?
    **Antwort:** Ja. Im Burgenland sind es sechs Stimmen, wenn auf der Fläche die Jagd nicht ruht. Bei genau 10 Hektar wären es vier. -/
theorem frage_stimmen_zwoelf_hektar : stimmen 120000 = 6 ∧ stimmen 100000 = 4 := by decide

open BgldJagdG.Jagdausschuss in
/-- **Frage:** Sie wollen als Mitglied der Jagdgenossenschaft das Wahlergebnis des Jagdausschusses anfechten. Die Verlautbarung war am
    4. März 2030. Genügt ein Schreiben, das am 19. März einlangt?
    **Antwort:** Nein. Nach dem Burgenländischen Jagdgesetz: Die zwei Wochen enden am 18. März. -/
theorem frage_wahlanfechtung_bgld_jagd :
    anfechtungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 19⟩ = some nein ∧ anfechtungRechtzeitig ⟨2030, 3, 4⟩ ⟨2030, 3, 18⟩ = some ja := by
  decide +kernel

open BgldJagdG.Jagdausschuss in
/-- **Frage:** Zum siebenköpfigen Jagdausschuss kommen die Obfrau und drei weitere Mitglieder. Ist er beschlussfähig?
    **Antwort:** Offen. Nach dem Burgenländischen Jagdgesetz: „Außer dem Vorsitz mindestens die Hälfte der Mitglieder“ kann drei oder vier weitere Personen verlangen. -/
theorem frage_beschlussfaehig_bgld_jagd : beschlussfaehig 7 3 = some offen := by decide

/-! ## Pachtgeld -/

open BgldJagdG.Pachtbetrag in
/-- **Frage:** Sie haben Grund in einer verpachteten Genossenschaftsjagd und haben Ihren Anteil am Pachtgeld sieben Monate lang nicht
    behoben. Die Frist begann am 4. März 2030. Können Sie ihn ohne Verlängerung noch holen?
    **Antwort:** Nein. Nach dem Burgenländischen Jagdgesetz: Die Frist beträgt sechs Monate; nur eine Verlängerung um bis zu drei Monate aus wichtigem Grund hilft. -/
theorem frage_anteil_beheben :
    behebbar ⟨2030, 3, 4⟩ ⟨2030, 10, 4⟩ 0 = some nein ∧ behebbar ⟨2030, 3, 4⟩ ⟨2030, 10, 4⟩ 3 = some ja := by decide +kernel

open BgldJagdG.Pachtbetrag in
/-- **Frage:** Der Jagdausschuss will 2030 das Pachtgeld für Wege verwenden statt es zu verteilen. Vier von sechs abgegebenen Stimmen sind
    dafür, niemand widerspricht, der Beschluss fällt am 1. März. Reicht das (sofern der Zweck nach dem Gesetz zulässig ist)?
    **Antwort:** Ja. Nach dem Burgenländischen Jagdgesetz: Seit 4. Juli 2024 zählen zwei Drittel der abgegebenen Stimmen. -/
theorem frage_pachtgeld_wege :
    andereVerwendung ⟨2030, 3, 1⟩ ⟨2030, 1, 10⟩ nein 4 6 7 0 100 = some ja := by decide +kernel

open BgldJagdG.Pachtbetrag in
/-- **Frage:** Der Pächter verliert die Jagd wegen eigenen Verschuldens, und der Ausschuss verpachtet freihändig neu. Muss er auch den
    Ausfall am Pachtbetrag zahlen?
    **Antwort:** Nein. Nach dem Burgenländischen Jagdgesetz: Für den Ausfall haftet er dann nicht; die Kosten bis zur Neuverpachtung trägt er nach dem Wortlaut wohl. -/
theorem frage_ausfall : (haftungNachAufloesung true true 500 900).ausfall = 0 ∧ (haftungNachAufloesung true true 500 900).kosten = 500 := by
  decide

/-! ## Versteigerung -/

open BgldJagdG.Versteigerung in
/-- **Frage:** Bei der Versteigerung der Genossenschaftsjagd bietet jemand am meisten, hat aber kein Leggeld erlegt. Bekommt diese Person den
    Zuschlag?
    **Antwort:** Nein. Nach dem Burgenländischen Jagdgesetz: Ihr Gebot zählt nicht; der Zuschlag geht an das höchste zählende Gebot. -/
theorem frage_leggeld : zuschlag 1000 [⟨5000, true, false⟩, ⟨1200, true, true⟩] = some 1200 := by decide

open BgldJagdG.Versteigerung in
/-- **Frage:** Der Jagdausschuss hat freihändig verpachtet und die Behörde hat den Beschluss schon zum zweiten Mal aufgehoben. Darf er noch
    einmal freihändig verpachten?
    **Antwort:** Nein. Nach dem Burgenländischen Jagdgesetz: Dann ist öffentlich zu versteigern. -/
theorem frage_zweite_aufhebung : neuerFreihaendigerBeschluss 2 ⟨2030, 3, 4⟩ ⟨2030, 3, 5⟩ = some nein := by decide +kernel

/-! ## Jagdschutz -/

open BgldJagdG.Jagdschutz in
/-- **Frage:** Ein Jagdschutzorgan sieht Ihren wildernden Hund 150 Meter vom nächsten Haus entfernt. Darf es ihn erschießen?
    **Antwort:** Offen. Nach dem Burgenländischen Jagdgesetz: Der Satz mit den 200 Metern kann nur Katzen meinen oder auch Hunde. Bei einer Katze in 150 Metern lautet die Antwort
    nein. -/
theorem frage_hund_150_meter :
    toetenDurchOrgan ⟨true, true, 150, true, false⟩ = offen ∧ toetenDurchOrgan ⟨false, true, 150, true, false⟩ = nein := by decide

open BgldJagdG.Jagdschutz in
/-- **Frage:** Darf ein als solcher erkennbarer Assistenzhund, der kurz davongelaufen ist, getötet werden, wenn er wildert?
    **Antwort:** Nein, solange er für seine Aufgaben verwendet wird und nur vorübergehend entlaufen ist. -/
theorem frage_assistenzhund_bgld_jagd : toetenDurchOrgan ⟨true, true, 500, true, true⟩ = nein := by decide

open BgldJagdG.Jagdschutz in
/-- **Frage:** Sie jagen allein in einem fremden Revier, ohne Begleitung, mit gültiger Jagdkarte. Reicht die Jagdkarte?
    **Antwort:** Nein. Nach dem Burgenländischen Jagdgesetz: Sie brauchen zusätzlich einen schriftlichen Jagderlaubnisschein, außer bei Gesellschaftsjagden. Ein Jagdschutzorgan braucht in seinem eigenen Gebiet nach Absprache keinen. -/
theorem frage_erlaubnisschein :
    scheinErforderlich false false false false = true ∧ scheinErforderlich false false true false = false := by decide

open BgldJagdG.Jagdschutz in
/-- **Frage:** Sie sind durch die Prüfung zum Jagdschutzorgan dreimal gefallen. Dürfen Sie ein viertes Mal antreten?
    **Antwort:** Nein. Nach dem Burgenländischen Jagdgesetz: Die Wiederholung ist nur zweimal zulässig; bei der Beizjagdprüfung wären es drei Wiederholungen. -/
theorem frage_vierter_antritt_bgld_jagd :
    antrittZulaessig 2 3 ⟨2030, 3, 4⟩ ⟨2031, 3, 4⟩ = some nein ∧ antrittZulaessig 3 3 ⟨2030, 3, 4⟩ ⟨2031, 3, 4⟩ = some ja := by
  decide +kernel

end AustrianLawLean.Fragen.JagdBurgenlandOrganisation
