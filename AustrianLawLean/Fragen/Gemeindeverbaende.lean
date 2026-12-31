import AustrianLawLean.OoeGemVerbG.Organe
import AustrianLawLean.BgldGemVerbG.Organe

/-!
# Fragen: Gemeindeverbände im Burgenland und in Oberösterreich

Beispielfragen an die Module zum Oö. Gemeindeverbändegesetz und zum Bgld. Gemeindeverbandsgesetz. Die Antworten gelten im Modell
und für die angegebenen Tage (Stand der Texte: 30. Dezember 2026).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gemeindeverbaende

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ihre Gemeinde in Oberösterreich ist Mitglied eines Gemeindeverbandes. Die Gemeinderatswahl ist am Sonntag, 3. Oktober 2027.
    Muss der Verbandsvorstand spätestens am 3. April 2028 neu gewählt sein?
    **Antwort:** Ja, wenn der Verband einen Verbandsvorstand hat. Die Neuwahl muss spätestens innerhalb von sechs Monaten nach der Gemeinderatswahl erfolgen (§ 8 Abs 3 Oö. Gemeindeverbändegesetz). -/
theorem frage_ooe_vorstand_neuwahl :
    OoeGemVerbG.vorstandNeuwahlFrist ⟨2027, 10, 3⟩ = some (AustrianLawLean.Grundlagen.Fristende.Ende.am (Datum.toTag ⟨2028, 4, 3⟩)) ∧
      OoeGemVerbG.rechtzeitig (OoeGemVerbG.vorstandNeuwahlFrist ⟨2027, 10, 3⟩) ⟨2028, 4, 3⟩ = some .ja := by
  decide

/-- **Frage:** Ihre Gemeinde in Oberösterreich muss für einen Gemeindeverband einen Vertreter nachwählen. Die Vertreter wurden am Montag, 28. Juni 2027 gewählt.
    Ist eine Nachwahl am Montag, 9. August 2027 noch rechtzeitig?
    **Antwort:** Ja. Bis 9. August 2027 sind Sie jedenfalls rechtzeitig. Ob die Frist auch später enden kann, ist offen, weil das Gesetz keinen
    Anfangstag nennt (§ 7 Abs 2 Oö. Gemeindeverbändegesetz). -/
theorem frage_ooe_nachwahl_frist :
    OoeGemVerbG.nachwahlRechtzeitig ⟨2027, 6, 28⟩ ⟨2027, 8, 9⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Sie wohnen im Burgenland. Ein Gemeindeverband hat Ihnen am Donnerstag, 4. März 2027 einen Bescheid seines Verbandsvorstandes zugestellt.
    Können Sie am Donnerstag, 1. April 2027 noch Beschwerde erheben?
    **Antwort:** Ja. Die Beschwerde ist innerhalb von vier Wochen nach der Zustellung einzubringen, also bis 1. April 2027 (§ 22 Bgld. Gemeindeverbandsgesetz). -/
theorem frage_bgld_beschwerde_frist :
    BgldGemVerbG.rechtzeitig (BgldGemVerbG.beschwerdeFrist ⟨2027, 3, 4⟩) ⟨2027, 4, 1⟩ = some .ja := by
  decide

/-- **Frage:** Im Burgenland soll ein Gemeindeverband mit Verbandsvorstand gebildet werden, dessen Verbandsversammlung aus acht Gemeindevertretern (je zwei aus vier Gemeinden) besteht.
    Ist das zulässig?
    **Antwort:** Nein. Ist ein Verbandsvorstand zu bestellen, hat die Verbandsversammlung zumindest aus neun Gemeindevertretern zu bestehen (§ 8 Abs 1 Bgld. Gemeindeverbandsgesetz). -/
theorem frage_bgld_versammlung_groesse :
    BgldGemVerbG.versammlungMindestbesetzung true [2, 2, 2, 2] = false := by
  decide

end AustrianLawLean.Fragen.Gemeindeverbaende
