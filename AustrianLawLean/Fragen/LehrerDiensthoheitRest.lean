import AustrianLawLean.OoeLDHG.Kommissionen
import AustrianLawLean.StmkLDHG.Kommissionen
import AustrianLawLean.TirLDHG.Kommissionen
import AustrianLawLean.LehrerDiensthoheit.Sperren
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fragen: Diensthoheit über Landeslehrpersonen in Oberösterreich, der Steiermark und Tirol

Beispielfragen an die Module `OoeLDHG` (Oö. Lehrpersonen-Diensthoheitsgesetz), `StmkLDHG` (Steiermärkisches Landeslehrer-Diensthoheitsgesetz 1966),
`TirLDHG` (Tiroler Lehrer-Diensthoheitsgesetz 2014) und `LehrerDiensthoheit.Sperren` (die beiden gemeinsamen Regeln). Die Antworten gelten im
Modell; Geltungsbeginn und Lesarten stehen in den Dateiköpfen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LehrerDiensthoheitRest

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-! ## Oberösterreich -/

/-- **Frage:** Ich bin Schulleiterin einer allgemeinbildenden Pflichtschule in Oberösterreich. Ich falle drei Monate aus. Darf die Schulkonferenz
    für diese ganze Zeit eine andere Lehrperson mit meiner Vertretung betrauen? **Antwort:** Nein, nicht für die ganzen drei Monate. Die Abweichung
    gilt längstens zwei Monate; ab dem Tag nach dem Tag, der zwei Monate nach dem Beginn liegt, ist sie nicht mehr zulässig (§ 7a Abs 1 Oö. LPDHG). -/
theorem frage_ooe_vertretung_drei_monate :
    OoeLDHG.abweichungZulaessigWertung ⟨2026, 3, 1⟩ ⟨2026, 5, 2⟩ true = .nein := by decide

/-- **Frage:** Ich bin Lehrerin in Oberösterreich, aber noch nicht definitiv angestellt. Kann ich Lehrervertreterin in der Disziplinar- und
    Leistungsfeststellungskommission werden? **Antwort:** Nein. Lehrervertreter können nur definitive, disziplinär unbescholtene Landeslehrpersonen
    des Dienststandes sein (§ 10 Abs 8 Oö. LPDHG). -/
theorem frage_ooe_nicht_definitiv :
    OoeLDHG.waehlbarWertung false true true = .nein := by decide

/-! ## Steiermark -/

/-- **Frage:** Ich bin Mitglied einer steirischen Leistungsfeststellungskommission. Bei der Abstimmung stehen zwei Ja-Stimmen und zwei Nein-Stimmen.
    Kann die Kommission trotzdem beschließen? **Antwort:** Ja. Bei Gleichstand entscheidet die Stimme des Vorsitzenden, und sie zählt in den
    Stimmen mit; ist sie Ja, ist beschlossen (§ 14 Abs 3 Stmk. LDHG 1966). -/
theorem frage_stmk_gleichstand_vorsitz :
    StmkLDHG.lfBeschluss 2 2 true = .ja := by decide

/-- **Frage:** Eine steirische Disziplinarkommission will einen Lehrer entlassen. Drei Mitglieder stimmen dafür, eines dagegen. Ist die Entlassung
    beschlossen? **Antwort:** Nein. Die Disziplinarstrafe der Entlassung darf nur einstimmig verhängt werden; eine Gegenstimme genügt, damit sie
    nicht verhängt werden darf (§ 22 Abs 3 Stmk. LDHG 1966). -/
theorem frage_stmk_entlassung_einstimmig :
    LehrerDiensthoheit.Sperren.einstimmigEntlassung 1 = .nein := by decide

/-! ## Tirol -/

/-- **Frage:** Ich wurde in Tirol am 15. Jänner 2025 mit einer Disziplinarstrafe belegt. Kann ich am 15. Jänner 2026 in die Leistungsfeststellungs-
    kommission bestellt werden? **Antwort:** Nein. Wer innerhalb der letzten drei Jahre eine Disziplinarstrafe bekommen hat, darf nicht Mitglied
    dieser Kommission sein (§ 13 Abs 1 Tiroler LDHG 2014). -/
theorem frage_tir_strafsperre :
    TirLDHG.strafSperreTir ⟨2025, 1, 15⟩ ⟨2026, 1, 15⟩ = .nein := by decide

/-- **Frage:** Ein Senat der Disziplinarkommission in Tirol sitzt heute, und ein Mitglied fehlt, ohne per Video zugeschaltet zu sein. Kann der Senat
    in dieser Sitzung beschließen? **Antwort:** Nein. Die Senate sind nur bei Anwesenheit aller Mitglieder beschlussfähig (§ 17 Abs 5 Tiroler LDHG
    2014). Ein verhindertes Mitglied wird durch sein Ersatzmitglied vertreten (§ 10 Abs 5), und bei einer Videokonferenz gelten Zugeschaltete als
    anwesend (§ 17 Abs 2 lit a und Abs 4). Bestimmte Beschlüsse kann die Disziplinarkommission in dringenden Fällen auch im Umlaufweg fassen (§ 17
    Abs 3 und 4). -/
theorem frage_tir_beschlussfaehig_alle :
    TirLDHG.beschlussfaehigAlleTir ⟨2026, 7, 1⟩ 2 3 = .nein := by decide

end AustrianLawLean.Fragen.LehrerDiensthoheitRest
