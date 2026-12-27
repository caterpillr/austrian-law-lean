import AustrianLawLean.WaffG.Waffenbegriff
import AustrianLawLean.WaffG.BesitzUndFuehren
import AustrianLawLean.WaffG.Jugendliche
import AustrianLawLean.WaffG.Drittstaatsangehoerige
import AustrianLawLean.WaffG.SportschuetzeUndSchiessstaette

/-!
# Fragen: Darf ich diese Waffe haben und mitnehmen?

Fragen zu den §§ 1 bis 14 des Waffengesetzes 1996. Die Antworten gelten im Modell; Fassungen und Grenzen stehen in den Köpfen der verwendeten Module.
Zu Waffenbesitzkarte, Waffenpass und Registrierung siehe `Fragen.Waffen`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Waffenbesitz

open Grundlagen.Wertung.Wertung
open WaffG

/-- **Frage:** Dürfen Sie Ihrer sechzehnjährigen Tochter einen Pfefferspray geben? **Antwort:** Nein. Pfefferspray ist in Österreich eine Waffe, und unter 18 ist der Besitz von Waffen verboten. Eine Ausnahme kann die Behörde dafür nicht bewilligen. Wer ihr den Spray überlässt, riskiert eine Geldstrafe von 900 bis 5 000 Euro. -/
theorem frage_pfefferspray_tochter :
    Waffenbegriff.abwehrmittel.istWaffe = ja ∧ { Jugendliche.siebzehnMitLuftdruckgewehr with alter := 16, sache := .andereWaffe }.verboten = ja ∧
    Jugendliche.antragSport.darfBewilligen .andereWaffe nein = nein := by
  decide

/-- **Frage:** Darf Ihr siebzehnjähriger Sohn ein Luftdruckgewehr mit 4,5 mm haben, um im Verein zu schießen? **Antwort:** Nur mit Bewilligung. Sie als gesetzlicher Vertreter können sie in Österreich für ihn beantragen, wenn er mindestens 16, verlässlich und reif genug ist. Ob die Behörde sie erteilt, liegt in ihrem Ermessen. Für die sichere Verwahrung sind dann Sie verantwortlich. Auf einer behördlich genehmigten Schießstätte darf er auch ohne Bewilligung schießen. -/
theorem frage_luftdruckgewehr_sohn :
    Jugendliche.siebzehnMitLuftdruckgewehr.verboten = ja ∧ { Jugendliche.siebzehnMitLuftdruckgewehr with bewilligt := some .sport }.verboten = nein ∧ { Jugendliche.antragSport with alter := 17 }.darfBewilligen .minderwirksam nein = ja ∧
    { Jugendliche.antragSport with alter := 15 }.darfBewilligen .minderwirksam nein = nein ∧ Jugendliche.verwahrung true 17 = .gesetzlicherVertreter ∧
    SportschuetzeUndSchiessstaette.Regel.schusswaffen.gilt (.schiessstaette true) = false := by
  decide

/-- **Frage:** Ein Freund borgt Ihnen für eine Woche sein Jagdgewehr. Ist das rechtlich schon ein Erwerb? **Antwort:** Ja. In Österreich erwerben Sie eine Waffe, sobald Sie den Besitz bekommen, auch ohne Kauf und ohne Bezahlung. Sie brauchen deshalb für ein Gewehr der Kategorie C eine Waffenbesitzkarte, einen Waffenpass oder eine gültige Jagdkarte, und Ihr Freund darf es Ihnen sonst nicht geben. -/
theorem frage_gewehr_geborgt : BesitzUndFuehren.erwerb .keinZugriff .innehabung false false = true ∧ BesitzUndFuehren.Lage.innehabung.besitz = true := by
  decide

/-- **Frage:** Dürfen Sie im Waffengeschäft eine Pistole in die Hand nehmen, obwohl Sie keine Waffenbesitzkarte haben? **Antwort:** Ja, beim Verkaufsgespräch im Geschäft eines befugten Händlers gilt das in Österreich nicht als Besitz. Beim Kauf von privat gibt es diese Ausnahme nicht. Mitnehmen dürfen Sie die Pistole erst mit der nötigen Bewilligung. -/
theorem frage_pistole_im_geschaeft :
    (BesitzUndFuehren.Lage.verkaufsgespraech true).besitz = false ∧ (BesitzUndFuehren.Lage.verkaufsgespraech false).besitz = true ∧ BesitzUndFuehren.Lage.innehabung.besitz = true := by
  decide

