import AustrianLawLean.ASVG.Zuschlaege113
import AustrianLawLean.ASVG.Berufskrankheitenliste
import AustrianLawLean.ASVG.Pensionsanpassung2023bis2026
import AustrianLawLean.ASVG.Uebergang782bis828
import AustrianLawLean.ASVG.NsVerfolgte500

/-!
# Fragen: Rehabilitationsgeld, Berufskrankheit und Pensionserhöhung

Beispielfragen an die Module `ASVG/Zuschlaege113.lean` (§ 108i ASVG), `ASVG/Berufskrankheitenliste.lean` (Anlage 1 ASVG) und
`ASVG/Pensionsanpassung2023bis2026.lean` (§§ 775 bis 823 ASVG), dazu `ASVG/Uebergang782bis828.lean` (§ 817) und `ASVG/NsVerfolgte500.lean` (§ 502).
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

/-- Tatsachen ohne Ausschlüsse; `erzwungen` und `aufgegeben` betreffen die Aufgabe der Tätigkeit, `allgemein` die Allgemeinerkrankung. -/
private def tatsachen (erzwungen aufgegeben allgemein : Wertung) : Berufskrankheitenliste.Zusatz :=
  ⟨nein, erzwungen, aufgegeben, allgemein, nein, 0, nein, nein, nein, nein, nein⟩

/-- **Frage:** Sie haben in Österreich von der Arbeit einen Hautausschlag und arbeiten weiter in derselben Tätigkeit. Ist das eine Berufskrankheit?
    **Antwort:** In der Regel noch nicht: Eine Hautkrankheit zählt erst, wenn sie Sie zur Aufgabe der schädigenden Tätigkeit zwingt und Sie diese Tätigkeit aufgegeben haben. Anders ist es, wenn sie Teil einer Allgemeinerkrankung ist, die ein in den Körper aufgenommener schädigender Stoff der Liste verursacht hat. Melden Sie den Verdacht trotzdem bei Ärztin, Arzt oder Unfallversicherung. -/
theorem frage_hautausschlag :
    Berufskrankheitenliste.voraussetzungen ⟨2, 1, 0⟩ ja (tatsachen nein nein nein) = some nein ∧
    Berufskrankheitenliste.voraussetzungen ⟨2, 1, 0⟩ ja (tatsachen ja nein nein) = some nein ∧
    Berufskrankheitenliste.voraussetzungen ⟨2, 1, 0⟩ ja (tatsachen ja ja nein) = some ja ∧
    Berufskrankheitenliste.voraussetzungen ⟨2, 1, 0⟩ ja (tatsachen nein nein ja) = some ja := by decide

/-- **Frage:** Sie arbeiten in Österreich in einem Büro und bekommen durch eine Zecke Borreliose. Ist das eine Berufskrankheit?
    **Antwort:** Nach der Liste nur, wenn Ihr Betrieb ein Land- oder Forstbetrieb ist oder Ihre Tätigkeit in einem Unternehmen mit vergleichbarer Gefährdung liegt, sonst nicht. Geschah der Biss bei der Arbeit, kann er aber ein Arbeitsunfall sein. Melden Sie ihn der Unfallversicherung. -/
theorem frage_zecke_buero :
    Berufskrankheitenliste.voraussetzungen ⟨3, 3, 0⟩ nein (tatsachen nein nein nein) = some nein ∧
    Berufskrankheitenliste.voraussetzungen ⟨3, 3, 0⟩ ja (tatsachen nein nein nein) = some ja := by decide

/-! ## Pensionserhöhung -/

/-- **Frage:** Ihre österreichische Pension hat 2025 begonnen. Haben Sie 2026 die volle Pensionserhöhung bekommen?
    **Antwort:** Bei Ihrer eigenen Pension mit Stichtag im Jahr 2025: Nein, 2026 gab es nur die Hälfte der Erhöhung. Bei einer Gesamtpension von 2 000 Euro waren das 27 statt 54 Euro. Lag Ihr Stichtag 2023 oder 2024, bekamen Sie im Folgejahr die volle Erhöhung. Bei einer Hinterbliebenenpension kann der frühere Beginn der Pension der verstorbenen Person zählen; fragen Sie beim Pensionsversicherungsträger. -/
theorem frage_erste_anpassung_2026 :
    Pensionsanpassung2023bis2026.erstmalig 2026 true 200000 = .betrag 2700 ∧
    Pensionsanpassung2023bis2026.erstmalig 2026 false 200000 = .betrag 5400 ∧
    Pensionsanpassung2023bis2026.erstmalig 2024 true 200000 = .betrag 19400 ∧
    Pensionsanpassung2023bis2026.erstmalig 2025 true 200000 = .betrag 9200 := by decide

/-! ## Auswanderung nach dem Krieg -/

/-- **Frage:** Sie wurden zwischen 1933 und 1945 benachteiligt, lebten nach dem Krieg in Österreich und sind erst später ausgewandert. Bis wann müssen Sie die Pensionsleistung beantragen?
    **Antwort:** Stellen Sie den Antrag beim Pensionsversicherungsträger bis 31. Dezember 2026, dann gibt es die Leistung oder die Erhöhung ab 1. Jänner 2025, sonst erst ab dem Monatsersten nach dem Antrag. Voraussetzung ist ein Nachteil zwischen 4. März 1933 und 9. Mai 1945 aus politischen (nicht wegen nationalsozialistischer Betätigung) oder religiösen Gründen oder wegen der Abstammung, dazu in der Regel Versicherungszeiten davor. Sie müssen sich nach dem 9. Mai 1945 in Österreich aufgehalten haben und spätestens am 15. Mai 1955 ausgewandert sein, weil es aus Gründen, auf die Sie keinen Einfluss hatten, nicht früher ging. Auch wenn Sie am 31. Dezember 2025 schon eine Pension hatten, gibt es eine Erhöhung nur auf Antrag. -/
theorem frage_auswanderung_nach_1945 :
    Uebergang782bis828.beginn817 ⟨2026, 12, 31⟩ = ⟨2025, 1, 1⟩ ∧ Uebergang782bis828.beginn817 ⟨2027, 3, 10⟩ = ⟨2027, 4, 1⟩ ∧
    NsVerfolgte500.nachentrichtungAbs5 ja ja ja ja ⟨1955, 5, 15⟩ = ja ∧
    NsVerfolgte500.nachentrichtungAbs5 ja ja ja ja ⟨1955, 5, 16⟩ = nein ∧
    NsVerfolgte500.nachentrichtungAbs5 ja ja nein ja ⟨1950, 1, 1⟩ = nein := by decide

end AustrianLawLean.Fragen.AsvgRehageldBerufskrankheit
