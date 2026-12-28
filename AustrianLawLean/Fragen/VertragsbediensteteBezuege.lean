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
/-- **Frage:** Ich habe in Niederösterreich nach dem Landes-Vertragsbedienstetengesetz einen befristeten Vertrag, der schon zweimal
verlängert wurde. Jetzt soll ich ein drittes Mal befristet verlängert werden. Bleibt das Verhältnis befristet?
**Antwort:** Nein. Wird es darüber hinaus fortgesetzt, gilt es als von Anfang an unbefristet (§ 7 Abs 4 NÖ LVBG). -/
theorem frage_noe_dritte_verlaengerung :
    art true false [⟨⟨2027, 1, 1⟩, ⟨2027, 3, 31⟩⟩, ⟨⟨2027, 4, 1⟩, ⟨2027, 6, 30⟩⟩, ⟨⟨2027, 7, 1⟩, ⟨2027, 9, 30⟩⟩] = .unbefristet := by
  decide

open AustrianLawLean.NOeLVBG.Aufnahme in
/-- **Frage:** Ich bin Vertragsbedienstete in Niederösterreich und mein befristeter Vertrag ist am 30. September 2026 ausgelaufen. Ich habe
im Jahr davor über eine Firma entschieden und will jetzt bei ihr anfangen. Verbietet mir das Gesetz das?
**Antwort:** Nein, nicht § 10 Abs 5 NÖ LVBG: Ein auf bestimmte Zeit eingegangenes Verhältnis, das endet, ist nach Abs 6 Z 5 ausgenommen. -/
theorem frage_noe_wechsel_befristet :
    untersagt { beispielWechsel with befristet := true } = some .nein := by decide

open AustrianLawLean.NOeLVBG.Geldleistungen in
/-- **Frage:** Wann muss mir als niederösterreichischem Vertragsbedienstetem das Monatsentgelt für Mai 2027 überwiesen sein, wenn der 15. ein
Samstag ist?
**Antwort:** Am Freitag, dem 14. Mai 2027, dem vorhergehenden Arbeitstag (§ 26 Abs 1 NÖ LVBG). -/
theorem frage_noe_mai :
    monatsentgeltTag 2027 5 none = some (Datum.toTag ⟨2027, 5, 14⟩) := by decide +kernel

open AustrianLawLean.NOeLVBG.Geldleistungen in
/-- **Frage:** Wann kommt 2027 in Niederösterreich die vierte Sonderzahlung für Vertragsbedienstete?
**Antwort:** Am Freitag, dem 12. November 2027. Fällig ist sie am 15. November, aber der ist nach diesem Gesetz Feiertag (§ 14a Abs 5),
und dann wird am vorhergehenden Arbeitstag gezahlt (§ 26 Abs 2 NÖ LVBG). -/
theorem frage_noe_viertes_quartal :
    sonderzahlungTag 2027 4 = some (Datum.toTag ⟨2027, 11, 12⟩) := by decide +kernel

open AustrianLawLean.NOeLVBG.Geldleistungen in
/-- **Frage:** Ich bin in Niederösterreich wegen einer Krankheit seit genau 28 Tagen nicht im Dienst. Ruht meine pauschalierte
Mehrdienstleistungsentschädigung schon?
**Antwort:** Nein, am 28. Tag noch nicht. Sie ruht ab dem 29. Tag (vier Wochen nach dem Eintritt, § 25 Abs 4 NÖ LVBG, als Lesart).
-/
theorem frage_noe_ruhen :
    ruht none ⟨1000, 1100, false, false⟩ 1027 = some false ∧ ruht none ⟨1000, 1100, false, false⟩ 1028 = some true := ⟨rfl, rfl⟩

open AustrianLawLean.NOeLVBG.Vorrueckung in
/-- **Frage:** Ich erfülle als niederösterreichische Vertragsbedienstete die Zeit für die nächste Vorrückung am 1. April 2027. Bekomme ich die
höhere Stufe schon vor diesem Tag?
**Antwort:** Ja, ab dem 1. Jänner 2027, also rückwirkend (§ 29 Abs 3 NÖ LVBG); läge der Tag am 2. April, erst ab dem 1. Juli. -/
theorem frage_noe_vorrueckung :
    vorrueckungsTermin ⟨2027, 4, 1⟩ = some ⟨2027, 1, 1⟩ ∧ vorrueckungsTermin ⟨2027, 4, 2⟩ = some ⟨2027, 7, 1⟩ := by decide

open AustrianLawLean.NOeLVBG.Vorrueckung in
/-- **Frage:** Kann mich das Land Niederösterreich bei einer außerordentlichen Vorrückung gleich um vier Entlohnungsstufen höher reihen?
**Antwort:** Nein, höchstens um drei (§ 30 Abs 2 NÖ LVBG). -/
theorem frage_noe_vier_stufen :
    ausserordentlichImRahmen 4 ⟨2027, 7, 1⟩ = false := by decide

open AustrianLawLean.NOeLVBG.Sonderurlaub in
/-- **Frage:** Ich habe ein Kind unter 18 und arbeite in Niederösterreich 40 Stunden. Muss mir das Land die Arbeitszeit auf 20 Stunden
herabsetzen, wenn ich das beantrage?
**Antwort:** Ja. Bei Sorge für ein minderjähriges Kind ist die Freistellung bis auf die Hälfte zu gewähren (§ 27 Abs 1 NÖ LVBG). -/
theorem frage_noe_teilzeit :
    lage ⟨40, 20, true, .offen, .offen⟩ = some .zuGewaehren := by decide

open AustrianLawLean.NOeLVBG.Sonderurlaub in
/-- **Frage:** Mein Kind kommt voraussichtlich am 15. Juni 2027 zur Welt. Reicht es, wenn ich dem Land Niederösterreich am 16. April 2027 sage,
dass ich Frühkarenz nehmen will?
**Antwort:** Die Frist ist dann versäumt: Die Absicht ist spätestens zwei Monate vor dem Geburtstermin bekanntzugeben, also
spätestens am 15. April (§ 49 Abs 6 NÖ LVBG). Ob der Anspruch damit verloren ist, sagt das Gesetz nicht. -/
theorem frage_noe_fruehkarenz :
    absichtRechtzeitig Fristende.argKalender ⟨2027, 6, 15⟩ ⟨2027, 4, 16⟩ = some .nein := by decide +kernel

end AustrianLawLean.Fragen.VertragsbediensteteBezuege