/-- **Frage:** Wie müssen Sie ein Gewehr im Auto zum Büchsenmacher bringen, wenn Sie nur eine Waffenbesitzkarte haben? **Antwort:** Entladen und in einem geschlossenen Behältnis, und nur für diesen Weg. Dann führen Sie die Waffe in Österreich nicht, sondern transportieren sie bloß. Ist sie geladen oder liegt sie offen da, führen Sie sie, und dafür brauchen Sie in der Regel einen Waffenpass. -/
theorem frage_transport_im_auto :
    BesitzUndFuehren.gewehrImKoffer.fuehrt = nein ∧ { BesitzUndFuehren.gewehrImKoffer with geladeneSchusswaffe := true }.fuehrt = ja ∧ { BesitzUndFuehren.gewehrImKoffer with geschlossenesBehaeltnis := false }.fuehrt = ja := by
  decide

/-- **Frage:** Sie sind als Flüchtling anerkannt und leben in Österreich. Dürfen Sie einen Pfefferspray kaufen? **Antwort:** Nein. Wer aus einem Drittstaat kommt und hier lebt, darf Waffen und Munition erst mit bestimmten Aufenthaltstiteln besitzen, vor allem mit dem „Daueraufenthalt – EU“. Der Status als Asylberechtigter reicht nicht, die Rot-Weiß-Rot – Karte auch nicht. Für Schusswaffen und Munition droht sogar eine gerichtliche Strafe, sonst eine Geldstrafe bis 3 600 Euro. -/
theorem frage_asylberechtigt_pfefferspray :
    Waffenbegriff.abwehrmittel.istWaffe = ja ∧ Drittstaatsangehoerige.waffenVerboten .anderer (.rechtmaessig ja true .asylberechtigt) = ja ∧
    Drittstaatsangehoerige.waffenVerboten .anderer (.rechtmaessig ja true .andererTitel) = ja ∧ Drittstaatsangehoerige.waffenVerboten .anderer (.rechtmaessig ja true .daueraufenthaltEu) = nein := by
  decide

/-- **Frage:** Dürfen Sie ohne Waffenbesitzkarte auf einem Schießstand schießen? **Antwort:** Ja, wenn die Schießstätte in Österreich behördlich genehmigt ist. Dort gelten die Regeln über Besitz und Führen von Schusswaffen nicht. Haben Sie ein Waffenverbot, dürfen Sie auch dort nicht schießen. Auf dem eigenen Grundstück gilt die Ausnahme nicht. -/
theorem frage_schiessstand :
    SportschuetzeUndSchiessstaette.Regel.schusswaffen.gilt (.schiessstaette true) = false ∧ SportschuetzeUndSchiessstaette.Regel.waffenverbot.gilt (.schiessstaette true) = true ∧
    SportschuetzeUndSchiessstaette.Regel.schusswaffen.gilt .sonst = true := by
  decide

/-- **Frage:** Sie sind erst seit drei Monaten im Schützenverein. Können Sie schon Sportschütze im Sinn des Waffengesetzes sein? **Antwort:** Ja, wenn Sie in den letzten zwölf Monaten an mindestens drei Schießwettbewerben teilgenommen haben. Sonst müssen Sie in Österreich mindestens zwölf Monate lang im Schnitt einmal im Monat als Mitglied schießen. In beiden Fällen muss der Verein das bestätigen und selbst als Sportschützenverein gelten. -/
theorem frage_sportschuetze_drei_monate :
    { SportschuetzeUndSchiessstaette.einJahrDabei with monate := 3, termine := 12 }.sportschuetze = false ∧ { SportschuetzeUndSchiessstaette.einJahrDabei with monate := 3, termine := 3, wettbewerbe := 3 }.sportschuetze = true ∧
    SportschuetzeUndSchiessstaette.einJahrDabei.sportschuetze = true ∧ { SportschuetzeUndSchiessstaette.einJahrDabei with vereinBestaetigt := false }.sportschuetze = false := by
  decide

/-- **Frage:** Brauchen Sie für das Griffstück einer Pistole eine Bewilligung, auch wenn Sie den Rest nicht haben? **Antwort:** Ja. Seit 28. April 2026 zählt das Griffstück in Österreich zu den wesentlichen Bestandteilen, und für die gelten die Regeln über Schusswaffen. Dasselbe gilt für Lauf, Trommel, Verschluss, Rahmen und Gehäuse, solange sie verwendbar sind. Schrauben und Magazine gehören nicht dazu. Für Teile, die Sie schon vorher hatten, gibt es Übergangsregeln (§ 58 WaffG). -/
theorem frage_griffstueck :
    (Waffenbegriff.Ding.bestandteil .griffstueck true false false).alsSchusswaffe = ja ∧ (Waffenbegriff.Ding.bestandteil .lauf true false false).alsSchusswaffe = ja ∧ (Waffenbegriff.Ding.bestandteil .sonstiges true false false).alsSchusswaffe = nein := by
  decide

end AustrianLawLean.Fragen.Waffenbesitz
