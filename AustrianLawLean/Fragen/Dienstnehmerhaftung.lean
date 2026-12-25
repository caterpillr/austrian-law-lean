import AustrianLawLean.DHG.Haftung
import AustrianLawLean.DHG.Rueckgriff
import AustrianLawLean.DHG.Fristen
import AustrianLawLean.BUAG.Abfertigung

/-!
# Fragen: Dienstnehmerhaftung und Bauarbeiter-Abfertigung

Beispielfragen an die Module von AP 138 (Dienstnehmerhaftpflichtgesetz, Bauarbeiter-Urlaubs- und Abfertigungsgesetz).
Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: 5 Fragen zu Mäßigung, Rückgriff ohne Einverständnis, Sechsmonatsfrist, Aufrechnung mit dem Lohn, Bauarbeiter-Abfertigung | `frage_maschine_beschaedigt`, `frage_freiwillig_gezahlt`, `frage_frist_sechs_monate`, `frage_aufrechnung_lohn`, `frage_bauarbeiter_abfertigung`

namespace AustrianLawLean.Fragen.Dienstnehmerhaftung

open AustrianLawLean.DHG.Haftung in
/-- **Frage:** Ich bin Angestellter in einer Tischlerei und habe aus Unachtsamkeit eine Maschine meines Chefs beschädigt (Schaden 5.000 Euro, leichte Fahrlässigkeit, den Chef trifft kein Mitverschulden). Muss ich den ganzen Schaden zahlen?
    **Antwort:** Nein, nicht zwingend: Das Gericht kann den Ersatz aus Billigkeit mäßigen und bei einem minderen Grad des Versehens (das ist die leichte Fahrlässigkeit) auch ganz erlassen (§ 2 Abs 1 DHG). Im Modell liegt der zulässige Betrag
    zwischen 0 und 5.000 Euro; wie viel das Gericht zuspricht, ist sein Ermessen (Verantwortung, Wagnis im Entgelt, Ausbildung, Arbeitsbedingungen nach § 2 Abs 2). -/
theorem frage_maschine_beschaedigt :
    let s : Sachverhalt :=
      { person := .dienstnehmer, organInVollziehung := false, beiDienstleistung := true, grad := .mindererGrad, schadenCent := 500000, quote := some (0, 4) }
    pruefe s = .erlassOderMaessigung 500000 ∧ zulaessig (pruefe s) 0 = some true ∧ zulaessig (pruefe s) 500000 = some true ∧
    zulaessig (pruefe s) 500001 = some false := by
  decide

open AustrianLawLean.DHG.Haftung AustrianLawLean.DHG.Rueckgriff in
/-- **Frage:** Mein Chef hat einem Kunden, dem ich bei der Arbeit leicht fahrlässig 8.000 Euro Schaden verursacht habe, den Betrag samt 1.200 Euro Kosten freiwillig ersetzt, ohne mich zu fragen und ohne Urteil. Kann er das von mir zurückverlangen?
    **Antwort:** Nein, so nicht: Der Rückgriff des Dienstgebers setzt voraus, dass er im Einverständnis mit mir oder auf Grund eines rechtskräftigen Urteils gezahlt hat (§ 4 Abs 2 DHG mit RS0054917). Hätte er nach einem rechtskräftigen Urteil gezahlt, könnte er höchstens
    9.200 Euro verlangen, und davon könnte das Gericht noch mäßigen oder bei leichter Fahrlässigkeit alles erlassen. -/
theorem frage_freiwillig_gezahlt :
    let r : Regress :=
      { geltung := .unmittelbar, grad := .mindererGrad, zahlungsgrund := .ohneEinverstaendnisOderUrteil, geleistetCent := 800000, kostenCent := 120000 }
    rueckgriff r = .keiner .ohneEinverstaendnisOderUrteil ∧
    rueckgriff { r with zahlungsgrund := .rechtskraeftigesUrteil } = .zwischen 0 920000 := by
  decide

