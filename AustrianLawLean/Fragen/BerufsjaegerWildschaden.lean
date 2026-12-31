import AustrianLawLean.KrntWSFG.Fonds
import AustrianLawLean.StmkLJDisziplinar.Disziplin
import AustrianLawLean.StmkBJPG.Zulassung

/-!
# Fragen: Wildschaden in Kärnten, Disziplin der Steirischen Landesjägerschaft, Berufsjägerprüfung in der Steiermark

Beispielfragen an die Module `KrntWSFG.Fonds`, `StmkLJDisziplinar.Disziplin` und `StmkBJPG.Zulassung`. Die Antworten gelten für die
genannten Daten und Annahmen (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BerufsjaegerWildschaden

open AustrianLawLean.Grundlagen

/-! ## Kärnten: Wildschadensfonds -/

open AustrianLawLean.KrntWSFG in
/-- **Frage:** Ein Wolf hat im Juni 2026 in Kärnten Ihre Schafe gerissen. Sie melden den Schaden dem Kärntner Wildschadensfonds am
    2. Juni 2026. Bekommen Sie eine Unterstützung?
    **Antwort:** Offen. Die Meldung ist schriftlich und der Schaden fällt unter § 1 (Wolf). Ob sie rechtzeitig ist, steht in den
    Richtlinien des Fonds (§ 4 Abs 2 Z 2), die das Gesetz nicht nennt. Ist die Frist eingehalten und sind die Richtlinien erfüllt,
    gibt es höchstens den Schaden abzüglich anderer Zahlungen (§ 4 Abs 2 Z 6). -/
theorem frage_ktn_wolf_meldung :
    unterstuetzung ⟨.wildartNachParagraf1, ⟨2026, 6, 2⟩, .ja, .offen, .nein, .offen, .ja, 50000, 0⟩ = .offen := by
  decide +kernel

open AustrianLawLean.KrntWSFG in
/-- **Frage:** In Kärnten hat ein Fuchs Ihre Hühner gerissen. Zahlt der Kärntner Wildschadensfonds?
    **Antwort:** Nein, nach dem Gesetz. Es erfasst nach § 1 und § 4 Abs 1 nur Schäden durch Bär, Luchs, Wolf, Biber oder Fischotter.
    Eine andere Art kann nur über die Richtlinien nach § 4 Abs 3 einbezogen werden, und das betrifft nur ganzjährig geschonte Arten.
    Ob der Fuchs in Kärnten ganzjährig geschont ist, ist hier nicht geprüft. -/
theorem frage_ktn_fuchs :
    unterstuetzung ⟨.sonstige, ⟨2026, 6, 2⟩, .ja, .ja, .nein, .ja, .ja, 30000, 0⟩ = .keineUnterstuetzung := by
  decide +kernel

/-! ## Steiermark: Disziplinarordnung der Landesjägerschaft -/

open AustrianLawLean.StmkLJDisziplinar in
/-- **Frage:** Sie sind in der Steiermark Mitglied der Steirischen Landesjägerschaft. Ein Verstoß gegen Jagdvorschriften war am 1. März 2020 beendet.
    Die erste Verfolgungshandlung des Disziplinarrates ist am 2. März 2023. Ist das Verfahren noch zulässig?
    **Antwort:** Nein. Die Frist von drei Jahren (§ 4 Abs 1) lief am 1. März 2023 ab; die Handlung kam einen Tag zu spät. -/
theorem frage_stmk_drei_jahre :
    verfolgung ⟨2020, 3, 1⟩ (some ⟨2023, 3, 2⟩) ⟨2023, 3, 2⟩ false = .nein := by
  decide +kernel

open AustrianLawLean.StmkLJDisziplinar in
/-- **Frage:** In der Steiermark stimmt der Disziplinarrat der Steirischen Landesjägerschaft mit zwei zu einer Stimme für den dauernden Ausschluss.
    Ist das möglich?
    **Antwort:** Nein. Der dauernde Ausschluss kann nur einstimmig verhängt werden (§ 5 Abs 4). Eine Stimme dagegen genügt, ihn zu
    verhindern. -/
theorem frage_stmk_einstimmig :
    dauerndAusschlussMoeglich [.ja, .ja, .nein] = .nein := by
  decide +kernel

/-! ## Steiermark: Berufsjägerprüfung -/

open AustrianLawLean.StmkBJPG in
/-- **Frage:** Sie sind am 15. Juni 2008 geboren. Sie wollen am 31. Dezember 2026 zur Berufsjägerprüfung in der Steiermark zugelassen
    werden. Ihre Eignung, Ihre Zuverlässigkeit und Ihre Ausbildung sind nachgewiesen. Dürfen Sie zur Prüfung?
    **Antwort:** Ja, das Alter steht nicht entgegen, und alle Voraussetzungen des § 2 sind erfüllt. Ob Sie tatsächlich zugelassen
    werden, entscheidet die Behörde; das Gesetz sagt dazu nichts. -/
theorem frage_stmk_zulassung :
    voraussetzungen ⟨2026, 12, 31⟩ ⟨2008, 6, 15⟩ .ja .ja .ja = .ja := by
  decide +kernel

open AustrianLawLean.StmkBJPG in
/-- **Frage:** Darf die Prüfungsgebühr für die steirische Berufsjägerprüfung 20 Euro betragen?
    **Antwort:** Nein. Die Landesregierung darf die Gebühr nur bis zu 15 Euro festsetzen (§ 5 Abs 2). Den tatsächlichen Betrag
    nennt die Verordnung, die hier nicht gelesen ist. -/
theorem frage_stmk_gebuehr :
    gebuehrImRahmen 2000 = false := by
  decide +kernel

end AustrianLawLean.Fragen.BerufsjaegerWildschaden
