import AustrianLawLean.KBQAG.Anerkennung
import AustrianLawLean.KBQAG.Dienstleistung
import AustrianLawLean.OoeBQAG.Anerkennung
import AustrianLawLean.OoeBQAG.Dienstleistung

/-!
# Fragen: Anerkennung von Berufsqualifikationen in Kärnten und Oberösterreich

Beispielfragen an die Module `KBQAG.Anerkennung`, `KBQAG.Dienstleistung`, `OoeBQAG.Anerkennung` und `OoeBQAG.Dienstleistung`.
Die Antworten gelten für die Fassungen am 31. Dezember 2026 (Geltungsbeginn je Gesetz im Kopf der Module).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BerufsanerkennungVoraussetzungenKrntOoe

open AustrianLawLean.Grundlagen
open AustrianLawLean.Berufsanerkennung

/-- **Frage:** Sie haben in Kärnten die Anerkennung Ihres Befähigungsnachweises beantragt, das Landesrecht
    verlangt aber ein Studium von drei bis vier Jahren. Können Sie wählen, ob Sie einen Anpassungslehrgang oder eine Prüfung machen?
    **Antwort:** Nein, bei wesentlichen Unterschieden, die nicht durch Berufspraxis oder lebenslanges Lernen ausgeglichen sind,
    schreibt die Behörde beides vor, den Lehrgang und die Eignungsprüfung (§ 7
    Abs 2a des Kärntner Berufsqualifikationen-Anerkennungsgesetzes). -/
theorem frage_krnt_beides :
    KBQAG.ausgleich ⟨2026, 3, 1⟩ (KBQAG.musterAntrag .a .d) = some .beidesZwingend := by
  decide +kernel

/-- **Frage:** Sie wollen in Kärnten mit einem Befähigungsnachweis in einem Beruf arbeiten, für den das Land ein außeruniversitäres
    Diplom verlangt. Können Sie das mit einer Prüfung erreichen?
    **Antwort:** Das ist offen. Ein Absatz sagt, dass die Behörde die Ausübung nicht genehmigen darf, ein anderer sieht dafür eine
    Eignungsprüfung vor (§ 6 Abs 4 und § 7 Abs 2 lit d des Kärntner Berufsqualifikationen-Anerkennungsgesetzes). -/
theorem frage_krnt_lit_c :
    KBQAG.ausgleich ⟨2026, 3, 1⟩ (KBQAG.musterAntrag .a .c) = some .offen := by
  decide +kernel

/-- **Frage:** Sie haben für Kärnten keine Ausbildung nachzuweisen, aber drei Jahre ununterbrochen selbständig in
    einem anderen EU-Staat gearbeitet, bis heute. Reicht das für einen Beruf, bei dem die Berufserfahrung zählt?
    **Antwort:** Ja. Drei Jahre als selbständige Person oder Betriebsleitung genügen, wenn sie nicht mehr als zehn Jahre zurückliegen
    (§ 10 Abs 1 lit a und Abs 3 des Kärntner Berufsqualifikationen-Anerkennungsgesetzes). Vorausgesetzt ist, dass Ihr Beruf zu den
    Tätigkeiten gehört, für die das Gesetz diese Anerkennung vorsieht (Anhang IV Verzeichnis III der EU-Richtlinie). -/
theorem frage_krnt_erfahrung :
    KBQAG.erfahrungAnerkannt ⟨2026, 3, 1⟩ true ⟨⟨36, .ja⟩, ⟨0, .nein⟩, .nein, .ja⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Sie haben in Kärnten eine Dienstleistung in einem Beruf angezeigt, der die öffentliche Gesundheit oder Sicherheit
    berührt, und alle Unterlagen am 1. März 2026 vorgelegt. Die Behörde
    schweigt. Dürfen Sie am 2. April 2026 anfangen?
    **Antwort:** Ja, wenn keine besonderen Schwierigkeiten mitgeteilt wurden: Entscheidet die Behörde nicht innerhalb eines Monats,
    dürfen Sie die Dienstleistung erbringen (§ 17 Abs 1 lit a des Kärntner Berufsqualifikationen-Anerkennungsgesetzes).
    Vorausgesetzt ist, dass Sie im anderen Staat dazu berechtigt sind oder den dort nicht geregelten Beruf in den letzten zehn
    Jahren mindestens ein Jahr ausgeübt haben (§ 14 Abs 1). -/
theorem frage_krnt_schweigen :
    KBQAG.dienstleistungNachAnzeige ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 4, 2⟩ true .ja .nein .keineEntscheidung = some .ja := by
  decide +kernel

/-- **Frage:** Sie wollen in Oberösterreich in einem Beruf arbeiten, für den ein mindestens vierjähriges Studium verlangt wird, haben aber
    nur einen einfachen Befähigungsnachweis. Kann eine Prüfung das ausgleichen?
    **Antwort:** Nein, die Behörde muss die Ausübung verweigern (§ 6 Abs 4 des Oö. Berufsqualifikationen-Anerkennungsgesetzes). -/
theorem frage_ooe_verweigerung :
    OoeBQAG.ausgleich ⟨2026, 3, 1⟩ (OoeBQAG.musterAntrag .a .e) = some .verweigerung := by
  decide +kernel

/-- **Frage:** Sie haben in Oberösterreich die Anerkennung beantragt, es gibt wesentliche Unterschiede in den Fächern und keine
    Sonderregel. Dürfen Sie selbst zwischen Lehrgang und Prüfung wählen?
    **Antwort:** Ja, wenn die Behörde eine Ausgleichsmaßnahme vorschreibt, wählen Sie die Art (§ 7 Abs 3 des Oö.
    Berufsqualifikationen-Anerkennungsgesetzes). Bei manchen Kombinationen der Ausbildungsniveaus bestimmt stattdessen die Behörde die
    Art oder kann beides verlangen (§ 7 Abs 4 und 5). -/
theorem frage_ooe_wahl :
    OoeBQAG.ausgleich ⟨2026, 3, 1⟩ (OoeBQAG.musterAntrag .c .d) = some .antragstellerWaehlt := by
  decide +kernel

/-- **Frage:** Sie haben in Oberösterreich eine Bescheinigung Ihres Herkunftsstaats über Ihre Zuverlässigkeit vom 1. März 2026. Können Sie sie noch am 2. Juni
    2026 vorlegen?
    **Antwort:** Nein, sie darf bei der Vorlage nicht älter als drei Monate sein (§ 10 Abs 6 des Oö.
    Berufsqualifikationen-Anerkennungsgesetzes); das gilt für die Nachweise über Zuverlässigkeit, Gesundheit, Finanzen und
    Versicherung. -/
theorem frage_ooe_bescheinigung :
    OoeBQAG.bescheinigungAlterGewahrt ⟨2026, 3, 1⟩ ⟨2026, 6, 2⟩ = some false := by
  decide +kernel

end AustrianLawLean.Fragen.BerufsanerkennungVoraussetzungenKrntOoe
