import AustrianLawLean.TKJHG.JungeErwachsene
import AustrianLawLean.StKJHG.JungeErwachsene

/-!
# Fragen: Hilfen für junge Erwachsene in Tirol und der Steiermark

Beispielfragen an die Module `TKJHG/JungeErwachsene` und `StKJHG/JungeErwachsene`. Die Antworten gelten im Modell und nur
für die Eingaben, die dort genannt sind (siehe Dateikopf der Module: Lesarten, Geltungsbeginn, nicht Modelliertes).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JungeErwachsene2

open AustrianLawLean.Grundlagen
open AustrianLawLean.TKJHG.JungeErwachsene
open AustrianLawLean.StKJHG.JungeErwachsene

/-- **Frage:** Bekomme ich in Tirol nach dem 18. Geburtstag weiter Hilfe?
**Antwort:** Offen. Sie können sie bekommen, einen Anspruch nennt das Gesetz nicht: Die Erziehungshilfe kann fortgesetzt oder
direkt anschließend neu gewährt werden, wenn Sie einverstanden sind und es nötig ist, um Erreichtes abzusichern; höchstens bis
21. Voraussetzung ist, dass Sie in Tirol Ihren Hauptwohnsitz (sonst den gewöhnlichen Aufenthalt) haben. Wenden Sie sich an die
Kinder- und Jugendhilfe (Bezirkshauptmannschaft, in Innsbruck Stadtmagistrat). Beratung kann es bis 24 geben, wenn sie für den
Schritt aus der vollen Erziehung in die Selbständigkeit nötig ist (§ 4 Abs 5, § 5 Abs 1, 3 und 4 TKJHG). -/
theorem frage_tirol_weiter_hilfe :
    leistungMoeglich { alter := 19, weg := .fortsetzung, einverstaendnis := true, notwendig := .ja, lebenssituation := .ja }
      = some .ja ∧
    leistungMoeglich { alter := 19, weg := .fortsetzung, einverstaendnis := true, notwendig := .offen, lebenssituation := .ja }
      = some .offen := by
  decide

/-- **Frage:** Bekomme ich in der Steiermark nach dem 18. Geburtstag weiter Hilfe?
**Antwort:** Offen. Sie können sie bekommen, einen Anspruch haben Sie nicht: Die Behörde entscheidet nach Ermessen (VwGH Ra
2024/11/0149). Voraussetzung ist, dass Sie beim 18. Geburtstag schon Erziehungshilfe hatten, zustimmen und die Hilfe dringend
notwendig ist; höchstens bis 21. Sie müssen in der Steiermark Ihren Hauptwohnsitz (sonst den gewöhnlichen Aufenthalt, bei
Gefahr im Verzug den Aufenthalt) haben. Wenden Sie sich an die Bezirksverwaltungsbehörde (Bezirkshauptmannschaft, in Graz
Magistrat; § 4 Abs 1, § 5 Abs 5, § 31 StKJHG). -/
theorem frage_stmk_weiter_hilfe :
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true, dringendNotwendig := .ja, weiterNotwendig := .ja }
      = some .ja ∧
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true, dringendNotwendig := .offen, weiterNotwendig := .ja } = some .offen := by
  decide

/-- **Frage:** Kann das Land Tirol die Erziehungshilfe für einen 21-Jährigen fortsetzen?
**Antwort:** Nein. Mit der Vollendung des 21. Lebensjahres endet sie spätestens (§ 5 Abs 3 Satz 2 TKJHG), im Modell für alle
übrigen Angaben (`tkjhg_grenze_21`). -/
theorem frage_tirol_mit_21 (l : AustrianLawLean.TKJHG.JungeErwachsene.Lage) (h : l.alter = 21) :
    leistungMoeglich l = some .nein := tkjhg_grenze_21 l (by omega)