open AustrianLawLean.DHG.Haftung AustrianLawLean.DHG.Fristen in
open AustrianLawLean.AVG.Fristen (Datum tagNr) in
open AustrianLawLean.Grundlagen.Fristende (argKalender) in
/-- **Frage:** Im April 2026 (der Schaden war am 1. April bekannt) habe ich meinem Chef leicht fahrlässig einen Schaden zugefügt. Heute, am 9. Dezember 2026, hat er noch nicht geklagt. Kann er noch Schadenersatz verlangen?
    **Antwort:** Nein, im Modell ist der Anspruch erloschen: Ein auf minderem Grad des Versehens beruhender Anspruch erlischt, wenn er nicht binnen sechs Monaten gerichtlich geltend gemacht wird (§ 6 DHG), hier mit Ablauf des 1. Oktober 2026.
    Bei grobem Versehen gilt diese Frist nicht, dann gelten die allgemeinen Fristen. -/
theorem frage_frist_sechs_monate :
    ausgang argKalender .mindererGrad ⟨2026, 4, 1⟩ none none (⟨2026, 12, 9⟩ : Datum).toTag = .erloschen ∧
    ausgang argKalender .groberGrad ⟨2026, 4, 1⟩ none none (⟨2026, 12, 9⟩ : Datum).toTag = .keinParagraph6 := by
  decide

open AustrianLawLean.DHG.Haftung AustrianLawLean.DHG.Fristen in
open AustrianLawLean.AVG.Fristen (Datum tagNr) in
open AustrianLawLean.Grundlagen.Fristende (argKalender) in
/-- **Frage:** Ich habe mit Einverständnis meines Chefs einem Dritten einen Schaden aus einer entschuldbaren Fehlleistung bezahlt und kann die Vergütung seit 15. Jänner 2027 verlangen. Muss ich sie binnen sechs Monaten einklagen?
    **Antwort:** Ja, im Modell: ohne Klage ist der Anspruch am 16. Juli 2027 erloschen. § 6 DHG nennt in der Klammer „§ 3 Abs. 2 bis 4“; diese Klammer hat der Justizausschuss eingefügt (AB 653 BlgNR X. GP). Das ist eine Lesart, weil § 6 zugleich vom minderen Grad des Versehens spricht;
    eine Entscheidung genau dazu wurde nicht gefunden. -/
theorem frage_verguetung_entschuldbar :
    ausgang argKalender .entschuldbareFehlleistung ⟨2027, 1, 15⟩ none none (⟨2027, 7, 16⟩ : Datum).toTag = .erloschen := by
  decide

open AustrianLawLean.DHG.Haftung AustrianLawLean.DHG.Fristen in
open AustrianLawLean.AVG.Fristen (Datum tagNr) in
open AustrianLawLean.Grundlagen.Fristende (argKalender) in
/-- **Frage:** Die Frist läuft bis 15. Juli 2027, wir verhandeln noch. Kann mein Chef die Frist mit mir verlängern?
    **Antwort:** Ja, solange die Frist noch läuft, können Sie das vereinbaren (RS0055087). Dass Sie verhandeln, ist für sich noch keine Verlängerung. Eine am 1. Juli vereinbarte Verlängerung bis 30. September 2027 macht eine Klage am 30. September rechtzeitig; eine Vereinbarung erst am 16. Juli kommt zu spät.
    Das gilt auch, wenn es um eine Forderung Ihres Chefs gegen Sie geht: § 5 DHG steht dem nicht entgegen (OGH 4 Ob 2/75). -/
theorem frage_frist_verlaengern :
    ausgangVerlaengert argKalender .mindererGrad ⟨2027, 1, 15⟩ ⟨⟨2027, 7, 1⟩, ⟨2027, 9, 30⟩⟩ (some (⟨2027, 9, 30⟩ : Datum).toTag) (⟨2027, 12, 1⟩ : Datum).toTag = some .bestehtNachParagraph6 ∧
    ausgangVerlaengert argKalender .mindererGrad ⟨2027, 1, 15⟩ ⟨⟨2027, 7, 16⟩, ⟨2027, 9, 30⟩⟩ (some (⟨2027, 9, 30⟩ : Datum).toTag) (⟨2027, 12, 1⟩ : Datum).toTag = some .erloschen := by
  decide

