import AustrianLawLean.AerzteG.Strafbestimmungen
import AustrianLawLean.AerzteG.Solidarfonds
import AustrianLawLean.AerzteG.Aufsicht
import AustrianLawLean.AerzteG.SonstigeBestimmungen

/-!
# Fragen: Strafen nach dem Ärztegesetz, Solidarfonds, Aufsicht

Fragen an die Module zu §§ 117 bis 135 und 195 bis 204 Ärztegesetz 1998. Die Antworten gelten für die Fassungen, die am
1. Jänner 2027 in Kraft sind.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: 8 Fragen zu unbefugter Behandlung, anderen Berufen, Dokumentation, Werbung, Anzeigepflicht, Solidarfonds, Kammeraufsicht, Gemeindearzt | `frage_aerzteg_unbefugt_behandeln`, `frage_aerzteg_masseur_kosmetik`, `frage_aerzteg_dokumentation_strafe`, `frage_aerzteg_werbung_strafe`, `frage_aerzteg_anzeigepflicht_strafe`, `frage_aerzteg_solidarfonds`, `frage_aerzteg_beschluss_aufheben`, `frage_aerzteg_gemeindearzt_entgelt`

set_option autoImplicit false

namespace AustrianLawLean.Fragen.AerzteKammerStrafen

open AustrianLawLean.AerzteG

/-! ## Strafen -/

/-- **Frage:** In Österreich: Jemand ohne jede Berufsberechtigung stellt Ihnen gegen Honorar Diagnosen. Droht dafür eine Verwaltungsstrafe?
    **Antwort:** Ja. Nach § 199 Abs 1 drohen bis 3 630 Euro, auch beim bloßen Versuch, bei schwer wiegender Gefahr oder nach zwei früheren Bestrafungen bis 21 800 Euro (§ 199 Abs 2).
    Erfüllt die Tat einen gerichtlichen Tatbestand, etwa die Kurpfuscherei (§ 184 StGB), gibt es stattdessen das Strafgericht (§ 22 Abs 1 VStG).
    Zeigen Sie den Vorfall bei der Bezirksverwaltungsbehörde an, bei Verdacht auf eine Straftat bei der Polizei. -/
theorem frage_aerzteg_unbefugt_behandeln :
    Strafbestimmungen.abs1u2 Strafbestimmungen.muster = .bisEuro 3630 ∧
    Strafbestimmungen.abs1u2 { Strafbestimmungen.muster with schwereGefahr := .ja } = .bisEuro 21800 ∧
    Strafbestimmungen.abs1u2 { Strafbestimmungen.muster with gerichtlichStrafbar := .ja } = .keine := by
  decide

/-- **Frage:** In Österreich: Eine Heilmasseurin oder ein Kosmetiker behandelt Sie. Ist das nach dem Ärztegesetz unbefugte ärztliche Tätigkeit?
    **Antwort:** Offen. Das Ärztegesetz lässt das Heilmasseurgesetz und die gewerblichen Tätigkeiten unberührt (§ 204), welche Behandlung davon gedeckt ist, steht aber dort.
    Nur wer weder nach dem Ärztegesetz noch nach einem anderen Gesetz berechtigt ist, ist nach § 199 Abs 1 strafbar.
    Fragen Sie nach der Berechtigung und im Zweifel die Bezirksverwaltungsbehörde. -/
theorem frage_aerzteg_masseur_kosmetik :
    Strafbestimmungen.unberuehrtNach204 .masseure = .ja ∧ Strafbestimmungen.unberuehrtNach204 .gewerbe = .ja ∧
    Strafbestimmungen.abs1u2 { Strafbestimmungen.muster with berechtigtAndere := .offen } = .offen := by
  decide

/-- **Frage:** In Österreich: Ihre Ärztin hat entgegen § 51 keine Aufzeichnungen über Ihre Behandlung geführt. Ist das mit Verwaltungsstrafe bedroht?
    **Antwort:** Ja. § 199 Abs 3 bedroht Verstöße gegen § 51 mit Geldstrafe bis 2 180 Euro, auch den Versuch.
    Das gilt nicht, wenn die Tat einen gerichtlichen Tatbestand erfüllt.
    Wenden Sie sich an die Bezirksverwaltungsbehörde oder an die Ärztekammer, und verlangen Sie bei der Ärztin Auskunft und Einsicht (§ 51 Abs 1). -/
theorem frage_aerzteg_dokumentation_strafe :
    Strafbestimmungen.abs3 ⟨2027, 1, 2⟩ .p51 .vollendet .ja .nein = .bisEuro 2180 ∧
    Strafbestimmungen.abs3 ⟨2027, 1, 2⟩ .p51 .vollendet .ja .ja = .keine := by
  decide

/-- **Frage:** In Österreich: Eine Ärztin wirbt marktschreierisch für Botox-Behandlungen. Kann sie dafür eine Verwaltungsstrafe bekommen?
    **Antwort:** Ja. Unsachliche, unwahre oder das Standesansehen beeinträchtigende Werbung ist verboten (§ 53 Abs 1) und mit bis zu 2 180 Euro bedroht (§ 199 Abs 3).
    Wurde sie dafür verwaltungsbehördlich bestraft, darf nach dem VfGH wegen desselben Verhaltens nicht zusätzlich eine Disziplinarstrafe verhängt werden (VfGH B1778/07, B446/09).
    Zuständig ist die Bezirksverwaltungsbehörde; Sie können sich auch an die Ärztekammer wenden. -/
