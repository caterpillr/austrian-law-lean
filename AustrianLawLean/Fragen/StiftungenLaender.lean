import AustrianLawLean.KtnSFG.Fristen
import AustrianLawLean.WrSFG.Fristen

/-!
# Fragen: Fristen und Prüfpflicht bei Stiftungen in Kärnten und Wien

Beispielfragen zu `KtnSFG/Fristen.lean` (Kärntner Stiftungs- und Fondsgesetz) und `WrSFG/Fristen.lean` (Wiener Landes-Stiftungs- und Fondsgesetz).
Die Antworten gelten im Modell; die Zählweise und die Verschiebung auf einen Werktag sind dort als Annahmen genannt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StiftungenLaender

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ich bin in Kärnten am 15. März 2027 zum Stiftungskurator bestellt worden. Muss ich die Stiftungssatzung bis 15. September 2027 vorlegen?
    **Antwort:** Ja, sechs Monate nach der Bestellung (§ 6 Abs 4 lit b K-SFG). Am 16. September 2027 ist es zu spät. -/
theorem frage_kaernten_kurator :
    AustrianLawLean.KtnSFG.Fristen.rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = .ja ∧
    AustrianLawLean.KtnSFG.Fristen.rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = .nein := by
  decide +kernel

/-- **Frage:** In Kärnten wird am Sonntag, 29. August 2027 ein weiteres Stiftungsorgan bestellt. Reicht es, wenn die Meldung an die Behörde am Montag, 13. September 2027 eingeht?
    **Antwort:** Das ist offen. Bis einschließlich Sonntag, 12. September 2027 ist die Meldung rechtzeitig (zwei Wochen, § 10 Abs 4 K-SFG). Am Dienstag, 14. September 2027 ist es zu spät.
    Ob der Montag noch zählt, hängt davon ab, ob das Ende auf den nächsten Werktag rückt; das Gesetz sagt es nicht. -/
theorem frage_kaernten_bekanntgabe :
    AustrianLawLean.KtnSFG.Fristen.rechtzeitig .organBekanntgabe ⟨2027, 8, 29⟩ ⟨2027, 9, 12⟩ = .ja ∧
    AustrianLawLean.KtnSFG.Fristen.rechtzeitig .organBekanntgabe ⟨2027, 8, 29⟩ ⟨2027, 9, 13⟩ = .offen ∧
    AustrianLawLean.KtnSFG.Fristen.rechtzeitig .organBekanntgabe ⟨2027, 8, 29⟩ ⟨2027, 9, 14⟩ = .nein := by
  decide +kernel

/-- **Frage:** Ich bin in Wien am 15. März 2027 zum Stiftungskurator bestellt worden. Ist eine Vorlage der Stiftungssatzung am 15. September 2027
    noch rechtzeitig?
    **Antwort:** Nein. In Wien endet die Frist drei Monate nach der Bestellung, also am 15. Juni 2027 (§ 7 Abs 1 WrLSFG). Die Frist in Kärnten
    (sechs Monate) gilt dort nicht. -/
theorem frage_wien_kurator :
    AustrianLawLean.WrSFG.Fristen.rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = .nein ∧
    AustrianLawLean.WrSFG.Fristen.rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 6, 15⟩ = .ja := by
  decide +kernel

/-- **Frage:** Genügt es, wenn eine Stiftung in Wien den Rechnungsabschluss für das Jahr 2027 am 30. Juni 2028 vorlegt?
    **Antwort:** Ja. Die Frist ist bis Ende Juni 2028, also bis 30. Juni 2028 (§ 11 Abs 3 WrLSFG: „bis Ende Juni eines jeden Jahres“ für den Abschluss des
    abgelaufenen Kalenderjahres). Am 1. Juli 2028 ist es zu spät. -/
theorem frage_wien_abschluss :
    AustrianLawLean.WrSFG.Fristen.abschlussRechtzeitig 2027 ⟨2028, 6, 30⟩ = .ja ∧
    AustrianLawLean.WrSFG.Fristen.abschlussRechtzeitig 2027 ⟨2028, 7, 1⟩ = .nein := by
  decide +kernel

/-- **Frage:** Eine Stiftung in Wien hat ein Stiftungsvermögen von genau einer Million Euro. Muss sie eine Abschlussprüferin oder einen Abschlussprüfer
    bestellen?
    **Antwort:** Nein, nicht nach § 11 Abs 2a WrLSFG: Die Pflicht gilt für Stiftungen mit „mehr als einer Million Euro“. Bei einem Cent mehr
    (100 000 001 Cent) ist sie Pflicht. Ohne Angabe des Vermögens ist die Antwort offen. -/
theorem frage_wien_abschlusspruefung :
    AustrianLawLean.WrSFG.Fristen.abschlusspruefungPflicht (some 100000000) = .nein ∧
    AustrianLawLean.WrSFG.Fristen.abschlusspruefungPflicht (some 100000001) = .ja ∧
    AustrianLawLean.WrSFG.Fristen.abschlusspruefungPflicht none = .offen := by
  decide +kernel

end AustrianLawLean.Fragen.StiftungenLaender
