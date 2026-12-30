import AustrianLawLean.BgldGBezG.Pension

/-!
# Fragen: Bezüge der Gemeindeorgane im Burgenland (Burgenländisches Gemeindebezügegesetz, Gesetzesnummer 10000510)

Beispielfragen an `BgldGBezG/Bezuege.lean`, `Nebenansprueche.lean` und `Pension.lean`. Die Beträge rechnen mit einem **angenommenen** Ausgangsbetrag von
10 000 Euro (1 000 000 Cent); der geltende Ausgangsbetrag steht in einer Kundmachung des Rechnungshofs und ist im
Modell nicht eingetragen. Die Antworten gelten für die Fassung seit 1. Jänner 2023 und nur für den Grundbezug
(die ersten drei Fragen ohne Zuschläge, Kürzungen und Sonderzahlungen). Keine Rechtsauskunft. Siehe README.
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

/-- **Frage:** Ich war als Bürgermeister im Burgenland hauptberuflich tätig. Bekomme ich 25 % mehr, wenn ich daneben Einkünfte
über der Geringfügigkeitsgrenze habe? **Antwort:** Offen. Die hauptberufliche Ausübung ist dann unzulässig; ob der Zuschlag (zum
Bezug nach § 6, nicht in Eisenstadt und Rust) trotzdem gebührt, ist nach dem Modell nicht entschieden (§ 25b Abs 2 Bgld. GBezG). -/
theorem frage_hauptberuflich_einkuenfte : zuschlag .hauptberuflich .nein .ja = .offen := by
  decide

/-- **Frage:** Ich bin Bürgermeisterin im Burgenland und habe nicht erklärt, ob ich das Amt haupt- oder nebenberuflich ausübe.
Bekomme ich den Zuschlag von 25 %? **Antwort:** Nein, ohne Erklärung gebührt der Bezug für die nebenberufliche Ausübung
(§ 25b Abs 3 Z 2 Bgld. GBezG). -/
theorem frage_keine_erklaerung : zuschlag .keine .nein .nein = .einfach := by
  decide

/-- **Frage:** Wir sind im Burgenland: Ich scheide am 30. Juli aus dem Gemeinderat als Vizebürgermeister aus. Bekomme ich für
den Juli weniger als den vollen Bezug? **Antwort:** Nein, wer in einem 31-tägigen Monat 30 Tage im Amt war, hat 30 Dreißigstel
(§ 3 Abs 2 Bgld. GBezG). -/
theorem frage_austritt_30_juli : monatsBezug 30000 2026 7 1 30 false = some 30000 := by
  decide +kernel

/-- **Frage:** Ich bin als Bürgermeister einer burgenländischen Gemeinde seit zweieinhalb Monaten verhindert. Ruht mein Bezug?
**Antwort:** Ja, nach mehr als zweimonatiger Verhinderung ruhen die Bezüge für die weitere Dauer, und Ihr Stellvertreter
erhält für die Vertretung den Bürgermeisterbezug (§ 24 Bgld. GBezG). -/
theorem frage_verhindert : bezuegeRuhen ⟨2026, 3, 1⟩ ⟨2026, 5, 16⟩ = .ja ∧
    stellvertreterBezug .ja .ja 1 2 = some 2 := by
  decide +kernel

/-- **Frage:** Wie lange kann ich im Burgenland als ausgeschiedene hauptberufliche Bürgermeisterin eine Bezugsfortzahlung
bekommen, wenn ich während des Amtes auch einen anderen Beruf ausüben durfte? **Antwort:** Höchstens drei Monate; sechs sind
nur für jene, die daneben keinen anderen Beruf ausüben durften (§ 25c Abs 3 Bgld. GBezG). -/
theorem frage_fortzahlung_dauer : hoechstdauerMonate .nein = some 3 ∧ hoechstdauerMonate .ja = some 6 := by
  decide

/-- **Frage:** Ich bin im Burgenland Bürgermeister und 1970 geboren. Welchen Pensionsversicherungsbeitrag zahle ich?
**Antwort:** 11,08 % des Bezuges samt Sonderzahlung, höchstens von der Höchstbeitragsgrundlage nach dem ASVG, statt der sonst üblichen 12,55 %; bei einem pensionsversicherungsfreien
Dienstverhältnis keinen (§ 26 Abs 1a und 2 Bgld. GBezG). -/
theorem frage_beitrag_1970 : beitragssatz 1970 = 1108 ∧ beitragCent ⟨2026, 1, 1⟩ 1970 .ja 100000 = some 0 := by
  decide +kernel

/-- **Frage:** Kostet es meine burgenländische Gemeinde mehr, wenn ich als Bürgermeister in eine Pensionskasse einzahlen lasse?
**Antwort:** Nein, Ihr Bezug sinkt auf zehn Elftel, und der Beitrag der Gemeinde ist genau der Rest (§ 29 Bgld. GBezG). -/
theorem frage_vorsorge (bezug : Rat) : vorsorgeBezug bezug + vorsorgeBeitrag bezug = bezug :=
  vorsorge_summe bezug

end AustrianLawLean.Fragen.BgldGemeindebezuege