open AustrianLawLean.DHG.Fristen in
open AustrianLawLean.AVG.Fristen (Datum tagNr) in
open AustrianLawLean.Grundlagen.Fristende (argKalender) in
/-- **Frage:** Mein Chef hat mir am 1. Dezember 2026 mitgeteilt, dass er einen Schaden mit meinem Lohn aufrechnet. Das Dienstverhältnis läuft weiter. Darf er das einfach tun?
    **Antwort:** Nein, nicht sofort: Solange das Dienstverhältnis aufrecht ist, ist die Aufrechnung zulässig, wenn ich nicht binnen 14 Tagen widerspreche (§ 7 Abs 1 DHG). Am 9. Dezember läuft die Frist noch (bis 15. Dezember 2026);
    widerspreche ich am 10. Dezember, ist die Aufrechnung unzulässig; ohne Widerspruch steht § 7 DHG ihr ab dem 16. Dezember nicht mehr entgegen; andere Grenzen, etwa das Existenzminimum, bleiben. -/
theorem frage_aufrechnung_lohn :
    aufrechnung argKalender false true false (⟨2026, 12, 1⟩ : Datum).toTag none (⟨2026, 12, 9⟩ : Datum).toTag = .frist14TageLaeuft ∧
    aufrechnung argKalender false true false (⟨2026, 12, 1⟩ : Datum).toTag (some (⟨2026, 12, 10⟩ : Datum).toTag) (⟨2026, 12, 16⟩ : Datum).toTag = .unzulaessigWegenWiderspruch ∧
    aufrechnung argKalender false true false (⟨2026, 12, 1⟩ : Datum).toTag none (⟨2026, 12, 16⟩ : Datum).toTag = .zulaessig := by
  decide

open AustrianLawLean.BUAG.Abfertigung in
/-- **Frage:** Ich bin Bauarbeiter, werde 65 Jahre alt, habe 800 Beschäftigungswochen und mein Arbeitgeber kündigt mir zur Pension. Habe ich Anspruch auf Abfertigung aus der Urlaubs- und Abfertigungskasse, und wie viele Monatsentgelte?
    **Antwort:** Ja: Mit Vollendung des 65. Lebensjahres (bei Männern) liegt ein Anlass nach § 13a Abs 1 Z 1 BUAG vor, die Wartezeit von 156 Wochen ist erfüllt (§ 13b), und nach 780 Beschäftigungswochen betragen die Monatsentgelte sechs (§ 13d Abs 1).
    Mit 64 Jahren gäbe es noch keinen Anlass. -/
theorem frage_bauarbeiter_abfertigung :
    pruefe { lageOhneAnlass with alterJahre := 65 } ⟨800, 800, 0, true, none⟩ ⟨.andere, false, false⟩ 800 = .anspruch 6 [.alter] ∧
    pruefe lageOhneAnlass ⟨800, 800, 0, true, none⟩ ⟨.andere, false, false⟩ 800 = .keinAnspruch .keinAnlass := by
  decide

open AustrianLawLean.DHG.Haftung AustrianLawLean.DHG.Fristen in
open AustrianLawLean.AVG.Fristen (tagNr) in
open AustrianLawLean.Grundlagen.Fristende (argKalender) in
/-- **Frage:** Mein Chef kann seinen Schadenersatz seit 3. Jänner 2027 verlangen (leichte Fahrlässigkeit). Die sechs Monate enden an einem Samstag, dem 3. Juli. Kommt seine Klage am Montag, dem 5. Juli, noch rechtzeitig?
    **Antwort:** Ja: Fällt das Ende auf einen Samstag, rückt es auf den nächsten Werktag (Art 5 des Fristenübereinkommens, nach OGH 1 Ob 55/13i für alle materiell-rechtlichen Fristen des Privatrechts; die Anwendung auf § 6 DHG ist nicht eigens entschieden). Am 6. Juli wäre es zu spät. -/
theorem frage_frist_samstag :
    ausgang argKalender .mindererGrad ⟨2027, 1, 3⟩ none (some (tagNr 2027 7 5)) (tagNr 2027 12 1) = .bestehtNachParagraph6 ∧
    ausgang argKalender .mindererGrad ⟨2027, 1, 3⟩ none (some (tagNr 2027 7 6)) (tagNr 2027 12 1) = .erloschen := by
  decide

end AustrianLawLean.Fragen.Dienstnehmerhaftung
