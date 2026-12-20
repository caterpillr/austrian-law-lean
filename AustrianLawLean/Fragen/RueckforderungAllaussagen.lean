import AustrianLawLean.AlVG.RueckforderungAllaussagen

/-!
# Fragen: Rückforderung von Arbeitslosengeld (§ 25 AlVG)

Beispielfragen an `AlVG.RueckforderungAllaussagen`. Die Antworten gelten im Modell (Lesarten im Dateikopf von `AlVG.Rueckforderung`).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.RueckforderungAllaussagen

open AustrianLawLean.AlVG.Rueckforderung

/-- **Frage:** Das AMS hat meinen Bezug widerrufen und ich habe wissentlich falsche Angaben gemacht. Spielt es eine Rolle, ob ich „erkennen musste“, dass mir
    das Geld nicht zustand?
    **Antwort:** Nein, im Modell nicht: Stehen unwahre Angaben fest, ist die Ersatzpflicht `ja`, wie auch die Wertung „erkennen musste“ steht
    (für alle Eingaben `ersatz_ja_bei_feststehendem_tatbestand`; hier am Beispiel mit offener Wertung). -/
theorem frage_unwahre_angaben :
    ersatzPflicht true ⟨true, .offen, false, false, false, false⟩ = .ja ∧
    ersatzPflicht true ⟨true, .nein, false, false, false, false⟩ = .ja := by decide

/-- **Frage:** Ich habe 3 001 Euro Leistung bekommen und es wird aufgerechnet. Kann mir weniger als die Hälfte bleiben?
    **Antwort:** Nein. Aufrechenbar sind höchstens 1 500,50 Euro (abgerundet); es bleiben 1 500,50 Euro, nie weniger als die Hälfte
    (für alle Beträge `aufrechnung_scharf`; Abs 4 Satz 1). -/
theorem frage_aufrechnung :
    hoechstensAufrechenbar 300100 = 150050 ∧ 300100 - hoechstensAufrechenbar 300100 = 150050 := by decide

/-- **Frage:** Ich war bei einer Betretung bei verbotener Tätigkeit zum zweiten Mal erwischt: Kann die Rückforderung kürzer sein als beim ersten Mal?
    **Antwort:** Nein. Im Modell sind es beim ersten Mal sechs, danach stets acht Wochen, nie weniger
    (`rueckforderungWochen_mono`, Abs 2 Satz 2). -/
theorem frage_betretung :
    rueckforderungWochen 1 = some 6 ∧ rueckforderungWochen 2 = some 8 := by decide

/-- **Frage:** Die Rückforderung beruht nur auf meinem nachträglich vorgelegten Steuerbescheid. Kann sie mein erzieltes Einkommen übersteigen?
    **Antwort:** Nein (Abs 1 Satz 3, im Modell für alle Beträge `rueckforderungsBetrag_deckel`): bei 5 000 Euro unberechtigtem Bezug und 3 000 Euro Einkommen sind es höchstens 3 000 Euro. -/
theorem frage_steuerbescheid :
    rueckforderungsBetrag true 500000 300000 = 300000 := by decide

end AustrianLawLean.Fragen.RueckforderungAllaussagen
