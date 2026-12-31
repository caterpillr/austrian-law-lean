import AustrianLawLean.KrntWegfreiheitG.Wegfreiheit

/-!
# Meldepflicht vor der Sperre eines Weges für die Treibjagd (§ 2 Abs 2 Wegfreiheit im Berglande, Kärnten)

Die Zeile der Seite „Meldepflichten“.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Meldepflichten: Kärnten, Sperre für die Treibjagd drei Wochen vorher anzeigen (§ 2 Abs 2) | `krnt_treibjagdsperre_drei_wochen`

namespace AustrianLawLean.Meldepflichten.KrntWegfreiheitG

/-- Wenigstens drei Wochen vor der Sperre: am 21. Tag davor rechtzeitig, am Tag danach nicht. -/
theorem krnt_treibjagdsperre_drei_wochen :
    AustrianLawLean.KrntWegfreiheitG.Wegfreiheit.anzeigeRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 9, 14⟩ =
      AustrianLawLean.Grundlagen.Wertung.Wertung.ja ∧
    AustrianLawLean.KrntWegfreiheitG.Wegfreiheit.anzeigeRechtzeitig ⟨2026, 10, 5⟩ ⟨2026, 9, 15⟩ =
      AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by decide +kernel

end AustrianLawLean.Meldepflichten.KrntWegfreiheitG
