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

/-- Frage (Tirol): Kann das Land Tirol die Erziehungshilfe für einen 21-Jährigen fortsetzen? **Nein.** Mit der Vollendung des
21. Lebensjahres endet sie spätestens (§ 5 Abs 3 Satz 2 TKJHG), egal wie die übrigen Umstände sind. -/
example : leistungMoeglich { alter := 21, fortsetzung := true, anschluss := false, einverstaendnis := true, notwendig := .ja, lebenssituation := .ja } = some .nein := by decide

/-- Frage (Tirol): Kann eine 19-Jährige ohne ihr Einverständnis weiter betreut werden, wenn die Betreuung nur fortgesetzt wird?
**Nein.** Bei der Fortsetzung ist das Einverständnis Voraussetzung (§ 5 Abs 3 TKJHG). -/
example : leistungMoeglich { alter := 19, fortsetzung := true, anschluss := false, einverstaendnis := false, notwendig := .ja, lebenssituation := .ja } = some .nein := by decide

/-- Frage (Tirol): Muss ein Großelternteil für die volle Erziehung zahlen, wenn es leistungsfähig ist? **Nein.** Großeltern sind
von der Ersatzpflicht ausgenommen (§ 15 Abs 3 Satz 2 TKJHG). -/
example : kostenersatzTirol { unterhaltspflichtig := true, sozialerDienstOderUnterstuetzung := false, grosseltern := true, leistungsfaehig := .ja, haerte := .nein, volleErziehung := true } = .nein := by decide

/-- Frage (Steiermark): Muss ein Großelternteil in der Steiermark für die volle Erziehung zahlen, wenn es leistungsfähig ist?
**Ja**, soweit es nach den übrigen Angaben unterhaltspflichtig ist: § 44 Abs 1 StKJHG nennt keine Großeltern-Ausnahme. -/
example : kostenersatzStmk { unterhaltspflichtig := true, vorlaeufigUebernommen := true, volleErziehungOderBetreuung := true, unterhaltGeleistet := true, jetztImstande := .ja, damalsImstande := .nein } = .ja := by decide

/-- Frage (Steiermark): Ist eine 19-Jährige nach § 31 StKJHG zu verneinen, wenn die dringende Notwendigkeit verneint ist? **Offen.** Das „wenn“ in § 31 Abs 1 ist keine „nur wenn“-Bedingung; die Verneinung der Notwendigkeit ergibt „offen“, nicht „nein“. -/
example : hilfeMoeglich { alter := 19, erziehungshilfeBei18 := true, zustimmung := true, dringendNotwendig := .nein, weiterNotwendig := .ja } = some .offen := by decide

end AustrianLawLean.Fragen.JungeErwachsene2
