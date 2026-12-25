import AustrianLawLean.FamZeitbG.Personenkreis

/-!
# Fragen: Familienzeitbonus für angenommene Kinder, zweite Elternteile und nach einer Karenz

Beispielfragen an `FamZeitbG/Personenkreis.lean`. Die Antworten gelten im Modell (siehe den Dateikopf dort) und
für Geburten nach dem 28. Februar 2017. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FamilienzeitbonusPersonen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.FamZeitbG.Personenkreis

/-- **Frage:** Wir adoptieren ein Kind und nehmen es erst zehn Wochen nach seiner Geburt zu uns. Bekomme ich als
    Adoptivvater noch den Familienzeitbonus? **Antwort:** Nein. Er beginnt frühestens mit der Übernahme in Pflege
    (§ 3 Abs 3 FamZeitbG) und muss ganz in den 91 Tagen ab der Geburt liegen (§ 3 Abs 2). Ab Tag 70 passen nicht
    einmal 28 Tage mehr hinein. -/
theorem frage_spaete_adoption (beginn dauer : Nat) : beginnMoeglich (some 70) beginn dauer = false :=
  spaete_uebernahme_kein_bonus 70 beginn dauer (by decide)

/-- **Frage:** Wir nehmen ein neugeborenes Pflegekind am 20. Tag nach der Geburt zu uns. Ab wann kann ich den
    Bonus nehmen? **Antwort:** Offen, ob Sie überhaupt anspruchsberechtigt sind, solange nicht feststeht, dass die
    Pflege auf Dauer und auf mehr als 182 Tage angelegt ist; ab Tag 20 wäre der früheste Beginn, und für 31 Tage reicht der Zeitraum. -/
theorem frage_pflegekind :
    giltAlsVater .pflegevater ⟨365, .offen, false⟩ = .offen ∧
    beginnMoeglich (some 20) 20 31 = true ∧ beginnMoeglich (some 20) 19 31 = false := by decide

/-- **Frage:** Unsere Pflege ist auf genau ein halbes Jahr (182 Tage) angelegt. Zählt das als Dauerpflege?
    **Antwort:** Nein. § 2 Abs 6 FamZeitbG verlangt mehr als 182 Tage. -/
theorem frage_halbes_jahr : giltAlsVater .pflegevater ⟨182, .ja, false⟩ = .nein := by decide

/-- **Frage:** Ich bin die Frau der Mutter und nach § 144 ABGB Elternteil unseres Kindes. Kann ich den
    Familienzeitbonus beziehen? **Antwort:** Ja, Sie gelten als Vater im Sinn des Gesetzes (§ 2 Abs 5); die übrigen
    Voraussetzungen müssen erfüllt sein. -/
theorem frage_zweiter_elternteil : giltAlsVater .frauElternteil144 ⟨0, .offen, false⟩ = .ja := by decide

/-- **Frage:** Wir sind zwei Frauen und haben ein Kind adoptiert. Kann eine von uns den Bonus beziehen?
    **Antwort:** Offen. Der Wortlaut nennt den Adoptivvater; die Materialien stellen gleichgeschlechtliche
    Adoptivmütter gleich. -/
theorem frage_adoptivmuetter :
    giltAlsVater (.adoptivmutter true) ⟨0, .offen, false⟩ = .offen := by decide

/-- **Frage:** Beide Elternteile haben für dasselbe Kind den Bonus beantragt, ich drei Wochen früher, aber ich
    betreue das Kind überwiegend. Habe ich in einem Zweifelsfall den Vorrang? **Antwort:** Ja, weil Sie zuerst
    beantragt haben; auf die Betreuung kommt es erst an, wenn der Antragstag nicht entscheidet (§ 2 Abs 5
    Satz 2). -/
theorem frage_wer_zuerst : vorrecht ⟨some 10, .ja⟩ ⟨some 31, .nein⟩ = .erster := by decide

/-- **Frage:** Ich war das letzte halbe Jahr vor meinem geplanten Bezug in Väterkarenz für unser erstes Kind, das
    noch nicht zwei Jahre alt ist, davor zwei Jahre angestellt. Schadet die Karenz? **Antwort:** Nein, die Karenz
    nach dem VKG gilt als Erwerbstätigkeit (§ 2 Abs 7); die übrigen Voraussetzungen müssen erfüllt sein. -/
theorem frage_famzeit_karenz :
    erwerbErfordernis ⟨2026, 4, 1⟩ ⟨2026, 5, 4⟩ (List.replicate 182 (.karenzVKG ⟨2025, 3, 1⟩ 730)) .keine = some .ja := by
  decide +kernel

/-- **Frage:** Zählt mein Präsenzdienst im letzten halben Jahr als Erwerbstätigkeit? **Antwort:** Nein. Der OGH
    hat die Gleichstellung abgelehnt (10 ObS 38/19i); schon 30 Tage am Anfang des Zeitraums schließen den Anspruch
    aus. -/
theorem frage_praesenzdienst :
    erwerbErfordernis ⟨2026, 4, 1⟩ ⟨2026, 5, 4⟩ (List.replicate 30 .praesenzdienst ++ List.replicate 152 .erwerbstaetig) .keine
      = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.FamilienzeitbonusPersonen
