import AustrianLawLean.ASGG.Laienrichter15
import AustrianLawLean.ASGG.Senat10
import AustrianLawLean.ASGG.Vereinbarungen9
import AustrianLawLean.ASGG.Wohnsitzausland7

/-!
# Fragen: Gericht, Vertrag und Senat in Arbeits- und Sozialrechtssachen (§§ 7, 9 bis 11b, 24 ASGG)

Beispielfragen zum Arbeits- und Sozialgericht. Die Antworten gelten im Modell (siehe die fünf ASGG-Module) und für die am 28. Dezember 2026 geltende Fassung.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Arbeitsgericht

open AustrianLawLean.ASGG
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- **Frage:** In Ihrem Arbeitsvertrag steht, dass für alle Streitigkeiten nur ein bestimmtes Gericht zuständig ist. Gilt das?
    **Antwort:** Nein. Die örtliche Zuständigkeit können Sie nur für einen bestimmten einzelnen Rechtsstreit vereinbaren, nicht im Voraus für alle künftigen (§ 9 Abs 1 ASGG). Die sachliche Zuständigkeit können Sie gar nicht ändern. Ausnahmen aus Völkerrecht oder besonderen Gesetzen sind möglich (§ 9 Abs 3 ASGG). -/
theorem frage_gerichtsstand_im_vertrag :
    Vereinbarungen9.oertlicheAenderung .nein .arbeit1bis3 .alleKuenftigen = .ausgeschlossen ∧
    Vereinbarungen9.oertlicheAenderung .nein .arbeit1bis3 (.einzelnerStreit true) ≠ .ausgeschlossen ∧
    Vereinbarungen9.sachlicheAenderung .nein = .ausgeschlossen := by
  decide

/-- **Frage:** Ihr Vertrag schickt jeden Streit mit dem Arbeitgeber vor ein Schiedsgericht. Müssen Sie dorthin?
    **Antwort:** Nein, außer Sie sind Geschäftsführer oder Vorstand einer Kapitalgesellschaft. Sonst ist eine Schiedsvereinbarung in Arbeitsrechtssachen nur für schon entstandene Streitigkeiten wirksam (§ 9 Abs 2 ASGG). Für Geschäftsführer und Vorstände gilt die Ausnahme für Vereinbarungen ab 2003; weitere Schranken bleiben (§ 618 ZPO). -/
theorem frage_schiedsklausel_im_vertrag :
    Vereinbarungen9.schiedsvereinbarung ⟨2026, 1, 1⟩ .nein (.schiedsgericht false) .arbeit1bis3 .sonst false = some .ausgeschlossen ∧
    Vereinbarungen9.schiedsvereinbarung ⟨2026, 1, 1⟩ .nein (.schiedsgericht false) .arbeit1bis3 .geschaeftsfuehrerOderVorstandKapitalgesellschaft false = some .nichtGeregelt ∧
    Vereinbarungen9.schiedsvereinbarung ⟨2026, 1, 1⟩ .nein (.schiedsgericht false) .arbeit1bis3 .sonst true = some .nichtGeregelt ∧
    Vereinbarungen9.schiedsvereinbarung ⟨2002, 1, 1⟩ .nein (.schiedsgericht false) .arbeit1bis3 .geschaeftsfuehrerOderVorstandKapitalgesellschaft false = some .ausgeschlossen := by
  decide

/-- **Frage:** Sie leben in Deutschland und bekommen eine österreichische Pension. Wo klagen Sie gegen einen Bescheid der Pensionsversicherung?
    **Antwort:** Beim Landesgericht Innsbruck, oder nach Ihrer Wahl in Feldkirch, Linz oder Salzburg, alle in Österreich (§ 7 Abs 2 Z 1 ASGG). Voraussetzung ist, dass Sie in Österreich weder Wohnsitz noch gewöhnlichen Aufenthalt haben. -/
theorem frage_pension_aus_deutschland :
    Wohnsitzausland7.gerichte ⟨2026, 12, 28⟩ [.deutschland] = some (.lgInnsbruck, [.lgFeldkirch, .lgLinz, .lgSalzburg]) := by
  decide

/-- **Frage:** Entscheidet über Ihre Klage aus der Arbeit ein einzelner Richter?
    **Antwort:** Nein, das Urteil erster Instanz fällt ein Senat aus einem Richter und zwei fachkundigen Laienrichtern (§ 11 Abs 1 ASGG). Manche Beschlüsse und den Vergleichsversuch darf der Vorsitzende auch allein vornehmen (§ 11a Abs 1 ASGG). -/
theorem frage_einzelrichter :
    Senat10.senat .landesgericht = ⟨1, 2⟩ ∧ Senat10.zulaessig .landesgericht .sachentscheidung = [⟨1, 2⟩] ∧
    Senat10.zulaessig .landesgericht .vergleich = [⟨1, 0⟩, ⟨1, 2⟩] := by
  decide

/-- **Frage:** Kann jede erwachsene Person fachkundige Laienrichterin oder Laienrichter am Arbeits- und Sozialgericht werden?
    **Antwort:** Nein. Gewählt werden darf nur, wer 24 und in der Regel noch nicht 65 ist, das Amt annehmen will, zur Berufsgruppe gehört (oder für ihre Interessenvertretung tätig ist oder in der letzten Amtszeit in Pension ging) und das Wahlrecht zum Nationalrat hat (§ 24 ASGG). -/
theorem frage_laienrichter_werden :
    Laienrichter15.voraussetzungen24 ⟨2027, 1, 1⟩ Laienrichter15.amtszeit2022 Laienrichter15.musterBewerber = some .ja ∧
    Laienrichter15.voraussetzungen24 ⟨2027, 1, 1⟩ Laienrichter15.amtszeit2022
      { Laienrichter15.musterBewerber with geburt := ⟨2004, 6, 1⟩ } = some .nein ∧
    Laienrichter15.voraussetzungen24 ⟨2027, 1, 1⟩ Laienrichter15.amtszeit2022
      { Laienrichter15.musterBewerber with beruf := .nie } = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.Arbeitsgericht
