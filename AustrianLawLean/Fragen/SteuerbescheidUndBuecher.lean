import AustrianLawLean.BAO.Anbringen83a
import AustrianLawLean.BAO.Bescheid91
import AustrianLawLean.BAO.Zustellung97
import AustrianLawLean.BAO.Strafen111
import AustrianLawLean.BAO.Pflichten120

/-!
# Fragen: Steuerbescheid und Bücher

Beispielfragen zum Verfahren vor der Abgabenbehörde: Bescheid, Zustellung in FinanzOnline, Mängelbehebung, Zwangsstrafe und
Buchführung (§§ 83a bis 128 BAO). Die Antworten gelten im Modell.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SteuerbescheidUndBuecher

open AustrianLawLean
open AustrianLawLean.AVG.Fristen (tagNr kalender2026)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Auf meinem Steuerbescheid fehlt die Rechtsmittelbelehrung. Ist er trotzdem ein Bescheid, und läuft die Frist für die
    Beschwerde?
    **Antwort:** Ja, er bleibt ein Bescheid, aber die Rechtsmittelfrist beginnt nicht zu laufen. -/
theorem frage_ohne_rechtsmittelbelehrung :
    BAO.Bescheid91.istBescheid { BAO.Bescheid91.musterBescheid with belehrung := none } = true ∧
    BAO.Bescheid91.fristLaeuftNicht .keine = true := by decide

/-- **Frage:** Der Bescheid liegt seit dem 4. Dezember 2026 in meiner Databox, ich habe ihn noch nicht geöffnet. Gilt er als zugestellt?
    **Antwort:** Ja, er ist am 4. Dezember zugestellt, ob Sie ihn gelesen haben oder nicht. Waren Sie verreist und konnten deshalb nicht
    rechtzeitig davon erfahren, wirkt die Zustellung erst am Tag nach Ihrer Rückkehr. -/
theorem frage_databox :
    BAO.Zustellung97.zustellTag (tagNr 2026 12 4) none = tagNr 2026 12 4 ∧
    BAO.Zustellung97.zustellTag (tagNr 2026 12 4) (some (tagNr 2026 12 14)) = tagNr 2026 12 15 := by decide +kernel

/-- **Frage:** Ich muss Umsatzsteuererklärungen abgeben. Kann ich auf die Zustellung in FinanzOnline verzichten?
    **Antwort:** Nein, wer zur Umsatzsteuererklärung verpflichtet ist, kann nicht verzichten. -/
theorem frage_verzicht_zustellung : BAO.Zustellung97.verzichtMoeglich true = false := by decide

/-- **Frage:** Ich habe einen Mängelbehebungsauftrag mit zwei Wochen Frist bekommen (zugestellt am 4. Dezember 2026) und mich nicht
    gerührt. Was passiert?
    **Antwort:** Ihr Anbringen gilt nach dem 18. Dezember als zurückgenommen, wenn der Auftrag auf diese Folge hingewiesen hat und die
    Frist angemessen war. -/
theorem frage_maengelbehebung :
    let a : BAO.Anbringen83a.Auftrag := ⟨⟨2026, 12, 4⟩, .wochen 2, true, .ja⟩
    BAO.Anbringen83a.stand kalender2026 (some a) none (tagNr 2026 12 18) = .laeuft ∧
    BAO.Anbringen83a.stand kalender2026 (some a) none (tagNr 2026 12 19) = .zurueckgenommen := by decide +kernel

/-- **Frage:** Kann das Finanzamt ohne vorherige Androhung eine Zwangsstrafe festsetzen?
    **Antwort:** Nein, erst nach einer Aufforderung mit angemessener Frist unter Androhung. Die einzelne Strafe ist höchstens 5 000 Euro. -/
theorem frage_zwangsstrafe (euro : Nat) :
    BAO.Strafen111.festsetzungZulaessig ⟨.keine, .ja, true, false⟩ euro = .nein ∧
    BAO.Strafen111.festsetzungZulaessig BAO.Strafen111.musterAufforderung 5001 = .nein :=
  ⟨BAO.Strafen111.bao_zwangsstrafe_nur_nach_androhung _ euro rfl, BAO.Strafen111.bao_zwangsstrafe_grenze.2⟩

/-- **Frage:** Mein Bescheid nennt eine kürzere Rechtsmittelfrist als das Gesetz. Ist meine Beschwerde nach der genannten Frist noch
    rechtzeitig?
    **Antwort:** Ja, solange Sie die gesetzliche Frist einhalten: Es zählt die gesetzliche oder die angegebene längere. -/
theorem frage_falsche_frist :
    BAO.Bescheid91.rechtzeitigBeiFalscherFrist (tagNr 2026 12 30) (tagNr 2026 12 18) (tagNr 2026 12 30) = true := by decide +kernel

/-- **Frage:** Ich bin Händlerin und mache nur eine Einnahmen-Ausgaben-Rechnung. Brauche ich ein Wareneingangsbuch?
    **Antwort:** Ja, wenn Sie gewerblich tätig sind und keine gesetzlich vorgeschriebenen gleichwertigen Aufzeichnungen führen. Wer
    Bücher nach §§ 124 oder 125 führt, braucht keines. -/
theorem frage_wareneingangsbuch :
    BAO.Pflichten120.wareneingangsbuchPflicht true false false false = true ∧
    BAO.Pflichten120.wareneingangsbuchPflicht true true false false = false := by decide

/-- **Frage:** Mein Hofumsatz lag 2024 und 2025 über 700 000 Euro. Ab wann muss ich für die Steuer Bücher führen?
    **Antwort:** Ab 1. Jänner 2027, im Jahr 2026 noch nicht. Sie können die Aufhebung beantragen, wenn die Grenze nur vorübergehend und
    aus besonderen Gründen überschritten wurde. -/
theorem frage_buchfuehrungsgrenze_hof :
    let u := fun j : Nat => if j == 0 || j == 1 then 70000001 else 0
    BAO.Pflichten120.pflicht u 2 = false ∧ BAO.Pflichten120.pflicht u 3 = true ∧
    BAO.Pflichten120.aufzuheben true .ja = .ja := by decide

end AustrianLawLean.Fragen.SteuerbescheidUndBuecher
