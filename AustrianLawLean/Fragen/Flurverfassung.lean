import AustrianLawLean.KtnFLG.Verfahren
import AustrianLawLean.OoeFLG.Verfahren

/-!
# Fragen: Flurverfassung (Kärnten und Oberösterreich)

Beispielfragen an die Module `KtnFLG.Verfahren` und `OoeFLG.Verfahren`. Die Antworten gelten im Modell (siehe Dateikopf der
Module); die Fassungen sind die vom 24. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Flurverfassung

/-! ## Flurverfassung: Zusammenlegung, Ausschuss und Übernahme -/

open AustrianLawLean.KtnFLG.Verfahren in
/-- **Frage:** In einer Kärntner Zusammenlegungsgemeinschaft mit zehn Grundeigentümern sind bei der Wahl des Vorstandes drei
Eigentümer anwesend. Ist die Wahl beschlussfähig?
    **Antwort:** Nein, drei von zehn sind weniger als ein Drittel; das Gesetz verlangt mindestens vier. -/
theorem frage_ktn_wahl_drittel : wahlBeschlussfaehig 10 3 = false := by
  decide

open AustrianLawLean.KtnFLG.Verfahren in
/-- **Frage:** Der Kärntner Vorstand hat zehn Mitglieder, fünf sind bei der Sitzung anwesend. Kann er einen Beschluss fassen?
    **Antwort:** Ja, die Hälfte der Mitglieder genügt („mindestens der Hälfte“, § 11 Abs 4); vier wären zu wenig. -/
theorem frage_ktn_vorstand_haelfte : vorstandBeschlussfaehig 10 5 = true := by
  decide

open AustrianLawLean.OoeFLG.Verfahren in
/-- **Frage:** Der Oberösterreichische Ausschuss hat zehn Mitglieder. Fünf sind anwesend, darunter der Obmann. Ist der Ausschuss
beschlussfähig?
    **Antwort:** Nein, die Zahl muss mehr als die Hälfte sein, also mindestens sechs (§ 9 Abs 3). Anders als in Kärnten genügt
    hier die Hälfte nicht. -/
theorem frage_ooe_ausschuss_haelfte : ausschussBeschlussfaehig true true 10 5 = false := by
  decide

open AustrianLawLean.OoeFLG.Verfahren in
/-- **Frage:** Bei der vorläufigen Übernahme von Grundabfindungen stimmt eine von drei übernehmenden Parteien zu, zwei geben
keine Erklärung ab. Ist das Zustimmungsquorum von zwei Dritteln erfüllt?
    **Antwort:** Ja, wer keine Erklärung abgibt, gilt als zustimmend (§ 22 Abs 1 Z 6); es sind dann alle drei zustimmend. -/
theorem frage_ooe_uebernahme_schweigen : zustimmungVorlaeufigeUebernahme 1 0 2 = true := by
  decide

end AustrianLawLean.Fragen.Flurverfassung
