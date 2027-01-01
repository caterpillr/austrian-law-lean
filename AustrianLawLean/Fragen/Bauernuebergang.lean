import AustrianLawLean.BSVG.UebergangNovellen
import AustrianLawLean.BSVG.UebergangVersicherung
import AustrianLawLean.BSVG.UebergangLeistung

/-!
# Fragen: Bauernversicherung, Übergangsregeln

Beispielfragen an die Module `BSVG/UebergangNovellen.lean`, `BSVG/UebergangVersicherung.lean` und `BSVG/UebergangLeistung.lean`.
Wo der Text schweigt, ist die Antwort offen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bauernuebergang

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BSVG

/-! ## Beiträge -/

/-- **Frage:** Sie führen in Österreich einen Hof, sind dort voll bäuerlich versichert und haben für Oktober 2026 einen Beitrag, der bis 31. Jänner 2027 fällig ist. Müssen Sie ihn noch zahlen?
    **Antwort:** Nein. Die Beiträge zur Kranken-, Pensions- und Unfallversicherung für Oktober und November 2026 gelten als bezahlt (§ 419a BSVG). Das gilt für Beiträge für Versicherte nach § 2 Abs 1 Z 1, 1a und 2 bis 4, also auch für Sie selbst. -/
theorem frage_gutschrift_oktober :
    UebergangNovellen.gutschrift419a true true 2026 10 ⟨2027, 1, 31⟩ 30000 = 30000 := by decide

/-- **Frage:** Gilt diese Gutschrift auch für den Beitrag für Dezember 2026?
    **Antwort:** Nein. Die österreichische Gutschrift erfasst nur die Monate Oktober und November 2026 (§ 419a Abs 2 BSVG). -/
theorem frage_gutschrift_dezember :
    UebergangNovellen.gutschrift419a true true 2026 12 ⟨2027, 1, 31⟩ 30000 = 0 := by decide

/-! ## Versicherungspflicht nach der Hauptfeststellung 2014 -/

/-- **Frage:** Sie waren am 31. März 2018 in Österreich nicht bäuerlich kranken- und pensionsversichert und blieben nach der neuen Einheitsbewertung ausgenommen. Nun pachten Sie Grund mit 100 Euro Ertragswert dazu. Bleibt die Ausnahme?
    **Antwort:** Nein. Eine Vergrößerung ab 100 Euro Ertragswert beendet die Ausnahme (§ 337 Abs 1 BSVG). Bei 99 Euro bliebe sie. Ob Sie dann versichert sind, richtet sich nach den allgemeinen Regeln. -/
theorem frage_pacht_hundert_euro :
    UebergangVersicherung.bleibtAusgenommen337 false true 10000 = false ∧
    UebergangVersicherung.bleibtAusgenommen337 false true 9900 = true := by decide

/-- **Frage:** Sie sind in Österreich nach der Einheitsbewertung 2014 von der bäuerlichen Unfallversicherung ausgenommen geblieben. Nun erhöht sich nur Ihr ideeller Anteil an einem Grundstück. Bleibt die Ausnahme?
    **Antwort:** Das ist offen. Für die Kranken- und Pensionsversicherung zählt ein größerer ideeller Anteil wie eine größere Fläche, für die Unfallversicherung sagt das Gesetz dazu nichts (§§ 337 und 338 BSVG). -/
theorem frage_ideeller_anteil_unfall :
    UebergangVersicherung.bleibtAusgenommenUV338 false true 5000 true = offen := by decide

/-! ## Unfallversicherung -/

/-- **Frage:** Sie haben in Österreich eine Krankheit, die seit 2013 als bäuerliche Berufskrankheit gilt, und waren schon am 1. Jänner 2013 krank. Sie stellen den Antrag erst 2027. Ab wann bekommen Sie Leistungen?
    **Antwort:** Frühestens ab dem Tag Ihres Antrags, wenn die Krankheit nach 1955 eingetreten ist (§ 340 Abs 4 BSVG). Rückwirkend ab 2013 gab es das nur bei Antrag bis Ende 2014. -/
theorem frage_berufskrankheit_spaet :
    UebergangLeistung.berufskrankheitBeginn340 true ⟨2000, 1, 1⟩ ⟨2027, 2, 1⟩ = some ⟨2027, 2, 1⟩ := by decide

end AustrianLawLean.Fragen.Bauernuebergang
