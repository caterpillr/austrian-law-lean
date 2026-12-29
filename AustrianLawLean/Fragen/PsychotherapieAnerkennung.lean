import AustrianLawLean.PsychThG.Anerkennung
import AustrianLawLean.PsychThG.Berufssitz
import AustrianLawLean.PsychThG.Dienstleistung
import AustrianLawLean.PsychThG.Strafen

/-!
# Fragen: Psychotherapie, Berufssitz, Ausland und Strafen (§§ 28 bis 39, 49, 55 PThG 2024)

Beispielfragen an die Module `PsychThG.Berufssitz`, `PsychThG.Dienstleistung`, `PsychThG.Anerkennung` und `PsychThG.Strafen`.
Die Antworten gelten im Modell (Fassung 28. Dezember 2026). Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 28. Dezember 2026, Psychotherapiegesetz 2024 (Gesetzesnummer `20012578`): § 28 (`NOR40261799`),
§ 34 (`NOR40261805`), § 39 (`NOR40261810`), § 49 (`NOR40261820`), § 55 (`NOR40261826`).
-/

namespace AustrianLawLean.Fragen.PsychotherapieAnerkennung

open AustrianLawLean.PsychThG
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Darf Ihre Psychotherapeutin in Österreich mit Ihnen nur telefonieren statt per Video?
**Antwort:** Nein. Therapie aus der Ferne muss mit Ton und Bild zugleich stattfinden, ein Telefonat ohne Bild reicht nicht (§ 39 Abs 1
Psychotherapiegesetz 2024). Auch per Video braucht es eine fachlich oder örtlich begründete Notwendigkeit und Ihr Einverständnis. -/
theorem frage_psychotherapie_nur_telefon :
    Berufssitz.onlineZulaessig ⟨.telefon, .ja, true, .ja⟩ = .nein := by decide

/-- **Frage:** Sie möchten aus Bequemlichkeit immer online zur Psychotherapie in Österreich. Geht das?
**Antwort:** Nein, Ihr Wunsch allein genügt nicht. Es braucht eine fachlich oder örtlich begründete Notwendigkeit, die aufgeschrieben
wird (§ 39 Psychotherapiegesetz 2024). -/
theorem frage_online_aus_bequemlichkeit :
    Berufssitz.onlineZulaessig ⟨.videoSynchron, .nein, true, .ja⟩ = .nein := by decide

/-- **Frage:** Darf Ihre Psychotherapeutin in Österreich in ihrem Wohnzimmer arbeiten?
**Antwort:** Nein. Der Praxisraum muss vom privaten Wohnbereich klar und eindeutig getrennt sein (§ 38 Abs 3 Psychotherapiegesetz
2024). -/
theorem frage_praxis_im_wohnzimmer : Berufssitz.ortGeeignet .ja .nein = .nein := by decide

/-- **Frage:** Sie sind Psychotherapeutin aus Deutschland und wollen zwei Wochen in Österreich arbeiten. Dürfen Sie einfach anfangen?
**Antwort:** Nein, Sie müssen sich vorher vollständig beim Gesundheitsministerium melden. Nur in dringenden Fällen reicht die Meldung
unverzüglich danach. Prüft die Behörde dann Ihre Ausbildung, müssen Sie das Ergebnis abwarten (§ 34 Psychotherapiegesetz 2024). Wer nur
an einer Ausbildungsstätte unterrichtet, meldet sich stattdessen dort. -/
theorem frage_therapeutin_aus_deutschland :
    Dienstleistung.beginnZulaessig ⟨true, false, .nein, .keine⟩ = .nein := by decide

/-- **Frage:** Ihr ausländischer Abschluss wird in Österreich anerkannt und Sie haben die Ausgleichsmaßnahme bestanden. Dürfen Sie jetzt
therapieren?
**Antwort:** Nein, erst wenn Sie in der Berufsliste eingetragen sind (§ 28 Abs 6 Psychotherapiegesetz 2024). -/
theorem frage_ausgleich_bestanden :
    Eintragung.berechtigt { Eintragung.musterPerson with eingetragen := false } ⟨2027, 1, 1⟩ = some .nein := by decide

/-- **Frage:** Sie haben die Eignungsprüfung für Psychotherapie in Österreich zweimal nicht bestanden. Dürfen Sie noch einmal antreten?
**Antwort:** Ja, ein drittes Mal, aber nicht ein viertes (§ 31 Abs 1 Psychotherapiegesetz 2024). -/
theorem frage_psychotherapie_dritter_antritt :
    Anerkennung.nochEinAntritt 2 = true ∧ Anerkennung.nochEinAntritt 3 = false := by decide

/-- **Frage:** Jemand bietet Ihnen in Österreich ohne Berechtigung Psychotherapie an. Wie hoch ist die Verwaltungsstrafe höchstens?
**Antwort:** Höchstens 25 000 Euro. Ohne schwerwiegende Gefahr und ohne zwei frühere Strafen sind es höchstens 15 000 Euro (§ 55
Psychotherapiegesetz 2024). -/
theorem frage_strafe_ohne_berechtigung :
    Strafen.hoechstmass .unbefugteAusuebung .nein Strafen.ohneVorstrafen = .bis 15000 ∧
    Strafen.hoechstmass .unbefugteAusuebung .ja Strafen.ohneVorstrafen = .bis 25000 := by decide

/-- **Frage:** Ein Arzt bekommt in Österreich von Ihrer Psychotherapeutin Geld dafür, dass er Sie zu ihr geschickt hat. Ist die
Abmachung gültig?
**Antwort:** Nein. Geld für Zuweisungen ist verboten, die Abmachung ist nichtig (§ 49 Psychotherapiegesetz 2024). -/
theorem frage_psychotherapie_provision : Strafen.nichtig ⟨true, true, false⟩ = true := by decide

end AustrianLawLean.Fragen.PsychotherapieAnerkennung
