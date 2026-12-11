import AustrianLawLean.AHG.Haftung

/-!
# Fragen: Amtshaftung

Beispielfragen an die Module von AP 79 (Amtshaftungsgesetz). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Amtshaftung

/-! ## Amtshaftung -/

open AHG.Haftung in
/-- **Frage:** Die Behörde hat mir einen rechtswidrigen Bescheid zugestellt, ich habe aber keine Beschwerde erhoben; der Schaden beträgt 8 000 Euro und wäre mit der Beschwerde vermeidbar gewesen. Kann ich vom Rechtsträger Amtshaftung verlangen? **Antwort:** Nein, der Ersatzanspruch besteht nicht, wenn der Geschädigte den Schaden durch Rechtsmittel oder durch Beschwerde beim Verwaltungsgericht hätte abwenden können (§ 2 Abs 2 AHG); das setzt nach OGH RS0052920 und RS0027565 voraus, dass die Beschwerde nicht offenbar aussichtslos war (`offenbarAussichtslos := .nein`) und das Unterlassen sorglos war (`sorglos := .ja`), was hier ausdrücklich angenommen ist. Bleiben diese Wertungen offen, meldet das Modell `rettungspflichtOffen`. -/
theorem frage_beschwerde_unterlassen :
    pruefe { vollziehung := true, rechtswidrig := true, verschulden := .leicht, schadenCent := 800000,
             abwendbarCent := 800000, rechtsmittelErgriffen := false,
             offenbarAussichtslos := .nein, sorglos := .ja } = .rettungspflichtVerletzt ∧
    pruefe { vollziehung := true, rechtswidrig := true, verschulden := .leicht, schadenCent := 800000,
             abwendbarCent := 800000, rechtsmittelErgriffen := false } = .rettungspflichtOffen := by
  decide

open AHG.Haftung in
/-- **Frage:** Ein Beamter hat mich schuldhaft geschädigt. Kann ich ihn persönlich klagen? **Antwort:** Nein, den Ersatz kann man gegen das Organ im ordentlichen Rechtsweg nicht geltend machen, nur gegen den Rechtsträger (§ 1 Abs 1 und § 9 Abs 5 AHG); der OGH lässt auch keinen Anspruch nach dem allgemeinen bürgerlichen Recht gegen das Organ zu (RS0022989). -/
theorem frage_beamter_klagen : klagbar .organ = false ∧ klagbar .rechtstraeger = true := by decide

open AHG.Haftung in
/-- **Frage:** Der Verwaltungsgerichtshof hat ein Erkenntnis erlassen, das meinen Schaden verursacht hat. Kann ich daraus Amtshaftung ableiten? **Antwort:** Nein, aus einem Erkenntnis des Verfassungsgerichtshofes, des Obersten Gerichtshofes und des Verwaltungsgerichtshofes kann ein Ersatzanspruch nicht abgeleitet werden (§ 2 Abs 3 AHG). -/
theorem frage_hoechstgericht :
    pruefe { vollziehung := true, rechtswidrig := true, verschulden := .grob, schadenCent := 500000,
             abwendbarCent := 0, rechtsmittelErgriffen := true,
             ausHoechstgerichtlichemErkenntnis := true } = .hoechstgerichtlichesErkenntnis := by
  decide

open AHG.Haftung in
/-- **Frage:** Der Rechtsträger hat mir den Schaden ersetzt. Kann er sich beim Sachbearbeiter das Geld wiederholen, wenn dieser nur leicht fahrlässig gehandelt hat? **Antwort:** Nein, Rückersatz gibt es nur bei Vorsatz oder grober Fahrlässigkeit (§ 3 Abs 1 AHG); bei grober Fahrlässigkeit kann das Gericht aus Gründen der Billigkeit mäßigen (§ 3 Abs 2). -/
theorem frage_regress :
    regress .leicht = false ∧ regress .grob = true ∧ maessigungMoeglich .grob = true := by decide

open AHG.Haftung AVG.Fristen in
/-- **Frage:** Ich habe den Rechtsträger am 5. Dezember 2026 schriftlich zur Anerkennung aufgefordert und will am 6. März 2027 klagen. Muss ich noch warten? **Antwort:** Nein, die Frist von drei Monaten, die der Rechtsträger für seine Erklärung hat, endet am 5. März 2027 (§ 8 Abs 1 AHG); wer erst danach klagt, riskiert keinen Kostenersatz nach § 8 Abs 2. -/
theorem frage_aufforderung_frist :
    klageVorFristablauf ⟨2026, 12, 5⟩ (tagNr 2027 3 6) = false ∧
    kostenersatzNachParagraf45 true false false true = false := by
  decide

end AustrianLawLean.Fragen.Amtshaftung
