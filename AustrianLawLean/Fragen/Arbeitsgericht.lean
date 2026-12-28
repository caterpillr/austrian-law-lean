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
    **Antwort:** Nein, in Österreich lässt sich das Gericht nicht schon im Voraus für alle künftigen Streitigkeiten festlegen. Hat Ihr Fall Auslandsbezug, etwa eine Arbeitgeberin in Deutschland, kann EU-Recht eine Klausel gelten lassen, die Ihnen ein zusätzliches Gericht gibt. Werden Sie vor dem vereinbarten Gericht geklagt, wenden Sie das sofort ein. -/
theorem frage_gerichtsstand_im_vertrag :
    Vereinbarungen9.oertlicheAenderung .nein .arbeit1bis3 .alleKuenftigen = .ausgeschlossen ∧
    Vereinbarungen9.oertlicheAenderung .nein .arbeit1bis3 (.einzelnerStreit true) ≠ .ausgeschlossen ∧
    Vereinbarungen9.sachlicheAenderung .nein = .ausgeschlossen ∧
    Vereinbarungen9.oertlicheAenderung .ja .arbeit1bis3 .alleKuenftigen = .offen ∧
    AustrianLawLean.JN.Zustaendigkeit.einlassungHeilt true false true false = true ∧
    AustrianLawLean.JN.Zustaendigkeit.einlassungHeilt true true true false = false := by
  decide

/-- **Frage:** Ihr Vertrag schickt jeden Streit mit dem Arbeitgeber vor ein Schiedsgericht. Müssen Sie dorthin?
    **Antwort:** Nein, in Österreich bindet Sie eine solche Klausel für künftige Streitigkeiten in der Regel nicht. Anders kann es sein, wenn Sie Geschäftsführerin, Geschäftsführer oder Vorstandsmitglied einer Kapitalgesellschaft sind und die Klausel ab 2003 vereinbart wurde. Auch dann müssen weitere Schutzregeln eingehalten sein. -/
theorem frage_schiedsklausel_im_vertrag :
    Vereinbarungen9.schiedsvereinbarung ⟨2026, 1, 1⟩ .nein (.schiedsgericht false) .arbeit1bis3 .sonst false = some .ausgeschlossen ∧
    Vereinbarungen9.schiedsvereinbarung ⟨2026, 1, 1⟩ .nein (.schiedsgericht false) .arbeit1bis3 .geschaeftsfuehrerOderVorstandKapitalgesellschaft false = some .nichtGeregelt ∧
    Vereinbarungen9.schiedsvereinbarung ⟨2026, 1, 1⟩ .nein (.schiedsgericht false) .arbeit1bis3 .sonst true = some .nichtGeregelt ∧
    Vereinbarungen9.schiedsvereinbarung ⟨2002, 1, 1⟩ .nein (.schiedsgericht false) .arbeit1bis3 .geschaeftsfuehrerOderVorstandKapitalgesellschaft false = some .ausgeschlossen := by
  decide

/-- **Frage:** Sie leben in Deutschland und bekommen eine österreichische Pension. Wo klagen Sie gegen einen Bescheid der Pensionsversicherung?
    **Antwort:** In Österreich beim Landesgericht Innsbruck, oder nach Ihrer Wahl in Feldkirch, Linz oder Salzburg. Voraussetzung ist, dass Sie in Österreich weder wohnen noch sich gewöhnlich aufhalten. -/
theorem frage_pension_aus_deutschland :
    Wohnsitzausland7.gerichte ⟨2026, 12, 28⟩ [.deutschland] = some (.lgInnsbruck, [.lgFeldkirch, .lgLinz, .lgSalzburg]) := by
  decide

/-- **Frage:** Fällt in Österreich über Ihre Klage aus der Arbeit ein einzelner Richter das Urteil erster Instanz?
    **Antwort:** Nein, in Österreich fällt es ein Senat aus einem Berufsrichter oder einer Berufsrichterin und zwei fachkundigen Laienrichtern. Manche Beschlüsse und den Vergleichsversuch darf der oder die Vorsitzende auch allein vornehmen. -/
theorem frage_einzelrichter :
    Senat10.senat .landesgericht = ⟨1, 2⟩ ∧
    Senat10.zulaessig ⟨2026, 12, 28⟩ .landesgericht .sachentscheidung = some [⟨1, 2⟩] ∧
    Senat10.zulaessig ⟨2026, 12, 28⟩ .landesgericht .vergleich = some [⟨1, 0⟩, ⟨1, 2⟩] := by
  decide

/-- **Frage:** Kann jede erwachsene Person fachkundige Laienrichterin oder Laienrichter am Arbeits- und Sozialgericht werden?
    **Antwort:** Nein, in Österreich darf nur gewählt werden, wer 24 und in der Regel noch nicht 65 ist, das Amt annehmen will und den Nationalrat wählen darf. Dazu müssen Sie zur Berufsgruppe gehören, für ihre Interessenvertretung arbeiten oder ihr in der letzten Amtszeit angehört haben und wegen der Pensionierung ausgeschieden sein. -/
theorem frage_laienrichter_werden :
    Laienrichter15.voraussetzungen24 ⟨2027, 1, 1⟩ Laienrichter15.musterBewerber = some .ja ∧
    Laienrichter15.voraussetzungen24 ⟨2027, 1, 1⟩
      { Laienrichter15.musterBewerber with geburt := ⟨2004, 6, 1⟩ } = some .nein ∧
    Laienrichter15.voraussetzungen24 ⟨2027, 1, 1⟩
      { Laienrichter15.musterBewerber with beruf := .nie } = some .nein := by
  decide +kernel

end AustrianLawLean.Fragen.Arbeitsgericht
