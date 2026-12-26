import AustrianLawLean.BAO.Erklaerungspruefung161
import AustrianLawLean.BAO.Schaetzung184
import AustrianLawLean.BAO.Zeugen169
import AustrianLawLean.BAO.Festsetzung198
import AustrianLawLean.BAO.Selbstberechnet201

/-!
# Fragen: Schätzung, Zeugen und Bescheid im Steuerverfahren

Beispielfragen an die Module zur Bundesabgabenordnung. Die Antworten gelten im Modell, mit den dort genannten Annahmen. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchaetzungUndZeugenImSteuerverfahren

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.AVG.Fristen

/-- **Frage:** Sie müssen Bücher führen und legen sie dem Finanzamt ohne rechtlichen Grund nicht vor, obwohl sich Ihre Einkünfte auch
anders ermitteln ließen.
Darf das Finanzamt schätzen?
**Antwort:** Ja. Wer Bücher, die er führen muss, nicht vorlegt, wird geschätzt. -/
theorem frage_schaetzung_ohne_buecher :
    AustrianLawLean.BAO.Schaetzung184.pruefe
      { AustrianLawLean.BAO.Schaetzung184.musterLage with nichtVorgelegt := true } = .zuSchaetzen := by decide

/-- **Frage:** Das Finanzamt verlangt, dass Sie den Empfänger eines Honorars nennen. Sie weigern sich, können aber beweisen, dass Sie
bezahlt haben. Zählt der Aufwand trotzdem?
**Antwort:** Nein. Wer die verlangte Angabe verweigert, bekommt die Absetzung nicht, auch wenn die Zahlung bewiesen ist. -/
theorem frage_empfaenger_verweigert :
    AustrianLawLean.BAO.Erklaerungspruefung161.nichtAnzuerkennen ⟨5000, true, 5000, true⟩ = some 5000 := by decide

/-- **Frage:** Sie sind die Lebensgefährtin eines Abgabepflichtigen und sollen als Zeugin aussagen. Dürfen Sie die ganze Aussage
verweigern?
**Antwort:** Ja. Lebensgefährten zählen zu den Angehörigen; die Gründe müssen Sie glaubhaft machen. -/
theorem frage_zeugin_lebensgefaehrtin :
    AustrianLawLean.BAO.Zeugen169.verweigerung
      { AustrianLawLean.BAO.Zeugen169.musterLage with beziehungZumPflichtigen := .lebensgemeinschaft } = .ja := by decide

/-- **Frage:** Sie wurden am 2. März 2026 als Zeuge vernommen und bringen den Antrag auf Zeugengebühren am 17. März zur Post. Ist das
rechtzeitig?
**Antwort:** Nein. Die Frist von zwei Wochen endete am 16. März. -/
theorem frage_zeugengebuehr_spaet :
    AustrianLawLean.BAO.Zeugen169.gebuehrRechtzeitig kalender2026 ⟨2026, 3, 2⟩
      ⟨tagNr 2026 3 17, some (tagNr 2026 3 18)⟩ = .verspaetet := by decide

/-- **Frage:** Ihre Gemeinde schickt Ihnen nur eine formlose Zahlungsaufforderung über 250 Euro. Sie halten sie für falsch und
bestreiten sie. Bekommen Sie einen Bescheid?
**Antwort:** Ja. Das Bestreiten gilt als Antrag auf einen Bescheid. -/
theorem frage_gemeinde_bestreiten :
    AustrianLawLean.BAO.Festsetzung198.formlosZulaessig 25000 true = true ∧
    AustrianLawLean.BAO.Festsetzung198.bescheidNachAufforderung false true true false = .muss := by decide

/-- **Frage:** Sie haben eine Abgabe selbst berechnet und am 2. März 2026 bekannt gegeben. Die Berechnung war falsch, und Sie
beantragen am 2. April die Festsetzung. Muss die Behörde festsetzen?
**Antwort:** Ja. Ein Antrag binnen eines Monats ab Bekanntgabe verpflichtet sie dazu. -/
theorem frage_festsetzung_binnen_monat :
    AustrianLawLean.BAO.Selbstberechnet201.festsetzung kalender2026
      { AustrianLawLean.BAO.Selbstberechnet201.musterFall with
        unrichtig := .ja, antrag := some ⟨tagNr 2026 4 2, some (tagNr 2026 4 3)⟩ } = .muss := by decide

/-- **Frage:** Sie beantragen die Festsetzung erst am 3. März 2027, mehr als ein Jahr nach der Bekanntgabe vom 2. März 2026. Kann die
Behörde die falsche Berechnung deshalb noch berichtigen?
**Antwort:** Nein. Ohne Wiederaufnahme- oder Abänderungsgrund führt ein verspäteter Antrag zu keiner Festsetzung. -/
theorem frage_festsetzung_nach_jahr :
    AustrianLawLean.BAO.Selbstberechnet201.festsetzung kalender2026
      { AustrianLawLean.BAO.Selbstberechnet201.musterFall with
        unrichtig := .ja, antrag := some ⟨tagNr 2027 3 3, some (tagNr 2027 3 4)⟩ } = .nicht := by decide

end AustrianLawLean.Fragen.SchaetzungUndZeugenImSteuerverfahren
