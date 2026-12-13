import AustrianLawLean.ABGB.Verjaehrung
import AustrianLawLean.ZivMediatG.Hemmung
import AustrianLawLean.ZivMediatG.Pflichten

/-!
# Fall: Die Mediation vor dem Ende der Verjährung (fiktiver Fall)

## Sachverhalt

Person A hat im März 2024 für Person B einen Zaun errichtet; am 31. März 2024 entsteht ein Streit über den Werklohn (Forderung
von Person A gegen Person B, Verjährungsfrist drei Jahre ab diesem Tag). Beide beschließen, den Streit nicht vor Gericht zu bringen,
und kommen am 1. Dezember 2026 überein, eine Mediation zu versuchen. Sie wählen einen in die Liste der Mediatoren eingetragenen
Mediator, der sie bis zum 15. Februar 2027 begleitet; an diesem Tag erklärt Person B, die Mediation nicht fortsetzen zu wollen.
Die Mediation wurde gehörig fortgesetzt. Person A klagt am 10. Juni 2027.

War die Klage noch rechtzeitig? Wäre sie es auch gewesen, wenn die Parteien eine nicht in die Liste eingetragene Mediatorin gewählt
hätten? Darf der Mediator, der nach der Mediation von Person A als Rechtsanwalt gefragt wird, sie in dieser Sache vertreten?

## Was der Fall zeigt

* **Die Klage ist rechtzeitig (`fall_klage_rechtzeitig`):** Ohne Mediation endet die dreijährige Frist am 31. März 2027 (§ 902 Abs 2
  ABGB). Die Mediation hemmt die Verjährung um 77 Tage (beide Randtage mitgezählt, Lesart des Modells, § 22 Abs 1 ZivMediatG); die
  Frist endet nach der Rechnung des Modells am 16. Juni 2027. Die Klage am 10. Juni 2027 liegt davor.
* **Ohne eingetragenen Mediator wäre sie verspätet (`fall_nicht_eingetragen`):** Eine Mediation durch eine nicht eingetragene
  Person hemmt nicht (VwGH 2006/06/0220, Rechtssatz X01, zum Wortlaut des § 22 Abs 1); die Frist bliebe am 31. März 2027.
* **Der Mediator darf nicht vertreten (`fall_mediator_vertritt`):** Nach der Mediation darf er nur zur Umsetzung des Ergebnisses
  und mit Zustimmung aller betroffenen Parteien tätig sein (§ 16 Abs 1 Satz 3); die Vertretung im Streit selbst (Klage gegen
  Person B) ist keine Umsetzung. Im Modell: keine Umsetzung, also kein Tätigwerden, auch mit Zustimmung und Befugnis.

## Verwendete Normen

§§ 16, 17 Abs 1, 22 ZivMediatG; § 902 Abs 2 ABGB (über `ABGB.Verjaehrung.endeNach`); VwGH 2006/06/0220 (Rechtssatz X01).

## Nicht modelliert

Die Frage, ob der Streit um einen Werklohn dem Verjährungsrecht des ABGB unterliegt (hier drei Jahre angenommen), die Wertung der
„gehörigen Fortsetzung“ (hier bejaht), die Wirkung der Mediation auf die Klagefrist nach der ZPO und die Kosten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Mediationsvergleich

open AustrianLawLean.ZivMediatG
open AustrianLawLean.AVG.Fristen (tagNr)

/-- Die Mediation des Falls: eingetragener Mediator, 1. 12. 2026 bis 15. 2. 2027, gehörig fortgesetzt. -/
def mediation : Hemmung.Mediation :=
  { eingetragenerMediator := true, beginn := ⟨2026, 12, 1⟩, ende := some ⟨2027, 2, 15⟩, gehoerigFortgesetzt := .ja }

/-- Das Ende der Verjährung ohne Mediation: 31. 3. 2027. -/
theorem fall_ende_ohne_mediation : ABGB.Verjaehrung.endeNach 3 ⟨2024, 3, 31⟩ = tagNr 2027 3 31 := by decide

/-- Die Klage am 10. 6. 2027 ist nach der Hemmung rechtzeitig (Ende 16. 6. 2027), ohne sie wäre sie verspätet. -/
theorem fall_klage_rechtzeitig :
    mediation.hemmungWirkt = .ja ∧
    mediation.fristende (ABGB.Verjaehrung.endeNach 3 ⟨2024, 3, 31⟩) = some (tagNr 2027 6 16) ∧
    tagNr 2027 6 10 ≤ tagNr 2027 6 16 ∧ ¬ tagNr 2027 6 10 ≤ ABGB.Verjaehrung.endeNach 3 ⟨2024, 3, 31⟩ := by
  decide

/-- Mit einer nicht eingetragenen Mediatorin wirkt die Hemmung nicht (`nein`, auch bei bejahter gehöriger Fortsetzung). -/
theorem fall_nicht_eingetragen :
    { mediation with eingetragenerMediator := false }.hemmungWirkt = .nein := by
  decide

/-- Der Mediator darf nach der Mediation nicht im Streit selbst vertreten (keine Umsetzung), auch mit Zustimmung und Befugnis;
    für die Umsetzung des Ergebnisses ginge es mit Zustimmung aller. -/
theorem fall_mediator_vertritt :
    Pflichten.darfTaetigSein .nach false true true = false ∧ Pflichten.darfTaetigSein .nach true true true = true := by
  decide

end AustrianLawLean.Faelle.Mediationsvergleich
