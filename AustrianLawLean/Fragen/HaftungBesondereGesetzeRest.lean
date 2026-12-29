import AustrianLawLean.AtomHG.Haftung
import AustrianLawLean.HEG.Entschaedigung

/-!
# Fragen: Atomhaftungsgesetz und Heeresentschädigungsgesetz

Beispielfragen zur Deckung, zu Radionukliden, zum Höchstbetrag und zur Verjährung nach dem Atomhaftungsgesetz 1999 sowie zum
Besitzstand, zum Erhöhungsbetrag und zur Anzeigefrist nach dem Heeresentschädigungsgesetz. Die Antworten gelten für die am
29. Dezember 2026 geltende Fassung, mit den in den Modulen genannten Lesarten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.HaftungBesondereGesetzeRest

open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-! ## Atomhaftungsgesetz 1999 -/

open AustrianLawLean.AtomHG.Haftung in
/-- **Frage:** Ein Betreiber einer Kernanlage will seine Haftpflichtversicherung abschließen. Reicht eine Versicherung mit 406 Millionen
    Euro je Versicherungsfall und 40,6 Millionen Euro für Zinsen und Kosten?
    **Antwort:** Ja, genau dieser Betrag reicht (§ 6 Abs 2 Atomhaftungsgesetz). Ein Cent weniger beim Hauptbetrag reicht nicht. -/
theorem frage_deckung_betrieb :
    deckungAusreichend (betriebHauptbetrag .kernanlage) (betriebZinsKosten .kernanlage)
      (betriebHauptbetrag .kernanlage) (betriebZinsKosten .kernanlage) = true ∧
    deckungAusreichend (betriebHauptbetrag .kernanlage - 1) (betriebZinsKosten .kernanlage)
      (betriebHauptbetrag .kernanlage) (betriebZinsKosten .kernanlage) = false := by
  decide

open AustrianLawLean.AtomHG.Haftung in
/-- **Frage:** Ich halte eine Strahlenquelle mit 400 Gigabecquerel als Privatperson. Muss ich eine Haftpflichtversicherung haben?
    **Antwort:** Ja, bei mehr als 370 Gigabecquerel ist eine Haftpflichtversicherung mit mindestens 4,06 Millionen Euro Pflicht
    (§ 10 Abs 2 Atomhaftungsgesetz). Ist die Quelle schwächer, ist das Ausmaß offen. -/
theorem frage_radionuklid_privat :
    radionuklidDeckung .andere 400000 = .ja ∧
    radionuklidDeckung .andere 370000 = .offen := by
  decide

open AustrianLawLean.AtomHG.Haftung in
/-- **Frage:** Ich habe am 1. Juni 2021 von einem Strahlenschaden und vom Verursacher erfahren. Am 1. Juni 2024 klage ich. Ist der
    Anspruch verjährt?
    **Antwort:** Nein, er ist noch nicht verjährt: Die drei Jahre enden erst am Montag, 3. Juni 2024, weil der 1. Juni 2024 ein Samstag
    ist (§ 20 Atomhaftungsgesetz). Eine Hemmung wird nicht geprüft. -/
theorem frage_verjaehrung_atomhg :
    verjaehrungsWertung argKalender ⟨2019, 6, 1⟩ ⟨2021, 6, 1⟩ none ⟨2024, 6, 1⟩ = .nein := by
  decide

/-! ## Heeresentschädigungsgesetz -/

open AustrianLawLean.HEG.Entschaedigung in
/-- **Frage:** Meine Heeresentschädigung wird neu festgestellt, und die neue Rente samt Zusatzrente ist niedriger als bisher. Bleibt es
    bei der alten Rente?
    **Antwort:** Ja, wenn die neue Rente niedriger ist als der aktuelle Betrag der übergeleiteten Versehrtenrente mit der
    Schwerstbeschädigtenzulage und keine Besserung Ihres Gesundheitszustandes der Grund ist (§ 18 Abs 1 und 2 Heeresentschädigungsgesetz). -/
theorem frage_besitzstand :
    neufeststellungRente ⟨2017, 3, 1⟩ 54000 50000 52000 false = .bisherige 54000 := by
  decide

open AustrianLawLean.HEG.Entschaedigung in
/-- **Frage:** Meine Minderung der Erwerbsfähigkeit sinkt von 60 auf 45 vH. Muss der Erhöhungsbetrag wegfallen?
    **Antwort:** Ja, nach § 26 Abs 2 Heeresentschädigungsgesetz ist er dann einzustellen. Bleibt die Minderung bei 50 vH oder darüber,
    verlangt diese Vorschrift keine Einstellung. -/
theorem frage_erhoehung :
    erhoehungVerlangtEinstellung 60 45 = .ja := by
  decide

open AustrianLawLean.HEG.Entschaedigung in
/-- **Frage:** Ich habe am 3. März 2017 erfahren, dass sich mein Einkommen geändert hat. Bis wann muss ich es melden?
    **Antwort:** Bis Freitag, 17. März 2017, wenn zwei Wochen ab dem Tag der Kenntnis gerechnet werden (§ 37 Heeresentschädigungsgesetz;
    der Tag der Kenntnis zählt nicht mit, siehe Modul). -/
theorem frage_anzeige_heg :
    anzeigeRechtzeitig Regel.zivilrecht argKalender ⟨2017, 3, 3⟩ ⟨2017, 3, 17⟩ = .ja := by
  decide

end AustrianLawLean.Fragen.HaftungBesondereGesetzeRest
