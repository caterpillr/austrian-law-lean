import AustrianLawLean.MusThG.Verschwiegenheit

/-!
# Fragen: Verschwiegenheit in der Musiktherapie

Beispielfragen zu § 32 Musiktherapiegesetz, Fassung seit 1. Jänner 2025. Keine Auskunft über den Einzelfall. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.MusiktherapieVerschwiegenheit

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.MusThG.Verschwiegenheit

/-- **Frage:** Darf meine Musiktherapeutin in Österreich vor Gericht aussagen, wenn meine Mutter sie von der Verschwiegenheit entbindet?
    **Antwort:** Nein, diese Entbindung reicht nicht. Nur Sie selbst können entbinden, und nur, wenn Sie entscheidungsfähig sind
    (§ 32 Abs 2 MusThG). Wollen Sie, dass sie aussagt, erklären Sie das selbst. -/
theorem frage_musiktherapie_entbindung_durch_mutter : entbindungWirksam false ja = nein := by decide

/-- **Frage:** Ich habe meiner Musiktherapeutin in Österreich von einer Vergewaltigung erzählt. Muss sie anzeigen, obwohl ich das
    ausdrücklich nicht will?
    **Antwort:** Nein, wenn Sie entscheidungsfähig sind und keine unmittelbare Gefahr für Sie oder eine andere Person besteht. Besteht
    diese Gefahr, hilft Ihr Widerspruch nicht (§ 32 Abs 5 Z 1 MusThG). Andere Ausnahmen können trotzdem greifen, etwa wenn die
    Anzeige die Therapie beeinträchtigen würde (Z 2). -/
theorem frage_musiktherapie_anzeige_gegen_willen :
    anzeigepflicht ⟨2027, 1, 1⟩ musterVerdacht { keineAusnahme with widersprichtWillen := ja } = nein ∧
    anzeigepflicht ⟨2027, 1, 1⟩ musterVerdacht { keineAusnahme with widersprichtWillen := ja, unmittelbareGefahr := ja } = ja := by
  decide

/-- **Frage:** Muss eine Musiktherapeutin in Österreich anzeigen, wenn sie den begründeten Verdacht hat, dass ein Kind zu Hause
    misshandelt wird?
    **Antwort:** Ja, grundsätzlich. Richtet sich der Verdacht gegen Angehörige, kann die Anzeige unterbleiben, wenn das Wohl des Kindes das
    erfordert und die Kinder- und Jugendhilfe informiert wird, nötigenfalls samt Kinderschutzeinrichtung (§ 32 Abs 4 Z 2 und Abs 6
    MusThG). -/
theorem frage_musiktherapie_anzeige_kind :
    anzeigepflicht ⟨2027, 1, 1⟩ musterKind keineAusnahme = ja ∧ anzeigepflicht ⟨2027, 1, 1⟩ musterKind kindAngehoeriger = nein := by
  decide

end AustrianLawLean.Fragen.MusiktherapieVerschwiegenheit
