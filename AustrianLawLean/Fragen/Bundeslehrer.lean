import AustrianLawLean.BDG.LehrerDienst
import AustrianLawLean.BDG.LehrerLeitung

/-!
# Fragen: Dienstrecht der Bundeslehrerinnen und Bundeslehrer

Beispielfragen zu den §§ 207 bis 219 BDG 1979 (Bundesbeamtinnen und Bundesbeamte im Lehrberuf; nicht Vertragslehrpersonen des Bundes und nicht Landeslehrpersonen).
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bundeslehrer

/-! ## Bundeslehrer: Ferien und Urlaub -/

open BDG.LehrerDienst in
/-- **Frage:** Ich bin Bundeslehrerin in Österreich (Beamtin). Habe ich neben den Schulferien noch einen Erholungsurlaub wie andere Bundesbeamte?
    **Antwort:** Nein. Die Bestimmungen über den Erholungsurlaub sind auf Lehrpersonen nicht anzuwenden, an seine Stelle treten die Schulferien (§ 219 Abs 5 BDG).
    Werde ich während der Ferien krank, gilt die Regel über die Unterbrechung entsprechend für die Schulferien. -/
theorem frage_kein_erholungsurlaub :
    giltFuerLehrer .erholungsurlaub = false ∧ giltFuerLehrer .p77Unterbrechung = true := by decide

open BDG.LehrerDienst in
/-- **Frage:** Ich bin Bundeslehrer in Österreich (Beamter). Muss ich für die Sommerferien meine Adresse melden, auch für die Weihnachtsferien?
    **Antwort:** Für die Hauptferien ja, für die Weihnachtsferien nein, wenn Sie keine Schule leiten. Gemeldet wird die Adresse, unter der amtliche Verständigungen Sie am schnellsten erreichen (§ 215 BDG).
    Leiterinnen und Leiter melden sie auch für die Weihnachts-, Semester- und Osterferien. -/
theorem frage_ferienadresse :
    adresseMelden false .haupt = true ∧ adresseMelden false .weihnacht = false ∧ adresseMelden true .weihnacht = true := by decide

/-! ## Bundeslehrer: Sabbatical und Teilzeit -/

open BDG.LehrerDienst in
/-- **Frage:** Ich bin Bundeslehrerin in Österreich (Beamtin) mit zehn Dienstjahren. Kann ich ein halbes Jahr Sabbatical nehmen?
    **Antwort:** Nein. Bei Lehrpersonen kann nur ein ganzes Schuljahr freigestellt werden (§ 213b BDG).
    Ein ganzes Schuljahr ist bei fünfjähriger Rahmenzeit auf Antrag möglich, wenn keine wichtigen dienstlichen Gründe entgegenstehen. -/
theorem frage_sabbatical_bundeslehrperson :
    lehrerSabbatical true 0 5 10 .nein = .ausgeschlossen ∧ lehrerSabbatical true 1 5 10 .nein = .moeglich ∧
    lehrerSabbatical true 1 5 10 .ja = .ausgeschlossen := by decide

open BDG.LehrerDienst in
/-- **Frage:** Ich bin Bundeslehrer in Österreich (Beamter). Kann ich meine Lehrverpflichtung auf 9 Werteinheiten herabsetzen lassen?
    **Antwort:** Nein. Nach der Herabsetzung müssen mindestens 10 und weniger als 20 Werteinheiten bleiben, und die Unterrichtstätigkeit muss ganze Unterrichtsstunden umfassen (§ 213 Abs 2 BDG). -/
theorem frage_herabsetzung_werteinheiten :
    restmassZulaessig true 9000 = false ∧ restmassZulaessig true 10000 = true ∧ restmassZulaessig true 20000 = false := by decide

/-! ## Bundeslehrer: Schulleitung -/

open BDG.LehrerLeitung in
/-- **Frage:** Eine Schulleitung wird am 1. März 2027 ausgeschrieben. Ich bin Bundeslehrerin in Österreich (Beamtin). Bis wann muss ich mich bewerben?
    **Antwort:** Bis 1. April 2027. Die Frist ist ein Monat ab dem Tag der Ausschreibung, die Zeit der Hauptferien zählt nicht mit (§ 207d BDG).
    Eine verspätete Bewerbung nimmt am weiteren Auswahlverfahren nicht teil; auch die beste Bewertung gibt keinen Anspruch auf die Stelle (§ 207f BDG). -/
theorem frage_leitung_bewerbung :
    leitungsbewerbungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 0 = .ja ∧ leitungsbewerbungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ 0 = .nein ∧
    (∀ g, anspruchAufStelle g = false) := by
  exact ⟨by decide +kernel, by decide +kernel, bdg_leitung_kein_anspruch⟩

end AustrianLawLean.Fragen.Bundeslehrer
