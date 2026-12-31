import AustrianLawLean.SbgSERG.Verfahren

/-!
# Meldepflichten aus dem Salzburger Einforstungsrechtegesetz 2027 für die Übersicht (§§ 3 Abs 2 und 48 S.ERG 2027)

Die Zeilen der Seite „Meldepflichten“ zu Wald- und Weiderechten: bauliche Änderungen für die Verlagerung von Elementarholz und die
Mitteilung bei Teilung mit kleinen Trennstücken.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: bauliche Änderungen für Elementarholz (§ 48) und Mitteilung bei Teilung (§ 3 Abs 2 S.ERG 2027) | `serg_bauaenderung`, `serg_teilungsmitteilung`

namespace AustrianLawLean.Meldepflichten.SERG2027

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 48 Abs 2: Ohne Meldung der baulichen Änderungen gibt es für sie im Elementarfall kein Holz. -/
theorem serg_bauaenderung :
    AustrianLawLean.SbgSERG.Verfahren.anspruchBauaenderung ⟨2027, 1, 1⟩ 2027 false = some nein ∧
    AustrianLawLean.SbgSERG.Verfahren.anspruchBauaenderung ⟨2027, 1, 1⟩ 2027 true = some offen := by decide

/-- § 3 Abs 2: Kleine Trennstücke mit Rechten brauchen nur eine Mitteilung an die Agrarbehörde. -/
theorem serg_teilungsmitteilung :
    AustrianLawLean.SbgSERG.Bestand.teilungsweg ⟨2027, 3, 1⟩ true 5000 100000 0 = some .mitteilung := by decide

end AustrianLawLean.Meldepflichten.SERG2027
