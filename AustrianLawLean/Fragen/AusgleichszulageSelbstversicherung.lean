import AustrianLawLean.ASVG.Richtsatz293
import AustrianLawLean.ASVG.Nettoeinkommen292
import AustrianLawLean.ASVG.Selbstversicherung77
import AustrianLawLean.ASVG.Pflichtversicherung
import AustrianLawLean.ASVG.Beitraege31c73
import AustrianLawLean.ASVG.Bescheid367
import AustrianLawLean.ASGG.Sozialklage67

/-!
# Fragen: Mindestpension, Selbstversicherung, Bescheid und e-card

Beispielfragen an die Module `ASVG/Richtsatz293.lean`, `ASVG/Nettoeinkommen292.lean`,
`ASVG/Selbstversicherung77.lean`, `ASVG/Pflichtversicherung.lean`, `ASVG/Beitraege31c73.lean` und `ASVG/Bescheid367.lean` (ASVG, Stand 2027).
Wo der Text schweigt, ist die Antwort offen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AusgleichszulageSelbstversicherung

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG

/-! ## Mindestpension -/

/-- **Frage:** Wie hoch ist Ihre Pension mit Ausgleichszulage 2027 in Österreich mindestens?
    **Antwort:** Allein lebend füllt die Ausgleichszulage Ihr Einkommen auf 1 351,57 Euro im Monat auf (§ 293 ASVG). Leben Sie mit Ehe- oder eingetragenem Partner im gemeinsamen Haushalt und hält sich dieser rechtmäßig in Österreich auf, sind es 2 132,24 Euro für Sie beide zusammen. Für Waisenpensionen gelten andere Beträge. Die Zulage setzt voraus, dass Sie Ihren gewöhnlichen Aufenthalt in Österreich haben (§ 292 ASVG). -/
theorem frage_mindestpension :
    Richtsatz293.richtsatz 2027 (.eigene false) 0 = some 135157 ∧
    Richtsatz293.richtsatz 2027 (.eigene true) 0 = some 213224 ∧
    Richtsatz293.richtsatz 2027 (.waise false false) 0 = some 49711 := by decide

/-- **Frage:** Bekommen Sie mit Kind eine höhere Ausgleichszulage?
    **Antwort:** Bei einer eigenen Pension ja: Der Richtsatz steigt 2027 um 208,54 Euro je Kind (§ 293 ASVG). Das Kind muss sich rechtmäßig in Österreich aufhalten und weniger als 497,11 Euro netto im Monat verdienen. Bei einer Witwen- oder Witwerpension gibt es diese Erhöhung nicht. -/
theorem frage_mit_kind :
    Richtsatz293.richtsatz 2027 (.eigene false) 1 = some (135157 + 20854) ∧
    Richtsatz293.richtsatz 2027 .witwe 1 = Richtsatz293.richtsatz 2027 .witwe 0 ∧
    Richtsatz293.kindZaehlt 2027 49710 true = some true ∧
    Richtsatz293.kindZaehlt 2027 49711 true = some false := by decide

/-- **Frage:** Was zählt bei der Ausgleichszulage in Österreich als Einkommen: auch Pflegegeld, Familienbeihilfe oder Miete?
    **Antwort:** Pflegegeld, Familienbeihilfe, Wohnbeihilfe und Sozialhilfe zählen nicht (§ 292 ASVG). Einnahmen, die unter keine Ausnahme fallen, zählen, etwa Miete, die Sie von anderen bekommen. Bekommen Sie Wohnung und volle Verpflegung umsonst, wird das 2027 mit 399,57 Euro im Monat angesetzt. -/
theorem frage_was_zaehlt_als_einkommen :
    Nettoeinkommen292.angerechnet 2027 .koerperlich 60000 = some 0 ∧
    Nettoeinkommen292.angerechnet 2027 .familienUndStudienbeihilfe 30000 = some 0 ∧
    Nettoeinkommen292.angerechnet 2027 .wohnbeihilfe 10000 = some 0 ∧
    Nettoeinkommen292.angerechnet 2027 .sozialhilfe 10000 = some 0 ∧
    Nettoeinkommen292.angerechnet 2027 .sonstige 40000 = some 40000 ∧
    Nettoeinkommen292.freieStation 2027 = some 39957 := by decide

/-! ## Selbst versichern -/

/-- **Frage:** Sie pflegen Ihre Mutter in Österreich zu Hause. Können Sie sich in der Pensionsversicherung selbst versichern, und was kostet das?
    **Antwort:** Ja, wenn die Mutter mindestens Pflegegeld der Stufe 3 bekommt, Sie in Österreich wohnen und die Pflege zu Hause Ihre Arbeitskraft erheblich beansprucht, etwa ab 14 Stunden in der Woche (§ 18b ASVG). Nein, solange Sie selbst eine eigene Pension oder Pflegekarenzgeld beziehen oder schon so versichert sind. Die Beiträge zahlt der Bund, Sie zahlen nichts. Pro Pflegefall ist nur eine Person möglich. -/
