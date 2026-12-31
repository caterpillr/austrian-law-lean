import AustrianLawLean.BSVG.Pflicht
import AustrianLawLean.BSVG.Ausnahmen
import AustrianLawLean.BSVG.Meldung

/-!
# Fragen: Versicherung in der Landwirtschaft

Beispielfragen an `BSVG.Pflicht`, `BSVG.Ausnahmen` und `BSVG.Meldung`. Die Antworten gelten im Modell (siehe Dateikopf
der Module), Stand 31. 12. 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bauernversicherung

/-! ## Wer ist versichert -/

open BSVG.Pflicht in
/-- **Frage:** Sie führen in Österreich nebenher einen kleinen Hof mit 2 000 Euro Einheitswert, ohne Gewinn. Sind Sie als
    Bauer kranken- und pensionsversichert?
    **Antwort:** Ja, wenn Sie ihn auf Ihre Rechnung und Gefahr führen, mindestens 15 sind und keine Ausnahme und keine
    Übergangsregel greift. Auf Gewinn kommt es nicht an (§ 2 Abs 1 Z 1 und Abs 2 BSVG, VwGH-Rechtsprechung). -/
theorem frage_hobbyhof :
    pflichtKvPv .kranken .z1 (.ofBool (betriebsfuehrer true true)) (einheitswertGrenze (some 2000) .nein false) 40 .nein = .ja ∧
    pflichtKvPv .pension .z1 (.ofBool (betriebsfuehrer true true)) (einheitswertGrenze (some 2000) .nein false) 40 .nein = .ja := by
  decide

open BSVG.Pflicht in
/-- **Frage:** Ihr Hof in Österreich hat nur 1 000 Euro Einheitswert. Sind Sie trotzdem versichert, wenn Sie überwiegend
    von ihm leben?
    **Antwort:** Ja, in der Kranken- und Pensionsversicherung der Bauern, wenn keine Ausnahme und keine Übergangsregel
    greift. Leben Sie nicht überwiegend davon, sind Sie es nicht (§ 2 Abs 2 BSVG). -/
theorem frage_kleiner_hof :
    pflichtKvPv .kranken .z1 .ja (einheitswertGrenze (some 1000) .ja false) 40 .nein = .ja ∧
    pflichtKvPv .kranken .z1 .ja (einheitswertGrenze (some 1000) .nein false) 40 .nein = .nein := by decide

open BSVG.Pflicht in
/-- **Frage:** Ihre Tochter ist 17, geht in die Schule und hilft am Hof in Österreich mit. Ist sie deshalb als Bäuerin
    kranken- und pensionsversichert?
    **Antwort:** Nein, während Schule oder Berufsausbildung gilt niemand als hauptberuflich beschäftigt. Anders ist es bei
    einer land- und forstwirtschaftlichen Heimpraxis oder Heimlehre (§ 2 Abs 7 BSVG). -/
theorem frage_bauern_schuelerin :
    kinderZ2 true (hauptberuflich true false false 600 0 .offen false) = .nein ∧
    kinderZ2 true (hauptberuflich true true false 1500 0 .offen false) = .ja := by decide

open BSVG.Pflicht in
/-- **Frage:** Ihr Ehemann führt den Hof in Österreich allein, Sie arbeiten dort 10 Stunden und in einer Firma 8 Stunden
    pro Woche. Sind Sie als Angehörige versichert?
    **Antwort:** Das ist offen. Mehr als 20 Stunden wären ein Zeichen für hauptberufliche Arbeit, 10 Stunden reichen dafür
    nicht, und auch zusammen mit der anderen Arbeit sind es nicht mehr als 20. Es kommt auf den gesamten Umfang an
    (§ 2 Abs 7 BSVG, VwGH-Rechtsprechung). -/
theorem frage_ehefrau_teilzeit :
    ehegatteZ3 true false (hauptberuflich false false false 600 480 .offen false) false = .offen ∧
    ehegatteZ3 true false (hauptberuflich false false false 1300 0 .offen false) false = .ja := by decide

/-! ## Melden -/

open BSVG.Meldung in
/-- **Frage:** Sie werden in Österreich als Bauer versicherungspflichtig. Müssen Sie sich und Ihre mitarbeitenden
    Angehörigen binnen einem Monat anmelden?
    **Antwort:** Ja: Sie melden sich und die Angehörigen binnen einem Monat beim Versicherungsträger an (§ 16 Abs 1
    BSVG). Bei einem Ausnahmegrund läuft die Frist erst ab dessen Wegfall. -/
theorem frage_bauern_anmeldung :
    anmeldeFrist true false = some (.monate 1) ∧ meldepflichtiger .angehoerige = some .betriebsfuehrer ∧
    meldepflichtiger .selbst = some .betriebsfuehrer := by decide

open BSVG.Meldung in
/-- **Frage:** Sie beziehen eine Bauernpension in Österreich und beginnen wieder zu arbeiten. Müssen Sie das innerhalb
    von sieben Tagen melden?
    **Antwort:** Ja, soweit es für Anspruch oder Höhe der Pension zählt. Für Waisenpensionen gilt die Frist von zwei
    Wochen (§ 18 Abs 1 BSVG). -/
theorem frage_pension_arbeit :
    anzeigeFrist true true true .erwerb = some (.tage 7) ∧ anzeigeFrist true false true .erwerb = some (.wochen 2) := by decide

end AustrianLawLean.Fragen.Bauernversicherung
