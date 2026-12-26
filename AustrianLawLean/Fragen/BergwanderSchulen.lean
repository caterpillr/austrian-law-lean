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
/-- **Frage:** Eine Kärntner Bergwanderführerin will im Jänner 2026 bei Schneelage den markierten Weg verlassen. Die Lawinenwarnstufe ist
    2, der Hang hat 28 Grad (53 %). Ist das durch die Schneeregel ausgeschlossen? **Antwort:** Nein. § 27 Abs 4 K-BSFG verlangt höchstens
    Stufe 2 und höchstens 30 Grad; die Regel sagt damit noch nicht, dass auch alles andere erlaubt ist. -/
theorem frage_ktn_schnee_neu : abweichenNichtAusgeschlossen ⟨2026, 1, 15⟩ 2 28 53 = some true := by decide

open AustrianLawLean.KtnBSFG.Wanderfuehrer in
/-- **Frage:** Durfte eine Kärntner Bergwanderführerin im Jänner 2025 bei Schneelage (Lawinenwarnstufe 2) an einem Hang mit 28 Grad
    (53 %) den markierten Weg verlassen? **Antwort:** Nein. Bis 22. Dezember 2025 lag die Grenze bei 25 % Gefälle. -/
theorem frage_ktn_schnee_alt : abweichenNichtAusgeschlossen ⟨2025, 1, 15⟩ 2 28 53 = some false := by decide

open AustrianLawLean.KtnBSFG.Wanderfuehrer in
/-- **Frage:** Darf eine Kärntner Bergwanderführerin im Juli 2026 eine Wanderung führen, die ein Stück über einen Gletscher geht? **Antwort:** Nein. Das ist eine
    Bergtour (§ 1 Abs 3 K-BSFG), die den Berg- und Schiführern vorbehalten ist. -/
theorem frage_ktn_gletscher :
    abs3 ⟨2026, 7, 1⟩ { musterMerkmale with gletscher := true } = some .nein := by decide

open AustrianLawLean.KtnBSFG.Wanderfuehrer in
/-- **Frage:** Darf eine Kärntner Bergwanderführerin eine leichte Tour mit Schiern führen, ohne Gletscher und ohne Kletterstellen? **Antwort:** Offen. Der Wortlaut des § 27
    Abs 3 verbindet die Merkmale mit „oder“; nach dem Zweck wäre die Schitour ausgeschlossen. -/
theorem frage_ktn_schier :
    abs3 ⟨2026, 7, 1⟩ { musterMerkmale with schier := true } = some .offen := by decide

open AustrianLawLean.KtnBSFG.Wanderfuehrer in
/-- **Frage:** Darf ein Kärntner Bergwanderführer für eine Wegquerung selbst ein Seil anbringen? **Antwort:** Nein. § 27 Abs 5 verbietet
    ihm, Seilsicherungen selbst anzubringen. -/
theorem frage_ktn_seil : querungAusnahme ⟨2026, 7, 1⟩ .weg .ja true true = some .nein := by decide

open AustrianLawLean.KtnBSFG.Wanderfuehrer in
/-- **Frage:** Reicht für die Kärntner Schluchtenführer-Prüfung eine Kommission aus drei Personen, wenn alle beide Genehmigungen und je sechs
    Jahre Praxis haben? **Antwort:** Ja, was Zahl und Voraussetzungen der Mitglieder betrifft; Bestellung und Ausschlussgründe sind
    nicht geprüft. -/
theorem frage_ktn_kommission :
    kommissionVollstaendig .schlucht (List.replicate 3 { musterMitglied with praxisJahre := 6 }) = .ja := by decide

/-! ## Schulen in Kärnten -/

open AustrianLawLean.KtnBSFG.Schulen in
/-- **Frage:** Eine Kärntner Bergsteigerschule unterrichtet auch Bergwandern. Darf sie sich nur „Bergwanderschule“ nennen? **Antwort:** Nein, nach
    § 34 Abs 1b nur als Zusatz. -/
theorem frage_ktn_name_wandern :
    bezeichnungErlaubt ⟨2026, 6, 1⟩ .bergwanderschule [.bergtouren, .wandern] true = some false := by decide

open AustrianLawLean.KtnBSFG.Schulen in
/-- **Frage:** Eine Kärntner Schule unterrichtet Schluchtentouren: Darf sie sich „Schluchtentourenschule“ nennen, ohne Zusatz?
    **Antwort:** Ja (§ 34 Abs 1a). -/
