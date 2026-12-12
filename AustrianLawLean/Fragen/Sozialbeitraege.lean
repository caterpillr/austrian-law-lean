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

open IESG.Zuschlag in
/-- **Frage:** Eine Geschäftsführerin mit 20 000 Euro im Monat ist als Dienstnehmerin angestellt (kein Lehrling, keine
    Person nach § 1 Abs 6 IESG, unter 63). Muss der Arbeitgeber dafür 2026 vom laufenden Entgelt mehr als 7 Euro im Monat an IESG-Zuschlag zahlen
    (Sonderzahlungen sind im Modul nicht modelliert)?
    **Antwort:** Nein, höchstens 6,93 Euro, weil die Beitragsgrundlage bei der Höchstbeitragsgrundlage (6 930 Euro im Monat)
    endet (Lesart zur Bezugsgröße im Dateikopf des Moduls). -/
theorem frage_iesg_deckel :
    zuschlag2026 false false false 2000000 = 693 := by
  decide

open IESG.Zuschlag in
/-- **Frage:** Verdoppelt sich 2027 der IESG-Zuschlag für jeden Dienstnehmer, für den ich ihn 2026 gezahlt habe (Satz von 0,1 auf
    0,185 vH), bei gleicher Beitragsgrundlage bis zur Höchstbeitragsgrundlage 2026?
    **Antwort:** Nein, bei 3 000 Euro im Monat steigt er von 3,00 auf 5,55 Euro (Lesart zur Bezugsgröße im Dateikopf); der Satz steigt auf das
    1,85fache, der Betrag bei gleicher Beitragsgrundlage nie auf mehr als das Doppelte plus einen Cent, ab 60 Euro nie auf mehr als das Doppelte
    (`IESG.Zuschlag.wechsel_2027`, `IESG.Zuschlag.wechsel_2027_ab_60`; Abrunden auf Cent ist Annahme 2). -/
theorem frage_iesg_verdoppelung :
    zuschlag 300000 satz2026 = 300 ∧ zuschlag 300000 satz2027 = 555 ∧ zuschlag 300000 satz2027 < 2 * zuschlag 300000 satz2026 := by
  decide

end AustrianLawLean.Fragen.Sozialbeitraege
