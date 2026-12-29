import AustrianLawLean.KtnChancG.Leistungen
import AustrianLawLean.Grundlagen.LandesChancengleichheit

/-!
# Fragen: Chancengleichheit für Menschen mit Behinderung in Kärnten

Beispielfragen an `KtnChancG.Leistungen` und `LandesChancengleichheit`. Die Antworten gelten im Modell (Fassung am
29. Dezember 2026; Beträge in Cent). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ChancengleichheitLaender

open AustrianLawLean.Grundlagen

/-- **Frage (Kärnten):** Ich wohne in Kärnten und habe nach Abzug aller Einkünfte einen Anspruch von 4 Euro im Monat auf Hilfe
zum Lebensunterhalt. Bekomme ich diese Leistung?
    **Antwort:** Nein. Ein Anspruch auf Leistungen nach § 8 besteht erst ab einem errechneten Betrag von fünf Euro im Monat
    (§ 7 Abs 9 K-ChG). -/
theorem frage_kchg_mindestbetrag :
    AustrianLawLean.KtnChancG.mindestbetrag ⟨2025, 6, 1⟩ 400 = some .nein := by
  decide

/-- **Frage (Kärnten):** Ich ziehe am 10. Mai 2027 aus Kärnten nach Tirol und arbeite auf einem Einzelarbeitsplatz. Tirol zahlt erst ab
1. Dezember 2027. Bekomme ich bis dahin noch Hilfe in Kärnten?
    **Antwort:** Ja, bis einschließlich 9. November 2027. Die Leistung läuft höchstens sechs Monate weiter, wenn das andere Land
    erst danach leistet und Gegenseitigkeit besteht (§ 5 Abs 9 und 13 K-ChG). -/
theorem frage_kchg_verlegung :
    LandesChancengleichheit.wegzug ⟨2023, 5, 1⟩ ⟨2027, 5, 10⟩
      ⟨⟨2027, 5, 10⟩, some ⟨2027, 12, 1⟩, true, .nein, .ja⟩ =
    some (.bisTag ⟨2027, 11, 9⟩) := by
  decide

end AustrianLawLean.Fragen.ChancengleichheitLaender
