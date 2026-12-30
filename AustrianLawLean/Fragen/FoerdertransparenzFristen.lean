import AustrianLawLean.NOeFTG.Fristen
import AustrianLawLean.WrFTG.Fristen

/-!
# Fragen: Förderungen und ihre Meldung an die Transparenzdatenbank (Niederösterreich und Wien)

Beispielfragen zu den Fristen des NÖ Fördertransparenzgesetzes 2025 und des Wiener Fördertransparenzgesetzes. Die Antworten gelten im
Modell (Fassung am 30. Dezember 2026) und setzen die Annahmen der Module voraus (Zählweise in Jahren, Verschiebung an freien Tagen offen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FoerdertransparenzFristen

open AustrianLawLean
open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (Ende)

/-- **Frage:** Das Land Niederösterreich zahlt mir am 1. März 2026 eine Förderung aus (Privatwirtschaftsverwaltung). Muss die auszahlende Stelle
    das in die Transparenzdatenbank melden?
    **Antwort:** Das ist offen. Die Pflicht beginnt am 28. Februar 2026, das NÖ Fördertransparenzgesetz 2025 ist aber erst am 17. März 2026 in
    Kraft (§ 20 Abs 2 und Abs 1 NÖ FTG 2025). Das gilt, wenn die Förderung keine Entschädigung ist (§ 12 Abs 1). -/
theorem frage_noe_meldung_vor_inkrafttreten :
    NOeFTG.Fristen.leistungsmitteilungPflicht .privatwirtschaft ⟨2026, 3, 1⟩ .nein = .offen := by decide +kernel

/-- **Frage:** Das Land Niederösterreich zahlt mir am 1. Oktober 2026 eine Förderung aus, keine Entschädigung. Muss die Stelle die Mitteilung
    spätestens am 15. Oktober 2026 an das Finanzministerium schicken?
    **Antwort:** Ja, spätestens an diesem Tag, ein Donnerstag. Unverzüglich ist das Maß; die 14 Tage sind die äußerste Grenze (§ 12 Abs 1
    NÖ FTG 2025). -/
theorem frage_noe_meldefrist_ende :
    Foerdertransparenz.Fristen.mitteilungEnde ⟨2026, 10, 1⟩ = Ende.am (tagNr 2026 10 15) := by decide +kernel

/-- **Frage:** Das Land Niederösterreich hat meine Förderung am 1. Juni 2026 abgewickelt. Muss es meine Daten nach sieben Jahren löschen?
    **Antwort:** Ja, am 1. Juni 2033, wenn keine rechtliche Verpflichtung dem entgegensteht (§ 17 Abs 2 NÖ FTG 2025). Davor ist die Pflicht
    nach diesem Satz noch nicht fällig. -/
theorem frage_noe_loeschung_sieben_jahre :
    NOeFTG.Fristen.loeschungNachAbwicklung ⟨2026, 6, 1⟩ ⟨2033, 6, 1⟩ .nein = .ja ∧
    NOeFTG.Fristen.loeschungNachAbwicklung ⟨2026, 6, 1⟩ ⟨2033, 5, 31⟩ .nein = .nein := by decide +kernel

/-- **Frage:** Die Stadt Wien hat mir am 1. Oktober 2025 eine Förderung gegeben, die die Stadt meldepflichtig hält. Muss sie das in die
    Transparenzdatenbank melden?
    **Antwort:** Das ist offen. Die Meldepflicht des Wiener Fördertransparenzgesetzes gilt in der heutigen Fassung erst ab 19. November 2025,
    und für die Zeit davor ist nicht geprüft, welche frühere Vorschrift galt (§ 15 Abs 1 und § 19 Abs 1 Wiener FTG). -/
theorem frage_wien_meldung_vor_inkrafttreten :
    WrFTG.Fristen.mitteilungPflicht ⟨2025, 10, 1⟩ .ja .nein = .offen := by decide +kernel

/-- **Frage:** Die Stadt Wien hat meine Förderung am 1. Juni 2026 im Förderbericht veröffentlicht. Darf sie dort am 1. Juni 2036 noch stehen?
    **Antwort:** Nein, am 1. Juni 2036 ist die Höchstdauer von zehn Jahren erreicht (§ 5 Abs 3 Wiener FTG). Was daraus folgt, sagt das Gesetz
    nicht. -/
theorem frage_wien_veroeffentlichung_hoechstdauer :
    WrFTG.Fristen.veroeffentlichungHoechstdauer ⟨2026, 6, 1⟩ ⟨2036, 5, 31⟩ = .ja ∧
    WrFTG.Fristen.veroeffentlichungHoechstdauer ⟨2026, 6, 1⟩ ⟨2036, 6, 1⟩ = .nein := by decide +kernel

end AustrianLawLean.Fragen.FoerdertransparenzFristen
