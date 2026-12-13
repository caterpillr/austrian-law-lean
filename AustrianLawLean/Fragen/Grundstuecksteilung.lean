import AustrianLawLean.LiegTeilG.Abschreibung
import AustrianLawLean.LiegTeilG.Aufforderung

/-!
# Fragen: Grundstücksteilung und Pfandrechte (LiegTeilG)

Beispielfragen an `LiegTeilG/Abschreibung.lean` und `LiegTeilG/Aufforderung.lean`. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Grundstuecksteilung

open AustrianLawLean.LiegTeilG
open AustrianLawLean.Grundlagen.Wertung

/-! ## Ein Streifen Grund an den Nachbarn -/

open Abschreibung in
/-- **Frage:** Ich besitze ein Grundstück mit 10 000 Quadratmetern, auf dem eine Hypothek eingetragen ist. Ich möchte einen Streifen von 200
    Quadratmetern, dessen Verlust den Rest um 1 500 Euro entwertet, dem Nachbarn überlassen, und im Grundbuch ist keine frühere lastenfreie
    Abschreibung eingetragen. Muss die Bank der Abschreibung ohne Hypothek am Streifen zustimmen?
    **Antwort:** Nein, im Modell nicht: Die Voraussetzungen des § 13 Abs 3 und 4 LiegTeilG sind erfüllt (höchstens 2 000 Euro Wertverlust,
    höchstens 5 Prozent der Fläche, keine lastenfreie Abschreibung in den letzten fünf Jahren), sofern der Wert offenbar feststeht und die
    Ausübung einer Dienstbarkeit nicht behindert wird (Annahme des Beispiels). Die Bank wird nur verständigt (§ 13 Abs 2). -/
theorem frage_streifen_ohne_zustimmung : zulaessig beispielBelastet = .ja := by decide

open Abschreibung in
/-- **Frage:** Derselbe Fall, aber der Streifen ist 600 Quadratmeter groß (sechs Prozent der Fläche; der Wertverlust bleibt bei 1 500 Euro).
    Geht es dann noch ohne Zustimmung der Bank?
    **Antwort:** Nein, im Modell nicht: Bei einem belasteten Grundbuchskörper dürfen die Trennstücke zusammen höchstens fünf Prozent der
    Fläche haben (§ 13 Abs 4 Z 2 LiegTeilG). Bei 10 000 Quadratmetern wären 500 Quadratmeter noch in Ordnung. Ohne Zustimmung bleibt der Weg
    über das Aufforderungsverfahren (§ 4). -/
theorem frage_streifen_zu_gross :
    zulaessig { beispielBelastet with trennstuecke := [⟨600, 150000, .ja⟩] } = .nein := by decide

/-! ## Die Aufforderung der Bank -/

open Aufforderung in
/-- **Frage:** Das Gericht hat der Bank eine Aufforderung nach § 4 LiegTeilG zugestellt, am Dienstag, dem 13. Oktober 2026. Die Bank gibt ihren
    Einspruch am 12. November 2026 zur Post, er langt am 13. November 2026 bei Gericht ein. Ist er rechtzeitig?
    **Antwort:** Nein, im Modell nicht (Lesart zu § 6 Abs 2 Satz 2, eine Entscheidung dazu fand sich nicht): Die Frist beträgt 30 Tage ab Zustellung und endet am 12. November 2026; die Tage des Postenlaufes dürfen
    nicht abgerechnet werden (§ 6 Abs 2 LiegTeilG), maßgeblich ist das Einlangen bei Gericht (§ 7 Abs 1). Eine Wiedereinsetzung gibt es nicht. -/
theorem frage_einspruch_post :
    einspruchHemmt .offen ⟨2026, 10, 13⟩ ⟨2026, 11, 13⟩ = .nein ∧ einspruchHemmt .offen ⟨2026, 10, 13⟩ ⟨2026, 11, 12⟩ = .ja := by decide

open Aufforderung in
/-- **Frage:** Ein Servitutsrecht steht allen drei Miteigentümern der herrschenden Liegenschaft gemeinsam zu; zwei sind mit der
    lastenfreien Abschreibung einverstanden, einer widerspricht im Aufforderungsverfahren. Kann das Trennstück lastenfrei abgeschrieben werden?
    **Antwort:** Nein: Nach OGH RS0122077 reicht der Widerspruch eines einzelnen Mit- oder Wohnungseigentümers, die lastenfreie Abschreibung
    zur Gänze zu verhindern. -/
theorem frage_gemeinschaft : lastenfreiMoeglich [[false, true, false]] = false := by decide

/-! ## Der Ersatzanspruch -/

open Aufforderung in
/-- **Frage:** In einem Verfahren nach den §§ 15 ff LiegTeilG wurde ein Grundstück ohne Einvernehmen und ohne Enteignungsverfahren abgeschrieben.
    Der Eigentümer erfährt davon am 13. Dezember 2026, die Eintragung ist seit 1. Juni 2026 rechtskräftig, der Schaden ist am 1. Mai 2026
    entstanden. Ist der Ersatzanspruch nach § 20 Abs 2 LiegTeilG am 14. Dezember 2029 verjährt?
    **Antwort:** Ja, im Modell: Er verjährt in drei Jahren nach Ablauf des Tages, an dem der Schaden bekannt wurde, also mit Ablauf des 13.
    Dezember 2029 (ein Jahr nach der Rechtskraft wäre früher). Am 13. Dezember 2029 ist er noch nicht verjährt. -/
theorem frage_ersatz_verjaehrt :
    verjaehrt (some ⟨2026, 12, 13⟩) ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ false ⟨2029, 12, 14⟩ = true ∧
    verjaehrt (some ⟨2026, 12, 13⟩) ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ false ⟨2029, 12, 13⟩ = false := by decide

end AustrianLawLean.Fragen.Grundstuecksteilung
