import AustrianLawLean.VbgPFG.Foerderung
import AustrianLawLean.SbgPFG.Foerderung
import AustrianLawLean.KtnPFG.Foerderung

/-!
# Fragen: Landesparteienförderung (Vorarlberg, Salzburg, Kärnten)

Beispielfragen an die Module `VbgPFG/Foerderung`, `SbgPFG/Foerderung` und `KtnPFG/Foerderung`. Die Antworten gelten im Modell
(siehe Dateikopf der Module), mit den Eingaben, die die Fragen selbst nennen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesParteienfoerderung

/-! ## Landesparteienförderung -/

open AustrianLawLean.VbgPFG.Foerderung in
/-- **Frage:** Eine Partei hat bei der letzten Landtagswahl in Vorarlberg kandidiert und hat zwei Abgeordnete im Landtag.
Bekommt sie den Sockelbetrag (Eingabe: 130 000 Euro, also 13 000 000 Cent)?
**Antwort:** Nein, der Sockelbetrag verlangt mindestens drei Abgeordnete (§ 3 Abs 2 PFG); mit zwei Abgeordneten bleibt er 0. -/
theorem vbg_zwei_abgeordnete_kein_sockel :
    sockel 13000000 { wahlvorschlag := true, abgeordnete := 2, stimmen := 0 } = 0 := by
  decide

open AustrianLawLean.VbgPFG.Foerderung in
/-- **Frage:** Die Partei aus Vorarlberg reicht den Antrag für das Förderjahr am 1. Oktober ein. Ist das rechtzeitig?
**Antwort:** Nein, der Antrag muss bis 30. September des Förderjahres eingebracht sein (§ 4 Abs 1 PFG); der Stichtag wird nicht
verschoben (Lesart des Modells). Die Zweimonatsfrist für neu im Landtag vertretene Parteien ist nicht gefragt und nicht modelliert. -/
theorem vbg_antrag_1_oktober_verspaetet : rechtzeitig 10 1 = false := by
  decide

open AustrianLawLean.SbgPFG.Foerderung in
/-- **Frage:** Eine im Salzburger Landtag vertretene Partei hat zwei Mitglieder des Landtags in ihrem Wahlvorschlag. Bekommt sie
im Jahr insgesamt mehr als 250 000 Euro?
**Antwort:** Ja, sie bekommt 363 699 Euro: den Sockelbetrag von 112 950 Euro und zweimal das 1,11-Fache des Sockels (§ 4 Abs 1 bis 3 PFG). -/
theorem sbg_zwei_mitglieder_ueber_250000 :
    jahresbetragCent { landtagsvertreten := true, mitglieder := 2 } > 25000000 := by
  decide

open AustrianLawLean.KtnPFG.Foerderung in
/-- **Frage:** Eine Landtagspartei in Kärnten hat ein Mitglied im Landtag, das Monatsentgelt ist mit 5 000 Euro (Eingabe) angesetzt.
Bekommt sie im Jahr mehr als 500 000 Euro?
**Antwort:** Ja, im Modell beträgt der Jahresbetrag 695 000 Euro: beide Sockelbeträge und die beiden Steigerungen mit dem
Siebenfachen beziehungsweise Vierzigfachen des Monatsentgeltes (§ 3 Abs 3 bis 6 K-PFG). Kürzungen nach § 3 Abs 6a bis 8 sind nicht
modelliert. -/
theorem ktn_ein_mitglied_ueber_500000 :
    jahresbetragCent { monatsentgeltCent := 500000, mitglieder := 1 } > 50000000 := by
  decide

open AustrianLawLean.KtnPFG.Foerderung in
/-- **Frage:** Der Rechenschaftsbericht einer Kärntner Landtagspartei geht am 16. Juni des Folgejahres bei der Landesregierung ein.
Ist das rechtzeitig?
**Antwort:** Nein, der Bericht muss bis zum 15. Juni des Folgejahres übermittelt sein (§ 4 Abs 4 K-PFG). -/
theorem ktn_bericht_16_juni_verspaetet : rechenschaftRechtzeitig 6 16 = false := by
  decide

end AustrianLawLean.Fragen.LandesParteienfoerderung
