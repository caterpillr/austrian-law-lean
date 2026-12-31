import AustrianLawLean.KtnLVwG.Ruhestand
import AustrianLawLean.NOeLVwG.Ruhestand
import AustrianLawLean.StmkLVwG.Ruhestand
import AustrianLawLean.TirLVwG.Ruhestand

/-!
# Fragen: Ende des Amtes der Landesverwaltungsrichter durch Altersgrenze und Verurteilung

Beispielfragen an die Module `KtnLVwG.Ruhestand`, `NOeLVwG.Ruhestand`, `StmkLVwG.Ruhestand` und `TirLVwG.Ruhestand`.
Die Antworten gelten für die Fassungen, die im Kopf der Module genannt sind (Stand 30. Dezember 2026). Wo ein Gesetz
zwei Lesarten zulässt, sagt die Antwort „Das ist offen“.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesverwaltungsrichterRuhestand

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie sind Landesverwaltungsrichter in Kärnten und am 1. Jänner 1960 geboren. Bis wann bleiben Sie im Amt?
    **Antwort:** Bis zum 31. Dezember 2025, denn der Ruhestand beginnt mit Ablauf des 65. Jahres nach dem Geburtsjahr (§ 21 Abs 5
    Kärntner Landesverwaltungsgerichtsgesetz). Der Geburtstag spielt keine Rolle. -/
theorem frage_ktn_ende_neujahr :
    KtnLVwG.Ruhestand.ruhestandEnde ⟨1960, 1, 1⟩ = ⟨2025, 12, 31⟩ := rfl

/-- **Frage:** Sie sind Landesverwaltungsrichterin in Niederösterreich und am 15. Juni 1960 geboren. Bis wann bleiben Sie im Amt?
    **Antwort:** Bis zum 31. Dezember 2025, dem Ende des Jahres, in dem Sie 65 werden (§ 5 Abs 2 Z 1 NÖ
    Landesverwaltungsgerichtsgesetz). Anderes gilt, wenn für Sie noch altes Pensionsrecht zählt (§ 38). Die Pensionierung kann
    außerdem erst mit der Amtsenthebung wirksam werden (§ 27 Abs 2). -/
theorem frage_noe_ende_juni :
    NOeLVwG.Ruhestand.ruhestandEnde ⟨1960, 6, 15⟩ = some ⟨2025, 12, 31⟩ := by decide

/-- **Frage:** Sie sind in Niederösterreich Landesverwaltungsrichter und am 1. Jänner 1960 geboren. Steht das Ende Ihres Amtes fest?
    **Antwort:** Das ist offen. Vollendet man das 65. Lebensjahr am Geburtstag, endet das Amt am 31. Dezember 2025; rechnet
    man bis zum Vortag des Geburtstags, am 31. Dezember 2024. Das Gesetz entscheidet das nicht (§ 5 Abs 2 Z 1 NÖ LVwGG). -/
theorem frage_noe_ende_neujahr_offen :
    NOeLVwG.Ruhestand.ruhestandEnde ⟨1960, 1, 1⟩ = none := by decide

/-- **Frage:** Sie sind Landesverwaltungsrichter in Niederösterreich und wurden rechtskräftig wegen einer vorsätzlichen Tat
    außerhalb der in Z 3 genannten Delikte zu acht Monaten Freiheitsstrafe verurteilt, zur Gänze bedingt. Endet Ihr Amt deshalb?
    **Antwort:** Nein, dieser Grund greift nicht. Dafür müsste die Strafe ein Jahr oder ihr unbedingter Teil sechs Monate
    übersteigen (§ 5 Abs 2 Z 4 NÖ Landesverwaltungsgerichtsgesetz). Ein Disziplinarerkenntnis oder andere Gründe bleiben möglich. -/
theorem frage_noe_verurteilung_bedingt :
    NOeLVwG.Ruhestand.endetDurchVerurteilung ⟨false, true, false, false⟩ = .nein := by decide

/-- **Frage:** Sie sind Landesverwaltungsrichterin in der Steiermark und am 15. Juni 1961 geboren. Bis wann bleiben Sie im Amt?
    **Antwort:** Bis zum 30. Juni 2026. Sie treten mit Ablauf des Monats in den Ruhestand, in dem Sie 65 werden (§ 34 Abs 2 Z 6
    Steiermärkisches Landesverwaltungsgerichtsgesetz). Wer am Monatsersten geboren ist, sollte das Ende klären lassen, weil es
    dann offen ist. -/
theorem frage_stmk_ende :
    StmkLVwG.Ruhestand.ruhestandStmk ⟨1961, 6, 15⟩ = some ⟨2026, 6, 30⟩ := by decide

/-- **Frage:** Sie sind Landesverwaltungsrichter in Tirol, am 15. März 1958 geboren und hatten keine Altersteilzeit. Wann gehen
    Sie in den Ruhestand?
    **Antwort:** Mit Ablauf des 31. März 2023. Das Gesetz nennt den Monat, in dem das 65. Lebensjahr vollendet wird, als
    Ende des Amtes (§ 31 Tiroler Landesverwaltungsgerichtsgesetz). Mit einer vor dem 25. März 2023 gewährten Altersteilzeit zählt
    dagegen der damals erklärte Zeitpunkt (Art II Abs 2 LGBl. Nr. 22/2023). -/
theorem frage_tir_ende :
    TirLVwG.Ruhestand.ruhestandTirol ⟨1958, 3, 15⟩ none = some ⟨2023, 3, 31⟩ := by decide

/-- **Frage:** Sie sind in Tirol Landesverwaltungsrichter, am 1. März 1958 geboren und hatten keine Altersteilzeit. Steht das Ende
    Ihres Amtes fest?
    **Antwort:** Das ist offen. Zählt der Geburtstag, endet das Amt am 31. März 2023. Zählt schon der Vortag, fällt das
    Monatsende in den Februar 2023; damals galt die Monatsregel noch nicht, und das Gesetz sagt nicht, welches Ende dann gilt
    (§ 31 Tiroler LVwGG). -/
theorem frage_tir_ende_offen :
    TirLVwG.Ruhestand.ruhestandTirol ⟨1958, 3, 1⟩ none = none := by decide

end AustrianLawLean.Fragen.LandesverwaltungsrichterRuhestand
