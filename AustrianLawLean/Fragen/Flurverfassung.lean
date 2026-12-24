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
/-- **Frage:** Der Oberösterreichische Ausschuss hat zehn Mitglieder. Alle sind nachweisbar eingeladen, fünf sind anwesend, darunter der Obmann. Ist der Ausschuss
beschlussfähig?
    **Antwort:** Nein, die Zahl muss mehr als die Hälfte sein, also mindestens sechs (§ 9 Abs 3). Anders als in Kärnten genügt
    hier die Hälfte nicht. -/
theorem frage_ooe_ausschuss_haelfte : ausschussBeschlussfaehig true true 10 5 = false := by
  decide

open AustrianLawLean.Flurverfassung.Zustimmung in
/-- **Frage:** Bei der vorläufigen Übernahme von Grundabfindungen in Oberösterreich (heutige Fassung) stimmt eine von drei übernehmenden Parteien zu, zwei geben
keine Erklärung ab. Ist das Zustimmungsquorum von zwei Dritteln erfüllt?
    **Antwort:** Ja, wer keine Erklärung abgibt, gilt als zustimmend (§ 22 Abs 1 Z 6); es sind dann alle drei zustimmend. -/
theorem frage_ooe_uebernahme_schweigen : zweiDrittelZustimmung 1 0 2 = true := by
  decide

open AustrianLawLean.BgldFLG.Verfahren in
/-- **Frage:** Im Burgenland soll ein Teilungsverfahren nach § 60 lit a oder c für eine Agrargemeinschaft mit sechs Anteilseinheiten eingeleitet werden.
Reichen Anträge von vier Einheiten?
    **Antwort:** Ja, für das Quorum: zwei Drittel der Anteile (§ 62 Abs 1); drei Einheiten wären zu wenig. Die übrigen Voraussetzungen des § 61 sind nicht geprüft. -/
theorem frage_bgld_teilung_zwei_drittel : teilungsantragZweiDrittel 4 6 = true := by
  decide

open AustrianLawLean.VbgFLG.Verfahren in
/-- **Frage:** In Vorarlberg hat eine von drei Parteien Abfindungsgrundstücke mit 70 Ar, die beiden anderen zusammen 30 Ar. Stimmt nur der Eigentümer mit 70 Ar zu und lehnen die anderen ab: genügt das für das Zustimmungserfordernis der vorläufigen Übernahme?
    **Antwort:** Ja, nach Fläche genügen 70 von 100 Ar (§ 22 Abs 1 lit d). Die übrigen Voraussetzungen der vorläufigen Übernahme (§ 22 Abs 1 lit a bis c) sind damit nicht geprüft. -/
theorem frage_vbg_flaeche_allein : zweiDrittelFlaeche 70 100 = true := by
  decide

open AustrianLawLean.BgldFLG.Verfahren in
/-- **Frage:** Genügen im Burgenland fünf Mitglieder im Verwaltungsausschuss, wenn die Agrargemeinschaft 51 Mitglieder hat
(Stichtag 1. Jänner 2027)?
    **Antwort:** Nein, bei 51 bis 100 Mitgliedern besteht der Ausschuss aus sieben (§ 50 Abs 2). -/
theorem frage_bgld_ausschuss_51 : verwaltungsausschussAm 20270101 51 = some 7 := by
  decide

open AustrianLawLean.VbgFLG.Verfahren in
/-- **Frage:** Sechs Teilgenossen einer Vorarlberger Agrargemeinschaft sind bekannt, einer erklärt sich für die Auflösung im Weg der
Einzelteilung eines Grundstücks, das kein Wald ist. Genügt das?
    **Antwort:** Nein, es braucht mindestens ein Drittel, hier zwei (§ 40 Abs 3). Die beantragte Ausscheidung einzelner Mitglieder
    ist ein anderer Fall und nicht modelliert. -/
theorem frage_vbg_einzelteilung_einer : einzelteilungZustimmung 1 6 false = false := by
  decide

end AustrianLawLean.Fragen.Flurverfassung
