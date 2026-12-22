import AustrianLawLean.AlVG.RueckforderungAllaussagen

/-!
# Fragen: Rückforderung von Arbeitslosengeld (§ 25 AlVG)

Beispielfragen an `AlVG.RueckforderungAllaussagen`. Die Antworten gelten im Modell (Lesarten im Dateikopf von `AlVG.Rueckforderung`).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.RueckforderungAllaussagen

open AustrianLawLean.AlVG.Rueckforderung

/-- **Frage:** Das AMS hat meinen Bezug widerrufen, und es steht fest, dass ich unwahre Angaben gemacht habe, die den Bezug herbeiführten. Spielt es eine Rolle, ob ich
    erkennen musste, dass mir das Geld nicht zustand?
    **Antwort:** Nein, im Modell nicht (§ 25 Abs 1 Satz 1; Annahmen: Die Rückforderung wurde innerhalb der Frist des § 25 Abs 6 verfügt, die das Modell hier nicht prüft. Die unwahren Angaben wurden mit zumindest bedingtem Vorsatz gemacht und haben den Bezug herbeigeführt, und beides steht fest; VwGH 20. 8. 2025, Ra 2025/08/0044): die Ersatzpflicht ist `ja`, wie auch die Wertung zu ‚erkennen musste‘ steht
    (für alle Eingaben `ersatz_ja_bei_feststehendem_tatbestand`; hier am Beispiel mit offener Wertung). -/
theorem frage_unwahre_angaben :
    ersatzPflicht true ⟨true, .offen, false, false, false, false⟩ = .ja ∧
    ersatzPflicht true ⟨true, .nein, false, false, false, false⟩ = .ja := by decide

/-- **Frage:** Mir stehen 3 001 Euro Leistung zu und es wird aufgerechnet. Kann mir weniger als die Hälfte bleiben?
    **Antwort:** Nein. Aufrechenbar sind höchstens 1 500,50 Euro (die Hälfte, bei ungeradem Cent-Betrag abgerundet); es bleiben 1 500,50 Euro, nie weniger als die Hälfte
    (für alle Beträge `aufrechnung_scharf`; Abs 4 Satz 1). Bei 3 001,01 Euro (ungerade): aufrechenbar 1 500,50, frei bleiben 1 500,51 Euro. -/
theorem frage_aufrechnung :
    hoechstensAufrechenbar 300100 = 150050 ∧ 300100 - hoechstensAufrechenbar 300100 = 150050 ∧
    hoechstensAufrechenbar 300101 = 150050 ∧ 300101 - hoechstensAufrechenbar 300101 = 150051 := by decide

/-- **Frage:** Ich wurde bei einer Tätigkeit nach § 12 Abs 3 lit a, b oder d zum zweiten Mal betreten und habe sie nicht unverzüglich angezeigt: Ist die Rückforderung im Modell kürzer als beim ersten Mal?
    **Antwort:** Nein, im Modell nicht. Der Text sagt ‚zumindest sechs Wochen‘, für jede weitere Betretung ‚acht Wochen‘; das Modell führt sechs und acht als Werte
    (Lesart, `rueckforderungWochen_mono`, Abs 2 Satz 2; Annahme: Die Betretungen werden seit dem Erwerb der letzten Anwartschaft gezählt, „bis zum Erwerb einer neuen Anwartschaft“). Ob mehr als sechs Wochen möglich sind, sagt das Modell nicht. -/
theorem frage_betretung :
    rueckforderungWochen 1 = some 6 ∧ rueckforderungWochen 2 = some 8 := by decide

/-- **Frage:** Die Rückforderung beruht nur auf meinem nachträglich vorgelegten Steuerbescheid. Kann sie mein erzieltes Einkommen übersteigen?
    **Antwort:** Nein (Abs 1 Satz 3; Annahme: der Steuerbescheid ist ohne Verschulden nachträglich vorgelegt und der Höchstwert wird als Betrag geführt; im Modell für alle Beträge `rueckforderungsBetrag_deckel`): bei 5 000 Euro unberechtigtem Bezug und 3 000 Euro Einkommen sind es höchstens 3 000 Euro. -/
theorem frage_steuerbescheid :
    rueckforderungsBetrag true 500000 300000 = 300000 := by decide

end AustrianLawLean.Fragen.RueckforderungAllaussagen
