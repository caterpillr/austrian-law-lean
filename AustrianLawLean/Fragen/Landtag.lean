import AustrianLawLean.KLTGO.Beschluss
import AustrianLawLean.SLTGOG.Beschluss
import AustrianLawLean.StmkLTGO.Beschluss

/-!
# Fragen: Beschlüsse in Landtagen (Kärnten, Salzburg, Steiermark)

Beispielfragen an die Module `KLTGO.Beschluss`, `SLTGOG.Beschluss` und `StmkLTGO.Beschluss` und an den gemeinsamen
Baustein `Landtag.Mehrheit`. Die Antworten gelten im Modell (Fassung der Geschäftsordnungen laut dem RIS-Text vom
30. 12. 2026; Zahlen sind Beispiele).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Landtag

open AustrianLawLean.Landtag.Mehrheit

/-- **Frage:** Im Kärntner Landtag hat ein Antrag Dringlichkeit verlangt. Zehn Mitglieder sind im Landtag, fünf davon anwesend, vier stimmen dafür und eines dagegen. Ist der Antrag dringlich?
    **Antwort:** Ja. Die Hälfte der Mitglieder ist anwesend, und vier von fünf abgegebenen Stimmen sind mehr als zwei Drittel (§ 68a Abs 1 und 3 lit n K-LTGO, § 19 Abs 6). -/
theorem frage_kaernten_dringlich_ja :
    KLTGO.gueltig .dringlichkeit 10 5 4 1 = true := by
  decide

/-- **Frage:** Im Kärntner Landtag, dieselbe Sitzung, aber die Abstimmung über die Dringlichkeit ist drei Ja zu zwei Nein. Ist der Antrag dringlich?
    **Antwort:** Nein. Drei von fünf Stimmen sind weniger als zwei Drittel; der Antrag ist nicht dringlich (§ 19 Abs 6 K-LTGO). -/
theorem frage_kaernten_dringlich_nein :
    KLTGO.gueltig .dringlichkeit 10 5 3 2 = false := by
  decide

/-- **Frage:** Im Kärntner Landtag soll ein Gesetzesvorschlag beschlossen werden, obwohl er nicht zwei Tage vor der zweiten Lesung verteilt wurde. Neun Mitglieder sind im Landtag, fünf anwesend, vier stimmen dafür, keiner dagegen. Ist der Beschluss, von der Zweitagesfrist abzuweichen, gültig?
    **Antwort:** Nein. Dafür braucht der Landtag die Anwesenheit von mindestens zwei Dritteln der Mitglieder, also sechs von neun (§ 68a Abs 2 K-LTGO). Fünf reichen nicht. Ein gewöhnlicher Beschluss mit denselben Zahlen wäre gültig, weil dort die Hälfte genügt. -/
theorem frage_kaernten_verteilfrist :
    KLTGO.gueltig .gesetzVerteiltAnders 9 5 4 0 = false ∧ KLTGO.gueltig .gewoehnlich 9 5 4 0 = true := by
  decide

/-- **Frage:** Im Salzburger Landtag stimmen zwölf Abgeordnete für einen Antrag, zwölf dagegen. Ist der Antrag angenommen? Der Landtag habe 36 Mitglieder (Beispiel), 24 sind anwesend.
    **Antwort:** Nein. Bei Stimmengleichheit gilt die gestellte Frage als verneint (§ 37 Abs 8 der Salzburger Landtags-Geschäftsordnung). -/
theorem frage_landtag_salzburg_gleichstand :
    SLTGOG.gueltig .gewoehnlich 36 24 12 12 = false := by
  decide

/-- **Frage:** In der Steiermark hat ein Ausschuss sechs Mitglieder, drei davon sind anwesend. Kann der Ausschuss einen Beschluss fassen? Und im Landtag mit sechs Mitgliedern, drei Anwesenden, zwei Ja- und einer Nein-Stimme?
    **Antwort:** Im Ausschuss nein: Er braucht mehr als die Hälfte der Mitglieder (§ 34 Abs 2 der Geschäftsordnung des Landtages Steiermark 2005). Im Landtag ja, weil dort die Hälfte genügt und zwei Ja-Stimmen mehr sind als eine Nein-Stimme (§ 58 Abs 1). -/
theorem frage_steiermark_ausschuss :
    StmkLTGO.ausschussBeschlussfaehig 6 3 = false ∧ StmkLTGO.landtagGueltig 6 3 2 1 = true := by
  decide

/-- **Frage:** Angenommen, der steirische Landtag hätte 36 Mitglieder. Reichen zwölf Abgeordnete mit einem schriftlichen Antrag, damit ein Untersuchungsausschuss eingesetzt wird? Und elf?
    **Antwort:** Zwölf ja, elf nein. Der Antrag muss schriftlich sein, und er braucht ein Drittel der Mitglieder (§ 31 Abs 1 der Geschäftsordnung des Landtages Steiermark 2005). Ein Drittel von 36 sind genau 12. Wer den Antrag unterstützt hat, darf bis zum Ende dieses Untersuchungsausschusses keinen weiteren unterstützen. -/
theorem frage_steiermark_untersuchung :
    StmkLTGO.untersuchungsEinsetzbar 36 12 = true ∧ StmkLTGO.untersuchungsEinsetzbar 36 11 = false := by
  decide

/-- **Frage:** Im Kärntner Landtag sind sechs von zehn Mitgliedern anwesend: zwei stimmen dafür, vier enthalten sich. Ist der Antrag angenommen?
    **Antwort:** Nein. Nach § 65 Abs 2 K-LTGO gilt Stimmenthaltung als Gegenstimme; zwei von sechs abgegebenen Stimmen sind nicht mehr als die Hälfte (§ 68a Abs 1). In Salzburg (§ 38 Abs 4) und in der Steiermark (§ 59 Abs 2) ist Stimmenthaltung unzulässig. -/
theorem frage_kaernten_enthaltung :
    KLTGO.gueltig .gewoehnlich 10 6 2 (0 + 4) = false := by
  decide


end AustrianLawLean.Fragen.Landtag
