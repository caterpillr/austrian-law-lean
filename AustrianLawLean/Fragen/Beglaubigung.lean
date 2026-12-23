import AustrianLawLean.AussStrG.Beurkundungen

/-!
# Fragen: Unterschrift beim Gericht beglaubigen

Beispielfragen an `AussStrG.Beurkundungen`. Die Antworten gelten im Modell (siehe Dateikopf des Moduls) und für die heute geltende Fassung.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Beglaubigung

open AustrianLawLean.AussStrG.Beurkundungen

/-- **Frage:** Kann ich meine Unterschrift auch beim Gericht statt beim Notar beglaubigen lassen?
    **Antwort:** Ja (§ 188 Abs 1 AußStrG). Du stellst einen Antrag, weist dich mit einem Ausweis nach § 55 Notariatsordnung aus und unterschreibst dort oder erklärst
    ausdrücklich, dass die Unterschrift von dir stammt. Anders als beim Notar musst du dabei nicht erklären, dass du den Inhalt kennst und frei unterschreibst
    (§ 79 Abs 1 Z 2 NO). Bist du selbst Vertragspartei und geht es um das Grundbuch, kommt dein Geburtsdatum in den Vermerk, das du ebenfalls nachweisen musst. Annahme: eine händische Unterschrift auf
    Papier, beglaubigt nach dem 1. Jänner 2010. Praktisch: Nimm die Urkunde und einen Lichtbildausweis zum Gericht mit und frag vorher, wann dort beglaubigt wird. -/
theorem frage_beglaubigung_beim_gericht :
    unterschrift188 ⟨2026, 12, 1⟩ musterLage188 = some .zuBestaetigen ∧
    AustrianLawLean.NO.Beurkundung.beglaubigung .papier ⟨true, false, false, true⟩ = .nichtMoeglich [.erklaerung] ∧
    unterschrift188 ⟨2026, 12, 1⟩ { musterLage188 with geburtstagImVermerk := true } = some (.nichtZuBestaetigen [.geburtsdatum]) := by
  decide

/-- **Frage:** Ist mein Vertrag gültig, weil die Unterschrift beglaubigt ist?
    **Antwort:** Das sagt die Beglaubigung nicht. Sie bestätigt, dass die Unterschrift echt ist. Dass der Inhalt deinem Willen entspricht, lässt sich daraus nicht ableiten
    (OGH 7 Ob 91/06t), und über die Gültigkeit des Vertrags sagt § 188 AußStrG nichts. Annahme: Es geht um den Beglaubigungsvermerk des Gerichts.
    Praktisch: Lass den Inhalt vor dem Unterschreiben prüfen; die Beglaubigung ersetzt das nicht. -/
theorem frage_beglaubigung_gueltig :
    vermerkBestaetigt .echtheitDerUnterschrift = .besteht ∧ vermerkBestaetigt .willenEntsprochen = .ausgeschlossen ∧
    vermerkBestaetigt .gueltigkeitDerErklaerung = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.Beglaubigung
