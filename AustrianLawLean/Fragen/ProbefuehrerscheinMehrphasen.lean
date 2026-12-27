import AustrianLawLean.FSG.Mehrphasen4a
import AustrianLawLean.FSG.Geltung1
import AustrianLawLean.FSG.Anhaenger2

/-!
# Fragen: Probeführerschein, zweite Ausbildungsphase, Anhänger und Einsatzfahrzeuge

Beispielfragen zu §§ 1, 2 und 4 bis 4c FSG. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Fragen.ProbefuehrerscheinMehrphasen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (argKalender)
open AustrianLawLean.FSG

/-- **Frage:** Sie haben den B-Führerschein am 15. Jänner 2027 bekommen und eine Perfektionsfahrt nicht gemacht. Ist der Führerschein dann sofort weg?
    **Antwort:** Nein. Die Fristen laufen ab der bestandenen praktischen Fahrprüfung: Bis 15. Jänner 2028 müssen alle Stufen absolviert sein, bis 15. Mai 2028 können Sie Fehlendes nachholen. Danach muss die
    Behörde die Absolvierung anordnen, und die Probezeit verlängert sich um ein Jahr. Kommen Sie der Anordnung nicht binnen vier weiterer Monate nach, droht die Entziehung. -/
theorem frage_perfektionsfahrt_versaeumt :
    Mehrphasen4a.stichtag .b ⟨2027, 1, 15⟩ = ⟨2028, 1, 15⟩ ∧ Mehrphasen4a.stand argKalender .b ⟨2027, 1, 15⟩ none ⟨2028, 5, 15⟩ = .nachfrist ∧
    Mehrphasen4a.stand argKalender .b ⟨2027, 1, 15⟩ none ⟨2028, 5, 16⟩ = .anordnung ∧
    Probezeit4.nachAnordnung (Probezeit4.probezeit ⟨2027, 1, 15⟩) ⟨2028, 6, 1⟩ = ⟨⟨2027, 1, 15⟩, ⟨2031, 1, 15⟩⟩ ∧
    Mehrphasen4a.entziehungFaellig argKalender ⟨2028, 6, 1⟩ none ⟨2028, 11, 1⟩ = .ja := by
  decide

/-- **Frage:** Sie telefonieren in der Probezeit beim Fahren ohne Freisprecheinrichtung und zahlen das Organmandat. Kommt eine Nachschulung?
    **Antwort:** Ja. Die Nachschulung kann sofort angeordnet werden, ohne ein Strafverfahren abzuwarten. Mit der Anordnung verlängert sich die Probezeit um ein Jahr oder beginnt neu, wenn sie schon
    abgelaufen ist. Daneben drohen Strafe und Vormerkung. -/
theorem frage_handy_probezeit :
    Probezeit4.nachschulung (Probezeit4.probezeit ⟨2027, 1, 15⟩) ⟨2027, 6, 1⟩ .handy false true false = .sofortMoeglich ∧
    Probezeit4.nachAnordnung (Probezeit4.probezeit ⟨2027, 1, 15⟩) ⟨2027, 7, 1⟩ = ⟨⟨2027, 1, 15⟩, ⟨2031, 1, 15⟩⟩ := by
  decide

/-- **Frage:** Ihre Probezeit ist abgelaufen, aber der schwere Verstoß liegt noch davor. Kommt trotzdem etwas?
    **Antwort:** Ja. Liegt die Tat in der Probezeit, ist nach Rechtskraft die Nachschulung anzuordnen. Läuft die Probezeit bis zur Anordnung ab, beginnt am Tag der Anordnung eine neue von einem Jahr. Lag die Tat
    erst nach der Probezeit, gibt es keine Nachschulung nach § 4. -/
theorem frage_probezeit_abgelaufen :
    let z := Probezeit4.probezeit ⟨2027, 1, 15⟩
    Probezeit4.nachschulung z ⟨2030, 1, 10⟩ (.tempo .ortsgebiet 30 true) true false false = .anzuordnen ∧
    Probezeit4.nachAnordnung z ⟨2030, 6, 1⟩ = ⟨⟨2030, 6, 1⟩, ⟨2031, 6, 1⟩⟩ ∧
    Probezeit4.nachschulung z ⟨2030, 1, 16⟩ (.tempo .ortsgebiet 30 true) true false false = .keine := by
  decide

/-- **Frage:** Ihnen wird in der Probezeit der Führerschein wegen Suchtgift am Steuer entzogen. Müssen Sie zur Nachschulung, obwohl das nicht auf der Liste der schweren Verstöße steht?
    **Antwort:** Ja. Wird der Führerschein in der Probezeit entzogen, ist immer eine Nachschulung anzuordnen. Die Frist dafür richtet sich nach dem Entziehungsbescheid. Ob sich dadurch auch die Probezeit
    verlängert, ist offen. -/
theorem frage_entziehung_probezeit :
    Probezeit4.nachschulung (Probezeit4.probezeit ⟨2027, 1, 15⟩) ⟨2027, 6, 1⟩ .anderes false false true = .nachEntziehung := by
  decide

/-- **Frage:** Dürfen Sie mit dem B-Führerschein jeden Anhänger ziehen?
    **Antwort:** Nein. Ein Anhänger bis 750 kg geht immer. Ein schwererer geht, wenn Auto und Anhänger zusammen höchstens 3 500 kg wiegen, mit sieben Unterrichtseinheiten Ausbildung bis 4 250 kg. Steht in
    der Genehmigung der Fahrzeuge etwas anderes, gilt das für schwerere Anhänger. Für mehr brauchen Sie die Klasse BE. -/
theorem frage_anhaenger :
    Anhaenger2.mitKlasseB 750 4000 0 false = true ∧ Anhaenger2.mitKlasseB 1000 3500 0 false = true ∧ Anhaenger2.mitKlasseB 1000 3501 0 false = false ∧
    Anhaenger2.mitKlasseB 1000 4250 7 false = true ∧ Anhaenger2.mitKlasseB 1000 4251 7 false = false ∧ Anhaenger2.mitKlasseB 1000 3000 0 true = false := by
  decide

/-- **Frage:** Sie haben den B-Führerschein und sind bei der Freiwilligen Feuerwehr. Dürfen Sie das Löschfahrzeug mit 5 000 kg lenken?
    **Antwort:** Nicht unbedingt: Mit B allein geht es bei einem Fahrzeug bis 5 500 kg nur, wenn Sie nicht mehr in der Probezeit sind, die interne Ausbildung und Prüfung bestanden haben und die Bestätigung des
    Landesfeuerwehrkommandanten haben. Sonst geht es mit B und Feuerwehrführerschein, nur für Feuerwehrfahrzeuge. -/
theorem frage_feuerwehr :
    let l : Geltung1.Einsatzlenker := ⟨true, false, true, true⟩
    let t : Datum := ⟨2026, 12, 27⟩
    Geltung1.mitFuenfeinhalbTonnen t l true 5000 = .ja ∧ Geltung1.mitFuenfeinhalbTonnen t { l with inProbezeit := true } true 5000 = .nein ∧
    Geltung1.mitFuenfeinhalbTonnen t { l with ausbildungUndPruefung := false } true 5000 = .nein ∧ Geltung1.mitFuenfeinhalbTonnen t { l with bestaetigung := false } true 5000 = .nein ∧
    Geltung1.mitFeuerwehrfuehrerschein t true true true = .ja := by
  decide

end AustrianLawLean.Fragen.ProbefuehrerscheinMehrphasen
