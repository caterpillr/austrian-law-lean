import AustrianLawLean.KtnChancG.Leistungen
import AustrianLawLean.KtnChancG.Verlegung

/-!
# Fragen: Chancengleichheit für Menschen mit Behinderung in Kärnten

Beispielfragen an `KtnChancG.Leistungen` und `KtnChancG.Verlegung`. Die Antworten gelten im Modell (Fassung am
29. Dezember 2026; Beträge in Cent). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ChancengleichheitLaender

open AustrianLawLean.Grundlagen

/-- **Frage:** Sie wohnen in Kärnten und haben nach Abzug aller Einkünfte einen Anspruch von 4 Euro im Monat auf Hilfe
zum Lebensunterhalt. Bekommen Sie diese Leistung?
    **Antwort:** Nein. Ein Anspruch auf Leistungen nach § 8 besteht erst ab einem errechneten Betrag von fünf Euro im Monat
    (§ 7 Abs 9 K-ChG). -/
theorem frage_kchg_mindestbetrag :
    AustrianLawLean.KtnChancG.mindestbetrag ⟨2025, 6, 1⟩ 400 = some .nein := by
  decide

/-- **Frage:** Sie arbeiten in Kärnten auf einem Einzelarbeitsplatz in geschützter Arbeit und ziehen am 10. Mai 2027 nach Tirol; der
Umzug ist nicht durch die Leistung bedingt, Gegenseitigkeit besteht. Tirol zahlt erst ab 1. Dezember 2027. Wie lange zahlt
Kärnten noch?
    **Antwort:** Nur bis einschließlich 10. November 2027: höchstens weitere sechs Monate (§ 5 Abs 9 und 13 K-ChG; Zählung als
    Lesart). Danach gibt es bis Ende November nach diesem Gesetz nichts aus Kärnten; klären Sie mit Tirol, ab wann dort gezahlt wird. -/
theorem frage_kchg_verlegung :
    AustrianLawLean.KtnChancG.Verlegung.wegzug ⟨2027, 5, 10⟩
      ⟨⟨2027, 5, 10⟩, some ⟨2027, 12, 1⟩, true, .nein, .ja⟩ =
    some (.bisTag ⟨2027, 11, 10⟩) := by
  decide

end AustrianLawLean.Fragen.ChancengleichheitLaender
