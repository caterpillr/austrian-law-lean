import AustrianLawLean.BgldGBezG.Bezuege

/-!
# Fragen: Bezüge der Gemeindeorgane im Burgenland (Burgenländisches Gemeindebezügegesetz, Gesetzesnummer 10000510)

Beispielfragen an `BgldGBezG/Bezuege.lean`. Die Beträge rechnen mit einem **angenommenen** Ausgangsbetrag von
10 000 Euro (1 000 000 Cent); der geltende Ausgangsbetrag steht in einer Kundmachung des Rechnungshofs und ist im
Modell nicht eingetragen. Die Antworten gelten für die Fassung seit 1. Jänner 2023 und nur für den Grundbezug
(ohne Zuschläge, Kürzungen und Sonderzahlungen). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BgldGemeindebezuege

open AustrianLawLean.BgldGBezG
open AustrianLawLean.Grundlagen

/-- **Frage:** Ich bin im Burgenland Bürgermeisterin einer Gemeinde mit 1 200 Einwohnern. Wie hoch ist mein Grundbezug,
wenn der Ausgangsbetrag 10 000 Euro beträgt? **Antwort:** Ihr Grundbezug ist 34,69 % davon, also 3 469 Euro im Monat
(§ 6 Bgld. GBezG, Stufe von 1 001 bis 1 500 Einwohner, für eine Gemeinde nach der Gemeindeordnung, nicht Eisenstadt
oder Rust). Zuschläge und Kürzungen sind nicht eingerechnet. -/
theorem frage_buergermeisterin_1200 : bezugCent 1000000 (buergermeisterProzentBgo 1200) = 346900 := by
  decide +kernel

/-- **Frage:** Steigt im Burgenland mein Grundbezug als Bürgermeister, wenn meine Gemeinde von 500 auf 501 Einwohner wächst?
**Antwort:** Ja, der Prozentsatz steigt von 27,76 % auf 31,72 % (§ 6 Bgld. GBezG), aber nicht sofort: Maßgeblich ist die Statistik
zum 31. Oktober, und sie wirkt erst mit Beginn des übernächsten Kalenderjahres (Stand 31. 10. 2026 ab 1. 1. 2028; § 25). -/
theorem frage_buergermeister_501 :
    buergermeisterProzentBgo 500 = 2776 ∧ buergermeisterProzentBgo 501 = 3172 := by
  decide

/-- **Frage:** Bekomme ich im Burgenland Sitzungsgeld, wenn ich Mitglied des Gemeinderats bin und schon einen Bezug nach
§ 6 bis § 21 erhalte? **Antwort:** Nein, Sitzungsgeld gebührt nur Mitgliedern ohne Bezug nach diesen Paragrafen (§ 22 Bgld. GBezG). -/
theorem frage_sitzungsgeld_mit_bezug :
    sitzungsgeldAnspruch .ja .ja .ja = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.BgldGemeindebezuege
