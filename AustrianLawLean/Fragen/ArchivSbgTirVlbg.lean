import AustrianLawLean.SbgArchivG.Schutzfrist
import AustrianLawLean.TirArchivG.Schutzfrist
import AustrianLawLean.VlbgArchivG.Schutzfrist

/-!
# Fragen: Archivgesetze Salzburg, Tirol und Vorarlberg

Fragen zu den Schutzfristen und zum Zugang, Fassung am 1. Jänner 2027. Die Schutzfrist allein gibt noch keinen Zugang. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ArchivSbgTirVlbg

open AustrianLawLean.Grundlagen

/-- **Frage (Tirol):** Akten im Landesarchiv wurden am 1. Januar 2026 zuletzt inhaltlich bearbeitet. Sie enthalten keine besonders
    geschützten personenbezogenen Daten und waren vor der Übergabe nicht öffentlich. Ist die Schutzfrist am 2. Januar 2046 abgelaufen?
    **Antwort:** Ja, die Schutzfrist von 20 Jahren ist dann abgelaufen (§ 9 Abs 1 und 2 Tiroler Archivgesetz). Am 1. Januar 2046 selbst ist
    das offen. Ob Sie dann einsehen dürfen, ist eine eigene Frage: Das Recht auf Zugang besteht nicht, solange die Akten aus schutzwürdigem
    Interesse geheim bleiben müssen, wenn die Vorbereitung unverhältnismäßigen Aufwand verursacht (abgewogen gegen Ihr Interesse) oder wenn
    der Erhalt der Akten dagegen spricht (§ 10 Abs 3). -/
theorem frage_archiv_tir_akte :
    TirArchivG.lage TirArchivG.beispielAkte ⟨2046, 1, 1⟩ = .offen ∧
    TirArchivG.lage TirArchivG.beispielAkte ⟨2046, 1, 2⟩ = .abgelaufen := by
  decide

/-- **Frage (Salzburg):** Unterlagen über eine Person (geboren 1950, gestorben am 10. Mai 2010) enthalten besonders geschützte
    personenbezogene Daten, etwa zur Gesundheit. Sie wurden am 1. Januar 2026 zuletzt bearbeitet, waren nicht öffentlich, und die Person hat
    nicht zugestimmt. Ist die Schutzfrist schon abgelaufen?
    **Antwort:** Nein, sie läuft noch 20 Jahre ab der letzten Bearbeitung, also bis 2046, obwohl die Person schon gestorben ist
    (§ 4 Abs 3 Salzburger Archivgesetz). Vorher gilt für den Zugang das Informationsfreiheitsgesetz (§ 5 Abs 1). Auch nach Ablauf ist die
    Benutzung einzuschränken oder zu versagen, etwa wenn die Unterlagen gefährdet würden, ein Geheimhaltungsgrund offenkundig entgegensteht
    oder der Aufwand nicht vertretbar ist; darüber entscheidet die Behörde auf Ihren Antrag mit Bescheid (§ 5 Abs 4). -/
theorem frage_archiv_sbg_person :
    SbgArchivG.lage SbgArchivG.beispielBesonders ⟨2026, 1, 1⟩ = .laeuft ⟨2046, 1, 1⟩ := by
  decide

/-- **Frage (Vorarlberg):** Akten eines Mitglieds der Landesregierung, das am 1. Juni 2010 ausgeschieden ist, wurden nach dem 4. September
    2025 an das Landesarchiv übergeben. Haben Sie am 1. Januar 2026 ein Recht auf Zugang?
    **Antwort:** Ja, aber nur, soweit keine Geheimhaltungsgründe nach Art 22a Abs 2 des Bundes-Verfassungsgesetzes entgegenstehen. Die
    weitergehende Regel gilt erst, wenn das Ausscheiden 20 Jahre zurückliegt, hier ab 1. Juni 2030 (§ 10 Abs 2 Vorarlberger Archivgesetz).
    Für Akten, die vor dem 5. September 2025 übergeben wurden, gilt die alte Fassung (§ 15 Abs 2); dann ist die Antwort offen. -/
theorem frage_archiv_vlbg_funktion :
    VlbgArchivG.zugriffFunktionaer ⟨2010, 6, 1⟩ ⟨2026, 1, 1⟩ false = .nurOhneGeheimhaltung := by
  decide

end AustrianLawLean.Fragen.ArchivSbgTirVlbg
