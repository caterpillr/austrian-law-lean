import AustrianLawLean.KtnBSFG.Wanderfuehrer
import AustrianLawLean.KtnBSFG.Schulen
import AustrianLawLean.VbgBergfG.Wanderfuehrer
import AustrianLawLean.VbgBergfG.Schulen

/-!
# Fragen: Wanderführer, Schluchtenführer und Bergschulen (Kärnten, Vorarlberg)

Beispielfragen an die Module `KtnBSFG.Wanderfuehrer`, `KtnBSFG.Schulen`, `VbgBergfG.Wanderfuehrer` und `VbgBergfG.Schulen`. Die Antworten
gelten im Modell, mit den in den Dateiköpfen genannten Annahmen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BergwanderSchulen

/-! ## Wandern in Kärnten -/

open AustrianLawLean.KtnBSFG.Wanderfuehrer in
/-- **Frage:** Sie sind Bergwanderführerin in Kärnten und wollen im Jänner 2026 bei Schnee den markierten Weg verlassen,
    bei Lawinenwarnstufe 2 und 28 Grad Gefälle. Schließt die Schneeregel das aus?
    **Antwort:** Nein. In Kärnten reichen dafür höchstens Warnstufe 2 und höchstens 30 Grad. Ob auch sonst alles passt,
    sagt diese Regel nicht. -/
theorem frage_ktn_schnee_neu : abweichenNichtAusgeschlossen ⟨2026, 1, 15⟩ 2 28 53 = some true := by decide

open AustrianLawLean.KtnBSFG.Wanderfuehrer in
/-- **Frage:** Sie waren Bergwanderführerin in Kärnten und wollten im Jänner 2025 bei Schnee den markierten Weg
    verlassen, bei Lawinenwarnstufe 2 und 53 Prozent Gefälle. Durften Sie das?
    **Antwort:** Nein. In Kärnten lag die Grenze bis 22. Dezember 2025 bei 25 Prozent Gefälle. -/
theorem frage_ktn_schnee_alt : abweichenNichtAusgeschlossen ⟨2025, 1, 15⟩ 2 28 53 = some false := by decide

open AustrianLawLean.KtnBSFG.Wanderfuehrer in
/-- **Frage:** Sie sind Bergwanderführerin in Kärnten. Dürfen Sie im Juli 2026 eine Wanderung führen, die ein Stück über
    einen Gletscher geht?
    **Antwort:** Nein. Eine solche Tour ist in Kärnten eine Bergtour, und die dürfen nur Berg- und Schiführer führen. -/
theorem frage_ktn_gletscher :
    abs3 ⟨2026, 7, 1⟩ musterWeg { musterMerkmale with gletscher := true } = some .nein := by decide

open AustrianLawLean.KtnBSFG.Wanderfuehrer in
/-- **Frage:** Sie sind Bergwanderführerin in Kärnten. Dürfen Sie eine leichte Tour mit Schiern führen, ohne Gletscher
    und ohne Kletterstellen?
    **Antwort:** Offen. Das Kärntner Gesetz verbindet die Voraussetzungen mit dem Wort „oder“, sodass schon eine zu
    genügen scheint. Nach dem Sinn der Regel wäre die Schitour aber ausgeschlossen. -/
theorem frage_ktn_schier :
    abs3 ⟨2026, 7, 1⟩ musterWeg { musterMerkmale with schier := true } = some .offen := by decide

open AustrianLawLean.KtnBSFG.Wanderfuehrer in
/-- **Frage:** Sie sind Bergwanderführer in Kärnten. Dürfen Sie für eine Wegquerung selbst ein Seil anbringen?
    **Antwort:** Nein. In Kärnten sind solche Querungen nur mit einer schon vorhandenen Seilsicherung erlaubt. Selbst
    anbringen dürfen Sie keine. -/
theorem frage_ktn_seil : querungAusnahme ⟨2026, 7, 1⟩ .weg .ja true true = some .nein := by decide

open AustrianLawLean.KtnBSFG.Wanderfuehrer in
/-- **Frage:** Sie sind in Kärnten in einer dreiköpfigen Kommission für die Schluchtenführerprüfung, und alle drei haben
    beide Genehmigungen und sechs Jahre Praxis. Reicht das?
    **Antwort:** Ja. In Kärnten scheitert die Kommission weder an der Zahl noch an der Ausbildung ihrer Mitglieder. -/
theorem frage_ktn_kommission :
    kommissionVollstaendig .schlucht (List.replicate 3 { musterMitglied with praxisJahre := 6 }) = .ja := by decide

/-! ## Schulen in Kärnten -/

open AustrianLawLean.KtnBSFG.Schulen in
/-- **Frage:** Sie führen eine Bergsteigerschule in Kärnten, die auch Bergwandern unterrichtet. Dürfen Sie sich nur
    „Bergwanderschule“ nennen?
    **Antwort:** Nein. In Kärnten darf diese Bezeichnung nur zusätzlich zur Bergsteigerschule verwendet werden. -/
