import AustrianLawLean.IKG.Genehmigungspflicht
import AustrianLawLean.DevG.Inlaender

/-!
# Fragen: Investitionskontrolle und Devisen

Beispielfragen an die Module zum Investitionskontrollgesetz (§§ 1 bis 5) und zum Devisengesetz (§ 1 Abs 1 Z 11).
Die Antworten gelten im Modell, mit den Annahmen, die im Dateikopf der Module stehen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Aussenwirtschaft

open AustrianLawLean.IKG.Genehmigungspflicht
open AustrianLawLean.DevG.Inlaender
open AustrianLawLean.Grundlagen

/-- **Frage:** Ein Investor aus den USA möchte 30 Prozent der Stimmrechte an einer Firma in Österreich mit 60 Beschäftigten
kaufen. Die Firma ist in einem Bereich der Anlage 1 zum Investitionskontrollgesetz tätig, aber nicht in Teil 1, und die
Vorschriften der EU stehen nicht entgegen. Brauche ich als Investor eine Genehmigung?
    **Antwort:** Ja. Ab 25 Prozent der Stimmrechte außerhalb von Teil 1 besteht die Genehmigungspflicht (§ 4 Z 2 IKG, § 2 Abs 1 Z 3 lit a). -/
theorem frage_ikg_dreissig_prozent : genehmigungspflicht beispielDreissig = .ja := beispiel_dreissig_pflichtig

/-- **Frage:** Ein Start-up in Österreich hat acht Beschäftigte und 1,5 Millionen Euro Umsatz. Ein Investor aus Kanada will 60 Prozent übernehmen.
Braucht es eine Genehmigung?
    **Antwort:** Nein. Ein Kleinstunternehmen mit weniger als zehn Beschäftigten und einem Umsatz oder einer Bilanzsumme unter zwei Millionen Euro ist von der Genehmigungspflicht ausgenommen (§ 2 Abs 2 IKG). -/
theorem frage_ikg_kleinstunternehmen :
    genehmigungspflicht { beispielDreissig with groesse := ⟨8, 150000000, 300000000⟩, erwerb := ⟨[6000], []⟩ } = .nein := by
  decide

/-- **Frage:** Ein Investor aus einem Drittstaat erwirbt in einem Vertrag 4 Prozent einer Firma in Österreich, die in Teil 1 der Anlage 1 tätig ist. Ein zweiter Investor
aus einem Drittstaat, den der erste kontrolliert, erwirbt im selben Vertrag 6 Prozent. Werden die Anteile zusammengerechnet?
    **Antwort:** Ja, wenn der erste Investor den zweiten tatsächlich kontrolliert, dann erreichen 10 Prozent die Schwelle von Teil 1 (§ 5 Abs 2 Z 1 IKG). Ist die Kontrolle nicht geklärt, ist es offen. Kaufen die beiden in getrennten Verträgen, zählen die Anteile nicht zusammen (OGH 1 Ob 87/26i). -/
theorem frage_ikg_zusammenrechnung :
    mindestanteilErreicht true ⟨[400], [⟨600, .ja, .nein, .nein, .nein⟩]⟩ = .ja ∧
    mindestanteilErreicht true ⟨[400], [⟨600, .offen, .nein, .nein, .nein⟩]⟩ = .offen := by
  decide

/-- **Frage:** Ich bin Ausländerin, ohne Wohnsitz in Österreich, und fange am 11. Jänner 2027 einen Aufenthalt in Wien an.
Ab wann gelte ich im Devisengesetz als Inländerin?
    **Antwort:** Ja, am 12. April 2027, wenn der Aufenthalt bis dahin dauert; am 11. April 2027 ist es noch nicht so weit (§ 1 Abs 1 Z 11 DevG; Lesart, siehe Modul). Andere Tage sind nicht nachgerechnet. -/
theorem frage_devg_inlaenderin :
    inlaender false (some ⟨2027, 1, 11⟩) ⟨2027, 4, 11⟩ = false ∧
    inlaender false (some ⟨2027, 1, 11⟩) ⟨2027, 4, 12⟩ = true :=
  inlaender_drei_monate_grenze

end AustrianLawLean.Fragen.Aussenwirtschaft