/-- **Frage:** Eine 19-Jährige in Tirol will keine Betreuung mehr. Kann man sie trotzdem weiter betreuen oder ihr neu Hilfe
geben?
**Antwort:** Nein. Ohne ihr Einverständnis gibt es die Erziehungshilfe für junge Erwachsene nicht (§ 5 Abs 3 TKJHG). -/
theorem frage_tirol_ohne_einverstaendnis :
    leistungMoeglich { alter := 19, weg := .fortsetzung, einverstaendnis := false, notwendig := .ja, lebenssituation := .ja }
      = some .nein ∧
    leistungMoeglich { alter := 19, weg := .anschluss, einverstaendnis := false, notwendig := .ja, lebenssituation := .ja }
      = some .nein := by
  decide

/-- **Frage:** Muss ein leistungsfähiger Großelternteil in Tirol die volle Erziehung bezahlen?
**Antwort:** Nein. Großeltern sind von der Verpflichtung zum Kostenersatz ausgenommen (§ 15 Abs 3 Satz 2 TKJHG, Fassung ab
1. 1. 2026). -/
theorem frage_tirol_grosseltern :
    kostenersatzTirol { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := false, grosseltern := true, leistungsfaehig := .ja, haerte := .nein, volleErziehung := true } = .nein := by
  decide

/-- **Frage:** Kann in der Steiermark auch ein Großelternteil zum Ersatz für die volle Erziehung herangezogen werden?
**Antwort:** Ja, wenn er nach bürgerlichem Recht selbst unterhaltspflichtig ist (nur soweit die Eltern nicht leisten können und
ohne den eigenen angemessenen Unterhalt zu gefährden, § 232 ABGB), die Kosten nach § 42 Abs 2 übernommen wurden, dadurch der
Unterhalt geleistet wurde und er dazu imstande ist oder damals war: § 44 Abs 1 StKJHG nennt keine Großeltern-Ausnahme. Das
Modell antwortet für Stichtage ab dem 1. Jänner 2024. -/
theorem frage_stmk_grosseltern :
    kostenersatzStmkAm ⟨2024, 1, 1⟩ { unterhaltspflichtig := true, vorlaeufigUebernommen := true, volleErziehungOderBetreuung := true, unterhaltGeleistet := true, jetztImstande := .ja, damalsImstande := .nein } = .ja := by
  decide

/-- **Frage:** Kann eine 19-Jährige in der Steiermark eine Hilfe nach § 31 StKJHG bekommen, wenn diese nicht dringend
notwendig ist?
**Antwort:** Nein. Die dringende Notwendigkeit ist Voraussetzung (§ 31 Abs 1; ebenso VwGH Ra 2024/11/0149). -/
theorem frage_stmk_nicht_dringend :
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true, dringendNotwendig := .nein, weiterNotwendig := .ja } = some .nein := by
  decide

/-- **Frage:** Wie weit zurück kann das Land Kosten der vollen Erziehung von den Eltern verlangen, in Tirol und in der
Steiermark?
**Antwort:** Nein, nicht beliebig weit: höchstens drei Jahre rückwirkend (§ 15 Abs 6 TKJHG, § 44 Abs 2 StKJHG, gelesen als
Grenze). Wie man die drei Jahre genau zählt, sagt das Gesetz nicht. Kosten vom März 2026 können im April 2029 nicht mehr
verlangt werden. -/
theorem frage_drei_jahre_rueckwirkend :
    kostenersatzTirolRueckwirkend AustrianLawLean.Grundlagen.Fristende.argKalender .keine ⟨2026, 3, 3⟩ ⟨2029, 4, 3⟩
      { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := false, grosseltern := false, leistungsfaehig := .ja, haerte := .nein, volleErziehung := true } = .nein ∧
    kostenersatzStmkRueckwirkend AustrianLawLean.Grundlagen.Fristende.argKalender .keine ⟨2026, 3, 3⟩ ⟨2029, 4, 3⟩
      { unterhaltspflichtig := true, vorlaeufigUebernommen := true, volleErziehungOderBetreuung := true, unterhaltGeleistet := true, jetztImstande := .ja, damalsImstande := .ja } = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.JungeErwachsene2
