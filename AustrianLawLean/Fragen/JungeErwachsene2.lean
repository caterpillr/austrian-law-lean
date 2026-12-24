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

/-- **Frage:** Kann das Land Tirol die Erziehungshilfe für einen 21-Jährigen fortsetzen?
**Antwort:** Nein. Mit der Vollendung des 21. Lebensjahres endet sie spätestens (§ 5 Abs 3 Satz 2 TKJHG), im Modell für alle
übrigen Angaben (`tkjhg_grenze_21`). -/
theorem frage_tirol_mit_21 (l : AustrianLawLean.TKJHG.JungeErwachsene.Lage) (h : l.alter = 21) :
    leistungMoeglich l = some .nein := tkjhg_grenze_21 l (by omega)

/-- **Frage:** Kann eine 19-Jährige in Tirol ohne ihr Einverständnis weiter betreut werden, wenn die Betreuung fortgesetzt wird?
**Antwort:** Nein. Die Fortsetzung braucht das Einverständnis (§ 5 Abs 3 TKJHG). -/
theorem frage_tirol_ohne_einverstaendnis :
    leistungMoeglich { alter := 19, weg := .fortsetzung, einverstaendnis := false, notwendig := .ja, lebenssituation := .ja } = some .nein := by
  decide

/-- **Frage:** Muss ein leistungsfähiger Großelternteil in Tirol die volle Erziehung bezahlen?
**Antwort:** Nein. Großeltern sind von der Verpflichtung zum Kostenersatz ausgenommen (§ 15 Abs 3 Satz 2 TKJHG, Fassung ab
1. 1. 2026). -/
theorem frage_tirol_grosseltern :
    kostenersatzTirol { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := false, grosseltern := true, leistungsfaehig := .ja, haerte := .nein, volleErziehung := true } = .nein := by
  decide

/-- **Frage:** Kann in der Steiermark auch ein Großelternteil zum Ersatz für die volle Erziehung herangezogen werden?
**Antwort:** Ja, wenn er nach bürgerlichem Recht selbst unterhaltspflichtig ist (Großeltern nur nachrangig nach den Eltern,
§ 232 ABGB), die Kosten nach § 42 Abs 2 übernommen wurden, dadurch der Unterhalt geleistet wurde und er dazu imstande ist oder
damals war: § 44 Abs 1 StKJHG nennt keine Großeltern-Ausnahme. -/
theorem frage_stmk_grosseltern :
    kostenersatzStmk { unterhaltspflichtig := true, vorlaeufigUebernommen := true, volleErziehungOderBetreuung := true, unterhaltGeleistet := true, jetztImstande := .ja, damalsImstande := .nein } = .ja := by
  decide

/-- **Frage:** Kann eine 19-Jährige in der Steiermark eine Hilfe nach § 31 StKJHG bekommen, wenn diese nicht dringend
notwendig ist?
**Antwort:** Nein. Die dringende Notwendigkeit ist Voraussetzung (§ 31 Abs 1; ebenso VwGH Ra 2024/11/0149). -/
theorem frage_stmk_nicht_dringend :
    hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true, dringendNotwendig := .nein, weiterNotwendig := .ja } = some .nein := by
  decide

end AustrianLawLean.Fragen.JungeErwachsene2