theorem frage_ktn_name_schlucht :
    bezeichnungErlaubt ⟨2026, 6, 1⟩ .schluchtentourenschule [.schlucht] true = some true := by decide

open AustrianLawLean.KtnBSFG.Schulen in
/-- **Frage:** Darf ein Berg- und Schiführer an einer Kärntner Bergwanderschule Wanderkurse halten? **Antwort:** Nein, nicht als Berg- und Schiführer
    allein: § 37 Abs 1 nennt Bergwanderführer, und ihnen ist die entgeltliche Unterweisung vorbehalten (§ 27 Abs 1). -/
theorem frage_ktn_lehrkraft : lehrkraft ⟨2026, 6, 1⟩ .wandern .bergfuehrer = some .nein := by decide

/-! ## Wandern in Vorarlberg -/

open AustrianLawLean.VbgBergfG.Wanderfuehrer in
/-- **Frage:** Ein Vorarlberger Wanderführer will bei Schneelage abseits der Winterwanderwege gehen und hat sich überzeugt, dass Wetter und Schnee
    ungefährlich sind. Ist das nach der Schneeregel zulässig? **Antwort:** Ja, nach dieser Regel nicht ausgeschlossen. -/
theorem frage_vbg_abseits : schneeZulaessig ⟨2026, 1, 15⟩ musterAbseits = some true := by decide

open AustrianLawLean.VbgBergfG.Wanderfuehrer in
/-- **Frage:** Darf ein Vorarlberger Wanderführer bei Schneelage abseits der Wege gehen, wenn die Berechtigung aus der Zeit vor 2016
    stammt, keine Winterausbildung umfasst und diese nie nachgeholt wurde?
    **Antwort:** Nein. § 47 Abs 4 hält ihn bei der alten Regel: markierte und gebahnte Wege nicht verlassen. -/
theorem frage_vbg_abseits_alt :
    schneeZulaessig ⟨2026, 1, 15⟩ { musterAbseits with altOhneWinterausbildung := true } = some false := by decide

open AustrianLawLean.VbgBergfG.Wanderfuehrer in
/-- **Frage:** Ein Vorarlberger Wanderführer hat wiederholt gegen das Gesetz verstoßen, aber nicht grob. Ist ihm die Tätigkeit zu untersagen (ohne
    sonstigen Grund)? **Antwort:** Nein. § 26 Abs 2 lit b verlangt wiederholt und grob. -/
theorem frage_vbg_untersagung : untersagen ⟨2026, 6, 1⟩ ⟨.nein, true, .nein⟩ = some .nein := by decide

/-! ## Schulen in Vorarlberg -/

open AustrianLawLean.VbgBergfG.Schulen in
/-- **Frage:** Die Konzession des Inhabers einer Canyoning-Schule in Vorarlberg ruht. Erlischt die Schulbewilligung? **Antwort:** Nein, seit 1. März
    2020 nur, wenn die Konzession endet. -/
theorem frage_vbg_ruht : erloschen ⟨2026, 6, 1⟩ .ruht = some false := by decide

open AustrianLawLean.VbgBergfG.Schulen in
/-- **Frage:** Der Inhaber einer Bergsportschule in Vorarlberg ist am 10. März 2026 gestorben; am 1. April wird ein Stellvertreter bestellt. Darf die Schule im Juni 2027
    weitergeführt werden? **Antwort:** Ja, bis zum zweiten Jahrestag, wenn der Stellvertreter die Voraussetzungen des § 27 Abs 2 erfüllt
    (Annahme: § 33 Abs 3 greift nicht). -/
theorem frage_vbg_tod : fortfuehrung ⟨2026, 3, 10⟩ ⟨2026, 4, 1⟩ ⟨2027, 6, 15⟩ .ja = some .ja := by decide

open AustrianLawLean.VbgBergfG.Schulen in
/-- **Frage:** Wer seit vier Jahren als Wanderführer arbeitet (und in keinem anderen Bergsportberuf), will in Vorarlberg eine Schule für
    Wandern eröffnen. Geht das? **Antwort:** Nein, § 27
    Abs 2 lit b verlangt fünf Jahre. -/
theorem frage_vbg_schule_praxis : bewilligungNichtAusgeschlossen ⟨2026, 6, 1⟩ .wandern [⟨.wandern, 4, 0⟩] = some .nein := by decide

end AustrianLawLean.Fragen.BergwanderSchulen
