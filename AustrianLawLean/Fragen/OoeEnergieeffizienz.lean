import AustrianLawLean.OoeEEffG.Oeffentliche

/-!
# Fragen: Oö. Energieeffizienzgesetz für öffentliche Einrichtungen

Beispielfragen an das Modul `OoeEEffG.Oeffentliche` (Fassung vom 31. Dezember 2026, Inkrafttreten nach RIS am 1. April 2026).
Die Antworten gelten im Modell.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeEnergieeffizienz

open AustrianLawLean.Grundlagen AustrianLawLean.OoeEEffG

/-- **Frage:** Muss das Land Oberösterreich ab dem 1. April 2026 seinen Energieverbrauch senken?
**Antwort:** Ja: Das Land muss den Endenergieverbrauch mitsenken; die Senkung von mindestens 1,9 % je Kalenderjahr gegenüber 2021 gilt
in Summe für Land, Gemeinden und deren Einrichtungen, ohne den öffentlichen Verkehr (§ 5 Abs 1 und 2, § 19 Abs 1 Z 1). Für die Zeit vom 11. Oktober 2025 bis 31. März 2026 ist es offen. -/
theorem frage_land_ab_april_2026 : sparpflichtGilt .land ⟨2026, 4, 1⟩ = .ja := by decide

/-- **Frage:** Muss in Oberösterreich eine Gemeinde mit 8 000 Einwohnern schon 2026 ihren Endenergieverbrauch nach § 5 senken?
**Antwort:** Nein: Gemeinden mit mehr als 5 000 bis 50 000 Einwohnern erst ab dem 1. Jänner 2027 (§ 19 Abs 1 Z 2). Die Renovierungspflicht und die Meldung des Ausgangswerts 2021 treffen sie
schon vorher (§ 6, § 5 Abs 3, § 19 Abs 2). -/
theorem frage_gemeinde_8000_2026 : sparpflichtGilt (gemeindeGruppe 8000) ⟨2026, 12, 31⟩ = .nein := by decide

/-- **Frage:** Muss in Oberösterreich eine Gemeinde mit 8 000 Einwohnern ab dem 1. Jänner 2027 Energie sparen?
**Antwort:** Ja (§ 19 Abs 1 Z 2). -/
theorem frage_gemeinde_8000_2027 : sparpflichtGilt (gemeindeGruppe 8000) ⟨2027, 1, 1⟩ = .ja := by decide

/-- **Frage:** Muss in Oberösterreich eine Gemeinde ein öffentliches Gebäude mit 240 m² Gesamtnutzfläche zu einem Niedrigstenergiegebäude umbauen?
**Antwort:** Nein: Gebäude mit höchstens 250 m² sind von der Renovierungspflicht ausgenommen (§ 6 Abs 2 Z 1). -/
theorem frage_gebaeude_240 : ausgenommenZ1 ⟨240, false⟩ = true := by decide

end AustrianLawLean.Fragen.OoeEnergieeffizienz
