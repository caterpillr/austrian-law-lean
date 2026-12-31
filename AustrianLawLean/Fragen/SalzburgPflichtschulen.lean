import AustrianLawLean.SbgSchOAG.Ganztag
import AustrianLawLean.SbgSchOAG.Errichtung
import AustrianLawLean.SbgSchOAG.Sachaufwand

/-!
# Fragen: Salzburger Pflichtschulen (ganztägige Schule, Deutschförderung, Sommerschule, Schulcluster, Gemeinden)

Beispielfragen an die Module zum Salzburger Schulorganisations-Ausführungsgesetz 1995 (§§ 21, 24, 25, 27, 28c, 37, 42, 46). Zu den
Annahmen siehe die Dateiköpfe der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SalzburgPflichtschulen

open AustrianLawLean.Grundlagen
open AustrianLawLean.SbgSchOAG

/-- **Frage (Salzburg):** An Ihrer als ganztägige Schulform geführten Volksschule sind an drei Tagen der Woche 15 Kinder für die Nachmittagsbetreuung angemeldet, an den
anderen zwei nicht. Muss es eine Tagesbetreuung geben?
    **Antwort:** Ja. Die Mindestzahl von 15 muss an mindestens drei Tagen einer Woche erreicht sein; die Betreuung steht unter dem
    Vorbehalt der Lehrerstunden und Räume (§ 27 Abs 4 und § 14 Abs 3 Salzburger Schulorganisations-Ausführungsgesetz 1995). -/
theorem frage_salzburg_tagesbetreuung_drei_tage :
    Ganztag.tagesbetreuung ⟨2027, 9, 1⟩ false false false [15, 15, 15, 8, 8] false = some .einzurichten := by
  decide +kernel

/-- **Frage (Salzburg):** An Ihrer Volksschule sind nur 12 Kinder für die Nachmittagsbetreuung angemeldet, und ohne sie gäbe es keine
schulische Betreuung. Reicht das, wenn die Gruppe über Schularten hinweg geführt wird?
    **Antwort:** Ja. Dann genügen 12 angemeldete Kinder (§ 27 Abs 4 Salzburger Schulorganisations-Ausführungsgesetz 1995). -/
theorem frage_salzburg_zwoelf_kinder :
    Ganztag.tagesbetreuung ⟨2027, 9, 1⟩ false true true [12, 12, 12, 12, 12] false = some .einzurichten := by
  decide +kernel

/-- **Frage (Salzburg):** In der Klasse Ihres Kindes mit 25 Schülern sollen Unterricht und Betreuung verschränkt werden. Alle sind
angemeldet, die Eltern von 16 Kindern stimmen zu. Genügt das?
    **Antwort:** Nein. Nötig ist die Zustimmung für mindestens zwei Drittel der Kinder, bei 25 also für 17 (§ 27 Abs 3 Salzburger
    Schulorganisations-Ausführungsgesetz 1995). -/
theorem frage_salzburg_verschraenkt :
    Ganztag.verschraenktErfordernisse ⟨2027, 9, 1⟩ (Ganztag.musterKlasse 25 16) = some false
      ∧ Ganztag.verschraenktErfordernisse ⟨2027, 9, 1⟩ (Ganztag.musterKlasse 25 17) = some true := by
  decide +kernel

/-- **Frage (Salzburg):** An der Schule Ihres Kindes brauchen acht Kinder eine Deutschförderklasse. Muss sie eingerichtet werden?
    **Antwort:** Ja. Ab acht Kindern ist sie einzurichten, auch klassen-, schulstufen- oder schulartübergreifend; bei weniger wird im Regelfall
    integrativ unterrichtet (§ 24 Abs 2 Salzburger Schulorganisations-Ausführungsgesetz 1995). -/
theorem frage_salzburg_deutschfoerderung :
    Ganztag.foerderung ⟨2027, 9, 1⟩ 8 = some .einzurichten ∧ Ganztag.foerderung ⟨2027, 9, 1⟩ 7 = some .integrativ := by
  decide +kernel

/-- **Frage (Salzburg):** Darf eine Gruppe in der Sommerschule einer 4. Klasse 16 Kinder umfassen?
    **Antwort:** Nein. Bis zur 8. Schulstufe sind höchstens 15 Kinder je Gruppe erlaubt, mindestens sechs (§ 25 Salzburger
    Schulorganisations-Ausführungsgesetz 1995). -/
