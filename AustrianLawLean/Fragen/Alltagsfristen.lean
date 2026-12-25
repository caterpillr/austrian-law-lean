import AustrianLawLean.VStG.Strafverfahren
import AustrianLawLean.ZPO.Aufkuendigung560
import AustrianLawLean.UrlG.Verjaehrung

/-!
# Fragen: Fristen im Alltag

Beispielfragen zu den Fristen der Übersichtsseite „Fristen im Alltag“ (`Alltagsfristen.Uebersicht`). Die Antworten gelten im Modell.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Alltagsfristen

open AustrianLawLean
open AustrianLawLean.AVG.Fristen (tagNr)

/-- **Frage:** Ich habe am Donnerstag, 10. Dezember 2026, ein Organmandat mit Erlagschein bekommen. Bis wann muss die Zahlung eingelangt
    sein?
    **Antwort:** Bis Montag, 28. Dezember 2026. Die zwei Wochen enden rechnerisch am 24. Dezember, und dieser Tag verschiebt das Ende. -/
theorem frage_organmandat_weihnachten :
    VStG.Strafverfahren.organZahlungsfristEnde AVG.Fristen.kalender2026 (tagNr 2026 12 10) = tagNr 2026 12 28 := by decide +kernel

/-- **Frage:** Ich zahle monatlich Miete und will zum 31. Jänner 2027 aufkündigen. Wann muss die Aufkündigung spätestens zugestellt sein?
    **Antwort:** Spätestens am Donnerstag, 31. Dezember 2026, wenn nichts anderes vereinbart ist. Am 1. Jänner 2027 ist es zu diesem Termin zu
    spät. -/
theorem frage_aufkuendigung_jaenner :
    ZPO.Aufkuendigung560.letzterZustelltag560 (.wohnungsmiete true) ⟨2027, 1, 31⟩ = .am (tagNr 2026 12 31) ∧
    ZPO.Aufkuendigung560.zustellungRechtzeitig560 (.wohnungsmiete true) ⟨2027, 1, 31⟩ (tagNr 2027 1 1) = .nein := by decide +kernel

/-- **Frage:** Mein Urlaubsjahr endete am 31. Dezember 2024, und ich habe noch Urlaub offen. Bis wann ist er nicht verjährt?
    **Antwort:** Eine Klage am 31. Dezember 2026 ist noch rechtzeitig, am 4. Jänner 2027 nicht mehr. Nicht berücksichtigt sind Karenz,
    Hemmung und die Frage, ob Ihr Arbeitgeber Sie zum Verbrauch aufgefordert hat. -/
theorem frage_urlaub_2024 :
    UrlG.Verjaehrung.verjaehrt Grundlagen.Fristende.argKalender ⟨2024, 12, 31⟩ ⟨2026, 12, 31⟩ none false = .nein ∧
    UrlG.Verjaehrung.verjaehrt Grundlagen.Fristende.argKalender ⟨2024, 12, 31⟩ ⟨2027, 1, 4⟩ none false = .ja := by decide +kernel

end AustrianLawLean.Fragen.Alltagsfristen
