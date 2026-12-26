import AustrianLawLean.KFG.Meldungen
import AustrianLawLean.KBGG.PauschalesKinderbetreuungsgeldKonto
import AustrianLawLean.PassG.Meldung

/-!
# Fragen: Was Sie melden müssen

Beispielfragen zu `KFG.Meldungen`, `KBGG.PauschalesKinderbetreuungsgeldKonto` und `PassG.Meldung`. Die Antworten gelten im Modell.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Meldungen

open AustrianLawLean.Grundlagen (Meldefrist)

/-- **Frage:** Sie ziehen um und haben ein Auto. Müssen Sie das der Zulassungsbehörde sagen?
    **Antwort:** Nur manchmal. Keine Anzeige, wenn die Zulassungsbehörde und die Behördenbezeichnung im Kennzeichen gleich
    bleiben; sonst binnen einer Woche bei derselben Behörde oder, bei einer anderen Behörde, das Auto abmelden (§§ 42, 43 Abs 4
    KFG). Die Meldung nimmt eine Zulassungsstelle bei einer Versicherung entgegen (§ 40a KFG). -/
theorem frage_auto_umzug :
    KFG.Meldungen.aenderungsFolge false false = .anzeigen (.wochen 1) ∧
    KFG.Meldungen.aenderungsFolge false true = .keine ∧
    KFG.Meldungen.aenderungsFolge true false = .abmelden := by decide

/-- **Frage:** Sie beantragen das Kinderbetreuungsgeld erst ein Jahr nach der Geburt. Bekommen Sie alles nachgezahlt?
    **Antwort:** Nein. Rückwirkend gibt es das Geld höchstens für 182 Tage (§ 4 Abs 2 KBGG). Bei einem Antrag 365 Tage nach der
    Geburt beginnt der Bezug frühestens am 183. Tag danach. -/
theorem frage_kinderbetreuungsgeld_spaet :
    KBGG.PauschalesKinderbetreuungsgeldKonto.fruehesterBeginn 365 = 183 := by decide

/-- **Frage:** Sie finden Ihren verlorenen Reisepass wieder. Müssen Sie das melden?
    **Antwort:** Ja, unverzüglich der Passbehörde; haben Sie schon einen neuen Pass, legen Sie den alten zur Entwertung vor
    (§ 10a Abs 2 Passgesetz). Das gilt, solange der Pass nicht länger als fünf Jahre abgelaufen ist. -/
theorem frage_reisepass_wiedergefunden :
    PassG.Meldung.wiederfindenFrist ⟨.gewoehnlicherReisepass, ⟨2030, 1, 1⟩⟩ ⟨2027, 1, 1⟩ = some .unverzueglich ∧
    PassG.Meldung.wiederfindenFrist ⟨.gewoehnlicherReisepass, ⟨2021, 1, 1⟩⟩ ⟨2027, 1, 1⟩ = none ∧
    PassG.Meldung.vorlageZurEntwertung true = true := by decide

end AustrianLawLean.Fragen.Meldungen