theorem frage_salzburg_sommergruppe :
    Ganztag.sommerGruppeZulaessig ⟨2027, 7, 12⟩ 16 4 = some false := by
  decide +kernel

/-- **Frage (Salzburg):** Drei Pflichtschulen mit zusammen 190 Schülern sollen zu einem Schulcluster werden. Braucht es dafür die
Zustimmung der Zentralausschüsse der Lehrer?
    **Antwort:** Ja. Unter 200 Schülern, über 1.300 Schülern oder bei mehr als drei Schulen ist ihre Zustimmung nötig; außerdem ist die
    Mindestzahl von 200 nur ausnahmsweise unterschreitbar (§ 28c Abs 2 und 5 Salzburger Schulorganisations-Ausführungsgesetz 1995). -/
theorem frage_salzburg_cluster_zustimmung :
    Errichtung.zentralausschussNoetig ⟨2027, 9, 1⟩ (Errichtung.musterCluster 190) = some true := by
  decide +kernel

/-- **Frage (Salzburg):** Ihre Volksschule hat seit zwei Jahren 13 Klassen. Kann die Gemeinde sie schon teilen?
    **Antwort:** Nein. Die Zahl der Klassen muss drei Jahre ununterbrochen über zwölf liegen, und die Bildungsdirektion muss zustimmen
    (§ 46 Abs 1 und 3 Salzburger Schulorganisations-Ausführungsgesetz 1995). -/
theorem frage_salzburg_teilung :
    Errichtung.teilungMoeglich ⟨2027, 9, 1⟩ .volksschule [12, 13, 13] = some false := by
  decide +kernel

/-- **Frage (Salzburg):** Ihr Grundstück wurde für einen Schulbau gegen eine Entschädigung in Geld enteignet, der Bescheid wurde Ihnen am 3. Mai 2027 zugestellt. Können
Sie am 4. Mai 2028 noch beim Landesgericht die Höhe der Entschädigung festsetzen lassen?
    **Antwort:** Nein. Die Frist ist ein Jahr ab der Zustellung, der letzte Tag also der 3. Mai 2028 (§ 21 Abs 4 Z 2 Salzburger Schulorganisations-Ausführungsgesetz
    1995). -/
theorem frage_salzburg_enteignung_entschaedigung :
    Errichtung.gerichtlicheFestsetzung ⟨2027, 5, 3⟩ ⟨2028, 5, 3⟩ = some .ja
      ∧ Errichtung.gerichtlicheFestsetzung ⟨2027, 5, 3⟩ ⟨2028, 5, 4⟩ = some .nein := by
  decide +kernel

/-- **Frage (Salzburg):** Ihre Gemeinde gehört zum Sprengel einer Volksschule, die eine andere Gemeinde erhält; 40 der 100 Schüler
wohnen bei Ihnen (Schule besteht schon, keine Vereinbarung unter den Gemeinden). Zahlt Ihre Gemeinde von 100.000 € Errichtungsaufwand mehr als 24.000 €?
    **Antwort:** Nein. Es sind genau 24.000 €: 40 Hundertstel trägt die erhaltende Gemeinde allein, die übrigen 60 Hundertstel werden nach den
    Schülern geteilt (§ 37 Abs 2 und 4 Salzburger Schulorganisations-Ausführungsgesetz 1995). -/
theorem frage_salzburg_gemeindeanteil :
    Sachaufwand.errichtungBeitrag ⟨2027, 9, 1⟩ 10000000 100 ⟨40, false⟩ = some 2400000 := by
  decide +kernel

/-- **Frage (Salzburg):** Ihrer Gemeinde wurde am 1. März 2027 die schriftliche Bekanntgabe der Höhe der Schulbeiträge zugestellt. Kann sie am 13. April
2027 noch die Entscheidung der Aufsichtsbehörde verlangen?
    **Antwort:** Nein. Der letzte Tag ist der 12. April 2027, sechs Wochen ab der Zustellung; die Frist kann nicht verlängert werden (§ 42 Abs 2
    Salzburger Schulorganisations-Ausführungsgesetz 1995). -/
theorem frage_salzburg_beitragsantrag :
    Sachaufwand.antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 12⟩ = some .ja
      ∧ Sachaufwand.antragRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 4, 13⟩ = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.SalzburgPflichtschulen
