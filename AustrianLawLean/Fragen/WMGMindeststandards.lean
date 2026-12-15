import AustrianLawLean.WMG.MindeststandardsAllaussagen

/-!
# Fragen: Mindeststandards der Wiener Mindestsicherung (Allaussagen)

Beispielfragen zu `WMG/MindeststandardsAllaussagen.lean`. Die Antworten gelten im Modell (siehe Dateikopf der Module), ohne Mietbeihilfe.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WMGMindeststandards

open AustrianLawLean.WMG.Mindeststandards AustrianLawLean.WMG.MindeststandardsAllaussagen in
/-- **Frage:** Ich bin über 25, lebe allein in Wien, bekomme Mindestsicherung und habe monatlich 1 224,89 Euro angerechnetes Einkommen. Steigt es um einen Cent, habe ich dann
    insgesamt weniger Geld im Monat?
    **Antwort:** Ja, 4,99 Euro weniger (im Modell ohne Mietbeihilfe; Lesart: der errechnete Betrag nach § 4 Abs 2 WMG ist Mindeststandard minus angerechnetes Einkommen): Bei 1 224,89 Euro ergänzt die Mindestsicherung auf 1 229,89 Euro (5,00 Euro), bei 1 224,90 Euro
    liegt der errechnete Betrag unter fünf Euro, und es gibt gar nichts (§ 4 Abs 2 WMG). Die Rechnung gilt für jeden Mindeststandard
    (`gesamteinkommen_sprung_an_der_klippe`), nicht nur für diesen. -/
theorem frage_klippe_weniger_geld :
    122489 + monatsleistung (vo2026 .alleinstehend) 122489 = 122989 ∧
    122490 + monatsleistung (vo2026 .alleinstehend) 122490 = 122490 := by
  decide

open AustrianLawLean.WMG.Mindeststandards AustrianLawLean.WMG.MindeststandardsAllaussagen in
/-- **Frage:** Wir sind ein Paar in Wien, beide über 25, leben in einem Haushalt (Bedarfsgemeinschaft nach § 7 Abs 2 Z 2 WMG), haben kein Einkommen und keiner von uns ist dauerhaft
    arbeitsunfähig oder im Regelpensionsalter (sonst gälten 75 vH nach § 8 Abs 2 Z 2a). Bekommen wir zusammen weniger als zwei Alleinstehende?
    **Antwort:** Ja: Jede Person hat 70 vH des Werts nach Z 1, also 860,92 Euro (WMG-VO 2026), zusammen 1 721,84 Euro; zwei Alleinstehende hätten je 1 229,89 Euro, zusammen 2 459,78 Euro.
    Zusammen sind es 140 % des Werts nach Z 1, bis auf einen Cent Rundung (`paar_zusammen_140_prozent`). -/
theorem frage_paar_weniger_als_zwei :
    2 * vo2026 .paar = 172184 ∧ 2 * vo2026 .alleinstehend = 245978 ∧ 2 * vo2026 .paar < 2 * vo2026 .alleinstehend := by
  decide

end AustrianLawLean.Fragen.WMGMindeststandards