theorem frage_ktn_name_wandern :
    bezeichnungErlaubt ⟨2026, 6, 1⟩ .bergwanderschule [.bergtouren, .wandern] true = some false := by decide

open AustrianLawLean.KtnBSFG.Schulen in
/-- **Frage:** Sie führen eine Bergsteigerschule in Kärnten, die Schluchtentouren unterrichtet. Dürfen Sie sich auch
    allein „Schluchtentourenschule“ nennen?
    **Antwort:** Ja. In Kärnten ist diese Bezeichnung alleine oder als Zusatz erlaubt. -/
theorem frage_ktn_name_schlucht :
    bezeichnungErlaubt ⟨2026, 6, 1⟩ .schluchtentourenschule [.schlucht] true = some true := by decide

open AustrianLawLean.KtnBSFG.Schulen in
/-- **Frage:** Sie sind Berg- und Schiführer in Kärnten, haben aber keine Genehmigung als Bergwanderführer. Dürfen Sie
    an einer Bergsteigerschule Wanderkurse halten?
    **Antwort:** Nein. In Kärnten ist der entgeltliche Unterricht im Bergwandern den Bergwanderführern vorbehalten. -/
theorem frage_ktn_lehrkraft : lehrkraft ⟨2026, 6, 1⟩ .wandern .bergfuehrer = some .nein := by decide

/-! ## Wandern in Vorarlberg -/

open AustrianLawLean.VbgBergfG.Wanderfuehrer in
/-- **Frage:** Sie haben 2024 in Vorarlberg als Wanderführer begonnen, wollen bei Schnee die Winterwanderwege verlassen
    und haben sich überzeugt, dass Wetter und Schnee ungefährlich sind. Steht die Schneeregel dem entgegen?
    **Antwort:** Nein. In Vorarlberg ist das nach dieser Regel nicht ausgeschlossen. -/
theorem frage_vbg_abseits : schneeZulaessig ⟨2026, 1, 15⟩ musterAbseits = some true := by decide

open AustrianLawLean.VbgBergfG.Wanderfuehrer in
/-- **Frage:** Ihre Berechtigung als Wanderführer in Vorarlberg stammt aus der Zeit vor 2016, ohne Winterausbildung, und
    Sie haben diese nie nachgeholt. Dürfen Sie bei Schnee die Wege verlassen?
    **Antwort:** Nein. In Vorarlberg gilt für Sie weiter die alte Regel, markierte und gebahnte Wege nicht zu verlassen.
    -/
theorem frage_vbg_abseits_alt :
    schneeZulaessig ⟨2026, 1, 15⟩ { musterAbseits with altOhneWinterausbildung := true } = some false := by decide

open AustrianLawLean.VbgBergfG.Wanderfuehrer in
/-- **Frage:** Sie sind Wanderführer in Vorarlberg und haben wiederholt gegen das Gesetz verstoßen, aber nicht grob.
    Muss Ihnen die Tätigkeit deshalb untersagt werden?
    **Antwort:** Nein. In Vorarlberg müssen die Verstöße dafür wiederholt und grob sein. -/
theorem frage_vbg_untersagung : untersagen ⟨2026, 6, 1⟩ ⟨.nein, true, .nein⟩ = some .nein := by decide

/-! ## Schulen in Vorarlberg -/

open AustrianLawLean.VbgBergfG.Schulen in
/-- **Frage:** Sie führen in Vorarlberg eine Canyoning-Schule, und Ihre Konzession ruht. Erlischt damit die Bewilligung
    für die Schule?
    **Antwort:** Nein. In Vorarlberg erlischt sie seit März 2020 nur, wenn die Konzession endet. -/
theorem frage_vbg_ruht : erloschen ⟨2026, 6, 1⟩ .ruht = some false := by decide

open AustrianLawLean.VbgBergfG.Schulen in
/-- **Frage:** Sie arbeiten in Vorarlberg an einer Bergsportschule, deren Inhaber am 10. März 2026 gestorben ist, und am
    1. April wurde ein geeigneter Stellvertreter bestellt. Darf die Schule im Juni 2027 noch weitergeführt werden?
    **Antwort:** Ja. In Vorarlberg kann sie nach dem Tod noch zwei Jahre weitergeführt werden, wenn der Stellvertreter
    binnen zwei Monaten bestellt wurde. -/
theorem frage_vbg_tod : fortfuehrung ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ ⟨2027, 6, 15⟩ .ja = some .ja := by decide

open AustrianLawLean.VbgBergfG.Schulen in
/-- **Frage:** Sie arbeiten seit vier Jahren als Wanderführer in Vorarlberg, in keinem anderen Bergsportberuf, und
    wollen eine Wanderschule eröffnen. Geht das schon?
    **Antwort:** Nein. In Vorarlberg brauchen Sie dafür mindestens fünf Jahre Berufsausübung. -/
theorem frage_vbg_schule_praxis : bewilligungNichtAusgeschlossen ⟨2026, 6, 1⟩ .wandern [⟨.wandern, 4, 0⟩] = some .nein := by decide

end AustrianLawLean.Fragen.BergwanderSchulen
