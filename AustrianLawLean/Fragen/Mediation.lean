import AustrianLawLean.ZivMediatG.Eintragung
import AustrianLawLean.ZivMediatG.Hemmung
import AustrianLawLean.ZivMediatG.Pflichten

/-!
# Fragen: Mediation in Zivilrechtssachen

Beispielfragen an die Module zum Zivilrechts-Mediations-Gesetz (`ZivMediatG/Eintragung.lean`, `ZivMediatG/Hemmung.lean`,
`ZivMediatG/Pflichten.lean`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Mediation

/-! ## Mediation in Zivilrechtssachen -/

open ZivMediatG.Eintragung in
/-- **Frage:** Ich bin Rechtsanwältin, 27 Jahre alt, habe eine Mediationsausbildung und eine Haftpflichtversicherung mit 400 000 Euro Versicherungssumme. Kann ich mich schon in die Liste der Mediatoren eintragen lassen?
    **Antwort:** Nein. Anspruch auf Eintragung hat nur, wer das 28. Lebensjahr vollendet hat (§ 9 Abs 1 Z 1 ZivMediatG); das Lebensjahr gilt mit dem Beginn des 28. Geburtstages als vollendet (§ 903 Satz 1 ABGB, Lesart des Modells). Am Tag vor dem 28. Geburtstag ist die Eintragung zu versagen, am 28. Geburtstag selbst (hier 14. 12. 2026) ist sie einzutragen, sofern Vertrauenswürdigkeit und Qualifikation feststehen. -/
theorem frage_eintragung_mit_siebenundzwanzig :
    musterBewerber.eintragung ⟨2026, 12, 13⟩ = .nein ∧ musterBewerber.eintragung ⟨2026, 12, 14⟩ = .ja := by decide

open ZivMediatG.Eintragung in
/-- **Frage:** Ich bin Notar und möchte Mediator werden, habe aber keine Ausbildung in Mediation. Ersetzt mein Beruf die Ausbildung?
    **Antwort:** Nein, jedenfalls nicht gänzlich oder weitgehend. Nach dem VwGH ersetzt die Ausbildung zu einem Quellberuf wie dem Notariat die Ausbildung zum Mediator nicht gänzlich oder weitgehend; dass auch ein Angehöriger eines Quellberufs eine grundlegende Ausbildung in Mediation braucht, begründet der VwGH mit § 34 iVm § 29 (VwGH 2006/06/0220, Rechtssatz X04). Im Modell ist die fachliche Qualifikation ohne Mediationsausbildung „nein“, gleich ob ein Quellberuf vorliegt (für § 9 insgesamt eine Analogie). -/
theorem frage_notar_ohne_ausbildung :
    ({ mediationsausbildung := .nein, quellberuf := true } : Qualifikation).fachlich = .nein := by decide

open ZivMediatG.Hemmung in
/-- **Frage:** Meine Forderung verjährt am 31. März 2027. Ich mache mit dem Gegner vom 1. Dezember 2026 bis 15. Februar 2027 eine Mediation bei einem eingetragenen Mediator, die gehörig fortgesetzt wird. Verjährt sie trotz der Mediation schon am 31. März 2027?
    **Antwort:** Nein, die Verjährung ist gehemmt, und nach der Rechnung des Modells endet sie erst am 16. Juni 2027: Der Hemmungszeitraum von 77 Tagen (beide Randtage mitgezählt, Lesart des Modells) wird an das Ende angehängt (§ 22 Abs 1 ZivMediatG). Ob die Mediation „gehörig fortgesetzt“ wurde, ist eine Wertung; das Modell nimmt sie hier als bejaht an. -/
theorem frage_verjaehrung_gehemmt :
    musterMediation.hemmungWirkt = .ja ∧
    musterMediation.fristende (Grundlagen.Datum.toTag ⟨2027, 3, 31⟩) = some (Grundlagen.Datum.toTag ⟨2027, 6, 16⟩) ∧
    musterMediation.fristendeSicher (Grundlagen.Datum.toTag ⟨2027, 3, 31⟩) = some (Grundlagen.Datum.toTag ⟨2027, 6, 16⟩) := by decide

open ZivMediatG.Hemmung in
/-- **Frage:** Wir haben die Mediation bei einer Mediatorin gemacht, die nicht in die Liste der Mediatoren eingetragen ist. Wird dadurch die Verjährung gehemmt?
    **Antwort:** Nein. § 22 Abs 1 ZivMediatG hemmt nur durch eine Mediation „durch einen eingetragenen Mediator“; die Mediation durch eine nicht eingetragene Person ist zulässig, hemmt aber nicht (VwGH 2006/06/0220, Rechtssatz X01). Das gilt unabhängig davon, ob die Mediation gehörig fortgesetzt wurde. -/
theorem frage_nicht_eingetragen :
    ∀ m : Mediation, m.eingetragenerMediator = false → m.hemmungWirkt = .nein :=
  fun m h => (nicht_eingetragen_keine_hemmung m h ⟨2027, 1, 1⟩).1

open ZivMediatG.Pflichten in
/-- **Frage:** Unsere Mediation bei einem eingetragenen Mediator ist beendet. Darf der Mediator jetzt für eine von uns beiden im selben Konflikt als Anwalt tätig werden, um die Einigung umzusetzen?
    **Antwort:** Ja, aber nur mit Zustimmung aller betroffenen Parteien (und im Rahmen seiner beruflichen Befugnisse) und nur zur Umsetzung des Mediationsergebnisses (§ 16 Abs 1 Satz 3 ZivMediatG; ob es eine Umsetzung ist, ist eine Wertung). Fehlt die Zustimmung einer Partei, dann nein; während der Mediation darf er im Konflikt in keinem Fall vertreten oder beraten. -/
theorem frage_mediator_nach_mediation :
    darfTaetigSein .nach .ja true true = .ja ∧ darfTaetigSein .nach .ja true false = .nein ∧
    darfTaetigSein .waehrend .ja true true = .nein := by decide

open ZivMediatG.Pflichten in
/-- **Frage:** Der eingetragene Mediator hat unsere vertraulichen Angaben seinem Bekannten erzählt und uns dadurch geschadet. Wird er verfolgt, solange ich die Verfolgung nicht verlange?
    **Antwort:** Nein, solange der Verletzte die Verfolgung nicht verlangt: Die Tat nach § 31 ZivMediatG ist nur auf Verlangen des Verletzten zu verfolgen (Abs 3). Strafbar ist sie trotzdem, wenn das berechtigte Interesse verletzt und keine Rechtfertigung nach Abs 2 gegeben ist; die Freiheitsstrafe reicht bis zu sechs Monaten oder die Geldstrafe bis zu 360 Tagessätzen. -/
theorem frage_verschwiegenheit_ohne_anzeige :
    { musterOffenbarung with verlangen := false }.strafbar = .ja ∧
    { musterOffenbarung with verlangen := false }.verfolgbar = .nein ∧
    musterOffenbarung.verfolgbar = .ja ∧ hoechstTagessaetze = 360 ∧ hoechstFreiheitsstrafeMonate = 6 := by decide

end AustrianLawLean.Fragen.Mediation
