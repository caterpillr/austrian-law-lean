import AustrianLawLean.SbgSchOAG.Sprengel
import AustrianLawLean.SbgSchOAG.Schulsachaufwand
import AustrianLawLean.StmkPflSchErhG.Beitraege
import AustrianLawLean.StmkPflSchErhG.Gastschulbeitraege

/-!
# Fragen: Pflichtschulen in Salzburg und der Steiermark (Aufnahme, Sprengel, Beiträge)

Beispielfragen an die Module zum Salzburger Schulorganisations-Ausführungsgesetz 1995 (§ 23, § 35a, § 40a, § 40b) und zum
Steiermärkischen Pflichtschulerhaltungsgesetz 2004 (§ 30, § 35, § 37). Zu den Annahmen siehe die Dateiköpfe der
Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PflichtschulenLaender

open AustrianLawLean.Grundlagen
open AustrianLawLean.SbgSchOAG
open AustrianLawLean.StmkPflSchErhG

/-- **Frage (Salzburg):** Sie möchten Ihr Kind in eine Volksschule eines anderen Schulsprengels geben, ohne besonderen Förderbedarf und
ohne Ausschluss, und die Bildungsdirektion hat den Besuch nicht zugelassen. Muss diese Schule Ihr Kind aufnehmen?
    **Antwort:** Nein. Sie darf die Aufnahme ablehnen (§ 23 Abs 2 Z 2 und Z 3 des Salzburger Schulorganisations-Ausführungsgesetzes
    1995). -/
theorem frage_salzburg_sprengelfremd_ablehnbar :
    Sprengel.aufnahme true false false false .nein = .ablehnbar := by
  decide

/-- **Frage (Salzburg):** Sie haben einen sprengelfremden Schulbesuch beantragt, der Schulerhalter stimmt zu, und die Bildungsdirektion
untersagt ihn innerhalb der Frist nicht. Gilt die Bewilligung?
    **Antwort:** Ja. Die Bewilligung gilt als erteilt, wenn nicht innerhalb von drei Monaten untersagt wird (§ 35a Abs 4 und 5 des
    Salzburger Schulorganisations-Ausführungsgesetzes 1995). Stellen Sie den Antrag möglichst spätestens drei Monate vor dem geplanten
    Schulbesuch; das ist eine Sollfrist ohne genannte Folge (§ 35a Abs 2). -/
theorem frage_salzburg_schweigen_bewilligt :
    Sprengel.bewilligungFiktiv true .ja = .ja := by
  decide

/-- **Frage (Salzburg):** Der Schulerhalter der gewünschten Schule verweigert die Zustimmung, und die Verständigung darüber wurde Ihnen am
2. März 2027 zugestellt. Bis wann können Sie einen Bescheid verlangen?
    **Antwort:** Bis 16. März 2027. Ab der Zustellung haben Sie zwei Wochen; danach ist ein Antrag auf Bescheid zu spät (§ 35a Abs 3
    des Salzburger Schulorganisations-Ausführungsgesetzes 1995). Fällt das Ende auf ein Wochenende oder einen Feiertag, haben Sie bis zum
    nächsten Werktag Zeit (§ 33 Abs 2 AVG). -/
theorem frage_salzburg_bescheidantrag :
    Sprengel.bescheidantragRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 16⟩ = .ja ∧
      Sprengel.bescheidantragRechtzeitig ⟨2027, 3, 2⟩ ⟨2027, 3, 17⟩ = .nein := by
  decide +kernel

/-- **Frage (Salzburg):** Ihr Kind wurde vom Besuch seiner Schule ausgeschlossen und besucht deshalb nach der Aufnahme nach § 35a eine
allgemeine Schule außerhalb seines Sprengels. Hat deren Schulerhalter Anspruch auf Schulsachaufwand gegen Ihre Wohnsitzgemeinde?
    **Antwort:** Ja. Dafür gibt es einen Anspruch gegen die Wohnsitzgemeinde (§ 40a Abs 2 Z 2 des Salzburger
    Schulorganisations-Ausführungsgesetzes 1995). -/
theorem frage_salzburg_ausschluss_anspruch :
    Schulsachaufwand.anspruch40a true false true true .nein = some .ja ∧
      Schulsachaufwand.anspruch40a true false false true .nein = some .nein := by
  decide

/-- **Frage (Steiermark):** Ihr Kind hat den Hauptwohnsitz außerhalb des Schulsprengels und wohnt im Sprengel nur zum Schulbesuch. Muss
der Erhalter der aufnehmenden Schule Ihrer Hauptwohnsitzgemeinde dafür einen Gastschulbeitrag vorschreiben?
    **Antwort:** Ja, außer es besteht eine Vereinbarung mit der Gemeinde. Wer nur pendelt oder dort bloß einen Nebenwohnsitz gemeldet hat, ohne
    dort zu nächtigen, erfüllt diesen Fall nicht (§ 35 Abs 1 Z 2 und Abs 2 des Steiermärkischen Pflichtschulerhaltungsgesetzes 2004;
    LVwG Steiermark 70.35-992/2023). -/
theorem frage_steiermark_gastschulbeitrag :
    Gastschulbeitraege.gastschulbeitragAusgeloest true false true false = true ∧
      Gastschulbeitraege.vorschreibungNoetig true true = false := by
  decide

/-- **Frage (Steiermark):** Die Kosten lassen sich nicht ohne Rest auf alle Schülerinnen und Schüler teilen. Steht fest, wie der
Gastschulbeitrag je Kind in der Steiermark gerundet wird?
    **Antwort:** Das ist offen. Das Gesetz teilt die sonstigen Schulerhaltungskosten durch die Gesamtzahl und sagt nichts über Rundung
    (§ 35 Abs 3 des Steiermärkischen Pflichtschulerhaltungsgesetzes 2004). -/
theorem frage_steiermark_kopfquote :
    Gastschulbeitraege.kopfquote 1000 3 = none ∧ Gastschulbeitraege.kopfquote 1000 4 = some 250 := by
  decide

/-- **Frage (Steiermark):** Ihre Gemeinde erhebt keine Beschwerde gegen die Vorschreibung der Schulerhaltungsbeiträge für 2027. Sind sie in
zwei Teilbeträgen zu zahlen?
    **Antwort:** Ja, in zwei gleichen Teilen am 31. März und am 30. September 2027. Vorzuschreiben sind sie bis 30. November 2026
    (§ 37 Abs 1 und 4 des Steiermärkischen Pflichtschulerhaltungsgesetzes 2004). -/
theorem frage_steiermark_teilbetraege :
    Beitraege.teilbetragsFaelligkeiten 2027 = (⟨2027, 3, 31⟩, ⟨2027, 9, 30⟩) ∧
      Beitraege.teilbetraege true 1000 = some (500, 500) ∧
      Beitraege.vorschreibungRechtzeitig 2026 true ⟨2026, 11, 30⟩ = .ja := by
  decide

end AustrianLawLean.Fragen.PflichtschulenLaender
