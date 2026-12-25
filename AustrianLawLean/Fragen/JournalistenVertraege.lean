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
/-- **Frage:** Sie arbeiten ständig frei für ein Medienunternehmen in Österreich, das an einen Gesamtvertrag gebunden ist. Sie sind
    in keiner beteiligten Körperschaft Mitglied. Gilt der Vertrag für Sie?
    **Antwort:** Ja, wenn Sie in seinen Geltungsbereich fallen und kein anderer Gesamtvertrag für Sie abgeschlossen ist. -/
theorem frage_aussenseiter : giltFuerMitarbeiter ⟨2026, 12, 25⟩ musterUnternehmen true false false = some .ja := by decide

open JournG.Gesamtvertraege in
/-- **Frage:** Der Gesamtvertrag, der für Ihre freie Mitarbeit galt, ist am 1. März 2027 erloschen. Es gibt weder einen neuen
    Gesamtvertrag noch einen neuen Einzelvertrag. Gelten seine Regeln für Sie am 1. Juni noch?
    **Antwort:** Ja, die Wirkungen bleiben, wenn Sie unmittelbar davor erfasst waren. -/
theorem frage_nachwirkung : wirktNach ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ musterNachfolge = some .ja := by decide

open JournG.Gesamtvertraege in
/-- **Frage:** Ihr Gesamtvertrag schließt Sondervereinbarungen aus. Dürfen Sie trotzdem einzeln ein höheres Honorar vereinbaren?
    **Antwort:** Nein, der Ausschluss gilt auch dann, wenn die Abrede für Sie günstiger wäre. -/
theorem frage_journg_ausschluss : sondervereinbarungZulaessigNach17 true .nein .ja .nein = .nein := by decide

open JournG.Arbeitsvertrag in
/-- **Frage:** Sie haben am ersten Arbeitstag als Redakteurin oder Redakteur in Österreich nur mündlich erfahren, was in Ihrem
    Vertrag steht. Reicht das?
    **Antwort:** Nein, verlangt ist eine schriftliche Bescheinigung. -/
theorem frage_muendlich :
    maengel { musterBescheinigung with schriftlich := false } = [.nichtSchriftlich] := by decide

open JournG.Arbeitsvertrag in
/-- **Frage:** Vier Schiedsrichter wählen einen Obmann, und die Stimmen stehen zwei zu zwei. Ist jemand gewählt?
    **Antwort:** Nein, dafür braucht es die Mehrheit der Stimmen. -/
theorem frage_patt : obmannDurchWahl 2 = some false := by decide

open JournG.Arbeitsvertrag in
/-- **Frage:** Darf Ihr Arbeitsvertrag ein Recht kürzen, das Ihnen das Journalistengesetz gibt?
    **Antwort:** Nein, eine solche Klausel ist unwirksam. -/
theorem frage_unabdingbar : klauselWirksam .ja = .nein := by decide

end AustrianLawLean.Fragen.JournalistenVertraege
