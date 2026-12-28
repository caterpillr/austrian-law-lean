import AustrianLawLean.BgldLTWO.Verzeichnis
import AustrianLawLean.BgldLTWO.Vorschlag
import AustrianLawLean.BgldLTWO.Stimme
import AustrianLawLean.BgldLTWO.Mandate

/-!
# Fragen: Verfahren der Landtagswahl im Burgenland

Beispielfragen an die Module von `BgldLTWO`. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandtagswahlVerfahren

open AustrianLawLean.Grundlagen
open AustrianLawLean.Wahlen.Stichzeit

/-! ## Burgenland -/

open AustrianLawLean.BgldLTWO.Stimme in
/-- **Frage:** Auf meinem Stimmzettel zur burgenländischen Landtagswahl kreuze ich die erste Partei an, gebe aber eine
Vorzugsstimme an einen Kandidaten der zweiten. Zählt mein Kreuz?
    **Antwort:** Nein, die Stimme zählt für die zweite Partei (§ 61 Abs 5 LTWO 1995). -/
theorem frage_bgld_vorzug_gegen_kreuz :
    pruefe ⟨[1], [2], []⟩ = .gueltig 2 := by decide

open AustrianLawLean.BgldLTWO.Vorschlag in
/-- **Frage:** Zur burgenländischen Wahl am 19. Jänner 2025 will eine Gruppe ihren Kreiswahlvorschlag am 37. Tag davor um
13 Uhr abgeben. Ist das noch rechtzeitig?
    **Antwort:** Ja, 13 Uhr ist der letzte Zeitpunkt (§ 35 Abs 1 LTWO 1995). -/
theorem frage_bgld_vorschlag_13_uhr :
    rechtzeitig .kreisvorschlag ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 13⟩, 780⟩ = .ja := by decide +kernel

open AustrianLawLean.BgldLTWO.Mandate in
/-- **Frage:** Eine Partei hat im Burgenland in keinem Wahlkreis ein Grundmandat und landesweit 3,9 Prozent. Nimmt sie am zweiten
Ermittlungsverfahren teil?
    **Antwort:** Nein, sie braucht ein Grundmandat oder vier Prozent (§ 80 Z 1 LTWO 1995). -/
theorem frage_bgld_vier_prozent : nimmtTeil 0 39 1000 true = false := by decide

/-! ## Offen -/

open AustrianLawLean.BgldLTWO.Verzeichnis in
/-- **Frage:** Kann man mit diesen Modulen sagen, ob ein Berichtigungsantrag zum Wählerverzeichnis bei der burgenländischen Landtagswahl vom Jänner 2020
rechtzeitig war?
    **Antwort:** Offen, die damaligen Fassungen sind nicht erfasst. -/
theorem frage_bgld_alt_offen : berichtigungRechtzeitig ⟨2019, 10, 1⟩ 100 200 = .offen := by decide +kernel

end AustrianLawLean.Fragen.LandtagswahlVerfahren
