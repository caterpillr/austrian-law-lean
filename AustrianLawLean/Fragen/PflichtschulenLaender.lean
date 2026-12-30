import AustrianLawLean.SbgSchOAG.Sprengel
import AustrianLawLean.SbgSchOAG.Schulsachaufwand
import AustrianLawLean.StmkPflSchErhG.Beitraege
import AustrianLawLean.StmkPflSchErhG.Gastschulbeitraege

/-!
# Fragen: Pflichtschulen in Salzburg und der Steiermark (Aufnahme, Sprengel, Beiträge)

Beispielfragen an die Module zum Salzburger Schulorganisations-Ausführungsgesetz 1995 (§ 23, § 35a, § 40a, § 40b) und zum
Steiermärkischen Pflichtschulerhaltungsgesetz 2004 (§ 30, § 35, § 37). Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PflichtschulenLaender

open AustrianLawLean.Grundlagen
open AustrianLawLean.SbgSchOAG
open AustrianLawLean.StmkPflSchErhG

/-- **Frage (Salzburg):** Mein Kind wohnt im Schulsprengel einer Volksschule in Salzburg und möchte in eine Volksschule eines anderen
Sprengels wechseln, ohne besonderen Förderbedarf und ohne Ausschluss. Muss die andere Schule es aufnehmen?
    **Antwort:** Nein. Sie darf die Aufnahme ablehnen (§ 23 Abs 2 Z 2 des Salzburger Schulorganisations-Ausführungsgesetzes 1995). Nur
    wenn die Schule zustimmt und die Bildungsdirektion bewilligt (§ 35a Abs 1), besucht das Kind sie. -/
theorem frage_salzburg_sprengelfremd_ablehnbar :
    Sprengel.aufnahme true false false .nein = .ablehnbar := by
  decide

/-- **Frage (Salzburg):** Ich habe für mein Kind einen sprengelfremden Schulbesuch beantragt, die Schule stimmt zu, und die
Bildungsdirektion sagt innerhalb der Frist nichts. Gilt die Bewilligung dann?
    **Antwort:** Ja, nach dem Wortlaut von § 35a Abs 4: Die Bewilligung gilt als erteilt, wenn die Bildungsdirektion innerhalb der
    Entscheidungsfrist von drei Monaten (§ 35a Abs 5) nicht untersagt. Ob die Frist wegen der Lage im Frühjahr 2020 verlängert ist,
    rechnet das Modell nicht; steht das fest, ist die Antwort offen. Wenn die Behörde zu Recht hätte untersagen müssen, ist das nach dem
    Gesetz eine Pflicht, die sie nicht erfüllt hat. -/
theorem frage_salzburg_schweigen_bewilligt :
    Sprengel.bewilligungFiktiv true .ja = .ja := by
  decide

/-- **Frage (Salzburg):** Mein Kind wurde vom Besuch der Schule ausgeschlossen (§ 49 Abs 1 SchUG) und besucht jetzt eine allgemeine Schule
außerhalb seines Sprengels, nach einer Aufnahme nach § 35a. Zahlt meine Wohnsitzgemeinde den Schulsachaufwand?
    **Antwort:** Ja. Das Salzburger Schulorganisations-Ausführungsgesetz gibt dafür einen Anspruch gegenüber der Wohnsitzgemeinde
    (§ 40a Abs 2 Z 2). Besucht das Kind dagegen eine Schule im eigenen Sprengel, gibt § 40a keinen Anspruch. -/
theorem frage_salzburg_ausschluss_anspruch :
    Schulsachaufwand.anspruch40a true false true true .nein = some .ja ∧
      Schulsachaufwand.anspruch40a true false false true .nein = some .nein := by
  decide

/-- **Frage (Steiermark):** Mein Kind hat den Hauptwohnsitz in einer Gemeinde außerhalb des Schulsprengels und wohnt im Schulsprengel nur
für den Schulbesuch. Muss meine Gemeinde einen Gastschulbeitrag an die Schule zahlen, die mein Kind besucht?
    **Antwort:** Ja, nach § 35 Abs 1 Z 2 des Steiermärkischen Pflichtschulerhaltungsgesetzes 2004. Besteht eine Vereinbarung nach § 30 Abs 5,
    entfallen Vorschreibung und Entrichtung (§ 35 Abs 2). Pendelt das Kind nur von außerhalb des Sprengels, trifft Z 2 nicht zu. -/
theorem frage_steiermark_gastschulbeitrag :
    Gastschulbeitraege.gastschulbeitragAusgeloest true false true false = true ∧
      Gastschulbeitraege.vorschreibungNoetig true true = false := by
  decide

/-- **Frage (Steiermark):** Wie hoch ist der Gastschulbeitrag je Kind, wenn die sonstigen Schulerhaltungskosten 1000 Cent und die Schülerzahl
drei beträgt?
    **Antwort:** Das ist offen. Das Gesetz teilt die Kosten durch die Gesamtzahl der Schüler (§ 35 Abs 3), sagt aber nichts über Rundung;
    geht die Division nicht auf, gibt das Modell keine Summe aus. Bei vier Kindern wären es 250 Cent. -/
theorem frage_steiermark_kopfquote :
    Gastschulbeitraege.kopfquote 1000 3 = none ∧ Gastschulbeitraege.kopfquote 1000 4 = some 250 := by
  decide

/-- **Frage (Steiermark):** Wann muss meine Wohnsitzgemeinde die Schulerhaltungsbeiträge für das Jahr 2027 bezahlen, wenn sie keine Beschwerde
gegen die Vorschreibung erhebt, und wann müssen sie vorgeschrieben sein?
    **Antwort:** Die Beiträge werden in zwei gleichen Teilbeträgen fällig, am 31. März und am 30. September des Beitragsjahres (§ 37 Abs 4 des
    Steiermärkischen Pflichtschulerhaltungsgesetzes 2004). Vorschreiben muss der Schulerhalter bis 30. November des Vorjahres (§ 37 Abs 1 des
    Gesetzes), für 2027 also bis 30. November 2026. Ist der Betrag nicht in zwei gleiche Cent teilbar, rechnet das Modell keine Teilbeträge. -/
theorem frage_steiermark_teilbetraege :
    Beitraege.teilbetragsFaelligkeiten 2027 = (⟨2027, 3, 31⟩, ⟨2027, 9, 30⟩) ∧
      Beitraege.teilbetraege true 1000 = some (500, 500) ∧
      Beitraege.vorschreibungRechtzeitig 2026 true ⟨2026, 11, 30⟩ = .ja := by
  decide

end AustrianLawLean.Fragen.PflichtschulenLaender
