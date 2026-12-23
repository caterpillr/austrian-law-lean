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
    klageVorFristablauf ⟨2026, 12, 5⟩ (tagNr 2027 3 6) = some false ∧
    kostenersatzNachParagraf45 true false false true = false := by
  decide

open AHG.Haftung AVG.Fristen Grundlagen.Wertung in
/-- **Frage:** Der Schaden ist am 1. März 2022 entstanden, ich habe aber erst am 1. März 2031 davon erfahren. Habe ich für die
Amtshaftungsklage noch drei Jahre Zeit? **Antwort:** Nein, die Frist endet am 1. März 2032, zehn Jahre nach der Entstehung: Wer vor
Ablauf der zehn Jahre Kenntnis erlangt, muss noch innerhalb dieser Frist klagen (§ 6 Abs 1 AHG, OGH RS0130160). Angenommen: keine
gerichtlich strafbare Handlung, keine rechtsverletzende Entscheidung mit späterer Rechtskraft, keine Aufforderung und keine sonstige Hemmung. -/
theorem frage_spaete_kenntnis :
    beispielVerjaehrt { kenntnis := some ⟨2031, 3, 1⟩, entstehung := ⟨2022, 3, 1⟩, strafbar := .nein } (tagNr 2032 3 1) = some .nein ∧
    beispielVerjaehrt { kenntnis := some ⟨2031, 3, 1⟩, entstehung := ⟨2022, 3, 1⟩, strafbar := .nein } (tagNr 2032 3 2) = some .ja := by
  decide +kernel

open AHG.Haftung AVG.Fristen Grundlagen.Wertung in
/-- **Frage:** Für meinen Anspruch gilt die zehnjährige Frist, die am 9. Oktober 2036 abläuft, aber die rechtsverletzende
Entscheidung wird erst am 15. Juni 2038 rechtskräftig. Ist der Anspruch dann schon verjährt? **Antwort:** Nein, auch die
zehnjährige Frist endet nicht vor einem Jahr nach der Rechtskraft (§ 6 Abs 1 AHG, OGH RS0050336); die Klage am 15. Juni 2039 ist
rechtzeitig. Angenommen: Die Voraussetzungen der zehnjährigen Frist (§ 6 Abs 1 Satz 2) liegen vor. -/
theorem frage_zehn_jahre_rechtskraft :
    beispielVerjaehrt { beispielVerjaehrung with strafbar := .ja, rechtskraft := some ⟨2038, 6, 15⟩ } (tagNr 2039 6 15) = some .nein := by
  decide +kernel

open AHG.Haftung AVG.Fristen in
/-- **Frage:** Die drei Jahre sind schon um, das Jahr nach der Rechtskraft läuft noch, und erst jetzt fordere ich den Rechtsträger
auf. Gewinne ich dadurch Zeit über dieses Jahr hinaus? **Antwort:** Das ist offen, wenn die drei Monate über das Ende des Jahres
hinausreichen: In OGH 1 Ob 55/04a wurde eine Verlängerung zugrunde gelegt, die nicht bestritten war. Sind die drei Monate vor dem Ende
des Jahres vorbei, gewinne ich nichts (OGH 1 Ob 373/98d). Bis zum Ende des Jahres ist die Klage jedenfalls rechtzeitig. Beispiel:
Kenntnis am 10. Jänner 2026, Rechtskraft am 1. Februar 2028, Aufforderung am 31. Jänner 2029. -/
theorem frage_aufforderung_im_mindestjahr :
    beispielVerjaehrt beispielAufforderungImMindestjahr (tagNr 2029 2 1) = some .nein ∧
    beispielVerjaehrt beispielAufforderungImMindestjahr (tagNr 2029 3 1) = some .offen := by
  decide +kernel

open AHG.Haftung AVG.Fristen Grundlagen.Wertung in
/-- **Frage:** Ich habe am 24. Juli 2017 vom Schaden erfahren. Zählt die Zeit vom 22. März bis 30. April 2020 bei der Verjährung mit?
**Antwort:** Nein, diese Zeit wird nicht eingerechnet (§ 2 1. COVID-19-Justiz-Begleitgesetz, OGH 1 Ob 87/23k). Ohne Aufforderung und andere
Hemmung endet die Frist deshalb nicht am 24. Juli 2020, sondern am 2. September 2020. Angenommen: keine gerichtlich strafbare Handlung und
keine rechtsverletzende Entscheidung mit späterer Rechtskraft. -/
theorem frage_fruehling_2020 :
    beispielVerjaehrt (beispielSeit ⟨2017, 7, 24⟩) (tagNr 2020 9 2) = some .nein ∧
    beispielVerjaehrt (beispielSeit ⟨2017, 7, 24⟩) (tagNr 2020 9 3) = some .ja := by
  decide +kernel

end AustrianLawLean.Fragen.Amtshaftung
