import AustrianLawLean.Formvorschriften.Uebersicht

/-!
# Fragen: Formvorschriften

Beispielfragen zu `Formvorschriften.Uebersicht`. Die Antworten gelten im Modell. Vereinbarungen, Kollektivverträge und andere
Gesetze können mehr verlangen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Formvorschriften

open AustrianLawLean.Formvorschriften.Uebersicht

/-- **Frage:** Reicht es, wenn Sie einer Bank per gewöhnlicher E-Mail schreiben, dass Sie für Ihren Bruder bürgen?
    **Antwort:** Nein. Die Bürgschaft braucht Ihre Unterschrift (§ 1346 Abs 2 ABGB). Eine gewöhnliche E-Mail ist keine Unterschrift
    (OGH RS0126251). Zahlen Sie trotzdem, bekommen Sie das Geld nicht zurück (§ 1432 ABGB). -/
theorem frage_buergschaft_mail :
    genuegt .buergschaft .text = false ∧ genuegt .buergschaft .unterschrift = true ∧
    folge .buergschaft = .heiltDurchZahlung := by decide +kernel

/-- **Frage:** Ihre Tante hat Ihnen mündlich ihr altes Auto geschenkt, es aber noch nicht übergeben. Können Sie es verlangen?
    **Antwort:** Nein. Ohne Übergabe braucht die Schenkung einen Notariatsakt (§ 943 ABGB, § 1 lit d Notariatsaktsgesetz). Gibt
    sie Ihnen das Auto wirklich, ist der Mangel geheilt. -/
theorem frage_schenkung_muendlich :
    genuegt .schenkung .muendlich = false ∧ genuegt .schenkung .notariatsakt = true ∧
    folge .schenkung = .heiltDurchUebergabe := by decide +kernel

/-- **Frage:** Sie haben Ihre Lehre nur mit Handschlag vereinbart. Ist der Lehrvertrag deshalb ungültig?
    **Antwort:** Nein. Er soll schriftlich geschlossen werden, ist aber auch ohne Schriftform nicht nichtig (§ 12 Abs 1 und 7 BAG). -/
theorem frage_lehrvertrag_muendlich :
    genuegt .lehrvertrag .muendlich = false ∧ folge .lehrvertrag = .giltTrotzdem := by decide +kernel

/-- **Frage:** Ihr Mietvertrag ist nur mündlich auf fünf Jahre befristet. Endet er nach fünf Jahren?
    **Antwort:** Nein, wenn das Mietrechtsgesetz gilt: Eine Befristung braucht die Unterschrift beider. Fehlt sie, ist der
    Vertrag unbefristet (§ 29 Abs 1 und 3 MRG). -/
theorem frage_befristung_muendlich :
    genuegt .mieteBefristet .muendlich = false ∧ genuegt .mieteBefristet .unterschrift = true ∧
    folge .mieteBefristet = .unbefristet := by decide +kernel

end AustrianLawLean.Fragen.Formvorschriften
