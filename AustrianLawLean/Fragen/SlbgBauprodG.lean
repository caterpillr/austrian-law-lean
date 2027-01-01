import AustrianLawLean.SlbgBauprodG.Strafen
import AustrianLawLean.SlbgBauprodG.Zulassung

/-!
# Fragen: Salzburger Bauproduktegesetz (Strafrahmen, Bautechnische Zulassung)

Beispielfragen an die Module `SlbgBauprodG.Strafen` und `SlbgBauprodG.Zulassung`. Die Antworten gelten im Modell (siehe
Dateiköpfe). Stand: Landesrecht Salzburg laut RIS am 1. Jänner 2027.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SlbgBauprodG

open AustrianLawLean.SlbgBauprodG.Strafen in
/-- **Frage:** Sie bringen in Salzburg am 15. September 2025 ein Bauprodukt ohne die erforderliche CE-Kennzeichnung auf dem Markt
bereit. Welche Geldstrafe droht Ihnen?
**Antwort:** Mindestens 2 500 Euro und höchstens 50 000 Euro (§ 18 Abs 1 Z 5 und Abs 2 Salzburger Bauproduktegesetz). Überwiegen die
Milderungsgründe beträchtlich oder sind Sie jugendlich, kann die Behörde bis auf 1 250 Euro gehen (§ 20 VStG). Daneben kann
das Bauprodukt für verfallen erklärt werden, wenn nicht sichergestellt ist, dass es nicht auf dem Markt bereitgestellt wird (§ 18 Abs 4). -/
theorem frage_slbg_ohne_ce_2025 :
    rahmenFuer ⟨2025, 9, 15⟩ .nein = .rahmen ⟨some 2500, 50000⟩ := by
  decide

open AustrianLawLean.SlbgBauprodG.Strafen in
/-- **Frage:** Sie haben am 15. März 2024 in Salzburg ein Bauprodukt ohne die erforderliche CE-Kennzeichnung auf dem Markt
bereitgestellt und den Verstoß noch am selben Tag beendet. Gilt für Sie ein Mindestbetrag?
**Antwort:** Nein. Für diese Tat gilt § 18 Abs 2 in der bis 31. Juli 2025 geltenden Fassung: Geldstrafe bis 50 000 Euro ohne
Mindestbetrag (§ 20 Abs 7 Salzburger Bauproduktegesetz). Anderes gälte nur, wenn das neue Recht für Sie günstiger wäre, und die
neue Mindeststrafe macht es nicht günstiger. Dauert der rechtswidrige Zustand aber über den 31. Juli 2025 hinaus an, zählt sein letzter
Tag, und es gilt der neue Mindestbetrag von 2 500 Euro (§ 18 Abs 3).

Beleg: Fassung mit Mindestbetrag `LSB40029688`, Fassung davor `LSB40025224`. -/
theorem frage_slbg_alt_ohne_mindest :
    rahmenFuer ⟨2024, 3, 15⟩ .nein = .rahmen ⟨none, 50000⟩ := by
  decide

open AustrianLawLean.SlbgBauprodG.Zulassung in
/-- **Frage:** Ihre Bautechnische Zulassung in Salzburg wird am 1. Jänner 2027 erteilt. Darf sie für sieben Jahre gelten?
**Antwort:** Nein. Eine Befristung darf höchstens fünf Jahre dauern, also bis einschließlich 31. Dezember 2031 (§ 8 Abs 4 Satz 4
Salzburger Bauproduktegesetz; die Zählweise ist eine Annahme). -/
theorem frage_slbg_zulassung_sieben_jahre :
    befristungZulaessig ⟨2027, 1, 1⟩ ⟨2033, 12, 31⟩ = .nein ∧ befristungZulaessig ⟨2027, 1, 1⟩ ⟨2031, 12, 31⟩ = .ja := by
  decide

open AustrianLawLean.SlbgBauprodG.Zulassung in
/-- **Frage:** Ihre Bautechnische Zulassung in Salzburg läuft am 31. Dezember 2031 aus. Können Sie die Verlängerung am 10. Jänner
2032 beantragen?
**Antwort:** Nein. Der Antrag muss vor Ablauf der Frist eingebracht werden; ein Antrag nach dem 31. Dezember 2031 ist verspätet
(§ 8 Abs 4 Satz 5 Salzburger Bauproduktegesetz). -/
theorem frage_slbg_zulassung_verlaengerung :
    verlaengerungAntragRechtzeitig ⟨2031, 12, 31⟩ ⟨2032, 1, 10⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.SlbgBauprodG
