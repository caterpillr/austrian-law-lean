import AustrianLawLean.KrntWSFG.Fonds
import AustrianLawLean.StmkBJPG.Zulassung

/-!
# Fragen: Wildschaden in Kärnten und Berufsjägerprüfung in der Steiermark

Beispielfragen an die Module `KrntWSFG.Fonds` und `StmkBJPG.Zulassung`. Die Antworten gelten für die genannten Daten und Annahmen
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BerufsjaegerWildschaden

open AustrianLawLean.Grundlagen

/-! ## Kärnten: Wildschadensfonds -/

open AustrianLawLean.KrntWSFG in
/-- **Frage:** Ein Wolf hat im Juni 2026 in Kärnten Ihre Schafe gerissen. Sie melden den Schaden dem Kärntner Wildschadensfonds am
    2. Juni 2026 schriftlich. Bekommen Sie eine Unterstützung?
    **Antwort:** Offen. Der Schaden fällt unter § 1 (Wolf) und § 4 Abs 1 (Nutztiere). Ob die Meldung rechtzeitig ist, steht in den
    Richtlinien des Fonds (§ 4 Abs 2 Z 2); das Gesetz nennt keine Zahl. Sind die Richtlinien erfüllt und ist die Frist gewahrt, gibt es
    höchstens den Schaden abzüglich anderer Zahlungen (§ 4 Abs 2 Z 6). Einen Rechtsanspruch darauf gibt es nicht (§ 4 Abs 4). -/
theorem frage_ktn_wolf_meldung :
    unterstuetzung ⟨.wildartNachParagraf1, .bodenTierFisch, ⟨2026, 6, 2⟩, .ja, .offen, .ja, .nein, .offen, .ja, 50000, 0, .ja⟩ = .offen := by
  decide +kernel

open AustrianLawLean.KrntWSFG in
/-- **Frage:** In Kärnten hat ein Fuchs Ihre Hühner gerissen, und der Fuchs ist dort nicht ganzjährig geschont. Zahlt der Kärntner
    Wildschadensfonds?
    **Antwort:** Nein. Das Gesetz erfasst nach § 1 und § 4 Abs 1 nur Schäden durch Bär, Luchs, Wolf, Biber oder Fischotter. Eine
    andere Art kann nur über die Richtlinien nach § 4 Abs 3 einbezogen werden, und das betrifft nur ganzjährig geschonte Arten.
    Ist der Fuchs dort ganzjährig geschont, ist die Antwort offen. -/
theorem frage_ktn_fuchs_nicht_geschont :
    unterstuetzung ⟨.sonstige, .bodenTierFisch, ⟨2026, 6, 2⟩, .ja, .ja, .ja, .nein, .ja, .ja, 30000, 0, .ja⟩ = .keineUnterstuetzung := by
  decide +kernel

/-! ## Steiermark: Berufsjägerprüfung -/

open AustrianLawLean.StmkBJPG in
/-- **Frage:** Sie sind am 15. Juni 2008 geboren und wollen in der Steiermark die Berufsjägerprüfung ablegen. Ihre Eignung, Ihre
    Zuverlässigkeit und Ihre Ausbildung sind nachgewiesen. Fehlt Ihnen am 31. Dezember 2026 eine Voraussetzung des Gesetzes?
    **Antwort:** Nein. Nach § 2 fehlt keine. Für die Zulassung selbst brauchen Sie noch ein Gesuch mit Beilagen, das bis 1. Juni des
    Prüfungsjahres einlangt (§ 1 Berufsjägerprüfungs-Verordnung). -/
theorem frage_stmk_zulassung :
    voraussetzungen ⟨2026, 12, 31⟩ ⟨2008, 6, 15⟩ .ja .ja .ja = .ja := by
  decide +kernel

open AustrianLawLean.StmkBJPG in
/-- **Frage:** Darf die Prüfungsgebühr für die steirische Berufsjägerprüfung 20 Euro betragen?
    **Antwort:** Nein. Die Landesregierung darf die Gebühr nur bis zu 15 Euro festsetzen (§ 5 Abs 2); festgesetzt sind 15 Euro
    (§ 6 Abs 1 Berufsjägerprüfungs-Verordnung). -/
theorem frage_stmk_gebuehr :
    gebuehrImRahmen 2000 = false := by
  decide +kernel

end AustrianLawLean.Fragen.BerufsjaegerWildschaden
