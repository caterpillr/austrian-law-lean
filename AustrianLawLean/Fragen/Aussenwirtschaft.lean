import AustrianLawLean.InvKG.Genehmigungspflicht
import AustrianLawLean.DevG.Inlaender

/-!
# Fragen: Investitionskontrolle und Devisen

Beispielfragen an die Module zum Investitionskontrollgesetz (§§ 1 bis 5) und zum Devisengesetz (§ 1 Abs 1 Z 11).
Die Antworten gelten mit den Annahmen, die im Dateikopf der Module stehen; insbesondere ohne Vereinbarung über die
gemeinsame Ausübung von Stimmrechten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Aussenwirtschaft

open AustrianLawLean.InvKG.Genehmigungspflicht
open AustrianLawLean.DevG.Inlaender
open AustrianLawLean.Grundlagen

/-- **Frage:** Sie sind US-Staatsangehörige oder US-Staatsangehöriger (ohne Pass eines Staates der EU, des EWR oder der
Schweiz), halten noch keine Anteile und wollen 30 Prozent der Stimmrechte an einer Firma in Österreich mit 60 Beschäftigten
kaufen. Die Firma ist in einem sensiblen Bereich tätig, aber nicht in einem besonders sensiblen, und Unions- und
Völkerrecht stehen nicht entgegen. Brauchen Sie eine Genehmigung?
    **Antwort:** Ja. Als Investor aus einem Drittstaat erreichen Sie mit 30 Prozent die Schwelle von 25 Prozent. Die Firma ist
kein Kleinstunternehmen, und Unions- und Völkerrecht stehen nicht entgegen (§§ 2 und 4 InvKG). -/
theorem frage_invkg_dreissig_prozent : genehmigungspflicht beispielDreissig = .ja := beispiel_dreissig_pflichtig

/-- **Frage:** Sie haben nur die kanadische Staatsbürgerschaft und wollen 60 Prozent eines Start-ups in Österreich übernehmen, das acht Beschäftigte und 1,5 Millionen Euro Umsatz hat. Brauchen Sie eine Genehmigung?
    **Antwort:** Nein. Ein Unternehmen mit weniger als zehn Beschäftigten und einem Jahresumsatz oder einer Bilanzsumme
unter zwei Millionen Euro ist ausgenommen (§ 2 Abs 2 InvKG). -/
theorem frage_invkg_kleinstunternehmen :
    genehmigungspflicht { beispielDreissig with groesse := ⟨8, 150000000, 300000000⟩, erwerb := ⟨0, [6000], [], false⟩ } = .nein := by
  decide

/-- **Frage:** Sie sind nur Staatsangehörige oder Staatsangehöriger eines Drittstaats, halten schon 22 Prozent einer Firma in Österreich in einem sensiblen
Bereich und kaufen 4 Prozent dazu. Zählt, was Sie schon haben?
    **Antwort:** Ja. Mit dem Zukauf überschreiten Sie 25 Prozent, dafür brauchen Sie eine Genehmigung, wenn die Firma kein
Kleinstunternehmen ist und Unions- und Völkerrecht nicht entgegenstehen (§§ 2, 4 und 5 InvKG). -/
theorem frage_invkg_vorbestand :
    genehmigungspflicht { beispielDreissig with erwerb := ⟨2200, [400], [], false⟩ } = .ja := by
  decide

/-- **Frage:** Sie sind nur Staatsangehörige oder Staatsangehöriger eines Drittstaats und kaufen 4 Prozent einer Firma in Österreich in einem besonders sensiblen
Bereich. Eine zweite ausländische Firma, die Sie beherrschen, hält schon 6 Prozent. Werden die Anteile
zusammengerechnet?
    **Antwort:** Ja. Die Anteile einer von Ihnen beherrschten ausländischen Person zählen mit, damit erreichen Sie mit
dem Kauf 10 Prozent (§§ 4 und 5 InvKG). -/
theorem frage_invkg_zusammenrechnung :
    mindestanteilErreicht true ⟨0, [400], [⟨600, false, 0, .ja, .nein, .nein, .nein⟩], false⟩ = .ja := by
  decide

/-- **Frage:** Sie haben keinen Wohnsitz in Österreich und beginnen am 11. Jänner 2027 einen Aufenthalt in Wien, der länger
dauern soll. Gelten Sie nach dem Devisengesetz schon am 11. April 2027 als Inländer?
    **Antwort:** Das ist offen, weil das Gesetz nicht sagt, ob die geplante Dauer schon zählt. Zählt man die drei Monate nach
Kalendermonaten (Annahme), sind Sie am 12. April 2027 länger als drei Monate hier und damit Inländer (§ 1 Abs 1 Z 11 DevG). -/
theorem frage_devg_inlaender :
    inlaender false (some ⟨2027, 1, 11⟩) .ja ⟨2027, 4, 11⟩ = .offen ∧
    inlaender false (some ⟨2027, 1, 11⟩) .ja ⟨2027, 4, 12⟩ = .ja :=
  inlaender_drei_monate_grenze

end AustrianLawLean.Fragen.Aussenwirtschaft
