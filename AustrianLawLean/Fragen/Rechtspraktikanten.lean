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
/-- **Frage:** Ich bin im siebten Monat meiner Gerichtspraxis. Wenn das Monatsentgelt der Entlohnungsgruppe v1, Entlohnungsstufe 1, 3 000 Euro beträgt,
    bekomme ich dann 1 500 Euro Ausbildungsbeitrag, und ab dem achten Monat 3 000 Euro? (§ 17 Abs 1 RPG)
    **Antwort:** Ja, im siebten Monat 50 vH (1 500 Euro), ab dem achten Monat 100 vH (3 000 Euro); das gilt ohne Kürzung und
    ohne Halbierung in Strafsachen (Annahme: keine Strafsachen, kein Ausschluss nach § 18 Abs 4). -/
theorem frage_halbe_dann_ganze_beitrag :
    monatsbetrag 300000 7 = 150000 ∧ monatsbetrag 300000 8 = 300000 := by
  decide

open AustrianLawLean.RPG.Ausbildungsbeitrag in
/-- **Frage:** Ich höre nach 20 Tagen eines Monats mit der Gerichtspraxis auf, ehe der letzte Arbeitstag des Monats kommt. Ist
    mein Beitrag für diesen Monat ein Teil des vollen Betrags von 1 500 Euro, nämlich 1 000 Euro? (§ 18 Abs 1 RPG)
    **Antwort:** Ja, 20 von 30 Tagen ergeben 1 000 Euro; das Modell setzt voraus, dass der Teilbetrag fällig ist (Annahme 5). -/
theorem frage_teilbetrag_zwanzig_tage : teilbetrag 150000 20 = some 100000 := by
  decide

open AustrianLawLean.RPG.Dauer in
/-- **Frage:** Ich habe außer der Freistellung insgesamt 13 Arbeitstage gefehlt. Ist meine Gerichtspraxis dann unterbrochen?
    (§ 15 RPG)
    **Antwort:** Ja, denn mehr als zwölf Arbeitstage unterbrechen; zwölf Tage wären noch nicht genug. Die Freistellung zählt nicht
    mit, und die Tage sind insgesamt zu zählen. -/
theorem frage_zwoelf_und_dreizehn_tage :
    unterbrochenDurchAbwesenheit 12 = false ∧ unterbrochenDurchAbwesenheit 13 = true := by
  decide

open AustrianLawLean.RPG.Dauer in
/-- **Frage:** Meine Gerichtspraxis ist seit dem 1. Jänner 2020 unterbrochen. Gilt sie am 1. April 2022 als beendet, am 31. März 2022
    noch nicht? (§ 14 Abs 3 RPG)
    **Antwort:** Ja, nach 27 Monaten der Unterbrechung gilt sie als beendet: am 1. April 2022 ja, am 31. März 2022 noch nicht.
    Das setzt voraus, dass die Unterbrechung seit dem 1. Jänner 2020 ununterbrochen andauert (keine Fortsetzung). Nach der
    Gegenlesart (§ 902 Abs 2 ABGB) wäre sie erst nach Ablauf des 1. April 2022 beendet. -/
theorem frage_27_monate_beendet :
    beendetDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2022, 3, 31⟩ = false ∧
      beendetDurchUnterbrechung ⟨2020, 1, 1⟩ ⟨2022, 4, 1⟩ = true := by
  decide

open AustrianLawLean.RPG.Dauer in
/-- **Frage:** Ich bin am festgesetzten Monatsersten nicht angetreten, weil ich krank war. Ich habe am Tag nach dem Ende der
    Krankheit angefangen, am zwölften Arbeitstag nach dem Monatsersten. Bleibt mein Zulassungsbescheid, wenn die Krankheit den
    Nichtantritt rechtfertigt und ich das innerhalb einer Woche dargetan habe? (§ 3 Abs 1 RPG)
    **Antwort:** Ja, wenn der Nichtantritt innerhalb einer Woche nach § 10 RPG gerechtfertigt ist, die Angelobung nicht verweigert wird
    und der Antritt am Tag nach dem Wegfall der Krankheit und höchstens am zwölften Arbeitstag erfolgt. Ob die Krankheit so gilt,
    entscheidet das Modell nicht: Es nimmt die Rechtfertigung als Eingabe. -/
theorem frage_krank_am_monatsersten :
    ausserKraft false false AustrianLawLean.Grundlagen.Wertung.Wertung.ja true 12
      = AustrianLawLean.Grundlagen.Wertung.Wertung.nein := by
  decide

end AustrianLawLean.Fragen.Rechtspraktikanten
