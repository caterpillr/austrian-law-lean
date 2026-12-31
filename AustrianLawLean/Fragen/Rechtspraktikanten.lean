import AustrianLawLean.RPG.Ausbildungsbeitrag
import AustrianLawLean.RPG.Dauer

/-!
# Fragen: Rechtspraktikantinnen und Rechtspraktikanten

Beispielfragen an die Module `RPG/Ausbildungsbeitrag` und `RPG/Dauer` (Rechtspraktikantengesetz). Die Antworten gelten im
Modell (siehe Dateikopf der Module). Das Monatsentgelt (v1, Entlohnungsstufe 1) ist eine Eingabe, keine Zahl des
Gesetzes. Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Rechtspraktikanten

/-! ## Rechtspraktikanten: Ausbildungsbeitrag und Dauer der Gerichtspraxis -/

open AustrianLawLean.RPG.Ausbildungsbeitrag in
/-- **Frage:** Sie sind im siebten Monat Ihrer Gerichtspraxis in Österreich, und das Vergleichsgehalt ist 3 000 Euro. Bekommen Sie
1 500 Euro Ausbildungsbeitrag und ab dem achten Monat 3 000 Euro?
**Antwort:** Ja. Bis zum siebten Monat ist es die Hälfte, ab dem achten der volle Betrag (§ 17 Abs 1 Rechtspraktikantengesetz). In
Strafsachen kann er ohne die nötigen Fähigkeiten halbiert sein, und wer eine Pension beziehen kann, bekommt nichts. -/
theorem frage_halbe_dann_ganze_beitrag :
    monatsbetrag 300000 7 = 150000 ∧ monatsbetrag 300000 8 = 300000 := by
  decide

open AustrianLawLean.RPG.Ausbildungsbeitrag in
/-- **Frage:** Sie hören in Österreich nach 20 Tagen eines Monats mit der Gerichtspraxis auf, noch vor dem letzten Arbeitstag. Ist der
Beitrag für diesen Monat 1 000 statt 1 500 Euro?
**Antwort:** Ja. Für jeden Tag gibt es ein Dreißigstel, also 20 Dreißigstel (§ 18 Abs 1 Rechtspraktikantengesetz). -/
theorem frage_teilbetrag_zwanzig_tage : teilbetrag 150000 20 = some 100000 := by
  decide

open AustrianLawLean.RPG.Dauer in
/-- **Frage:** Sie haben in Ihrer Gerichtspraxis in Österreich außerhalb der Freistellung insgesamt 13 Arbeitstage gefehlt. Ist die
Gerichtspraxis unterbrochen?
**Antwort:** Ja, denn mehr als zwölf Arbeitstage unterbrechen; zwölf wären noch nicht genug. Die Freistellung zählt dabei nicht mit
(§ 15 Rechtspraktikantengesetz). -/
theorem frage_zwoelf_und_dreizehn_tage :
    unterbrochenDurchAbwesenheit 12 = false ∧ unterbrochenDurchAbwesenheit 13 = true := by
  decide

open AustrianLawLean.RPG.Dauer in
/-- **Frage:** Ihre Gerichtspraxis in Österreich ist seit dem 1. Jänner 2020 durchgehend unterbrochen. Ist sie am 1. April 2022
beendet?
**Antwort:** Ja, nach 27 Monaten gilt sie als beendet, am 31. März 2022 noch nicht. Ob erst der Ablauf des 1. April zählt, ist nicht
ganz sicher (§ 14 Abs 3 Rechtspraktikantengesetz). -/
theorem frage_27_monate_beendet :
    beendetDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2022, 3, 31⟩ = false ∧
      beendetDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2022, 4, 1⟩ = true := by
  decide

open AustrianLawLean.RPG.Dauer in
/-- **Frage:** Sie waren am festgesetzten Monatsersten krank und haben die Gerichtspraxis in Österreich erst am zwölften Arbeitstag
angetreten. Bleibt Ihre Zulassung aufrecht?
**Antwort:** Ja, wenn die Krankheit den Nichtantritt rechtfertigt und Sie das innerhalb einer Woche dargelegt haben. Sie müssen außerdem
am Tag nach dem Ende der Krankheit angetreten sein und das Gelöbnis leisten (§ 3 Abs 1 Rechtspraktikantengesetz). -/
theorem frage_krank_am_monatsersten :
    ausserKraft false false AustrianLawLean.Grundlagen.Wertung.Wertung.ja true 12
      = AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by
  decide

end AustrianLawLean.Fragen.Rechtspraktikanten
