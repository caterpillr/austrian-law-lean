import AustrianLawLean.ARHG.Auslieferung
import AustrianLawLean.EStADG.Durchfuehrung

/-!
# Fragen: Auslieferung aus Österreich und Europäische Staatsanwaltschaft

Beispielfragen an die Module `AustrianLawLean.ARHG.Auslieferung` (ARHG 10002441, Fassung am 31. 12. 2026) und
`AustrianLawLean.EStADG.Durchfuehrung` (EStA-DG 20011552, Fassung am 31. 12. 2026). Die Antworten gelten im Modell mit den
Annahmen im Dateikopf der Module. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Rechtshilfe

open AustrianLawLean.ARHG.Auslieferung
open AustrianLawLean.EStADG.Durchfuehrung
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Kann Österreich einen österreichischen Staatsbürger an einen anderen Staat ausliefern, wenn die Tat dort mit
    mehr als einem Jahr Freiheitsstrafe bedroht ist und alle anderen Voraussetzungen vorliegen? (§ 12 ARHG)
    **Antwort:** Nein. Eine Auslieferung österreichischer Staatsbürger ist unzulässig. Annahme: kein Vertrag und kein Unionsrecht geht vor. -/
theorem frage_staatsbuerger_nein :
    zulaessigkeit { musterFall with oesterreicher := true } = .unzulaessig := by decide

/-- **Frage:** In Österreich ist eine Person, die in Abwesenheit zu einer Freiheitsstrafe verurteilt wurde, und ein anderer Staat will sie übernehmen. Sie wurde
    nicht rechtzeitig von der Verhandlung benachrichtigt, hatte keinen Verteidiger, der sie vertreten hat, und hat auch kein
    Rechtsmittel ergriffen. Ist das ein Grund, die Auslieferung zu verweigern? (§ 19a ARHG)
    Annahme: Das Urteil wurde ihr nie zugestellt, daher kann die Frist für einen Rechtsbehelf nicht begonnen haben.
    **Antwort:** Ja, das ist ein Grund: Die Auslieferung ist dann nur zulässig, wenn eine der drei Voraussetzungen vorliegt. -/
theorem frage_abwesenheit_ja :
    zulaessigkeit { musterFall with
        inAbwesenheitFreiheitsentziehend := true
        kenntnisDerLadung := nein
        verteidigerVertreten := nein
        verzichtOderVersaeumnis := nein } = .unzulaessig := by
  decide

/-- **Frage:** In Österreich kosten die Ermittlungen der Europäischen Staatsanwaltschaft 100.000 Euro. Muss der Delegierte Europäische
    Staatsanwalt Kostenersatz beantragen? (§ 16 EStA-DG)
    **Antwort:** Das ist offen. Bei genau 100.000 Euro sagt der Text nichts; bei mehr als 100.000 Euro ist das Ausmaß außergewöhnlich
    hoch, und dann ist ein Antrag zu stellen. -/
theorem frage_kosten_grenze :
    aussergewoehnlichKosten 10000000 = offen ∧ aussergewoehnlichKosten 10000001 = ja := by
  decide

/-- **Frage:** In Österreich soll die Staatsanwaltschaft zustimmen, dass die Europäische Staatsanwaltschaft ein Verfahren übernimmt. Die EUStA
    ist besser in der Lage, die Tat aufzuklären, und die Interessen des Opfers überwiegen nicht. Ist die Zustimmung zu erteilen?
    (§ 6 EStA-DG)
    **Antwort:** Ja, dann ist die Zustimmung zu erteilen. Annahme: die Fälle des Art. 25 Abs. 4 EUStA-VO liegen vor. -/
theorem frage_zustimmung_ja :
    zustimmung ja nein = .pflicht := by
  decide

end AustrianLawLean.Fragen.Rechtshilfe
