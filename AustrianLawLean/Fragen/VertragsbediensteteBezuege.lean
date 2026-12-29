import AustrianLawLean.NOeLVBG.Aufnahme
import AustrianLawLean.NOeLVBG.Geldleistungen
import AustrianLawLean.NOeLVBG.Vorrueckung
import AustrianLawLean.NOeLVBG.Sonderurlaub

/-!
# Fragen: Niederösterreichische Landes-Vertragsbedienstete (Aufnahme, Bezüge, Vorrückung, Freistellung)

Beispielfragen an die Module `NOeLVBG.Aufnahme`, `NOeLVBG.Geldleistungen`, `NOeLVBG.Vorrueckung` und `NOeLVBG.Sonderurlaub`. Die Antworten gelten
im Modell und nur für Dienstverhältnisse, auf die das NÖ Landes-Vertragsbedienstetengesetz anzuwenden ist (nicht für Beschäftigte nach dem
NÖ Landes-Bedienstetengesetz und nicht für Vertragslehrpersonen, § 69 Abs 2 NÖ LVBG). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VertragsbediensteteBezuege

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen (Datum)

open AustrianLawLean.NOeLVBG.Aufnahme in
/-- **Frage:** Sie haben in Niederösterreich als Vertragsbedienstete oder Vertragsbediensteter einen befristeten Vertrag, der schon zweimal verlängert wurde. Bleibt er befristet, wenn er ein drittes Mal befristet verlängert wird?
    **Antwort:** Nein. Wird das Verhältnis darüber hinaus fortgesetzt, gilt es als von Anfang an unbefristet (§ 7 Abs 4 NÖ LVBG). -/
theorem frage_noe_dritte_verlaengerung :
    art true false [⟨⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 4, 1⟩, ⟨2027, 6, 30⟩⟩, ⟨⟨2027, 7, 1⟩, ⟨2027, 9, 30⟩⟩] = .unbefristet := by
  decide

open AustrianLawLean.NOeLVBG.Aufnahme in
/-- **Frage:** Ihr befristeter Vertrag beim Land Niederösterreich ist am 30. September 2026 ausgelaufen, und Sie wollen zu einer Firma, über die Sie im Jahr davor entschieden haben. Verbietet Ihnen das Gesetz das?
    **Antwort:** Nein. Ein befristetes Verhältnis, das endet, ist von diesem Verbot ausgenommen (§ 10 Abs 6 Z 5 NÖ LVBG). -/
theorem frage_noe_wechsel_befristet :
    untersagt { beispielWechsel with befristet := true } = some .nein := by decide

open AustrianLawLean.NOeLVBG.Geldleistungen in
/-- **Frage:** Sie sind beim Land Niederösterreich Vertragsbedienstete oder Vertragsbediensteter. Wann muss Ihr Entgelt für Mai 2027 überwiesen sein, wenn der 15. ein Samstag ist?
    **Antwort:** Am Freitag, dem 14. Mai 2027, dem Arbeitstag davor (§ 26 Abs 1 NÖ LVBG). -/
theorem frage_noe_mai :
    monatsentgeltTag 2027 5 none = some (Datum.toTag ⟨2027, 5, 14⟩) := by decide +kernel

open AustrianLawLean.NOeLVBG.Geldleistungen in
/-- **Frage:** Wann bekommen Sie beim Land Niederösterreich 2027 die vierte Sonderzahlung?
    **Antwort:** Am Freitag, dem 12. November 2027. Fällig wäre sie am 15. November, der ist aber nach diesem Gesetz ein Feiertag (§§ 14a Abs 5, 26 Abs 2 NÖ LVBG). -/
theorem frage_noe_viertes_quartal :
    sonderzahlungTag 2027 4 = some (Datum.toTag ⟨2027, 11, 12⟩) := by decide +kernel

open AustrianLawLean.NOeLVBG.Geldleistungen in
/-- **Frage:** Sie sind beim Land Niederösterreich wegen Krankheit seit genau 28 Tagen nicht im Dienst. Ruht Ihre pauschalierte Mehrdienstleistungsentschädigung schon?
    **Antwort:** Nein. Sie ruht erst ab dem 29. Tag, also vier Wochen nach Beginn der Verhinderung (§ 25 Abs 4 NÖ LVBG). Diese Zählung ist eine Auslegung. -/
theorem frage_noe_ruhen :
    ruht none ⟨ruhtBasis + 1000, ruhtBasis + 1100, false, false⟩ (ruhtBasis + 1027) = some false ∧
    ruht none ⟨ruhtBasis + 1000, ruhtBasis + 1100, false, false⟩ (ruhtBasis + 1028) = some true := by decide +kernel

open AustrianLawLean.NOeLVBG.Vorrueckung in
/-- **Frage:** Sie erfüllen beim Land Niederösterreich die Zeit für die nächste Vorrückung am 1. April 2027. Bekommen Sie die höhere Stufe schon früher?
    **Antwort:** Ja, rückwirkend ab dem 1. Jänner 2027 (§ 29 Abs 3 NÖ LVBG). Läge der Tag am 2. April, erst ab dem 1. Juli. -/
theorem frage_noe_vorrueckung :
    vorrueckungsTermin ⟨2027, 4, 1⟩ = some ⟨2027, 1, 1⟩ ∧ vorrueckungsTermin ⟨2027, 4, 2⟩ = some ⟨2027, 7, 1⟩ := by decide

open AustrianLawLean.NOeLVBG.Vorrueckung in
/-- **Frage:** Kann Sie das Land Niederösterreich bei einer außerordentlichen Vorrückung gleich um vier Entlohnungsstufen höher reihen?
    **Antwort:** Nein, höchstens um drei (§ 30 Abs 2 NÖ LVBG). -/
theorem frage_noe_vier_stufen :
    ausserordentlichImRahmen 4 ⟨2027, 7, 1⟩ = false := by decide

open AustrianLawLean.NOeLVBG.Sonderurlaub in
/-- **Frage:** Sie arbeiten beim Land Niederösterreich 40 Stunden und haben ein Kind unter 18. Muss Ihnen das Land die Arbeitszeit auf 20 Stunden herabsetzen, wenn Sie das beantragen?
    **Antwort:** Ja. Bei Sorge für ein minderjähriges Kind ist die Freistellung bis auf die Hälfte zu gewähren (§ 27 Abs 1 NÖ LVBG). -/
theorem frage_noe_teilzeit :
    lage ⟨40, 20, true, .offen, .offen⟩ = some .zuGewaehren := by decide

open AustrianLawLean.NOeLVBG.Sonderurlaub in
/-- **Frage:** Ihr Kind soll am 15. Juni 2027 zur Welt kommen. Reicht es, wenn Sie dem Land Niederösterreich am 16. April 2027 sagen, dass Sie Frühkarenz nehmen wollen?
    **Antwort:** Nein, die Frist ist dann versäumt. Sie müssen die Absicht spätestens zwei Monate vor dem Geburtstermin bekanntgeben, also bis 15. April (§ 49 Abs 6 NÖ LVBG). Ob Sie damit den Anspruch verlieren, sagt das Gesetz nicht. -/
theorem frage_noe_fruehkarenz :
    absichtRechtzeitig Fristende.argKalender ⟨2027, 6, 15⟩ ⟨2027, 4, 16⟩ = some .nein := by decide +kernel

end AustrianLawLean.Fragen.VertragsbediensteteBezuege
