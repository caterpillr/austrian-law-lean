import AustrianLawLean.NOeHHG.FuehrenAllaussagen

/-!
# Fragen: Hund in Niederösterreich (Haftpflicht, Sachkundefrist, Leine und Maulkorb)

Beispielfragen zu `NOeHHG.FuehrenAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HundefuehrenNoe

open NOeHHG.Fuehren NOeHHG.FuehrenAllaussagen

/-- **Frage:** Ich halte in Niederösterreich einen Hund. Meine Haftpflichtversicherung deckt 700 000 Euro pro
    Hund. Genügt das als Nachweis?
    **Antwort:** Nein. § 4 Abs 8 NÖ Hundehaltegesetz verlangt eine Mindestversicherungssumme von 725 000 Euro
    pro Hund; schon 724 999,99 Euro genügen nicht. Als Summe genügen 725 000 Euro und jede höhere, sofern die
    Versicherung auf Ihren Namen lautet, je Hund gilt, Personen- und Sachschäden deckt und aufrechterhalten wird
    (diese Voraussetzungen sind nicht modelliert). -/
theorem frage_haftpflicht_700000 :
    haftpflichtGenuegt 70000000 = false ∧ haftpflichtGenuegt 72500000 = true ∧
    haftpflichtGenuegt 72499999 = false := by
  decide

/-- **Frage:** Ich melde in Niederösterreich einen Hund, der bei der Meldung 3 Monate alt ist und zu den Hunden
    nach § 2 oder § 3 zählt und als „junger Hund“ im Sinn des § 4 Abs 5 gilt (das Gesetz definiert den Begriff
    nicht; Annahme). Wie lange habe ich Zeit für den Nachweis der erweiterten Sachkunde?
    **Antwort:** Offen. Nach dem Wortlaut („binnen sechs Monaten ab diesem Zeitpunkt“; bei einem jungen Hund
    „innerhalb des ersten Lebensjahres des Hundes“, § 4 Abs 5) sind es entweder neun Monate (bis zum ersten
    Geburtstag, so das Modell) oder sechs Monate, wenn beide Fristen nebeneinander gelten. Bei einem
    8 Monate alten Hund wären es nach jeder Lesart vier Monate. Eine Entscheidung dazu wurde nicht gefunden. -/
theorem frage_frist_junger_hund :
    fristErweiterteSachkunde true 3 = 9 ∧ fristBeideGelten true 3 = 6 ∧
    fristErweiterteSachkunde true 8 = 4 ∧ fristBeideGelten true 8 = 4 := by
  decide

/-- **Frage:** Mein Hund hat ein tierärztliches Attest, dass er wegen chronischer Atembeschwerden keinen Maulkorb
    tragen kann. Darf ich ihn an einem öffentlichen Ort im Ortsbereich ohne Leine und ohne Maulkorb laufen lassen?
    Der Hund zählt nicht zu den Hunden nach § 2 oder § 3, wird nicht getragen und ist kein Einsatzhund.
    **Antwort:** Offen; im Modell (Lesart) nein: Das Attest befreit nach § 8 Abs 6 nur von der Maulkorbpflicht; an der
    Leine ist der Hund zu führen (Lesart, keine Entscheidung gefunden; Issue #66). Ohne Leine ändert das Attest an
    der Verletzung von § 8 Abs 3 nichts, mit Leine ist nichts verletzt. -/
theorem frage_attest_ohne_leine :
    verletzt { attestAtemwege := true } { oeffentlichImOrtsbereich := true } ⟨false, false⟩ = [3] ∧
    verletzt { attestAtemwege := true } { oeffentlichImOrtsbereich := true } ⟨false, true⟩ = [] := by
  decide

end AustrianLawLean.Fragen.HundefuehrenNoe
