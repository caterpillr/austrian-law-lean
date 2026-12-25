import AustrianLawLean.ZivMediatG.Antrag
import AustrianLawLean.ZivMediatG.Ausbildung
import AustrianLawLean.ZivMediatG.Ausbildungseinrichtung
import AustrianLawLean.ZivMediatG.Gremien
import AustrianLawLean.ZivMediatG.Eintragung
import AustrianLawLean.ZivMediatG.Hemmung
import AustrianLawLean.ZivMediatG.Pflichten

/-!
# Fragen: Mediation in Zivilrechtssachen

Beispielfragen an die Module zum Zivilrechts-Mediations-Gesetz (`ZivMediatG/Eintragung.lean`, `ZivMediatG/Hemmung.lean`,
`ZivMediatG/Pflichten.lean`, `ZivMediatG/Antrag.lean`, `ZivMediatG/Ausbildung.lean`, `ZivMediatG/Ausbildungseinrichtung.lean`,
`ZivMediatG/Gremien.lean`). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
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
    **Antwort:** Nicht allein. Nach dem VwGH ersetzt die Ausbildung zu einem Quellberuf wie dem Notariat die Ausbildung zum Mediator nicht gänzlich oder weitgehend; dass auch ein Angehöriger eines Quellberufs eine grundlegende Ausbildung in Mediation braucht, begründet der VwGH mit § 34 iVm § 29 (VwGH 2006/06/0220, Rechtssatz X04; für § 9 insgesamt eine Analogie). Die Kenntnisse aus dem Beruf sind nach § 10 Abs 2 zu berücksichtigen; wie weit sie die Ausbildung ergänzen, ist eine Wertung, die das Modell dem Aufrufer überlässt: Es kennt keinen Quellberuf als Feld, die Qualifikation ist dort die Wertung der Ausbildung in Mediation, und ohne sie (verneint) ist der Bewerber nicht qualifiziert, ohne Entscheidung bleibt es offen. -/
theorem frage_notar_ohne_ausbildung :
    ({ mediationsausbildung := .nein } : Qualifikation).fachlich = .nein ∧ ({} : Qualifikation).fachlich = .offen := by decide

open ZivMediatG.Hemmung in
/-- **Frage:** Meine Forderung (Verjährungsfrist drei Jahre ab 31. März 2024) verjährt am 31. März 2027. Ich mache mit dem Gegner vom 1. Dezember 2026 bis 15. Februar 2027 eine Mediation bei einem eingetragenen Mediator, die gehörig fortgesetzt wird. Verjährt sie trotz der Mediation schon am 31. März 2027?
    **Antwort:** Nein, die Verjährung ist gehemmt, und nach der Rechnung des Modells endet sie erst am 16. Juni 2027: Der Hemmungszeitraum von 77 Tagen (beide Randtage mitgezählt, Lesart des Modells) wird an das Ende angehängt (§ 22 Abs 1 ZivMediatG). Ob die Mediation „gehörig fortgesetzt“ wurde, ist eine Wertung; das Modell nimmt sie hier als bejaht an. Wäre sie verneint, ist offen, ob die Hemmung dann nie eintrat oder bis zum letzten gehörigen Tag galt; das Ende liegt dann zwischen zwei Tagen (`lesarten_unterscheiden_beispiel`). -/
theorem frage_verjaehrung_gehemmt :
    musterMediation.hemmungWirkt = .ja ∧
    musterMediation.verjaehrungsende 3 ⟨2024, 3, 31⟩ = some (.am (AVG.Fristen.tagNr 2027 6 16)) ∧
    musterMediation.nichtVerjaehrt 3 ⟨2024, 3, 31⟩ ⟨2027, 3, 31⟩ = some .ja := by decide +kernel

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
    **Antwort:** Nein, solange der Verletzte die Verfolgung nicht verlangt: Die Tat nach § 31 ZivMediatG ist nur auf Verlangen des Verletzten zu verfolgen (Abs 3). Strafbar im Sinn der Strafdrohung des § 31 ist sie trotzdem, wenn das berechtigte Interesse verletzt, keine Rechtfertigung nach Abs 2 gegeben ist und Vorsatz und Schuld vorliegen (im Beispiel angenommen; ein Verfahren gegen den Mediator ist damit nicht entschieden); die Freiheitsstrafe reicht bis zu sechs Monaten oder die Geldstrafe bis zu 360 Tagessätzen. -/
theorem frage_verschwiegenheit_ohne_anzeige :
    { musterOffenbarung with verlangen := false }.strafbar = .ja ∧
    { musterOffenbarung with verlangen := false }.verfolgbar = .nein ∧
    musterOffenbarung.verfolgbar = .ja ∧ hoechstTagessaetze = 360 ∧ hoechstFreiheitsstrafeMonate = 6 := by decide

/-! ## Ausbildung, Antrag und Ausbildungseinrichtungen -/

open ZivMediatG.Ausbildung in
/-- **Frage:** Sie sind Rechtsanwältin und haben die Anwaltsprüfung abgelegt. Brauchen Sie in Mediation weniger Ausbildungseinheiten als andere?
    **Antwort:** Ja. Für Sie gelten mindestens 136 Einheiten Theorie und 84 in der Anwendung, zusammen 220. In der Grundausbildung sind es 365. Verlangt sind außerdem Mindestzahlen je Inhalt, darunter drei Einzelsupervisionen. Ohne abgelegte Berufsprüfung gelten die 365. -/
