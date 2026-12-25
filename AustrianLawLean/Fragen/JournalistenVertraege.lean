import AustrianLawLean.JournG.Gesamtvertraege
import AustrianLawLean.JournG.Arbeitsvertrag

/-!
# Fragen: Journalistinnen und Journalisten (Gesamtverträge und Arbeitsvertrag)

Beispielfragen an die Module `JournG.Gesamtvertraege` und `JournG.Arbeitsvertrag`. Die Antworten gelten im Modell (siehe
Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.JournalistenVertraege

open AustrianLawLean.Grundlagen.Wertung

open JournG.Gesamtvertraege in
/-- **Frage:** Ich arbeite als ständige freie Mitarbeiterin oder ständiger freier Mitarbeiter für ein Medienunternehmen, das an
    einen Gesamtvertrag gebunden ist, bin aber selbst in keiner beteiligten Körperschaft Mitglied. Gilt der Vertrag für mich?
    **Antwort:** Ja, wenn Sie in seinen räumlichen, fachlichen und persönlichen Geltungsbereich fallen und solange nicht für Sie ein
    anderer Gesamtvertrag abgeschlossen wird (§ 19 Abs 3). -/
theorem frage_aussenseiter : giltFuerMitarbeiter ⟨2026, 12, 25⟩ musterUnternehmen true false false = some .ja := by decide

open JournG.Gesamtvertraege in
/-- **Frage:** Der Gesamtvertrag ist am 1. März 2027 erloschen, und weder ein neuer Gesamtvertrag noch ein neuer Einzelvertrag
    liegt vor. Gilt am 1. Juni 2027 noch, was er für mein Vertragsverhältnis regelte?
    **Antwort:** Ja, die Rechtswirkungen bleiben aufrecht (§ 23), wenn das Verhältnis unmittelbar vorher erfasst war. -/
theorem frage_nachwirkung : wirktNach ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ musterNachfolge = some .ja := by decide

open JournG.Gesamtvertraege in
/-- **Frage:** Der Gesamtvertrag schließt Sondervereinbarungen aus. Darf ich trotzdem ein höheres Honorar einzeln vereinbaren?
    **Antwort:** Nein, der Ausschluss geht der Günstigkeit vor (§ 17 Abs 3 Satz 2). -/
theorem frage_journg_ausschluss : sondervereinbarungZulaessigNach17 true .nein .ja .nein = .nein := by decide

open JournG.Arbeitsvertrag in
/-- **Frage:** Ich habe am ersten Arbeitstag als Redakteurin oder Redakteur nur mündlich erfahren, was in meinem Vertrag steht.
    Ist § 2 JournG damit erfüllt?
    **Antwort:** Nein, verlangt ist eine schriftliche Bescheinigung. -/
theorem frage_muendlich :
    maengel { musterBescheinigung with schriftlich := false } = [.nichtSchriftlich] := by decide

open JournG.Arbeitsvertrag in
/-- **Frage:** Die vier Schiedsrichter stimmen bei der Obmannwahl zwei zu zwei. Ist ein Obmann gewählt?
    **Antwort:** Nein. Die Wahl verlangt Stimmenmehrheit (im Modell drei von vier); dann wird ein Obmann bestellt (§ 12 Abs 2). -/
theorem frage_patt : obmannDurchWahl 2 = some false := by decide

open JournG.Arbeitsvertrag in
/-- **Frage:** Darf mein Arbeitsvertrag ein Recht kürzen, das mir das Journalistengesetz gibt?
    **Antwort:** Nein (§ 14). -/
theorem frage_unabdingbar : klauselWirksam .ja = .nein := by decide

end AustrianLawLean.Fragen.JournalistenVertraege
