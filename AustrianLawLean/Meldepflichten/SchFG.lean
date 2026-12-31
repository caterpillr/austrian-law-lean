import AustrianLawLean.SchFG.Untersuchung

/-!
# Meldepflicht aus dem Schifffahrtsgesetz für die Übersicht (§ 105 SchFG)

Die Zeile der Seite „Meldepflichten“ zu Änderungen bei einem zugelassenen Fahrzeug.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Änderungen bei einem zugelassenen Schiff oder Boot (§ 105 SchFG) | `schfg_umzug_boot`

namespace AustrianLawLean.Meldepflichten.SchFG

/-- Zugelassenes Schiff oder Boot (§ 105 Abs 1 SchFG): Ein neuer Hauptwohnsitz ist anzuzeigen, eine Änderung außerhalb der Liste nicht. -/
theorem schfg_umzug_boot :
    AustrianLawLean.SchFG.Untersuchung.anzeigepflichtig ⟨2027, 1, 12⟩ .hauptwohnsitzOderSitz = some true ∧
    AustrianLawLean.SchFG.Untersuchung.anzeigepflichtig ⟨2027, 1, 12⟩ .andere = some false := by decide

end AustrianLawLean.Meldepflichten.SchFG
