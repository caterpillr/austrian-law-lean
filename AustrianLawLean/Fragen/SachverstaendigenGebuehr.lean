import AustrianLawLean.GebAG.Sachverstaendige
import AustrianLawLean.GebAG.SachverstaendigeAntrag
import AustrianLawLean.GebAG.Dolmetscher
import AustrianLawLean.GebAG.Laienrichter

/-!
# Fragen: Gebühren der Sachverständigen, Dolmetscher und Laienrichter

Beispielfragen an die Module `GebAG.Sachverstaendige`, `GebAG.SachverstaendigeAntrag`, `GebAG.Dolmetscher` und `GebAG.Laienrichter`
(Gebührenanspruchsgesetz). Die Antworten gelten unter den Annahmen der Dateiköpfe. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SachverstaendigenGebuehr

open AustrianLawLean.AVG.Fristen (tagNr)

/-! ## Sachverständige -/

open AustrianLawLean.GebAG.Sachverstaendige in
/-- **Frage:** Sie sind in Österreich vom Landesgericht als Sachverständiger bestellt, es gibt keinen Kostenvorschuss und keinen Streitwert, und Ihre Gebühr wird 5 000 Euro betragen. Müssen Sie das Gericht vorher warnen?
    **Antwort:** Ja, sobald mehr als 4 000 Euro zu erwarten sind; unterlassen Sie den Hinweis, bekommen Sie nur 4 000 Euro (§ 25 Abs 1a GebAG). -/
theorem frage_warnpflicht :
    warnpflicht beispielLandesgericht 500000 = .hoechstens 400000 ∧
    warnpflicht { beispielLandesgericht with hinweis := .rechtzeitig 500000 } 500000 = .voll := by
  decide

open AustrianLawLean.GebAG.SachverstaendigeAntrag in
open AustrianLawLean.GebAG.Frist in
/-- **Frage:** Sie haben als Sachverständige in Österreich Ihre Tätigkeit am Montag, 1. Juni 2026, abgeschlossen. Ist Ihr Gebührenantrag am 29. Juni noch rechtzeitig?
    **Antwort:** Ja, die Frist beträgt vier Wochen nach Abschluss der Tätigkeit, und am 30. Juni ist sie versäumt, womit der Anspruch verloren geht (§ 38 Abs 1 GebAG). -/
theorem frage_sachverstaendige_vier_wochen :
    rechtzeitig kal (tagNr 2026 6 1) (.ueberreicht (tagNr 2026 6 29)) = some .ja ∧
    rechtzeitig kal (tagNr 2026 6 1) (.ueberreicht (tagNr 2026 6 30)) = some .nein := by
  decide

open AustrianLawLean.GebAG.Sachverstaendige in
/-- **Frage:** Sie sind in Österreich als Sachverständiger mit Universitätsstudium tätig. Darf das Gericht Ihnen weniger als 29 Euro je Stunde zusprechen?
    **Antwort:** Nein, in der Regel nicht. Mit abgeschlossenem Universitätsstudium gilt ein Rahmen, der weit darüber liegt, und
    29 Euro je begonnener Stunde sind das Mindeste (seit 2024). Nur wenn in Verfahren mit Tarifbindung 20 Prozent abgezogen werden und ein
    geringeres Einkommen nachgewiesen ist, ist offen, ob das Ergebnis unter 29 Euro liegen darf (§ 34 Abs 1 bis 3 GebAG). -/
theorem frage_mindestsatz :
    satzZulaessig (tagNr 2026 1 1) .universitaet false true 2899 = some .nein ∧
    satzZulaessig (tagNr 2026 1 1) .universitaet true false 2899 = some .nein ∧
    satzZulaessig (tagNr 2026 1 1) .universitaet true true 2899 = some .offen := by
  decide

/-! ## Dolmetscher -/

open AustrianLawLean.GebAG.Dolmetscher in
/-- **Frage:** Sie sind in Österreich als zertifizierte Dolmetscherin an einem Sonntag auf Anordnung eine Stunde in einer Strafverhandlung. Bekommen Sie für die Mühewaltung mehr als 100 Euro?
    **Antwort:** Ja, 101 Euro: 40 Euro für die erste und 30 Euro für die zweite halbe Stunde, dazu 25 Prozent ab der zweiten und 30 Prozent für den Sonntag, auf volle Euro gerundet (§ 54 GebAG). -/
theorem frage_dolmetsch_sonntag :
    dolmetschGebuehr { beispielStunde with zertifiziert := true, erschwerteZeit := true } = some 10100 := by
  decide

open AustrianLawLean.GebAG.Dolmetscher in
/-- **Frage:** Sie übersetzen in Österreich für eine Strafsache ein kurzes Schreiben mit 10 Zeilen. Bekommen Sie nur 15 Euro?
    **Antwort:** Nein, je Auftrag stehen mindestens 20 Euro zu (§ 54 Abs 1 Z 1 GebAG). -/
theorem frage_mindestuebersetzung :
    uebersetzungsGebuehr (tagNr 2026 1 1) true 10 0 false = some 2000 := by
  decide

/-! ## Geschworene und Schöffen -/

open AustrianLawLean.GebAG.Laienrichter in
/-- **Frage:** Sie sind in Österreich als Schöffin in einer Verhandlung. Ist Ihre Pauschale für die versäumte Zeit höher als die eines Zeugen?
    **Antwort:** Ja, um die Hälfte: 30,90 statt 20,60 Euro je begonnener Stunde; wer die Pflichten nicht erfüllt oder keinen Vermögensnachteil bescheinigt, bekommt dafür aber nichts (§§ 55 und 57 GebAG). -/
theorem frage_schoeffen :
    pauschaleJeStunde (tagNr 2026 1 1) = some 3090 ∧ zeitentschaedigung (tagNr 2026 1 1) false true false .pauschale none 120 = .nichts := by
  decide

end AustrianLawLean.Fragen.SachverstaendigenGebuehr
