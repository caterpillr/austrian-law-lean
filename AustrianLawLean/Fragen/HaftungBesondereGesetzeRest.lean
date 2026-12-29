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
/-- **Frage:** Ein Betreiber einer Kernanlage in Österreich will seine Haftpflichtversicherung abschließen. Reicht eine Versicherung mit 406 Millionen
    Euro je Versicherungsfall und 40,6 Millionen Euro für Zinsen und Kosten?
    **Antwort:** Ja, die Beträge reichen genau; ein Cent weniger beim Hauptbetrag reicht nicht. Der Versicherer muss außerdem in
    Österreich dazu berechtigt sein und es muss österreichisches Recht gelten (§§ 6 Abs 2 und 8 Atomhaftungsgesetz). -/
theorem frage_deckung_betrieb :
    deckungAusreichend (betriebHauptbetrag .kernanlage) (betriebZinsKosten .kernanlage)
      (betriebHauptbetrag .kernanlage) (betriebZinsKosten .kernanlage) = true ∧
    deckungAusreichend (betriebHauptbetrag .kernanlage - 1) (betriebZinsKosten .kernanlage)
      (betriebHauptbetrag .kernanlage) (betriebZinsKosten .kernanlage) = false := by
  decide

open AustrianLawLean.AtomHG.Haftung in
/-- **Frage:** Ich halte eine Strahlenquelle mit 400 Gigabecquerel als Privatperson in Österreich. Muss ich eine Haftpflichtversicherung haben?
    **Antwort:** Ja. Bei mehr als 370 Gigabecquerel muss es eine Haftpflichtversicherung mit mindestens 4,06 Millionen Euro sein
    (§ 10 Abs 2 Atomhaftungsgesetz). Darunter müssen Sie Vorsorge treffen; welche Art, ist offen. -/
theorem frage_radionuklid_privat :
    radionuklidDeckung .andere 400000 = .ja ∧
    radionuklidDeckung .andere 370000 = .offen := by
  decide

open AustrianLawLean.AtomHG.Haftung in
/-- **Frage:** Am 1. März 2003 konnte ich in Österreich wegen vorbeugender Maßnahmen gegen eine Strahlengefahr nicht arbeiten, ohne selbst
    verletzt zu sein, und habe 50 000 Euro Verdienst verloren. Wird mir das voll ersetzt?
    **Antwort:** Nein, höchstens 40 600 Euro je Person; das gilt für Ereignisse ab dem 1. Jänner 2002 (§ 11 Abs 4
    Atomhaftungsgesetz). Für Verletzte gilt diese Grenze nicht. -/
theorem frage_hoechstbetrag_atomhg :
    ersatzBegrenzt ⟨2003, 3, 1⟩ 5000000 = .betrag 4060000 := by
  decide

open AustrianLawLean.AtomHG.Haftung in
/-- **Frage:** Ich habe in Österreich am 1. Juni 2021 von einem Strahlenschaden und vom Verursacher erfahren. Der Schaden ist am 1. Juni 2019 entstanden.
    Am 1. Juni 2024 klage ich. Ist der Anspruch verjährt?
    **Antwort:** Nein, noch nicht. Die drei Jahre ab Kenntnis enden am 1. Juni 2024, einem Samstag; nach der angenommenen Verschiebungsregel
    (Art 5 EuFrÜb) am Montag, 3. Juni 2024. Die dreißig Jahre ab dem Schaden sind nicht erreicht. Eine Hemmung wird nicht geprüft
    (§ 20 Atomhaftungsgesetz). -/
theorem frage_verjaehrung_atomhg :
    verjaehrungsWertung argKalender ⟨2019, 6, 1⟩ ⟨2019, 6, 1⟩ ⟨2021, 6, 1⟩ none ⟨2024, 6, 1⟩ = .nein := by
  decide

/-! ## Heeresentschädigungsgesetz -/

open AustrianLawLean.HEG.Entschaedigung in
/-- **Frage:** Meine österreichische Heeresentschädigung wird neu festgestellt, und die neue Rente samt Zusatzrente ist niedriger als bisher. Bleibt es bei
    der alten Rente?
    **Antwort:** Ja, wenn die Rente aus dem Heeresversorgungsgesetz übergeleitet ist, die neue Rente niedriger ist als der aktuelle Betrag
    der Versehrtenrente mit der Schwerstbeschädigtenzulage und keine Besserung Ihres Gesundheitszustandes der Grund ist (§ 18 Abs 1 und 2
    Heeresentschädigungsgesetz). -/
theorem frage_besitzstand :
    neufeststellungRente ⟨2017, 3, 1⟩ true 54000 50000 52000 false = .bisherige 54000 := by
  decide

open AustrianLawLean.HEG.Entschaedigung in
/-- **Frage:** Meine österreichische Heeresentschädigung: Die Minderung der Erwerbsfähigkeit sinkt von 60 auf 45 vH. Muss der Erhöhungsbetrag wegfallen?
    **Antwort:** Ja, nach § 26 Abs 2 Heeresentschädigungsgesetz ist er dann einzustellen. Bleibt die Minderung bei 50 vH oder darüber,
    verlangt diese Vorschrift keine Einstellung. -/
theorem frage_erhoehung :
    erhoehungVerlangtEinstellung 60 45 = .ja := by
  decide

open AustrianLawLean.HEG.Entschaedigung in
/-- **Frage:** Ich bekomme in Österreich eine einkommensabhängige Leistung aus dem Heeresentschädigungsgesetz. Am 3. März 2017 habe ich erfahren, dass
    sich mein Einkommen geändert hat. Bis wann muss ich es melden?
    **Antwort:** Bis Freitag, 17. März 2017, wenn zwei Wochen ab dem Tag der Kenntnis gerechnet werden (§ 37 Satz 1
    Heeresentschädigungsgesetz; der Tag der Kenntnis zählt nicht mit). Die Anzeigepflicht entfällt, sobald Sie erstmals eine aus
    Altersgründen gewährte Pension gemeldet haben (§ 37 Satz 2). -/
theorem frage_anzeige_heg :
    anzeigeRechtzeitig Regel.zivilrecht argKalender false ⟨2017, 3, 3⟩ ⟨2017, 3, 17⟩ = some .ja ∧
    anzeigeRechtzeitig Regel.zivilrecht argKalender true ⟨2017, 3, 3⟩ ⟨2017, 3, 18⟩ = none := by
  decide

end AustrianLawLean.Fragen.HaftungBesondereGesetzeRest
