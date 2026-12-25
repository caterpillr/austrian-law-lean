import AustrianLawLean.VStG.Strafverfahren
import AustrianLawLean.ZPO.Aufkuendigung560
import AustrianLawLean.UrlG.Verjaehrung
import AustrianLawLean.UGB.OffenlegungJahresabschluss

/-!
# Fragen: Fristen im Alltag

Beispielfragen zu den Fristen der Übersichtsseite „Fristen im Alltag“ (`Alltagsfristen.Uebersicht`). Die Antworten gelten im Modell.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Alltagsfristen

open AustrianLawLean
open AustrianLawLean.AVG.Fristen (tagNr)

/-- **Frage:** Ich habe am Donnerstag, 10. Dezember 2026, ein Organmandat (Zahlungsaufforderung) bekommen. Bis wann muss das Geld auf dem
    Konto sein?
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
    **Antwort:** Am 31. Dezember 2026 ist er noch nicht verjährt, am 1. Jänner 2027 schon. Nicht berücksichtigt sind Karenz,
    Hemmung und die Frage, ob Ihr Arbeitgeber Sie zum Verbrauch aufgefordert hat. -/
theorem frage_urlaub_2024 :
    UrlG.Verjaehrung.verjaehrt Grundlagen.Fristende.argKalender ⟨2024, 12, 31⟩ ⟨2026, 12, 31⟩ none false = .nein ∧
    UrlG.Verjaehrung.verjaehrt Grundlagen.Fristende.argKalender ⟨2024, 12, 31⟩ ⟨2027, 1, 1⟩ none false = .ja := by decide +kernel

/-- **Frage:** Ihr Geschäftsjahr endet am 31. Dezember 2026. Bis wann muss Ihre GmbH den Jahresabschluss beim Firmenbuch einreichen?
    **Antwort:** Bis Donnerstag, 30. September 2027. Aufstellen müssen Sie ihn schon bis Montag, 31. Mai 2027. Die Gesellschafter beschließen
    darüber bis Dienstag, 31. August 2027. -/
theorem frage_jahresabschluss_fristen_2026 :
    UGB.OffenlegungJahresabschluss.einreichungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 9, 30⟩ = .ja ∧
    UGB.OffenlegungJahresabschluss.einreichungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 10, 1⟩ = .nein ∧
    UGB.JahresabschlussPandemie.aufstellungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 5, 31⟩ .nein = .ja ∧
    UGB.JahresabschlussPandemie.aufstellungRechtzeitig ⟨2026, 12, 31⟩ ⟨2027, 6, 1⟩ .nein = .nein ∧
    UGB.JahresabschlussPandemie.versammlungRechtzeitig (Grundlagen.Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2027, 8, 31⟩ = .ja ∧
    UGB.JahresabschlussPandemie.versammlungRechtzeitig (Grundlagen.Fristende.argKalender .offen) ⟨2026, 12, 31⟩ ⟨2027, 9, 1⟩ = .nein := by
  decide +kernel

/-- **Frage:** Galt für den Abschluss zum 31. Dezember 2021 noch die längere COVID-Frist?
    **Antwort:** Ja, Sie hatten zwölf statt neun Monate zum Einreichen. Sicher rechtzeitig war das bis Freitag, 30. Dezember 2022. Nach dem
    Gesetzestext reichte auch Montag, 2. Jänner 2023. -/
theorem frage_jahresabschluss_2021 :
    UGB.JahresabschlussPandemie.regel ⟨2021, 12, 31⟩ = .verlaengert ∧
    UGB.OffenlegungJahresabschluss.einreichungRechtzeitig ⟨2021, 12, 31⟩ ⟨2022, 12, 30⟩ = .ja ∧
    UGB.OffenlegungJahresabschluss.einreichungRechtzeitig ⟨2021, 12, 31⟩ ⟨2023, 1, 2⟩ = .ja ∧
    UGB.OffenlegungJahresabschluss.einreichungRechtzeitig ⟨2021, 12, 31⟩ ⟨2023, 1, 3⟩ = .nein := by decide +kernel

/-- **Frage:** Ihr Geschäftsjahr endete am 31. Dezember 2022. Galt die COVID-Verlängerung noch?
    **Antwort:** Nein, seit dem Bilanzstichtag 31. Oktober 2022 gilt wieder die übliche Frist von neun Monaten. Einzureichen war bis Montag,
    2. Oktober 2023. -/
theorem frage_jahresabschluss_2022 :
    UGB.JahresabschlussPandemie.regel ⟨2022, 10, 31⟩ = .ueblich ∧ UGB.JahresabschlussPandemie.regel ⟨2022, 12, 31⟩ = .ueblich ∧
    UGB.OffenlegungJahresabschluss.einreichungRechtzeitig ⟨2022, 12, 31⟩ ⟨2023, 10, 2⟩ = .ja ∧
    UGB.OffenlegungJahresabschluss.einreichungRechtzeitig ⟨2022, 12, 31⟩ ⟨2023, 10, 3⟩ = .nein := by decide +kernel

end AustrianLawLean.Fragen.Alltagsfristen
