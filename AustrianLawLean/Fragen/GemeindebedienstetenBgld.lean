import AustrianLawLean.BgldGBedG.Dienstverhaeltnis
import AustrianLawLean.BgldGBedG.Mehraufwand
import AustrianLawLean.BgldGBedG.Entschaedigungen

/-!
# Fragen: Gemeindebedienstete im Burgenland (Definitivstellung, Grundausbildung, Mehraufwand, Vergütung)

Beispielfragen an die Module `BgldGBedG.Dienstverhaeltnis`, `BgldGBedG.Mehraufwand` und `BgldGBedG.Entschaedigungen`
(Gemeindebedienstetengesetz 1971, Gesetzesnummer 10000095). Die Antworten gelten im Modell, Fassung am 31. Dezember 2026, und
nur für Gemeindebeamtinnen und Gemeindebeamte im Burgenland. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindebedienstetenBgld

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BgldGBedG.Dienstverhaeltnis
open AustrianLawLean.BgldGBedG.Mehraufwand
open AustrianLawLean.BgldGBedG.Entschaedigungen

/-- **Frage:** Sie sind seit 1. März 2020 Gemeindebeamtin im Burgenland und haben die Gemeindeverwaltungsdienstprüfung am 15. Juni 2022
bestanden. Werden Sie am 1. März 2024 auf Ihr Ansuchen definitiv? (§ 8)
    **Antwort:** Ja. Die vier Jahre sind am 1. März 2024 vollendet, die Prüfung liegt vor; das gilt nach beiden Lesarten des Wortes „sowie“. -/
theorem frage_bgld_gbedg_definitiv :
    definitiv .kumulativ true (vierJahreVerstrichen ⟨2020, 3, 1⟩ ⟨2024, 3, 1⟩) true = true ∧
      definitiv .alternativ true (vierJahreVerstrichen ⟨2020, 3, 1⟩ ⟨2024, 3, 1⟩) true = true := by
  decide

/-- **Frage:** Werden Sie im Burgenland definitiv, wenn Sie nach vier Jahren und bestandener Prüfung keinen Antrag stellen? (§ 8)
    **Antwort:** Nein. Die Definitivstellung geschieht nur auf Ansuchen. -/
theorem frage_bgld_gbedg_ohne_ansuchen :
    definitiv .kumulativ false true true = false ∧ definitiv .alternativ false true true = false := by
  decide

/-- **Frage:** Sie haben am 1. September 2020 im Burgenland zu arbeiten begonnen und waren 400 Tage im Mutterschutz. Müssen Sie die
Grundausbildung bis 1. September 2024 abgeschlossen haben? (§ 11 Abs 2 und 5)
    **Antwort:** Nein. Die Frist verlängert sich um die 400 Tage und endet am 6. Oktober 2025. Ein Abschluss am 1. September 2024 ist
    rechtzeitig. -/
theorem frage_bgld_gbedg_grundausbildung :
    grundausbildungsFrist ⟨2020, 9, 1⟩ 400 0 .additiv = some ⟨2025, 10, 6⟩ ∧
      rechtzeitig ⟨2020, 9, 1⟩ ⟨2024, 9, 1⟩ 400 0 .additiv = .ja := by
  decide +kernel

/-- **Frage:** Sie sind seit 1. Jänner 2016 Gemeindebeamtin in der Dienstklasse VI im Burgenland und werden am 1. Februar 2024 in die
Dienstklasse VII befördert. Übernimmt das Land den Mehraufwand der Beförderung? (§ 22 Abs 2)
    **Antwort:** Offen. Die sieben Jahre in der Dienstklasse VI sind erfüllt (97 Monate), die Übernahme setzt aber die Bewilligung der
    Landesregierung voraus; die Bewilligung ist nicht gesehen. -/
theorem frage_bgld_gbedg_mehraufwand :
    mehraufwand ⟨2024, 2, 1⟩ 0 97 0 .offen = some .offen := by
  decide

/-- **Frage:** Sie sind Ruhestandsbeamter im Burgenland und Mitglied der Disziplinarkommission. Erhalten Sie für eine Sitzung von
2 Stunden und 10 Minuten am 10. Juni 2025 eine Vergütung von 138 Euro? (§ 18a Abs 3)
    **Antwort:** Offen. Der Text nennt 46 Euro je angefangene Stunde, das wären drei Stunden, also 138 Euro. Ob dieser Betrag nach Abs 4
    noch gilt, ist nicht nachgeprüft. -/
theorem frage_bgld_gbedg_verguetung :
    verguetungAm ⟨2025, 6, 10⟩ = none ∧ verguetungCent 130 = 13800 := by
  decide

end AustrianLawLean.Fragen.GemeindebedienstetenBgld