theorem frage_ausbildung_rechtsanwaeltin :
    (⟨.rechtsberuf, true, false, 0⟩ : Berufslage).anlage = .zwei ∧ summe .zwei false theorieInhalte = 136 ∧
    summe .zwei false praxisInhalte = 84 ∧ summe .eins false theorieInhalte + summe .eins false praxisInhalte = 365 ∧
    (⟨.rechtsberuf, false, false, 0⟩ : Berufslage).anlage = .eins ∧
    genuegt .zwei false (mindest .zwei false) 2 .nein = .nein ∧ genuegt .zwei false (mindest .zwei false) 3 .nein = .ja := by decide

open ZivMediatG.Ausbildung in
/-- **Frage:** Sie haben nach der Grundausbildung bei den ‚Grundzügen rechtlicher Bestimmungen‘ eine Einheit zu wenig. Reicht das?
    **Antwort:** Offen. Verlangt sind in der Grundausbildung 40 Einheiten. Kenntnisse aus Ihrem Beruf oder Ihrer Konfliktpraxis können diese Zahl vermindern, darüber wird im Einzelfall entschieden. Wird Ihnen nichts angerechnet, reicht es nicht. -/
theorem frage_eine_einheit_zu_wenig :
    genuegt .eins false einRechtZuWenig 3 .offen = .offen ∧ genuegt .eins false einRechtZuWenig 3 .nein = .nein := by decide

open ZivMediatG.Ausbildung in
/-- **Frage:** Sie haben 2004 eine Ausbildung mit 200 Einheiten gemacht, den Antrag aber erst 2026 gestellt. Hilft Ihnen die Übergangsregel noch?
    **Antwort:** Nein. Die Übergangsregel gilt nur für Anträge bis 30. Dezember 2004. Für spätere Anträge zählt die heutige Ausbildung nach Gesetz und Verordnung. -/
theorem frage_uebergang_spaet : uebergang34 ⟨2026, 3, 1⟩ 120 80 .ja = some .nein := by decide

open ZivMediatG.Antrag in
/-- **Frage:** Sie stellen am 16. Dezember 2026 den Antrag auf Eintragung als Mediatorin und legen eine Strafregisterbescheinigung vom 15. September bei. Geht das?
    **Antwort:** Nein, außer Ihre Vertrauenswürdigkeit ist schon Voraussetzung Ihres sonstigen Berufs. Die Bescheinigung darf nämlich nicht älter als drei Monate sein. Am Tag des Antrags sind die drei Monate schon vorbei. -/
theorem frage_strafregister_zu_alt :
    strafregisterGenuegt false (some musterBescheinigung) ⟨2026, 12, 16⟩ = some .nein ∧
    strafregisterGenuegt true none ⟨2026, 12, 16⟩ = none := by decide

open ZivMediatG.Antrag in
/-- **Frage:** Ihr Fortbildungszeitraum als eingetragene Mediatorin wäre im Juni 2020 geendet. Hatten Sie länger Zeit?
    **Antwort:** Ja, bis 31. Dezember 2021. Das galt für Zeiträume, die am 16. März 2020 noch liefen und vor dem 1. Jänner 2021 geendet hätten. Ein Zeitraum, der erst 2021 endete, wurde nicht verlängert. -/
theorem frage_fortbildung_2020 :
    zeitraumEnde ⟨2020, 6, 30⟩ = ⟨2021, 12, 31⟩ ∧ zeitraumEnde ⟨2021, 6, 30⟩ = ⟨2021, 6, 30⟩ := by decide

open ZivMediatG.Ausbildungseinrichtung in
/-- **Frage:** Sie führen eine eingetragene Ausbildungseinrichtung für Mediation. Reicht es, wenn Ihr Bericht über das Jahr 2028 am 2. Juli 2029 einlangt?
    **Antwort:** Ja. Die Frist läuft eigentlich bis 1. Juli. Weil das 2029 ein Sonntag ist, endet sie erst am Montag, dem 2. Juli. -/
theorem frage_jahresbericht :
    berichtRechtzeitig .einrichtung 2028 ⟨2029, 7, 2⟩ = some .ja ∧ berichtRechtzeitig .einrichtung 2028 ⟨2029, 7, 3⟩ = some .nein := by decide +kernel

open ZivMediatG.Ausbildungseinrichtung in
/-- **Frage:** Sie führen nur einen eingetragenen Mediationslehrgang, keine Ausbildungseinrichtung. Können Sie ihn für weitere zehn Jahre verlängern lassen?
    **Antwort:** Offen. Die Verlängerung um zehn Jahre nennt das Gesetz nur für Ausbildungseinrichtungen. Zu Lehrgängen sagt es an dieser Stelle nichts. -/
theorem frage_lehrgang_verlaengern : antragRechtzeitig .lehrgang ⟨2031, 3, 1⟩ ⟨2030, 6, 1⟩ = none := rfl

open ZivMediatG.Gremien in
/-- **Frage:** Sie sitzen im Beirat für Mediation, und bei einer Abstimmung steht es 6 zu 6. Ist der Vorschlag angenommen?
    **Antwort:** Nein. Bei Stimmengleichheit ist ein Vorschlag abgelehnt. Der Vorsitzende hat kein Stimmrecht. -/
theorem frage_beirat_gleichstand : beschlossen 27 14 6 6 = some .nein := by decide

end AustrianLawLean.Fragen.Mediation
