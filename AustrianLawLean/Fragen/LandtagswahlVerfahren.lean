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
/-- **Frage:** Sie kreuzen bei der burgenländischen Landtagswahl die erste Partei an und geben eine Vorzugsstimme an eine Person der zweiten.
    Zählt Ihr Kreuz?
    **Antwort:** Nein. Ihre Stimme zählt für die zweite Partei. -/
theorem frage_bgld_vorzug_gegen_kreuz :
    pruefe ⟨[1], [2], []⟩ = .gueltig 2 := by decide

open AustrianLawLean.BgldLTWO.Vorschlag in
/-- **Frage:** Ihre Gruppe will zur burgenländischen Landtagswahl am 19. Jänner 2025 den Wahlvorschlag für den Wahlkreis abgeben. Reicht es am
    37. Tag davor genau um 13 Uhr?
    **Antwort:** Ja. 13 Uhr ist der letzte Zeitpunkt. -/
theorem frage_bgld_vorschlag_13_uhr :
    rechtzeitig .kreisvorschlag ⟨2025, 1, 19⟩ ⟨Datum.toTag ⟨2024, 12, 13⟩, 780⟩ = .ja := by decide +kernel

open AustrianLawLean.BgldLTWO.Mandate in
/-- **Frage:** Ihre Partei hat bei der burgenländischen Landtagswahl in keinem Wahlkreis ein Mandat und landesweit 3,9 Prozent. Bekommt sie
    noch ein Mandat aus dem Landeswahlvorschlag?
    **Antwort:** Nein. Dafür braucht sie ein Mandat in einem Wahlkreis oder mindestens vier Prozent im Land. -/
theorem frage_bgld_vier_prozent : nimmtTeil 0 39 1000 true = some false := by decide

end AustrianLawLean.Fragen.LandtagswahlVerfahren
