import AustrianLawLean.KrntWSFG.Fonds
import AustrianLawLean.StmkBJPG.Zulassung
import AustrianLawLean.StmkBJPG.Verordnung

/-!
# Fragen: Wildschaden in Kärnten und Berufsjägerprüfung in der Steiermark

Beispielfragen an die Module `KrntWSFG.Fonds` und `StmkBJPG.Zulassung`. Die Antworten gelten für die genannten Daten und Annahmen
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BerufsjaegerWildschaden

open AustrianLawLean.Grundlagen

/-! ## Kärnten: Wildschadensfonds -/

open AustrianLawLean.KrntWSFG in
/-- **Frage:** Ein Wolf hat am 1. Juni 2026 in Kärnten Ihre Schafe gerissen. Was müssen Sie tun, und bekommen Sie eine Unterstützung?
    **Antwort:** Melden Sie den Riss sofort den Rissbegutachtern (Risshotline 0664 80536 11499) und stellen Sie nach der Begutachtung
    unverzüglich den Online-Antrag beim Wildschadensfonds. Eine Unterstützung ist möglich, aber nicht sicher: Ein Rechtsanspruch
    besteht nicht. Gezahlt wird höchstens der Schaden abzüglich anderer Zahlungen, höchstens 7.500 Euro je Schadensfall und Jahr, und
    nur, soweit das Geld des Fonds reicht. Nichts gibt es, wenn Sie den Schaden vorsätzlich oder grob fahrlässig herbeigeführt haben.
    Außerhalb von Almschutzgebieten und bestimmten Weiden müssen Sie außerdem die zumutbaren Schutzmaßnahmen getroffen haben
    (Richtlinien des Fonds, Punkte III.4, 6 und 7). -/
theorem frage_ktn_wolf_meldung :
    meldungRechtzeitig .baerWolfLuchs ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ .ja = .ja ∧
    unterstuetzung ⟨.wildartNachParagraf1, .bodenTierFisch, ⟨2026, 6, 1⟩, .ja, .ja, .ja, .nein, .offen, .offen, 50000, 0, .ja⟩ = .offen := by
  decide +kernel

open AustrianLawLean.KrntWSFG in
/-- **Frage:** In Kärnten hat ein Fuchs Ihre Hühner gerissen, und der Fuchs ist dort nicht ganzjährig geschont. Zahlt der Kärntner
    Wildschadensfonds?
    **Antwort:** Nein. Das Gesetz erfasst nach § 1 und § 4 Abs 1 nur Schäden durch Bär, Luchs, Wolf, Biber oder Fischotter. Für
    andere Arten erlaubt das Gesetz Ausnahmen nur, wenn sie ganzjährig geschont sind (§ 4 Abs 3). Die Richtlinien des Fonds sprechen
    zwar von „sonstigen Wildschäden“ in besonders berücksichtigungswürdigen Fällen; das reicht weiter als das Gesetz. -/
theorem frage_ktn_fuchs_nicht_geschont :
    unterstuetzung ⟨.sonstige, .bodenTierFisch, ⟨2026, 6, 2⟩, .ja, .ja, .ja, .nein, .ja, .ja, 30000, 0, .ja⟩ = .keineUnterstuetzung := by
  decide +kernel

/-! ## Steiermark: Berufsjägerprüfung -/

open AustrianLawLean.StmkBJPG AustrianLawLean.StmkBJPG.Verordnung in
/-- **Frage:** Sie sind am 15. Juni 2008 geboren und wollen 2027 in der Steiermark die Berufsjägerprüfung ablegen; Eignung,
Zuverlässigkeit und Ausbildung sind nachgewiesen. Was müssen Sie jetzt tun?
    **Antwort:** Reichen Sie bis 1. Juni 2027 beim Amt der Landesregierung ein schriftliches Gesuch ein, mit Geburtsurkunde,
ärztlichem Eignungsgutachten, Strafregisterauszug, Staatsbürgerschaftsnachweis, Bestätigung der Ausbildung und eines
Erste-Hilfe-Kurses (§ 1 Abs 1 der Prüfungs-Verordnung). Wird die Zulassung verweigert, können Sie binnen zwei Wochen beim
Vorsitzenden der Prüfungskommission schriftlich Berufung erheben. -/
theorem frage_stmk_zulassung :
    voraussetzungen ⟨2026, 12, 31⟩ ⟨2008, 6, 15⟩ .ja .ja .ja = .ja ∧
    beilagenVollstaendig true true true true true true = true ∧
    gesuchRechtzeitig 2027 ⟨2027, 6, 1⟩ = .ja ∧ gesuchRechtzeitig 2027 ⟨2027, 6, 2⟩ = .nein ∧
    berufungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = .ja := by
  decide +kernel

open AustrianLawLean.StmkBJPG AustrianLawLean.StmkBJPG.Verordnung in
/-- **Frage:** Was kostet die Berufsjägerprüfung in der Steiermark, und wann ist zu zahlen?
    **Antwort:** 15 Euro, vor Beginn der Prüfung; auch bei der Wiederholung ist der volle Betrag zu zahlen. Treten Sie während der
Prüfung zurück oder werden Sie nach der Zulassung ausgeschlossen, bekommen Sie nichts zurück (§ 6 der Prüfungs-Verordnung). -/
theorem frage_stmk_gebuehr :
    taxeErlegt 1500 true = true ∧ taxeErlegt 1500 false = false ∧ taxeErsatzanspruch true false = .nein ∧
    gebuehrImRahmen pruefungstaxeCent = true := by
  decide +kernel

end AustrianLawLean.Fragen.BerufsjaegerWildschaden
