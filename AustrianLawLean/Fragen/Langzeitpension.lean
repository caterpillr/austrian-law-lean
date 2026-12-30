import AustrianLawLean.ASVG.Langzeitversicherte617

/-!
# Fragen: Pension mit langer Versicherungsdauer

Beispielfragen an `ASVG/Langzeitversicherte617.lean` (§ 607 Abs 12, § 617 Abs 13 ASVG). Die Regeln rechnen Geburt zum Monatsersten; den Monat des frühesten Stichtags für andere Geburtstage gibt `fruehesterStichtag`.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Langzeitpension

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Langzeitversicherte617
open AustrianLawLean.APG.Pension (datum)

/-- **Frage:** Sie sind ein Mann, im März 1965 geboren, haben in Österreich 45 Jahre lang Beiträge aus Arbeit gezahlt und hören mit 62 auf. Können Sie dann in Pension gehen?
    **Antwort:** Ja, in der Regel ab April 2027 (wenn Sie am 1. März geboren sind: ab März), wenn die Wartezeit erfüllt ist, Sie vor 2005 versichert waren und nicht über der Geringfügigkeitsgrenze arbeiten (sonst fällt die Pension vor 65 weg). Sie bekommen dann weniger: bei 62 statt 65 ein Abschlag von rund 12,6 %. Prüfen Sie vorher die Versicherungszeiten in Ihrem Pensionskonto und beantragen Sie die Pension bei der Pensionsversicherungsanstalt. -/
theorem frage_mann_62 :
    fruehesterStichtag ⟨1965, 3⟩ 1 744 = datum 2027 3 ∧ fruehesterStichtag ⟨1965, 3⟩ 15 744 = datum 2027 4 ∧
    anspruch .maennlich ⟨1965, 3⟩ { musterLage with stichtag := fruehesterStichtag ⟨1965, 3⟩ 15 744 } = ja ∧
    anspruch .maennlich ⟨1965, 3⟩ { musterLage with stichtag := datum 2027 2 } = nein ∧
    abschlag .maennlich ⟨1965, 3⟩ 744 = some 12600 := by decide

/-- **Frage:** Sie haben in Österreich 535 Monate Beiträge aus Arbeit und dazu zwei Jahre Arbeitslosengeld. Reicht das für die Pension mit 62 bei langer Versicherungsdauer?
    **Antwort:** Nein. Arbeitslosengeld zählt für diese Pension nicht mit, Sie brauchen 540 Monate der gezählten Art (§ 617 Abs 13 ASVG). Arbeiten Sie weiter, kommen die fehlenden Monate dazu. Prüfen Sie auch die Korridorpension ab 63, dort zählen andere Versicherungsmonate, und holen Sie sich Ihren Versicherungsdatenauszug. -/
theorem frage_arbeitslosengeld :
    anspruch .maennlich ⟨1965, 3⟩ { musterLage with stichtag := datum 2027 4, monate := musterArbeitslos } = nein ∧
    beitragsmonate13 musterArbeitslos = 535 := by decide

/-- **Frage:** Sie sind eine Frau, im März 1966 in Österreich geboren. Ab wann ist die Pension bei langer Versicherungsdauer möglich?
    **Antwort:** Mit 62, in der Regel ab April 2028 (am 1. März geboren: ab März), also ein halbes Jahr vor Ihrem Regelpensionsalter von 62,5 Jahren, mit rund 2,1 % Abschlag. Sie brauchen dafür 540 Beitragsmonate der gezählten Art (§ 617 Abs 13 ASVG), mindestens einen Versicherungsmonat vor 2005 und dürfen nicht über der Geringfügigkeitsgrenze arbeiten. -/
theorem frage_frau_1966 :
    weg13 .weiblich ⟨1966, 3⟩ = some (744, 540) ∧
    fruehesterStichtag ⟨1966, 3⟩ 1 744 = datum 2028 3 ∧ fruehesterStichtag ⟨1966, 3⟩ 15 744 = datum 2028 4 ∧
    AustrianLawLean.APG.Pension.regelalter .weiblich ⟨1966, 3⟩ = 750 ∧ abschlag .weiblich ⟨1966, 3⟩ 744 = some 2100 ∧
    anspruch .weiblich ⟨1966, 3⟩ { musterLage with stichtag := datum 2028 4, monatBis2004 := false } = nein := by decide

/-- **Frage:** Sie haben in Österreich drei Kinder erzogen und acht Jahre Kindererziehungszeiten. Zählen diese alle für die 45 Beitragsjahre?
    **Antwort:** Nein, höchstens 60 Monate, also fünf Jahre (§ 617 Abs 13 ASVG). Weitere Monate brauchen Sie aus Arbeit, Wochengeld oder Präsenz- und Zivildienst. -/
theorem frage_kindererziehung :
    beitragsmonate13 ⟨480, 0, 0, 96, 0, 0, 0, 0, 0, 0, 0⟩ = 540 := by decide

end AustrianLawLean.Fragen.Langzeitpension
