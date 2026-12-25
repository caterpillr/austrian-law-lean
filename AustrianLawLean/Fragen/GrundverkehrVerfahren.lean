import AustrianLawLean.BglGVG.Verfahren
import AustrianLawLean.KGVG.Verfahren
import AustrianLawLean.NoeGVG.Verfahren
import AustrianLawLean.OoeGVG.Verfahren

/-!
# Fragen: Fristen und Versteigerung im Grundverkehr (Burgenland, Kärnten, Niederösterreich, Oberösterreich)

Beispielfragen an die Module `BglGVG/Verfahren`, `KGVG/Verfahren`, `NoeGVG/Verfahren` und `OoeGVG/Verfahren`. Die
Antworten gelten im Modell (siehe Dateikopf der Module) und für die heute geltende Fassung. Keine Rechtsauskunft. Siehe
README.
-/

namespace AustrianLawLean.Fragen.GrundverkehrVerfahren

open AustrianLawLean.Grundlagen.Wertung

/-! ## Burgenland -/

open AustrianLawLean.BglGVG.Verfahren in
/-- **Frage:** Ich habe am 12. Jänner 2026 einen Acker im Burgenland gekauft. Reicht es, wenn ich die Genehmigung am
    14. April 2026 beantrage?
    **Antwort:** Nein. Die drei Monate des § 28 Abs 2 enden am 12. April, einem Sonntag; selbst mit der Verschiebung auf Montag, den
    13. April, ist der 14. April zu spät. Der Kauf wird dadurch allein nicht unwirksam, das Versäumnis ist aber strafbar
    (§ 32 Abs 2). -/
theorem bgld_antrag_zu_spaet : binnenDreiMonaten ⟨2026, 1, 12⟩ ⟨2026, 4, 14⟩ = some .nein := by decide +kernel

open AustrianLawLean.BglGVG.Verfahren in
/-- **Frage:** Die Grundverkehrsbehörde im Burgenland hat fünf Monate nach meinem Antrag, den ich nach dem Zuschlag als
    Meistbietender gestellt habe, noch nicht entschieden. Darf sie die Genehmigung jetzt noch versagen? (Angenommen: Antrag am 2. März 2026 eingelangt, heute
    3. August 2026.)
    **Antwort:** Nein. Nach Ablauf von vier Monaten ab Einlangen ist eine Versagung nicht mehr zulässig (§ 21 Abs 3). -/
theorem bgld_versagung_zu_spaet : versagungZulaessig ⟨2026, 3, 2⟩ ⟨2026, 8, 3⟩ = some .nein := by decide +kernel

/-! ## Kärnten -/

open AustrianLawLean.KGVG.Verfahren in
/-- **Frage:** Für einen Acker in Kärnten biete ich als Eigentümer eines aufstockungsbedürftigen
    Nachbarbetriebs mit. Der
    Verkehrswert ist 100 000 Euro, der vereinbarte Kaufpreis 130 000 Euro. Muss ich den vollen Kaufpreis bieten?
    **Antwort:** Nein. Es genügt der um 10 vH erhöhte Verkehrswert, also 110 000 Euro (§ 10 Abs 2 lit l Z 1 K-GVG). -/
theorem ktn_preisgrenze : anbotPreisCent 10000000 13000000 = 11000000 := by decide

open AustrianLawLean.KGVG.Verfahren in
/-- **Frage:** Die Kärntner Grundverkehrsbehörde hat auf meinen Antrag zur neuen Versteigerung (eingelangt am 1. September
    2026, innerhalb der vier Wochen nach der Bekanntmachung eingebracht) bis 28. Oktober 2026 nicht entschieden. Gilt die Genehmigung als erteilt?
    **Antwort:** Ja. Die acht Wochen sind abgelaufen, die Genehmigung gilt als erteilt (§ 25 Abs 2). -/
theorem ktn_schweigen : giltAlsErteilt ⟨2026, 9, 1⟩ ⟨2026, 10, 28⟩ = some .ja := by decide +kernel

open AustrianLawLean.KGVG.Verfahren in
/-- **Frage:** Ich habe in Kärnten den vollständigen Antrag am 2. Februar 2026 eingebracht, und die Behörde hat bis
    4. August 2026 nicht entschieden. Gilt mein Kauf als genehmigt?
    **Antwort:** Ja. Nach sechs Monaten gilt das Rechtsgeschäft als genehmigt (§ 31 Abs 2). -/
theorem ktn_sechs_monate : giltAlsGenehmigt ⟨2026, 2, 2⟩ ⟨2026, 8, 4⟩ = some .ja := by decide +kernel

/-! ## Niederösterreich -/

open AustrianLawLean.NoeGVG.Verfahren in
/-- **Frage:** Wir sind seit neun vollendeten Jahren verheiratet; ich bin ausländische Person und kaufe von meinem Ehepartner eine
    Wohnung in Niederösterreich. Ist das nach § 18 Abs 1 Z 2 genehmigungsfrei? (Angenommen: keiner der anderen Fälle des
    § 18 Abs 1 liegt vor.)
    **Antwort:** Nein. Verlangt sind mindestens zehn Jahre Ehe. -/
theorem noe_ehe_neun_jahre : genehmigungsfrei18 ⟨false, some 9, false, none, ⟨2026, 6, 1⟩, false, false, false⟩ = false := by decide

open AustrianLawLean.NoeGVG.Verfahren in
/-- **Frage:** Niemand hat sich auf die Kundmachung als Interessent gemeldet, die Bezirksbauernkammer hat nicht Stellung
    genommen, und kein Grund spricht offensichtlich dagegen: Muss die Behörde in Niederösterreich meinen Kauf genehmigen?
    **Antwort:** Ja, wenn der Antrag auch sonst alle Voraussetzungen erfüllt, um die es in diesem Verfahren geht (§ 11 Abs 8). -/
theorem noe_ohne_meldung : nachEingang false false .nein = .genehmigen := by decide

/-! ## Oberösterreich -/

open AustrianLawLean.OoeGVG.Verfahren in
/-- **Frage:** Ich will meinem Sohn das Eigentum an einem Baugrundstück im oberösterreichischen Vorbehaltsgebiet als
    Freizeitwohnsitz übertragen. Ich bin seit neun Jahren Eigentümer. Ist das nach § 7 Abs 2 Z 2 ausgenommen?
    (Angenommen: kein Zweitwohnungsgebiet, keine fünfjährige Freizeitnutzung; mein Sohn ist naher Angehöriger.)
    **Antwort:** Nein. Beim Eigentum muss der Rechtsvorgänger zumindest die letzten zehn Jahre Eigentümer gewesen sein. Ob eine
    Genehmigung nach § 7 Abs 3 möglich ist, ist damit nicht gesagt. -/
theorem ooe_sohn_neun_jahre : ausgenommen ⟨false, true, true, 9, false⟩ = false := by decide

open AustrianLawLean.OoeGVG.Verfahren in
/-- **Frage:** Ich habe in Oberösterreich eine Auskunft, die die Grundverkehrsbehörde verlangt hat, nicht erteilt. Kann die
    Strafe 36 000 Euro erreichen?
    **Antwort:** Nein, wenn Sie damit nicht das Gesetz umgehen wollten (dann gilt § 35 Abs 1 Z 4). Für das bloße
    Nichterteilen einer Auskunft (Z 6) ist der Rahmen 3 600 Euro. -/
theorem ooe_auskunft : hoechststrafeEuro .auskunft = 3600 := by decide

end AustrianLawLean.Fragen.GrundverkehrVerfahren
