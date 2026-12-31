import AustrianLawLean.KLTGO.Beschluss
import AustrianLawLean.StmkLTGO.Beschluss

/-!
# Fragen: Beschlüsse in Landtagen (Kärnten, Steiermark)

Beispielfragen an die Module `KLTGO.Beschluss` und `StmkLTGO.Beschluss` (Geschäftsordnungen laut RIS-Text vom 30. 12. 2026). Die
Mitgliederzahlen stehen in den Landesverfassungen (Art 8 K-LVG: 36; Art 10 Abs 1 L-VG Steiermark: 48).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Landtag

open AustrianLawLean.Landtag.Mehrheit

/-- **Frage:** Im Kärntner Landtag mit 36 Mitgliedern sind 20 anwesend und stimmen über einen gewöhnlichen Antrag ab, für den keine
    besondere Mehrheit gilt: neun dafür, elf enthalten sich. Ist der Antrag angenommen?
    **Antwort:** Nein. Die Stimmenthaltung gilt als Gegenstimme (§ 65 Abs 2 K-LTGO), neun von 20 Stimmen sind nicht mehr als die
    Hälfte (§ 68a Abs 1). Für manche Beschlüsse verlangt § 68a Abs 2 bis 4 mehr Anwesende oder eine andere Mehrheit. -/
theorem frage_kaernten_enthaltung :
    KLTGO.gueltig .gewoehnlich 36 20 9 (0 + 11) = false ∧ KLTGO.gueltig .gewoehnlich 36 20 11 (0 + 9) = true := by
  decide

/-- **Frage:** Wie viele Abgeordnete des steirischen Landtages müssen einen Untersuchungsausschuss schriftlich beantragen, damit er
    eingesetzt wird?
    **Antwort:** Mindestens 16 der 48 Abgeordneten, das ist ein Drittel der Mitglieder; 15 reichen nicht. Der Antrag muss schriftlich
    sein (§ 31 Abs 1 der Geschäftsordnung des Landtages Steiermark 2005). Wer ihn unterstützt hat, darf bis zum Ende dieses
    Untersuchungsausschusses keinen weiteren unterstützen. -/
theorem frage_steiermark_untersuchung :
    StmkLTGO.untersuchungsEinsetzbar 48 16 = true ∧ StmkLTGO.untersuchungsEinsetzbar 48 15 = false := by
  decide

end AustrianLawLean.Fragen.Landtag
