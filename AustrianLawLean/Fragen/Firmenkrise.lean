import AustrianLawLean.URG.Haftung
import AustrianLawLean.URG.Verfahren
import AustrianLawLean.URG.Wirkungen

/-!
# Fragen: Die Firma ist in Gefahr, aber noch nicht insolvent

Beispielfragen an die Module zum Unternehmensreorganisationsgesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Firmenkrise

open AustrianLawLean.URG.Haftung
open AustrianLawLean.URG.Verfahren (zustimmungGilt werErfaehrt Nachricht Empfaenger)
open AustrianLawLean.URG.Wirkungen (klausel)

/-- **Frage:** Ich leite allein eine GmbH. Der Abschlussprüfer warnt mich: zu wenig Eigenkapital, zu hohe Schulden. Was passiert, wenn ich nichts tue? **Antwort:** Wird die GmbH in den nächsten zwei Jahren insolvent, haften Sie persönlich mit bis zu 100.000 Euro, auch ohne Schuld (§ 22 URG).
    Beantragen Sie sofort ein Reorganisationsverfahren und führen es ordentlich weiter, vermeiden Sie das. Auch das Gutachten eines befugten Prüfers hilft, wenn Sie es sofort einholen und es keinen Bedarf findet. Später hilft Ihnen noch, wenn der Prüfer in den zwei Jahren beim nächsten Abschluss nicht mehr warnt, oder der Beweis, dass die Insolvenz andere Gründe hatte. -/
theorem frage_urg_warnung :
    URG.Reorganisation.haftung ⟨true, true, 30, some (6, URG.Reorganisation.krise), false, false⟩ false false false 25000000 = 10000000 ∧ URG.Reorganisation.haftung ⟨true, true, 30, some (6, URG.Reorganisation.krise), true, false⟩ false false false 25000000 = 0 ∧
    URG.Reorganisation.haftung ⟨true, true, 31, some (6, URG.Reorganisation.krise), false, false⟩ false false false 25000000 = 0 ∧ bleibt .warnung .nein .nein .nein .nein = .ja ∧ bleibt .warnung .nein (gutachtenSchuetzt .ja true true allePunkte) .nein .nein = .nein ∧ bleibt .warnung .nein .nein .nein .ja = .nein ∧
    bleibt .warnung .nein .nein (weitererSchuetzt .keineWarnung) .nein = .nein := by
  decide

/-- **Frage:** Ich wollte für unsere GmbH ein Reorganisationsverfahren beantragen. Die Gesellschafter mussten zustimmen und haben abgelehnt. Hafte ich trotzdem? **Antwort:** Nein. Wird die GmbH später insolvent, haften die Gesellschafter, die dagegen gestimmt haben (§ 25 URG).
    Wer sich enthalten hat, haftet nicht. Fehlte auch der Jahresabschluss, ist nicht sicher, dass Sie befreit sind. -/
theorem frage_urg_abgelehnt :
    let b := befreit .warnung ⟨true, some false, false⟩
    bleibt .warnung b .nein .nein .nein = .nein ∧ haftetStattdessen b .dagegen = .ja ∧ haftetStattdessen b .enthalten = .nein ∧ befreit .abschluss ⟨true, some false, false⟩ = .offen := by
  decide

/-- **Frage:** Mein Kunde ist im Reorganisationsverfahren. Ich habe ihm für den Plan ein Drittel der Rechnung erlassen. Jetzt stellt das Gericht das Verfahren ein. Bleibt es beim Nachlass? **Antwort:** Im Zweifel nicht, dann schuldet er Ihnen wieder alles (§ 7 URG).
    Der Nachlass gilt nur, wenn das Gericht das Verfahren aufhebt, weil der Plan gut ist. Anders ist es, wenn Sie ohne diese Bedingung zugestimmt haben. -/
theorem frage_urg_nachlass :
    zustimmungGilt .nein false = false ∧ zustimmungGilt .offen false = false ∧ zustimmungGilt .nein true = true ∧ zustimmungGilt .ja false = true := by
  decide

/-- **Frage:** Für meine Firma wurde ein Reorganisationsverfahren eingeleitet. Darf die Bank deshalb den ausbezahlten Kredit fällig stellen? **Antwort:** Nein, so eine Klausel ist unzulässig (§ 19 URG).
    Zahlen Sie Ihre Raten nicht, darf sie es, wenn das vereinbart ist. Öffentlich bekannt gemacht wird die Einleitung nicht. -/
theorem frage_urg_kredit :
    klausel .kreditFaellig .einleitung = .ausgeschlossen ∧ klausel .kreditFaellig .anderer = .nichtGeregelt ∧ (∀ n : Nachricht, Empfaenger.oeffentlichkeit ∉ werErfaehrt n) := by
  refine ⟨by decide, by decide, fun n => ?_⟩
  cases n <;> decide

end AustrianLawLean.Fragen.Firmenkrise
