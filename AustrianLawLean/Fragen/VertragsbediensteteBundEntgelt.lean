import AustrianLawLean.VBG.Bezuege
import AustrianLawLean.VBG.Einstufung
import AustrianLawLean.VBG.Entgeltschemata

/-!
# Fragen: Vertragsbedienstete des Bundes (Entgelt, Zuschuss, Verjährung)

Beispielfragen an die Module `VBG.Entgeltschemata`, `VBG.Einstufung` und `VBG.Bezuege`. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.VertragsbediensteteBundEntgelt

open AustrianLawLean.VBG.Entgeltschemata in
/-- **Frage:** Ich bin Vertragsbedienstete beim Bund in Österreich im alten Schema I, Entlohnungsgruppe b, Stufe 1. Wie hoch ist 2027 mein
Monatsentgelt bei Vollzeit?
**Antwort:** 2 526,50 Euro brutto, nach der Tabelle, die seit 1. Juli 2026 gilt. Das ist das Tabellenentgelt ohne Zulagen und nur für
das Schema I; für die Gruppen v1 bis v5 gilt eine andere Tabelle. -/
theorem frage_vbgbund_schema_eins : entgeltEins .b 1 = some 252650 := by
  decide

open AustrianLawLean.VBG.Bezuege in
/-- **Frage:** Wann bekomme ich als Vertragsbediensteter des Bundes in Österreich 2027 die vierte Sonderzahlung?
**Antwort:** Am 15. November 2027. Wäre das kein Arbeitstag, käme sie am Arbeitstag davor. -/
theorem frage_vbgbund_vierte_sonderzahlung :
    auszahlungSonderzahlung AustrianLawLean.GehG.Bezuege.werktag 2027 4 none = ⟨2027, 11, 15⟩ := by
  decide

open AustrianLawLean.VBG.Bezuege in
/-- **Frage:** Mein Kind kam am 20. März 2027 zur Welt, ich bin Vertragsbedienstete beim Bund in Österreich und habe das erst am 21. April
gemeldet. Ab wann bekomme ich den Kinderzuschuss?
**Antwort:** Erst ab 1. Mai 2027. Mit einer Meldung bis 20. April hätten Sie ihn ab März bekommen. -/
theorem frage_vbgbund_kinderzuschuss :
    kinderzuschussAb ⟨2027, 1, 11⟩ ⟨2027, 3, 20⟩ ⟨2027, 3, 20⟩ ⟨2027, 4, 21⟩ = ⟨2027, 5, 1⟩ := by
  decide

open AustrianLawLean.VBG.Bezuege in
/-- **Frage:** Der Bund in Österreich hat mir als Vertragsbediensteter am 10. Februar 2027 zu viel ausgezahlt. Kann er das im Jahr 2030
noch zurückfordern?
**Antwort:** Ab dem 12. Februar 2030 ist die Rückforderung verjährt, wenn die Verjährung nicht vorher unterbrochen wurde. Am 11. Februar
ist das offen, weil die drei Jahre an einem Sonntag enden. Ob Sie das Geld auch bei früherer Rückforderung behalten dürfen, ist damit
nicht beantwortet. -/
theorem frage_vbgbund_uebergenuss :
    rueckforderungVerjaehrung ⟨2027, 2, 10⟩ ⟨2030, 2, 12⟩ false = .verjaehrt ∧
    rueckforderungVerjaehrung ⟨2027, 2, 10⟩ ⟨2030, 2, 11⟩ false = .offen := by
  decide +kernel

open AustrianLawLean.VBG.Einstufung in
/-- **Frage:** Ich fange beim Bund in Österreich in der Entlohnungsgruppe v1 ohne Hochschulabschluss an. Wie viele Monate werden mir als
Vorbildungsausgleich abgezogen, wenn ich nie studiert habe?
**Antwort:** 84 Monate, also sieben Jahre: fünf allgemein und zwei, weil in v1 jeder Hochschulabschluss fehlt. Abgezogen wird vom
Besoldungsdienstalter, das die Entlohnungsstufe bestimmt; unter die Stufe 1 geht es nicht. Schließen Sie später ein passendes Studium ab,
wird neu bemessen. -/
theorem frage_vbgbund_vorbildungsausgleich : vorbildungsausgleich .v1 .keiner [] = 84 := by
  decide

end AustrianLawLean.Fragen.VertragsbediensteteBundEntgelt
