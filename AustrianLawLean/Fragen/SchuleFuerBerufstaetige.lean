import AustrianLawLean.SchUGBKV.Aufnahme
import AustrianLawLean.SchUGBKV.Beurteilung
import AustrianLawLean.SchUGBKV.Pruefungen
import AustrianLawLean.SchUGBKV.Verfahren

/-!
# Fragen: Schulen für Berufstätige (Kolloquien, Prüfungen, Widerspruch)

Beispielfragen an die Module `SchUGBKV.Aufnahme`, `SchUGBKV.Beurteilung`, `SchUGBKV.Pruefungen` und `SchUGBKV.Verfahren`. Die
Antworten gelten im Modell (siehe Dateikopf der Module), nicht im Gesetz selbst. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchuleFuerBerufstaetige

open AustrianLawLean.Grundlagen
open AustrianLawLean.SchUGBKV.Aufnahme AustrianLawLean.SchUGBKV.Beurteilung AustrianLawLean.SchUGBKV.Pruefungen
  AustrianLawLean.SchUGBKV.Verfahren

/-- **Frage:** Sie haben wichtige Gründe, erfüllen aber die Aufnahmevoraussetzungen einer öffentlichen Schule für Berufstätige
    nicht: Bekommen Sie den Platz vor Bewerbern, die die Voraussetzungen erfüllen und noch warten?
    **Antwort:** Nein. Außerordentlich wird dann erst aufgenommen, wenn alle ordentlichen Bewerber untergekommen sind (§ 6 Abs 3
    SchUG-BKV). -/
theorem frage_schulrecht_vorrang : ausserordentlich { muster with alleOrdentlichenAufgenommen := false } = .nein := by decide

/-- **Frage:** Sie haben das Modul wiederholt und wieder ein „Nicht genügend“ bekommen. Ein Kolloquium ging schon schief, eine
    Wiederholung davon auch: Haben Sie noch einen Antritt?
    **Antwort:** Nein, nach der ersten negativen Modulwiederholung gibt es nur den ersten Antritt und eine Wiederholung
    (§ 28 Abs 1 SchUG-BKV). -/
theorem frage_kolloquium_dritter_antritt : weitererAntritt .ersteWiederholungNegativ 2 = false := by decide

/-- **Frage:** Sie haben im vorigen Halbjahr 4 und in diesem 6 Wochenstunden abgeschlossen, ohne besondere Gründe: Endet der
    Schulbesuch?
    **Antwort:** Offen. Der Text sagt nicht, ob die 10 Wochenstunden je Halbjahr oder zusammen zu zählen sind (§ 32 Abs 1 Z 4
    SchUG-BKV). -/
theorem frage_zehn_stunden : endeZ4 (some 4) 6 .nein false = .offen := by decide

/-- **Frage:** Sie haben bei sechs Prüfungsgebieten drei „Sehr gut“, zwei „Gut“ und ein „Befriedigend“: Ist das ein
    ausgezeichneter Erfolg?
    **Antwort:** Nein, es ist „mit gutem Erfolg bestanden“: Für die Auszeichnung bräuchte es ein „Sehr gut“ mehr (§ 38 Abs 6
    SchUG-BKV). -/
theorem frage_auszeichnung : gesamt ⟨3, 2, 1, 0, 0, 0⟩ = some .gut := by decide

/-- **Frage:** Sie sind einer Teilprüfung der abschließenden Prüfung ohne Rechtfertigung und ohne zulässige Zurücknahme des Antrags ferngeblieben und haben nie
    wiederholt: Haben Sie noch drei Wiederholungen?
    **Antwort:** Nein, noch zwei (§ 36 Abs 2 und § 40 Abs 1 SchUG-BKV). -/
theorem frage_fernbleiben : verbleibendeWiederholungen 0 1 = 2 := by decide

/-- **Frage:** Können Sie den Widerspruch gegen die Entscheidung der Schule per E-Mail schicken?
    **Antwort:** Nein. E-Mail ist ausgeschlossen, auch innerhalb der fünf Tage (§ 62 Abs 1 SchUG-BKV). -/
theorem frage_email :
    widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 1⟩ ⟨2025, 7, 2⟩ .email true = .nein :=
  email_nie _ _ _ _ _

/-- **Frage:** Die Entscheidung wurde Ihnen am Dienstag, 1. Juli 2025, zugestellt. Reicht der schriftliche Widerspruch am
    Montag, 7. Juli?
    **Antwort:** Ja. Der fünfte Tag ist ein Sonntag, die Frist rückt nach Art 5 EuFrÜb auf den Montag (§ 62 Abs 1 und 2
    SchUG-BKV). -/
theorem frage_widerspruch_montag :
    widerspruchGewahrt .art5 { freieTage := [], keineFeiertage := [] } ⟨2025, 7, 1⟩ ⟨2025, 7, 7⟩ .schriftlich true = .ja := by
  decide +kernel

/-- **Frage:** Sie wurden in einem Modul gar nicht beurteilt, weil Sie zur angeordneten Leistungsfeststellung nicht gekommen
    sind: Dürfen Sie dazu ein Kolloquium ablegen?
    **Antwort:** Ja, auch ein nicht beurteiltes Modul berechtigt dazu (§ 23 Abs 1 SchUG-BKV). -/
theorem frage_kolloquium_unbeurteilt : kolloquiumOffen .nichtBeurteilt false = .ja := by decide

/-- **Frage:** Sie treten als Externistin oder Externist an und haben für ein Prüfungsgebiet schon ein Zeugnis einer öffentlichen
    Schule: Können Sie sich die Prüfung darin ersparen?
    **Antwort:** Ja, auf Antrag, wenn das Zeugnis die Beherrschung des Lehrstoffes nachweist (§ 42 Abs 11 SchUG-BKV). -/
theorem frage_externisten_befreiung : externistenBefreiung true true = true := by decide

end AustrianLawLean.Fragen.SchuleFuerBerufstaetige
