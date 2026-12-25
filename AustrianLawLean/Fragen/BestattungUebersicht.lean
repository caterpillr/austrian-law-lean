import AustrianLawLean.KtnBStG.Bestimmung
import AustrianLawLean.NOeBestG.Bestimmung
import AustrianLawLean.VbgBestG.Bestimmung
import AustrianLawLean.TirGSDG.Bestattung

/-!
# Fragen: Urne und Bestimmungsrecht in den Ländern

Beispielfragen an die Module zur Übersicht Bestattung. Die Antworten gelten im Modell. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BestattungUebersicht

/-! ## Urne und Bestimmungsrecht -/

open KtnBStG.Bestimmung in
/-- **Frage:** Ich lebe in Kärnten. Darf ich die Urne meiner Mutter im Wohnzimmer aufbewahren?
    **Antwort:** Nein, nicht einfach so. Nach § 17 Abs 1 K-BStG darf Leichenasche nur in einer Bestattungsanlage beigesetzt
    werden. Dazu gehören auch Sonderbestattungsanlagen für eine Familie, die auch der Verwahrung dienen können und eine
    Bewilligung des Bürgermeisters brauchen (§§ 17 und 20). -/
theorem frage_urne_kaernten :
    ortStehtNichtEntgegen .sonst = false ∧ ortStehtNichtEntgegen .sonderbestattungsanlage = true := by decide

open NOeBestG.Bestimmung in
/-- **Frage:** In Niederösterreich hat mein Vater nichts verfügt. Er lebte mit einer Lebensgefährtin, ich bin sein Kind.
    Wer bestimmt, ob er erd- oder feuerbestattet wird?
    **Antwort:** Die Lebensgefährtin. Nach § 12 Abs 3 mit § 11 Abs 3 NÖ BestG 2007 geht sie den Kindern vor, wenn keine
    Ehegattin und keine eingetragene Partnerin da ist (hier angenommen). -/
theorem frage_lebensgefaehrtin_noe :
    bestimmt (fun a => a == .lebensgefaehrte || a == .kind) = some .lebensgefaehrte := by decide

open VbgBestG.Bestimmung in
/-- **Frage:** Mein Vater in Vorarlberg hat mir mündlich gesagt, ich solle seine Urne zu Hause behalten. Muss der
    Bürgermeister das genehmigen?
    **Antwort:** Nicht aus diesem Grund. Ein Anspruch wegen seiner Anordnung setzt nach § 25 Abs 7 lit a Vbg. BestG voraus,
    dass er sie eigenhändig geschrieben und unterfertigt hat, Sie zustimmen und eine Teilmenge der Asche auf einem Friedhof
    beigesetzt wird. Sonst ist die Genehmigung nur ausnahmsweise möglich (die Fälle der lit b und c sind hier ausgeschlossen). -/
theorem frage_urne_muendlich :
    urneAussenW ⟨false, true, false, false⟩ = .offen ∧ urneAussenW ⟨true, true, false, false⟩ = .ja := by decide

open TirGSDG.Bestattung in
/-- **Frage:** Darf ich in Tirol die Asche meines Partners in den Bergen verstreuen?
    **Antwort:** Nein. Nach § 41a Abs 1 des Tiroler Gemeindesanitätsdienstgesetzes ist ein sonstiges Verstreuen oder
    Verbringen von Asche in die Erde, in das Wasser oder in die Luft nicht zulässig. -/
theorem frage_asche_tirol : verstreuenZulaessig = false := rfl

end AustrianLawLean.Fragen.BestattungUebersicht
