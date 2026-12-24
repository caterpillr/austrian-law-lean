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
/-- **Frage:** Ihre Zusammenlegungsgemeinschaft (Gemeinschaft der Grundeigentümer) in Kärnten hat zehn Eigentümer. Zur Vorstandswahl kommen drei. Darf gewählt werden?
    **Antwort:** Nein, es braucht mindestens ein Drittel, also vier (§ 11 Abs 1). -/
theorem frage_ktn_wahl_drittel : wahlBeschlussfaehig 10 3 = false := by
  decide

open AustrianLawLean.KtnFLG.Verfahren in
/-- **Frage:** Sie sind im Vorstand Ihrer Zusammenlegungsgemeinschaft (Gemeinschaft der Grundeigentümer) in Kärnten. Von zehn Mitgliedern sind fünf da. Kann der Vorstand beschließen?
    **Antwort:** Ja, die Hälfte genügt (§ 11 Abs 4). In einer Agrargemeinschaft (gemeinsamer Grundbesitz) zählt dagegen deren Satzung (§ 93 Abs 2). -/
theorem frage_ktn_vorstand_haelfte : vorstandBeschlussfaehig 10 5 = true := by
  decide

open AustrianLawLean.OoeFLG.Verfahren in
/-- **Frage:** Sie sitzen im Ausschuss Ihrer Zusammenlegungsgemeinschaft (Gemeinschaft der Grundeigentümer) in Oberösterreich. Alle zehn Mitglieder sind nachweisbar eingeladen, fünf sind da, auch der Obmann. Kann der Ausschuss beschließen?
    **Antwort:** Nein, es braucht mehr als die Hälfte, also sechs (§ 9 Abs 3). In einer Agrargemeinschaft (gemeinsamer Grundbesitz) zählt dagegen deren Satzung (§ 82 Abs 3). -/
theorem frage_ooe_ausschuss_haelfte : ausschussBeschlussfaehig true true 10 5 = false := by
  decide

open AustrianLawLean.Flurverfassung.Zustimmung in
/-- **Frage:** In Oberösterreich sollen Sie und zwei andere Parteien neue Grundstücke vorläufig übernehmen. Sie sagen Ja, die beiden anderen melden sich nicht. Reicht das an Zustimmung?
    **Antwort:** Ja, wer sich nicht äußert, gilt als zustimmend (§ 22 Abs 1 Z 6). -/
theorem frage_ooe_uebernahme_schweigen : zweiDrittelZustimmung 1 0 2 = true := by
  decide

open AustrianLawLean.BgldFLG.Verfahren in
/-- **Frage:** Ihre Agrargemeinschaft (gemeinsamer Grundbesitz) im Burgenland hat sechs gleiche Anteile. Der Grund soll aufgeteilt und die Gemeinschaft aufgelöst werden. Reichen Anträge für vier Anteile, damit die Agrarbehörde (zuständige Landesbehörde) das Verfahren einleitet?
    **Antwort:** Ja, zwei Drittel der Anteile genügen (§ 62 Abs 1). Ob die Teilung wirtschaftlich zulässig ist, wird eigens geprüft (§ 61). -/
theorem frage_bgld_teilung_zwei_drittel : teilungsantragZweiDrittel 4 6 = true := by
  decide

open AustrianLawLean.VbgFLG.Verfahren in
/-- **Frage:** Sie haben in Vorarlberg 70 von 100 Ar (1 Ar = 100 m²), zwei andere Parteien den Rest. Sie stimmen der vorläufigen Übernahme der neuen Grundstücke zu, die anderen nicht. Reicht das an Zustimmung?
    **Antwort:** Ja, gezählt wird nach der Fläche, und Sie haben mehr als zwei Drittel (§ 22 Abs 1 lit d). Für die Übernahme gelten noch weitere Voraussetzungen. -/
theorem frage_vbg_flaeche_allein : zweiDrittelFlaeche 70 100 = true := by
  decide

open AustrianLawLean.BgldFLG.Verfahren in
/-- **Frage:** Ihre Agrargemeinschaft (gemeinsamer Grundbesitz) im Burgenland hat 51 Mitglieder. Reichen am 1. Jänner 2027 fünf Personen im Verwaltungsausschuss (Leitungsgremium)?
    **Antwort:** Nein, bei 51 bis 100 Mitgliedern sind es sieben (§ 50 Abs 2). -/
theorem frage_bgld_ausschuss_51 : verwaltungsausschussAm 20270101 51 = some 7 := by
  decide

open AustrianLawLean.VbgFLG.Verfahren in
/-- **Frage:** Ihre Agrargemeinschaft (gemeinsamer Grundbesitz) in Vorarlberg hat sechs bekannte Mitglieder, ihr Grund ist kein Wald. Nur Sie wollen die Gemeinschaft auflösen und den Grund aufteilen. Leitet die Agrarbehörde (zuständige Landesbehörde) das Verfahren ein?
    **Antwort:** Nein, mindestens ein Drittel, also zwei Mitglieder, muss dafür sein (§ 40 Abs 3). Wollen Sie nur selbst ausscheiden, gilt das nicht. -/
theorem frage_vbg_einzelteilung_einer : einzelteilungZustimmung 1 6 false = false := by
  decide

end AustrianLawLean.Fragen.Flurverfassung
