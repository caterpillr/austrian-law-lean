import AustrianLawLean.LandesAbg.Uebersicht

/-!
# Fragen: Abgaben in Land und Gemeinde

Beispielfragen zu den Tabellen der Seite `site/landesabgaben.md`: Ferienwohnung in Oberösterreich und Kärnten, Hundeabgabe im Burgenland. Die Antworten gelten im Modell. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: drei Fragen zu Ferienwohnung (Oberösterreich, Kärnten) und Hundeabgabe (Burgenland) | `frage_ooe_ferienwohnung`, `frage_bgld_hund`, `frage_ktn_pauschale`

namespace AustrianLawLean.Fragen.Landesabgabenuebersicht

open AustrianLawLean.TourismusAbg.Ferienwohnungen

/-- **Frage:** Sie haben in Oberösterreich eine 60 m² große Ferienwohnung und nutzen sie in der Freizeit; Ihr Hauptwohnsitz ist in einer anderen Gemeinde. Was zahlen Sie im Jahr?
    **Antwort:** Die Pauschale des Landes: 54-mal die Ortstaxe, bei 2,60 Euro also 140,40 Euro. Die Gemeinde kann einen Zuschlag bis 200 % davon festsetzen, höchstens 280,80 Euro. Angenommen ist: im Gebäude- und Wohnungsregister eingetragen, mehr als 26 Wochen ohne Hauptwohnsitz und keine der Ausnahmen. -/
theorem frage_ooe_ferienwohnung :
    ooeAbgabepflichtig ⟨true, 40, false, true, false, false, false⟩ = true ∧ ooePauschale 60 (ooeOrtstaxe 202612) = 14040 ∧
      ooeHoechstzuschlag 60 (ooeOrtstaxe 202612) = 28080 := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- **Frage:** Darf eine Gemeinde im Burgenland für Ihren Familienhund nur 10 Euro Hundeabgabe im Jahr verlangen?
    **Antwort:** Nein. Für Hunde, die keine Nutzhunde sind, muss die Abgabe mindestens 14,50 Euro im Jahr betragen. Nach oben nennt das Landesgesetz keine Grenze. -/
theorem frage_bgld_hund :
    GemeindeAbg.Hundeabgabe.grenze .burgenland .gewoehnlich 1 0 = some ⟨1450, none⟩ ∧
      GemeindeAbg.Hundeabgabe.imRahmen ⟨1450, none⟩ 1000 = false ∧ GemeindeAbg.Hundeabgabe.imRahmen ⟨1450, none⟩ 1450 = true := by
  refine ⟨?_, ?_, ?_⟩ <;> decide

/-- **Frage:** Ihre Ferienwohnung in Kärnten hat 50 m², und Ihre Gäste haben dort im Jahr schon 600 Euro Nächtigungsabgaben bezahlt und abgeführt. Zahlen Sie noch die Pauschale?
    **Antwort:** Nein. Für 30 bis 60 m² beträgt die Pauschale 540 Euro, und die abgeführten Abgaben werden abgezogen. Weil sie höher sind, bleibt nichts zu zahlen. -/
theorem frage_ktn_pauschale :
    TourismusAbg.Naechtigungsabgabe.kaerntenPauschale 50 = 54000 ∧ ktnRest 50 60000 = 0 := by
  refine ⟨?_, ?_⟩ <;> decide

end AustrianLawLean.Fragen.Landesabgabenuebersicht
