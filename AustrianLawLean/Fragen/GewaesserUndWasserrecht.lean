import AustrianLawLean.WRG.Gewaesser1
import AustrianLawLean.WRG.Wassergut4
import AustrianLawLean.WRG.Bewilligung
import AustrianLawLean.WRG.Benutzung
import AustrianLawLean.WRG.Abaenderung21a
import AustrianLawLean.WRG.Haftung26
import AustrianLawLean.WRG.Erloeschen28

/-!
# Fragen: Gewässer und Wasserrecht

Beispielfragen an die Module zum Wasserrechtsgesetz 1959, §§ 1 bis 29a. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GewaesserUndWasserrecht

/-! ## Wem gehört das Wasser? -/

open AustrianLawLean.WRG.Gewaesser1 in
/-- **Frage:** Ist ein Bach schon deshalb Ihr Privatgewässer, weil Ihnen beide Ufer gehören? **Antwort:** Nein. Eigentum am Ufer oder am Bett reicht dafür nicht. Nötig ist ein besonderer Rechtstitel aus der Zeit vor 1870. Ohne ihn ist ein gewöhnlicher Bach ein öffentliches Gewässer. -/
theorem frage_bach_mit_eigenen_ufern :
    status .sonstiges .nein .nein .nurUferOderBett = .oeffentlich ∧ status .sonstiges .nein .nein .besondererVor1870 = .privat := by
  decide

open AustrianLawLean.WRG.Benutzung in
/-- **Frage:** Die Ufer eines fließenden Privatbachs gehören Ihnen auf der einen und der Nachbarin auf der anderen Seite. Darf eine Seite das ganze Wasser nutzen? **Antwort:** Nein, wenn kein anderes nachweisbares Rechtsverhältnis besteht. Dann darf jede Seite die Hälfte des vorbeifließenden Wassers nutzen. Verteilt wird nach der Länge des Uferbesitzes. -/
theorem frage_halbes_wasser : uferHaelfte true .nein 100 = .recht 50 := by decide

open AustrianLawLean.WRG.Wassergut4 in
/-- **Frage:** Sie nutzen seit dem Jahr 2000 einen Streifen eines öffentlichen Flussbetts, das dem Bund als öffentliches Wassergut gehört. Haben Sie das Eigentum ersessen? **Antwort:** Nein. An diesen Flächen kann man durch Ersitzung kein Eigentum mehr erwerben. Das gilt seit dem 1. November 1934. -/
theorem frage_ersitzung_am_fluss :
    ersitzung .wassergut ⟨2020, 1, 1⟩ = .ausgeschlossen ∧ ersitzung .wassergut ⟨1934, 10, 31⟩ = .nichtAusgeschlossen := by
  decide

/-! ## Bewilligung und Erlöschen -/

open AustrianLawLean.WRG.Bewilligung in
/-- **Frage:** Ihre Bewilligung zur Wassernutzung läuft am 31. Dezember 2040 ab. Reicht ein Antrag auf Verlängerung im November 2040? **Antwort:** Nein. Der Antrag muss frühestens fünf Jahre und spätestens sechs Monate vor dem Ablauf kommen. Sonst haben Sie keinen Anspruch, und die Bewilligung läuft ab. -/
theorem frage_wiederverleihung_zu_spaet :
    antragszeitpunkt ⟨2040, 11, 1⟩ ⟨2040, 12, 31⟩ = .verspaetet ∧ wiederverleihung ⟨2040, 11, 1⟩ ⟨2040, 12, 31⟩ false true = .keinAnspruchNachAbs3 ∧
    ablaufGehemmt ⟨2040, 11, 1⟩ ⟨2040, 12, 31⟩ = false := by
  decide

open AustrianLawLean.WRG.Erloeschen28 in
/-- **Frage:** Die Anlage zu Ihrem Wasserrecht ist seit Anfang 2020 in wesentlichen Teilen zerstört. Sie haben nichts angezeigt, und die Behörde hat die Frist nicht verlängert. Besteht das Recht Anfang 2024 noch? **Antwort:** Nein. Die Nutzung ruhte über drei Jahre, das Recht ist von selbst erloschen. Eine Anzeige des Wiederaufbaus mit Plänen innerhalb der Frist hätte sie angehalten. -/
theorem frage_zerstoerte_anlage : erlischt (.unterbrechung true ⟨2020, 1, 1⟩ ⟨2024, 1, 2⟩ 36) = true := by decide

open AustrianLawLean.WRG.Abaenderung21a in
/-- **Frage:** Ihr Betrieb hält alle Auflagen ein. Kann die Behörde trotzdem neue Auflagen vorschreiben? **Antwort:** Ja, wenn öffentliche Interessen trotzdem nicht genug geschützt sind. Unverhältnismäßige Maßnahmen darf sie nicht verlangen. Über einen genehmigten Sanierungsplan darf sie nicht hinausgehen. -/
theorem frage_neue_auflagen :
    nachtraeglicheMassnahme .ja .nein .nein .nein = .vorzuschreiben ∧ nachtraeglicheMassnahme .ja .ja .nein .nein = .unzulaessig ∧
    nachtraeglicheMassnahme .ja .nein .nein .ja = .unzulaessig := by
  decide

/-! ## Schaden -/

open AustrianLawLean.WRG.Haftung26 in
/-- **Frage:** Ein bewilligtes und rechtmäßig betriebenes Kraftwerk schadet Ihrem Fischereirecht viel stärker, als die Behörde erwartet hat. Sie haben damals nichts eingewendet. Muss der Betreiber auch ohne Verschulden zahlen? **Antwort:** Ja, wenn die Behörde mit diesem Schaden nicht oder nur zum Teil gerechnet hat. Bei höherer Gewalt muss er nicht zahlen. -/
theorem frage_fischwasser_schaden :
    schadenshaftung .fischereirecht .ja .geringerAlsEingetreten .nein .nein .nein = .ohneVerschuldenAbs2 ∧
    schadenshaftung .fischereirecht .ja .geringerAlsEingetreten .nein .ja .nein = .ausgeschlossenNachAbs4 := by
  decide

end AustrianLawLean.Fragen.GewaesserUndWasserrecht
