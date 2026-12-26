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
/-- **Frage:** Ist ein Bach schon deshalb Ihr Privatgewässer, weil Ihnen beide Ufer gehören? **Antwort:** Nein. Das Eigentum am Ufer oder am Bett ist kein Privatrechtstitel; dafür braucht es einen
    besonderen, vor 1870 entstandenen Titel (§ 2 Abs 2 WRG). Ohne ihn ist ein Bach, der nicht zu den Privatgewässern des § 3 gehört, öffentlich, auch wenn er nicht im Anhang A steht (§ 2 Abs 1 lit c). -/
theorem frage_bach_mit_eigenen_ufern :
    status .sonstiges .nein .nein .nurUferOderBett = .oeffentlich ∧ status .sonstiges .nein .nein .besondererVor1870 = .privat := by
  decide

open AustrianLawLean.WRG.Benutzung in
/-- **Frage:** Die Ufer eines fließenden Privatbachs gehören Ihnen auf der einen und der Nachbarin auf der anderen Seite. Darf eine Seite das ganze Wasser nutzen? **Antwort:** Nein. Besteht kein anderes
    nachweisbares Rechtsverhältnis, hat jede Uferseite ein Recht auf die Hälfte der vorüberfließenden Wassermenge (§ 9 Abs 3 WRG). -/
theorem frage_halbes_wasser : uferHaelfte true .nein 100 = .recht 50 := by decide

open AustrianLawLean.WRG.Wassergut4 in
/-- **Frage:** Sie nutzen seit Jahrzehnten einen Streifen eines öffentlichen Flussbetts, das zum öffentlichen Wassergut gehört. Haben Sie das Eigentum ersessen? **Antwort:** Nein, wenn die Ersitzungszeit nach dem
    1. November 1934 abgelaufen wäre. Am öffentlichen Wassergut kann durch Ersitzung nichts mehr erworben werden (§ 4 Abs 6 WRG, OGH RS0049646). -/
theorem frage_ersitzung_am_fluss :
    ersitzung .wassergut ⟨2000, 1, 1⟩ = .ausgeschlossen ∧ ersitzung .wassergut ⟨1934, 11, 1⟩ = .vorherErworben := by
  decide

/-! ## Bewilligung und Erlöschen -/

open AustrianLawLean.WRG.Bewilligung in
/-- **Frage:** Ihre Wasserbenutzungsbewilligung läuft am 31. Dezember 2040 ab. Reicht ein Antrag auf Wiederverleihung im November 2040? **Antwort:** Nein. Der Antrag ist frühestens fünf Jahre und spätestens
    sechs Monate vor Ablauf zu stellen, sonst gibt es keinen Anspruch auf Wiederverleihung und keine Hemmung des Ablaufs (§ 21 Abs 3 WRG). -/
theorem frage_wiederverleihung_zu_spaet :
    antragszeitpunkt ⟨2040, 11, 1⟩ ⟨2040, 12, 31⟩ = .verspaetet ∧ wiederverleihung ⟨2040, 11, 1⟩ ⟨2040, 12, 31⟩ false true = .keinAnspruchNachAbs3 ∧
    ablaufGehemmt ⟨2040, 11, 1⟩ ⟨2040, 12, 31⟩ = false := by
  decide

open AustrianLawLean.WRG.Erloeschen28 in
/-- **Frage:** Die Anlage zu Ihrem Wasserrecht ist seit Anfang 2020 in wesentlichen Teilen zerstört, Sie haben nichts angezeigt und die Behörde hat die Frist nicht verlängert. Besteht das Recht Anfang 2024 noch?
    **Antwort:** Nein. Die Unterbrechung hat über drei Jahre gedauert, das Recht ist schon mit Fristablauf erloschen (§ 27 Abs 1 lit g WRG, OGH RS0134573). Eine Anzeige der Wiederherstellung mit Plänen
    innerhalb der Frist hätte den Ablauf gehemmt (§ 28 Abs 1). -/
theorem frage_zerstoerte_anlage : erlischt (.unterbrechung ⟨2020, 1, 1⟩ ⟨2024, 1, 2⟩ 36) = true := by decide

open AustrianLawLean.WRG.Abaenderung21a in
/-- **Frage:** Ihr Betrieb hält alle Auflagen ein. Kann die Behörde trotzdem neue Auflagen vorschreiben? **Antwort:** Ja, wenn öffentliche Interessen trotz Einhaltung nicht hinreichend geschützt sind (§ 21a
    Abs 1 WRG). Unverhältnismäßige Maßnahmen darf sie nicht vorschreiben, und über einen genehmigten Sanierungsplan darf sie nicht hinausgehen (Abs 3 und 4). -/
theorem frage_neue_auflagen :
    nachtraeglicheMassnahme .ja .nein .nein .nein .nein = .vorzuschreiben ∧ nachtraeglicheMassnahme .ja .nein .ja .nein .nein = .unzulaessig ∧
    nachtraeglicheMassnahme .ja .nein .nein .nein .ja = .unzulaessig := by
  decide

/-! ## Schaden -/

open AustrianLawLean.WRG.Haftung26 in
/-- **Frage:** Ein bewilligtes und rechtmäßig betriebenes Kraftwerk schadet Ihrem Fischereirecht viel stärker, als die Behörde erwartet hat. Haftet der Betreiber ohne Verschulden, obwohl Sie damals nichts
    eingewendet haben? **Antwort:** Ja, wenn die Behörde mit der Wirkung nicht oder nur in geringerem Umfang gerechnet hat und keine höhere Gewalt die Ursache ist (§ 26 Abs 2 und 4 WRG, OGH RS0082262). -/
theorem frage_fischwasser_schaden :
    schadenshaftung .fischereirecht .ja .geringerAlsEingetreten .nein .nein .nein = .ohneVerschuldenAbs2 ∧
    schadenshaftung .fischereirecht .ja .geringerAlsEingetreten .nein .ja .nein = .ausgeschlossenNachAbs4 := by
  decide

end AustrianLawLean.Fragen.GewaesserUndWasserrecht
