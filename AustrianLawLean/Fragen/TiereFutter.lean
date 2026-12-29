import AustrianLawLean.FMG1999.Strafen
import AustrianLawLean.FMG1999.Aufbewahrung
import AustrianLawLean.TMatG.Strafen

/-!
# Fragen: Futtermittel, Strafen und Aufbewahrung (Futtermittelgesetz 1999, Tiermaterialiengesetz)

Beispielfragen an die Module `FMG1999.Strafen`, `FMG1999.Aufbewahrung` und `TMatG.Strafen`. Die Antworten gelten im Modell,
Fassung des RIS vom 29. Dezember 2026 (siehe die Geltungsabschnitte der Module).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TiereFutter

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.FMG1999.Strafen AustrianLawLean.FMG1999.Aufbewahrung

/-- **Frage:** Können Sie in Österreich heute mit einer Geldstrafe bis zu 7 270 € belangt werden, wenn Sie Futtermittel entgegen dem
Futtermittelgesetz in Verkehr bringen, die Tat nicht gerichtlich strafbar ist und keine andere Bestimmung eine strengere Strafe vorsieht?
    **Antwort:** Ja. Das ist eine Verwaltungsübertretung mit einer Geldstrafe bis zu 7 270 € (§ 21 Abs 1 Futtermittelgesetz 1999). Ist die
Tat gerichtlich strafbar oder anderswo strenger bedroht, gilt diese andere Bestimmung. -/
theorem frage_futtermittel_hoechstbetrag :
    strafeAm ⟨2026, 12, 29⟩ .nein .nein = .verwaltungsuebertretung 727000 ∧
    strafeAm ⟨2026, 12, 29⟩ .nein .ja = .vorrangig ∧
    strafeAm ⟨2026, 12, 29⟩ .ja .nein = .vorrangig := by
  decide

/-- **Frage:** Muss ein Futtermittelbetrieb in Österreich einen Lieferschein vom 2. 2. 2024 am 3. 2. 2027 nach dem Futtermittelgesetz noch
aufbewahren?
    **Antwort:** Nein, nach diesem Gesetz nicht: Es verlangt drei Jahre, gerechnet ab der Entstehung. Werfen Sie den Beleg trotzdem nicht
weg, denn nach dem Abgabenrecht sind Belege in der Regel sieben Jahre aufzubewahren (§ 132 Abs 1 BAO, § 18 Abs 2 Futtermittelgesetz 1999). -/
theorem frage_lieferschein_aufbewahrung :
    pflichtAm ⟨2024, 2, 2⟩ ⟨2027, 2, 3⟩ = .erloschen ∧
    pflichtAm ⟨2024, 2, 2⟩ ⟨2027, 2, 2⟩ = .besteht := by
  decide

/-- **Frage:** Gilt in Österreich für eine Futtermittel-Übertretung vom 1. 3. 2016 eine Verfolgungsfrist von einem Jahr?
    **Antwort:** Ja. Die Frist für die Verfolgung beträgt ein Jahr; sie beginnt, wenn die strafbare Tätigkeit abgeschlossen ist (§ 21 Abs 2
Futtermittelgesetz 1999, § 31 Abs 1 VStG). -/
theorem frage_verfolgung_frist :
    verfolgungsfrist ⟨2016, 3, 1⟩ = .einJahr ∧
    verfolgungsfrist ⟨2021, 3, 1⟩ = .einJahr := by
  decide

/-- **Frage:** Drohen einem Betrieb in Österreich nach dem Tiermaterialiengesetz bis zu 15 000 Euro, wenn er ohne erforderliche Zulassung tätig ist?
    **Antwort:** Ja, außer die Tat ist gerichtlich strafbar oder anderswo strenger bedroht; das gilt für Taten ab dem 1. 1. 2004 (§ 14
Tiermaterialiengesetz). -/
theorem frage_tiermaterial_strafe :
    AustrianLawLean.TMatG.Strafen.strafeAm ⟨2026, 12, 29⟩ .nein .nein = .verwaltungsuebertretung 1500000 ∧
    AustrianLawLean.TMatG.Strafen.strafeAm ⟨2012, 6, 1⟩ .nein .nein = .verwaltungsuebertretung 1500000 := by
  decide

end AustrianLawLean.Fragen.TiereFutter
