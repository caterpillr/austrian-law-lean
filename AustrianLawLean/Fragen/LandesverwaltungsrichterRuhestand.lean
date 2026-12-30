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

/-- **Frage:** Ich bin Landesverwaltungsrichter in Kärnten und am 1. Jänner 1960 geboren: bis wann bleibe ich im Amt?
    **Antwort:** Bis zum 31. Dezember 2025. Der Ruhestand beginnt mit Ablauf des 65. Jahres nach dem Jahr der Geburt
    (§ 21 Abs 5 Kärntner Landesverwaltungsgerichtsgesetz). Der Geburtstag selbst spielt dabei keine Rolle. -/
theorem frage_ktn_ende_neujahr :
    KtnLVwG.Ruhestand.ruhestandEnde ⟨1960, 1, 1⟩ = ⟨2025, 12, 31⟩ := rfl

/-- **Frage:** Verschiebt sich das Ende meines Amtes in Kärnten, wenn ich später im Jahr geboren bin?
    **Antwort:** Nein. Wer am 31. Dezember 1960 oder am 1. Jänner 1960 geboren ist, endet am 31. Dezember 2025
    (§ 21 Abs 5 Kärntner Landesverwaltungsgerichtsgesetz). -/
theorem frage_ktn_kein_geburtstag :
    KtnLVwG.Ruhestand.ruhestandEnde ⟨1960, 1, 1⟩ = ⟨2025, 12, 31⟩ ∧ KtnLVwG.Ruhestand.ruhestandEnde ⟨1960, 12, 31⟩ = ⟨2025, 12, 31⟩ ∧ KtnLVwG.Ruhestand.ruhestandEnde ⟨1960, 6, 15⟩ = ⟨2025, 12, 31⟩ := by
  exact ⟨rfl, rfl, rfl⟩

/-- **Frage:** Ich bin Landesverwaltungsrichterin in Niederösterreich und am 15. Juni 1960 geboren: bis wann bleibe ich im Amt?
    **Antwort:** Bis zum 31. Dezember 2025, soweit nicht Altrecht nach § 38 gilt. Das Amt endet mit Ablauf des Jahres, in dem
    Sie das 65. Lebensjahr vollenden (§ 5 Abs 2 Z 1 NÖ Landesverwaltungsgerichtsgesetz). Die Wirksamkeit kann außerdem eine Amtsenthebung
    voraussetzen (§ 27 Abs 2). -/
theorem frage_noe_ende_juni :
    NOeLVwG.Ruhestand.ruhestandEnde ⟨1960, 6, 15⟩ = some ⟨2025, 12, 31⟩ := by decide

/-- **Frage:** Ich bin in Niederösterreich am 1. Jänner 1960 geboren. Steht das Ende meines Amtes eindeutig fest?
    **Antwort:** Das ist offen. Vollendet man das 65. Lebensjahr am Geburtstag, endet das Amt am 31. Dezember 2025; rechnet
    man bis zum Vortag des Geburtstags, am 31. Dezember 2024. Das Gesetz entscheidet das nicht (§ 5 Abs 2 Z 1 NÖ LVwGG). -/
theorem frage_noe_ende_neujahr_offen :
    NOeLVwG.Ruhestand.ruhestandEnde ⟨1960, 1, 1⟩ = none := by decide

/-- **Frage:** Ich bin Landesverwaltungsrichter in Niederösterreich und wurde wegen eines Vorsatzdelikts aus der Liste
    des § 5 Abs 2 Z 3 rechtskräftig von einem österreichischen Gericht zu einer bedingten Geldstrafe verurteilt. Endet mein Amt?
    **Antwort:** Ja. Eine Verurteilung wegen eines Vorsatzdelikts nach den genannten Paragraphen beendet das Amt, unabhängig
    von der Höhe der Strafe (§ 5 Abs 2 Z 3 NÖ LVwGG). -/
theorem frage_noe_verurteilung_liste :
    NOeLVwG.Ruhestand.endetDurchVerurteilung ⟨true, true, false, false⟩ = .ja := by decide

/-- **Frage:** Ich bin Landesverwaltungsrichter in Niederösterreich und wurde wegen einer vorsätzlichen Tat, die nicht in
    der Liste steht, zu acht Monaten Freiheitsstrafe verurteilt, zur Gänze bedingt. Endet mein Amt deshalb?
    **Antwort:** Nein, nicht nach § 5 Abs 2 Z 4 NÖ Landesverwaltungsgerichtsgesetz. Dafür müsste die Strafe ein Jahr oder ihr
    unbedingter Teil sechs Monate übersteigen. -/
theorem frage_noe_verurteilung_bedingt :
    NOeLVwG.Ruhestand.endetDurchVerurteilung ⟨false, true, false, false⟩ = .nein := by decide

/-- **Frage:** Ich bin Landesverwaltungsrichterin in der Steiermark und am 15. Juni 1961 geboren: bis wann bleibe ich im Amt?
    **Antwort:** Bis zum 30. Juni 2026. Sie treten mit Ablauf des Monats in den Ruhestand, in dem Sie das 65. Lebensjahr
    vollenden (§ 34 Abs 2 Z 6 Steiermärkisches Landesverwaltungsgerichtsgesetz). -/
theorem frage_stmk_ende :
    StmkLVwG.Ruhestand.ruhestandStmk ⟨1961, 6, 15⟩ = some ⟨2026, 6, 30⟩ := by decide

/-- **Frage:** Ich bin in der Steiermark am 1. Juni 1961 geboren. Steht das Monatsende meines Amtes fest?
    **Antwort:** Das ist offen. Vollendet man das 65. Lebensjahr am Geburtstag, endet das Amt am 30. Juni 2026; rechnet
    man bis zum Vortag, am 31. Mai 2026. Das Gesetz sagt nicht, welche Rechnung gilt (§ 34 Abs 2 Z 6 Stmk LVwGG). -/
theorem frage_stmk_ende_offen :
    StmkLVwG.Ruhestand.ruhestandStmk ⟨1961, 6, 1⟩ = none := by decide

/-- **Frage:** Ich bin Landesverwaltungsrichter in Tirol, am 15. März 1958 geboren und hatte keine Altersteilzeit: wann gehe ich in den Ruhestand?
    **Antwort:** Mit Ablauf des 31. März 2023. Das Gesetz nennt den Monat, in dem das 65. Lebensjahr vollendet wird, als
    Ende des Amtes (§ 31 Tiroler Landesverwaltungsgerichtsgesetz). Mit einer vor dem 25. März 2023 gewährten Altersteilzeit zählt
    dagegen der damals erklärte Zeitpunkt (Art II Abs 2 LGBl. Nr. 22/2023). -/
theorem frage_tir_ende :
    TirLVwG.Ruhestand.ruhestandTirol ⟨1958, 3, 15⟩ none = some ⟨2023, 3, 31⟩ := by decide

/-- **Frage:** Ich bin in Tirol am 1. März 1958 geboren und hatte keine Altersteilzeit. Steht das Ende meines Amtes eindeutig fest?
    **Antwort:** Das ist offen. Zählt der Geburtstag, endet das Amt am 31. März 2023. Zählt schon der Vortag, fällt das
    Monatsende in den Februar 2023; damals galt die Monatsregel noch nicht, und das Gesetz sagt nicht, welches Ende dann gilt
    (§ 31 Tiroler LVwGG). -/
theorem frage_tir_ende_offen :
    TirLVwG.Ruhestand.ruhestandTirol ⟨1958, 3, 1⟩ none = none := by decide

end AustrianLawLean.Fragen.LandesverwaltungsrichterRuhestand