theorem frage_pflege_der_mutter :
    Selbstversicherung77.erheblicheBeanspruchung 14 0 = true ∧
    Pflichtversicherung.pflegeSelbstversicherung .s3 { naherAngehoeriger := true, erheblicheBeanspruchung := true } = true ∧
    Pflichtversicherung.pflegeSelbstversicherung .s3 { naherAngehoeriger := true, erheblicheBeanspruchung := true, wohnsitzInland := false } = false ∧
    Pflichtversicherung.pflegeSelbstversicherung .s3 { naherAngehoeriger := true, erheblicheBeanspruchung := true, eigenePension := true } = false ∧
    Pflichtversicherung.pflegeSelbstversicherung .s3 { naherAngehoeriger := true, erheblicheBeanspruchung := true, pflegekarenzgeld := true } = false ∧
    Pflichtversicherung.pflegeSelbstversicherung .s3 { naherAngehoeriger := true, erheblicheBeanspruchung := true, schonSelbstversichert := true } = false ∧
    Selbstversicherung77.tragung .pflege = (0, 0, 3) := by decide

/-- **Frage:** Sie haben in Österreich nur einen geringfügigen Job. Können Sie sich damit selbst kranken- und pensionsversichern, und was kostet es?
    **Antwort:** Ja, auf Antrag, wenn Sie im Inland wohnen und sonst nicht in der Krankenversicherung oder Pensionsversicherung pflichtversichert sind (§ 19a ASVG). Der Beitrag ist 2027 pauschal 87,33 Euro im Monat (§ 77 ASVG). Beziehen Sie eine eigene Pension, geht es nicht. -/
theorem frage_geringfuegig_selbstversichern :
    Pflichtversicherung.selbstversicherungGeringfuegig true true false false = true ∧
    Pflichtversicherung.selbstversicherungGeringfuegig true true false true = false ∧
    Pflichtversicherung.selbstversicherungBeitrag2027 = 8733 := by decide

/-! ## Bescheid und e-card -/

/-- **Frage:** Ihre Krankenkasse in Österreich lehnt eine Leistung ab. Muss sie Ihnen einen Bescheid geben?
    **Antwort:** Ja, wenn Sie ihn ausdrücklich verlangen (§ 367 ASVG). Kommt er nicht binnen drei Monaten, nachdem Ihr Verlangen eingelangt ist, können Sie trotzdem beim Arbeits- und Sozialgericht klagen (§ 67 ASGG). Gegen den Bescheid der Kasse haben Sie für die Klage vier Wochen ab Zustellung. Bei Bescheiden über Pension oder Pflegegeld sind es drei Monate. -/
theorem frage_bescheid_der_kasse :
    Bescheid367.bescheid (.krankenversicherung false) ⟨false, true, false⟩ = nein ∧
    Bescheid367.bescheid (.krankenversicherung false) ⟨false, true, true⟩ = ja ∧
    ASGG.Sozialklage67.wartezeitMonate true = 3 ∧
    ASGG.Sozialklage67.saeumigAb true ⟨⟨2027, 1, 4⟩, by decide⟩ (some ⟨⟨2027, 2, 1⟩, by decide⟩) true false ⟨2027, 5, 1⟩ = .nein ∧
    ASGG.Sozialklage67.saeumigAb true ⟨⟨2027, 1, 4⟩, by decide⟩ (some ⟨⟨2027, 2, 1⟩, by decide⟩) true false ⟨2027, 5, 4⟩ = .ja ∧
    ASGG.Sozialklage67.klagefrist .sonstige = .wochen 4 ∧ ASGG.Sozialklage67.klagefrist .pension = .monate 3 ∧
    ASGG.Sozialklage67.klagefrist .pflegegeld = .monate 3 := by decide +kernel

/-- **Frage:** Zahlen Sie in Österreich auch als Pensionistin oder Pensionist ein Entgelt für die e-card?
    **Antwort:** Ja, für 2027 sind es 28,10 Euro, fällig am 15. November 2026 (§ 31c ASVG). Die Pensionsversicherung behält es ein. Befreit sind unter anderem Bezieherinnen und Bezieher einer Waisenpension. -/
theorem frage_ecard_pension :
    Beitraege31c73.serviceEntgelt 2027 none = some 2810 ∧
    Beitraege31c73.serviceEntgelt 2027 (some .waisenpension) = some 0 ∧
    Beitraege31c73.einheber .pension = .pensionsversicherungstraeger ∧
    Beitraege31c73.faelligkeitsJahr 2027 = 2026 := by decide

end AustrianLawLean.Fragen.AusgleichszulageSelbstversicherung
