import AustrianLawLean.KtnFLG.Verfahren
import AustrianLawLean.OoeFLG.Verfahren
import AustrianLawLean.Flurverfassung.Zustimmung
import AustrianLawLean.BgldFLG.Verfahren
import AustrianLawLean.VbgFLG.Verfahren

/-!
# Fragen: Flurverfassung (Kärnten, Oberösterreich, Burgenland und Vorarlberg)

Beispielfragen an die Module `KtnFLG.Verfahren`, `OoeFLG.Verfahren`, `BgldFLG.Verfahren` und `VbgFLG.Verfahren`. Die Antworten gelten im Modell (siehe Dateikopf der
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

open AustrianLawLean.Flurverfassung.Zustimmung in
/-- **Frage:** Bei der vorläufigen Übernahme von Grundabfindungen stimmt eine von drei übernehmenden Parteien zu, zwei geben
keine Erklärung ab. Ist das Zustimmungsquorum von zwei Dritteln erfüllt?
    **Antwort:** Ja, wer keine Erklärung abgibt, gilt als zustimmend (§ 22 Abs 1 Z 6); es sind dann alle drei zustimmend. -/
theorem frage_ooe_uebernahme_schweigen : zweiDrittelZustimmung 1 0 2 = true := by
  decide

open AustrianLawLean.BgldFLG.Verfahren in
/-- **Frage:** Im Burgenland soll ein Teilungsverfahren für eine Agrargemeinschaft mit sechs Anteilseinheiten eingeleitet werden.
Reichen Anträge von vier Einheiten?
    **Antwort:** Ja, zwei Drittel der Anteile genügen (§ 62 Abs 1); drei Einheiten wären zu wenig. -/
theorem frage_bgld_teilung_zwei_drittel : teilungsantragZweiDrittel 4 6 = true := by
  decide

open AustrianLawLean.VbgFLG.Verfahren in
/-- **Frage:** In Vorarlberg hat ein Grundstück 70 Ar Fläche unter den Abfindungsgrundstücken eines Verfahrens, die anderen beiden Parteien zusammen 30 Ar. Genügt der Eigentümer mit 70 Ar allein für die vorläufige Übernahme?
    **Antwort:** Ja, nach Fläche genügen 70 von 100 Ar (§ 22 Abs 1 lit d); nach Köpfen wäre er allein eine von drei Parteien. -/
theorem frage_vbg_flaeche_allein : zweiDrittelFlaeche 70 100 = true := by
  decide

end AustrianLawLean.Fragen.Flurverfassung
