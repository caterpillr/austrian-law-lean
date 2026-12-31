import AustrianLawLean.BgldGBedG.Dienstverhaeltnis
import AustrianLawLean.BgldGBedG.Mehraufwand
import AustrianLawLean.BgldGBedG.Entschaedigungen

/-!
# Fragen: Gemeindebedienstete im Burgenland (Definitivstellung, Grundausbildung, Mehraufwand, Vergütung)

Beispielfragen an die Module `BgldGBedG.Dienstverhaeltnis`, `BgldGBedG.Mehraufwand` und `BgldGBedG.Entschaedigungen`
(Gemeindebedienstetengesetz 1971, Gesetzesnummer 10000095). Die Antworten gelten im Modell, Fassung am 31. Dezember 2026, und
nur für Gemeindebeamtinnen und Gemeindebeamte im Burgenland außer in Eisenstadt und Rust. Seit 2015 begründen die Gemeinden keine neuen
Beamtenverhältnisse mehr. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindebedienstetenBgld

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.BgldGBedG.Dienstverhaeltnis
open AustrianLawLean.BgldGBedG.Mehraufwand
open AustrianLawLean.BgldGBedG.Entschaedigungen

/-- **Frage:** Sie sind seit 1. März 2014 Gemeindebeamtin in einer Gemeinde im Burgenland (nicht in Eisenstadt oder Rust) und haben
die Gemeindeverwaltungsdienstprüfung bestanden. Können Sie seit 1. März 2018 auf Ihr Ansuchen definitiv werden?
    **Antwort:** Ja. Die vier Jahre sind am 1. März 2018 vollendet, die Prüfung liegt vor (§ 8). -/
theorem frage_bgld_gbedg_definitiv :
    definitiv true (vierJahreVerstrichen ⟨2014, 3, 1⟩ ⟨2018, 3, 1⟩) true = true := by
  decide

/-- **Frage:** Sie sind Gemeindebeamtin im Burgenland (nicht in Eisenstadt oder Rust), seit vier Jahren im Dienst und haben die
Prüfung bestanden. Werden Sie ohne Antrag definitiv?
    **Antwort:** Nein. Die Definitivstellung geschieht nur auf Ansuchen (§ 8). -/
theorem frage_bgld_gbedg_ohne_ansuchen :
    definitiv false true true = false := by
  decide

/-- **Frage:** Sie sind seit 1. September 2013 Gemeindebeamtin im Burgenland (nicht in Eisenstadt oder Rust) und waren 400 Tage im
Beschäftigungsverbot und in Karenz nach dem Mutterschutz- und Väter-Karenzgesetz. Sie schließen die Grundausbildung am 1. September
2017 ab. Sind Sie rechtzeitig?
    **Antwort:** Ja. Die Frist von vier Jahren verlängert sich um die 400 Tage auf den 6. Oktober 2018 (§ 11 Abs 2 und 5). Ob diese
    Frist für ein vor 2015 begonnenes Dienstverhältnis überhaupt gilt, ist offen; ohne sie wären Sie erst recht nicht zu spät. -/
theorem frage_bgld_gbedg_grundausbildung :
    grundausbildungsFrist ⟨2013, 9, 1⟩ 400 0 = some ⟨2018, 10, 6⟩ ∧
      rechtzeitig ⟨2013, 9, 1⟩ ⟨2017, 9, 1⟩ 400 0 .offen = .ja := by
  decide +kernel

/-- **Frage:** Sie sind Gemeindebeamtin im Burgenland (nicht in Eisenstadt oder Rust), seit 1. Jänner 2016 in der Dienstklasse VI
und werden am 1. Februar 2024 in die Dienstklasse VII befördert. Übernimmt das Land den Mehraufwand der Beförderung?
    **Antwort:** Das ist offen. Die sieben Jahre in der Dienstklasse VI sind erfüllt, das Land übernimmt den Mehraufwand aber nur,
    wenn die Landesregierung die Beförderung bewilligt (§ 22 Abs 2). Fragen Sie nach der Bewilligung. -/
theorem frage_bgld_gbedg_mehraufwand :
    mehraufwand ⟨2024, 2, 1⟩ 0 97 0 .offen = some .offen := by
  decide

/-- **Frage:** Sie sind Ruhestandsbeamter (nicht aus Eisenstadt oder Rust) und Mitglied der Disziplinarkommission für
Gemeindebeamte im Burgenland. Erhalten Sie für eine Sitzung von 2 Stunden und 10 Minuten am 10. Juni 2025 eine Vergütung von 138 Euro?
    **Antwort:** Das ist offen. Es zählen drei angefangene Stunden, und das Gesetz nennt 46 Euro je Stunde (§ 18a Abs 3). Der Betrag
    ändert sich aber mit den Gehältern (Abs 4), und ein kundgemachter angepasster Betrag ist nicht bekannt. -/
theorem frage_bgld_gbedg_verguetung :
    verguetungCent ⟨2025, 6, 10⟩ none 130 = none ∧ verguetungCent ⟨2025, 6, 10⟩ (some stundenBetragCent) 130 = some 13800 := by
  decide

end AustrianLawLean.Fragen.GemeindebedienstetenBgld
