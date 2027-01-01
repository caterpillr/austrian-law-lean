import AustrianLawLean.BSVG.UvVersicherungsfall
import AustrianLawLean.BSVG.UvTod
import AustrianLawLean.BSVG.UvGeld

/-!
# Fragen: Unfallversicherung der Bauern

Beispielfragen an `BSVG.UvVersicherungsfall`, `BSVG.UvRente`, `BSVG.UvGeld` und `BSVG.UvTod`. Die Antworten gelten im Modell
(siehe Dateikopf der Module), Stand 1. 1. 2027, für in der bäuerlichen Unfallversicherung Versicherte. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.Bauernunfallversicherung

open Grundlagen.Wertung.Wertung

/-! ## Arbeitsunfall -/

open BSVG.UvVersicherungsfall in
/-- **Frage:** Ich bin in Österreich als Bäuerin unfallversichert und verletze mich beim Helfen auf dem Nachbarhof. Ist das
    ein Arbeitsunfall?
    **Antwort:** Ja, wenn Sie im Rahmen der Nachbarschaftshilfe für einen anderen land- oder forstwirtschaftlichen Betrieb
    arbeiten (§ 148c Abs 2 Z 8 BSVG). Hilfe für andere Zwecke fällt nicht unter diese Regel, sie kann aber aus anderen Gründen
    geschützt sein. -/
theorem frage_nachbarschaftshilfe :
    nachZiffer (.nachbarschaftshilfe true) = ja ∧ nachZiffer (.nachbarschaftshilfe false) = nein ∧
    arbeitsunfall ⟨nein, some (.nachbarschaftshilfe true), .andere, false⟩ = ja := by
  decide +kernel

/-! ## Geld nach dem Unfall -/

open BSVG.UvGeld in
/-- **Frage:** Ich führe in Österreich einen Hof und falle nach einem Arbeitsunfall aus. Bekomme ich 2027 Versehrtengeld?
    **Antwort:** Ja, 16,37 € je Tag, wenn nach einem Jahr noch eine Minderung der Erwerbsfähigkeit von mindestens 30 % zu
    erwarten ist und Ihnen ein erheblicher Einkommensentfall entsteht, den die anderen Leistungen nicht ausgleichen
    (§ 149g BSVG). Es wird nur gezahlt, soweit und solange es nötig ist, und höchstens bis zum Beginn der Betriebsrente. Sind
    Sie voraussichtlich schwerversehrt, gibt es stattdessen eine Einmalzahlung. -/
theorem frage_versehrtengeld :
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 2⟩ ⟨2027, 1, 1⟩ ja nein ja (.betriebsfuehrer ja) 0 = .taeglich 1637 ∧
    versehrtengeld 2027 ⟨2027, 1, 1⟩ ⟨2027, 3, 1⟩ ⟨2028, 1, 2⟩ ⟨2027, 1, 1⟩ ja nein ja (.betriebsfuehrer nein) 0 = .keines := by
  decide +kernel

open BSVG.UvRente in
/-- **Frage:** Ich hatte in Österreich am 4. März 2027 einen Arbeitsunfall auf meinem Hof. Ab wann bekomme ich eine
    Betriebsrente?
    **Antwort:** Frühestens ab 5. März 2028, wenn Ihre Erwerbsfähigkeit über ein Jahr hinaus um mindestens 20 % vermindert ist
    (§ 149d BSVG). Eine Alterspension oder ein Ruhegenuss steht der Rente entgegen, mit Ausnahmen etwa bei Jagdpacht. Bei
    einer Berufskrankheit, die nur im Einzelfall anerkannt wird, braucht es 50 %. -/
theorem frage_betriebsrente_beginn :
    anfall ⟨2027, 3, 4⟩ = ⟨2028, 3, 5⟩ ∧ anspruch false 20 ⟨2027, 3, 4⟩ ⟨2028, 3, 5⟩ .keine false false = ja ∧
    anspruch false 19 ⟨2027, 3, 4⟩ ⟨2028, 3, 5⟩ .keine false false = nein ∧
    anspruch true 49 ⟨2027, 3, 4⟩ ⟨2028, 3, 5⟩ .keine false false = nein ∧
    anspruch false 30 ⟨2027, 3, 4⟩ ⟨2028, 3, 5⟩ .alterspension false false = nein := by
  decide +kernel

open BSVG.UvRente in
/-- **Frage:** Wie hoch ist in Österreich die Betriebsrente für Bäuerinnen und Bauern bei 50 % Minderung der Erwerbsfähigkeit?
    **Antwort:** 2027 sind es im Regelfall 9 254,34 € im Jahr, dazu kommt für Schwerversehrte eine Zusatzrente von
    1 850,86 € (§§ 149e und 149f BSVG). Monatlich wird ein Vierzehntel gezahlt. In besonderen Fällen gilt eine andere
    Bemessungsgrundlage als die feste von 27 763,04 € (§ 148f BSVG). -/
theorem frage_betriebsrente_hoehe :
    jahresrente 2776304 50 = 925434 ∧ zusatzrente [50] 925434 = 185086 ∧ zusatzrente [49] 925434 = 0 := by
  decide +kernel

/-! ## Tod nach dem Unfall -/

open BSVG.UvTod in
/-- **Frage:** Mein Mann war Bauer in Österreich und ist durch einen Arbeitsunfall gestorben. Bekomme ich eine Witwenrente?
    **Antwort:** Ja, 20 % der Bemessungsgrundlage, 2027 im Regelfall 5 552,60 € im Jahr (§ 149o BSVG). Sie läuft bis zu Ihrem
    Tod oder bis Sie wieder heiraten. Kein Anspruch besteht, wenn Sie erst nach dem Unfall geheiratet haben, er im ersten
    Ehejahr stirbt und weder ein Kind noch eine Schwangerschaft vorliegt (§ 149q BSVG). -/
theorem frage_witwenrente_unfall :
    witwenrente ⟨2027, 1, 1⟩ ja nein false 2776304 = .jahresbetrag 555260 ∧
    witwenrente ⟨2027, 1, 1⟩ ja nein true 2776304 = .keinAnspruch ∧
    ausgeschlossen ⟨2027, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ .frau false false = ja ∧
    ausgeschlossen ⟨2027, 1, 1⟩ ⟨2025, 1, 1⟩ ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ .frau true false = nein := by
  decide +kernel

end AustrianLawLean.Fragen.Bauernunfallversicherung
