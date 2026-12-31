import AustrianLawLean.SbgLEG.Strafen
import AustrianLawLean.VbgEWG.Strafen

/-!
# Fragen: Strafen im Elektrizitätsrecht von Salzburg und Vorarlberg

Beispielfragen an die Module `SbgLEG.Strafen` (Salzburger Landeselektrizitätsgesetz 1999, § 73) und `VbgEWG.Strafen`
(Vorarlberger Elektrizitätswirtschaftsgesetz, § 62). Fassungen: Salzburg ab 1. Jänner 2022, Vorarlberg ab 1. März 2024.
Ab 1. Jänner 2027 kommt für Energieanlagen das Erneuerbaren-Ausbau-Beschleunigungsgesetz des Bundes dazu.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ElektrizitaetLaender

open AustrianLawLean.Elektrizitaet

/-- **Frage:** Sie erweitern in Salzburg eine Erzeugungsanlage, für die Sie eine Bewilligung oder Anzeige brauchen, ohne
diese einzuholen. Womit müssen Sie rechnen, wenn Sie das 2026 tun?
    **Antwort:** Mit einer Geldstrafe bis zu 30.000 Euro, ersatzweise bis zu sechs Wochen Freiheitsstrafe, sofern keine andere
    Vorschrift strenger straft; der Verstoß dauert, bis Sie den rechtswidrigen Zustand beseitigen. Holen Sie die Bewilligung oder
    Anzeige vorher ein. Für Anträge und Anzeigen ab 1. Jänner 2027 gilt bei Anlagen für erneuerbare Energie und bei Speichern das
    Bundesrecht zur Genehmigung; welche Strafe dann gilt, ist offen (§ 73 Abs 1 Z 10, Abs 2 und 4 Salzburger
    Landeselektrizitätsgesetz 1999). -/
theorem frage_sbg_erzeugung_ohne_bewilligung :
    AustrianLawLean.SbgLEG.rahmenAm .z10 0 ⟨2026, 12, 31⟩ = some ⟨0, euro 30000⟩ := by decide

/-- **Frage:** Sie ändern 2026 in Vorarlberg eine Erzeugungsanlage, ohne die dafür nötige Bewilligung zu haben. Gibt es eine
Mindeststrafe?
    **Antwort:** Nein, die Strafe reicht bis zu 10.000 Euro und hat keine Untergrenze. Für Änderungen, die Sie ab 1. Jänner 2027
    beantragen oder anzeigen, gilt bei Anlagen mit erneuerbarer Energie und Speichern das Bundesrecht zur Genehmigung; welche
    Strafe dann gilt, ist offen. Fragen Sie vor der Änderung die Behörde (§ 62 Abs 1 lit b, Abs 2 Vorarlberger
    Elektrizitätswirtschaftsgesetz). -/
theorem frage_vbg_aenderung_ohne_bewilligung :
    AustrianLawLean.VbgEWG.rahmenAm .b 0 ⟨2026, 12, 31⟩ = some ⟨0, euro 10000⟩ := by decide

end AustrianLawLean.Fragen.ElektrizitaetLaender
