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

/-- **Frage:** Eine Person in Österreich wurde im Ausland in Abwesenheit zu einer Freiheitsstrafe verurteilt und soll zur Vollstreckung
    ausgeliefert werden. Sie wusste nichts von der Verhandlung, hatte dort keinen Verteidiger, hat auch später weder verzichtet noch
    eine Frist versäumt, und der andere Staat sichert keine neue Verhandlung zu. Ist die Auslieferung dann verboten? (§ 19a ARHG)
    **Antwort:** Ja, dann ist sie unzulässig. -/
theorem frage_abwesenheit_ja :
    zulaessigkeit { musterFall with
        zurVerfolgung := false
        vollstreckung := ⟨true, 24⟩
        inAbwesenheitFreiheitsentziehend := true
        kenntnisDerLadung := nein
        verteidigerVertreten := nein
        verzichtOderVersaeumnis := nein
        zusicherungNeudurchfuehrung := nein } = .unzulaessig := by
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
