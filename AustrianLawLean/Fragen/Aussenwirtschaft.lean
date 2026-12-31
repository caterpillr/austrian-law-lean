import AustrianLawLean.InvKG.Genehmigungspflicht
import AustrianLawLean.InvKG.Folgen
import AustrianLawLean.DevG.Meldepflicht

/-!
# Fragen: Investitionskontrolle und Meldungen an die Nationalbank

Beispielfragen an die Module zum Investitionskontrollgesetz und zur Meldeverordnung ZABIL 1/2022 (Devisengesetz 2004).
Die Antworten gelten mit den Annahmen, die im Dateikopf der Module stehen; insbesondere ohne Vereinbarung über die
gemeinsame Ausübung von Stimmrechten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Aussenwirtschaft

open AustrianLawLean.InvKG.Genehmigungspflicht
open AustrianLawLean.InvKG.Folgen
open AustrianLawLean.DevG.Meldepflicht
open AustrianLawLean.Grundlagen

/-- **Frage:** Sie sind US-Staatsangehörige oder US-Staatsangehöriger (ohne Pass eines Staates der EU, des EWR oder der
Schweiz), halten noch keine Anteile und wollen 30 Prozent der Stimmrechte an einer Firma in Österreich mit 60 Beschäftigten
kaufen. Die Firma ist in einem sensiblen Bereich tätig, aber nicht in einem besonders sensiblen, und Unions- und
Völkerrecht stehen nicht entgegen. Brauchen Sie eine Genehmigung?
    **Antwort:** Ja. Mit 30 Prozent erreichen Sie die Schwelle von 25 Prozent. Vor der Genehmigung dürfen Sie den Kauf nicht
durchführen; sonst drohen bis zu ein Jahr Freiheitsstrafe. Stellen Sie den Antrag unverzüglich nach Abschluss des Vertrags
(§§ 2, 4, 6, 7 und 25 InvKG). -/
theorem frage_invkg_dreissig_prozent :
    genehmigungspflicht beispielDreissig = .ja ∧ durchfuehrungVerboten .ja .offenNochKeinBescheid = .ja ∧
      antragNach false = .vertragsabschluss ∧
      gerichtsstrafe .ohneGenehmigungDurchfuehren true false false = some ⟨12, none⟩ := by decide

/-- **Frage:** Sie haben nur die kanadische Staatsbürgerschaft und wollen 60 Prozent eines Start-ups in Österreich übernehmen,
das acht Beschäftigte und 1,5 Millionen Euro Umsatz hat. Brauchen Sie eine Genehmigung?
    **Antwort:** Nein. Ein Unternehmen mit weniger als zehn Beschäftigten und einem Jahresumsatz oder einer Bilanzsumme
unter zwei Millionen Euro ist ausgenommen. Sie können den Kauf ohne Antrag durchführen (§ 2 Abs 2 InvKG). -/
theorem frage_invkg_kleinstunternehmen :
    genehmigungspflicht { beispielDreissig with groesse := ⟨8, 150000000, 300000000⟩, erwerb := ⟨0, [6000], [], false⟩ } = .nein := by
  decide

/-- **Frage:** Sie sind nur Staatsangehörige oder Staatsangehöriger eines Drittstaats, halten schon 22 Prozent einer Firma in
Österreich in einem sensiblen Bereich und kaufen 4 Prozent dazu. Zählt, was Sie schon haben?
    **Antwort:** Ja. Mit dem Zukauf überschreiten Sie 25 Prozent. Ist die Firma kein Kleinstunternehmen und steht Unions- und
Völkerrecht nicht entgegen, brauchen Sie eine Genehmigung. Stellen Sie den Antrag, bevor Sie den Zukauf durchführen
(§§ 2, 4, 5 und 6 InvKG). -/
theorem frage_invkg_vorbestand :
    genehmigungspflicht { beispielDreissig with erwerb := ⟨2200, [400], [], false⟩ } = .ja := by
  decide

/-- **Frage:** Sie sind nur Staatsangehörige oder Staatsangehöriger eines Drittstaats und kaufen 4 Prozent einer Firma in
Österreich in einem besonders sensiblen Bereich. Eine zweite ausländische Firma, die Sie beherrschen, hält schon 6 Prozent.
Werden die Anteile zusammengerechnet?
    **Antwort:** Ja. Die Anteile einer von Ihnen beherrschten ausländischen Person zählen mit, damit erreichen Sie mit dem Kauf
10 Prozent. Prüfen Sie vor dem Kauf auch die weiteren Voraussetzungen der Genehmigungspflicht (§§ 2, 4 und 5 InvKG). -/
theorem frage_invkg_zusammenrechnung :
    mindestanteilErreicht true ⟨0, [400], [⟨600, false, 0, .ja, .nein, .nein, .nein⟩], false⟩ = .ja := by
  decide

/-- **Frage:** Sie leben in Österreich und haben im März 2027 von einer Italienerin in Rom deren Wohnung dort um 150 000 Euro
gekauft. Müssen Sie das melden?
    **Antwort:** Ja. Ab 100 000 Euro melden Sie den Kauf an die Oesterreichische Nationalbank, bis 15. April 2027. Sonst droht
eine Geldstrafe bis 5 000 Euro (Meldeverordnung ZABIL 1/2022 §§ 19 bis 21, § 10 Devisengesetz 2004). -/
theorem frage_zabil_liegenschaft :
    liegenschaftMeldepflichtig true true 15000000 = true ∧ meldetermin 2027 3 = some ⟨2027, 4, 15⟩ ∧
      hoechststrafeEuro = 5000 := by decide +kernel

/-- **Frage:** Sie leben in Österreich und halten Wertpapiere um 6 Millionen Euro bei einer Bank in der Schweiz. Müssen Sie das
melden?
    **Antwort:** Ja. Wertpapiere, die nicht auf einem inländischen Depot liegen, sind ab zusammen 5 Millionen Euro je Quartal an
die Oesterreichische Nationalbank zu melden, bis zum 15. des Folgemonats, für das zweite Quartal 2027 also bis 15. Juli
(Meldeverordnung ZABIL 1/2022 §§ 31 bis 33). -/
theorem frage_zabil_wertpapiere :
    wertpapiereMeldepflichtig true 600000000 = true ∧ meldetermin 2027 6 = some ⟨2027, 7, 15⟩ := by decide +kernel

end AustrianLawLean.Fragen.Aussenwirtschaft
