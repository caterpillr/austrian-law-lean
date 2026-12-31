import AustrianLawLean.TirGVBG.Wartefrist
import AustrianLawLean.TirGVBG.Sabbatical
import AustrianLawLean.TirGVBG.Ueberstundenpauschale
import AustrianLawLean.TirGVBG.Grundausbildung
import AustrianLawLean.TirGVBG.Wohnungsdienst
import AustrianLawLean.TirGVBG.Paedagogik

/-!
# Fragen: Dienst bei Tiroler Gemeinden (Sabbatical, Ausbildung, Homeoffice, Kindergarten)

Beispielfragen an die Module `TirGVBG/Sabbatical`, `TirGVBG/Ueberstundenpauschale`, `TirGVBG/Grundausbildung`,
`TirGVBG/Wohnungsdienst` und `TirGVBG/Paedagogik`. Gemeint sind Vertragsbedienstete von Tiroler Gemeinden (außer Innsbruck)
und Gemeindeverbänden nach dem G-VBG 2012 in der am 30. Dezember 2026 geltenden Fassung; günstigere Sonderverträge bleiben
außer Betracht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirGVBGDienst

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TirGVBG

/-- **Frage:** Sie arbeiten bei einer Tiroler Gemeinde und vereinbaren ein Sabbatical über fünf Jahre ab dem 1. Jänner 2027;
    eine Betriebsvereinbarung mit anderen Regeln gibt es nicht. Können Sie das freie Jahr schon im dritten Jahr nehmen?
    **Antwort:** Nein. Bei Tiroler Gemeinden kann die Freistellung erst nach vier Jahren Dienstleistung angetreten werden,
    also frühestens am 1. Jänner 2031 (§ 92a Abs 1 G-VBG). -/
theorem frage_sabbatical_frueher :
    Sabbatical.antrittZulaessig ⟨2027, 1, 1⟩ ⟨2029, 1, 1⟩ = some false ∧
      Sabbatical.antrittZulaessig ⟨2027, 1, 1⟩ ⟨2031, 1, 1⟩ = some true := by decide +kernel

/-- **Frage:** Sie machen bei einer Tiroler Gemeinde ein Sabbatical mit einem freien Jahr in fünf Jahren. Bekommen Sie in den
    fünf Jahren, wenn es bis zum Ende läuft, 80 Prozent Ihres Monatsentgelts samt Sonderzahlungen? **Antwort:** Ja, das gilt für die ganze Rahmenzeit,
    auch in den Arbeitsjahren. Nebengebühren, Vergütungen und eine Kinderzulage werden in den Arbeitsjahren nicht gekürzt
    (§§ 49b Abs 1 und 2, 92a Abs 1 G-VBG). -/
theorem frage_sabbatical_bezuege : Sabbatical.bezugsanteil 12 60 = some (80 / 100) ∧
    Anfall.nebengebuehrenImSabbatical .dienstleistung = true := ⟨Sabbatical.anteil_basis, rfl⟩

/-- **Frage:** Sie sind Ärztin oder Arzt an einer Tiroler Gemeinde-Krankenanstalt als Vertragsbedienstete, Ihr Dienstverhältnis hat 2022 begonnen, und Sie sind bereit und
    geeignet, zwei Bereitschaften von je 16 Stunden im Monat zu leisten. Bekommen Sie auf Ihr Ansuchen die
    Überstundenzuschlagspauschale? **Antwort:** Ja. Sie ist dann zu gewähren, zwölfmal im Jahr (§ 135 Abs 1 und 3 G-VBG). -/
theorem frage_tirgvbgdienst_pauschale :
    Ueberstundenpauschale.anspruch ⟨2027, 3, 1⟩ true true true 2 .nein = some .ja := by decide

/-- **Frage:** Sie bekommen als Ärztin oder Arzt bei einer Tiroler Gemeinde die Überstundenzuschlagspauschale und fehlen ab
    dem 1. März 2027 wegen einer Krankheit, die kein Dienstunfall ist, bis Ende Mai. Läuft die Pauschale im Mai weiter?
    **Antwort:** Nein. Bei einer Abwesenheit von mehr als einem Monat, die weder ein Urlaub mit fortlaufendem Monatsentgelt noch ein Dienstunfall ist, ruht sie ab dem
    Tag nach Ablauf des Monats bis zum letzten Tag der Abwesenheit (§ 135 Abs 5 G-VBG). -/
