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

/-- **Frage:** Darf mein Therapeut mit mir nur telefonieren statt per Video?
**Antwort:** Offen. Der Text verlangt IT-gestützte oder fernmündliche Leistungen „jeweils synchron audio- und videobasiert“. Ein
Telefonat ohne Bild ist damit nicht sicher erfasst. In jedem Fall braucht es eine fachlich oder örtlich begründete Notwendigkeit
und Ihr Einvernehmen (§ 39 Abs 1 PThG 2024). -/
theorem frage_nur_telefon :
    Berufssitz.onlineZulaessig ⟨.telefon, .ja, true, .ja⟩ = .offen := by decide

/-- **Frage:** Ich möchte aus Bequemlichkeit immer online zur Therapie. Geht das?
**Antwort:** Nein, der Wunsch allein genügt nicht. Es braucht eine fachlich oder örtlich begründete Notwendigkeit, die
dokumentiert wird (§ 39 PThG 2024). -/
theorem frage_online_aus_bequemlichkeit :
    Berufssitz.onlineZulaessig ⟨.videoSynchron, .nein, true, .ja⟩ = .nein := by decide

/-- **Frage:** Darf eine Psychotherapeutin frei in ihrem Wohnzimmer arbeiten?
**Antwort:** Nein, der Praxisort muss vom privaten Wohnbereich klar und eindeutig getrennt sein (§ 38 Abs 3 PThG 2024). -/
theorem frage_praxis_im_wohnzimmer : Berufssitz.ortGeeignet .ja .nein = .nein := by decide

/-- **Frage:** Eine Therapeutin aus Deutschland will zwei Wochen in Österreich arbeiten. Darf sie einfach anfangen?
**Antwort:** Nein, wenn die Tätigkeit einen Aufenthalt in Österreich braucht und sie das noch nicht gemeldet hat. Außer in
dringenden Fällen (dann Meldung unverzüglich danach) braucht es vorher die vollständige Meldung; prüft die Behörde dann die
Qualifikation, ist auch deren Ausgang abzuwarten (§ 34 Abs 2, 4 und 7 PThG 2024). Wer nur an einer Ausbildungseinrichtung lehrt,
für den gilt statt dessen die Bekanntgabe nach § 36. -/
theorem frage_therapeutin_aus_deutschland :
    Dienstleistung.beginnZulaessig ⟨true, false, .nein, .keine⟩ = .nein := by decide

/-- **Frage:** Mein Abschluss aus dem Ausland wird anerkannt, ich habe die Ausgleichsmaßnahme bestanden. Darf ich jetzt therapieren?
**Antwort:** Nein, erst mit der Eintragung in die Berufsliste (§ 28 Abs 6 PThG 2024). -/
theorem frage_ausgleich_bestanden : Anerkennung.berechtigtZurAusuebung true false = false := by rfl

/-- **Frage:** Ich habe die Eignungsprüfung zweimal nicht bestanden. Darf ich noch einmal antreten?
**Antwort:** Ja, ein drittes Mal; ein viertes nicht (§ 31 Abs 1 PThG 2024). -/
theorem frage_dritter_antritt :
    Anerkennung.nochEinAntritt 2 = true ∧ Anerkennung.nochEinAntritt 3 = false := by decide

/-- **Frage:** Jemand arbeitet als Psychotherapeut ohne Berechtigung. Wie hoch ist die Strafe höchstens?
**Antwort:** Offen ohne die Umstände: ohne schwerwiegende Gefahr und ohne zwei frühere Strafen 15 000 Euro, sonst 25 000 Euro
(§ 55 Abs 1 und 3 PThG 2024). -/
theorem frage_strafe_ohne_berechtigung :
    Strafen.hoechstmass .unbefugteAusuebung .nein Strafen.ohneVorstrafen = .bis 15000 ∧
    Strafen.hoechstmass .unbefugteAusuebung .ja Strafen.ohneVorstrafen = .bis 25000 := by decide

/-- **Frage:** Ein Arzt bekommt von meiner Therapeutin Geld dafür, dass er mich geschickt hat. Ist diese Abmachung gültig?
**Antwort:** Nein, Vergütungen für Zuweisungen sind verboten, das Geschäft ist nichtig (§ 49 PThG 2024). -/
theorem frage_provision : Strafen.nichtig ⟨true, true, false⟩ = true := by decide

end AustrianLawLean.Fragen.PsychotherapieAnerkennung
