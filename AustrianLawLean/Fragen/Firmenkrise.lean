import AustrianLawLean.URG.Haftung
import AustrianLawLean.URG.Verfahren
import AustrianLawLean.URG.Wirkungen

/-!
# Fragen: Die Firma ist in Gefahr, aber noch nicht insolvent

Beispielfragen an die Module zum Unternehmensreorganisationsgesetz. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Firmenkrise

open AustrianLawLean.URG.Haftung
open AustrianLawLean.URG.Verfahren (zustimmungGilt)
open AustrianLawLean.URG.Wirkungen (klausel)

/-- **Frage:** Ich leite allein eine GmbH, deren Abschluss geprüft werden muss. Der Abschlussprüfer warnt mich: zu wenig Eigenkapital, zu hohe Schulden. Was passiert, wenn ich nichts tue? **Antwort:** Wird die GmbH in den nächsten zwei Jahren insolvent, haften Sie persönlich mit bis zu 100.000 Euro, auch ohne Schuld (§ 22 URG).
    Beantragen Sie sofort ein Reorganisationsverfahren und führen es ordentlich weiter, vermeiden Sie das. Auch das Gutachten eines befugten Prüfers hilft, wenn Sie es sofort einholen und es keinen Bedarf findet. Später hilft noch, wenn der Prüfer beim nächsten Abschluss nicht mehr warnt oder Sie beweisen, dass die Insolvenz andere Gründe hatte. Für Banken, Versicherungen und Leasingfirmen gilt das Gesetz nicht. -/
theorem frage_urg_warnung :
    URG.Reorganisation.haftung ⟨true, true, 30, some (6, URG.Reorganisation.krise), false, false, false⟩ false false false 25000000 = some 10000000 ∧ URG.Reorganisation.haftung ⟨true, true, 30, some (6, URG.Reorganisation.krise), true, false, false⟩ false false false 25000000 = some 0 ∧
    URG.Reorganisation.haftung ⟨true, true, 31, some (6, URG.Reorganisation.krise), false, false, false⟩ false false false 25000000 = some 0 ∧ URG.Reorganisation.haftung ⟨false, true, 30, some (6, URG.Reorganisation.krise), false, false, false⟩ false false false 25000000 = some 0 ∧
    URG.Reorganisation.haftung ⟨true, true, 30, some (6, URG.Reorganisation.krise), false, false, true⟩ false false false 25000000 = some 0 ∧
    bleibt .warnung .nein .nein .nein .nein = .ja ∧ bleibt .warnung .nein (gutachtenSchuetzt .ja true true allePunkte) .nein .nein = .nein ∧ bleibt .warnung .nein .nein .nein .ja = .nein ∧
    bleibt .warnung .nein .nein (weitererSchuetzt .keineWarnung) .nein = .nein := by
  decide

/-- **Frage:** Ich wollte für unsere GmbH ein Reorganisationsverfahren beantragen. Die Gesellschafter mussten zustimmen und haben abgelehnt. Hafte ich, wenn die GmbH insolvent wird? **Antwort:** Nein, nach diesem Gesetz nicht (§ 25 URG).
    Hatte der Abschlussprüfer gewarnt, können bei einer Insolvenz in den nächsten zwei Jahren die Gesellschafter haften, die dagegen gestimmt haben. Wer sich enthalten hat, haftet nicht. Fehlte auch der Jahresabschluss, ist nicht sicher, dass Sie befreit sind. Andere Pflichten bleiben, etwa rechtzeitig Insolvenz anzumelden. -/
theorem frage_urg_abgelehnt :
    let b := befreit .warnung ⟨true, some false, false⟩
    bleibt .warnung b .nein .nein .nein = .nein ∧ haftetStattdessen .ja b .dagegen = .ja ∧ haftetStattdessen .nein b .dagegen = .nein ∧ haftetStattdessen .ja b .enthalten = .nein ∧ befreit .abschluss ⟨true, some false, false⟩ = .offen := by
  decide

/-- **Frage:** Mein Kunde ist im Reorganisationsverfahren. Ich habe ihm für den Plan ein Drittel der Rechnung erlassen. Jetzt stellt das Gericht das Verfahren ein. Bleibt es beim Nachlass? **Antwort:** Im Zweifel nicht, dann schuldet er Ihnen wieder alles (§ 7 URG).
    Der Nachlass gilt nur, wenn das Gericht das Verfahren aufhebt, weil der Plan gut ist. Anders ist es, wenn Sie ohne diese Bedingung zugestimmt haben. -/
theorem frage_urg_nachlass :
    zustimmungGilt .nein false = false ∧ zustimmungGilt .offen false = false ∧ zustimmungGilt .nein true = true ∧ zustimmungGilt .ja false = true := by
  decide

/-- **Frage:** Für meine Firma wurde ein Reorganisationsverfahren eingeleitet. Darf die Bank deshalb den ausbezahlten Kredit fällig stellen? **Antwort:** Nein, nicht wegen der Einleitung (§ 19 URG).
    So eine Klausel im Vertrag ist unzulässig. Aus anderen Gründen kann die Bank es trotzdem dürfen, etwa wenn Sie Ihre Raten nicht zahlen oder sich Ihre Lage stark verschlechtert. Das hängt vom Vertrag und vom allgemeinen Recht ab. -/
theorem frage_urg_kredit :
    klausel .kreditFaellig .einleitung = .ausgeschlossen ∧ klausel .kreditFaellig .anderer = .nichtGeregelt := by
  decide

end AustrianLawLean.Fragen.Firmenkrise
