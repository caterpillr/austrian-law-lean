import AustrianLawLean.Schutzgebiete.Uebersicht

/-!
# Fragen: Nationalparks und Schutzgebiete

Beispielfragen an `AustrianLawLean.Schutzgebiete.Uebersicht` und `AustrianLawLean.Schutzgebiete.Formen` (Stand 26. 12. 2026).
Die Antworten geben die Regeln der genannten Landesgesetze und Verordnungen wieder. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schutzgebiete

open AustrianLawLean.Grundlagen AustrianLawLean.Nationalparks AustrianLawLean.Schutzgebiete
open AustrianLawLean.Schutzgebiete.Uebersicht

/-- **Frage:** Muss mein Hund im Nationalpark Hohe Tauern an die Leine?
    **Antwort:** Kommt darauf an. In Salzburg ja, in Kern- und Außenzone, ausgenommen Jagd-, Hüte-, Such- und Lawinenhunde im Einsatz. In Kärnten darf er nur in der Kernzone nicht frei laufen; für die Außenzone haben wir keine eigene Regel gefunden. Das Tiroler Nationalparkgesetz nennt Hunde nicht; in der Kernzone verbietet es erhebliche Beeinträchtigungen. -/
theorem frage_hund_tauern :
    wert .hoheTauernSbg .kern .hund = .leine ∧ wert .hoheTauernSbg .aussen .hund = .leine ∧
    wert .hoheTauernKtn .kern .hund = .nichtFreilaufend ∧ wert .hoheTauernKtn .aussen .hund = .nichtGenannt ∧
    wert .hoheTauernTir .kern .hund = .erheblich ∧ wert .hoheTauernTir .aussen .hund = .nichtGenannt := by
  decide

/-- **Frage:** Darf ich in einem Naturschutzgebiet in Niederösterreich abseits der Wege gehen?
    **Antwort:** Nein, betreten dürfen Sie nur die Wege und Bereiche, die die Verordnung bezeichnet. Eigentümer, Nutzungsberechtigte und gesetzlich Beauftragte sind ausgenommen. -/
theorem frage_noe_querfeldein :
    noeBetretenVerboten false false = true ∧ noeBetretenVerboten true false = false ∧
    noeBetretenVerboten false true = false := by
  decide

/-- **Frage:** Darf ich im Nationalpark Kalkalpen Schwammerl und Beeren sammeln?
    **Antwort:** In der Bewahrungszone für den Eigenbedarf ja. In der Naturzone nicht. -/
theorem frage_kalkalpen_schwammerl :
    wert .kalkalpen .aussen .pflanzen = .verbotenAusserEigenbedarf ∧ wert .kalkalpen .kern .pflanzen = .verboten := by
  decide

end AustrianLawLean.Fragen.Schutzgebiete
