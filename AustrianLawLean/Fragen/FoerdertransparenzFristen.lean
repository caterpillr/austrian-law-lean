import AustrianLawLean.NOeFTG.Fristen
import AustrianLawLean.WrFTG.Fristen

/-!
# Fragen: Förderungen und ihre Meldung an die Transparenzdatenbank (Niederösterreich und Wien)

Beispielfragen zu den Fristen des NÖ Fördertransparenzgesetzes 2025 und des Wiener Fördertransparenzgesetzes. Die Antworten gelten für die Fassung am
30. Dezember 2026 und setzen die Annahmen der Module voraus (Zählweise in Jahren, Verschiebung an freien Tagen offen).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FoerdertransparenzFristen

open AustrianLawLean
open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (Ende)

/-- **Frage:** Das Land Niederösterreich selbst zahlt Ihnen am 1. März 2026 eine Förderung aus der Privatwirtschaftsverwaltung aus. Muss das
    in die Transparenzdatenbank gemeldet werden?
    **Antwort:** Das ist offen. Die Pflicht beginnt am 28. Februar 2026, das NÖ Fördertransparenzgesetz 2025 ist aber erst seit 17. März 2026 in
    Kraft (§ 20 Abs 2 und Abs 1 NÖ FTG 2025). Das gilt, wenn die Förderung keine Entschädigung ist und nicht schon auf anderem Weg nach dem
    Transparenzdatenbankgesetz gemeldet wird (§ 12 Abs 1). -/
theorem frage_noe_meldung_vor_inkrafttreten :
    NOeFTG.Fristen.leistungsmitteilungPflicht .privatwirtschaft ⟨2026, 3, 1⟩ .nein .nein = .offen := by decide +kernel

/-- **Frage:** Das Land Niederösterreich selbst zahlt Ihnen am 1. Oktober 2026 eine Förderung aus der Privatwirtschaftsverwaltung aus, keine
    Entschädigung und nicht schon anders an die Transparenzdatenbank gemeldet. Bis wann muss die Mitteilung an das Finanzministerium gehen?
    **Antwort:** Unverzüglich. Nur wenn das unzumutbar ist, reicht es später, spätestens am 15. Oktober 2026 (§ 12 Abs 1 NÖ FTG 2025).
    Zahlt ein anderer Rechtsträger, dessen gesamte Gebarung nicht vom Rechnungshof geprüft wird, ist nichts zu melden (§ 10 NÖ FTG 2025). -/
theorem frage_noe_meldefrist_ende :
    NOeFTG.Fristen.leistungsmitteilungPflicht .privatwirtschaft ⟨2026, 10, 1⟩ .nein .nein = .ja ∧
    NOeFTG.Fristen.leistungsmitteilungPflicht .privatwirtschaft ⟨2026, 10, 1⟩ .nein .ja = .nein ∧
    Foerdertransparenz.Fristen.mitteilungEnde ⟨2026, 10, 1⟩ = Ende.am (tagNr 2026 10 15) := by decide +kernel

/-- **Frage:** Ihre Förderung des Landes Niederösterreich ist seit 1. Juni 2026 vollständig abgewickelt. Müssen Ihre Daten nach sieben Jahren
    gelöscht werden?
    **Antwort:** Ja, wenn keine rechtliche Verpflichtung dem entgegensteht; spätestens am 2. Juni 2033 ist die Löschung fällig. Ob schon am
    1. Juni 2033, ist offen (§ 17 Abs 2 NÖ FTG 2025). -/
theorem frage_noe_loeschung_sieben_jahre :
    NOeFTG.Fristen.loeschungNachAbwicklung ⟨2026, 6, 1⟩ ⟨2033, 6, 2⟩ .nein = .ja ∧
    NOeFTG.Fristen.loeschungNachAbwicklung ⟨2026, 6, 1⟩ ⟨2033, 5, 31⟩ .nein = .nein := by decide +kernel

/-- **Frage:** Die Stadt Wien hat Ihnen am 1. Oktober 2025 eine Förderung gegeben. Sie ist keine Entschädigung und wird nicht schon auf anderem
    Weg nach dem Transparenzdatenbankgesetz gemeldet. Muss die Stadt sie in die Transparenzdatenbank melden?
    **Antwort:** Das ist offen. Die Stadt Wien wird mit ihrer gesamten Gebarung vom Rechnungshof geprüft. Die Meldepflicht des Wiener
    Fördertransparenzgesetzes gilt in der heutigen Fassung aber erst ab 19. November 2025; welche Vorschrift davor galt, ist hier nicht
    geprüft (§ 15 Abs 1 Wiener FTG). -/
theorem frage_wien_meldung_vor_inkrafttreten :
    WrFTG.Fristen.mitteilungPflicht ⟨2025, 10, 1⟩ .ja .nein = .offen := by decide +kernel

/-- **Frage:** Ihre Förderung der Stadt Wien wurde am 1. Juni 2026 im Förderbericht veröffentlicht. Darf sie dort am 4. Juni 2036 noch stehen?
    **Antwort:** Nein, dann ist die Höchstdauer von zehn Jahren überschritten (§ 5 Abs 3 Wiener FTG). Was daraus folgt, sagt das Gesetz
    nicht. -/
theorem frage_wien_veroeffentlichung_hoechstdauer :
    WrFTG.Fristen.veroeffentlichungHoechstdauer ⟨2026, 6, 1⟩ ⟨2036, 5, 31⟩ = .ja ∧
    WrFTG.Fristen.veroeffentlichungHoechstdauer ⟨2026, 6, 1⟩ ⟨2036, 6, 4⟩ = .nein := by decide +kernel

end AustrianLawLean.Fragen.FoerdertransparenzFristen