theorem frage_aerzteg_werbung_strafe :
    Strafbestimmungen.abs3 ⟨2027, 1, 2⟩ .p53Abs1 .vollendet .ja .nein = .bisEuro 2180 := by
  decide

/-- **Frage:** In Österreich: Ein Arzt hat trotz Anzeigepflicht nach § 54 Abs 4 nicht angezeigt. Droht ihm dafür eine Verwaltungsstrafe nach § 199 Abs 3?
    **Antwort:** Nein. Die Liste des § 199 Abs 3 nennt aus § 54 nur Abs 1, also die Verschwiegenheit.
    Andere Folgen, etwa im Disziplinarrecht oder vor Gericht, sind damit nicht ausgeschlossen.
    Wenn Sie den Verdacht einer Straftat haben, können Sie selbst bei der Polizei oder der Staatsanwaltschaft anzeigen. -/
theorem frage_aerzteg_anzeigepflicht_strafe :
    Strafbestimmungen.abs3 ⟨2027, 1, 2⟩ .p54Abs4 .vollendet .ja .nein = .keine ∧
    Strafbestimmungen.abs3 ⟨2027, 1, 2⟩ .p54Abs1 .vollendet .ja .nein = .bisEuro 2180 := by
  decide

/-! ## Solidarfonds, Aufsicht, Gemeindearzt -/

/-- **Frage:** In Österreich: Ein niedergelassener Arzt hat Sie schuldhaft und rechtswidrig geschädigt, und auch die Versicherung zahlt nicht. Bekommen Sie Geld aus dem Solidarfonds?
    **Antwort:** Offen. Vom Zweck des Fonds ist Ihr Fall erfasst, wenn Sie in angemessener Zeit keine andere angemessene Entschädigung zu erwarten haben (§ 118 Abs 1), ob und wie viel gezahlt wird, regeln aber Satzung oder Verordnung (§ 118 Abs 3).
    Fehler, die Spitalsärzte im Dienstverhältnis begehen, erfasst der Fonds nicht.
    Den Haftpflichtversicherer des Arztes können Sie direkt in Anspruch nehmen (§ 52d Abs 6), Anträge an den Fonds richten Sie an die Österreichische Ärztekammer. -/
theorem frage_aerzteg_solidarfonds :
    Solidarfonds.zweckErfasst Solidarfonds.muster = .ja ∧ Solidarfonds.leistung Solidarfonds.muster .offen = .offen ∧
    Solidarfonds.zweckErfasst { Solidarfonds.muster with freiberuflich := false } = .nein := by
  decide

/-- **Frage:** In Österreich: Die Ärztekammer Ihres Bundeslandes hat einen Beschluss gefasst und der Landesregierung vorgelegt, der gegen Vorschriften verstößt. Muss die Landesregierung ihn aufheben?
    **Antwort:** Ja. Die Landesregierung ist Aufsichtsbehörde und hat vorgelegte rechtswidrige Beschlüsse aufzuheben (§ 195 Abs 1 und 4).
    Bei Verordnungen gilt dafür § 195a, und die Aufhebung wirkt erst ab ihrem Zeitpunkt.
    Wenden Sie sich mit dem Beschluss an die Landesregierung; ob Sie ein Recht auf Tätigwerden haben, sagt § 195 nicht. -/
theorem frage_aerzteg_beschluss_aufheben :
    Aufsicht.aufsichtsbehoerde .land .eigen = some .landesregierung ∧ Aufsicht.beschlussAufzuheben true .ja = .ja ∧
    Aufsicht.giltNochTrotzAufhebung ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = true := by
  decide

/-- **Frage:** In Österreich: Sie sind Gemeindeärztin und wurden am 11. Jänner 2027 für eine Bescheinigung nach § 8 UbG herangezogen und haben an diesem Tag untersucht. Bekommen Sie dafür 87 Euro?
    **Antwort:** Ja. Die Pauschale gebührt Ihnen samt allfälliger Kilometervergütung (§ 197 Abs 2).
    Machen Sie sie binnen sechs Monaten mündlich oder schriftlich bei der Bezirksverwaltungsbehörde geltend, in deren Bereich Sie untersucht haben (§ 197 Abs 3).
    Bis zum 11. Juli 2027 sind Sie sicher rechtzeitig, auch wenn das Gesetz den Fristbeginn nicht nennt. -/
theorem frage_aerzteg_gemeindearzt_entgelt :
    SonstigeBestimmungen.abgeltung .gemeindeSprengelKreisDistrikt true 0 = some 8700 ∧
    SonstigeBestimmungen.anspruchRechtzeitig ⟨2027, 1, 11⟩ ⟨2027, 7, 11⟩ = .ja := by
  refine ⟨by decide, by decide +kernel⟩

end AustrianLawLean.Fragen.AerzteKammerStrafen
