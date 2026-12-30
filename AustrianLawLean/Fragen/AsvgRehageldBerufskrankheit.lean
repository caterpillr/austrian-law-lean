import AustrianLawLean.ASVG.Zuschlaege113
import AustrianLawLean.ASVG.Berufskrankheitenliste
import AustrianLawLean.ASVG.Pensionsanpassung2023bis2026

/-!
# Fragen: Rehabilitationsgeld, Berufskrankheit und Pensionserhöhung

Beispielfragen an die Module `ASVG/Zuschlaege113.lean` (§ 108i ASVG), `ASVG/Berufskrankheitenliste.lean` (Anlage 1 ASVG) und
`ASVG/Pensionsanpassung2023bis2026.lean` (§§ 775 bis 823 ASVG).
Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Fragen.AsvgRehageldBerufskrankheit

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG

/-! ## Rehabilitationsgeld und Wiedereingliederungsgeld -/

/-- **Frage:** Sie bekommen in Österreich Rehabilitationsgeld. Wird die Grundlage dafür am 1. Jänner 2027 an die Teuerung angepasst?
    **Antwort:** Nein, diese jährliche Anpassung ist für 2026, 2027 und 2028 ausgesetzt. Dasselbe gilt für das Wiedereingliederungsgeld. Ihre Leistung wird also in diesen Jahren nicht über diesen Weg erhöht. Fragen Sie bei Ihrer Krankenkasse nach, ob sich an Ihrem Fall sonst etwas ändert. -/
theorem frage_rehageld_2027 :
    Zuschlaege113.angepasst 2027 .rehageld true false = some false ∧
    Zuschlaege113.angepasst 2028 .wiedereingliederungsgeld true false = some false := by decide

/-! ## Krankheiten von der Arbeit -/

/-- **Frage:** Sie haben in Österreich von der Arbeit einen Hautausschlag und arbeiten weiter in derselben Tätigkeit. Ist das eine Berufskrankheit?
    **Antwort:** In der Regel noch nicht: Eine Hautkrankheit zählt nach der Liste nur, wenn und solange sie Sie zur Aufgabe der schädigenden Tätigkeit zwingt. Anders ist es, wenn sie Teil einer Allgemeinerkrankung durch einen Stoff der Liste ist. Melden Sie den Verdacht trotzdem bei Ärztin, Arzt oder Unfallversicherung. -/
theorem frage_hautausschlag :
    Berufskrankheitenliste.voraussetzungen ⟨2, 1, 0⟩ ja ⟨nein, nein, nein, nein, 0, nein⟩ = some nein ∧
    Berufskrankheitenliste.voraussetzungen ⟨2, 1, 0⟩ ja ⟨nein, nein, ja, nein, 0, nein⟩ = some ja := by decide

/-- **Frage:** Sie arbeiten in Österreich in einem Büro und bekommen durch eine Zecke Borreliose. Ist das eine Berufskrankheit?
    **Antwort:** Nach der Liste nur, wenn Ihr Betrieb ein Land- oder Forstbetrieb ist oder Ihre Tätigkeit in einem Unternehmen mit vergleichbarer Gefährdung liegt, sonst nicht. Geschah der Biss bei der Arbeit, kann er aber ein Arbeitsunfall sein. Melden Sie ihn der Unfallversicherung. -/
theorem frage_zecke_buero :
    Berufskrankheitenliste.voraussetzungen ⟨3, 3, 0⟩ nein ⟨nein, nein, nein, nein, 0, nein⟩ = some nein ∧
    Berufskrankheitenliste.voraussetzungen ⟨3, 3, 0⟩ ja ⟨nein, nein, nein, nein, 0, nein⟩ = some ja := by decide

/-! ## Pensionserhöhung -/

/-- **Frage:** Ihre österreichische Pension hat 2025 begonnen. Haben Sie 2026 die volle Pensionserhöhung bekommen?
    **Antwort:** Nein, wenn der Stichtag Ihrer Pension im Jahr 2025 lag, gab es 2026 nur die Hälfte. Bei einer Gesamtpension von 2 000 Euro waren das 27 statt 54 Euro. Wessen Stichtag 2023 oder 2024 lag, bekam die volle Erhöhung des Folgejahres. -/
theorem frage_erste_anpassung_2026 :
    Pensionsanpassung2023bis2026.erstmalig 2026 true 200000 = .betrag 2700 ∧
    Pensionsanpassung2023bis2026.erstmalig 2026 false 200000 = .betrag 5400 ∧
    Pensionsanpassung2023bis2026.erstmalig 2024 true 200000 = .betrag 19400 ∧
    Pensionsanpassung2023bis2026.erstmalig 2025 true 200000 = .betrag 9200 := by decide

end AustrianLawLean.Fragen.AsvgRehageldBerufskrankheit
