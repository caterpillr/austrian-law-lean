import AustrianLawLean.StmkGPVG.Wahl

/-!
# Fragen: Personalvertretung in steirischen Gemeinden

Beispielfragen an das Modul `StmkGPVG.Wahl` (Gemeinde-Personalvertretungsgesetz 1994, Steiermark). Die Antworten gelten für die Fassung vom
30. Dezember 2026 und beziehen sich nur auf die Gemeinden in der Steiermark. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PersonalvertretungGemeinde

open AustrianLawLean.StmkGPVG.Wahl
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Ich arbeite in einer Dienststelle einer steirischen Gemeinde mit 120 Bediensteten. Hat der Dienststellenausschuss dort sechs Personalvertreter?
**Antwort:** Ja. Die Zahl zählt je Dienststelle (Dienststellenversammlung). Bei mehr als 100 Bediensteten kommt für jede angefangene Hundertschaft ein
Personalvertreter dazu, hier also einer zu den fünf für bis zu 100 Bedienstete (§ 9 Abs 1 des Gemeinde-Personalvertretungsgesetzes 1994). -/
theorem frage_stmk_sechs_personalvertreter : anzahlPersonalvertreter 120 = some 6 := by
  decide

/-- **Frage:** Ich habe am 1. März 2027 in einer steirischen Gemeinde zu arbeiten begonnen. Darf ich bei einer Wahl mitstimmen, deren Stichtag der
18. April 2027 ist?
**Antwort:** Ja, die Dienstzeit reicht; ein Ausschluss nach § 23 Abs 2 ist dabei nicht geprüft. Wahlberechtigt ist, wer am Stichtag seit mindestens einem Monat Bediensteter der Gemeinde ist (§ 23 Abs 1). Am 1. April 2027 ist
dieser Monat voll, also am 18. April 2027 schon erfüllt. Ob Sie sonst wahlberechtigt sind, prüft das Modul nicht. -/
theorem frage_stmk_wahlrecht_stichtag : dienstzeitEinMonat ⟨2027, 3, 1⟩ ⟨2027, 4, 18⟩ = .ja := by
  decide

set_option maxRecDepth 100000 in
/-- **Frage:** In einer steirischen Gemeinde findet die Personalvertretungswahl am Sonntag, dem 6. Juni 2027, statt. Darf die Wahl am Montag,
dem 19. April 2027, ausgeschrieben werden?
**Antwort:** Nein. Die Ausschreibung muss spätestens sieben Wochen vor dem Wahltag erfolgen (§ 26 Abs 1). Der rechnerische Tag ist Sonntag, der
18. April 2027; ob ein Sonntag als Frist gilt, sagt der Text nicht, daher ist die Ausschreibung an diesem Tag offen. Am Montag, dem 19. April,
ist es zu spät. Keine Maßnahmen nach § 26 Abs 3 (COVID-19) angenommen. -/
theorem frage_stmk_ausschreibung_zu_spaet : ausschreibungSpaetestens ⟨2027, 6, 6⟩ ⟨2027, 4, 19⟩ .nein = .nein := by
  decide

end AustrianLawLean.Fragen.PersonalvertretungGemeinde
