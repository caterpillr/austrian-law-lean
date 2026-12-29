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

/-- **Frage:** Sie haben in Tirol mit dem Bau Ihres Mehrparteienhauses schon begonnen. Können Sie die Wohnbauförderung noch beantragen?
**Antwort:** Nein, in Tirol müssen Sie das Ansuchen dafür vor dem Baubeginn einbringen (§ 19 Abs 3). -/
theorem frage_nach_baubeginn :
    Ansuchen.ansuchenRechtzeitig ⟨2026, 5, 5⟩ (.errichtung ⟨2026, 5, 4⟩) = some .nein := by decide

/-- **Frage:** Sie haben in Tirol eine Wohnung gekauft. Können Sie die Förderung auch noch danach beantragen?
**Antwort:** Ja, wenn das Land Tirol zustimmt, und spätestens sechs Monate nach dem Erwerb (§ 19 Abs 3). -/
theorem frage_nach_erwerb :
    Ansuchen.ansuchenRechtzeitig ⟨2026, 8, 3⟩ (.erwerb ⟨2026, 4, 3⟩ true) = some .ja ∧
    Ansuchen.ansuchenRechtzeitig ⟨2026, 10, 6⟩ (.erwerb ⟨2026, 4, 3⟩ true) = some .nein := by decide

/-- **Frage:** Sie wollen in Tirol mit dem Bau beginnen, bevor die Förderung zugesichert ist. Dürfen Sie das?
**Antwort:** Ja, mit Zustimmung des Landes Tirol oder in den Fällen, in denen Sie das Ansuchen auch nachträglich einbringen dürfen (§ 21 Abs 1). -/
theorem frage_tirwfgmiete_vorzeitiger_baubeginn :
    Ansuchen.baubeginnOhneZusicherung ⟨2026, 5, 4⟩ true false = some true ∧
    Ansuchen.baubeginnOhneZusicherung ⟨2026, 5, 4⟩ false false = some false := by decide

/-- **Frage:** Ihre geförderte Mietwohnung in Tirol wird neu vermietet. Darf der Vermieter den Zins wie bisher aus den Kosten berechnen?
**Antwort:** Nein, bei Neuvermietung richtet sich der zulässige Zins in Tirol nach § 46 des Mietrechtsgesetzes (§ 27 Abs 3). -/
theorem frage_neuvermietung :
    Mietzins.hauptmietzins { Mietzins.musterLage with neuvermietungOderEintritt := true } = .mrg46 := by decide +kernel

/-- **Frage:** Sie wohnen in Tirol in einer Wohnung, deren Haus 2015 gefördert wurde. Darf der Vermieter 6 % der Grundkosten je Jahr ansetzen?
**Antwort:** Nein, in Tirol sind bei ab Juli 2012 geförderten Vorhaben höchstens 3 % der angemessenen Grundkosten erlaubt (§ 27 Abs 1). -/
theorem frage_grundkosten_2015 :
    Mietzins.grundkostenGrenze ⟨2026, 6, 1⟩ ⟨2015, 3, 1⟩ none = some ⟨3, .angemesseneGrundkosten⟩ := by decide

/-- **Frage:** Ihr Vermieter in Tirol will nach einer geförderten Sanierung die Miete erhöhen. Sechs von acht Mietern stimmen zu. Sind Sie gebunden?
**Antwort:** Ja, wenn die Arbeiten an gemeinsamen Teilen des Hauses eine der im Gesetz genannten Sanierungen sind und alle nach dem Schlüssel
der Gesamtkosten zahlen (§ 28 Abs 2). -/
theorem frage_drei_viertel : Sanierungsmiete.alleGebunden Sanierungsmiete.musterVereinbarung = some true := by decide

end AustrianLawLean.Fragen.TirWFGMiete
