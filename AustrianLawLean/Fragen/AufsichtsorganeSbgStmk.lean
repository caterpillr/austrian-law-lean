import AustrianLawLean.SbgWacheorganeG.Wacheorgane
import AustrianLawLean.SbgBergNaturwachtV.Bestellung
import AustrianLawLean.StmkGewaesserAufsichtG.Bestellung

/-!
# Fragen: Aufsichtsorgane in Salzburg und der Steiermark

Beispielfragen zur Bestellung, zur Vertrauenswürdigkeit und zur Enthebung von Wacheorganen in Salzburg und der Steiermark.
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AufsichtsorganeSbgStmk

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Sie sind in Salzburg wegen einer vorsätzlichen Tat rechtskräftig verurteilt worden, für die bis zu zwölf Monate
    Freiheitsstrafe drohen. Die Tat wird nicht nur auf
    Verlangen des Verletzten verfolgt, und die Strafe ist nicht getilgt. Können Sie Wacheorgan werden (Salzburger Landes-Wacheorganegesetz § 2 Abs 2)?
    **Antwort:** Nein. Die Vertrauenswürdigkeit ist dann nicht gegeben, solange die Strafe nicht getilgt ist. -/
theorem fr_aufs_frage_sbg_verurteilung :
    AustrianLawLean.SbgWacheorganeG.voraussetzungen ⟨2026, 12, 31⟩
      { eigenberechtigt := true, staatsbuerger := true, ausnahmeAbs4 := false,
        verurteilungen := [{ rechtskraeftig := true, vorsaetzlich := true, hoechstStrafeMonate := 12,
                             nurAufVerlangen := false, getilgt := false }] } = nein := by decide

/-- **Frage:** Sie sind Wacheorgan in Salzburg, und eine Voraussetzung für Ihre Bestellung fällt weg. Muss die Behörde Sie Ihres
    Amtes entheben (Salzburger Landes-Wacheorganegesetz § 8 Abs 2)?
    **Antwort:** Ja, wenn eine Voraussetzung weggefallen ist, muss sie das tun. -/
theorem fr_aufs_frage_sbg_enthebung_wegfall :
    AustrianLawLean.SbgWacheorganeG.enthebungPflicht ⟨2026, 12, 31⟩ true offen = ja := by decide

/-- **Frage:** Sie sind Naturschutzwacheorgan in Salzburg und haben zwei Schulungen unentschuldigt nicht besucht. Kann man Sie deshalb
    aus der Berg- und Naturwacht entheben (Salzburger Berg- und Naturwachtverordnung § 23 Abs 2)?
    **Antwort:** Ja. Wer Schulungen wiederholt unentschuldigt versäumt, muss enthoben werden; zwei Versäumnisse verstehen wir
    als wiederholt. Bei einem einzigen Versäumnis ist das offen. -/
theorem fr_aufs_frage_sbg_schulungen :
    AustrianLawLean.SbgBergNaturwachtV.enthebungPflicht ⟨2026, 12, 31⟩ false 2 offen = ja := by decide

/-- **Frage:** Sie möchten in Salzburg Naturschutzwacheorgan werden, sind aber keine österreichische Staatsbürgerin und haben keine
    Ausnahme nach dem Landes-Wacheorganegesetz. Ist das ein Hindernis (Salzburger Berg- und Naturwachtverordnung § 3 Abs 1 lit a)?
    **Antwort:** Ja, dann sind die Voraussetzungen nicht erfüllt. -/
theorem fr_aufs_frage_sbg_staatsbuergerschaft :
    AustrianLawLean.SbgBergNaturwachtV.voraussetzungen ⟨2026, 12, 31⟩
      { eigenberechtigt := true, staatsbuergerOderAusnahme := false, verurteilungen := [] } = nein := by decide

/-- **Frage:** Sie sind in der Steiermark wegen eines Verbrechens rechtskräftig verurteilt worden, die Strafe ist nicht getilgt.
    Können Sie Gewässeraufsichtsorgan werden (Steiermark, Gewässeraufsichtsorgane § 2 Abs 2 lit a)?
    **Antwort:** Nein. Wer wegen eines Verbrechens verurteilt wurde und die Strafe nicht getilgt ist, gilt nicht als vertrauenswürdig. -/
theorem fr_aufs_frage_stmk_verbrechen :
    AustrianLawLean.StmkGewaesserAufsichtG.voraussetzungen ⟨2026, 12, 31⟩
      { staatsbuerger := true, volljaehrig := true, dienstverhaeltnis := true, antragsberechtigt := true,
        baudienstPruefung := false,
        verurteilungen := [{ rechtskraeftig := true, verbrechen := true, artNachLitB := false,
                             freiheitsstrafeMonate := 0, geldstrafeEntsprechend := false, getilgt := false }],
        uebertretungen := [] } = nein := by decide

/-- **Frage:** Sie sind Gewässeraufsichtsorgan in der Steiermark und scheiden aus Ihrem Dienstverhältnis aus. Verlieren Sie dadurch
    die Bestellung (Gewässeraufsichtsorgane § 7 Abs 1 lit b)?
    **Antwort:** Ja, mit dem Ausscheiden aus dem Dienstverhältnis geht die Bestellung verloren. -/
theorem fr_aufs_frage_stmk_ausscheiden :
    AustrianLawLean.StmkGewaesserAufsichtG.verlust ⟨2026, 12, 31⟩ false true false false = ja := by decide

end AustrianLawLean.Fragen.AufsichtsorganeSbgStmk
