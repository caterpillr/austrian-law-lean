import AustrianLawLean.TirWFG.Ansuchen
import AustrianLawLean.TirWFG.Mietzins
import AustrianLawLean.TirWFG.Sanierungsmiete

/-!
# Fragen zur Tiroler Wohnbauförderung: Ansuchen, Baubeginn, Miete

Tiroler Wohnbauförderungsgesetz 1991 in der Fassung vom 29. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirWFGMiete

open AustrianLawLean.TirWFG
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie haben in Tirol mit dem Bau Ihres Mehrparteienhauses schon begonnen. Können Sie dafür noch um einen Förderungskredit ansuchen?
**Antwort:** Nein, in Tirol müssen Sie um Kredite und Zuschüsse für die Errichtung vor dem Baubeginn ansuchen (§ 19 Abs 3). -/
theorem frage_nach_baubeginn :
    Ansuchen.ansuchenRechtzeitig ⟨2026, 5, 5⟩ (.errichtung ⟨2026, 5, 4⟩) = some .nein := by decide

/-- **Frage:** Sie haben in Tirol eine neu gebaute Wohnung als Erste gekauft. Können Sie den Förderungskredit auch noch danach beantragen?
**Antwort:** Ja, wenn das Land Tirol zustimmt, und spätestens sechs Monate nach dem Erwerb (§ 19 Abs 3). -/
theorem frage_nach_erwerb :
    Ansuchen.ansuchenRechtzeitig ⟨2026, 8, 3⟩ (.erwerb ⟨2026, 4, 3⟩ true) = some .ja ∧
    Ansuchen.ansuchenRechtzeitig ⟨2026, 10, 6⟩ (.erwerb ⟨2026, 4, 3⟩ true) = some .nein := by decide

/-- **Frage:** Sie wollen in Tirol mit dem Bau beginnen, bevor die Förderung zugesichert ist. Dürfen Sie das?
**Antwort:** Ja, wenn das Land Tirol zustimmt oder wenn Sie zu den Fällen gehören, in denen Sie auch nachträglich ansuchen dürfen (§ 21 Abs 1). Sind Sie eine natürliche Person, erfüllen alle Fördervoraussetzungen und lassen die Aufsicht des Landes zu, muss das Land zustimmen; ersuchen Sie um die Zustimmung vor dem Baubeginn (§ 21 Abs 2). -/
theorem frage_tirwfgmiete_vorzeitiger_baubeginn :
    Ansuchen.baubeginnOhneZusicherung ⟨2026, 5, 4⟩ true false = some true ∧
    Ansuchen.baubeginnOhneZusicherung ⟨2026, 5, 4⟩ false true = some true ∧
    Ansuchen.baubeginnOhneZusicherung ⟨2026, 5, 4⟩ false false = some false := by decide

/-- **Frage:** Ihre geförderte Mietwohnung in Tirol wird neu vermietet. Darf der Vermieter den Zins wie bisher aus den Kosten berechnen?
**Antwort:** Nein, bei Neuvermietung richtet sich der zulässige Zins in Tirol nach § 46 des Mietrechtsgesetzes. Für gemeinnützige Wohnungen gilt deren eigenes Gesetz (§ 27 Abs 3 und 7). -/
theorem frage_neuvermietung :
    Mietzins.hauptmietzins { Mietzins.musterLage with neuvermietungOderEintritt := true } = .mrg46 := by decide +kernel

/-- **Frage:** Sie wohnen in Tirol in einer Wohnung, deren Haus 2015 gefördert wurde. Darf der Vermieter 6 % der Grundkosten je Jahr ansetzen?
**Antwort:** Nein, in Tirol sind bei ab Juli 2012 geförderten Vorhaben höchstens 3 % der angemessenen Grundkosten erlaubt. Anderes gilt bei einem Baurecht, bei gemeinnützigen Wohnungen und bei einer Neuvermietung (§ 27 Abs 1, 3 und 7). -/
theorem frage_grundkosten_2015 :
    Mietzins.grundkostenGrenze ⟨2026, 6, 1⟩ ⟨2015, 3, 1⟩ none = some ⟨3, .angemesseneGrundkosten⟩ := by decide

/-- **Frage:** Ihr Vermieter in Tirol will nach einer geförderten Sanierung die Miete erhöhen. Sechs von acht Mietern stimmen zu. Sind Sie gebunden?
**Antwort:** Ja, wenn die Sanierung gefördert wurde, zu den in § 2 Abs 8 lit a bis e genannten Arten gehört, gemeinsame Teile des Hauses betrifft und
alle Mieter nach der Aufteilung der Gesamtkosten belastet werden (§ 28 Abs 2) und die Vereinbarung erst nach der Prüfung des
Förderungsbegehrens durch das Land geschlossen wurde (OGH RS0133478). Ob die Erhöhung nur das Nötige verlangt, entscheidet auf Antrag eines Mieters die
Schlichtungsstelle oder das ordentliche Gericht (§ 28 Abs 4). -/
theorem frage_drei_viertel : Sanierungsmiete.alleGebunden Sanierungsmiete.musterVereinbarung = some true := by decide

end AustrianLawLean.Fragen.TirWFGMiete
