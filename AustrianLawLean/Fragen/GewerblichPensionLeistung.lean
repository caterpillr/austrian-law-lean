import AustrianLawLean.GSVG.PvErwerbsunfaehigkeit
import AustrianLawLean.GSVG.PvAlterspension
import AustrianLawLean.GSVG.PvHinterbliebene

/-!
# Fragen: Erwerbsunfähigkeit, Alter und Witwenpension für Selbständige (GSVG)

Beispielfragen an die Module `GSVG/PvErwerbsunfaehigkeit.lean`, `GSVG/PvAlterspension.lean` und
`GSVG/PvHinterbliebene.lean`. Wo der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GewerblichPensionLeistung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.GSVG

/-! ## Erwerbsunfähigkeit -/

/-- **Frage:** Sie sind in Österreich selbständig, 55 Jahre alt, und Ihr Betrieb braucht Ihre eigene Arbeit. Sie haben die letzte Tätigkeit seit 60 Monaten ausgeübt, 90 Monate davon zählen als Pflichtversicherung in den letzten 15 Jahren, und eine ähnliche Arbeit schaffen Sie aus gesundheitlichen Gründen auch nach einer Umorganisation nicht. Gelten Sie als erwerbsunfähig?
    **Antwort:** Ja, wenn auch keine Umschulung Sie in einen anderen Beruf gebracht hat. Ab dem 50. Geburtstag zählt dann nur noch, ob Sie eine ähnliche selbständige Tätigkeit ausüben können (§ 133 Abs 2 GSVG). Für die Pension brauchen Sie außerdem die Wartezeit, und eine zumutbare Rehabilitation geht vor. -/
theorem frage_betriebsschutz :
    PvErwerbsunfaehigkeit.abBetrieb50 ⟨2026, 3, 1⟩ PvErwerbsunfaehigkeit.musterBetrieb = ja := by decide +kernel

/-- **Frage:** Sie sind 61, haben in Österreich in den letzten 15 Jahren mindestens zehn Jahre lang selbst einen Betrieb geführt und können diese Arbeit aus gesundheitlichen Gründen nicht mehr machen, auch nicht mit umgestelltem Betrieb. Als Angestellter könnten Sie noch arbeiten. Gelten Sie als erwerbsunfähig?
    **Antwort:** Ja. Ab 60 schützt das Gesetz die Tätigkeit, die Sie ausgeübt haben (§ 133 Abs 3 GSVG). Dass Sie anderswo angestellt sein könnten, schadet nicht. Die Pension hängt außerdem von Wartezeit und Stichtag ab. -/
theorem frage_taetigkeitsschutz :
    PvErwerbsunfaehigkeit.taetigkeitsschutz ⟨2026, 3, 1⟩ PvErwerbsunfaehigkeit.musterTaetigkeit = ja := by decide +kernel

/-- **Frage:** Sie bekommen in Österreich 2026 eine Erwerbsunfähigkeitspension als Selbständige. Gilt sie für immer?
    **Antwort:** Nicht unbedingt. Sie wird für höchstens 24 Monate gewährt, außer es ist dauernde Erwerbsunfähigkeit anzunehmen (§ 133b GSVG). Sind Sie danach weiter erwerbsunfähig, wird sie verlängert, wenn Sie das binnen drei Monaten nach dem Ende beantragen. -/
theorem frage_befristung_erwerbsunfaehigkeitspension :
    PvErwerbsunfaehigkeit.befristetBis ⟨2026, 3, 1⟩ nein = some (some ⟨2028, 2, 29⟩) ∧
    PvErwerbsunfaehigkeit.befristetBis ⟨2026, 3, 1⟩ ja = some none ∧
    PvErwerbsunfaehigkeit.weitergewaehrung ⟨2028, 2, 29⟩ ⟨2028, 6, 1⟩ ja = nein := by decide +kernel

/-- **Frage:** Sie sind in Österreich erwerbsunfähig, haben aber Anspruch auf eine berufliche Rehabilitation, die zweckmäßig und zumutbar ist. Bekommen Sie stattdessen gleich die Pension?
    **Antwort:** Nein. Solange die Umschulung oder eine andere Maßnahme zweckmäßig und zumutbar ist, geht sie vor (§ 132 Abs 1 GSVG). Ist sie nicht zweckmäßig oder nicht zumutbar, kann die Pension zustehen. -/
theorem frage_reha_vor_pension :
    PvErwerbsunfaehigkeit.anspruch { PvErwerbsunfaehigkeit.musterEu with rehaAnspruch := ja } = nein ∧
    PvErwerbsunfaehigkeit.anspruch { PvErwerbsunfaehigkeit.musterEu with rehaAnspruch := ja, massnahmenZumutbar := nein } = ja := by
  decide +kernel

/-! ## Alter -/

/-- **Frage:** Sie beziehen in Österreich die Alterspension und arbeiten 2027 als Selbständige weiter. Erhöhen die Beiträge für 2027 Ihre Pension noch?
    **Antwort:** Nein, nicht mehr über den besonderen Höherversicherungsbetrag. Er gebührt nur für Arbeit bis 31. Dezember 2026 (§§ 143 und 425 GSVG). Was Sie bis dahin gearbeitet haben, zählt weiter. -/
theorem frage_hoeherversicherung :
    PvAlterspension.hoeherversicherungsbetragGebuehrt ⟨2027, 1, 1⟩ true true true false = false ∧
    PvAlterspension.hoeherversicherungsbetragGebuehrt ⟨2026, 12, 31⟩ true true true false = true := by decide

/-! ## Witwenpension -/

/-- **Frage:** Sie haben in Österreich 2022 mit 41 einen 71-jährigen Mann geheiratet, der schon eine Erwerbsunfähigkeitspension als Selbständiger bezog. Er ist 2026 gestorben, ein Kind gibt es nicht. Ist Ihre Witwenpension auf 30 Monate befristet?
    **Antwort:** Das ist offen. Das Gesetz nennt für die kurze Befristung Pensionen wegen Alters oder geminderter Arbeitsfähigkeit, die Erwerbsunfähigkeitspension aber nicht ausdrücklich (§ 136 Abs 2 GSVG). Je nach Auslegung ist die Pension befristet oder nicht. Lassen Sie den Bescheid rechtzeitig prüfen. -/
theorem frage_witwenpension_befristet :
    PvHinterbliebene.befristet { ASVG.Witwenpension258.musterPensionistenehe with geburtVerstorben := ⟨1950, 6, 1⟩ }
      .erwerbsunfaehigkeitGsvg = offen := by decide +kernel

end AustrianLawLean.Fragen.GewerblichPensionLeistung
