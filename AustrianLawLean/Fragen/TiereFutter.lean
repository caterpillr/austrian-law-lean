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

/-- **Frage:** Kann ich in Österreich heute mit einer Geldstrafe bis zu 7 270 € belangt werden, wenn ich Futtermittel entgegen dem
Futtermittelgesetz in Verkehr bringe und keine andere Bestimmung eine strengere Strafe vorsieht?
    **Antwort:** Ja. Das ist eine Verwaltungsübertretung nach § 21 Abs 1 Futtermittelgesetz 1999, mit einer Geldstrafe bis zu 7 270 €.
Gibt es eine strengere Strafe nach einer anderen Bestimmung, greift § 21 nicht; dann gilt diese andere Bestimmung. -/
theorem frage_futtermittel_hoechstbetrag :
    strafeAm ⟨2026, 12, 29⟩ .nein = .verwaltungsuebertretung 727000 ∧
    strafeAm ⟨2026, 12, 29⟩ .ja = .strengerGeregelt := by
  decide

/-- **Frage:** Muss ein Futtermittelbetrieb die Lieferscheine eines Geschäftsjahres, das am 2. 2. 2024 begann, am 2. 2. 2027 noch aufbewahren?
    **Antwort:** Nein. Nach § 18 Abs 2 sind die Aufzeichnungen drei Jahre aufzubewahren. Der Wortlaut sagt nicht, ab wann die Dauer läuft;
das Modell rechnet ab dem Tag der Entstehung (Lesart). Mit dem Jahrestag ist die Dauer abgelaufen; am Vortag besteht die Pflicht noch. -/
theorem frage_lieferschein_aufbewahrung :
    pflichtAm ⟨2024, 2, 2⟩ ⟨2027, 2, 2⟩ = .erloschen ∧
    pflichtAm ⟨2024, 2, 2⟩ ⟨2027, 2, 1⟩ = .besteht := by
  decide

/-- **Frage:** Kann eine Futtermittel-Übertretung vom 1. 3. 2016 nach § 21 Abs 2 noch verfolgt werden, wenn seit der Tat ein Jahr vergangen ist?
    **Antwort:** Das ist offen. Für Taten zwischen dem 1. 1. 2014 und dem 24. 7. 2020 nennt das Gesetz eine Verfolgungsfrist von einem Jahr,
doch der Wortlaut sagt nicht, von wann sie läuft. Für Taten ab dem 25. 7. 2020 regelt das Futtermittelgesetz die Frist nicht; dann gilt das
Verwaltungsstrafgesetz, das hier nicht formalisiert ist. -/
theorem frage_verfolgung_offen :
    verfolgungsfrist ⟨2016, 3, 1⟩ = .einJahr ∧
    verfolgungsfrist ⟨2021, 3, 1⟩ = .nichtGeregelt := by
  decide

/-- **Frage:** Drohen einem Betrieb nach dem Tiermaterialiengesetz bis zu 15 000 Euro, wenn er ohne Registrierung oder Zulassung tätig ist?
    **Antwort:** Ja, für Taten ab dem 12. 1. 2013, als Verwaltungsübertretung nach § 14 Z 1 mit einer Geldstrafe bis zu 15 000 Euro, außer die
Tat ist gerichtlich strafbar oder nach einer anderen Bestimmung strenger zu bestrafen. Für Taten davor sagt das Modell nichts (nicht gelesen). -/
theorem frage_tiermaterial_strafe :
    AustrianLawLean.TMatG.Strafen.strafeAm ⟨2026, 12, 29⟩ .nein .nein = .verwaltungsuebertretung 1500000 ∧
    AustrianLawLean.TMatG.Strafen.strafeAm ⟨2012, 6, 1⟩ .nein .nein = .nichtGelesen := by
  decide

end AustrianLawLean.Fragen.TiereFutter
