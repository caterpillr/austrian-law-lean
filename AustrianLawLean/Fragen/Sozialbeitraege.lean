import AustrianLawLean.GSVG.Beitragsgrundlage
import AustrianLawLean.GSVG.Beitrag
import AustrianLawLean.IESG.Zuschlag
import AustrianLawLean.ASVG.Unfallversicherungsbeitrag

/-!
# Fragen: Beiträge der Selbständigen und der Dienstgeber

Beispielfragen an die Module von AP 121 (GSVG, IESG-Zuschlag, Unfallversicherung). Die Antworten gelten im Modell
(siehe Dateikopf der Module; Rundungen und Lesarten sind dort ausgewiesen), Stand 7.12.2026. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.Sozialbeitraege

/-! ## Selbständig mit kleinem Einkommen -/

open GSVG.Beitragsgrundlage in
/-- **Frage:** Ich bin Neue Selbständige ohne Gewerbeschein und erwarte 2026 Einkünfte von 6 600 Euro. Bin ich
    pflichtversichert?
    **Antwort:** Nein: Neue Selbständige sind erst über dem Zwölffachen der Mindestbeitragsgrundlage, also über
    6 613,20 Euro im Jahr, pflichtversichert (§ 2 Abs 1 Z 4, § 4 Abs 1 Z 5 GSVG). Mit 6 700 Euro wäre ich es, und
    wer erklärt, die Grenze zu übersteigen, ist auch darunter pflichtversichert. -/
theorem frage_neue_selbstaendige_grenze :
    pflichtversichert .neuSelbstaendig mindest2026 660000 false = false ∧
    pflichtversichert .neuSelbstaendig mindest2026 670000 false = true ∧
    pflichtversichert .neuSelbstaendig mindest2026 660000 true = true := by
  decide

/-! ## Vorläufige und endgültige Beitragsgrundlage -/

open GSVG.Beitrag in
/-- **Frage:** Meine Sozialversicherung hat mir für 2026 eine vorläufige Beitragsgrundlage von 3 000 Euro im Monat
    vorgeschrieben. Mein Steuerbescheid zeigt später Einkünfte, aus denen 4 000 Euro im Monat folgen. Muss ich nachzahlen?
    **Antwort:** Ja, die Beiträge werden nachbemessen: Bei zwölf Monaten sind es 3 036 Euro mehr (Kranken- und
    Pensionsversicherung, Eigenanteil 25,3 %). Wären es nur 2 500 Euro, bekäme ich Geld zurück (§ 25a, § 27 GSVG). -/
theorem frage_nachzahlung :
    nachbemessung 300000 400000 12 = 303600 ∧ 0 < nachbemessung 300000 400000 12 ∧
    nachbemessung 300000 250000 12 < 0 := by
  decide

open GSVG.Beitragsgrundlage GSVG.Beitrag in
/-- **Frage:** Ich verdiene als Selbständiger 240 000 Euro im Jahr 2026 (zwölf Monate, keine Beiträge zum Abzug). Muss ich dann im Monat über 2 045,50 Euro an Kranken- und Pensionsversicherung zahlen?
    **Antwort:** Nein, die Beitragsgrundlage endet bei der Höchstbeitragsgrundlage von 8 085 Euro im Monat; dafür sind es
    höchstens 2 045,50 Euro Eigenanteil (§ 25 Abs 4 und § 27 GSVG; auf Cent abgerundet, Annahme, siehe `GSVG.Beitrag`). -/
theorem frage_hoechstbeitrag :
    endgueltig mindest2026 hbgMonat2026 ⟨24000000, 12, 0, 0⟩ = 808500 ∧
    selbst (endgueltig mindest2026 hbgMonat2026 ⟨24000000, 12, 0, 0⟩) = 204550 := by
  decide

/-! ## Pension und Erwerbstätigkeit ab 2027 -/

open GSVG.Beitrag in
/-- **Frage:** Ich habe meine Alterspension aufgeschoben und arbeite als Selbständiger weiter, mit 4 000 Euro
    Beitragsgrundlage. Zahle ich ab 2027 in der Pensionsversicherung mehr selbst als 2026?
    **Antwort:** Ja, 407,20 Euro im Monat statt 370,00 Euro (10,18 % statt 9,25 %); der Rest bis zu den 18,5 % kommt
    weiter aus Mitteln der Pensionsversicherung (§ 27 Abs 6 GSVG; Lesart des „Beitragsteils“, siehe `GSVG.Beitrag`). -/
theorem frage_aufschub_2027 :
    (pvPerson2026 true 400000).selbst = 37000 ∧ (pvPerson2027 true 400000).selbst = 40720 ∧
    (pvPerson2026 true 400000).selbst < (pvPerson2027 true 400000).selbst := by
  decide

/-! ## Dienstgeber: Zuschlag nach dem IESG -/

open IESG.Zuschlag in
/-- **Frage:** Ich beschäftige einen 64-jährigen Angestellten mit 3 000 Euro im Monat. Muss ich für ihn 2027 den Zuschlag
    nach § 12 IESG zahlen, obwohl ich es 2026 nicht musste?
    **Antwort:** Ja, 2026 sind Dienstnehmer ab dem vollendeten 63. Lebensjahr noch frei, ab 2027 nicht mehr: bei 3 000 Euro
    sind es dann 5,55 Euro im Monat (0,185 vH; Lesart zur Bezugsgröße im Dateikopf des Moduls). -/
theorem frage_iesg_ab63 :
    zuschlag2026 false false true 300000 = 0 ∧
    zuschlag2027 ASVG.Beitragsgrundlage.hbgTag2026 false false 300000 = 555 := by
  decide

end AustrianLawLean.Fragen.Sozialbeitraege
