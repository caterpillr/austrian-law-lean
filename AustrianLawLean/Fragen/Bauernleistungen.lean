import AustrianLawLean.BSVG.Anfall
import AustrianLawLean.BSVG.Ruhen
import AustrianLawLean.BSVG.Entziehung
import AustrianLawLean.BSVG.Auszahlung

/-!
# Fragen: Leistungen aus der Bauern-Sozialversicherung

Beispielfragen an `BSVG.Anfall`, `BSVG.Ruhen`, `BSVG.Entziehung` und `BSVG.Auszahlung`. Die Antworten gelten im Modell (siehe
Dateikopf der Module), Stand 31. 12. 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bauernleistungen

/-! ## Beginn der Pension -/

open BSVG.Anfall in
/-- **Frage:** Mein Mann war Bauer in Österreich und ist am 15. März 2026 gestorben. Bis wann muss ich die
    Witwenpension beantragen, damit sie ab dem Tag nach seinem Tod läuft?
    **Antwort:** Bis 15. September 2026, also binnen sechs Monaten. Stellen Sie den Antrag später, beginnt die Pension
    erst am Tag des Antrags (§ 51 Abs 2 Z 1 BSVG). Bei minderjährigen oder nicht voll geschäftsfähigen Personen läuft die
    Frist länger. -/
theorem frage_witwenpension_frist :
    anfallHinterbliebene ⟨2026, 3, 15⟩ ⟨2026, 9, 15⟩ none none false 0 = some ⟨2026, 3, 16⟩ ∧
    anfallHinterbliebene ⟨2026, 3, 15⟩ ⟨2026, 9, 16⟩ none none false 0 = some ⟨2026, 9, 16⟩ := by
  decide +kernel

open BSVG.Anfall in
/-- **Frage:** Ich erfülle in Österreich am 15. März 2026 alle Voraussetzungen für die Bauern-Alterspension. Ab wann
    bekomme ich sie, wenn ich am 10. April den Antrag stelle?
    **Antwort:** Ab 1. April 2026, weil Sie den Antrag binnen eines Monats stellen. Bei einem späteren Antrag beginnt die
    Pension erst mit dem Stichtag, im Beispiel dem 1. Juni 2026 (§ 51 Abs 2 Z 2 BSVG). -/
theorem frage_alterspension_antrag :
    anfallPension ⟨2026, 3, 15⟩ ⟨2026, 4, 10⟩ ⟨2026, 5, 1⟩ = some ⟨2026, 4, 1⟩ ∧
    anfallPension ⟨2026, 3, 15⟩ ⟨2026, 5, 2⟩ ⟨2026, 6, 1⟩ = some ⟨2026, 6, 1⟩ := by
  decide +kernel

/-! ## Ruhen und Verfall -/

open BSVG.Ruhen in
/-- **Frage:** Ich muss in Österreich für drei Monate ins Gefängnis. Bekomme ich meine Bauernpension weiter?
    **Antwort:** Nein, sie ruht in dieser Zeit, weil die Haft länger als einen Monat dauert (§ 54 BSVG). Beim
    elektronisch überwachten Hausarrest ruht sie nicht. Angehörige in Österreich, denen beim Tod der inhaftierten Person
    eine Hinterbliebenenpension zustünde, können die halbe Pension bekommen, außer ihre Beteiligung an der Tat ist
    rechtskräftig festgestellt. -/
theorem frage_haft_bauernpension :
    haftRuht .pv true .freiheitsstrafe false false ⟨2026, 1, 10⟩ ⟨2026, 4, 10⟩ = true ∧
    haftRuht .pv true .freiheitsstrafe true false ⟨2026, 1, 10⟩ ⟨2026, 4, 10⟩ = false ∧
    angehoerigenRenteBerechtigt true true false = true ∧ angehoerigenRenteBerechtigt true true true = false := by
  decide +kernel

open BSVG.Entziehung in
/-- **Frage:** Eine Rate meiner Bauernpension war am 1. März 2027 fällig und kam nie an. Kann ich sie in Österreich noch
    verlangen?
    **Antwort:** Ja, bis 1. März 2028, danach verfällt sie (§ 66 Abs 3 BSVG). Solange ein unabwendbares Hindernis Sie
    davon abhält, ist die Frist gehemmt. -/
theorem frage_rate_verfall :
    rateNichtVerfallen ⟨2027, 3, 1⟩ 0 ⟨2028, 3, 1⟩ = .ja ∧ rateNichtVerfallen ⟨2027, 3, 1⟩ 0 ⟨2028, 3, 2⟩ = .nein ∧
    rateNichtVerfallen ⟨2027, 3, 1⟩ 30 ⟨2028, 3, 31⟩ = .ja := by
  decide +kernel

/-! ## Halbe Pension und Rückforderung -/

open BSVG.Auszahlung in
/-- **Frage:** Mein Mann bekommt in Österreich die Bauernpension, ich habe zehn Jahre am Hof mitgearbeitet. Kann ich die
    Hälfte auf mein Konto bekommen?
    **Antwort:** Ja, wenn Sie den Antrag stellen, nicht verzichtet haben und kein Ausschlussgrund vorliegt, etwa eine
    eigene Pflichtpensionsversicherung oder Pension, ein Beamtenverhältnis, Arbeitslosen- oder Kinderbetreuungsgeld,
    Kranken- oder Wochengeld, Präsenz- oder Zivildienst, eine Befreiung nach § 221 BSVG oder eine ausgenommene
    Berufsgruppe (§ 71 Abs 4 und 7 BSVG). Nötig sind 120 Monate hauptberufliche Mitarbeit oder gemeinsame Führung, bei
    entfallener oder für die Erwerbsunfähigkeit erfüllter Wartezeit weniger. Geteilt wird der Betrag nach den gesetzlichen
    Abzügen. -/
theorem frage_halbe_pension :
    teilungGebuehrt true false true 120 false false keinAusschluss = true ∧
    teilungGebuehrt true false true 119 false false keinAusschluss = false ∧
    teilungGebuehrt false false true 120 false false keinAusschluss = false ∧
    teilungGebuehrt true true true 120 false false keinAusschluss = false ∧
    teilungGebuehrt true false true 120 false false ⟨true, false, false, false, false, false⟩ = false := by
  decide +kernel

open BSVG.Auszahlung in
/-- **Frage:** Ich habe in Österreich eine Meldung an die Sozialversicherung der Bauern versäumt und zu viel Geld bekommen.
    Sie weiß seit 6. März 2023 davon. Kann sie es am 9. März 2026 noch zurückverlangen?
    **Antwort:** Nein, drei Jahre nach dem Bekanntwerden ist Schluss (§ 72 Abs 2 BSVG). Am 6. März 2026 wäre es noch
    möglich gewesen, wenn sie davor in angemessener Frist gehandelt hat. In Härtefällen kann sie auch verzichten oder
    Raten erlauben (§ 72 Abs 3 BSVG). -/
theorem frage_rueckforderung_leistung :
    rueckforderung .geldleistung ⟨.nein, .nein, .ja, .nein⟩ .nein .nein ⟨2023, 3, 6⟩ ⟨2026, 3, 6⟩ = .ja ∧
    rueckforderung .geldleistung ⟨.nein, .nein, .ja, .nein⟩ .nein .nein ⟨2023, 3, 6⟩ ⟨2026, 3, 9⟩ = .nein ∧
    verzichtOderRatenErlaubt .ja none = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.Bauernleistungen
