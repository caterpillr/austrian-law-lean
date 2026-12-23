import AustrianLawLean.NOeHHG.FuehrenAllaussagen
import AustrianLawLean.NOeHHG.Nachweise

/-!
# Fragen: Hund in Niederösterreich (Haftpflicht, Sachkundefrist, Leine und Maulkorb)

Beispielfragen zu `NOeHHG.FuehrenAllaussagen` und `NOeHHG.Nachweise`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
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

/-- **Frage:** Ich habe in Niederösterreich seit 2024 die allgemeine Sachkunde und melde jetzt einen zweiten Hund, der
    nicht unter § 2 oder § 3 fällt. Muss ich den allgemeinen Kurs noch einmal machen?
    **Antwort:** Nein. § 4 Abs 2 NÖ Hundehaltegesetz: Der Erwerb gilt auch für weitere Hundehaltungen. Bei einem Hund
    mit erhöhtem Gefährdungspotential oder einem auffälligen Hund kommen aber die zehn Stunden mit diesem Hund dazu
    (Erleichterungen nach §§ 8 und 9 der Sachkundeverordnung nicht eingerechnet). Angenommen ist, dass keine Ausnahme
    nach § 7 vorliegt und der Hund nicht schon vor dem 1. Juni 2023 gehalten wurde. -/
theorem frage_zweiter_hund :
    NOeHHG.Nachweise.stunden ⟨2026, 12, 23⟩ false false false ⟨true, false, false, .nein⟩ = some ⟨some 0, 0⟩ ∧
    NOeHHG.Nachweise.stunden ⟨2026, 12, 23⟩ true false false ⟨true, false, false, .nein⟩ = some ⟨some 0, 10⟩ := by
  decide

/-- **Frage:** Mein Hund wurde schon einmal als auffällig festgestellt. Nun hat er erneut jemanden schwer gebissen, und
    der Bescheid darüber ist am 31. August 2026 rechtskräftig geworden. Habe ich für die neuerliche erweiterte Sachkunde
    wieder sechs Monate?
    **Antwort:** Nein, drei Monate (§ 3 Abs 3 NÖ Hundehaltegesetz); die Frist endet am 30. November 2026. Angenommen
    ist, dass der Hund nicht angegriffen oder provoziert war (§ 3 Abs 1 Z 1) und keine Ausnahme nach § 7 vorliegt. -/
theorem frage_zweiter_biss :
    (NOeHHG.Nachweise.pflichten ⟨2026, 8, 1⟩ ⟨2026, 8, 31⟩ .erneutBiss false false).map (·.monate) = some 3 ∧
    NOeHHG.Nachweise.rechtzeitig ⟨2026, 8, 1⟩ ⟨2026, 8, 31⟩ .erneutBiss false false ⟨2026, 11, 30⟩ =
      some Grundlagen.Wertung.Wertung.ja ∧
    NOeHHG.Nachweise.rechtzeitig ⟨2026, 8, 1⟩ ⟨2026, 8, 31⟩ .erneutBiss false false ⟨2026, 12, 1⟩ =
      some Grundlagen.Wertung.Wertung.nein := by
  decide +kernel

/-- **Frage:** Genügt als Nachweis, dass mein Hund in meiner eigenen Haushaltsversicherung mit 1,5 Millionen Euro
    mitversichert ist?
    **Antwort:** Ja, wenn sie auf Ihren Namen lautet, die Summe je Hund für Personen- und Sachschäden gilt und die
    Versicherung aufrecht ist (§ 4 Abs 8 Satz 1 und 2). Angenommen ist, dass keine Ausnahme nach § 7
    vorliegt. Für Hunde nach § 2 oder § 3, die schon vor dem 1. Juni 2023 gehalten wurden, sagt das Modell erst ab dem 3. Juni 2025 etwas (§ 13 Abs 7). -/
theorem frage_haushaltsversicherung :
    NOeHHG.Nachweise.versicherungGenuegt ⟨2026, 12, 23⟩ false false false ⟨.haushalt, 150000000, true, true⟩ =
      some Grundlagen.Wertung.Wertung.ja ∧
    NOeHHG.Nachweise.versicherungGenuegt ⟨2024, 12, 23⟩ true false false ⟨.haushalt, 150000000, true, true⟩ = none := by
  decide

end AustrianLawLean.Fragen.HundefuehrenNoe
