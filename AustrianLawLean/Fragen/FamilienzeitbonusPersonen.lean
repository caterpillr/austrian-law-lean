import AustrianLawLean.FamZeitbG.Personenkreis

/-!
# Fragen: Familienzeitbonus für angenommene Kinder, zweite Elternteile und nach einer Karenz

Beispielfragen an `FamZeitbG/Personenkreis.lean`. Die Antworten gelten im Modell (siehe den Dateikopf dort) und
für Geburten nach dem 28. Februar 2017. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FamilienzeitbonusPersonen

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.FamZeitbG.Personenkreis

/-- **Frage:** Sie adoptieren ein Kind und übernehmen es erst zehn Wochen nach der Geburt. Bekommen Sie als Adoptivvater noch den
    Familienzeitbonus? **Antwort:** Nein. Der Bezug beginnt frühestens mit der Übernahme. Er muss aber ganz in den 91 Tagen ab der
    Geburt liegen. Ab Tag 70 passen nicht einmal 28 Tage mehr hinein. -/
theorem frage_spaete_adoption (beginn dauer : Nat) : beginnMoeglich (some 70) beginn dauer = false :=
  spaete_uebernahme_kein_bonus 70 beginn dauer (by decide)

/-- **Frage:** Sie nehmen ein neugeborenes Pflegekind am 20. Tag nach der Geburt zu sich. Ab wann können Sie den Familienzeitbonus
    nehmen? **Antwort:** Offen, solange nicht feststeht, dass die Pflege auf Dauer und auf mehr als 182 Tage angelegt ist. Steht das
    fest, können Sie frühestens ab Tag 20 beziehen. Für 31 Tage reicht der Zeitraum dann noch. -/
theorem frage_pflegekind :
    giltAlsVater .pflegevater ⟨365, .offen, false⟩ = .offen ∧
    beginnMoeglich (some 20) 20 31 = true ∧ beginnMoeglich (some 20) 19 31 = false := by decide

/-- **Frage:** Ihre Pflege eines Kindes ist auf genau ein halbes Jahr (182 Tage) angelegt. Zählt das für den Familienzeitbonus als
    Dauerpflege? **Antwort:** Nein. Die Pflege muss auf mehr als 182 Tage angelegt sein. -/
theorem frage_halbes_jahr : giltAlsVater .pflegevater ⟨182, .ja, false⟩ = .nein := by decide

/-- **Frage:** Sie sind die Frau der Mutter und rechtlich Elternteil Ihres Kindes. Können Sie den Familienzeitbonus beziehen?
    **Antwort:** Ja, Sie zählen dafür wie ein Vater. Die übrigen Voraussetzungen müssen trotzdem erfüllt sein. -/
theorem frage_zweiter_elternteil : giltAlsVater .frauElternteil144 ⟨0, .offen, false⟩ = .ja := by decide

/-- **Frage:** Sie sind zwei Frauen und haben ein Kind adoptiert. Kann eine von Ihnen den Familienzeitbonus beziehen? **Antwort:**
    Offen. Das Gesetz nennt nur den Adoptivvater. Die Erläuterungen zum Gesetz stellen aber zwei Mütter gleich. -/
theorem frage_adoptivmuetter :
    giltAlsVater (.adoptivmutter true) ⟨0, .offen, false⟩ = .offen := by decide

/-- **Frage:** Sie und die andere Person haben für dasselbe Kind den Familienzeitbonus beantragt, Sie drei Wochen früher, aber die
    andere Person betreut das Kind überwiegend. Haben Sie Vorrang? **Antwort:** Ja, weil Sie früher beantragt haben. Auf die Betreuung
    kommt es erst an, wenn beide am selben Tag beantragt haben. -/
theorem frage_wer_zuerst : vorrecht ⟨some 10, .ja⟩ ⟨some 31, .nein⟩ = .erster := by decide

/-- **Frage:** Sie waren vor dem geplanten Bezug ein halbes Jahr in Väterkarenz für Ihr erstes Kind, das noch keine zwei Jahre alt ist,
    und davor zwei Jahre angestellt. Schadet die Karenz beim Familienzeitbonus? **Antwort:** Nein. Diese Karenz zählt wie
    Erwerbstätigkeit. Die übrigen Voraussetzungen müssen erfüllt sein. -/
theorem frage_famzeit_karenz :
    erwerbErfordernis ⟨2026, 4, 1⟩ ⟨2026, 5, 4⟩ (List.replicate 182 (.karenzVKG ⟨2025, 3, 1⟩ 730)) .keine = some .ja := by
  decide +kernel

/-- **Frage:** Zählt Ihr Präsenzdienst in den 182 Tagen vor dem Bezug als Erwerbstätigkeit für den Familienzeitbonus? **Antwort:**
    Nein. Er wird wie eine Zeit ohne Arbeit gezählt. Schon ein Tag davon am Anfang der 182 Tage schließt den Bonus aus. Sonst dürfen
    insgesamt höchstens 14 Tage fehlen. -/
theorem frage_praesenzdienst :
    erwerbErfordernis ⟨2026, 4, 1⟩ ⟨2026, 5, 4⟩ (List.replicate 30 .praesenzdienst ++ List.replicate 152 .erwerbstaetig) .keine
      = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.FamilienzeitbonusPersonen
