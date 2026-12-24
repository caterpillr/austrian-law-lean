import AustrianLawLean.NO.Strafbestimmungen
import AustrianLawLean.NO.SiegelUndSignatur
import AustrianLawLean.NO.Suspension
import AustrianLawLean.NO.EinleitungUndKundmachung
import AustrianLawLean.NO.Substitutenbestellung

/-!
# Fragen: Notar oder nicht? Suspendierte Notare

Beispielfragen an die Module zur Notariatsordnung (§§ 13, 119, 178, 180, 181, 186, 187). Die Antworten gelten im Modell (siehe Dateikopf der Module); der Stand ist der 24. Dezember 2026.
Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Zwei Fragen: unberechtigte Berufsbezeichnung Notar und Suspension eines Notars | `frage_notar_falsch`, `frage_notar_suspendiert`

namespace AustrianLawLean.Fragen.NotarAmt

open NO.Strafbestimmungen in
/-- **Frage:** Jemand nennt sich Notar, ist aber keiner. Was kann ich tun?
    **Antwort:** Das ist verboten: Wer sich unberechtigt Notar nennt oder vortäuscht, etwas zu dürfen, das nur Notare dürfen, kann mit bis zu 10 000 Euro bestraft werden (§ 186 Notariatsordnung).
    Ist die Tat zugleich gerichtlich strafbar, etwa als Betrug, gilt stattdessen das Strafrecht. Die Notariatskammer hat in dem Verfahren Parteistellung (§ 187).
    **Was Sie tun können:** Melden Sie den Fall der Notariatskammer und legen Sie Schreiben, Visitenkarten oder Fotos bei. Angenommen ist: Die Bezeichnung wird tatsächlich und ohne Berechtigung verwendet. -/
theorem frage_notar_falsch :
    uebertretung186 ⟨2026, 12, 24⟩ .fuehrenDerBerufsbezeichnung true .nein = some .ja ∧
    uebertretung186 ⟨2026, 12, 24⟩ .vorbehalteneBerechtigungVortaeuschen true .ja = some .nein ∧
    hoechststrafeEuro186 ⟨2026, 12, 24⟩ = some 10000 ∧
    parteistellung187 .verwaltungsstrafverfahrenNach186 true = .besteht := by
  decide

open NO.Suspension NO.SiegelUndSignatur NO.EinleitungUndKundmachung NO.Substitutenbestellung in
/-- **Frage:** Mein Notar wurde suspendiert. Was heißt das für meine Angelegenheiten?
    **Antwort:** Er darf seine elektronischen Signaturen für Beurkundungen nicht mehr verwenden (§ 13 Notariatsordnung), und sein Amtssiegel wird ihm abgenommen (§ 178). Legt er Beschwerde ein, gilt die Suspension trotzdem weiter (§ 181).
    Für ihn wird ein Vertreter bestellt, der Substitut (§ 119).
    **Was Sie tun können:** Fragen Sie bei der Notariatskammer, wer der Substitut ist, und wenden Sie sich mit offenen Geschäften an diese Person. Ob eine während der Suspension errichtete Urkunde gültig ist, ist hier nicht geprüft. -/
theorem frage_notar_suspendiert :
    signaturbefugnis13 ⟨false, true⟩ = false ∧
    siegelAbzunehmen178 .suspension = .besteht ∧
    wirksamTrotzBeschwerde .verhaengtProvisorisch = .suspensionWirksam ∧
    substitutsart119 ⟨2026, 12, 24⟩ .suspension .offen = some (.ja, .notariatssubstitut) := by
  decide

end AustrianLawLean.Fragen.NotarAmt
