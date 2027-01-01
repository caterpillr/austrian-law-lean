import AustrianLawLean.BSVG.PvErwerbsunfaehigkeit
import AustrianLawLean.BSVG.PvAlterspension
import AustrianLawLean.BSVG.PvHinterbliebene

/-!
# Fragen: Erwerbsunfähigkeit und Hinterbliebenenpensionen für Bäuerinnen und Bauern (BSVG)

Beispielfragen an die Module `BSVG/PvErwerbsunfaehigkeit.lean`, `BSVG/PvAlterspension.lean` und
`BSVG/PvHinterbliebene.lean`. Wo der Text schweigt, ist die Antwort offen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Bauernpensionsleistungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.BSVG

/-! ## Erwerbsunfähigkeit -/

/-- **Frage:** Sie führen in Österreich einen Hof, sind 55 und schaffen die Arbeit am Hof aus gesundheitlichen Gründen nicht mehr. Eine andere Arbeit könnten Sie noch machen. Gelten Sie als erwerbsunfähig?
    **Antwort:** Nein, allein deshalb nicht. Vor 60 zählt grundsätzlich der gesamte Arbeitsmarkt, und anders als im gewerblichen Recht gibt es ab 50 keinen Schutz des eigenen Betriebs (§ 124 BSVG). Ausnahmen gibt es, etwa für Menschen ab 50 mit sehr langer Versicherung, die nur mehr leichteste Arbeiten schaffen und keinen solchen Arbeitsplatz finden. Auch eine Rehabilitation kann vorher eine Rolle spielen. -/
theorem bsvg_frage_hofarbeit_mit_55 :
    PvErwerbsunfaehigkeit.erwerbsunfaehig ⟨2026, 3, 1⟩ PvErwerbsunfaehigkeit.musterKeinWeg = nein := by decide +kernel

/-- **Frage:** Sie sind in Österreich als Bäuerin oder Bauer versichert, 55, haben 30 Versicherungsjahre, davon 20 mit Pflichtbeiträgen aus Arbeit, und schaffen nur noch leichte Arbeit, die überwiegend im Sitzen und ohne besonderen Zeitdruck zu machen ist. In erreichbarer Nähe ist ein solcher Arbeitsplatz binnen eines Jahres nicht zu erwarten. Gelten Sie als erwerbsunfähig, auch ohne vorher arbeitslos gemeldet gewesen zu sein?
    **Antwort:** Ja. Das Bauerngesetz verlangt dafür keine Zeit der Arbeitslosigkeit (§ 124 Abs 1a BSVG). Bei Angestellten und Arbeitern wäre ein Jahr Arbeitslosigkeit nötig. Für die Pension brauchen Sie außerdem die Wartezeit, und eine zumutbare Rehabilitation geht vor. -/
theorem bsvg_frage_haertefall :
    PvErwerbsunfaehigkeit.haertefall ⟨2026, 5, 1⟩ PvErwerbsunfaehigkeit.musterHaertefall = ja := by decide +kernel

/-- **Frage:** Sie sind in Österreich 61, haben in den letzten 15 Jahren mindestens zehn Jahre selbst gewirtschaftet und schaffen diese Arbeit aus gesundheitlichen Gründen auch mit umgestelltem Betrieb nicht mehr. Gelten Sie als erwerbsunfähig?
    **Antwort:** Ja. Ab 60 schützt das Gesetz die Tätigkeit, die Sie ausgeübt haben, auch wenn Sie anderswo angestellt sein könnten (§ 124 Abs 2 BSVG). Die Pension hängt außerdem von Wartezeit und Stichtag ab. -/
theorem bsvg_frage_taetigkeitsschutz_bauer :
    PvErwerbsunfaehigkeit.taetigkeitsschutz ⟨2026, 3, 1⟩ GSVG.PvErwerbsunfaehigkeit.musterTaetigkeit = ja := by decide +kernel

/-! ## Hinterbliebene -/

/-- **Frage:** Sie sind in Österreich 30, Ihr Mann war als Bauer versichert und starb nach vier Ehejahren. Ein Kind gibt es nicht, Sie sind nicht schwanger, und er bezog keine Pension. Wie lange bekommen Sie die Witwenpension?
    **Antwort:** Nur 30 Monate ab dem Monatsende des Todes (§ 127 Abs 2 BSVG). Sind Sie bei Ablauf voraussichtlich dauerhaft invalid und beantragen die Verlängerung binnen drei Monaten, läuft sie weiter. Heiraten Sie wieder, endet die befristete Pension. Die Wartezeit muss erfüllt sein. -/
theorem bsvg_frage_witwenpension_30_monate :
    PvHinterbliebene.befristet ASVG.Witwenpension258.musterEhe .keine = ja ∧
    PvHinterbliebene.befristungsende ⟨2026, 1, 15⟩ = ⟨2028, 7, 31⟩ ∧
    PvHinterbliebene.erlischt true true false = ja := by decide +kernel

/-- **Frage:** Sie führen in Österreich nach dem Tod Ihres Ehemannes den Hof weiter, den Sie schon gemeinsam auf gemeinsame Rechnung geführt haben. Zählen seine Versicherungsmonate aus der Ehe für Ihre eigene Pension?
    **Antwort:** Ja, wenn Sie die Witwenpension nicht nehmen (§ 125 BSVG). Dann brauchen Sie keine drei Jahre Fortführung. Das gilt für Ihre Alters- oder Erwerbsunfähigkeitspension. Nehmen Sie die Witwenpension, ist die Hinzurechnung ausgeschlossen. -/
theorem bsvg_frage_hof_fortfuehren :
    PvAlterspension.monateHinzurechnung 12 100 60 true false = 160 ∧
    PvAlterspension.monateHinzurechnung 12 100 60 true true = 100 := by decide

/-- **Frage:** Sie beziehen in Österreich eine unbefristete Witwenpension nach dem Bauerngesetz und heiraten wieder. Was passiert mit der Pension?
    **Antwort:** Sie bekommen eine Abfertigung in Höhe des 35-fachen der Monatspension (§ 137 BSVG). Wird die neue Ehe später aufgelöst und trifft Sie nicht das alleinige oder überwiegende Verschulden, kann die alte Pension auf Antrag wieder aufleben, frühestens zweieinhalb Jahre nach dem Erlöschen. Bei der befristeten Witwenpension gibt es keine Abfertigung. -/
theorem bsvg_frage_wiederheirat :
    PvHinterbliebene.abfertigung true false 100000 = some 3500000 ∧
    PvHinterbliebene.abfertigung true true 100000 = none ∧
    PvHinterbliebene.wiederauflebenAb .scheidung true false false 24010 24000 = some 24031 := by decide +kernel

end AustrianLawLean.Fragen.Bauernpensionsleistungen
