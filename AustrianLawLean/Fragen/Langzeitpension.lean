import AustrianLawLean.ASVG.Langzeitversicherte617

/-!
# Fragen: Pension mit langer Versicherungsdauer

Beispielfragen an `ASVG/Langzeitversicherte617.lean` (§ 607 Abs 12, § 617 Abs 13 ASVG). Geburt jeweils zum Monatsersten gerechnet.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Langzeitpension

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG.Langzeitversicherte617
open AustrianLawLean.APG.Pension (datum)

/-- **Frage:** Sie sind ein Mann, im März 1965 geboren, haben in Österreich 45 Jahre lang Beiträge aus Arbeit gezahlt und hören mit 62 auf. Können Sie dann in Pension gehen?
    **Antwort:** Ja, ab März 2027, wenn die Wartezeit erfüllt ist, Sie vor 2005 versichert waren und keine Arbeit über der Geringfügigkeitsgrenze mehr haben. Beantragen Sie die Pension bei der Pensionsversicherungsanstalt; über die Höhe sagt das nichts. -/
theorem frage_mann_62 :
    anspruch .maennlich ⟨1965, 3⟩ musterLage = ja ∧
    anspruch .maennlich ⟨1965, 3⟩ { musterLage with stichtag := datum 2027 2 } = nein := by decide

/-- **Frage:** Sie haben in Österreich 535 Monate Beiträge aus Arbeit und dazu zwei Jahre Arbeitslosengeld. Reicht das für die Pension mit 62 bei langer Versicherungsdauer?
    **Antwort:** Nein. Arbeitslosengeld zählt für diese Pension nicht mit, Sie brauchen 540 Monate der gezählten Art (§ 617 Abs 13 ASVG). Wenn Sie länger arbeiten, kommen die fehlenden Monate dazu. -/
theorem frage_arbeitslosengeld :
    beitragsmonate13 musterArbeitslos = 535 := arbeitslosengeld_zaehlt_nicht.1

/-- **Frage:** Sie sind eine Frau, im März 1966 in Österreich geboren. Ab wann ist die Pension bei langer Versicherungsdauer möglich?
    **Antwort:** Mit 62, also ein halbes Jahr vor Ihrem Regelpensionsalter von 62,5 Jahren. Sie brauchen dafür 540 Beitragsmonate der gezählten Art (§ 617 Abs 13 ASVG). -/
theorem frage_frau_1966 :
    voraussetzungen .weiblich ⟨1966, 3⟩ 0 = (744, 540) ∧
    AustrianLawLean.APG.Pension.regelalter .weiblich ⟨1966, 3⟩ = 750 := by decide

/-- **Frage:** Sie haben in Österreich drei Kinder erzogen und acht Jahre Kindererziehungszeiten. Zählen diese alle für die 45 Beitragsjahre?
    **Antwort:** Nein, höchstens 60 Monate, also fünf Jahre (§ 617 Abs 13 ASVG). Weitere Monate brauchen Sie aus Arbeit, Wochengeld oder Präsenz- und Zivildienst. -/
theorem frage_kindererziehung :
    beitragsmonate13 ⟨480, 0, 0, 96, 0, 0, 0, 0, 0, 0, 0⟩ = 540 := by decide

end AustrianLawLean.Fragen.Langzeitpension