theorem frage_pauschale_ruht :
    Ueberstundenpauschale.ruht false ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ ⟨2027, 5, 3⟩ = some .ja := by decide +kernel

/-- **Frage:** Dieselbe Abwesenheit ab dem 1. März 2027: Ruht die Pauschale schon am 1. April? **Antwort:** Das ist offen. Das
    Gesetz für Tiroler Gemeinden sagt nicht, ob der Monat mit dem 31. März oder mit dem 1. April abläuft
    (§ 135 Abs 5 G-VBG). -/
theorem frage_pauschale_erster_april :
    Ueberstundenpauschale.ruht false ⟨2027, 3, 1⟩ ⟨2027, 5, 31⟩ ⟨2027, 4, 1⟩ = some .offen := by decide +kernel

/-- **Frage:** Sie haben im Ausbildungslehrgang für den Tiroler Gemeindedienst 20 von 100 vorgesehenen Stunden versäumt. Gilt
    der Lehrgang trotzdem als absolviert? **Antwort:** Ja. Er gilt als absolviert, wenn nicht mehr als ein Viertel der
    vorgesehenen Stunden versäumt wurde (§ 36 Abs 6 G-VBG). -/
theorem frage_lehrgang :
    Grundausbildung.alsAbsolviert ⟨2027, 1, 1⟩ 100 20 = some .ja := by decide +kernel

/-- **Frage:** Sie haben die Dienstprüfung im Tiroler Gemeindedienst schon dreimal nicht bestanden. Dürfen Sie ein viertes
    Mal antreten? **Antwort:** Nein. Mehr als zwei Wiederholungen sind nicht zulässig (§ 36 Abs 4 G-VBG). Eine nicht bestandene
    Teilprüfung dürfen Sie davor frühestens nach vier Wochen wiederholen; die Zulassung beantragen Sie im Dienstweg über Ihre
    Gemeinde (§§ 10, 19 und 28 Gemeinde-Grundausbildungsverordnung). -/
theorem frage_tirgvbgdienst_vierter_antritt :
    Grundausbildung.antrittImRahmen ⟨2027, 1, 1⟩ 3 = some false ∧
    Wartefrist.wiederholungFruehestensErreicht ⟨2027, 3, 1⟩ ⟨2027, 3, 28⟩ = .nein := by decide +kernel

/-- **Frage:** Sie wollen bei einer Tiroler Gemeinde aus einem bestimmten Anlass an einzelnen Tagen zu Hause arbeiten. Kann das
    auch ohne schriftliche Vereinbarung ausgemacht werden? **Antwort:** Ja. Beim anlassbezogenen Dienst an einzelnen Tagen
    kann von der Schriftform abgewichen werden; die Datensicherheit müssen Sie trotzdem zusagen, und dienstliche oder
    öffentliche Interessen dürfen nicht entgegenstehen (§ 21a Abs 7 G-VBG). -/
theorem frage_homeoffice_tageweise :
    Wohnungsdienst.wohnungVoraussetzungen ⟨2027, 1, 1⟩ true true false false true .nein = some .ja ∧
      Wohnungsdienst.wohnungVoraussetzungen ⟨2027, 1, 1⟩ true true false false false .nein = some .nein ∧
      Wohnungsdienst.wohnungVoraussetzungen ⟨2027, 1, 1⟩ true true false false true .ja = some .nein := by decide +kernel

/-- **Frage:** Sie leiten in Tirol eine Gemeinde-Kinderbetreuungseinrichtung mit vier Gruppen und sind vollbeschäftigte
    pädagogische Fachkraft mit Dienstbeginn nach 2006. Bleiben von Ihren 40 Wochenstunden 30 für die Kinderbetreuung? **Antwort:** Ja. Fünf Stunden
    sind für die Vor- und Nachbereitung und fünf für die Leitung zu verwenden (§ 103 G-VBG). -/
theorem frage_leitung_vier_gruppen :
    (Paedagogik.aufteilung ⟨2027, 1, 1⟩ 2400 4).map (·.betreuung) = some 1800 := by decide +kernel

end AustrianLawLean.Fragen.TirGVBGDienst
