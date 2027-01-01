import AustrianLawLean.WMG.MindeststandardsAllaussagen

/-!
# Fragen: Mindeststandards der Wiener Mindestsicherung (Allaussagen)

Beispielfragen zu `WMG/MindeststandardsAllaussagen.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module), ohne Mietbeihilfe.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WMGMindeststandards

open AustrianLawLean.WMG.Mindeststandards AustrianLawLean.WMG.MindeststandardsAllaussagen in
/-- **Frage:** Ich bin über 25, lebe allein in Wien, bekomme 2027 Mindestsicherung und habe monatlich 1 265,48 Euro angerechnetes Einkommen. Steigt es um einen Cent, habe ich dann
    insgesamt weniger Geld im Monat?
    **Antwort:** Ja, 4,99 Euro weniger (im Modell ohne Mietbeihilfe; Lesart: der errechnete Betrag nach § 4 Abs 2 WMG ist Mindeststandard minus angerechnetes Einkommen): Bei 1 265,48 Euro ergänzt die Mindestsicherung auf 1 270,48 Euro (5,00 Euro, WMG-VO 2027), bei 1 265,49 Euro
    liegt der errechnete Betrag unter fünf Euro, und es gibt gar nichts (§ 4 Abs 2 WMG). Die Rechnung gilt für jeden Mindeststandard ab fünf Euro
    (`gesamteinkommen_sprung_an_der_klippe` mit der Voraussetzung `500 ≤ ms`; sie trifft auf alle Beträge der WMG-VO 2027 zu), nicht nur für diesen. -/
theorem frage_klippe_weniger_geld :
    126548 + monatsleistung (vo2027 .alleinstehend) 126548 = 127048 ∧
    126549 + monatsleistung (vo2027 .alleinstehend) 126549 = 126549 := by
  decide

open AustrianLawLean.WMG.Mindeststandards AustrianLawLean.WMG.MindeststandardsAllaussagen in
/-- **Frage:** Wir sind ein Paar in Wien, beide über 25, leben in einem Haushalt (Bedarfsgemeinschaft nach § 7 Abs 2 Z 2 WMG), haben 2027 kein Einkommen und keiner von uns fällt unter § 8 Abs 3
    WMG (etwa auf Dauer arbeitsunfähig oder im Regelpensionsalter; sonst gälten 75 vH nach § 8 Abs 2 Z 2a). Bekommen wir zusammen weniger als zwei Alleinstehende?
    **Antwort:** Ja: Jede Person hat 70 vH des Werts nach Z 1, also 889,34 Euro (WMG-VO 2027), zusammen 1 778,68 Euro; zwei Alleinstehende hätten je 1 270,48 Euro, zusammen 2 540,96 Euro.
    Zusammen sind es 140 % des Werts nach Z 1, bis auf einen Cent Rundung (für 2026 `paar_zusammen_140_prozent`). -/
theorem frage_paar_weniger_als_zwei :
    2 * vo2027 .paar = 177868 ∧ 2 * vo2027 .alleinstehend = 254096 ∧ 2 * vo2027 .paar < 2 * vo2027 .alleinstehend := by
  decide

end AustrianLawLean.Fragen.WMGMindeststandards
