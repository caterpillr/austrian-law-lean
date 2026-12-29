import AustrianLawLean.KtnChancG.Leistungen
import AustrianLawLean.VbgChancG.Integrationshilfe
import AustrianLawLean.Grundlagen.LandesChancengleichheit

/-!
# Fragen: Chancengleichheit für Menschen mit Behinderung in Kärnten und Vorarlberg

Beispielfragen an `KtnChancG.Leistungen` und `VbgChancG.Integrationshilfe`. Die Antworten gelten im Modell (Fassung am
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

/-- **Frage (Kärnten):** Das Land will meine Hilfe um die Hälfte kürzen, weil ich nicht sparsam mit meinem Geld umgehe. Darf es das
ohne Vorwarnung tun?
    **Antwort:** Nein. Vor der Kürzung braucht es eine schriftliche Ermahnung (§ 6a Abs 3 K-ChG). Mit Ermahnung ist eine Kürzung
    um höchstens die Hälfte zulässig (§ 6a Abs 1 lit b, Abs 4). -/
theorem frage_kchg_kuerzung :
    AustrianLawLean.KtnChancG.kuerzungZulaessig .nichtSparsam 50000 25000 false .offen = some .nein ∧
    AustrianLawLean.KtnChancG.kuerzungZulaessig .nichtSparsam 50000 25000 true .offen = some .ja := by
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

/-- **Frage (Vorarlberg):** Ich ziehe am 10. Mai 2027 aus Tirol nach Vorarlberg und arbeite nicht auf einem Einzelarbeitsplatz. Ab wann
bekomme ich Integrationshilfe in Vorarlberg?
    **Antwort:** Nein, nicht sofort: erst ab 1. Juni 2027, also nach dem Ablauf des Monats der Verlegung (§ 6 Abs 5 Chancengesetz,
    bei Gegenseitigkeit nach § 6 Abs 6). -/
theorem frage_vchg_zuzug :
    LandesChancengleichheit.zuzugBeginn false ⟨2027, 5, 10⟩ = ⟨2027, 6, 1⟩ := by
  decide

end AustrianLawLean.Fragen.ChancengleichheitLaender
